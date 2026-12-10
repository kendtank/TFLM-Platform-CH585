# CH585 指令集性能实验

本实验单独测试 CH585 编译目标参数对 Bark 随机权重模型推理耗时的影响。每次固件只包含 `random_int8` 一个模型，输入固定为模型输入量化参数的 `zero_point`（量化后的实数 0）。训练模型和 Log-Mel 样本不参与本实验。

## 对照组

三组均使用 CH585、78 MHz、WCH GCC 15.2.0、`-O2`、同一模型、同一优化内核和同一量化零输入。每组先验证全部 11 个节点（22,154 个 INT8 输出值），然后预热参考和优化路径，再交替测量 10 轮。串口输出不在计时区间内。

| 变体 | 编译 ISA | 用途 |
|---|---|---|
| `baseline` | `rv32imc_zicsr` | 不启用 B 扩展的对照组 |
| `b` | `rv32imc_zba_zbb_zbc_zbs_zicsr` | 增加标准 B 扩展子集 |
| `bxw` | `rv32imc_zba_zbb_zbc_zbs_xw_zicsr` | 在 B 组基础上增加 WCH `xw` |

构建目录按变体隔离，避免不同 ISA 复用目标文件。分别构建、烧录并记录串口中的 `average` 行：

```sh
make EXAMPLE=ch585_perf PERF_VARIANT=baseline OPT=O2 -j6
make EXAMPLE=ch585_perf PERF_VARIANT=b OPT=O2 -j6
make EXAMPLE=ch585_perf PERF_VARIANT=bxw OPT=O2 -j6
```

HEX 路径：

- `obj/ch585_perf/baseline/O2/TFLM-Platform-CH585.hex`
- `obj/ch585_perf/b/O2/TFLM-Platform-CH585.hex`
- `obj/ch585_perf/bxw/O2/TFLM-Platform-CH585.hex`

## 当前构建检查

三种变体均已在本机完整编译、链接。ELF 的 RISC-V 架构属性与变体匹配；B 变体在卷积和深度卷积热路径中实际生成了 B 指令（反汇编中共检查到 44 条相关指令，分布在 7 个优化内核函数）。`bxw` ELF 带有 `xw2p0` 架构属性；相对 `b` 变体，卷积和深度卷积热路径中多出 3 条 16 位 `.insn` 编码，WCH 工具链自带的标准反汇编器无法解码它们。

逐个烧录时使用对应 HEX：

```sh
./flash/flash_ch58x.sh flash/CH585_USB_ISP.INI obj/ch585_perf/baseline/O2/TFLM-Platform-CH585.hex
./flash/flash_ch58x.sh flash/CH585_USB_ISP.INI obj/ch585_perf/b/O2/TFLM-Platform-CH585.hex
./flash/flash_ch58x.sh flash/CH585_USB_ISP.INI obj/ch585_perf/bxw/O2/TFLM-Platform-CH585.hex
```

| 变体 | Text / B | Data / B | BSS / B |
|---|---:|---:|---:|
| baseline | 133,808 | 564 | 32,412 |
| b | 132,412 | 564 | 32,412 |
| bxw | 131,316 | 564 | 32,412 |

上表是构建尺寸，不代表速度收益。板上实测完成后，在此记录串口平均值：

| 变体 | 参考内核平均 / us | 优化内核平均 / us | 加速比 | 节点校验 |
|---|---:|---:|---:|---|
| baseline | 2,060,445 | 455,313 | 4.525× | 通过 |
| b | 2,020,246 | 415,152 | 4.866× | 通过 |
| bxw | 2,042,080 | 415,060 | 4.920× | 通过 |

测试板实测结果显示，启用标准 B 扩展后，优化内核耗时相比 baseline 减少约 8.8%。在 B 基础上增加 WCH `xw` 后只减少 92 us（约 0.02%），当前测量未显示有明显额外收益。因此 Makefile 的普通 CH585 构建默认启用 B 扩展，`ch585_perf` 的三个对照配置仍可通过 `PERF_VARIANT` 独立选择。

三种配置都使用相同的随机权重模型、量化零输入和优化内核。结果反映的是不同编译 ISA 对两条执行路径的影响；`speedup` 是参考路径耗时除以优化路径耗时。
