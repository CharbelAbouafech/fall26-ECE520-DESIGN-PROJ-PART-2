# ECE 520/L - Design Project Part 2: SPI Sensor SoC Integration

**Author: Charbel Abou Afech**

## Overview

This part puts the SPI master from Part 1 inside a custom AXI4-Lite IP and connects it to the Zynq processor on the Zybo Z7-10. The SPI pins go to PMOD port JA, where the PMOD ALS light sensor is plugged in. A C program in Vitis reads the light level and prints it on the serial terminal.

## Design Summary

The spi_controller IP has seven registers that the processor can read and write. They hold the revision number, a software reset, the enable and start bits, the busy and done status, the transmit data, the received data, and the clock divider. Start and software reset clear themselves after one clock, and done stays set until software reads the status register.

The block design has the Zynq processor, an AXI Interconnect, a reset block, and the spi_controller IP, all running on a 50 MHz clock. The XDC file places the four SPI pins on the top row of PMOD JA.

The C program shows a menu that can do a single read, enable or disable the SPI, print all the registers, change the clock divider, take 16 readings and show the min, average, and max, and do a software reset. The light level is taken from bits 12 to 5 of the received data.

## Verification and Results

tb_spi_controller_v1_0 tests the IP through the AXI bus with a model of the light sensor. It checks the reset values, the revision register, the clock divider, a full transfer, the done bit clearing after a read, start with the SPI disabled, start while busy, the software reset, and the unused bits. All checks passed.

On the board, every menu option worked and the light level changed with the light on the sensor.

<img width="882" height="1284" alt="Screenshot 2026-12-07 145243" src="https://github.com/user-attachments/assets/bd9a643e-2814-44fd-af4d-4403a88e4213" />

<img width="750" height="1288" alt="Screenshot 2026-12-07 145246" src="https://github.com/user-attachments/assets/193e55b0-941e-40fc-a3bd-68f726166a95" />






## Known Issues or Limitations

No issues. The design works as intended.

## References

Course lecture materials for ECE 520/L.
