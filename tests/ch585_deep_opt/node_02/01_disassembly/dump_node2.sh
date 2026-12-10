#!/usr/bin/env bash
set -euo pipefail
repo_root="$(cd "$(dirname "$0")/../../../.." && pwd)"
tool_prefix="${TOOLCHAIN:-/usr/share/MRS3/MRS-linux-x64/resources/app/resources/linux/components/WCH/Toolchain/RISC-V Embedded GCC15}/bin/riscv32-wch-elf-"
elf="${1:-$repo_root/obj/ch585_deep_opt/O2/TFLM-Platform-CH585.elf}"
out="${2:-$repo_root/tests/ch585_deep_opt/node_02/01_disassembly/node2_evalconv.asm}"
read -r address size symbol < <("${tool_prefix}nm" -S -C --defined-only "$elf" | python3 -c '
import re, sys
for line in sys.stdin:
    fields = line.split(maxsplit=3)
    if len(fields) == 4 and "EvalConv<2, 12, 24, false>" in fields[3]:
        print(fields[0], fields[1], fields[3]); break
else:
    raise SystemExit("node 2 EvalConv symbol not found")
')
start=$((16#$address))
end=$((start + 16#$size))
"${tool_prefix}objdump" -d -C --start-address="$start" --stop-address="$end" "$elf" > "$out"
printf 'Wrote %s (%s, %s bytes)\n' "$out" "$symbol" "$size"
