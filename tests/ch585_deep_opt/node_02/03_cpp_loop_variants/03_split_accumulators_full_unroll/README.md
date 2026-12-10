# 节点 2：分裂累加并完全展开 12 项点积

## 实验目的

`node2_split_accum4` 在板测中比 `node2_quant_inline` 快约 0.75%（节点 2）和 0.21%（整网 Invoke），但每个像素点积仍有 3 次循环迭代。本候选保持相同四条部分和累加链和乘加顺序，将 3 组四输入调用显式展开，观察去掉短循环分支是否有收益。

## 构建与烧录

```sh
make EXAMPLE=ch585_deep_opt DEEP_OPT_VARIANT=node2_split_accum4_full -j6
```

HEX：`obj/ch585_deep_opt/node2_split_accum4_full/O2/TFLM-Platform-CH585.hex`。

启动标识应为 `variant=node2_split_accum4_full`；固件通过 `quantized_zero` 和 `int8_pattern` 两种输入的 11 节点逐节点校验后，预热 1 次并采集 run 2–6。烧录后回传完整串口日志：

```sh
./flash/flash_ch58x.sh flash/CH585_USB_ISP.INI obj/ch585_deep_opt/node2_split_accum4_full/O2/TFLM-Platform-CH585.hex
picocom -b 115200 /dev/ttyACM0
```

## 板测结果

CH585、78 MHz、WCH GCC 15、`-O2`、`rv32imc_zba_zbb_zbs_zicsr`；量化零输入，预热 1 次，统计 run 2–6。`quantized_zero` 和 `int8_pattern` 均通过 11 节点逐节点校验。

| 版本 | 节点 2 ticks | 节点 2 ms | Invoke ticks | Invoke ms |
|---|---:|---:|---:|---:|
| `node2_quant_inline`（固定对照） | 9,078,316 | 116.389 | 32,218,100 | 413.053 |
| `node2_split_accum4_full` | 8,716,864 | 111.755 | 31,854,506 | 408.391 |

全展开候选比量化内联对照节点 2 快约 **3.98%**，整网 Invoke 快约 **1.13%**。它是目前节点 2 C++ 实验的最佳结果。完整摘要见 `board_log.txt`。

候选 text 为 132,400 字节，RAM 静态统计为 36,760 字节；比 `node2_split_accum4` 增加 208 字节。反汇编保存在 `node2_split_accum4_full.asm`。这是编译器从 C++ 生成的汇编，**不是手写汇编**。