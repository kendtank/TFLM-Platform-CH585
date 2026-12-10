# Bark Kernel Benchmark

本目录是 Bark INT8 模型的独立内核基准测试，包含 CH582F 实验中选定的优化组合，并与 TFLM 参考内核逐项核对输出。该测试不依赖 `tests/bark_benchmark`。

## 本次板测配置

- 芯片：CH585
- 系统时钟：78 MHz（启动时通过 `SetSysClock(SYSCLK_FREQ)` 配置）
- 编译：WCH GCC 15，`-O2`
- 模型：`random_int8`、`trained_int8`
- Log-Mel 输入：10 段，`outdoor_braking_13s_545ms_logmel_reference.hpp`
- 每个模型在测量前分别预热参考和优化路径；预热结果不计入平均值
- 节点验证：每个模型均通过，11 个节点、共 22,154 个 INT8 值

## 实测结果

单位为微秒（us）。

### 10 段 Log-Mel 输入

| 模型 | 参考内核平均 | 优化内核平均 | 加速比 |
|---|---:|---:|---:|
| random_int8 | 2,065,251 | 459,978 | 4.490× |
| trained_int8 | 2,065,519 | 460,267 | 4.488× |

### 固定零输入

输入张量每个元素设为输入量化参数的 `zero_point`，即量化后的实数 0。每个模型先预热，再测 10 轮；参考和优化内核交替先后顺序。输入准备不计入推理时间。

| 模型 | 参考内核平均 | 优化内核平均 | 加速比 | 优化输出 INT8 |
|---|---:|---:|---:|---:|
| random_int8 | 2,060,446 | 455,227 | 4.526× | 0 |
| trained_int8 | 2,065,510 | 460,282 | 4.487× | -127 |

固定零输入的 10 次输出时间在串口记录中完全相同。当前结果显示，这两组输入下的优化路径耗时接近；但跨芯片比较仍应使用相同模型、相同固定输入、相同内核组合和相同编译优化级别，并核实各板实际系统时钟。

## 烧录测试

```sh
make EXAMPLE=bark_kernel_benchmark OPT=O2 -j4
```

生成文件：`obj/bark_kernel_benchmark/O2/TFLM-Platform-CH585.hex`
