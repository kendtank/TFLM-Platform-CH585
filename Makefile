PROJECT := TFLM-Platform-CH585
CLEAN_DIR := $(if $(filter command line,$(origin EXAMPLE)),obj/$(EXAMPLE),obj)
EXAMPLE ?= hello_world
OPT ?= Os
TOOLCHAIN ?= /usr/share/MRS3/MRS-linux-x64/resources/app/resources/linux/components/WCH/Toolchain/RISC-V Embedded GCC15
PREFIX := $(TOOLCHAIN)/bin/riscv32-wch-elf-
ARCH := -march=rv32imc_zicsr -mabi=ilp32
OBJDIR := obj/$(EXAMPLE)/$(OPT)
ELF := $(OBJDIR)/$(PROJECT).elf
HEX := $(ELF:.elf=.hex)
SDK := StdPeriphDriver
ISP := $(SDK)/libISP585.a

COMMON := $(ARCH) -$(OPT) -g -ffunction-sections -fdata-sections -fsigned-char
INCLUDES := -I. -I$(SDK)/inc -IRVMSIS
C_SOURCES := $(SDK)/CH58x_sys.c $(SDK)/CH58x_clk.c $(SDK)/CH58x_usbdev.c \
             platform/ch585/usb_cdc.c platform/ch585/c_runtime_hooks.c
ifeq ($(EXAMPLE),cdc_test)
C_SOURCES += tests/cdc_test/main.c
else ifeq ($(EXAMPLE),hello_world)
INCLUDES += -Itflm -Itflm/third_party/flatbuffers/include -Itflm/third_party/kissfft
TFLM_SOURCES := $(shell find tflm/tensorflow tflm/signal tflm/third_party -type f -name '*.cc')
CC_SOURCES := $(filter-out tflm/tensorflow/lite/micro/debug_log.cc \
               tflm/tensorflow/lite/micro/micro_time.cc \
               tflm/tensorflow/lite/micro/system_setup.cc,$(TFLM_SOURCES)) \
               $(wildcard platform/ch585/tflm_*.cc) \
               src/hello_world/main.cc models/hello_world/hello_world_float_model_data.cc
C_SOURCES += $(shell find tflm/third_party -type f -name '*.c')
else
$(error EXAMPLE must be cdc_test or hello_world)
endif

OBJECTS := $(addprefix $(OBJDIR)/,$(C_SOURCES:.c=.o) $(CC_SOURCES:.cc=.o) Startup/startup_CH585.o)
.DEFAULT_GOAL := all
.PHONY: all clean
all: $(HEX)

clean:
	$(RM) -r -- "$(CLEAN_DIR)"

$(ELF): $(OBJECTS) Ld/Link.ld $(ISP) Makefile
	"$(PREFIX)g++" $(ARCH) -nostartfiles --specs=nano.specs --specs=nosys.specs \
	  -T Ld/Link.ld -Wl,--gc-sections,--print-memory-usage,-Map=$(@:.elf=.map) \
	  $(OBJECTS) $(ISP) -lm -o $@
	"$(PREFIX)size" $@

$(HEX): $(ELF)
	"$(PREFIX)objcopy" -O ihex $< $@

$(OBJDIR)/%.o: %.c Makefile
	@mkdir -p $(@D)
	"$(PREFIX)gcc" $(COMMON) $(INCLUDES) -std=gnu99 -MMD -MP -c $< -o $@

$(OBJDIR)/%.o: %.cc Makefile
	@mkdir -p $(@D)
	"$(PREFIX)g++" $(COMMON) $(INCLUDES) -std=gnu++17 -fno-use-cxa-atexit -MMD -MP -c $< -o $@

$(OBJDIR)/%.o: %.S Makefile
	@mkdir -p $(@D)
	"$(PREFIX)gcc" $(COMMON) $(INCLUDES) -MMD -MP -c $< -o $@

-include $(OBJECTS:.o=.d)
