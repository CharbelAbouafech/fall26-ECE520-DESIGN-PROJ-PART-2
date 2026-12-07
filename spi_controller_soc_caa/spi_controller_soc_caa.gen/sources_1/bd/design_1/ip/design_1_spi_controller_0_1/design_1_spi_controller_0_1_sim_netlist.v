// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon Dec  7 14:26:52 2026
// Host        : Charbel running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/Char/Desktop/Projects/ece520-spi-master-soc/spi_controller_soc_caa/spi_controller_soc_caa.gen/sources_1/bd/design_1/ip/design_1_spi_controller_0_1/design_1_spi_controller_0_1_sim_netlist.v
// Design      : design_1_spi_controller_0_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_spi_controller_0_1,spi_controller_v1_0,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "spi_controller_v1_0,Vivado 2023.1" *) 
(* NotValidForBitStream *)
module design_1_spi_controller_0_1
   (sclk,
    cs_n,
    mosi,
    miso,
    s00_axi_aclk,
    s00_axi_aresetn,
    s00_axi_awaddr,
    s00_axi_awprot,
    s00_axi_awvalid,
    s00_axi_awready,
    s00_axi_wdata,
    s00_axi_wstrb,
    s00_axi_wvalid,
    s00_axi_wready,
    s00_axi_bresp,
    s00_axi_bvalid,
    s00_axi_bready,
    s00_axi_araddr,
    s00_axi_arprot,
    s00_axi_arvalid,
    s00_axi_arready,
    s00_axi_rdata,
    s00_axi_rresp,
    s00_axi_rvalid,
    s00_axi_rready);
  output sclk;
  output cs_n;
  output mosi;
  input miso;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input s00_axi_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S00_AXI_RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s00_axi_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR" *) input [4:0]s00_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT" *) input [2:0]s00_axi_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID" *) input s00_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY" *) output s00_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WDATA" *) input [31:0]s00_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB" *) input [3:0]s00_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WVALID" *) input s00_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WREADY" *) output s00_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BRESP" *) output [1:0]s00_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BVALID" *) output s00_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BREADY" *) input s00_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR" *) input [4:0]s00_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT" *) input [2:0]s00_axi_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID" *) input s00_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY" *) output s00_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RDATA" *) output [31:0]s00_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RRESP" *) output [1:0]s00_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RVALID" *) output s00_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 7, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input s00_axi_rready;

  wire \<const0> ;
  wire cs_n;
  wire miso;
  wire mosi;
  wire s00_axi_aclk;
  wire [4:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [4:0]s00_axi_awaddr;
  wire s00_axi_awready;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [28:0]\^s00_axi_rdata ;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;

  assign s00_axi_bresp[1] = \<const0> ;
  assign s00_axi_bresp[0] = \<const0> ;
  assign s00_axi_rdata[31] = \<const0> ;
  assign s00_axi_rdata[30] = \^s00_axi_rdata [28];
  assign s00_axi_rdata[29] = \<const0> ;
  assign s00_axi_rdata[28] = \^s00_axi_rdata [28];
  assign s00_axi_rdata[27] = \<const0> ;
  assign s00_axi_rdata[26] = \<const0> ;
  assign s00_axi_rdata[25] = \^s00_axi_rdata [28];
  assign s00_axi_rdata[24] = \<const0> ;
  assign s00_axi_rdata[23] = \<const0> ;
  assign s00_axi_rdata[22] = \<const0> ;
  assign s00_axi_rdata[21] = \<const0> ;
  assign s00_axi_rdata[20] = \<const0> ;
  assign s00_axi_rdata[19] = \<const0> ;
  assign s00_axi_rdata[18] = \<const0> ;
  assign s00_axi_rdata[17] = \<const0> ;
  assign s00_axi_rdata[16] = \<const0> ;
  assign s00_axi_rdata[15:0] = \^s00_axi_rdata [15:0];
  assign s00_axi_rresp[1] = \<const0> ;
  assign s00_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  design_1_spi_controller_0_1_spi_controller_v1_0 inst
       (.S_AXI_ARREADY(s00_axi_arready),
        .S_AXI_AWREADY(s00_axi_awready),
        .S_AXI_WREADY(s00_axi_wready),
        .cs_n(cs_n),
        .miso(miso),
        .mosi(mosi),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr[4:2]),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr[4:2]),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata({\^s00_axi_rdata [28],\^s00_axi_rdata [15:0]}),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_rvalid(s00_axi_rvalid),
        .s00_axi_wdata(s00_axi_wdata[15:0]),
        .s00_axi_wstrb(s00_axi_wstrb[1:0]),
        .s00_axi_wvalid(s00_axi_wvalid),
        .sclk(sclk));
endmodule

