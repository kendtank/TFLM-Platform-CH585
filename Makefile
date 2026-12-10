PROJECT := TFLM-Platform-CH585
CLEAN_DIR := $(if $(filter command line,$(origin EXAMPLE)),obj/$(EXAMPLE),obj)
EXAMPLE ?= hello_world
OPT ?= Os
TOOLCHAIN ?= /usr/share/MRS3/MRS-linux-x64/resources/app/resources/linux/components/WCH/Toolchain/RISC-V Embedded GCC15
PREFIX := $(TOOLCHAIN)/bin/riscv32-wch-elf-
ARCH := -march=rv32imc_zba_zbb_zbc_zbs_zicsr -mabi=ilp32
OBJDIR := obj/$(EXAMPLE)/$(OPT)
ELF := $(OBJDIR)/$(PROJECT).elf
HEX := $(ELF:.elf=.hex)
SDK := StdPeriphDriver
ISP := $(SDK)/libISP585.a

COMMON = $(ARCH) -$(OPT) -g -ffunction-sections -fdata-sections -fsigned-char
INCLUDES := -I. -I$(SDK)/inc -IRVMSIS
C_SOURCES := $(SDK)/CH58x_sys.c $(SDK)/CH58x_clk.c $(SDK)/CH58x_usbdev.c \
             platform/ch585/usb_cdc.c platform/ch585/c_runtime_hooks.c
ifeq ($(EXAMPLE),cdc_test)
C_SOURCES += tests/cdc_test/main.c
else ifneq ($(filter hello_world bark_benchmark bark_kernel_benchmark ch585_perf,$(EXAMPLE)),)
INCLUDES += -Itflm -Itflm/third_party/flatbuffers/include -Itflm/third_party/kissfft
TFLM_SOURCES := $(shell find tflm/tensorflow tflm/signal tflm/third_party -type f -name '*.cc')
CC_SOURCES := $(filter-out tflm/tensorflow/lite/micro/debug_log.cc \
               tflm/tensorflow/lite/micro/micro_time.cc \
               tflm/tensorflow/lite/micro/system_setup.cc,$(TFLM_SOURCES)) \
               $(wildcard platform/ch585/tflm_*.cc)
ifneq ($(filter bark_benchmark bark_kernel_benchmark,$(EXAMPLE)),)
CC_SOURCES += tests/$(EXAMPLE)/main.cc models/bark/random_int8/model_int8_data.cc \
              models/bark/trained_int8/bark_model_data.cc
else ifeq ($(EXAMPLE),ch585_perf)
CC_SOURCES += tests/ch585_perf/main.cc models/bark/random_int8/model_int8_data.cc
else
CC_SOURCES += src/hello_world/main.cc models/hello_world/hello_world_float_model_data.cc
endif
C_SOURCES += $(shell find tflm/third_party -type f -name '*.c')
else
$(error EXAMPLE must be cdc_test, hello_world, bark_benchmark, bark_kernel_benchmark or ch585_perf)
endif

ifeq ($(EXAMPLE),bark_kernel_benchmark)
COMMON += -DSYSCLK_FREQ=CLK_SOURCE_HSE_PLL_78MHz -DFREQ_SYS=78000000
endif

ifeq ($(EXAMPLE),ch585_perf)
PERF_VARIANT ?= baseline
ifeq ($(PERF_VARIANT),baseline)
ARCH := -march=rv32imc_zicsr -mabi=ilp32
COMMON += -DCH585_PERF_VARIANT_ID=0
else ifeq ($(PERF_VARIANT),b)
ARCH := -march=rv32imc_zba_zbb_zbc_zbs_zicsr -mabi=ilp32
COMMON += -DCH585_PERF_VARIANT_ID=1
else ifeq ($(PERF_VARIANT),bxw)
ARCH := -march=rv32imc_zba_zbb_zbc_zbs_xw_zicsr -mabi=ilp32
COMMON += -DCH585_PERF_VARIANT_ID=2
else
$(error PERF_VARIANT must be baseline, b or bxw)
endif
COMMON += -DSYSCLK_FREQ=CLK_SOURCE_HSE_PLL_78MHz -DFREQ_SYS=78000000
OBJDIR := obj/$(EXAMPLE)/$(PERF_VARIANT)/$(OPT)
CLEAN_DIR := obj/$(EXAMPLE)/$(PERF_VARIANT)
ELF := $(OBJDIR)/$(PROJECT).elf
HEX := $(ELF:.elf=.hex)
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
