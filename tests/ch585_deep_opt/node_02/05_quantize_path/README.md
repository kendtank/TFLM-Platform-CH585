# E05 量化路径内联实验

## 假设

基线汇编显示，节点 2 的 6,720 个输出值各调用一次 `MultiplyByQuantizedMultiplier`。TFLM 将该函数标记为 noinline；本实验在节点 2 内联同一 int32 算法，测试减少函数调用的收益。乘加循环、模型、时钟和 ISA 保持不变。

内联实现位于 `quantize_inline.h`，按当前 TFLM 的 `TFLITE_SINGLE_ROUNDING` 配置走相同舍入路径。基线仍使用原始 TFLM 函数。候选函数逐输出通道用各自的 multiplier 和 shift，不假设缩放参数是常量。

## 构建和烧录

```sh
make EXAMPLE=ch585_deep_opt DEEP_OPT_VARIANT=node2_quant_inline -j6
```

烧录 `obj/ch585_deep_opt/node2_quant_inline/O2/TFLM-Platform-CH585.hex`。对应 ELF 位于同目录。基线构建使用 `make EXAMPLE=ch585_deep_opt DEEP_OPT_VARIANT=baseline -j6`，产物位于 `obj/ch585_deep_opt/O2/`；两种变体的目标文件相互隔离。

## 板上运行和日志

启动后先输出 `variant=node2_quant_inline`，并用 reference 分别校验 `quantized_zero` 和确定性 `int8_pattern` 输入下的 11 个节点。两次均显示 `validation=pass` 后，固件才以量化零输入预热并采集第 2–6 轮节点时间。

请回传从 `ch585_deep_opt variant=...` 到 `ch585_deep_opt: pass` 的完整串口日志。比较节点 2 的 run 2–6 平均 ticks，以及 `profile_total` 的总 ticks；时钟应为 78 MHz。若校验失败，固件会在性能采集前报告失败。

## 静态检查

候选反汇编保存在 `node2_quant_inline.asm`。当前模板函数体从基线的 `0x358` 增至 `0x4cc` 字节。匹配校验构建中，整个固件 text 从 131,792 增至 132,176 字节（增加 384 字节）；量化路径不再调用 `MultiplyByQuantizedMultiplier`，而是在调用点展开其算术。

## 板测结果

CH585 / 78 MHz / GCC 15 / `-O2` / `rv32imc_zba_zbb_zbc_zbs_zicsr`，量化零输入；两版本均先通过零输入和 int8 图样输入的 11 节点逐节点校验，随后采集 run 2–6。5 轮每项数值完全相同：

| 指标 | 基线 | 量化内联 | 变化 |
|---|---:|---:|---:|
| 节点 2 | 9,232,630 ticks (118.367 ms) | 9,078,316 ticks (116.389 ms) | -154,314 ticks (-1.67%) |
| Invoke | 32,372,414 ticks (415.031 ms) | 32,218,100 ticks (413.052 ms) | -154,314 ticks (-0.48%) |

基线 Invoke 为 415.031 ms，优化版为 413.052 ms。优化版节点 2 占 Invoke 的比例约 28.18%。在该输入下候选是正确且有小幅收益，但整网收益不足 0.5%，下一步应重点看节点 2 乘加循环，而不是继续只围绕量化尾部优化。