(* ORIG_REF_NAME = "spi_clk_div" *) 
module design_1_spi_controller_0_1_spi_clk_div
   (fall_en,
    rise_en,
    s00_axi_aclk,
    Q,
    clk_div_en,
    sw_rst,
    s00_axi_aresetn);
  output fall_en;
  output rise_en;
  input s00_axi_aclk;
  input [7:0]Q;
  input clk_div_en;
  input sw_rst;
  input s00_axi_aresetn;

  wire [7:0]Q;
  wire clk_div_en;
  wire \counter0_inferred__0/i__carry_n_0 ;
  wire \counter0_inferred__0/i__carry_n_1 ;
  wire \counter0_inferred__0/i__carry_n_2 ;
  wire \counter0_inferred__0/i__carry_n_3 ;
  wire \counter[7]_i_1_n_0 ;
  wire \counter[7]_i_3_n_0 ;
  wire [7:0]counter_reg;
  wire fall_en;
  wire fall_en_i_1_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7_n_0;
  wire i__carry_i_8_n_0;
  wire [7:0]p_0_in__0;
  wire phase;
  wire phase_i_1_n_0;
  wire rise_en;
  wire rise_en_i_1_n_0;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire sw_rst;
  wire [3:0]\NLW_counter0_inferred__0/i__carry_O_UNCONNECTED ;

  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \counter0_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\counter0_inferred__0/i__carry_n_0 ,\counter0_inferred__0/i__carry_n_1 ,\counter0_inferred__0/i__carry_n_2 ,\counter0_inferred__0/i__carry_n_3 }),
        .CYINIT(1'b1),
        .DI({i__carry_i_1_n_0,i__carry_i_2_n_0,i__carry_i_3_n_0,i__carry_i_4_n_0}),
        .O(\NLW_counter0_inferred__0/i__carry_O_UNCONNECTED [3:0]),
        .S({i__carry_i_5_n_0,i__carry_i_6_n_0,i__carry_i_7_n_0,i__carry_i_8_n_0}));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \counter[0]_i_1 
       (.I0(counter_reg[0]),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \counter[1]_i_1 
       (.I0(counter_reg[0]),
        .I1(counter_reg[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \counter[2]_i_1 
       (.I0(counter_reg[0]),
        .I1(counter_reg[1]),
        .I2(counter_reg[2]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \counter[3]_i_1 
       (.I0(counter_reg[3]),
        .I1(counter_reg[0]),
        .I2(counter_reg[1]),
        .I3(counter_reg[2]),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \counter[4]_i_1 
       (.I0(counter_reg[4]),
        .I1(counter_reg[2]),
        .I2(counter_reg[1]),
        .I3(counter_reg[0]),
        .I4(counter_reg[3]),
        .O(p_0_in__0[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \counter[5]_i_1 
       (.I0(counter_reg[5]),
        .I1(counter_reg[3]),
        .I2(counter_reg[0]),
        .I3(counter_reg[1]),
        .I4(counter_reg[2]),
        .I5(counter_reg[4]),
        .O(p_0_in__0[5]));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \counter[6]_i_1 
       (.I0(counter_reg[6]),
        .I1(counter_reg[4]),
        .I2(\counter[7]_i_3_n_0 ),
        .I3(counter_reg[3]),
        .I4(counter_reg[5]),
        .O(p_0_in__0[6]));
  LUT4 #(
    .INIT(16'hFBFF)) 
    \counter[7]_i_1 
       (.I0(\counter0_inferred__0/i__carry_n_0 ),
        .I1(clk_div_en),
        .I2(sw_rst),
        .I3(s00_axi_aresetn),
        .O(\counter[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \counter[7]_i_2 
       (.I0(counter_reg[7]),
        .I1(counter_reg[5]),
        .I2(counter_reg[3]),
        .I3(\counter[7]_i_3_n_0 ),
        .I4(counter_reg[4]),
        .I5(counter_reg[6]),
        .O(p_0_in__0[7]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \counter[7]_i_3 
       (.I0(counter_reg[2]),
        .I1(counter_reg[1]),
        .I2(counter_reg[0]),
        .O(\counter[7]_i_3_n_0 ));
  FDRE \counter_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[0]),
        .Q(counter_reg[0]),
        .R(\counter[7]_i_1_n_0 ));
  FDRE \counter_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[1]),
        .Q(counter_reg[1]),
        .R(\counter[7]_i_1_n_0 ));
  FDRE \counter_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[2]),
        .Q(counter_reg[2]),
        .R(\counter[7]_i_1_n_0 ));
  FDRE \counter_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[3]),
        .Q(counter_reg[3]),
        .R(\counter[7]_i_1_n_0 ));
  FDRE \counter_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[4]),
        .Q(counter_reg[4]),
        .R(\counter[7]_i_1_n_0 ));
  FDRE \counter_reg[5] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[5]),
        .Q(counter_reg[5]),
        .R(\counter[7]_i_1_n_0 ));
  FDRE \counter_reg[6] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[6]),
        .Q(counter_reg[6]),
        .R(\counter[7]_i_1_n_0 ));
  FDRE \counter_reg[7] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_0_in__0[7]),
        .Q(counter_reg[7]),
        .R(\counter[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00400000)) 
    fall_en_i_1
       (.I0(phase),
        .I1(\counter0_inferred__0/i__carry_n_0 ),
        .I2(clk_div_en),
        .I3(sw_rst),
        .I4(s00_axi_aresetn),
        .O(fall_en_i_1_n_0));
  FDRE fall_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(fall_en_i_1_n_0),
        .Q(fall_en),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry_i_1
       (.I0(counter_reg[7]),
        .I1(Q[7]),
        .I2(counter_reg[6]),
        .I3(Q[6]),
        .O(i__carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry_i_2
       (.I0(counter_reg[5]),
        .I1(Q[5]),
        .I2(counter_reg[4]),
        .I3(Q[4]),
        .O(i__carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry_i_3
       (.I0(counter_reg[3]),
        .I1(Q[3]),
        .I2(counter_reg[2]),
        .I3(Q[2]),
        .O(i__carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    i__carry_i_4
       (.I0(counter_reg[1]),
        .I1(Q[1]),
        .I2(counter_reg[0]),
        .I3(Q[0]),
        .O(i__carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_5
       (.I0(Q[7]),
        .I1(counter_reg[7]),
        .I2(Q[6]),
        .I3(counter_reg[6]),
        .O(i__carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_6
       (.I0(Q[5]),
        .I1(counter_reg[5]),
        .I2(Q[4]),
        .I3(counter_reg[4]),
        .O(i__carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_7
       (.I0(Q[3]),
        .I1(counter_reg[3]),
        .I2(Q[2]),
        .I3(counter_reg[2]),
        .O(i__carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    i__carry_i_8
       (.I0(Q[1]),
        .I1(counter_reg[1]),
        .I2(Q[0]),
        .I3(counter_reg[0]),
        .O(i__carry_i_8_n_0));
  LUT5 #(
    .INIT(32'h00600000)) 
    phase_i_1
       (.I0(phase),
        .I1(\counter0_inferred__0/i__carry_n_0 ),
        .I2(clk_div_en),
        .I3(sw_rst),
        .I4(s00_axi_aresetn),
        .O(phase_i_1_n_0));
  FDRE phase_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(phase_i_1_n_0),
        .Q(phase),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00800000)) 
    rise_en_i_1
       (.I0(phase),
        .I1(\counter0_inferred__0/i__carry_n_0 ),
        .I2(clk_div_en),
        .I3(sw_rst),
        .I4(s00_axi_aresetn),
        .O(rise_en_i_1_n_0));
  FDRE rise_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rise_en_i_1_n_0),
        .Q(rise_en),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "spi_controller_v1_0" *) 
module design_1_spi_controller_0_1_spi_controller_v1_0
   (S_AXI_WREADY,
    S_AXI_AWREADY,
    S_AXI_ARREADY,
    s00_axi_rdata,
    s00_axi_rvalid,
    cs_n,
    mosi,
    sclk,
    s00_axi_bvalid,
    s00_axi_awvalid,
    s00_axi_wvalid,
    s00_axi_aclk,
    s00_axi_awaddr,
    s00_axi_wdata,
    s00_axi_wstrb,
    s00_axi_araddr,
    s00_axi_arvalid,
    miso,
    s00_axi_aresetn,
    s00_axi_bready,
    s00_axi_rready);
  output S_AXI_WREADY;
  output S_AXI_AWREADY;
  output S_AXI_ARREADY;
  output [16:0]s00_axi_rdata;
  output s00_axi_rvalid;
  output cs_n;
  output mosi;
  output sclk;
  output s00_axi_bvalid;
  input s00_axi_awvalid;
  input s00_axi_wvalid;
  input s00_axi_aclk;
  input [2:0]s00_axi_awaddr;
  input [15:0]s00_axi_wdata;
  input [1:0]s00_axi_wstrb;
  input [2:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input miso;
  input s00_axi_aresetn;
  input s00_axi_bready;
  input s00_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire cs_n;
  wire miso;
  wire mosi;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [16:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [15:0]s00_axi_wdata;
  wire [1:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;

  design_1_spi_controller_0_1_spi_controller_v1_0_S00_AXI spi_controller_v1_0_S00_AXI_inst
       (.S_AXI_ARREADY(S_AXI_ARREADY),
        .S_AXI_AWREADY(S_AXI_AWREADY),
        .S_AXI_WREADY(S_AXI_WREADY),
        .cs_n(cs_n),
        .miso(miso),
        .mosi(mosi),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_rvalid(s00_axi_rvalid),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid),
        .sclk(sclk));
endmodule

(* ORIG_REF_NAME = "spi_controller_v1_0_S00_AXI" *) 
module design_1_spi_controller_0_1_spi_controller_v1_0_S00_AXI
   (S_AXI_WREADY,
    S_AXI_AWREADY,
    S_AXI_ARREADY,
    s00_axi_rdata,
    s00_axi_rvalid,
    cs_n,
    mosi,
    sclk,
    s00_axi_bvalid,
    s00_axi_awvalid,
    s00_axi_wvalid,
    s00_axi_aclk,
    s00_axi_awaddr,
    s00_axi_wdata,
    s00_axi_wstrb,
    s00_axi_araddr,
    s00_axi_arvalid,
    miso,
    s00_axi_aresetn,
    s00_axi_bready,
    s00_axi_rready);
  output S_AXI_WREADY;
  output S_AXI_AWREADY;
  output S_AXI_ARREADY;
  output [16:0]s00_axi_rdata;
  output s00_axi_rvalid;
  output cs_n;
  output mosi;
  output sclk;
  output s00_axi_bvalid;
  input s00_axi_awvalid;
  input s00_axi_wvalid;
  input s00_axi_aclk;
  input [2:0]s00_axi_awaddr;
  input [15:0]s00_axi_wdata;
  input [1:0]s00_axi_wstrb;
  input [2:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input miso;
  input s00_axi_aresetn;
  input s00_axi_bready;
  input s00_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire aw_en_i_1_n_0;
  wire aw_en_reg_n_0;
  wire [4:2]axi_araddr;
  wire \axi_araddr[2]_i_1_n_0 ;
  wire \axi_araddr[3]_i_1_n_0 ;
  wire \axi_araddr[4]_i_1_n_0 ;
  wire axi_arready0;
  wire \axi_awaddr[2]_i_1_n_0 ;
  wire \axi_awaddr[3]_i_1_n_0 ;
  wire \axi_awaddr[4]_i_1_n_0 ;
  wire axi_awready0;
  wire axi_awready_i_1_n_0;
  wire axi_bvalid_i_1_n_0;
  wire \axi_rdata[0]_i_2_n_0 ;
  wire \axi_rdata[1]_i_2_n_0 ;
  wire axi_rvalid_i_1_n_0;
  wire axi_wready_i_1_n_0;
  wire [7:0]clk_div;
  wire cs_n;
  wire [1:1]data1;
  wire done;
  wire miso;
  wire mosi;
  wire [2:0]p_0_in;
  wire [1:1]p_5_in;
  wire [30:0]reg_data_out;
  wire [15:0]rx_data;
  wire [15:0]rx_data_latched;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [16:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [15:0]s00_axi_wdata;
  wire [1:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;
  wire \slv_reg1[0]_i_1_n_0 ;
  wire \slv_reg1[0]_i_2_n_0 ;
  wire \slv_reg1[0]_i_3_n_0 ;
  wire \slv_reg1_reg_n_0_[0] ;
  wire \slv_reg2[0]_i_1_n_0 ;
  wire \slv_reg2[0]_i_2_n_0 ;
  wire \slv_reg2[0]_i_3_n_0 ;
  wire \slv_reg2[1]_i_1_n_0 ;
  wire \slv_reg2[1]_i_2_n_0 ;
  wire \slv_reg2_reg_n_0_[0] ;
  wire \slv_reg2_reg_n_0_[1] ;
  wire \slv_reg4[15]_i_1_n_0 ;
  wire \slv_reg4[7]_i_1_n_0 ;
  wire \slv_reg4_reg_n_0_[0] ;
  wire \slv_reg4_reg_n_0_[10] ;
  wire \slv_reg4_reg_n_0_[11] ;
  wire \slv_reg4_reg_n_0_[12] ;
  wire \slv_reg4_reg_n_0_[13] ;
  wire \slv_reg4_reg_n_0_[14] ;
  wire \slv_reg4_reg_n_0_[15] ;
  wire \slv_reg4_reg_n_0_[1] ;
  wire \slv_reg4_reg_n_0_[2] ;
  wire \slv_reg4_reg_n_0_[3] ;
  wire \slv_reg4_reg_n_0_[4] ;
  wire \slv_reg4_reg_n_0_[5] ;
  wire \slv_reg4_reg_n_0_[6] ;
  wire \slv_reg4_reg_n_0_[7] ;
  wire \slv_reg4_reg_n_0_[8] ;
  wire \slv_reg4_reg_n_0_[9] ;
  wire \slv_reg6[7]_i_1_n_0 ;
  wire \slv_reg6[7]_i_2_n_0 ;
  wire \slv_reg6_reg_n_0_[0] ;
  wire \slv_reg6_reg_n_0_[1] ;
  wire \slv_reg6_reg_n_0_[2] ;
  wire \slv_reg6_reg_n_0_[3] ;
  wire \slv_reg6_reg_n_0_[4] ;
  wire \slv_reg6_reg_n_0_[5] ;
  wire \slv_reg6_reg_n_0_[6] ;
  wire \slv_reg6_reg_n_0_[7] ;
  wire slv_reg_rden;
  wire spi_master_inst_n_0;
  wire spi_master_inst_n_6;
  wire start;
  wire sw_rst;
  wire [15:0]tx_data;

  LUT6 #(
    .INIT(64'hF7FFF700F700F700)) 
    aw_en_i_1
       (.I0(s00_axi_wvalid),
        .I1(s00_axi_awvalid),
        .I2(S_AXI_AWREADY),
        .I3(aw_en_reg_n_0),
        .I4(s00_axi_bready),
        .I5(s00_axi_bvalid),
        .O(aw_en_i_1_n_0));
  FDSE aw_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(aw_en_i_1_n_0),
        .Q(aw_en_reg_n_0),
        .S(axi_awready_i_1_n_0));
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[2]_i_1 
       (.I0(s00_axi_araddr[0]),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .I3(axi_araddr[2]),
        .O(\axi_araddr[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[3]_i_1 
       (.I0(s00_axi_araddr[1]),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .I3(axi_araddr[3]),
        .O(\axi_araddr[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[4]_i_1 
       (.I0(s00_axi_araddr[2]),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .I3(axi_araddr[4]),
        .O(\axi_araddr[4]_i_1_n_0 ));
  FDRE \axi_araddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[2]_i_1_n_0 ),
        .Q(axi_araddr[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_araddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[3]_i_1_n_0 ),
        .Q(axi_araddr[3]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_araddr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[4]_i_1_n_0 ),
        .Q(axi_araddr[4]),
        .R(axi_awready_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h2)) 
    axi_arready_i_1
       (.I0(s00_axi_arvalid),
        .I1(S_AXI_ARREADY),
        .O(axi_arready0));
  FDRE axi_arready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_arready0),
        .Q(S_AXI_ARREADY),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'hFBFFFFFF08000000)) 
    \axi_awaddr[2]_i_1 
       (.I0(s00_axi_awaddr[0]),
        .I1(aw_en_reg_n_0),
        .I2(S_AXI_AWREADY),
        .I3(s00_axi_awvalid),
        .I4(s00_axi_wvalid),
        .I5(p_0_in[0]),
        .O(\axi_awaddr[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFBFFFFFF08000000)) 
    \axi_awaddr[3]_i_1 
       (.I0(s00_axi_awaddr[1]),
        .I1(aw_en_reg_n_0),
        .I2(S_AXI_AWREADY),
        .I3(s00_axi_awvalid),
        .I4(s00_axi_wvalid),
        .I5(p_0_in[1]),
        .O(\axi_awaddr[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFBFFFFFF08000000)) 
    \axi_awaddr[4]_i_1 
       (.I0(s00_axi_awaddr[2]),
        .I1(aw_en_reg_n_0),
        .I2(S_AXI_AWREADY),
        .I3(s00_axi_awvalid),
        .I4(s00_axi_wvalid),
        .I5(p_0_in[2]),
        .O(\axi_awaddr[4]_i_1_n_0 ));
  FDRE \axi_awaddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[2]_i_1_n_0 ),
        .Q(p_0_in[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_awaddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[3]_i_1_n_0 ),
        .Q(p_0_in[1]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_awaddr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[4]_i_1_n_0 ),
        .Q(p_0_in[2]),
        .R(axi_awready_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    axi_awready_i_1
       (.I0(s00_axi_aresetn),
        .O(axi_awready_i_1_n_0));
  LUT4 #(
    .INIT(16'h2000)) 
    axi_awready_i_2
       (.I0(aw_en_reg_n_0),
        .I1(S_AXI_AWREADY),
        .I2(s00_axi_awvalid),
        .I3(s00_axi_wvalid),
        .O(axi_awready0));
  FDRE axi_awready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_awready0),
        .Q(S_AXI_AWREADY),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000FFFF80008000)) 
    axi_bvalid_i_1
       (.I0(s00_axi_awvalid),
        .I1(s00_axi_wvalid),
        .I2(S_AXI_AWREADY),
        .I3(S_AXI_WREADY),
        .I4(s00_axi_bready),
        .I5(s00_axi_bvalid),
        .O(axi_bvalid_i_1_n_0));
  FDRE axi_bvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(s00_axi_bvalid),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'h33E200E200000000)) 
    \axi_rdata[0]_i_2 
       (.I0(tx_data[0]),
        .I1(axi_araddr[2]),
        .I2(rx_data_latched[0]),
        .I3(axi_araddr[3]),
        .I4(clk_div[0]),
        .I5(axi_araddr[4]),
        .O(\axi_rdata[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00E20000)) 
    \axi_rdata[10]_i_1 
       (.I0(tx_data[10]),
        .I1(axi_araddr[2]),
        .I2(rx_data_latched[10]),
        .I3(axi_araddr[3]),
        .I4(axi_araddr[4]),
        .O(reg_data_out[10]));
  LUT5 #(
    .INIT(32'h00E20000)) 
    \axi_rdata[11]_i_1 
       (.I0(tx_data[11]),
        .I1(axi_araddr[2]),
        .I2(rx_data_latched[11]),
        .I3(axi_araddr[3]),
        .I4(axi_araddr[4]),
        .O(reg_data_out[11]));
  LUT5 #(
    .INIT(32'h00E20000)) 
    \axi_rdata[12]_i_1 
       (.I0(tx_data[12]),
        .I1(axi_araddr[2]),
        .I2(rx_data_latched[12]),
        .I3(axi_araddr[3]),
        .I4(axi_araddr[4]),
        .O(reg_data_out[12]));
  LUT5 #(
    .INIT(32'h00E20000)) 
    \axi_rdata[13]_i_1 
       (.I0(tx_data[13]),
        .I1(axi_araddr[2]),
        .I2(rx_data_latched[13]),
        .I3(axi_araddr[3]),
        .I4(axi_araddr[4]),
        .O(reg_data_out[13]));
  LUT5 #(
    .INIT(32'h00E20000)) 
    \axi_rdata[14]_i_1 
       (.I0(tx_data[14]),
        .I1(axi_araddr[2]),
        .I2(rx_data_latched[14]),
        .I3(axi_araddr[3]),
        .I4(axi_araddr[4]),
        .O(reg_data_out[14]));
  LUT5 #(
    .INIT(32'h30200020)) 
    \axi_rdata[15]_i_1 
       (.I0(tx_data[15]),
        .I1(axi_araddr[3]),
        .I2(axi_araddr[4]),
        .I3(axi_araddr[2]),
        .I4(rx_data_latched[15]),
        .O(reg_data_out[15]));
  LUT6 #(
    .INIT(64'hBB888888B8BBB8BB)) 
    \axi_rdata[1]_i_1 
       (.I0(\axi_rdata[1]_i_2_n_0 ),
        .I1(axi_araddr[4]),
        .I2(p_5_in),
        .I3(axi_araddr[3]),
        .I4(data1),
        .I5(axi_araddr[2]),
        .O(reg_data_out[1]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \axi_rdata[1]_i_2 
       (.I0(clk_div[1]),
        .I1(axi_araddr[3]),
        .I2(rx_data_latched[1]),
        .I3(axi_araddr[2]),
        .I4(tx_data[1]),
        .O(\axi_rdata[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000F000AA00CCFF)) 
    \axi_rdata[2]_i_1 
       (.I0(rx_data_latched[2]),
        .I1(tx_data[2]),
        .I2(clk_div[2]),
        .I3(axi_araddr[4]),
        .I4(axi_araddr[2]),
        .I5(axi_araddr[3]),
        .O(reg_data_out[2]));
  LUT3 #(
    .INIT(8'h08)) 
    \axi_rdata[30]_i_1 
       (.I0(s00_axi_arvalid),
        .I1(S_AXI_ARREADY),
        .I2(s00_axi_rvalid),
        .O(slv_reg_rden));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \axi_rdata[30]_i_2 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[4]),
        .O(reg_data_out[30]));
  LUT6 #(
    .INIT(64'h3000B0B030008080)) 
    \axi_rdata[3]_i_1 
       (.I0(clk_div[3]),
        .I1(axi_araddr[3]),
        .I2(axi_araddr[4]),
        .I3(rx_data_latched[3]),
        .I4(axi_araddr[2]),
        .I5(tx_data[3]),
        .O(reg_data_out[3]));
  LUT6 #(
    .INIT(64'h3000B0B030008080)) 
    \axi_rdata[4]_i_1 
       (.I0(clk_div[4]),
        .I1(axi_araddr[3]),
        .I2(axi_araddr[4]),
        .I3(rx_data_latched[4]),
        .I4(axi_araddr[2]),
        .I5(tx_data[4]),
        .O(reg_data_out[4]));
  LUT6 #(
    .INIT(64'h3000B0B030008080)) 
    \axi_rdata[5]_i_1 
       (.I0(clk_div[5]),
        .I1(axi_araddr[3]),
        .I2(axi_araddr[4]),
        .I3(rx_data_latched[5]),
        .I4(axi_araddr[2]),
        .I5(tx_data[5]),
        .O(reg_data_out[5]));
  LUT6 #(
    .INIT(64'h3000B0B030008080)) 
    \axi_rdata[6]_i_1 
       (.I0(clk_div[6]),
        .I1(axi_araddr[3]),
        .I2(axi_araddr[4]),
        .I3(rx_data_latched[6]),
        .I4(axi_araddr[2]),
        .I5(tx_data[6]),
        .O(reg_data_out[6]));
  LUT6 #(
    .INIT(64'h0C0C8C8000008C80)) 
    \axi_rdata[7]_i_1 
       (.I0(clk_div[7]),
        .I1(axi_araddr[4]),
        .I2(axi_araddr[3]),
        .I3(tx_data[7]),
        .I4(axi_araddr[2]),
        .I5(rx_data_latched[7]),
        .O(reg_data_out[7]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'h00E20000)) 
    \axi_rdata[8]_i_1 
       (.I0(tx_data[8]),
        .I1(axi_araddr[2]),
        .I2(rx_data_latched[8]),
        .I3(axi_araddr[3]),
        .I4(axi_araddr[4]),
        .O(reg_data_out[8]));
  LUT5 #(
    .INIT(32'h00E20000)) 
    \axi_rdata[9]_i_1 
       (.I0(tx_data[9]),
        .I1(axi_araddr[2]),
        .I2(rx_data_latched[9]),
        .I3(axi_araddr[3]),
        .I4(axi_araddr[4]),
        .O(reg_data_out[9]));
  FDRE \axi_rdata_reg[0] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[0]),
        .Q(s00_axi_rdata[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[10] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[10]),
        .Q(s00_axi_rdata[10]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[11] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[11]),
        .Q(s00_axi_rdata[11]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[12] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[12]),
        .Q(s00_axi_rdata[12]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[13] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[13]),
        .Q(s00_axi_rdata[13]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[14] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[14]),
        .Q(s00_axi_rdata[14]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[15] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[15]),
        .Q(s00_axi_rdata[15]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[1] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[1]),
        .Q(s00_axi_rdata[1]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[2] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[2]),
        .Q(s00_axi_rdata[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[30] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[30]),
        .Q(s00_axi_rdata[16]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[3] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[3]),
        .Q(s00_axi_rdata[3]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[4] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[4]),
        .Q(s00_axi_rdata[4]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[5] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[5]),
        .Q(s00_axi_rdata[5]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[6] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[6]),
        .Q(s00_axi_rdata[6]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[7] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[7]),
        .Q(s00_axi_rdata[7]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[8] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[8]),
        .Q(s00_axi_rdata[8]),
        .R(axi_awready_i_1_n_0));
  FDRE \axi_rdata_reg[9] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[9]),
        .Q(s00_axi_rdata[9]),
        .R(axi_awready_i_1_n_0));
  LUT4 #(
    .INIT(16'h7444)) 
    axi_rvalid_i_1
       (.I0(s00_axi_rready),
        .I1(s00_axi_rvalid),
        .I2(S_AXI_ARREADY),
        .I3(s00_axi_arvalid),
        .O(axi_rvalid_i_1_n_0));
  FDRE axi_rvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(s00_axi_rvalid),
        .R(axi_awready_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h4000)) 
    axi_wready_i_1
       (.I0(S_AXI_WREADY),
        .I1(aw_en_reg_n_0),
        .I2(s00_axi_awvalid),
        .I3(s00_axi_wvalid),
        .O(axi_wready_i_1_n_0));
  FDRE axi_wready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_wready_i_1_n_0),
        .Q(S_AXI_WREADY),
        .R(axi_awready_i_1_n_0));
  FDRE \clk_div_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg6_reg_n_0_[0] ),
        .Q(clk_div[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \clk_div_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg6_reg_n_0_[1] ),
        .Q(clk_div[1]),
        .R(axi_awready_i_1_n_0));
  FDRE \clk_div_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg6_reg_n_0_[2] ),
        .Q(clk_div[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \clk_div_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg6_reg_n_0_[3] ),
        .Q(clk_div[3]),
        .R(axi_awready_i_1_n_0));
  FDRE \clk_div_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg6_reg_n_0_[4] ),
        .Q(clk_div[4]),
        .R(axi_awready_i_1_n_0));
  FDRE \clk_div_reg[5] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg6_reg_n_0_[5] ),
        .Q(clk_div[5]),
        .R(axi_awready_i_1_n_0));
  FDRE \clk_div_reg[6] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg6_reg_n_0_[6] ),
        .Q(clk_div[6]),
        .R(axi_awready_i_1_n_0));
  FDRE \clk_div_reg[7] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg6_reg_n_0_[7] ),
        .Q(clk_div[7]),
        .R(axi_awready_i_1_n_0));
  FDRE done_latched_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(spi_master_inst_n_6),
        .Q(data1),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[0] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[0]),
        .Q(rx_data_latched[0]),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[10] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[10]),
        .Q(rx_data_latched[10]),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[11] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[11]),
        .Q(rx_data_latched[11]),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[12] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[12]),
        .Q(rx_data_latched[12]),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[13] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[13]),
        .Q(rx_data_latched[13]),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[14] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[14]),
        .Q(rx_data_latched[14]),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[15] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[15]),
        .Q(rx_data_latched[15]),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[1] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[1]),
        .Q(rx_data_latched[1]),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[2] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[2]),
        .Q(rx_data_latched[2]),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[3] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[3]),
        .Q(rx_data_latched[3]),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[4] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[4]),
        .Q(rx_data_latched[4]),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[5] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[5]),
        .Q(rx_data_latched[5]),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[6] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[6]),
        .Q(rx_data_latched[6]),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[7] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[7]),
        .Q(rx_data_latched[7]),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[8] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[8]),
        .Q(rx_data_latched[8]),
        .R(spi_master_inst_n_0));
  FDRE \rx_data_latched_reg[9] 
       (.C(s00_axi_aclk),
        .CE(done),
        .D(rx_data[9]),
        .Q(rx_data_latched[9]),
        .R(spi_master_inst_n_0));
  LUT4 #(
    .INIT(16'hB080)) 
    \slv_reg1[0]_i_1 
       (.I0(\slv_reg1[0]_i_2_n_0 ),
        .I1(\slv_reg1[0]_i_3_n_0 ),
        .I2(\slv_reg6[7]_i_2_n_0 ),
        .I3(\slv_reg1_reg_n_0_[0] ),
        .O(\slv_reg1[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'h00000080)) 
    \slv_reg1[0]_i_2 
       (.I0(p_0_in[0]),
        .I1(s00_axi_wstrb[0]),
        .I2(s00_axi_wdata[0]),
        .I3(p_0_in[1]),
        .I4(p_0_in[2]),
        .O(\slv_reg1[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h3FFF0008)) 
    \slv_reg1[0]_i_3 
       (.I0(s00_axi_wstrb[0]),
        .I1(p_0_in[0]),
        .I2(p_0_in[2]),
        .I3(p_0_in[1]),
        .I4(\slv_reg1_reg_n_0_[0] ),
        .O(\slv_reg1[0]_i_3_n_0 ));
  FDRE \slv_reg1_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg1[0]_i_1_n_0 ),
        .Q(\slv_reg1_reg_n_0_[0] ),
        .R(axi_awready_i_1_n_0));
  LUT4 #(
    .INIT(16'hB080)) 
    \slv_reg2[0]_i_1 
       (.I0(\slv_reg2[0]_i_2_n_0 ),
        .I1(\slv_reg2[0]_i_3_n_0 ),
        .I2(\slv_reg6[7]_i_2_n_0 ),
        .I3(\slv_reg2_reg_n_0_[0] ),
        .O(\slv_reg2[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'h00000080)) 
    \slv_reg2[0]_i_2 
       (.I0(p_0_in[1]),
        .I1(s00_axi_wstrb[0]),
        .I2(s00_axi_wdata[0]),
        .I3(p_0_in[0]),
        .I4(p_0_in[2]),
        .O(\slv_reg2[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT5 #(
    .INIT(32'h3FFF0008)) 
    \slv_reg2[0]_i_3 
       (.I0(s00_axi_wstrb[0]),
        .I1(p_0_in[1]),
        .I2(p_0_in[2]),
        .I3(p_0_in[0]),
        .I4(\slv_reg2_reg_n_0_[0] ),
        .O(\slv_reg2[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFBFFFFFF08000000)) 
    \slv_reg2[1]_i_1 
       (.I0(s00_axi_wdata[1]),
        .I1(\slv_reg6[7]_i_2_n_0 ),
        .I2(\slv_reg2[1]_i_2_n_0 ),
        .I3(s00_axi_wstrb[0]),
        .I4(p_0_in[1]),
        .I5(\slv_reg2_reg_n_0_[1] ),
        .O(\slv_reg2[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \slv_reg2[1]_i_2 
       (.I0(p_0_in[2]),
        .I1(p_0_in[0]),
        .O(\slv_reg2[1]_i_2_n_0 ));
  FDRE \slv_reg2_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg2[0]_i_1_n_0 ),
        .Q(\slv_reg2_reg_n_0_[0] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg2_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg2[1]_i_1_n_0 ),
        .Q(\slv_reg2_reg_n_0_[1] ),
        .R(axi_awready_i_1_n_0));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg4[15]_i_1 
       (.I0(\slv_reg6[7]_i_2_n_0 ),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(s00_axi_wstrb[1]),
        .O(\slv_reg4[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg4[7]_i_1 
       (.I0(\slv_reg6[7]_i_2_n_0 ),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(s00_axi_wstrb[0]),
        .O(\slv_reg4[7]_i_1_n_0 ));
  FDRE \slv_reg4_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(\slv_reg4_reg_n_0_[0] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg4_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(s00_axi_wdata[10]),
        .Q(\slv_reg4_reg_n_0_[10] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg4_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(s00_axi_wdata[11]),
        .Q(\slv_reg4_reg_n_0_[11] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg4_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(s00_axi_wdata[12]),
        .Q(\slv_reg4_reg_n_0_[12] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg4_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(s00_axi_wdata[13]),
        .Q(\slv_reg4_reg_n_0_[13] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg4_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(s00_axi_wdata[14]),
        .Q(\slv_reg4_reg_n_0_[14] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg4_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(s00_axi_wdata[15]),
        .Q(\slv_reg4_reg_n_0_[15] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg4_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(\slv_reg4_reg_n_0_[1] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg4_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(\slv_reg4_reg_n_0_[2] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg4_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(\slv_reg4_reg_n_0_[3] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg4_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(\slv_reg4_reg_n_0_[4] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg4_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(\slv_reg4_reg_n_0_[5] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg4_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(\slv_reg4_reg_n_0_[6] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg4_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(\slv_reg4_reg_n_0_[7] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg4_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(s00_axi_wdata[8]),
        .Q(\slv_reg4_reg_n_0_[8] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg4_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg4[15]_i_1_n_0 ),
        .D(s00_axi_wdata[9]),
        .Q(\slv_reg4_reg_n_0_[9] ),
        .R(axi_awready_i_1_n_0));
  LUT5 #(
    .INIT(32'h20000000)) 
    \slv_reg6[7]_i_1 
       (.I0(\slv_reg6[7]_i_2_n_0 ),
        .I1(p_0_in[0]),
        .I2(p_0_in[1]),
        .I3(s00_axi_wstrb[0]),
        .I4(p_0_in[2]),
        .O(\slv_reg6[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \slv_reg6[7]_i_2 
       (.I0(S_AXI_WREADY),
        .I1(S_AXI_AWREADY),
        .I2(s00_axi_awvalid),
        .I3(s00_axi_wvalid),
        .O(\slv_reg6[7]_i_2_n_0 ));
  FDRE \slv_reg6_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(\slv_reg6_reg_n_0_[0] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg6_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(\slv_reg6_reg_n_0_[1] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg6_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(\slv_reg6_reg_n_0_[2] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg6_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(\slv_reg6_reg_n_0_[3] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg6_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(\slv_reg6_reg_n_0_[4] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg6_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(\slv_reg6_reg_n_0_[5] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg6_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(\slv_reg6_reg_n_0_[6] ),
        .R(axi_awready_i_1_n_0));
  FDRE \slv_reg6_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(\slv_reg6_reg_n_0_[7] ),
        .R(axi_awready_i_1_n_0));
  FDRE spi_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg2_reg_n_0_[1] ),
        .Q(p_5_in),
        .R(axi_awready_i_1_n_0));
  design_1_spi_controller_0_1_spi_master spi_master_inst
       (.D(reg_data_out[0]),
        .E(done),
        .Q(clk_div),
        .SR(spi_master_inst_n_0),
        .axi_araddr(axi_araddr),
        .\axi_rdata_reg[0] (\axi_rdata[0]_i_2_n_0 ),
        .cs_n(cs_n),
        .deassert_cs_reg(spi_master_inst_n_6),
        .done_latched_reg(data1),
        .done_latched_reg_0(slv_reg_rden),
        .miso(miso),
        .mosi(mosi),
        .p_5_in(p_5_in),
        .\rx_data_reg[15] (rx_data),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .sclk(sclk),
        .start(start),
        .sw_rst(sw_rst),
        .\tx_shift_reg[15] (tx_data));
  FDRE start_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg2_reg_n_0_[0] ),
        .Q(start),
        .R(axi_awready_i_1_n_0));
  FDRE sw_rst_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg1_reg_n_0_[0] ),
        .Q(sw_rst),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[0] ),
        .Q(tx_data[0]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[10] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[10] ),
        .Q(tx_data[10]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[11] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[11] ),
        .Q(tx_data[11]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[12] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[12] ),
        .Q(tx_data[12]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[13] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[13] ),
        .Q(tx_data[13]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[14] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[14] ),
        .Q(tx_data[14]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[15] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[15] ),
        .Q(tx_data[15]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[1] ),
        .Q(tx_data[1]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[2] ),
        .Q(tx_data[2]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[3] ),
        .Q(tx_data[3]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[4] ),
        .Q(tx_data[4]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[5] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[5] ),
        .Q(tx_data[5]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[6] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[6] ),
        .Q(tx_data[6]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[7] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[7] ),
        .Q(tx_data[7]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[8] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[8] ),
        .Q(tx_data[8]),
        .R(axi_awready_i_1_n_0));
  FDRE \tx_data_reg[9] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\slv_reg4_reg_n_0_[9] ),
        .Q(tx_data[9]),
        .R(axi_awready_i_1_n_0));
endmodule

(* ORIG_REF_NAME = "spi_cs_ctrl" *) 
module design_1_spi_controller_0_1_spi_cs_ctrl
   (cs_n,
    cs_n_reg_0,
    s00_axi_aclk);
  output cs_n;
  input cs_n_reg_0;
  input s00_axi_aclk;

  wire cs_n;
  wire cs_n_reg_0;
  wire s00_axi_aclk;

  FDRE cs_n_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(cs_n_reg_0),
        .Q(cs_n),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "spi_fsm" *) 
module design_1_spi_controller_0_1_spi_fsm
   (assert_cs,
    E,
    latch_rx_reg_0,
    clk_div_en,
    sclk,
    load_reg_0,
    D,
    s00_axi_aresetn_0,
    \tx_data_reg[15] ,
    deassert_cs_reg_0,
    SR,
    s00_axi_aclk,
    fall_en,
    rise_en,
    axi_araddr,
    \axi_rdata_reg[0] ,
    s00_axi_aresetn,
    sw_rst,
    cs_n,
    start,
    p_5_in,
    \tx_shift_reg[15] ,
    Q,
    done_latched_reg,
    done_latched_reg_0);
  output assert_cs;
  output [0:0]E;
  output [0:0]latch_rx_reg_0;
  output clk_div_en;
  output sclk;
  output [0:0]load_reg_0;
  output [0:0]D;
  output s00_axi_aresetn_0;
  output [15:0]\tx_data_reg[15] ;
  output deassert_cs_reg_0;
  input [0:0]SR;
  input s00_axi_aclk;
  input fall_en;
  input rise_en;
  input [2:0]axi_araddr;
  input \axi_rdata_reg[0] ;
  input s00_axi_aresetn;
  input sw_rst;
  input cs_n;
  input start;
  input [0:0]p_5_in;
  input [15:0]\tx_shift_reg[15] ;
  input [14:0]Q;
  input [0:0]done_latched_reg;
  input [0:0]done_latched_reg_0;

  wire [0:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state[0]_i_1_n_0 ;
  wire \FSM_onehot_state[1]_i_1_n_0 ;
  wire \FSM_onehot_state[2]_i_1_n_0 ;
  wire \FSM_onehot_state[2]_i_2_n_0 ;
  wire \FSM_onehot_state_reg_n_0_[0] ;
  wire \FSM_onehot_state_reg_n_0_[1] ;
  wire \FSM_onehot_state_reg_n_0_[2] ;
  wire [14:0]Q;
  wire [0:0]SR;
  wire assert_cs;
  wire [2:0]axi_araddr;
  wire \axi_rdata_reg[0] ;
  wire [3:0]bit_count;
  wire \bit_count[1]_i_1_n_0 ;
  wire \bit_count[4]_i_1_n_0 ;
  wire \bit_count[4]_i_2_n_0 ;
  wire \bit_count_reg_n_0_[0] ;
  wire \bit_count_reg_n_0_[1] ;
  wire \bit_count_reg_n_0_[2] ;
  wire \bit_count_reg_n_0_[3] ;
  wire \bit_count_reg_n_0_[4] ;
  wire busy_i_1_n_0;
  wire clk_div_en;
  wire clk_div_en_i_1_n_0;
  wire cs_n;
  wire [0:0]data1;
  wire deassert_cs_i_1_n_0;
  wire deassert_cs_reg_0;
  wire [0:0]done_latched_reg;
  wire [0:0]done_latched_reg_0;
  wire fall_en;
  wire latch_rx_i_1_n_0;
  wire latch_rx_i_2_n_0;
  wire [0:0]latch_rx_reg_0;
  wire load_i_1_n_0;
  wire [0:0]load_reg_0;
  wire [0:0]p_5_in;
  wire rise_en;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire s00_axi_aresetn_0;
  wire sclk;
  wire sclk_i_2_n_0;
  wire sclk_i_3_n_0;
  wire start;
  wire sw_rst;
  wire [15:0]\tx_data_reg[15] ;
  wire [15:0]\tx_shift_reg[15] ;

  LUT6 #(
    .INIT(64'hFFFFFFFF00707070)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state[2]_i_2_n_0 ),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(start),
        .I4(p_5_in),
        .I5(\FSM_onehot_state_reg_n_0_[2] ),
        .O(\FSM_onehot_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF0F0F0F0F2A2A2A2)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state[2]_i_2_n_0 ),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(start),
        .I4(p_5_in),
        .I5(\FSM_onehot_state_reg_n_0_[2] ),
        .O(\FSM_onehot_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAA8888888)) 
    \FSM_onehot_state[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state[2]_i_2_n_0 ),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(start),
        .I4(p_5_in),
        .I5(\FSM_onehot_state_reg_n_0_[2] ),
        .O(\FSM_onehot_state[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h00000002)) 
    \FSM_onehot_state[2]_i_2 
       (.I0(\bit_count_reg_n_0_[4] ),
        .I1(\bit_count_reg_n_0_[2] ),
        .I2(\bit_count_reg_n_0_[3] ),
        .I3(\bit_count_reg_n_0_[1] ),
        .I4(\bit_count_reg_n_0_[0] ),
        .O(\FSM_onehot_state[2]_i_2_n_0 ));
  (* FSM_ENCODED_STATES = "IDLE:001,TRANSFER:010,DONE:100," *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[0]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[0] ),
        .S(SR));
  (* FSM_ENCODED_STATES = "IDLE:001,TRANSFER:010,DONE:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[1]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[1] ),
        .R(SR));
  (* FSM_ENCODED_STATES = "IDLE:001,TRANSFER:010,DONE:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[2]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[2] ),
        .R(SR));
  LUT5 #(
    .INIT(32'hFFFF2000)) 
    \axi_rdata[0]_i_1 
       (.I0(axi_araddr[1]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[0]),
        .I3(data1),
        .I4(\axi_rdata_reg[0] ),
        .O(D));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \bit_count[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\bit_count_reg_n_0_[0] ),
        .O(bit_count[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h60)) 
    \bit_count[1]_i_1 
       (.I0(\bit_count_reg_n_0_[0] ),
        .I1(\bit_count_reg_n_0_[1] ),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\bit_count[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \bit_count[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\bit_count_reg_n_0_[1] ),
        .I2(\bit_count_reg_n_0_[0] ),
        .I3(\bit_count_reg_n_0_[2] ),
        .O(bit_count[2]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \bit_count[3]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\bit_count_reg_n_0_[0] ),
        .I2(\bit_count_reg_n_0_[1] ),
        .I3(\bit_count_reg_n_0_[2] ),
        .I4(\bit_count_reg_n_0_[3] ),
        .O(bit_count[3]));
  LUT6 #(
    .INIT(64'hF2222222F0000000)) 
    \bit_count[4]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state[2]_i_2_n_0 ),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(start),
        .I4(p_5_in),
        .I5(rise_en),
        .O(\bit_count[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF800000000000)) 
    \bit_count[4]_i_2 
       (.I0(\bit_count_reg_n_0_[3] ),
        .I1(\bit_count_reg_n_0_[2] ),
        .I2(\bit_count_reg_n_0_[1] ),
        .I3(\bit_count_reg_n_0_[0] ),
        .I4(\bit_count_reg_n_0_[4] ),
        .I5(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\bit_count[4]_i_2_n_0 ));
  FDRE \bit_count_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\bit_count[4]_i_1_n_0 ),
        .D(bit_count[0]),
        .Q(\bit_count_reg_n_0_[0] ),
        .R(SR));
  FDRE \bit_count_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\bit_count[4]_i_1_n_0 ),
        .D(\bit_count[1]_i_1_n_0 ),
        .Q(\bit_count_reg_n_0_[1] ),
        .R(SR));
  FDRE \bit_count_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\bit_count[4]_i_1_n_0 ),
        .D(bit_count[2]),
        .Q(\bit_count_reg_n_0_[2] ),
        .R(SR));
  FDRE \bit_count_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\bit_count[4]_i_1_n_0 ),
        .D(bit_count[3]),
        .Q(\bit_count_reg_n_0_[3] ),
        .R(SR));
  FDRE \bit_count_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\bit_count[4]_i_1_n_0 ),
        .D(\bit_count[4]_i_2_n_0 ),
        .Q(\bit_count_reg_n_0_[4] ),
        .R(SR));
  LUT6 #(
    .INIT(64'hF8F8F0FFF8F8F0F0)) 
    busy_i_1
       (.I0(p_5_in),
        .I1(start),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(\FSM_onehot_state_reg_n_0_[2] ),
        .I4(\FSM_onehot_state_reg_n_0_[0] ),
        .I5(data1),
        .O(busy_i_1_n_0));
  FDRE busy_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(busy_i_1_n_0),
        .Q(data1),
        .R(SR));
  LUT6 #(
    .INIT(64'hBABABABFBABABAB0)) 
    clk_div_en_i_1
       (.I0(load_i_1_n_0),
        .I1(\FSM_onehot_state[2]_i_2_n_0 ),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(\FSM_onehot_state_reg_n_0_[2] ),
        .I4(\FSM_onehot_state_reg_n_0_[0] ),
        .I5(clk_div_en),
        .O(clk_div_en_i_1_n_0));
  FDRE clk_div_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(clk_div_en_i_1_n_0),
        .Q(clk_div_en),
        .R(SR));
  LUT5 #(
    .INIT(32'hFFFFDDFD)) 
    cs_n_i_1
       (.I0(s00_axi_aresetn),
        .I1(sw_rst),
        .I2(cs_n),
        .I3(assert_cs),
        .I4(E),
        .O(s00_axi_aresetn_0));
  LUT6 #(
    .INIT(64'h0001000000000000)) 
    deassert_cs_i_1
       (.I0(\bit_count_reg_n_0_[0] ),
        .I1(\bit_count_reg_n_0_[1] ),
        .I2(\bit_count_reg_n_0_[3] ),
        .I3(\bit_count_reg_n_0_[2] ),
        .I4(\bit_count_reg_n_0_[4] ),
        .I5(\FSM_onehot_state_reg_n_0_[1] ),
        .O(deassert_cs_i_1_n_0));
  FDRE deassert_cs_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(deassert_cs_i_1_n_0),
        .Q(E),
        .R(SR));
  LUT6 #(
    .INIT(64'hFBFFFFFFAAAAAAAA)) 
    done_latched_i_1
       (.I0(E),
        .I1(axi_araddr[1]),
        .I2(axi_araddr[2]),
        .I3(axi_araddr[0]),
        .I4(done_latched_reg),
        .I5(done_latched_reg_0),
        .O(deassert_cs_reg_0));
  LUT4 #(
    .INIT(16'h0800)) 
    latch_rx_i_1
       (.I0(rise_en),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .I2(\bit_count_reg_n_0_[4] ),
        .I3(latch_rx_i_2_n_0),
        .O(latch_rx_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    latch_rx_i_2
       (.I0(\bit_count_reg_n_0_[3] ),
        .I1(\bit_count_reg_n_0_[2] ),
        .I2(\bit_count_reg_n_0_[1] ),
        .I3(\bit_count_reg_n_0_[0] ),
        .O(latch_rx_i_2_n_0));
  FDRE latch_rx_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(latch_rx_i_1_n_0),
        .Q(latch_rx_reg_0),
        .R(SR));
  LUT3 #(
    .INIT(8'h80)) 
    load_i_1
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(start),
        .I2(p_5_in),
        .O(load_i_1_n_0));
  FDRE load_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(load_i_1_n_0),
        .Q(assert_cs),
        .R(SR));
  LUT6 #(
    .INIT(64'hFF01FFFFFE00FE00)) 
    sclk_i_2
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(sclk_i_3_n_0),
        .I4(fall_en),
        .I5(sclk),
        .O(sclk_i_2_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    sclk_i_3
       (.I0(\FSM_onehot_state[2]_i_2_n_0 ),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(\FSM_onehot_state_reg_n_0_[2] ),
        .I3(rise_en),
        .O(sclk_i_3_n_0));
  FDSE sclk_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(sclk_i_2_n_0),
        .Q(sclk),
        .S(SR));
  LUT2 #(
    .INIT(4'h8)) 
    \tx_shift[0]_i_1 
       (.I0(assert_cs),
        .I1(\tx_shift_reg[15] [0]),
        .O(\tx_data_reg[15] [0]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[10]_i_1 
       (.I0(\tx_shift_reg[15] [10]),
        .I1(assert_cs),
        .I2(Q[9]),
        .O(\tx_data_reg[15] [10]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[11]_i_1 
       (.I0(\tx_shift_reg[15] [11]),
        .I1(assert_cs),
        .I2(Q[10]),
        .O(\tx_data_reg[15] [11]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[12]_i_1 
       (.I0(\tx_shift_reg[15] [12]),
        .I1(assert_cs),
        .I2(Q[11]),
        .O(\tx_data_reg[15] [12]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[13]_i_1 
       (.I0(\tx_shift_reg[15] [13]),
        .I1(assert_cs),
        .I2(Q[12]),
        .O(\tx_data_reg[15] [13]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[14]_i_1 
       (.I0(\tx_shift_reg[15] [14]),
        .I1(assert_cs),
        .I2(Q[13]),
        .O(\tx_data_reg[15] [14]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \tx_shift[15]_i_1 
       (.I0(assert_cs),
        .I1(fall_en),
        .O(load_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[15]_i_2 
       (.I0(\tx_shift_reg[15] [15]),
        .I1(assert_cs),
        .I2(Q[14]),
        .O(\tx_data_reg[15] [15]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[1]_i_1 
       (.I0(\tx_shift_reg[15] [1]),
        .I1(assert_cs),
        .I2(Q[0]),
        .O(\tx_data_reg[15] [1]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[2]_i_1 
       (.I0(\tx_shift_reg[15] [2]),
        .I1(assert_cs),
        .I2(Q[1]),
        .O(\tx_data_reg[15] [2]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[3]_i_1 
       (.I0(\tx_shift_reg[15] [3]),
        .I1(assert_cs),
        .I2(Q[2]),
        .O(\tx_data_reg[15] [3]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[4]_i_1 
       (.I0(\tx_shift_reg[15] [4]),
        .I1(assert_cs),
        .I2(Q[3]),
        .O(\tx_data_reg[15] [4]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[5]_i_1 
       (.I0(\tx_shift_reg[15] [5]),
        .I1(assert_cs),
        .I2(Q[4]),
        .O(\tx_data_reg[15] [5]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[6]_i_1 
       (.I0(\tx_shift_reg[15] [6]),
        .I1(assert_cs),
        .I2(Q[5]),
        .O(\tx_data_reg[15] [6]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[7]_i_1 
       (.I0(\tx_shift_reg[15] [7]),
        .I1(assert_cs),
        .I2(Q[6]),
        .O(\tx_data_reg[15] [7]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[8]_i_1 
       (.I0(\tx_shift_reg[15] [8]),
        .I1(assert_cs),
        .I2(Q[7]),
        .O(\tx_data_reg[15] [8]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_shift[9]_i_1 
       (.I0(\tx_shift_reg[15] [9]),
        .I1(assert_cs),
        .I2(Q[8]),
        .O(\tx_data_reg[15] [9]));
endmodule

(* ORIG_REF_NAME = "spi_master" *) 
module design_1_spi_controller_0_1_spi_master
   (SR,
    E,
    mosi,
    cs_n,
    sclk,
    D,
    deassert_cs_reg,
    \rx_data_reg[15] ,
    s00_axi_aclk,
    done_latched_reg,
    axi_araddr,
    \axi_rdata_reg[0] ,
    Q,
    s00_axi_aresetn,
    sw_rst,
    start,
    p_5_in,
    \tx_shift_reg[15] ,
    done_latched_reg_0,
    miso);
  output [0:0]SR;
  output [0:0]E;
  output mosi;
  output cs_n;
  output sclk;
  output [0:0]D;
  output deassert_cs_reg;
  output [15:0]\rx_data_reg[15] ;
  input s00_axi_aclk;
  input [0:0]done_latched_reg;
  input [2:0]axi_araddr;
  input \axi_rdata_reg[0] ;
  input [7:0]Q;
  input s00_axi_aresetn;
  input sw_rst;
  input start;
  input [0:0]p_5_in;
  input [15:0]\tx_shift_reg[15] ;
  input [0:0]done_latched_reg_0;
  input miso;

  wire [0:0]D;
  wire [0:0]E;
  wire [7:0]Q;
  wire [0:0]SR;
  wire assert_cs;
  wire [2:0]axi_araddr;
  wire \axi_rdata_reg[0] ;
  wire clk_div_en;
  wire cs_n;
  wire deassert_cs_reg;
  wire [0:0]done_latched_reg;
  wire [0:0]done_latched_reg_0;
  wire fall_en;
  wire latch_rx;
  wire miso;
  wire mosi;
  wire [15:0]p_2_in;
  wire [0:0]p_5_in;
  wire rise_en;
  wire [15:0]\rx_data_reg[15] ;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire sclk;
  wire start;
  wire sw_rst;
  wire [15:0]\tx_shift_reg[15] ;
  wire u_fsm_n_5;
  wire u_fsm_n_7;
  wire u_shift_reg_n_10;
  wire u_shift_reg_n_11;
  wire u_shift_reg_n_12;
  wire u_shift_reg_n_13;
  wire u_shift_reg_n_14;
  wire u_shift_reg_n_15;
  wire u_shift_reg_n_16;
  wire u_shift_reg_n_2;
  wire u_shift_reg_n_3;
  wire u_shift_reg_n_4;
  wire u_shift_reg_n_5;
  wire u_shift_reg_n_6;
  wire u_shift_reg_n_7;
  wire u_shift_reg_n_8;
  wire u_shift_reg_n_9;

  design_1_spi_controller_0_1_spi_clk_div u_clk_div
       (.Q(Q),
        .clk_div_en(clk_div_en),
        .fall_en(fall_en),
        .rise_en(rise_en),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .sw_rst(sw_rst));
  design_1_spi_controller_0_1_spi_cs_ctrl u_cs_ctrl
       (.cs_n(cs_n),
        .cs_n_reg_0(u_fsm_n_7),
        .s00_axi_aclk(s00_axi_aclk));
  design_1_spi_controller_0_1_spi_fsm u_fsm
       (.D(D),
        .E(E),
        .Q({u_shift_reg_n_2,u_shift_reg_n_3,u_shift_reg_n_4,u_shift_reg_n_5,u_shift_reg_n_6,u_shift_reg_n_7,u_shift_reg_n_8,u_shift_reg_n_9,u_shift_reg_n_10,u_shift_reg_n_11,u_shift_reg_n_12,u_shift_reg_n_13,u_shift_reg_n_14,u_shift_reg_n_15,u_shift_reg_n_16}),
        .SR(SR),
        .assert_cs(assert_cs),
        .axi_araddr(axi_araddr),
        .\axi_rdata_reg[0] (\axi_rdata_reg[0] ),
        .clk_div_en(clk_div_en),
        .cs_n(cs_n),
        .deassert_cs_reg_0(deassert_cs_reg),
        .done_latched_reg(done_latched_reg_0),
        .done_latched_reg_0(done_latched_reg),
        .fall_en(fall_en),
        .latch_rx_reg_0(latch_rx),
        .load_reg_0(u_fsm_n_5),
        .p_5_in(p_5_in),
        .rise_en(rise_en),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_aresetn_0(u_fsm_n_7),
        .sclk(sclk),
        .start(start),
        .sw_rst(sw_rst),
        .\tx_data_reg[15] (p_2_in),
        .\tx_shift_reg[15] (\tx_shift_reg[15] ));
  design_1_spi_controller_0_1_spi_shift_reg u_shift_reg
       (.D(p_2_in),
        .E(u_fsm_n_5),
        .Q({u_shift_reg_n_2,u_shift_reg_n_3,u_shift_reg_n_4,u_shift_reg_n_5,u_shift_reg_n_6,u_shift_reg_n_7,u_shift_reg_n_8,u_shift_reg_n_9,u_shift_reg_n_10,u_shift_reg_n_11,u_shift_reg_n_12,u_shift_reg_n_13,u_shift_reg_n_14,u_shift_reg_n_15,u_shift_reg_n_16}),
        .SR(SR),
        .assert_cs(assert_cs),
        .fall_en(fall_en),
        .miso(miso),
        .mosi(mosi),
        .\rx_data_reg[15]_0 (\rx_data_reg[15] ),
        .\rx_data_reg[15]_1 (latch_rx),
        .\rx_shift_reg[15]_0 (rise_en),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .sw_rst(sw_rst));
endmodule

(* ORIG_REF_NAME = "spi_shift_reg" *) 
module design_1_spi_controller_0_1_spi_shift_reg
   (mosi,
    SR,
    Q,
    \rx_data_reg[15]_0 ,
    s00_axi_aclk,
    sw_rst,
    s00_axi_aresetn,
    fall_en,
    assert_cs,
    E,
    D,
    \rx_shift_reg[15]_0 ,
    miso,
    \rx_data_reg[15]_1 );
  output mosi;
  output [0:0]SR;
  output [14:0]Q;
  output [15:0]\rx_data_reg[15]_0 ;
  input s00_axi_aclk;
  input sw_rst;
  input s00_axi_aresetn;
  input fall_en;
  input assert_cs;
  input [0:0]E;
  input [15:0]D;
  input [0:0]\rx_shift_reg[15]_0 ;
  input miso;
  input [0:0]\rx_data_reg[15]_1 ;

  wire [15:0]D;
  wire [0:0]E;
  wire [14:0]Q;
  wire [0:0]SR;
  wire assert_cs;
  wire fall_en;
  wire miso;
  wire mosi;
  wire mosi_i_1_n_0;
  wire p_1_in;
  wire [15:0]\rx_data_reg[15]_0 ;
  wire [0:0]\rx_data_reg[15]_1 ;
  wire [15:0]rx_shift;
  wire [0:0]\rx_shift_reg[15]_0 ;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire sw_rst;

  LUT4 #(
    .INIT(16'hFB08)) 
    mosi_i_1
       (.I0(p_1_in),
        .I1(fall_en),
        .I2(assert_cs),
        .I3(mosi),
        .O(mosi_i_1_n_0));
  FDRE mosi_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(mosi_i_1_n_0),
        .Q(mosi),
        .R(SR));
  FDRE \rx_data_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[0]),
        .Q(\rx_data_reg[15]_0 [0]),
        .R(SR));
  FDRE \rx_data_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[10]),
        .Q(\rx_data_reg[15]_0 [10]),
        .R(SR));
  FDRE \rx_data_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[11]),
        .Q(\rx_data_reg[15]_0 [11]),
        .R(SR));
  FDRE \rx_data_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[12]),
        .Q(\rx_data_reg[15]_0 [12]),
        .R(SR));
  FDRE \rx_data_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[13]),
        .Q(\rx_data_reg[15]_0 [13]),
        .R(SR));
  FDRE \rx_data_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[14]),
        .Q(\rx_data_reg[15]_0 [14]),
        .R(SR));
  FDRE \rx_data_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[15]),
        .Q(\rx_data_reg[15]_0 [15]),
        .R(SR));
  FDRE \rx_data_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[1]),
        .Q(\rx_data_reg[15]_0 [1]),
        .R(SR));
  FDRE \rx_data_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[2]),
        .Q(\rx_data_reg[15]_0 [2]),
        .R(SR));
  FDRE \rx_data_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[3]),
        .Q(\rx_data_reg[15]_0 [3]),
        .R(SR));
  FDRE \rx_data_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[4]),
        .Q(\rx_data_reg[15]_0 [4]),
        .R(SR));
  FDRE \rx_data_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[5]),
        .Q(\rx_data_reg[15]_0 [5]),
        .R(SR));
  FDRE \rx_data_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[6]),
        .Q(\rx_data_reg[15]_0 [6]),
        .R(SR));
  FDRE \rx_data_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[7]),
        .Q(\rx_data_reg[15]_0 [7]),
        .R(SR));
  FDRE \rx_data_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[8]),
        .Q(\rx_data_reg[15]_0 [8]),
        .R(SR));
  FDRE \rx_data_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_reg[15]_1 ),
        .D(rx_shift[9]),
        .Q(\rx_data_reg[15]_0 [9]),
        .R(SR));
  FDRE \rx_shift_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(miso),
        .Q(rx_shift[0]),
        .R(SR));
  FDRE \rx_shift_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[9]),
        .Q(rx_shift[10]),
        .R(SR));
  FDRE \rx_shift_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[10]),
        .Q(rx_shift[11]),
        .R(SR));
  FDRE \rx_shift_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[11]),
        .Q(rx_shift[12]),
        .R(SR));
  FDRE \rx_shift_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[12]),
        .Q(rx_shift[13]),
        .R(SR));
  FDRE \rx_shift_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[13]),
        .Q(rx_shift[14]),
        .R(SR));
  FDRE \rx_shift_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[14]),
        .Q(rx_shift[15]),
        .R(SR));
  FDRE \rx_shift_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[0]),
        .Q(rx_shift[1]),
        .R(SR));
  FDRE \rx_shift_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[1]),
        .Q(rx_shift[2]),
        .R(SR));
  FDRE \rx_shift_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[2]),
        .Q(rx_shift[3]),
        .R(SR));
  FDRE \rx_shift_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[3]),
        .Q(rx_shift[4]),
        .R(SR));
  FDRE \rx_shift_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[4]),
        .Q(rx_shift[5]),
        .R(SR));
  FDRE \rx_shift_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[5]),
        .Q(rx_shift[6]),
        .R(SR));
  FDRE \rx_shift_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[6]),
        .Q(rx_shift[7]),
        .R(SR));
  FDRE \rx_shift_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[7]),
        .Q(rx_shift[8]),
        .R(SR));
  FDRE \rx_shift_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\rx_shift_reg[15]_0 ),
        .D(rx_shift[8]),
        .Q(rx_shift[9]),
        .R(SR));
  LUT2 #(
    .INIT(4'hB)) 
    sclk_i_1
       (.I0(sw_rst),
        .I1(s00_axi_aresetn),
        .O(SR));
  FDRE \tx_shift_reg[0] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[0]),
        .Q(Q[0]),
        .R(SR));
  FDRE \tx_shift_reg[10] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[10]),
        .Q(Q[10]),
        .R(SR));
  FDRE \tx_shift_reg[11] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[11]),
        .Q(Q[11]),
        .R(SR));
  FDRE \tx_shift_reg[12] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[12]),
        .Q(Q[12]),
        .R(SR));
  FDRE \tx_shift_reg[13] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[13]),
        .Q(Q[13]),
        .R(SR));
  FDRE \tx_shift_reg[14] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[14]),
        .Q(Q[14]),
        .R(SR));
  FDRE \tx_shift_reg[15] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[15]),
        .Q(p_1_in),
        .R(SR));
  FDRE \tx_shift_reg[1] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[1]),
        .Q(Q[1]),
        .R(SR));
  FDRE \tx_shift_reg[2] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[2]),
        .Q(Q[2]),
        .R(SR));
  FDRE \tx_shift_reg[3] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[3]),
        .Q(Q[3]),
        .R(SR));
  FDRE \tx_shift_reg[4] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[4]),
        .Q(Q[4]),
        .R(SR));
  FDRE \tx_shift_reg[5] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[5]),
        .Q(Q[5]),
        .R(SR));
  FDRE \tx_shift_reg[6] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[6]),
        .Q(Q[6]),
        .R(SR));
  FDRE \tx_shift_reg[7] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[7]),
        .Q(Q[7]),
        .R(SR));
  FDRE \tx_shift_reg[8] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[8]),
        .Q(Q[8]),
        .R(SR));
  FDRE \tx_shift_reg[9] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[9]),
        .Q(Q[9]),
        .R(SR));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
