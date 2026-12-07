`timescale 1 ns / 1 ps

//////////////////////////////////////////////////////////////////////////////
// Testbench: tb_spi_controller_v1_0
// ECE 520L Fall 2026 - Design Project Part 2: SPI Sensor SoC Integration
//
// AXI-Lite testbench for the full SPI Controller IP (spi_controller_v1_0).
// axi_write / axi_read are the tasks from the course repository;
// axi_read also saves the value in rd_data so it can be checked.
//
// A simple PMOD ALS (ADC081S021) model drives a known 16-bit frame on miso:
// one bit on every falling SCLK edge, MSB first (SPI Mode 3), so the
// spi_master samples it on the rising edges. It also records mosi.
//
// Register map checked:
//   0x00 FPGA_REV_REG    RO  0x5200_0006
//   0x04 SW_RST_REG      WO  [0] 1-clock pulse, reads 0
//   0x08 SPI_CTRL_REG    [1] SPI_EN RW, [0] START WO (1-clock pulse, reads 0)
//   0x0C SPI_STATUS_REG  RO  [1] DONE (cleared by reading), [0] BUSY
//   0x10 SPI_TX_REG      RW  [15:0]
//   0x14 SPI_RX_REG      RO  [15:0]
//   0x18 SPI_CLK_DIV_REG RW  [7:0]
//
// Handout section 4 checks -> test number below:
//   FPGA_REV = 0x5200_0006 ................................ 1
//   CLK_DIV write 0x06 / read back ........................ 2
//   TX = 0, CTRL = 0x3, STATUS BUSY = 1 ................... 3
//   Known MISO pattern, wait BUSY = 0, RX = frame ......... 4
//   SPI_EN = 0 + START: BUSY stays 0, cs_n stays 1 ........ 5
//   STATUS read twice: DONE = 1, then DONE = 0 ............ 4
//   CTRL bit 0 reads 0 after START = 1 .................... 3
//   SW_RST clears DONE + RX, keeps CLK_DIV + SPI_EN ....... 7
//   Reserved bits read 0 in every register ................ 9
// Extra checks: reset values (0), START during a transfer is ignored (6),
// IP works again after SW_RST (8), MOSI and SCLK period (4), pulse widths.
//////////////////////////////////////////////////////////////////////////////

module tb_spi_controller_v1_0();

localparam AXI_CLK_PERIOD = 20; // 20 ns -> 50 MHz (FCLK_CLK0)

localparam FPGA_REV_REG    = 32'h00;
localparam SW_RST_REG      = 32'h04;
localparam SPI_CTRL_REG    = 32'h08;
localparam SPI_STATUS_REG  = 32'h0C;
localparam SPI_TX_REG      = 32'h10;
localparam SPI_RX_REG      = 32'h14;
localparam SPI_CLK_DIV_REG = 32'h18;

// ADC081S021 frame as the master samples it: 3 zeros, 8-bit result, 5 zeros
// -> light level = (RX >> 5) & 0xFF
localparam [15:0] FRAME_1 = {3'b000, 8'hA5, 5'b00000};   // 0x14A0, level 165
localparam [15:0] FRAME_2 = {3'b000, 8'h3C, 5'b00000};   // 0x0780, level 60
localparam [15:0] FRAME_3 = {3'b000, 8'hFF, 5'b00000};   // 0x1FE0, level 255

parameter integer C_S00_AXI_DATA_WIDTH = 32;
parameter integer C_S00_AXI_ADDR_WIDTH = 5;

reg                                 s00_axi_aclk;
reg                                 s00_axi_aresetn;
reg [C_S00_AXI_ADDR_WIDTH-1:0]      s00_axi_awaddr;
reg [2:0]                           s00_axi_awprot;
reg                                 s00_axi_awvalid;
wire                                s00_axi_awready;
reg [C_S00_AXI_DATA_WIDTH-1:0]      s00_axi_wdata;
reg [(C_S00_AXI_DATA_WIDTH/8)-1:0]  s00_axi_wstrb;
reg                                 s00_axi_wvalid;
wire                                s00_axi_wready;
wire [1:0]                          s00_axi_bresp;
wire                                s00_axi_bvalid;
reg                                 s00_axi_bready;
reg [C_S00_AXI_ADDR_WIDTH-1:0]      s00_axi_araddr;
reg [2:0]                           s00_axi_arprot;
reg                                 s00_axi_arvalid;
wire                                s00_axi_arready;
wire [C_S00_AXI_DATA_WIDTH-1:0]     s00_axi_rdata;
wire [1:0]                          s00_axi_rresp;
wire                                s00_axi_rvalid;
reg                                 s00_axi_rready;

// SPI pins
wire                                sclk;
wire                                cs_n;
wire                                mosi;
reg                                 miso;

reg  [31:0]                         rd_data;      // last value read by axi_read
integer                             errors = 0;
integer                             passes = 0;

spi_controller_v1_0 DUT
(
    .sclk(sclk),
    .cs_n(cs_n),
    .mosi(mosi),
    .miso(miso),

    .s00_axi_aclk(s00_axi_aclk),
    .s00_axi_aresetn(s00_axi_aresetn),
    .s00_axi_awaddr(s00_axi_awaddr),
    .s00_axi_awprot(s00_axi_awprot),
    .s00_axi_awvalid(s00_axi_awvalid),
    .s00_axi_awready(s00_axi_awready),
    .s00_axi_wdata(s00_axi_wdata),
    .s00_axi_wstrb(s00_axi_wstrb),
    .s00_axi_wvalid(s00_axi_wvalid),
    .s00_axi_wready(s00_axi_wready),
    .s00_axi_bresp(s00_axi_bresp),
    .s00_axi_bvalid(s00_axi_bvalid),
    .s00_axi_bready(s00_axi_bready),
    .s00_axi_araddr(s00_axi_araddr),
    .s00_axi_arprot(s00_axi_arprot),
    .s00_axi_arvalid(s00_axi_arvalid),
    .s00_axi_arready(s00_axi_arready),
    .s00_axi_rdata(s00_axi_rdata),
    .s00_axi_rresp(s00_axi_rresp),
    .s00_axi_rvalid(s00_axi_rvalid),
    .s00_axi_rready(s00_axi_rready)
);

// Internal signals: add these to the waveform; also used by the checks below
wire        start           = DUT.spi_controller_v1_0_S00_AXI_inst.start;
wire        sw_rst          = DUT.spi_controller_v1_0_S00_AXI_inst.sw_rst;
wire        spi_en          = DUT.spi_controller_v1_0_S00_AXI_inst.spi_en;
wire [7:0]  clk_div         = DUT.spi_controller_v1_0_S00_AXI_inst.clk_div;
wire        busy            = DUT.spi_controller_v1_0_S00_AXI_inst.busy;
wire        done            = DUT.spi_controller_v1_0_S00_AXI_inst.done;
wire        done_latched    = DUT.spi_controller_v1_0_S00_AXI_inst.done_latched;
wire [15:0] rx_data_latched = DUT.spi_controller_v1_0_S00_AXI_inst.rx_data_latched;

initial begin
    s00_axi_aclk = 1'b0;
    forever #(AXI_CLK_PERIOD / 2) s00_axi_aclk = ~s00_axi_aclk;
end

initial begin
    s00_axi_aresetn = 1'b0;
    repeat (5) @(posedge s00_axi_aclk);

    s00_axi_aresetn = 1'b1;
    @(posedge s00_axi_aclk);
end

// Safety net: stop if something hangs
initial begin
    #2_000_000;
    $display("[%g] FAIL: simulation timeout", $time);
    $finish;
end

// ---------------------------------------------------------------------------
// PMOD ALS (ADC081S021) model
// ---------------------------------------------------------------------------
reg  [15:0] adc_frame = 16'h0000;   // frame for the next transfer
reg  [15:0] adc_shift;
reg  [15:0] mosi_capture;           // what the master sent on mosi
integer     sclk_rises;             // rising SCLK edges in the last transfer
integer     cs_falls = 0;           // number of transfers started
realtime    t_rise_prev, sclk_period;

initial miso = 1'b0;

always @(negedge cs_n) begin
    adc_shift    = adc_frame;
    mosi_capture = 16'h0000;
    sclk_rises   = 0;
    cs_falls     = cs_falls + 1;
end

// ADC puts out the next bit on each falling SCLK edge
always @(negedge sclk) begin
    if (!cs_n) begin
        miso      <= adc_shift[15];
        adc_shift  = {adc_shift[14:0], 1'b0};
    end
end

// Record mosi where the slave would sample it, and measure the SCLK period
always @(posedge sclk) begin
    if (!cs_n) begin
        mosi_capture = {mosi_capture[14:0], mosi};
        if (sclk_rises > 0)
            sclk_period = $realtime - t_rise_prev;
        t_rise_prev = $realtime;
        sclk_rises  = sclk_rises + 1;
    end
end

// ---------------------------------------------------------------------------
// Pulse-width monitors: start and sw_rst must each be high for EXACTLY one
// clock every time they fire.
// ---------------------------------------------------------------------------
integer start_pulses = 0, sw_rst_pulses = 0;
integer start_len, sw_rst_len;

always @(posedge s00_axi_aclk) begin
    if (start) begin
        start_len = 0;
        while (start) begin
            start_len = start_len + 1;
            @(posedge s00_axi_aclk);
        end
        start_pulses = start_pulses + 1;
        if (start_len != 1) begin
            $display("[%g] FAIL: start was high for %0d clocks (expected 1)", $time, start_len);
            errors = errors + 1;
        end
    end
end

always @(posedge s00_axi_aclk) begin
    if (sw_rst) begin
        sw_rst_len = 0;
        while (sw_rst) begin
            sw_rst_len = sw_rst_len + 1;
            @(posedge s00_axi_aclk);
        end
        sw_rst_pulses = sw_rst_pulses + 1;
        if (sw_rst_len != 1) begin
            $display("[%g] FAIL: sw_rst was high for %0d clocks (expected 1)", $time, sw_rst_len);
            errors = errors + 1;
        end
    end
end

// ---------------------------------------------------------------------------
// Check helpers
// ---------------------------------------------------------------------------
task check_read;
    input [31:0]     reg_addr;
    input [31:0]     expected;
    input [8*56-1:0] msg;
begin
    axi_read(reg_addr);
    if (rd_data !== expected) begin
        $display("[%g] FAIL: %0s: read 0x%08h, expected 0x%08h", $time, msg, rd_data, expected);
        errors = errors + 1;
    end else begin
        $display("[%g] PASS: %0s", $time, msg);
        passes = passes + 1;
    end
end
endtask

task check_val;
    input [31:0]     got;
    input [31:0]     expected;
    input [8*56-1:0] msg;
begin
    if (got !== expected) begin
        $display("[%g] FAIL: %0s: got 0x%0h, expected 0x%0h", $time, msg, got, expected);
        errors = errors + 1;
    end else begin
        $display("[%g] PASS: %0s", $time, msg);
        passes = passes + 1;
    end
end
endtask

// Wait for the transfer to finish: busy must first go high, then low.
// (Uses the internal busy wire, not STATUS reads, because reading
//  SPI_STATUS_REG would clear DONE before test 4 can check it.)
task wait_transfer_done;
    integer n;
begin
    n = 0;
    while (!busy && n < 50) begin
        @(posedge s00_axi_aclk);
        n = n + 1;
    end
    n = 0;
    while (busy && n < 20000) begin
        @(posedge s00_axi_aclk);
        n = n + 1;
    end
    if (busy) begin
        $display("[%g] FAIL: transfer did not finish", $time);
        errors = errors + 1;
    end
    repeat (2) @(posedge s00_axi_aclk);
end
endtask

// ---------------------------------------------------------------------------
// Test sequence
// ---------------------------------------------------------------------------
integer falls_before;

initial begin
    s00_axi_awaddr = 0;

    s00_axi_bready = 0;

    s00_axi_wvalid = 0;
    s00_axi_awvalid = 0;
    s00_axi_awprot = 0;
    s00_axi_arvalid = 0;
    s00_axi_wdata = 0;
    s00_axi_wstrb = 4'hF;
    s00_axi_rready = 0;
    s00_axi_araddr = 0;
    s00_axi_arprot = 0;

    repeat (10) @(posedge s00_axi_aclk);

    // --- 0. Reset values ---------------------------------------------------
    $display("--- 0. Reset values");
    check_read(SPI_CTRL_REG,    32'h0, "SPI_CTRL_REG resets to 0");
    check_read(SPI_STATUS_REG,  32'h0, "SPI_STATUS_REG resets to 0");
    check_read(SPI_TX_REG,      32'h0, "SPI_TX_REG resets to 0");
    check_read(SPI_RX_REG,      32'h0, "SPI_RX_REG resets to 0");
    check_read(SPI_CLK_DIV_REG, 32'h0, "SPI_CLK_DIV_REG resets to 0");
    check_val(cs_n, 1'b1, "cs_n idle high after reset");
    check_val(sclk, 1'b1, "sclk idle high after reset (CPOL = 1)");

    // --- 1. FPGA Revision Register (RO) ------------------------------------
    $display("--- 1. FPGA_REV_REG");
    check_read(FPGA_REV_REG, 32'h5200_0006, "FPGA_REV_REG = 0x52000006");
    axi_write(FPGA_REV_REG, 32'hFFFF_FFFF);
    check_read(FPGA_REV_REG, 32'h5200_0006, "FPGA_REV_REG is read-only");

    // --- 2. Clock divider ---------------------------------------------------
    $display("--- 2. SPI_CLK_DIV_REG");
    axi_write(SPI_CLK_DIV_REG, 32'h0000_0006);
    check_read(SPI_CLK_DIV_REG, 32'h0000_0006, "CLK_DIV reads back 0x06");

    // --- 3. Start a transfer: BUSY = 1, START reads 0 ----------------------
    $display("--- 3. Start a transfer (TX = 0, CTRL = 0x3)");
    adc_frame = FRAME_1;
    axi_write(SPI_TX_REG, 32'h0000_0000);
    axi_write(SPI_CTRL_REG, 32'h0000_0003);           // SPI_EN = 1, START = 1
    check_read(SPI_STATUS_REG, 32'h0000_0001, "STATUS: BUSY = 1, DONE = 0 during transfer");
    check_read(SPI_CTRL_REG,   32'h0000_0002, "CTRL: START reads 0, SPI_EN = 1");
    check_val(cs_n, 1'b0, "cs_n low during transfer");

    // --- 4. Known MISO pattern -> RX, then DONE read twice ------------------
    $display("--- 4. Receive frame 0x%04h, DONE read twice", FRAME_1);
    wait_transfer_done;
    check_val(cs_n, 1'b1, "cs_n high after transfer");
    check_val(sclk_rises, 16, "16 SCLK rising edges in one transfer");
    check_val(sclk_period, 280, "SCLK period = 280 ns (CLK_DIV 6 -> 3.57 MHz)");
    check_val(mosi_capture, 16'h0000, "MOSI sent TX_DATA = 0x0000");
    check_read(SPI_RX_REG, {16'd0, FRAME_1}, "RX_DATA = known MISO frame 0x14A0");
    check_val((rd_data >> 5) & 32'hFF, 32'hA5, "light level = (RX >> 5) & 0xFF = 0xA5");
    check_read(SPI_STATUS_REG, 32'h0000_0002, "STATUS 1st read: DONE = 1, BUSY = 0");
    check_read(SPI_STATUS_REG, 32'h0000_0000, "STATUS 2nd read: DONE = 0 (cleared)");
    check_read(SPI_RX_REG, {16'd0, FRAME_1}, "RX_DATA held after DONE is cleared");

    // MOSI with a non-zero TX value (shifted out MSB first)
    adc_frame = FRAME_2;
    axi_write(SPI_TX_REG, 32'h0000_A5C3);
    check_read(SPI_TX_REG, 32'h0000_A5C3, "TX_DATA reads back 0xA5C3");
    axi_write(SPI_CTRL_REG, 32'h0000_0003);
    wait_transfer_done;
    check_val(mosi_capture, 16'hA5C3, "MOSI sent TX_DATA = 0xA5C3, MSB first");
    check_read(SPI_RX_REG, {16'd0, FRAME_2}, "RX_DATA = new frame 0x0780");
    check_read(SPI_STATUS_REG, 32'h0000_0002, "DONE = 1 after second transfer");

    // --- 5. SPI_EN = 0: START must not start a transfer ---------------------
    $display("--- 5. SPI_EN = 0, then START");
    axi_write(SPI_CTRL_REG, 32'h0000_0000);           // SPI_EN = 0
    falls_before = cs_falls;
    axi_write(SPI_CTRL_REG, 32'h0000_0001);           // START = 1, SPI_EN = 0
    repeat (100) @(posedge s00_axi_aclk);
    check_read(SPI_STATUS_REG, 32'h0000_0000, "SPI_EN = 0: BUSY stays 0, no DONE");
    check_val(cs_n, 1'b1, "SPI_EN = 0: cs_n stays 1");
    check_val(cs_falls - falls_before, 0, "SPI_EN = 0: cs_n never went low");
    check_read(SPI_CTRL_REG, 32'h0000_0000, "CTRL reads 0 (START cleared)");

    // --- 6. START during a transfer is ignored ------------------------------
    $display("--- 6. START while busy");
    adc_frame = FRAME_1;
    axi_write(SPI_TX_REG, 32'h0000_0000);
    falls_before = cs_falls;
    axi_write(SPI_CTRL_REG, 32'h0000_0003);
    axi_write(SPI_CTRL_REG, 32'h0000_0003);           // second START while busy
    wait_transfer_done;
    repeat (20) @(posedge s00_axi_aclk);
    check_val(cs_falls - falls_before, 1, "START while busy ignored: only 1 transfer");
    check_read(SPI_RX_REG, {16'd0, FRAME_1}, "RX_DATA = frame 0x14A0");
    check_read(SPI_STATUS_REG, 32'h0000_0002, "DONE = 1 (clear it)");

    // --- 7. Software reset ----------------------------------------------------
    $display("--- 7. SW_RST");
    adc_frame = FRAME_2;
    axi_write(SPI_CTRL_REG, 32'h0000_0003);
    wait_transfer_done;                              // DONE = 1, RX = frame (not read)
    check_val(done_latched, 1'b1, "before SW_RST: DONE latched = 1");
    check_read(SPI_RX_REG, {16'd0, FRAME_2}, "before SW_RST: RX_DATA = 0x0780");
    axi_write(SW_RST_REG, 32'h0000_0001);
    check_read(SW_RST_REG,      32'h0000_0000, "SW_RST_REG reads 0 (self-cleared)");
    check_read(SPI_STATUS_REG,  32'h0000_0000, "after SW_RST: DONE = 0");
    check_read(SPI_RX_REG,      32'h0000_0000, "after SW_RST: RX_DATA = 0");
    check_read(SPI_CLK_DIV_REG, 32'h0000_0006, "after SW_RST: CLK_DIV kept (0x06)");
    check_read(SPI_CTRL_REG,    32'h0000_0002, "after SW_RST: SPI_EN kept (1)");
    check_read(SPI_TX_REG,      32'h0000_0000, "after SW_RST: TX_DATA kept");
    check_val(sw_rst_pulses, 1, "exactly one sw_rst pulse");
    axi_write(SW_RST_REG, 32'h0000_0000);            // writing 0: no pulse
    repeat (3) @(posedge s00_axi_aclk);
    check_val(sw_rst_pulses, 1, "writing 0 to SW_RST_REG makes no pulse");

    // --- 8. The IP still works after a software reset ---------------------
    $display("--- 8. Transfer after SW_RST");
    adc_frame = FRAME_3;
    axi_write(SPI_CTRL_REG, 32'h0000_0003);
    wait_transfer_done;
    check_read(SPI_RX_REG, {16'd0, FRAME_3}, "after SW_RST: RX_DATA = 0x1FE0");
    check_read(SPI_STATUS_REG, 32'h0000_0002, "after SW_RST: DONE = 1");

    // --- 9. Reserved bits read 0 in every register --------------------------
    $display("--- 9. Reserved bits");
    axi_write(SW_RST_REG, 32'hFFFF_FFFE);            // bit 0 = 0: no reset
    check_read(SW_RST_REG, 32'h0000_0000, "SW_RST_REG [31:0] read 0");
    axi_write(SPI_CTRL_REG, 32'hFFFF_FFFE);          // bit 0 = 0: no START
    check_read(SPI_CTRL_REG, 32'h0000_0002, "SPI_CTRL_REG [31:2] read 0");
    axi_write(SPI_STATUS_REG, 32'hFFFF_FFFF);        // read-only
    check_read(SPI_STATUS_REG, 32'h0000_0000, "SPI_STATUS_REG [31:2] read 0, RO");
    axi_write(SPI_TX_REG, 32'hFFFF_FFFF);
    check_read(SPI_TX_REG, 32'h0000_FFFF, "SPI_TX_REG [31:16] read 0");
    axi_write(SPI_RX_REG, 32'hFFFF_FFFF);            // read-only
    check_read(SPI_RX_REG, {16'd0, FRAME_3}, "SPI_RX_REG [31:16] read 0, RO");
    axi_write(SPI_CLK_DIV_REG, 32'hFFFF_FFFF);
    check_read(SPI_CLK_DIV_REG, 32'h0000_00FF, "SPI_CLK_DIV_REG [31:8] read 0");
    check_read(FPGA_REV_REG, 32'h5200_0006, "FPGA_REV_REG still 0x52000006");
    axi_write(SPI_CLK_DIV_REG, 32'h0000_0018);       // back to 1 MHz
    check_read(SPI_CLK_DIV_REG, 32'h0000_0018, "CLK_DIV = 0x18 (1 MHz)");

    // Every START above was a single 1-clock pulse (monitor), and only
    // the writes with SPI_EN = 1 started a transfer.
    check_val(start_pulses, 7, "7 START pulses, each 1 clock");

    repeat (5) @(posedge s00_axi_aclk);
    if (errors == 0)
        $display("AXI-Lite test completed: ALL %0d CHECKS PASSED", passes);
    else
        $display("AXI-Lite test completed: %0d FAILURE(S), %0d passed", errors, passes);
    $finish;
end

task axi_write;
    input [31:0] reg_addr;
    input [31:0] reg_data;
begin
    s00_axi_awprot = 3'b000;
    s00_axi_wstrb = 4'hF;
    s00_axi_bready = 1'b0;

    @(posedge s00_axi_aclk);
    s00_axi_awaddr = reg_addr;
    s00_axi_awvalid = 1'b1;

    s00_axi_wdata = reg_data;
    s00_axi_wvalid = 1'b1;
    s00_axi_bready = 1;

    while (!(s00_axi_awready && s00_axi_wready))
        @(posedge s00_axi_aclk);

    @(posedge s00_axi_aclk);
    s00_axi_awvalid = 1'b0;
    s00_axi_wvalid = 1'b0;

    while (!s00_axi_bvalid)
        @(posedge s00_axi_aclk);

    @(posedge s00_axi_aclk);
    s00_axi_bready = 1'b0;

    $display ("[%g] AXI_WRITE Addr: 0x%08h | Value: 0x%08h", $time, reg_addr, reg_data);
end
endtask

task axi_read;
    input [31:0] reg_addr;
    reg [31:0] reg_value;
begin

    s00_axi_arprot = 3'b000;
    s00_axi_rready = 1'b0;

    @(posedge s00_axi_aclk);
    s00_axi_araddr = reg_addr;
    s00_axi_arvalid = 1'b1;

    while (!s00_axi_arready)
        @(posedge s00_axi_aclk);

    @(posedge s00_axi_aclk);
    s00_axi_arvalid = 1'b0;

    s00_axi_rready = 1'b1;

    while (!s00_axi_rvalid)
        @(posedge s00_axi_aclk);
    reg_value = s00_axi_rdata;
    rd_data   = s00_axi_rdata;

    @(posedge s00_axi_aclk);
    s00_axi_rready = 1'b0;

    $display ("[%g] AXI_READ Addr: 0x%08h | Value: 0x%08h", $time, reg_addr, reg_value);
end
endtask

endmodule
