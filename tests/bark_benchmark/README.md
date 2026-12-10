# CH585 Bark INT8 推理基准

这次板测用同一批 Log-Mel 比较随机权重版 `random_int8` 与训练权重版 `trained_int8`，为后续性能实验记录基线。

## 复现方法

在工程根目录编译。开发板进入 USB ISP 模式后执行烧录命令，再打开重新枚举的串口。

```bash
make -j8 EXAMPLE=bark_benchmark
./flash/flash_ch58x.sh flash/CH585_USB_ISP.INI obj/bark_benchmark/Os/TFLM-Platform-CH585.hex
picocom -b 115200 /dev/ttyACM0
```

- 本次使用 WCH GCC 15、`-Os`，板上计时钟频率为 `62,400,000 Hz`。
- 固件内置 `outdoor_braking_13s_545ms` 的前 10 段 Log-Mel。每段为 `53 × 40` 个 `int16_t`，单位是 `dB × 100`，输入合计占用 Flash `42,400` 字节。
- 固件等串口打开后开始测试。每个模型先用第 1 段预热一次，再依次测量第 1 至 10 段。平均值只统计正式测量。
- Log-Mel 标准化在计时前完成。三项计时分别覆盖输入 INT8 量化、TFLM `Invoke()` 和输出反量化。输入和输出量化参数从各自模型读取。
- 每段输出 `row,clip,quantize_us,invoke_us,dequantize_ns,score_ppm`。`score_ppm` 是反量化分数乘以 `1,000,000` 后取整，`bark_benchmark: done` 表示两版都已完成。

## 板测结果

| 模型 | 平均量化（µs） | 平均推理（µs） | 平均反量化（ns） | Arena 实际使用（字节） |
| --- | ---: | ---: | ---: | ---: |
| 随机权重版 | 35,288 | 3,587,476 | 16,762 | 13,564 |
| 训练权重版 | 33,903 | 3,587,135 | 16,762 | 13,596 |

两版平均推理时间都约为 **3.59 秒**，相差 **341 µs（约 0.01%）**。推理占三项计时总和的 99% 以上。如果目标是每 545 ms 处理一段音频，当前单次推理耗时约为该预算的 6.6 倍。

后续实验可以先记录各算子的耗时，定位 `Invoke()` 中最耗时的部分。对比优化前后时，可沿用本次输入、时钟和预热规则，并记录编译选项。
