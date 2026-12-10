#!/bin/sh

TOOL_DIR=/home/kend/Guanxin/work/CH58X/WCHISPTool_CMD/Linux

fail() {
    printf '\n烧录失败：%s\n' "$1" >&2
    exit 1
}

[ "$#" -eq 2 ] || fail "用法：$0 配置文件.INI 固件.hex"
[ -f "$1" ] && [ -r "$1" ] || fail "配置文件不存在或不可读取：$1"
[ -f "$2" ] && [ -r "$2" ] || fail "固件文件不存在或不可读取：$2"
INI=$(realpath -- "$1") || fail "无法解析配置路径：$1"
HEX=$(realpath -- "$2") || fail "无法解析固件路径：$2"

cd "$TOOL_DIR" || fail "无法进入工具目录：$TOOL_DIR"
[ -x ./bin/x64/WCHISPTool_CMD ] || fail '烧录工具不存在或不可执行。'

set -- /dev/ch37x*
[ "$#" -eq 1 ] && [ -c "$1" ] || fail '未检测到唯一的 ISP 设备，请按住 BOOT 插入开发板。'
DEVICE=$1
[ -r "$DEVICE" ] && [ -w "$DEVICE" ] || fail "当前用户无法读写设备 $DEVICE。"

printf '工具目录：%s\n设备：%s\n配置：%s\n固件：%s\n\n' "$TOOL_DIR" "$DEVICE" "$INI" "$HEX"
if ./bin/x64/WCHISPTool_CMD -p "$DEVICE" -c "$INI" -o program -f "$HEX"; then
    printf '\n烧录成功（工具返回码 0）。\n'
else
    status=$?
    printf '\n烧录失败（工具返回码 %s），请查看上面的工具输出。\n' "$status" >&2
    exit "$status"
fi
