# u8g2 display demo example for ch32fun

This is a demonstration of how to use [u8g2](https://github.com/olikraus/u8g2) graphic library with [ch32fun](https://github.com/cnlohr/ch32fun) framework that provides environment for developing for RiscV MSUs made by WCH including all CH32 line and most of CH5xx.

This particular demo is set for use with ST7920 128x64 display in SPI mode and CH570/2 MCU.

Example can be easily adapted for use with any of supported MCUs, look for SPI or I2C examples in ch32fun.

To use different display you will need to make changes to ``u8g2_Setup`` function and include corresponding ``.c`` file in ``U8G2_FILES`` in the ``Makefile``.

## Using this example as is

Clone this repository pulling all submodules automatically:

``git clone https://github.com/monte-monte/u8g2-ch32fun-example/ --recursive``

or pull submodules manually after:

``git submodule update --init --recursive``

then type ``make`` in the terminal with CH570 connected, it will flash the demo.

Connect the display in such manner:

- VCC - 5V
- GND - GND
- V0 - contrast potentiometer, needs to be added if not present on board
- RS - PA4 (SPI_CS)
- R/W - PA7 (SPI_MOSI)
- E - PA5 (SPI_CLK)
- RST - PA10
- BLA - 5V or 3.3V for backlight
- BLK - GND
