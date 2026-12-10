# 节点 2：双输出的分裂累加链

## 实验目的

以已测通过的 `node2_quant_inline` 为对照，保持每次处理两个输出通道及量化内联不变，把每个输出通道的 12 项点积拆成偶数项和奇数项两条累加链，最后相加。这样尝试减少单个累加器的串行依赖；是否有收益以板测为准。

## 构建与烧录

```sh
make EXAMPLE=ch585_deep_opt DEEP_OPT_VARIANT=node2_split_accum -j6
```

HEX：`obj/ch585_deep_opt/node2_split_accum/O2/TFLM-Platform-CH585.hex`。

启动标识应为 `variant=node2_split_accum`。固件会先分别对 `quantized_zero` 和 `int8_pattern` 执行 11 节点逐节点 reference 比较；两项都显示 `validation=pass` 后才会测速。烧录此 HEX 并回传从启动标识至 `ch585_deep_opt: pass` 的完整串口日志：

```sh
./flash/flash_ch58x.sh flash/CH585_USB_ISP.INI obj/ch585_deep_opt/node2_split_accum/O2/TFLM-Platform-CH585.hex
picocom -b 115200 /dev/ttyACM0
```

## 板测结果

CH585、78 MHz、WCH GCC 15、`-O2`、`rv32imc_zba_zbb_zbs_zicsr`；量化零输入，预热 1 次，统计 run 2–6。`quantized_zero` 与 `int8_pattern` 两种输入均逐节点校验通过。

| 版本 | 节点 2 ticks | 节点 2 ms | Invoke ticks | Invoke ms |
|---|---:|---:|---:|---:|
| `node2_quant_inline` | 9,078,316 | 116.389 | 32,218,100 | 413.053 |
| `node2_split_accum` | 9,501,399 | 121.813 | 32,639,041 | 418.449 |

分裂版节点 2 慢 423,083 ticks（约 4.66%），Invoke 慢 420,941 ticks（约 1.31%）。这是负结果，不作为优选版本。

## 汇编观察

对照版内层循环每轮处理 4 个输入，共 3 次循环；本变体每轮处理 2 个输入，共 6 次循环。分裂版有四个独立部分和累加器，但循环分支与索引更新次数翻倍。这个差异是下一版“保留分裂累加、每轮处理 4 个输入”的实验依据，尚不能单独证明变慢的全部原因。反汇编见 `node2_split_accum.asm`。
