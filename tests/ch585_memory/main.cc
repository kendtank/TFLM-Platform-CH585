#include <algorithm>
#include <array>
#include <cstdint>
#include <cstring>
#include <optional>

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

constexpr unsigned kRuns = 10;
alignas(16) uint8_t arena[24 * 1024];
alignas(16) uint8_t ram_model[g_model_int8_data_size];

constexpr unsigned kProbeWords = 1024;
constexpr unsigned kProbeLoads = kProbeWords * 32;

constexpr auto MakeReadChain() {
  std::array<uint32_t, kProbeWords> chain{};
  for (unsigned i = 0; i < kProbeWords; ++i) {
    chain[i] = (i + 509) % kProbeWords;
  }
  return chain;
}

alignas(16) constexpr auto flash_chain = MakeReadChain();
alignas(16) uint32_t ram_chain[kProbeWords];

// Run the same dependent loads from SRAM-resident code for both data locations.
__HIGH_CODE __attribute__((noipa))
uint32_t MeasureReads(const volatile uint32_t* chain) {
  uint32_t index = 0;
  const uint32_t start = SysTick->CNTL;
  for (unsigned i = 0; i < kProbeLoads; ++i) index = chain[index];
  const uint32_t elapsed = SysTick->CNTL - start;
  return index == 0 ? elapsed : 0;
}

bool ProbeMemoryReads() {
  std::memcpy(ram_chain, flash_chain.data(), sizeof(ram_chain));
  MicroPrintf("dependent_read_loads=%u", kProbeLoads);
  for (unsigned run = 0; run < 3; ++run) {
    const uint32_t flash_ticks = MeasureReads(flash_chain.data());
    const uint32_t ram_ticks = MeasureReads(ram_chain);
    if (flash_ticks == 0 || ram_ticks == 0) return false;
    MicroPrintf("reads,%u,flash_ticks=%lu,sram_ticks=%lu", run + 1,
                static_cast<unsigned long>(flash_ticks),
                static_cast<unsigned long>(ram_ticks));
  }
  return true;
}

bool Measure(const char* group, const uint8_t* model_data, bool nfc_off,
             const Resolver& resolver, std::optional<int8_t>& expected_output) {
  const bool actual_nfc_off = (R8_SAFE_CLK_CTRL & RB_CLK_OFF_NFC) != 0;
  MicroPrintf("group=%s nfc_off=%u model_addr=0x%08lx", group,
              static_cast<unsigned>(actual_nfc_off),
              static_cast<unsigned long>(reinterpret_cast<uintptr_t>(model_data)));
  if (actual_nfc_off != nfc_off) return false;

  const auto* model = tflite::GetModel(model_data);
  if (model->version() != TFLITE_SCHEMA_VERSION) return false;
  tflite::MicroInterpreter interpreter(model, resolver, arena, sizeof(arena));
  if (interpreter.AllocateTensors() != kTfLiteOk) return false;
  auto* input = interpreter.input(0);
  const auto* output = interpreter.output(0);
  if (!input || input->type != kTfLiteInt8 || input->bytes != 53 * 40 ||
      !output || output->type != kTfLiteInt8 || output->bytes != 1) return false;

  uint32_t ticks[kRuns];
  kernel_set = KernelSet::kOptimized;
  for (unsigned run = 0; run <= kRuns; ++run) {
    std::fill_n(input->data.int8, input->bytes,
                static_cast<int8_t>(input->params.zero_point));
    const uint32_t start = tflite::GetCurrentTimeTicks();
    const auto status = interpreter.Invoke();
    const uint32_t elapsed = tflite::GetCurrentTimeTicks() - start;
    if (status != kTfLiteOk) return false;
    const int8_t value = output->data.int8[0];
    if (!expected_output) expected_output = value;
    if (value != *expected_output) {
      MicroPrintf("output_mismatch group=%s run=%u expected=%d actual=%d",
                  group, run, *expected_output, value);
      return false;
    }
    if (run > 0) ticks[run - 1] = elapsed;
  }

  for (unsigned run = 0; run < kRuns; ++run) {
    MicroPrintf("sample,%s,%u,%lu", group, run + 1,
                static_cast<unsigned long>(ticks[run]));
  }
  std::sort(ticks, ticks + kRuns);
  const uint32_t median = ticks[4] + (ticks[5] - ticks[4]) / 2;
  MicroPrintf("result,%s,median_ticks=%lu,min_ticks=%lu,max_ticks=%lu,output=%d",
              group, static_cast<unsigned long>(median),
              static_cast<unsigned long>(ticks[0]),
              static_cast<unsigned long>(ticks[kRuns - 1]), *expected_output);
  return true;
}

