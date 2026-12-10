# E02 四输出通道累加实验

## 目标与对照

对节点 2 的 pointwise convolution，每个像素使用同一组 12 个输入计算 24 个输出通道。此变体每轮同时累加 4 个输出通道，复用输入值，检查减少输入加载是否值得寄存器压力。

本轮对照采用已测得的 `node2_quant_inline`（量化内联）版本；本变体保留相同量化路径，只更改输出通道分块由 2 改成 4。基线量化内联版 run 2–6 节点 2 均值为 9,078,316 ticks，Invoke 为 32,218,100 ticks。

## 构建

```sh
make EXAMPLE=ch585_deep_opt DEEP_OPT_VARIANT=node2_four_outputs -j6
```

HEX：`obj/ch585_deep_opt/node2_four_outputs/O2/TFLM-Platform-CH585.hex`。

启动后应看到 `variant=node2_four_outputs`，且 `validation=pass input=quantized_zero` 与 `validation=pass input=int8_pattern` 都通过。之后固件输出 run 2–6 的逐节点 ticks 和 Invoke ticks。

## 编译检查

节点 2 实现位于 `pointwise_conv.h` 的 `CH585_NODE2_FOUR_OUTPUTS` 分支。候选函数反汇编保存在 `node2_four_outputs.asm`。编译成功，固件 text 为 132,640 字节、RAM 静态占用统计为 36,760 字节。

## 板测结果

CH585、78 MHz、WCH GCC 15、`-O2`、`rv32imc_zba_zbb_zbc_zbs_zicsr`；量化零输入，预热 1 次，统计 run 2–6。`quantized_zero` 和 `int8_pattern` 的逐节点校验均通过。

| 版本 | 节点 2 ticks | Invoke ticks |
|---|---:|---:|
| `node2_quant_inline`（双输出） | 9,078,316 | 32,218,100 |
| `node2_four_outputs` | 9,162,909 | 32,302,693 |

四输出版本节点 2 慢约 0.93%，整网 Invoke 慢约 0.26%。这是负结果，不作为当前优选实现。完整摘要见 `board_log.txt`。
