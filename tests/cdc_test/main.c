#include "CH58x_common.h"
#include "platform/ch585/usb_cdc.h"

int main(void)
{
    static const uint8_t message[] = "CH585 CDC ready\r\n";
    SetSysClock(SYSCLK_FREQ);
    CDC_Init();
    for (;;) {
        if (CDC_IsReady()) {
            CDC_Send(message, sizeof(message) - 1);
        }
        mDelaymS(1000);
    }
}
