# 汇编变体：偶数/奇数累加与成对预加载

## 动机

`node2_weight_correction_asm` 已通过校验，但点积链每个输出通道依次累加 12 项，反汇编呈现长的串行累加依赖。当前 C++ 最佳版使用偶数/奇数独立累加链。本变体将该累加方式手写为四条链（两个输出通道各一奇一偶），并按输入项成对预加载，再执行乘法和累加。

其余路径保持与当前最佳 C++ 版相同：预计算零点修正、偏置、定点量化、激活裁剪和写回。

## 构建和板测

```sh
make EXAMPLE=ch585_deep_opt DEEP_OPT_VARIANT=node2_weight_correction_asm_split -j6
```

构建已通过。HEX：`obj/ch585_deep_opt/node2_weight_correction_asm_split/O2/TFLM-Platform-CH585.hex`。本变体的节点 2 反汇编保存在 `node2_weight_correction_asm_split.asm`。

启动行应为 `variant=node2_weight_correction_asm_split`。烧录命令：

```sh
./flash/flash_ch58x.sh flash/CH585_USB_ISP.INI obj/ch585_deep_opt/node2_weight_correction_asm_split/O2/TFLM-Platform-CH585.hex
picocom -b 115200 /dev/ttyACM0
```

## 板测结果

两种输入均通过 11 节点逐节点校验，run 2–6 数据一致。相比 C++ 当前最佳版本：

| 指标 | C++ 对照 | 本候选 | 变化 |
|---|---:|---:|---:|
| 节点 2 | 8,542,963 ticks | 8,759,750 ticks | 慢 216,787 ticks（2.54%） |
| Invoke | 31,682,747 ticks | 31,899,534 ticks | 慢 216,787 ticks（0.68%） |

逐节点摘要见 `board_log.txt`。注意：用户粘贴的节点行合计比固件打印的 `node_ticks` 多 20,000 ticks，节点 1 行可能有抄录差异；节点 2 与 Invoke 数据直接取自固件输出。正确性通过，但性能没有超过 C++ 版本，作为负结果归档。
