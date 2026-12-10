#include <algorithm>
#include <cstdint>

extern "C" {
#include "CH58x_common.h"
#include "platform/ch585/usb_cdc.h"
}

#undef min
#undef max

#include "models/bark/random_int8/model_int8_data.h"
#include "../bark_kernel_benchmark/operators.h"
#include "tensorflow/lite/micro/micro_interpreter.h"
#include "tensorflow/lite/micro/micro_time.h"
#include "tensorflow/lite/micro/system_setup.h"

namespace {
using namespace bark_kernel_benchmark;

#if CH585_PERF_VARIANT_ID == 0
constexpr const char* kVariant = "baseline";
#elif CH585_PERF_VARIANT_ID == 1
constexpr const char* kVariant = "b";
#elif CH585_PERF_VARIANT_ID == 2
constexpr const char* kVariant = "bxw";
#else
#error Unsupported CH585_PERF_VARIANT_ID
#endif

constexpr unsigned kInputBytes = 53 * 40;
constexpr unsigned kRuns = 10;
alignas(16) uint8_t arena[24 * 1024];

void FillZeroInput(TfLiteTensor& input) {
  std::fill(input.data.int8, input.data.int8 + input.bytes,
            static_cast<int8_t>(input.params.zero_point));
}

struct Result {
  uint32_t ticks = 0;
  int8_t output = 0;
};

bool Invoke(tflite::MicroInterpreter& interpreter, TfLiteTensor& input,
            const TfLiteTensor& output, KernelSet mode, Result& result) {
  FillZeroInput(input);
  kernel_set = mode;
  const uint32_t start = tflite::GetCurrentTimeTicks();
  const TfLiteStatus status = interpreter.Invoke();
  result.ticks = tflite::GetCurrentTimeTicks() - start;
  if (status != kTfLiteOk) return false;
  result.output = output.data.int8[0];
  return true;
}

unsigned long Micros(uint64_t ticks) {
  return static_cast<unsigned long>(ticks * 1000000ULL /
                                    tflite::ticks_per_second());
}

bool Run() {
  const uint32_t clock_hz = tflite::ticks_per_second();
  MicroPrintf("ch585_perf variant=%s clock_hz=%lu model=random_int8 input=quantized_zero",
              kVariant, static_cast<unsigned long>(clock_hz));
  if (clock_hz != 78000000) {
    MicroPrintf("ch585_perf: expected 78000000 Hz");
    return false;
  }

  const auto* model = tflite::GetModel(g_model_int8_data);
  if (model->version() != TFLITE_SCHEMA_VERSION) return false;
  Resolver resolver;
  if (!RegisterKernels(resolver)) return false;
  tflite::MicroInterpreter interpreter(model, resolver, arena, sizeof(arena));
  if (interpreter.AllocateTensors() != kTfLiteOk) return false;
  auto* input = interpreter.input(0);
  const auto* output = interpreter.output(0);
  if (!input || input->type != kTfLiteInt8 || input->bytes != kInputBytes ||
      input->dims->size != 4 || input->dims->data[0] != 1 ||
      input->dims->data[1] != 53 || input->dims->data[2] != 40 ||
      input->dims->data[3] != 1 || !output || output->type != kTfLiteInt8 ||
      output->bytes != 1) return false;
  MicroPrintf("arena_used_bytes=%lu", static_cast<unsigned long>(
                                         interpreter.arena_used_bytes()));

  MicroPrintf("validation: comparing every node on quantized zero input");
  FillZeroInput(*input);
  kernel_set = KernelSet::kCompare;
  compared_nodes = 0;
  compared_elements = 0;
  if (interpreter.Invoke() != kTfLiteOk || compared_nodes != 11 ||
      compared_elements != 22154) return false;
  MicroPrintf("validation=pass nodes=%u values=%u", compared_nodes,
              compared_elements);

  Result reference, optimized;
  MicroPrintf("warmup: reference and optimized");
  if (!Invoke(interpreter, *input, *output, KernelSet::kReference, reference) ||
      !Invoke(interpreter, *input, *output, KernelSet::kOptimized, optimized) ||
      reference.output != optimized.output) return false;

  uint64_t reference_total = 0;
  uint64_t optimized_total = 0;
  MicroPrintf("variant,run,reference_us,optimized_us,output_int8");
  for (unsigned run = 0; run < kRuns; ++run) {
    const bool ok = run % 2 == 0
        ? Invoke(interpreter, *input, *output, KernelSet::kReference, reference) &&
              Invoke(interpreter, *input, *output, KernelSet::kOptimized, optimized)
        : Invoke(interpreter, *input, *output, KernelSet::kOptimized, optimized) &&
              Invoke(interpreter, *input, *output, KernelSet::kReference, reference);
    if (!ok || reference.output != optimized.output) return false;
    reference_total += reference.ticks;
    optimized_total += optimized.ticks;
    MicroPrintf("%s,%u,%lu,%lu,%d", kVariant, run + 1,
                Micros(reference.ticks), Micros(optimized.ticks),
                static_cast<int>(optimized.output));
  }
  const auto speedup_x1000 = static_cast<unsigned long>(
      (reference_total * 1000 + optimized_total / 2) / optimized_total);
  MicroPrintf("%s average (%u runs): reference_us=%lu optimized_us=%lu speedup=%lu.%03lux",
              kVariant, kRuns,
              Micros(reference_total / kRuns),
              Micros(optimized_total / kRuns), speedup_x1000 / 1000,
              speedup_x1000 % 1000);
  return true;
}
}  // namespace

int main() {
  SetSysClock(SYSCLK_FREQ);
  CDC_Init();
  tflite::InitializeTarget();
  while (!CDC_IsTerminalOpen()) mDelaymS(100);
  if (Run()) {
    MicroPrintf("ch585_perf: done");
  } else {
    MicroPrintf("ch585_perf: failed");
  }
  while (true) mDelaymS(1000);
}
