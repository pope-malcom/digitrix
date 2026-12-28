cmake_minimum_required(VERSION 3.13...3.27)

set(PICO_BOARD_HEADER_DIRS ${CMAKE_CURRENT_LIST_DIR}/boards)
set(PICO_BOARD digitrix)

# initialise the SDK based on PICO_SDK_PATH
# note: this must happen before project()
include(pico_sdk_import.cmake)

project(digitrix)

# initialise the Rasperry Pi Pico SKD
pico_sdk_init()

add_executable(hello_world
  hello_world.c
)

# Add pico_stdlib library
target_link_libraries(hello_world pico_stdlib)

# target_compile_definitions(hello_world PRIVATE
  # PICO_EMBED_XIP_SETUP=1
  # PICO_XOSC_STARTUP_DELAY_MULTIPLIER=64
  # PICO_BOOT_STAGE2_CHOOSE_GENERIC_03H=1
  # PICO_FLASH_SPI_CLKDIV=4
# )

pico_set_binary_type(hello_world copy_to_ram)

pico_enable_stdio_usb(hello_world 1)
pico_enable_stdio_uart(hello_world 0)

# create map/bin/uf2 file in addition to ELF
pico_add_extra_outputs(hello_world)
