# CH585 深度算子优化

本目录是后续 CH585 深度优化工作的独立区域。随机权重模型 `random_int8` 固定作为分析对象；构建固定使用 WCH GCC 15、`-O2`、标准 B 扩展子集（`Zba/Zbb/Zbc/Zbs`）和 78 MHz。逐节点分析输入固定为模型输入量化参数表示的实数 0。已有优化内核复制到本目录，之后的 C/C++、脚本和手写汇编实验均在此目录内迭代，避免依赖其他 benchmark 目录。

## 逐节点计时固件

```sh
make EXAMPLE=ch585_deep_opt DEEP_OPT_VARIANT=baseline -j6
```

基线 HEX：`obj/ch585_deep_opt/O2/TFLM-Platform-CH585.hex`。首个量化内联实验用 `make EXAMPLE=ch585_deep_opt DEEP_OPT_VARIANT=node2_quant_inline -j6` 构建，HEX 位于 `obj/ch585_deep_opt/node2_quant_inline/O2/TFLM-Platform-CH585.hex`。烧录并打开 USB CDC 串口：

```sh
./flash/flash_ch58x.sh flash/CH585_USB_ISP.INI obj/ch585_deep_opt/O2/TFLM-Platform-CH585.hex
picocom -b 115200 /dev/ttyACM0
```

固件使用与既有 `bark_kernel_benchmark` 相同的优化算子组合，预热 1 次后采集第 2–6 轮，每轮输出 11 个节点的 `profile_node` 和整轮 `profile_total` CSV 行。节点计时启用时会带来少量 profiler 开销；这些数据用于确定热点和排序，整网正式性能仍需在关闭逐节点计时的 benchmark 中测量。

当前默认构建已将权重和零点修正扩展到模型中的所有普通卷积节点；Depthwise 的完整窗口路径本来就采用预计算修正，边缘填充窗口仍使用有效范围内的原始偏移计算。启动行标记为 `variant=all_conv_weight_correction`。对比固件会对全部 11 个节点逐节点比较参考输出和优化输出，打印每个节点的 `max_abs_diff` 与 `mismatches`；任意 INT8 输出不同都会报错停止。之后用量化零输入分别测参考路径和优化路径，每条路径预热 1 次并统计 run 2–6，日志中分别标记为 `reference_node` 和 `profile_node`。本轮两个校验输入的 22,154 个元素均逐元素一致；对比此前相同全图 C2 内核组合，整网 Invoke 快约 3.49%。节点 6 慢约 2.82%，所以当前收益并非每层都一致。完整节点结果、有效对照和局限见 `all_conv_weight_correction/README.md` 与 `board_log.txt`。参考路径对优化路径约 5.05 倍的结果包含此前已有的多算子优化，不能单独归因于权重修正。

本轮 HEX：`obj/ch585_deep_opt/O2/TFLM-Platform-CH585.hex`。重新构建：

```sh
make EXAMPLE=ch585_deep_opt DEEP_OPT_VARIANT=baseline -j6
```

最终配置热力图已由归档板测日志生成：`all_conv_weight_correction/optimized_heatmap.svg`。入口文档可直接引用此 SVG；重生成命令和节点排名见该实验目录的 README。

保存完整串口日志后生成热力图和排序表：

```sh
mkdir -p build/ch585-deep-opt
script -q -f -c 'picocom -b 115200 /dev/ttyACM0' build/ch585-deep-opt/random-int8-profile.log
python3 tests/ch585_deep_opt/heatmap.py build/ch585-deep-opt/random-int8-profile.log \
  --svg build/ch585-deep-opt/random-int8-heatmap.svg
```

分析脚本默认跳过预热轮，统计 run 2–6 的平均值；也可以指定其他连续的完整轮次：

```sh
python3 tests/ch585_deep_opt/heatmap.py build/ch585-deep-opt/random-int8-profile.log \
  --first-run 2 --runs 5 --svg build/ch585-deep-opt/random-int8-heatmap.svg
```

## 节点 2 实验

节点 2 的结果索引位于 `node_02/README.md`。量化内联实验 `node2_quant_inline` 是固定对照；当前最快 C++ 实现是 `node2_weight_correction`，节点 2 比固定对照快约 5.90%，Invoke 快约 1.66%，两种校验输入均通过。相对上一最佳 `node2_split_accum4_full`，节点 2 快约 1.99%，Invoke 快约 0.54%。板测明细见 `node_02/README.md`。节点 2 的内联汇编候选 `node2_weight_correction_asm` 已通过两组输入校验，但比当前最快 C++ 慢约 0.76%（节点 2）和 0.20%（Invoke），作为负结果归档；当前最快仍是 `node2_weight_correction`。首个汇编变体已完成板测且结果略慢；第二个汇编候选 `node2_weight_correction_asm_split` 采用偶/奇累加链和成对预加载，也已通过校验但比 C++ 慢约 2.54%（节点 2）和 0.68%（Invoke）。两轮汇编结果汇总见 `node_02/04_inline_asm/README.md`。

## 实验文件

- `main.cc`：CH585 随机模型逐节点计时固件。
- `operators.h`：参考/优化内核注册、节点计时分派及节点计数。
- `pointwise_conv.h`、`depthwise_fast.h`、`mean_fast.h`：当前采用的优化内核初始版本，基于此前已通过逐节点校验的实现复制而来。
- `heatmap.py`：解析串口 CSV，汇总每节点平均时间/占比并生成 SVG 热力图。

后续每次优化尽量一次只改一个节点或一个实现因素，保留基准数据，并先逐节点比较输出正确性，再测耗时和代码尺寸。汇编文件、C/C++ 变体和采集日志均放在本目录或其对应的 `build/ch585-deep-opt/` 产物目录中。

## CH585 指令集资料边界

CH585 产品页标明内核为青稞 RISC-V3C，支持 RV32IMBC 和自扩展指令。青稞 V3 微处理器手册的 1.1 节说明 V3B/V3C 的 XW 扩展：面向字节/半字操作的压缩指令；手册还提到 V3B/C 的内存拷贝指令，并要求具体用法参考配套库/工具链。手册没有列出 INT8 点积/向量 MAC 指令，因此本项目不假设存在可用的 INT8 点积指令。若后续在 MRS 头文件、编译器文档或反汇编中发现其他 CH585 专用指令，再单独验证其语义和支持范围。

WCH 官方入口：[CH585 产品页](https://www.wch.cn/products/CH585.html)的“开发资料”提供 CH585 数据手册；在 WCH 官网“资料下载”搜索 `QingKeV3_Processor_Manual.PDF`，或打开[青稞 V3 处理器手册下载页](https://www.wch.cn/downloads/QingKeV3_Processor_Manual_PDF.html)。查 CH585 对应内核扩展看 V3 手册，不要把 V4 手册的指令/工具链能力直接套用到 V3C。
