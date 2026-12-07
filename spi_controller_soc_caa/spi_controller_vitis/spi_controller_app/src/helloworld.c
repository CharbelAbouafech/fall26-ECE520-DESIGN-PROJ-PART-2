/******************************************************************************
 * helloworld.c
 * ECE 520L Fall 2026 - Design Project Part 2: SPI Sensor SoC Integration
 * Charbel Abou Afech
 *
 * Menu program for the AXI-Lite SPI Controller IP and the PMOD ALS on JA.
 * Serial terminal: 115200 baud.
 *****************************************************************************/

#include "platform.h"
#include "xil_printf.h"
#include "xil_io.h"
#include "sleep.h"

// Register map (handout section 5)
#define SPI_CTRL_BASE       0x43C00000
#define FPGA_REV_REG        0x00
#define SW_RST_REG          0x04
#define SPI_CTRL_REG        0x08
#define SPI_STATUS_REG      0x0C
#define SPI_TX_REG          0x10
#define SPI_RX_REG          0x14
#define SPI_CLK_DIV_REG     0x18

// Register bits
#define SPI_EN      0x2     // SPI_CTRL_REG[1]
#define START       0x1     // SPI_CTRL_REG[0]
#define BUSY        0x1     // SPI_STATUS_REG[0]
#define DONE        0x2     // SPI_STATUS_REG[1]

#define TIMEOUT     100000  // number of STATUS polls before giving up

#define REG_WRITE(offset, value)    Xil_Out32(SPI_CTRL_BASE + (offset), (value))
#define REG_READ(offset)            Xil_In32(SPI_CTRL_BASE + (offset))

// One 16-bit SPI transfer. Returns the 8-bit light level, or -1 on timeout.
int spi_read(void)
{
    int i;
    u32 status;

    REG_READ(SPI_STATUS_REG);                       // reading STATUS clears an old DONE
    REG_WRITE(SPI_TX_REG, 0x0000);                  // the ADC ignores MOSI
    REG_WRITE(SPI_CTRL_REG, (REG_READ(SPI_CTRL_REG) & SPI_EN) | START);  // keep SPI_EN

    // Wait until BUSY = 0 and DONE = 1.
    // If SPI_EN = 0 the transfer never starts: BUSY is 0 but DONE never
    // comes, so the loop runs out and we report a timeout.
    for (i = 0; i < TIMEOUT; i++) {
        status = REG_READ(SPI_STATUS_REG);
        if ((status & (BUSY | DONE)) == DONE)
            return (REG_READ(SPI_RX_REG) >> 5) & 0xFF;   // result is in bits [12:5]
    }
    return -1;
}

// Read 2 hex digits from the terminal (for example 06 or 1A). Returns -1 if not hex.
// Skips Enter keys left over from the previous line.
int read_hex2(void)
{
    int i;
    int value = 0;
    char c;

    for (i = 0; i < 2; i++) {
        do {
            c = inbyte();
        } while (c == '\r' || c == '\n');           // skip leftover Enter
        xil_printf("%c", c);                        // echo the key
        value = value << 4;
        if (c >= '0' && c <= '9')       value = value + (c - '0');
        else if (c >= 'a' && c <= 'f')  value = value + (c - 'a' + 10);
        else if (c >= 'A' && c <= 'F')  value = value + (c - 'A' + 10);
        else return -1;
    }
    return value;
}

// SCLK = 50 MHz / (2 x (CLK_DIV + 1)), printed in MHz with 3 decimals
void print_sclk(int clk_div)
{
    int khz = 50000 / (2 * (clk_div + 1));
    xil_printf("SCLK = %d.%03d MHz\r\n", khz / 1000, khz % 1000);
}

void print_menu(void)
{
    xil_printf("\r\n===== SPI Sensor SoC - Charbel Abou Afech =====\r\n");
    xil_printf("1 : Single SPI read\r\n");
    xil_printf("2 : Enable SPI  (SPI_EN = 1)\r\n");
    xil_printf("3 : Disable SPI (SPI_EN = 0)\r\n");
    xil_printf("4 : Print all registers and the light level\r\n");
    xil_printf("5 : Set CLK_DIV (hex, 06 to 18)\r\n");
    xil_printf("6 : 16 reads, 100 ms apart (min / average / max)\r\n");
    xil_printf("h : Show this menu\r\n");
    xil_printf("r : Software reset\r\n");
    xil_printf("===============================================\r\n");
}

