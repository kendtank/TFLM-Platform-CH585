# 节点 2 手写汇编实验汇总

## 固定条件和对照

两轮汇编候选都基于当前最快 C++ 版本 `node2_weight_correction`，只替换节点 2 的 12 项点积核心；预计算零点修正、偏置、定点量化、激活裁剪和写回仍由 C++ 完成。测试均为 CH585、78 MHz、WCH GCC 15、`-O2`、`rv32imc_zba_zbb_zbc_zbs_zicsr`，预热 1 次并统计 run 2–6。两候选都通过 `quantized_zero` 和 `int8_pattern` 的 11 节点逐节点校验。

固定 C++ 对照：节点 2 `8,542,963` ticks，Invoke `31,682,747` ticks。

## 轮次结果

| 轮次 | 变体 | 点积实现 | 节点 2 | Invoke | 对比 C++ 对照 |
|---|---|---|---:|---:|---:|
| C++ 对照 | `node2_weight_correction` | C++ 四路拆分累加、权重和修正 | 8,542,963 | 31,682,747 | 基准 |
| 1 | `node2_weight_correction_asm` | 单累加链；每个输入复用两次权重乘法 | 8,607,698 | 31,745,340 | 节点 2 慢 0.76%；Invoke 慢 0.20% |
| 2 | `node2_weight_correction_asm_split` | 奇偶四累加链；输入成对预加载 | 8,759,750 | 31,899,534 | 节点 2 慢 2.54%；Invoke 慢 0.68% |

两轮的 run 2–6 计数各自完全一致。两个汇编版本目前都没有超过 C++ 对照；当前最快仍是 `node2_weight_correction`。逐轮、逐节点数据保存在各自目录的 `board_log.txt`。

## 轮次目录

- `node2_dot_asm.h`、`node2_weight_correction_asm.asm`：第一轮 C++ inline asm 和 EvalConv 反汇编。逐项使用 `lb`、`mul`、`add`，每通道的 12 次乘加落在单一依赖链上。
- `01_split_loads_accumulators/`：第二轮源代码、README、板测摘要和反汇编。使用奇偶累加链，并在乘加前成对加载两个输入和对应权重。

两轮都是 GNU C++ inline asm，没有使用假定存在的 INT8 点积指令，也没有使用未确认的 WCH 自定义指令。板测准确率结果和性能结果分开记录：校验通过说明输出一致，性能比较仍以 ticks 为准。
