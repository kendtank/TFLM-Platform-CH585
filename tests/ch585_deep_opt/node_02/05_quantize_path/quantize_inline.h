#ifndef CH585_NODE2_QUANTIZE_INLINE_H_
#define CH585_NODE2_QUANTIZE_INLINE_H_

#include <cstdint>
#include "tensorflow/lite/micro/kernels/internal/common.h"

namespace ch585_node2_quantize {

// Inline equivalent of the int32 overload in common.cc. Keep the exact
// single-rounding/double-rounding branch used by this TFLM build.
inline int32_t MultiplyByQuantizedMultiplier(int32_t x,
                                             int32_t quantized_multiplier,
                                             int shift) {
#if TFLITE_SINGLE_ROUNDING
  const int64_t total_shift = 31 - shift;
  const int64_t round = static_cast<int64_t>(1) << (total_shift - 1);
  int64_t result = static_cast<int64_t>(x) * quantized_multiplier + round;
  result >>= total_shift;
  return static_cast<int32_t>(result);
#else
  const int left_shift = shift > 0 ? shift : 0;
  const int right_shift = shift > 0 ? 0 : -shift;
  return tflite::micro::RoundingDivideByPOT(
      tflite::micro::SaturatingRoundingDoublingHighMul(
          x * (1 << left_shift), quantized_multiplier),
      right_shift);
#endif
}

}  // namespace ch585_node2_quantize

#endif  // CH585_NODE2_QUANTIZE_INLINE_H_
