# CH585 Bark INT8 推理基准

这次板测用同一批 Log-Mel 比较随机权重版 `random_int8` 与训练权重版 `trained_int8`，为后续性能实验记录基线。

## 复现方法

在工程根目录编译。开发板进入 USB ISP 模式后执行对应频率的烧录命令，再打开重新枚举的串口。

### 62.4 MHz 基线

```bash
make -j8 EXAMPLE=bark_benchmark
./flash/flash_ch58x.sh flash/CH585_USB_ISP.INI obj/bark_benchmark/Os/TFLM-Platform-CH585.hex
picocom -b 115200 /dev/ttyACM0
```

### 78 MHz 对照

```bash
make -j8 EXAMPLE=bark_benchmark OBJDIR=obj/bark_benchmark/78mhz-Os \
  'ARCH=-march=rv32imc_zicsr -mabi=ilp32 -DSYSCLK_FREQ=CLK_SOURCE_HSE_PLL_78MHz -DFREQ_SYS=78000000'
./flash/flash_ch58x.sh flash/CH585_USB_ISP.INI obj/bark_benchmark/78mhz-Os/TFLM-Platform-CH585.hex
picocom -b 115200 /dev/ttyACM0
```

### 共同条件

- 两次均使用 WCH GCC 15 和 `-Os`。串口首行的 `clock_hz` 分别为 `62400000` 和 `78000000`。
- 固件内置 `outdoor_braking_13s_545ms` 的前 10 段 Log-Mel。每段为 `53 × 40` 个 `int16_t`，单位是 `dB × 100`，输入合计占用 Flash `42,400` 字节。
- 固件等串口打开后开始测试。每个模型先用第 1 段预热一次，再依次测量第 1 至 10 段。平均值只统计正式测量。
- Log-Mel 标准化在计时前完成。三项计时分别覆盖输入 INT8 量化、TFLM `Invoke()` 和输出反量化。输入和输出量化参数从各自模型读取。
- 每段输出 `row,clip,quantize_us,invoke_us,dequantize_ns,score_ppm`。`score_ppm` 是反量化分数乘以 `1,000,000` 后取整，`bark_benchmark: done` 表示两版都已完成。

## 板测结果

| 系统时钟 | 模型 | 平均量化（µs） | 平均推理（µs） | 平均反量化（ns） | Arena 实际使用（字节） |
| ---: | --- | ---: | ---: | ---: | ---: |
| 62.4 MHz | 随机权重版 | 35,288 | 3,587,476 | 16,762 | 13,564 |
| 62.4 MHz | 训练权重版 | 33,903 | 3,587,135 | 16,762 | 13,596 |
| 78 MHz | 随机权重版 | 34,899 | 3,553,570 | 16,679 | 13,564 |
| 78 MHz | 训练权重版 | 33,512 | 3,553,251 | 16,679 | 13,596 |

系统时钟提高 25% 后，随机版平均 `Invoke()` 耗时减少 33.906 ms，训练版减少 33.884 ms，两者均约 **0.94%**。两档频率下，每个模型的 10 段 `score_ppm` 逐段一致。78 MHz 下单次推理仍需约 3.55 秒，是 545 ms 处理预算的约 6.5 倍。

**待验证的假设**

链接结果显示，卷积代码和模型权重都位于 Flash，两档频率也使用相同的 SDK Flash 配置。如果 `Invoke()` 的时间主要花在从 Flash 取指或读取权重，CPU 提频带来的收益就可能有限。目前还未单独测量 Flash 访问的影响。

后续实验可以先记录各算子的耗时，定位 `Invoke()` 中最耗时的部分。对比优化前后时，可沿用本次输入、时钟和预热规则，并记录编译选项。
