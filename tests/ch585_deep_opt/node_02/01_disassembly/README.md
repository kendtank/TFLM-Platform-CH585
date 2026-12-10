# E01 基线汇编检查

检查固件 `obj/ch585_deep_opt/O2/TFLM-Platform-CH585.elf` 中的 `pointwise::EvalConv<2, 12, 24, false>`。该符号内含节点 2 专用模板实例，可观察参数检查、循环主体、寄存器使用和 spill。

复现命令：

```sh
TOOLCHAIN='/usr/share/MRS3/MRS-linux-x64/resources/app/resources/linux/components/WCH/Toolchain/RISC-V Embedded GCC15/bin/riscv32-wch-elf-'
"${TOOLCHAIN}nm" -S -C obj/ch585_deep_opt/O2/TFLM-Platform-CH585.elf | rg 'EvalConv<2, 12, 24, false>'
"${TOOLCHAIN}objdump" -d -C --start-address=0xddf8 --stop-address=0xe150 obj/ch585_deep_opt/O2/TFLM-Platform-CH585.elf
```

当前 ELF 中该函数栈帧为 304 字节，包含参数/形状验证、寄存器保存和循环状态；仅凭栈帧大小不能认定热循环发生 spill。后续需重点找到像素/输出通道/输入通道三层热循环，核对 `mul`、`add`、`sh2add`、加载和循环分支，以及循环内是否有栈读写。ELF 重编译后地址可能改变，应以 `nm` 输出更新 objdump 地址。

## 已检查结果（当前 ELF）

- `dump_node2.sh` 使用 `nm -S -C` 查找 demangle 后的模板符号，并成功生成 `node2_evalconv.asm`；重新编译固件后应重新运行脚本，不要沿用旧地址。
- 节点函数大小为 `0x358` 字节，序言建立 304 字节栈帧。这个数包含参数/形状验证及寄存器保存，不能直接当作热循环 spill 的证据。
- 节点 2 的乘加主体位于 `e032`–`e09e`：每轮取 4 个输入值，同时算 2 个输出通道，生成 8 条 `mul` 和相应累加；内层按 4 个输入循环，共 3 次。这里没看到 INT8 dot-product 指令，也没看到内层归约循环的栈读写。
- 但输出量化路径每个输出通道调用一次 `MultiplyByQuantizedMultiplier`（`e0be`、`e0ea`）。这个函数调用以及双通道分块的装载/循环开销值得量化评估。先确认这些时间占比，再决定实验；不能只凭反汇编判断总体收益。
- 节点总共 280 × 24 = 6,720 个输出值，因此按当前形态会执行约 6,720 次量化函数调用。下一项可单独测“量化路径内联/专用化”，保持乘加循环不变；之后再试四输出通道累加，与 baseline 对照。

注意：行号/地址对应本次 ELF，重编译后会变化。`node2_evalconv.asm` 是脚本生成物。
