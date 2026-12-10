# 节点 2：权重和零点修正预计算

## 实验目的

本变体目前是节点 2 最快的 C++ 版本。此前最佳版本为 `node2_split_accum4_full`。它在每个像素的 12 项点积中反复计算 `input[i] + input_offset`。根据

`sum(w[i] * (x[i] + offset)) = sum(w[i] * x[i]) + offset * sum(w[i])`

本候选针对节点 2 的每个输出通道预先计算 `input_offset * sum(weights)`，并在点积主循环中直接乘输入值，尝试减少重复偏移加法。修正项加入偶数项累加链；量化、偏置和输出处理保持不变。

## 构建和烧录

```sh
make EXAMPLE=ch585_deep_opt DEEP_OPT_VARIANT=node2_weight_correction -j6
```

HEX：`obj/ch585_deep_opt/node2_weight_correction/O2/TFLM-Platform-CH585.hex`。

启动标识应为 `variant=node2_weight_correction`。烧录后确认 `quantized_zero` 与 `int8_pattern` 两个输入都通过逐节点校验，再收集 run 2–6 的节点及整网 ticks：

```sh
./flash/flash_ch58x.sh flash/CH585_USB_ISP.INI obj/ch585_deep_opt/node2_weight_correction/O2/TFLM-Platform-CH585.hex
picocom -b 115200 /dev/ttyACM0
```

## 板测结果

条件：CH585、78 MHz、WCH GCC 15、`-O2`、`rv32imc_zba_zbb_zbc_zbs_zicsr`；预热 1 次，统计 run 2–6。两种输入均通过 11 节点逐节点校验。

| 指标 | 本版本 | `node2_split_accum4_full` | 相对上一最佳 | `node2_quant_inline` 对照 | 相对固定对照 |
|---|---:|---:|---:|---:|---:|
| 节点 2 | 8,542,963 ticks | 8,716,864 ticks | 快约 1.99% | 9,078,316 ticks | 快约 5.90% |
| Invoke | 31,682,747 ticks | 31,854,506 ticks | 快约 0.54% | 32,218,100 ticks | 快约 1.66% |

run 2–6 的节点和 Invoke ticks 均一致。该版本成为当前最快 C++ 实现。完整串口结果由本次对话提供；尚未另存原始串口日志文件。