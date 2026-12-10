# 全部普通卷积启用权重和零点修正

## 实现范围

默认 `ch585_deep_opt` 固件的普通卷积节点 0、2、4、6 对完整卷积窗口预计算每个输出通道的 `input_offset * sum(weights)`，点积阶段改为 `sum(input * weight) + correction`。卷积节点 0 的边缘窗口仍走按有效输入范围逐项计算的路径，避免把 padding 当作真实输入参与修正。

Depthwise 节点 1、3、5 的完整窗口优化路径已使用相同的权重和修正；边缘窗口继续按有效范围逐项计算。MEAN、FULLY_CONNECTED、LOGISTIC 未改用此变换。

## 板测

CH585、78 MHz、WCH GCC 15、`-O2`、`rv32imc_zba_zbb_zbc_zbs_zicsr`。量化零输入预热 1 次，参考路径和优化路径各自测量 run 2–6；每组计数在五轮内一致。

两组输入 `quantized_zero`、`int8_pattern` 均通过全部 11 节点逐元素校验。每个节点 `max_abs_diff=0`、`mismatches=0`，合计各检查 22,154 个输出元素。

| 路径 | Invoke ticks | 节点 ticks 合计 |
|---|---:|---:|
| 参考实现 | 157,584,362 | 157,572,384 |
| 当前优化实现 | 31,241,553 | 31,229,575 |

优化实现相比同一全节点 C2 内核组合、尚未开启卷积零点修正时，Invoke 快约 **3.49%**。节点 0 快 11.63%，节点 2 快 1.10%，节点 4 快 1.54%，节点 6 慢 2.82%；Depthwise 节点耗时基本没有变化。因此整图有净收益，但并非每个卷积节点都更快。

参考路径对比优化路径约 5.05 倍，包含既有 Conv2D、Depthwise、MEAN 优化的总收益，不能归因于本次权重修正。

## 与节点 2 专项最快版的关系

本轮的全图 C2 固件选择成对通道点积路径，节点 2 为 9,131,077 ticks；节点 2 专项变体 `node2_weight_correction` 的 8,542,963 ticks 使用了不同的分裂累加实现。两者内核组合不同，不能据此说通用版本比专项版本退化就是权重修正造成的。本实验的有效对照是之前相同 C2 全图配置的节点 2 9,232,630 ticks。

原始串口摘录保存在 `board_log.txt`。该记录是整图应用的初步结果；若后续要把此实现用于生产路径，还应在真实音频/多输入上再做正确性和性能抽样。

## 最终热力图

热力图由归档串口数据生成，统计优化路径 run 2–6 的平均节点时间。排名前三为节点 2（117.065 ms，29.23%）、节点 0（100.099 ms，24.99%）、节点 4（65.359 ms，16.32%）。整轮 Invoke 平均 400.533 ms。

SVG：`optimized_heatmap.svg`。可从仓库根目录重现：

```sh
python3 tests/ch585_deep_opt/heatmap.py \
  tests/ch585_deep_opt/all_conv_weight_correction/board_log.txt \
  --svg tests/ch585_deep_opt/all_conv_weight_correction/optimized_heatmap.svg
```

这份图展示本轮最终优化配置的热点分布。计时固件在每节点周围有 profiler 开销，适合比较热点排序和占比；如果要发布不带诊断的最终模型性能，应另用无逐节点 profiler 的 benchmark 测整网时延。本轮只证明当前 CH585、当前模型和已测输入上的结果，不构成芯片理论性能极限证明。
