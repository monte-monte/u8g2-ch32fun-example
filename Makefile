TARGET:=main

TARGET_MCU:=CH570
TARGET_MCU_PACKAGE:=CH570D

CH32FUN:=./ch32fun/ch32fun
MINICHLINK?=./ch32fun/minichlink

U8G2_SRC:=./u8g2/csrc
U8G2_FILES:=./u8g2/csrc/u8x8_d_st7920.c $(filter-out $(U8G2_SRC)/u8x8_d_%.c, $(wildcard $(U8G2_SRC)/*.c))

ADDITIONAL_C_FILES+=$(U8G2_FILES)
EXTRA_CFLAGS:=

LDFLAGS+=-Wl,--print-memory-usage

all : flash

include $(CH32FUN)/ch32fun.mk

flash : cv_flash
clean : cv_clean