int main(void)
{
    char key;
    int  level, clk_div, i, min, max, sum;
    u32  rx;

    init_platform();

    // CLK_DIV resets to 0 (25 MHz), too fast for the ADC: start at 1 MHz
    REG_WRITE(SPI_CLK_DIV_REG, 0x18);

    print_menu();

    while (1) {
        xil_printf("\r\nCommand: ");
        do {
            key = inbyte();
        } while (key == '\r' || key == '\n');
        xil_printf("%c\r\n", key);

        switch (key) {

        case '1':   // single SPI read
            level = spi_read();
            if (level < 0)
                xil_printf("TIMEOUT: transfer did not finish (is SPI_EN = 1?)\r\n");
            else
                xil_printf("RX_DATA = 0x%04x, light level = %d\r\n",
                           (unsigned int)REG_READ(SPI_RX_REG), level);
            break;

        case '2':   // enable
            REG_WRITE(SPI_CTRL_REG, SPI_EN);
            xil_printf("SPI enabled  (SPI_CTRL_REG = 0x%x)\r\n", (unsigned int)REG_READ(SPI_CTRL_REG));
            break;

        case '3':   // disable
            REG_WRITE(SPI_CTRL_REG, 0x0);
            xil_printf("SPI disabled (SPI_CTRL_REG = 0x%x)\r\n", (unsigned int)REG_READ(SPI_CTRL_REG));
            break;

        case '4':   // print all registers (reading STATUS clears DONE)
            xil_printf("FPGA_REV_REG    (0x00) = 0x%08x\r\n", (unsigned int)REG_READ(FPGA_REV_REG));
            xil_printf("SW_RST_REG      (0x04) = 0x%08x\r\n", (unsigned int)REG_READ(SW_RST_REG));
            xil_printf("SPI_CTRL_REG    (0x08) = 0x%08x\r\n", (unsigned int)REG_READ(SPI_CTRL_REG));
            xil_printf("SPI_STATUS_REG  (0x0C) = 0x%08x\r\n", (unsigned int)REG_READ(SPI_STATUS_REG));
            xil_printf("SPI_TX_REG      (0x10) = 0x%08x\r\n", (unsigned int)REG_READ(SPI_TX_REG));
            rx = REG_READ(SPI_RX_REG);
            xil_printf("SPI_RX_REG      (0x14) = 0x%08x\r\n", (unsigned int)rx);
            xil_printf("SPI_CLK_DIV_REG (0x18) = 0x%08x\r\n", (unsigned int)REG_READ(SPI_CLK_DIV_REG));
            xil_printf("Light level = %d\r\n", (int)((rx >> 5) & 0xFF));
            break;

        case '5':   // set CLK_DIV
            xil_printf("Enter CLK_DIV as 2 hex digits (06 to 18): ");
            clk_div = read_hex2();
            xil_printf("\r\n");
            if (clk_div < 0x06 || clk_div > 0x18) {
                xil_printf("Rejected: CLK_DIV must be 0x06 to 0x18 (SCLK 1 to 4 MHz)\r\n");
                break;
            }
            REG_WRITE(SPI_CLK_DIV_REG, clk_div);
            clk_div = REG_READ(SPI_CLK_DIV_REG);    // read back to confirm
            xil_printf("SPI_CLK_DIV_REG = 0x%02x, ", clk_div);
            print_sclk(clk_div);
            break;

        case '6':   // 16 reads, about 100 ms apart
            min = 255;
            max = 0;
            sum = 0;
            for (i = 0; i < 16; i++) {
                level = spi_read();
                if (level < 0) {
                    xil_printf("TIMEOUT: transfer did not finish (is SPI_EN = 1?)\r\n");
                    break;
                }
                xil_printf("Sample %2d: %d\r\n", i + 1, level);
                if (level < min) min = level;
                if (level > max) max = level;
                sum = sum + level;
                usleep(100000);
            }
            if (i == 16)
                xil_printf("Min = %d, Average = %d, Max = %d\r\n", min, sum / 16, max);
            break;

        case 'h':   // menu
            print_menu();
            break;

        case 'r':   // software reset (SW_RST self-clears in hardware)
            REG_WRITE(SW_RST_REG, 0x1);
            xil_printf("Software reset done (DONE and RX_DATA cleared)\r\n");
            break;

        default:
            xil_printf("Invalid command. Press h for the menu.\r\n");
            break;
        }
    }

    cleanup_platform();
    return 0;
}
