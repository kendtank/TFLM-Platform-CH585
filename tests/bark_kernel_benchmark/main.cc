#include <algorithm>
#include <cmath>
#include <cstdint>

extern "C" {
#include "CH58x_common.h"
#include "platform/ch585/usb_cdc.h"
}

#undef min
#undef max

#include "models/bark/random_int8/model_int8_data.h"
#include "models/bark/trained_int8/bark_model_data.hpp"
#include "models/input_logmel/outdoor_braking_13s_545ms_logmel_reference.hpp"
#include "operators.h"
#include "tensorflow/lite/micro/micro_interpreter.h"
#include "tensorflow/lite/micro/micro_time.h"
#include "tensorflow/lite/micro/system_setup.h"

namespace {
namespace samples = bark_test_logmel_545ms_reference;
using namespace bark_kernel_benchmark;

constexpr uint32_t kClockHz = 78000000;
constexpr float kLogMelToDb = 0.01f;
constexpr float kMeanDb = 4.6603283882141113f;
constexpr float kStdDb = 18.454843521118164f;
alignas(16) uint8_t arena[24 * 1024];

void FillInput(unsigned clip, TfLiteTensor& input) {
  for (unsigned frame = 0; frame < samples::FrameCount; ++frame) {
    for (unsigned band = 0; band < samples::MelBands; ++band) {
      const float db = samples::LogMel[clip][frame][band] * kLogMelToDb;
      const float normalized = (db - kMeanDb) / kStdDb;
      const long quantized = std::lround(normalized / input.params.scale) +
                             input.params.zero_point;
      input.data.int8[frame * samples::MelBands + band] =
          static_cast<int8_t>(std::clamp(quantized, -128L, 127L));
    }
  }
}

struct Result {
  uint32_t ticks;
  int8_t output;
};

bool Measure(tflite::MicroInterpreter& interpreter, TfLiteTensor& input,
             const TfLiteTensor& output, unsigned clip, KernelSet mode,
             Result& result) {
  // The arena can reuse input storage once the first operator has consumed it.
  FillInput(clip, input);
  kernel_set = mode;
  const uint32_t start = tflite::GetCurrentTimeTicks();
  const TfLiteStatus status = interpreter.Invoke();
  result.ticks = tflite::GetCurrentTimeTicks() - start;
  if (status != kTfLiteOk) return false;
  result.output = output.data.int8[0];
  return true;
}

bool MeasureFixedZero(tflite::MicroInterpreter& interpreter, TfLiteTensor& input,
                      const TfLiteTensor& output, KernelSet mode,
                      Result& result) {
  // Use the quantized representation of real zero for a reproducible input
  // that can be recreated on both boards without embedding another sample.
  std::fill(input.data.int8, input.data.int8 + input.bytes,
            static_cast<int8_t>(input.params.zero_point));
  kernel_set = mode;
  const uint32_t start = tflite::GetCurrentTimeTicks();
  const TfLiteStatus status = interpreter.Invoke();
  result.ticks = tflite::GetCurrentTimeTicks() - start;
  if (status != kTfLiteOk) return false;
  result.output = output.data.int8[0];
  return true;
}

unsigned long Micros(uint64_t ticks, uint32_t count = 1) {
  return static_cast<unsigned long>(ticks * 1000000ULL /
                                    (uint64_t{kClockHz} * count));
}

bool BenchmarkModel(const char* name, const unsigned char* data,
                    const Resolver& resolver) {
  MicroPrintf("model=%s", name);
  const auto* model = tflite::GetModel(data);
  if (model->version() != TFLITE_SCHEMA_VERSION) return false;
  tflite::MicroInterpreter interpreter(model, resolver, arena, sizeof(arena));
  if (interpreter.AllocateTensors() != kTfLiteOk) return false;
  auto* input = interpreter.input(0);
  const auto* output = interpreter.output(0);
  if (!input || input->type != kTfLiteInt8 || input->dims->size != 4 ||
      input->dims->data[0] != 1 || input->dims->data[1] != samples::FrameCount ||
      input->dims->data[2] != samples::MelBands || input->dims->data[3] != 1 ||
      input->bytes != samples::FrameCount * samples::MelBands ||
      !(input->params.scale > 0.0f) || !output || output->type != kTfLiteInt8 ||
      output->bytes != 1) return false;
  MicroPrintf("%s arena_used_bytes=%lu", name,
              static_cast<unsigned long>(interpreter.arena_used_bytes()));

  MicroPrintf("%s: checking all nodes on clip 1", name);
  FillInput(0, *input);
  kernel_set = KernelSet::kCompare;
  compared_nodes = 0;
  compared_elements = 0;
  if (interpreter.Invoke() != kTfLiteOk || compared_nodes != 11 ||
      compared_elements != 22154) return false;
  MicroPrintf("%s validation=pass nodes=%u values=%u", name, compared_nodes,
              compared_elements);

  MicroPrintf("%s: warming up both paths", name);
  Result reference{}, optimized{};
  if (!Measure(interpreter, *input, *output, 0, KernelSet::kReference, reference) ||
      !Measure(interpreter, *input, *output, 0, KernelSet::kOptimized, optimized) ||
      reference.output != optimized.output) return false;

  uint64_t reference_total = 0;
  uint64_t optimized_total = 0;
  MicroPrintf("model,clip,reference_us,optimized_us,output_int8");
  for (unsigned clip = 0; clip < samples::ClipCount; ++clip) {
    MicroPrintf("%s: starting clip %u/%u", name, clip + 1, samples::ClipCount);
    const bool ok = clip % 2 == 0
        ? Measure(interpreter, *input, *output, clip, KernelSet::kReference, reference) &&
              Measure(interpreter, *input, *output, clip, KernelSet::kOptimized, optimized)
        : Measure(interpreter, *input, *output, clip, KernelSet::kOptimized, optimized) &&
              Measure(interpreter, *input, *output, clip, KernelSet::kReference, reference);
    if (!ok) return false;
    if (reference.output != optimized.output) {
      MicroPrintf("validation: output mismatch at clip %u", clip + 1);
      return false;
    }
    reference_total += reference.ticks;
    optimized_total += optimized.ticks;
    MicroPrintf("%s,%u,%lu,%lu,%d", name, clip + 1, Micros(reference.ticks),
                Micros(optimized.ticks), static_cast<int>(optimized.output));
  }
  if (optimized_total == 0) return false;
  const auto speedup_x1000 = static_cast<unsigned long>(
      (reference_total * 1000 + optimized_total / 2) / optimized_total);
  MicroPrintf("%s average (%u clips): reference_us=%lu optimized_us=%lu speedup=%lu.%03lux",
              name, samples::ClipCount, Micros(reference_total, samples::ClipCount),
              Micros(optimized_total, samples::ClipCount), speedup_x1000 / 1000,
              speedup_x1000 % 1000);

  constexpr unsigned kFixedRuns = 10;
  MicroPrintf("%s: warming up fixed_zero input", name);
  if (!MeasureFixedZero(interpreter, *input, *output, KernelSet::kReference,
                        reference) ||
      !MeasureFixedZero(interpreter, *input, *output, KernelSet::kOptimized,
                        optimized) ||
      reference.output != optimized.output) return false;
  reference_total = 0;
  optimized_total = 0;
  MicroPrintf("%s fixed_zero run,reference_us,optimized_us,output_int8", name);
  for (unsigned run = 0; run < kFixedRuns; ++run) {
    const bool ok = run % 2 == 0
        ? MeasureFixedZero(interpreter, *input, *output, KernelSet::kReference,
                           reference) &&
              MeasureFixedZero(interpreter, *input, *output, KernelSet::kOptimized,
                               optimized)
        : MeasureFixedZero(interpreter, *input, *output, KernelSet::kOptimized,
                           optimized) &&
              MeasureFixedZero(interpreter, *input, *output, KernelSet::kReference,
                               reference);
    if (!ok || reference.output != optimized.output) return false;
    reference_total += reference.ticks;
    optimized_total += optimized.ticks;
    MicroPrintf("%s fixed_zero,%u,%lu,%lu,%d", name, run + 1,
                Micros(reference.ticks), Micros(optimized.ticks),
                static_cast<int>(optimized.output));
  }
  const auto fixed_speedup_x1000 = static_cast<unsigned long>(
      (reference_total * 1000 + optimized_total / 2) / optimized_total);
  MicroPrintf("%s fixed_zero average (%u runs): reference_us=%lu optimized_us=%lu speedup=%lu.%03lux",
              name, kFixedRuns, Micros(reference_total, kFixedRuns),
              Micros(optimized_total, kFixedRuns), fixed_speedup_x1000 / 1000,
              fixed_speedup_x1000 % 1000);
  return true;
}

bool RunBenchmark(const Resolver& resolver) {
  const auto clock_hz = tflite::ticks_per_second();
  MicroPrintf("bark_kernel_benchmark clips=%u clock_hz=%lu", samples::ClipCount,
              static_cast<unsigned long>(clock_hz));
  if (clock_hz != kClockHz) {
    MicroPrintf("bark_kernel_benchmark: expected 78000000 Hz");
    return false;
  }
  return BenchmarkModel("random_int8", g_model_int8_data, resolver) &&
         BenchmarkModel("trained_int8", bark_model_data::kModel, resolver);
}
}  // namespace

int main() {
  SetSysClock(SYSCLK_FREQ);
  CDC_Init();
  tflite::InitializeTarget();
  while (!CDC_IsTerminalOpen()) mDelaymS(100);

  static Resolver resolver;
  if (RegisterKernels(resolver) && RunBenchmark(resolver)) {
    MicroPrintf("bark_kernel_benchmark: done");
  } else {
    MicroPrintf("bark_kernel_benchmark: failed");
  }
  while (true) mDelaymS(1000);
}
