# E03 节点 2 C++ 循环实验

本目录的三个已实现变体均已完成 CH585 板测，并通过 `quantized_zero` 与 `int8_pattern` 两种输入下的 11 节点逐节点校验。统一测试条件为 78 MHz、WCH GCC 15、`-O2`、`rv32imc_zba_zbb_zbc_zbs_zicsr`，统计预热后的 run 2–6。性能百分比均相对 `node2_quant_inline` 对照版（节点 2：9,078,316 ticks；Invoke：32,218,100 ticks）。

| 子目录 | 构建变体 | 节点 2 变化 | Invoke 变化 | 结论 |
|---|---|---:|---:|---|
| `01_split_accumulators/` | `node2_split_accum` | 慢约 4.66% | 慢约 1.31% | 负结果 |
| `02_split_accumulators_unroll4/` | `node2_split_accum4` | 快约 0.75% | 快约 0.21% | 正结果 |
| `03_split_accumulators_full_unroll/` | `node2_split_accum4_full` | 快约 3.98% | 快约 1.13% | 当前最佳 C++ 变体 |

每个子目录均包含 README、板测日志摘要和该版本的反汇编。当前这组循环形式实验已完成；继续优化时应另建新实验目录，避免覆盖已有结果。
