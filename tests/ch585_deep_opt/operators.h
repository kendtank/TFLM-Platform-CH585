#pragma once

#include <cstring>

// CH585 deep optimization baseline used this kernel combination in its validation firmware.
#define CH585_DEEP_OPT_CONV_C2
#define CH585_DEEP_OPT_CONV_ZERO_POINT
#define CH585_DEEP_OPT_POINTWISE_UNROLL4
#define CH585_DEEP_OPT_DEPTHWISE_ALL
#define CH585_DEEP_OPT_DEPTHWISE_SPATIAL_PAIR
#define CH585_DEEP_OPT_POINTWISE_MODE 1
#define CH585_DEEP_OPT_MEAN_NODE7 1
#include "depthwise_fast.h"
#include "mean_fast.h"
#include "pointwise_conv.h"
#include "tensorflow/lite/micro/micro_mutable_op_resolver.h"
#include "tensorflow/lite/micro/micro_time.h"
#undef CH585_DEEP_OPT_CONV_C2
#undef CH585_DEEP_OPT_CONV_ZERO_POINT
#undef CH585_DEEP_OPT_POINTWISE_UNROLL4
#undef CH585_DEEP_OPT_DEPTHWISE_ALL
#undef CH585_DEEP_OPT_DEPTHWISE_SPATIAL_PAIR
#undef CH585_DEEP_OPT_POINTWISE_MODE
#undef CH585_DEEP_OPT_MEAN_NODE7

namespace ch585_deep_opt {
using Resolver = tflite::MicroMutableOpResolver<5>;
enum class KernelSet { kReference, kOptimized, kCompare };
inline KernelSet kernel_set = KernelSet::kReference;
inline unsigned compared_nodes;
inline unsigned compared_elements;
inline const char* validation_input_name = "unknown";
inline int8_t reference_output[6720];  // Largest Bark activation.
inline bool profile_enabled;
inline unsigned profile_node;
inline uint32_t profile_ticks[11];
inline constexpr const char* kProfileOps[11] = {
    "CONV_2D", "DEPTHWISE_CONV_2D", "CONV_2D",
    "DEPTHWISE_CONV_2D", "CONV_2D", "DEPTHWISE_CONV_2D",
    "CONV_2D", "MEAN", "FULLY_CONNECTED", "FULLY_CONNECTED", "LOGISTIC"};

using Invoke = TfLiteStatus (*)(TfLiteContext*, TfLiteNode*);
template <TFLMRegistration (*Register)(), Invoke Optimized = nullptr>
TfLiteStatus Dispatch(TfLiteContext* context, TfLiteNode* node) {
  using namespace tflite::micro;
  const unsigned index = profile_node++;
  if (index >= 11) return kTfLiteError;
  const uint32_t start = profile_enabled ? tflite::GetCurrentTimeTicks() : 0;
  const Invoke reference = Register().invoke;
  const Invoke optimized = Optimized ? Optimized : reference;
  if (kernel_set == KernelSet::kReference || kernel_set == KernelSet::kOptimized) {
    const TfLiteStatus status = kernel_set == KernelSet::kReference
                                    ? reference(context, node)
                                    : optimized(context, node);
    if (profile_enabled) profile_ticks[index] =
        tflite::GetCurrentTimeTicks() - start;
    return status;
  }

  if (node->outputs->size != 1) return kTfLiteError;
  const auto* output = GetEvalOutput(context, node, 0);
  const int count = GetTensorShape(output).FlatSize();
  if (output->type != kTfLiteInt8 || count <= 0 ||
      count > static_cast<int>(sizeof(reference_output))) return kTfLiteError;
  for (int i = 0; i < node->inputs->size; ++i) {
    const int index = node->inputs->data[i];
    if (index >= 0 && context->GetEvalTensor(context, index)->data.raw ==
                          output->data.raw) return kTfLiteError;
  }
  if (reference(context, node) != kTfLiteOk) return kTfLiteError;
  std::memcpy(reference_output, output->data.int8, count);
  if (optimized(context, node) != kTfLiteOk) return kTfLiteError;
  int max_abs_diff = 0;
  unsigned mismatches = 0;
  for (int i = 0; i < count; ++i) {
    const int diff = static_cast<int>(reference_output[i]) -
                     static_cast<int>(output->data.int8[i]);
    const int abs_diff = diff < 0 ? -diff : diff;
    if (abs_diff != 0) ++mismatches;
    if (abs_diff > max_abs_diff) max_abs_diff = abs_diff;
  }
  MicroPrintf("validation_node,input=%s,node=%u,op=%s,elements=%d,max_abs_diff=%d,mismatches=%u",
              validation_input_name, index, kProfileOps[index], count,
              max_abs_diff, mismatches);
  if (mismatches != 0) {
    MicroPrintf("validation: mismatch at node %u", index);
    return kTfLiteError;
  }
  ++compared_nodes;
  compared_elements += count;
  return kTfLiteOk;
}

template <TFLMRegistration (*Register)(), Invoke Optimized = nullptr>
TFLMRegistration Registration() {
  auto registration = Register();
  registration.invoke = Dispatch<Register, Optimized>;
  return registration;
}

inline bool RegisterKernels(Resolver& resolver) {
  using namespace tflite;
  return resolver.AddConv2D(Registration<Register_CONV_2D, pointwise::Eval<false>>()) == kTfLiteOk &&
         resolver.AddDepthwiseConv2D(Registration<Register_DEPTHWISE_CONV_2D, depthwise_fast::Eval<false>>()) == kTfLiteOk &&
         resolver.AddMean(Registration<Register_MEAN, mean_fast::Eval<false>>()) == kTfLiteOk &&
         resolver.AddFullyConnected(Registration<Register_FULLY_CONNECTED>()) == kTfLiteOk &&
         resolver.AddLogistic(Registration<Register_LOGISTIC>()) == kTfLiteOk;
}
}  // namespace ch585_deep_opt
