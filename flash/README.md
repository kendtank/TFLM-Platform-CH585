# CH585 USB ISP 烧录

从工程根目录执行。`flash_ch58x.sh` 使用本机的 `/home/kend/Guanxin/work/CH58X/WCHISPTool_CMD/Linux`，接收 INI 和 HEX 两个参数。随工程提供的 `CH585_USB_ISP.INI` 指定了 `MCUName=CH585`。

先让开发板进入 USB ISP 模式，再烧录固件。

```bash
./flash/flash_ch58x.sh flash/CH585_USB_ISP.INI obj/cdc_test/Os/TFLM-Platform-CH585.hex
```

烧录成功后等 USB CDC 重新枚举，再打开实际出现的串口。

```bash
ls -l /dev/ttyACM*
picocom -b 115200 /dev/ttyACM0
```

退出串口后，重新进入 USB ISP 模式，构建并烧录。
