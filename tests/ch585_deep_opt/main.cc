#include <algorithm>
#include <cstdint>

extern "C" {
#include "CH58x_common.h"
#include "platform/ch585/usb_cdc.h"
}

#undef min
#undef max

#include "models/bark/random_int8/model_int8_data.h"
#include "operators.h"
#include "tensorflow/lite/micro/micro_interpreter.h"
#include "tensorflow/lite/micro/micro_time.h"
#include "tensorflow/lite/micro/system_setup.h"

namespace {
using namespace ch585_deep_opt;
constexpr unsigned kInputBytes = 53 * 40;
constexpr unsigned kFirstProfileRun = 2;
constexpr unsigned kLastProfileRun = 6;
alignas(16) uint8_t arena[24 * 1024];

void FillZeroInput(TfLiteTensor& input) {
  std::fill(input.data.int8, input.data.int8 + input.bytes,
            static_cast<int8_t>(input.params.zero_point));
}

void FillPatternInput(TfLiteTensor& input) {
  for (int i = 0; i < input.bytes; ++i) {
    input.data.int8[i] = static_cast<int8_t>(
        static_cast<uint8_t>((i * 73 + 19) & 0xff));
  }
}

unsigned long Micros(uint64_t ticks) {
  return static_cast<unsigned long>(ticks * 1000000ULL /
                                    tflite::ticks_per_second());
}

bool Run() {
  const uint32_t clock_hz = tflite::ticks_per_second();
#ifdef CH585_NODE2_INLINE_ASM_SPLIT
  MicroPrintf("ch585_deep_opt variant=node2_weight_correction_asm_split model=random_int8 clock_hz=%lu",
              static_cast<unsigned long>(clock_hz));
#elif defined(CH585_NODE2_INLINE_ASM)
  MicroPrintf("ch585_deep_opt variant=node2_weight_correction_asm model=random_int8 clock_hz=%lu",
              static_cast<unsigned long>(clock_hz));
#elif defined(CH585_NODE2_FOUR_OUTPUTS)
  MicroPrintf("ch585_deep_opt variant=node2_four_outputs model=random_int8 clock_hz=%lu",
              static_cast<unsigned long>(clock_hz));
#elif defined(CH585_NODE2_WEIGHT_CORRECTION)
  MicroPrintf("ch585_deep_opt variant=node2_weight_correction model=random_int8 clock_hz=%lu",
              static_cast<unsigned long>(clock_hz));
#elif defined(CH585_NODE2_SPLIT_ACCUM4_FULL)
  MicroPrintf("ch585_deep_opt variant=node2_split_accum4_full model=random_int8 clock_hz=%lu",
              static_cast<unsigned long>(clock_hz));
#elif defined(CH585_NODE2_SPLIT_ACCUM4)
  MicroPrintf("ch585_deep_opt variant=node2_split_accum4 model=random_int8 clock_hz=%lu",
              static_cast<unsigned long>(clock_hz));
#elif defined(CH585_NODE2_SPLIT_ACCUM)
  MicroPrintf("ch585_deep_opt variant=node2_split_accum model=random_int8 clock_hz=%lu",
              static_cast<unsigned long>(clock_hz));
#elif defined(CH585_NODE2_INLINE_QUANT)
  MicroPrintf("ch585_deep_opt variant=node2_quant_inline model=random_int8 clock_hz=%lu",
              static_cast<unsigned long>(clock_hz));
#else
  MicroPrintf("ch585_deep_opt variant=all_conv_weight_correction model=random_int8 clock_hz=%lu",
              static_cast<unsigned long>(clock_hz));
#endif
  if (clock_hz != 78000000) return false;

  const auto* model = tflite::GetModel(g_model_int8_data);
  if (model->version() != TFLITE_SCHEMA_VERSION) return false;
  Resolver resolver;
  if (!RegisterKernels(resolver)) return false;
  tflite::MicroInterpreter interpreter(model, resolver, arena, sizeof(arena));
  if (interpreter.AllocateTensors() != kTfLiteOk) return false;
  auto* input = interpreter.input(0);
  const auto* output = interpreter.output(0);
  if (!input || input->type != kTfLiteInt8 || input->bytes != kInputBytes ||
      !output || output->type != kTfLiteInt8 || output->bytes != 1) return false;
  MicroPrintf("arena_used_bytes=%lu", static_cast<unsigned long>(
                                         interpreter.arena_used_bytes()));

  kernel_set = KernelSet::kCompare;
  validation_input_name = "quantized_zero";
  FillZeroInput(*input);
  profile_node = 0;
  compared_nodes = 0;
  compared_elements = 0;
  if (interpreter.Invoke() != kTfLiteOk || profile_node != 11 ||
      compared_nodes != 11) return false;
  MicroPrintf("validation=pass input=quantized_zero nodes=%u elements=%u",
              compared_nodes, compared_elements);

  validation_input_name = "int8_pattern";
  FillPatternInput(*input);
  profile_node = 0;
  compared_nodes = 0;
  compared_elements = 0;
  if (interpreter.Invoke() != kTfLiteOk || profile_node != 11 ||
      compared_nodes != 11) return false;
  MicroPrintf("validation=pass input=int8_pattern nodes=%u elements=%u",
              compared_nodes, compared_elements);

  kernel_set = KernelSet::kReference;
  FillZeroInput(*input);
  profile_node = 0;
  if (interpreter.Invoke() != kTfLiteOk || profile_node != 11) return false;
  MicroPrintf("warmup=done path=reference run=1 input=quantized_zero");
  MicroPrintf("reference_node,run,node,op,ticks");
  MicroPrintf("reference_total,run,tick_hz,invoke_ticks,node_ticks");
  profile_enabled = true;
  for (unsigned run = kFirstProfileRun; run <= kLastProfileRun; ++run) {
    FillZeroInput(*input);
    profile_node = 0;
    const uint32_t start = tflite::GetCurrentTimeTicks();
    const TfLiteStatus status = interpreter.Invoke();
    const uint32_t invoke_ticks = tflite::GetCurrentTimeTicks() - start;
    profile_enabled = false;
    if (status != kTfLiteOk || profile_node != 11) return false;
    uint64_t subtotal = 0;
    for (unsigned node = 0; node < 11; ++node) {
      subtotal += profile_ticks[node];
      MicroPrintf("reference_node,%u,%u,%s,%lu", run, node,
                  kProfileOps[node],
                  static_cast<unsigned long>(profile_ticks[node]));
    }
    MicroPrintf("reference_total,%u,%lu,%lu,%lu", run,
                static_cast<unsigned long>(clock_hz),
                static_cast<unsigned long>(invoke_ticks),
                static_cast<unsigned long>(subtotal));
    profile_enabled = true;
  }

  kernel_set = KernelSet::kOptimized;
  FillZeroInput(*input);
  profile_node = 0;
  if (interpreter.Invoke() != kTfLiteOk || profile_node != 11) return false;
  MicroPrintf("warmup=done path=optimized run=1 input=quantized_zero");
  MicroPrintf("profile_node,run,node,op,ticks");
  MicroPrintf("profile_total,run,tick_hz,invoke_ticks,node_ticks");
  profile_enabled = true;
  for (unsigned run = kFirstProfileRun; run <= kLastProfileRun; ++run) {
    FillZeroInput(*input);
    profile_node = 0;
    const uint32_t start = tflite::GetCurrentTimeTicks();
    const TfLiteStatus status = interpreter.Invoke();
    const uint32_t invoke_ticks = tflite::GetCurrentTimeTicks() - start;
    profile_enabled = false;
    if (status != kTfLiteOk || profile_node != 11) return false;
    uint64_t subtotal = 0;
    for (unsigned node = 0; node < 11; ++node) {
      subtotal += profile_ticks[node];
      MicroPrintf("profile_node,%u,%u,%s,%lu", run, node, kProfileOps[node],
                  static_cast<unsigned long>(profile_ticks[node]));
    }
    MicroPrintf("profile_total,%u,%lu,%lu,%lu", run,
                static_cast<unsigned long>(clock_hz),
                static_cast<unsigned long>(invoke_ticks),
                static_cast<unsigned long>(subtotal));
    profile_enabled = true;
  }
  profile_enabled = false;
  MicroPrintf("ch585_deep_opt: done runs=%u-%u output_int8=%d",
              kFirstProfileRun, kLastProfileRun, int(output->data.int8[0]));
  return true;
}
}  // namespace

int main() {
  SetSysClock(SYSCLK_FREQ);
  CDC_Init();
  tflite::InitializeTarget();
  while (!CDC_IsTerminalOpen()) mDelaymS(100);
  MicroPrintf("compiler=WCH_GCC15 opt=O2 isa=rv32imc_zba_zbb_zbc_zbs_zicsr");
  MicroPrintf(Run() ? "ch585_deep_opt: pass" : "ch585_deep_opt: failed");
  while (true) mDelaymS(1000);
}
