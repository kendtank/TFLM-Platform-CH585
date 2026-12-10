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
#include "tensorflow/lite/micro/micro_interpreter.h"
#include "tensorflow/lite/micro/micro_log.h"
#include "tensorflow/lite/micro/micro_mutable_op_resolver.h"
#include "tensorflow/lite/micro/micro_time.h"
#include "tensorflow/lite/micro/system_setup.h"

namespace {
namespace samples = bark_test_logmel_545ms_reference;
using Resolver = tflite::MicroMutableOpResolver<5>;

// The reference features use int16 dB × 100. Both runs use the same
// normalization from the Bark training export before input quantization.
constexpr float kLogMelToDb = 0.01f;
constexpr float kMeanDb = 4.6603283882141113f;
constexpr float kStdDb = 18.454843521118164f;

constexpr unsigned kInputElements = samples::FrameCount * samples::MelBands;

// The two interpreters run sequentially and reuse these buffers.
alignas(16) uint8_t arena[64 * 1024];
float normalized_input[kInputElements];

struct StageTicks {
  uint64_t quantize;
  uint64_t invoke;
  uint64_t dequantize;
};

void PrepareInput(unsigned clip) {
  for (unsigned frame = 0; frame < samples::FrameCount; ++frame) {
    for (unsigned band = 0; band < samples::MelBands; ++band) {
      const float db = samples::LogMel[clip][frame][band] * kLogMelToDb;
      normalized_input[frame * samples::MelBands + band] = (db - kMeanDb) / kStdDb;
    }
  }
}

void QuantizeInput(TfLiteTensor& input) {
  const float scale = input.params.scale;
  const int32_t zero_point = input.params.zero_point;
  for (unsigned i = 0; i < kInputElements; ++i) {
    long quantized = std::lround(normalized_input[i] / scale) + zero_point;
    if (quantized < -128) quantized = -128;
    if (quantized > 127) quantized = 127;
    input.data.int8[i] = static_cast<int8_t>(quantized);
  }
}

bool MeasureClip(tflite::MicroInterpreter& interpreter, TfLiteTensor& input,
                 const TfLiteTensor& output, unsigned clip, bool warmup,
                 StageTicks& elapsed, float& score) {
  if (warmup) MicroPrintf("warmup: prepare");
  PrepareInput(clip);
  if (warmup) MicroPrintf("warmup: quantize");
  uint32_t start = tflite::GetCurrentTimeTicks();
  QuantizeInput(input);
  elapsed.quantize = tflite::GetCurrentTimeTicks() - start;

  if (warmup) MicroPrintf("warmup: invoke");
  start = tflite::GetCurrentTimeTicks();
  const TfLiteStatus status = interpreter.Invoke();
  elapsed.invoke = tflite::GetCurrentTimeTicks() - start;
  if (status != kTfLiteOk) return false;

  if (warmup) MicroPrintf("warmup: dequantize");
  start = tflite::GetCurrentTimeTicks();
  // Keep the scalar conversion inside the measured interval.
  volatile float dequantized =
      (static_cast<int32_t>(output.data.int8[0]) - output.params.zero_point) *
      output.params.scale;
  elapsed.dequantize = tflite::GetCurrentTimeTicks() - start;
  score = dequantized;
  return true;
}

unsigned long ConvertTicks(uint64_t ticks, uint32_t units_per_second,
                           uint64_t clock_hz) {
  return static_cast<unsigned long>(ticks * units_per_second / clock_hz);
}

void PrintTimes(const char* label, unsigned number, const StageTicks& ticks,
                uint64_t clock_hz, float score) {
  MicroPrintf("%s,%u,%lu,%lu,%lu,%ld", label, number,
              ConvertTicks(ticks.quantize, 1000000, clock_hz),
              ConvertTicks(ticks.invoke, 1000000, clock_hz),
              ConvertTicks(ticks.dequantize, 1000000000, clock_hz),
              std::lround(score * 1000000.0f));
}

bool Measure(const char* name, const unsigned char* data,
             const Resolver& resolver, uint32_t clock_hz) {
  MicroPrintf("model=%s", name);
  const tflite::Model* model = tflite::GetModel(data);
  if (model->version() != TFLITE_SCHEMA_VERSION) {
    MicroPrintf("%s: unsupported model schema", name);
    return false;
  }
  tflite::MicroInterpreter interpreter(model, resolver, arena, sizeof(arena));
  if (interpreter.AllocateTensors() != kTfLiteOk) {
    MicroPrintf("%s: tensor allocation failed", name);
    return false;
  }
  TfLiteTensor* input = interpreter.input(0);
  const TfLiteTensor* output = interpreter.output(0);
  if (!input || input->type != kTfLiteInt8 || input->dims->size != 4 ||
      input->dims->data[0] != 1 || input->dims->data[1] != samples::FrameCount ||
      input->dims->data[2] != samples::MelBands || input->dims->data[3] != 1 ||
      input->bytes != kInputElements || !(input->params.scale > 0.0f)) {
    MicroPrintf("%s: unexpected input tensor", name);
    return false;
  }
  if (!output || output->type != kTfLiteInt8 || output->bytes != 1 ||
      !(output->params.scale > 0.0f)) {
    MicroPrintf("%s: unexpected output tensor", name);
    return false;
  }
  MicroPrintf("%s arena_used_bytes=%lu", name,
              static_cast<unsigned long>(interpreter.arena_used_bytes()));

  StageTicks elapsed{};
  float score;
  if (!MeasureClip(interpreter, *input, *output, 0, true, elapsed, score)) {
    MicroPrintf("%s: warmup failed", name);
    return false;
  }

  MicroPrintf("row,clip,quantize_us,invoke_us,dequantize_ns,score_ppm");
  StageTicks total{};
  for (unsigned clip = 0; clip < samples::ClipCount; ++clip) {
    MicroPrintf("%s: starting clip %u/%u", name, clip + 1, samples::ClipCount);
    if (!MeasureClip(interpreter, *input, *output, clip, false, elapsed, score)) {
      MicroPrintf("%s: invoke failed at clip %u", name, clip + 1);
      return false;
    }
    total.quantize += elapsed.quantize;
    total.invoke += elapsed.invoke;
    total.dequantize += elapsed.dequantize;
    PrintTimes(name, clip + 1, elapsed, clock_hz, score);
  }
  const uint64_t average_divisor = uint64_t{clock_hz} * samples::ClipCount;
  MicroPrintf("%s average (%u clips): quantize_us=%lu invoke_us=%lu dequantize_ns=%lu",
              name, samples::ClipCount,
              ConvertTicks(total.quantize, 1000000, average_divisor),
              ConvertTicks(total.invoke, 1000000, average_divisor),
              ConvertTicks(total.dequantize, 1000000000, average_divisor));
  return true;
}

bool RunBenchmark(const Resolver& resolver) {
  const uint32_t clock_hz = tflite::ticks_per_second();
  if (clock_hz == 0) {
    MicroPrintf("bark_benchmark: timer clock unavailable");
    return false;
  }
  MicroPrintf("bark_benchmark clips=%u logmel_bytes=%lu clock_hz=%lu",
              samples::ClipCount, static_cast<unsigned long>(sizeof(samples::LogMel)),
              static_cast<unsigned long>(clock_hz));
  return Measure("random_int8", g_model_int8_data, resolver, clock_hz) &&
         Measure("trained_int8", bark_model_data::kModel, resolver, clock_hz);
}
}  // namespace

int main() {
  SetSysClock(SYSCLK_FREQ);
  CDC_Init();
  tflite::InitializeTarget();

  while (!CDC_IsTerminalOpen()) mDelaymS(100);

  static Resolver resolver;
  if (resolver.AddConv2D() != kTfLiteOk ||
      resolver.AddDepthwiseConv2D() != kTfLiteOk ||
      resolver.AddMean() != kTfLiteOk ||
      resolver.AddFullyConnected() != kTfLiteOk ||
      resolver.AddLogistic() != kTfLiteOk) {
    MicroPrintf("bark_benchmark: operator registration failed");
  } else if (RunBenchmark(resolver)) {
    MicroPrintf("bark_benchmark: done");
  }
  while (true) mDelaymS(1000);
}
