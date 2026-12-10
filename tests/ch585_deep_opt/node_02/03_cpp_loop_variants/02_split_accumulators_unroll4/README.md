# 节点 2：四输入步长的分裂累加链

## 实验目的

`node2_split_accum` 的板测节点 2 比 `node2_quant_inline` 慢约 4.66%。两版汇编显示，对照循环每轮处理 4 个输入、循环 3 次；分裂版每轮处理 2 个输入、循环 6 次。本实验保留四条部分和累加链，将循环步长改为 4，尝试在打断累加依赖链的同时恢复较少的循环次数。

## 构建与烧录

```sh
make EXAMPLE=ch585_deep_opt DEEP_OPT_VARIANT=node2_split_accum4 -j6
```

HEX：`obj/ch585_deep_opt/node2_split_accum4/O2/TFLM-Platform-CH585.hex`。

启动标识应为 `variant=node2_split_accum4`。固件先对 `quantized_zero` 和 `int8_pattern` 做 11 节点逐节点 reference 校验，通过后预热一次并采集 run 2–6。烧录并回传完整串口日志：

```sh
./flash/flash_ch58x.sh flash/CH585_USB_ISP.INI obj/ch585_deep_opt/node2_split_accum4/O2/TFLM-Platform-CH585.hex
picocom -b 115200 /dev/ttyACM0
```

## 改动范围与产物

只作用于节点 2 双输出点积的累加顺序和循环步长；量化内联、权重/输入、偏置与输出处理不变。反汇编保存在 `node2_split_accum4.asm`，构建 text 为 132,192 字节，RAM 静态统计为 36,760 字节。板测结果已归档在本目录 `board_log.txt`。