#pragma once

#include <cstddef>
#include <cstdint>

namespace bark_model_data {
// 16 字节对齐的 TFLite 模型内容。
extern const unsigned char kModel[];
// TFLite 模型内容的字节数。
extern const size_t kModelBytes;
// 与模型数组一同生成的组合标识，需与配置侧 kBundleId 比较。
extern const uint32_t kBundleId;
}  // namespace bark_model_data