bool Run() {
  const auto clock_hz = tflite::ticks_per_second();
  const uint8_t safe_clk = R8_SAFE_CLK_CTRL;
  const uint8_t lcd_cmd = R8_LCD_CMD;
  const bool initial_nfc_off = (safe_clk & RB_CLK_OFF_NFC) != 0;
  MicroPrintf("ch585_memory clock_hz=%lu clk_sys=0x%04x flash_cfg=0x%02x flash_sck=0x%02x",
              static_cast<unsigned long>(clock_hz), R16_CLK_SYS_CFG,
              R8_FLASH_CFG, R8_FLASH_SCK);
  MicroPrintf("safe_clk=0x%02x lcd_cmd=0x%02x lcd_enable_bits=0x%02x",
              safe_clk, lcd_cmd, lcd_cmd & (RB_LCD_SYS_EN | RB_LCD_ON));
  if (clock_hz != 78000000) return false;

  if (!ProbeMemoryReads()) return false;

  Resolver resolver;
  if (!RegisterKernels(resolver)) return false;
  std::memcpy(ram_model, g_model_int8_data, sizeof(ram_model));
  std::optional<int8_t> expected_output;
  if (!Measure("A", g_model_int8_data, initial_nfc_off, resolver, expected_output) ||
      !Measure("B", ram_model, initial_nfc_off, resolver, expected_output)) return false;

  if (initial_nfc_off) {
    MicroPrintf("C skipped: NFC clock was already off at baseline");
  } else {
    PWR_SafeClkCfg(DISABLE, RB_CLK_OFF_NFC);
    const bool ok = Measure("C", g_model_int8_data, true, resolver, expected_output);
    PWR_SafeClkCfg(ENABLE, RB_CLK_OFF_NFC);
    if (!ok) return false;
  }
  constexpr uint16_t kLcdClockMask = static_cast<uint16_t>(RB_SLP_CLK_LCD) << 8;
  const uint8_t initial_gate = R8_SLP_CLK_OFF1;
  MicroPrintf("lcd_clock_gate_before=0x%02x", initial_gate);
  if ((lcd_cmd & (RB_LCD_SYS_EN | RB_LCD_ON)) != 0 ||
      (initial_gate & RB_SLP_CLK_LCD) != 0) {
    MicroPrintf("LCD clock comparison skipped: driver enabled or clock already gated");
  } else {
    PWR_PeriphClkCfg(DISABLE, kLcdClockMask);
    const uint8_t gated = R8_SLP_CLK_OFF1;
    MicroPrintf("lcd_clock_gate_during=0x%02x", gated);
    const bool ok = gated == (initial_gate | RB_SLP_CLK_LCD) &&
                    Measure("LCD_clock_off", g_model_int8_data, initial_nfc_off,
                            resolver, expected_output);
    PWR_PeriphClkCfg(ENABLE, kLcdClockMask);
    if (!ok || R8_SLP_CLK_OFF1 != initial_gate) return false;
  }
  return Measure("A_repeat", g_model_int8_data, initial_nfc_off, resolver,
                 expected_output);
}
}  // namespace

int main() {
  SetSysClock(SYSCLK_FREQ);
  CDC_Init();
  tflite::InitializeTarget();
  while (!CDC_IsTerminalOpen()) mDelaymS(100);
  MicroPrintf(Run() ? "ch585_memory: done" : "ch585_memory: failed");
  while (true) mDelaymS(1000);
}
