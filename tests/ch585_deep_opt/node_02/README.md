# 节点 2 深度优化实验索引

目标：`random_int8` 的 `CONV_2D` 节点 2，输入形状 `[1,14,20,12]`、权重 `[24,1,1,12]`、输出 `[1,14,20,24]`，共 80,640 次 INT8 乘加。测试固定为 CH585、78 MHz、WCH GCC 15、`-O2`、`rv32imc_zba_zbb_zbc_zbs_zicsr`；量化零输入测速，另用 `int8_pattern` 做正确性检查。

## 当前结果

| 实验目录 | 构建变体 | 相对量化内联对照 | 状态 |
|---|---|---:|---|
| `05_quantize_path/` | `node2_quant_inline` | 对照：节点 2 9,078,316 ticks；Invoke 32,218,100 ticks | 固定对照，通过校验 |
| `02_cpp_four_outputs/` | `node2_four_outputs` | 节点 2 慢约 0.93% | 负结果，归档 |
| `03_cpp_loop_variants/01_split_accumulators/` | `node2_split_accum` | 节点 2 慢约 4.66% | 负结果，归档 |
| `03_cpp_loop_variants/02_split_accumulators_unroll4/` | `node2_split_accum4` | 节点 2 快约 0.75% | 正结果，保留对照 |
| `03_cpp_loop_variants/03_split_accumulators_full_unroll/` | `node2_split_accum4_full` | 节点 2 快约 3.98%；Invoke 快约 1.13% | 两种输入校验通过；此前最佳 C++ 版本 |
| `04_cpp_weight_correction/` | `node2_weight_correction` | 节点 2 快约 5.90%；Invoke 快约 1.66% | 当前最快 C++ 版本；两种输入校验通过 |

各变体的结果与记录位置列在对应实验目录的 README 中。

## 最新板测

最新烧录的是 `04_cpp_weight_correction/`，变体 `node2_weight_correction`。78 MHz 下，run 2–6 的各轮计数一致：节点 2 为 8,542,963 ticks，Invoke 为 31,682,747 ticks；两种输入的 11 节点逐节点校验通过。相对上一最佳 `node2_split_accum4_full`（节点 2 为 8,716,864、Invoke 为 31,854,506 ticks），节点 2 快约 1.99%，整网快约 0.54%。相对固定量化内联对照，节点 2 快约 5.90%，整网快约 1.66%。

固定对照 `node2_quant_inline` 的实验目录为 `05_quantize_path/`，HEX 为 `obj/ch585_deep_opt/node2_quant_inline/O2/TFLM-Platform-CH585.hex`。当前最快版本的 HEX 为 `obj/ch585_deep_opt/node2_weight_correction/O2/TFLM-Platform-CH585.hex`。

## 下一步建议

C++ 搜索目前找到一个通过校验且有稳定收益的实现。下一阶段可以考虑把节点 2 的内层 12 项点积写成独立 RISC-V 汇编候选，与当前 C++ 最快版本逐节点对照；汇编实验应放进新目录，保留 C++ 版本作为正确性基准和回退点。先做汇编实现与编译产物检查，再由板测决定是否保留；尚未开始汇编实现或测试。
