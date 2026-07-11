// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.2 (win64) Build 2258646 Thu Jun 14 20:03:12 MDT 2018
// Date        : Sun Jul  5 21:53:26 2026
// Host        : LAPTOP-BUUSCC3B running 64-bit major release  (build 9200)
// Command     : write_verilog synthesized_netlist.v
// Design      : spi_top
// Purpose     : This is a Verilog netlist of the current design or from a specific cell of the design. The output is an
//               IEEE 1364-2001 compliant Verilog HDL file that contains netlist information obtained from the input
//               design files.
// Device      : xc7a12ticsg325-1L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module spi_master
   (master_busy,
    sclk,
    ss,
    D,
    E,
    \shift_tx_reg[0]_0 ,
    done_OBUF,
    Q,
    CLK,
    AR,
    start_IBUF,
    miso_reg,
    master_data_in_IBUF,
    slave_done);
  output master_busy;
  output sclk;
  output ss;
  output [0:0]D;
  output [0:0]E;
  output [0:0]\shift_tx_reg[0]_0 ;
  output done_OBUF;
  output [7:0]Q;
  input CLK;
  input [0:0]AR;
  input start_IBUF;
  input [0:0]miso_reg;
  input [7:0]master_data_in_IBUF;
  input slave_done;

  wire \<const1> ;
  wire [0:0]AR;
  wire CLK;
  wire [0:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state[0]_i_1_n_0 ;
  wire \FSM_onehot_state[1]_i_1_n_0 ;
  wire \FSM_onehot_state[1]_i_2_n_0 ;
  wire \FSM_onehot_state[2]_i_1_n_0 ;
  wire \FSM_onehot_state[2]_i_2_n_0 ;
  (* RTL_KEEP = "yes" *) wire \FSM_onehot_state_reg_n_0_[0] ;
  (* RTL_KEEP = "yes" *) wire \FSM_onehot_state_reg_n_0_[1] ;
  (* RTL_KEEP = "yes" *) wire \FSM_onehot_state_reg_n_0_[2] ;
  wire [7:0]Q;
  wire \bit_count[0]_i_1_n_0 ;
  wire \bit_count[0]_i_2_n_0 ;
  wire \bit_count[1]_i_1_n_0 ;
  wire \bit_count[2]_i_1_n_0 ;
  wire \bit_count[2]_i_2_n_0 ;
  wire \bit_count_reg_n_0_[0] ;
  wire \bit_count_reg_n_0_[1] ;
  wire \bit_count_reg_n_0_[2] ;
  wire busy_i_1_n_0;
  wire [1:0]clk_count;
  wire \clk_count[0]_i_1_n_0 ;
  wire \clk_count[1]_i_1_n_0 ;
  wire \data_out[7]_i_1_n_0 ;
  wire done_OBUF;
  wire master_busy;
  wire [7:0]master_data_in_IBUF;
  wire master_done;
  wire [0:0]miso_reg;
  wire mosi_i_1_n_0;
  wire sclk;
  wire sclk_i_1_n_0;
  wire [6:0]shift_rx;
  wire \shift_rx[0]_i_1_n_0 ;
  wire \shift_rx[1]_i_1_n_0 ;
  wire \shift_rx[2]_i_1_n_0 ;
  wire \shift_rx[3]_i_1_n_0 ;
  wire \shift_rx[4]_i_1_n_0 ;
  wire \shift_rx[5]_i_1_n_0 ;
  wire \shift_rx[6]_i_1_n_0 ;
  wire \shift_rx[6]_i_2_n_0 ;
  wire [7:0]shift_tx;
  wire \shift_tx[0]_i_1_n_0 ;
  wire \shift_tx[1]_i_1_n_0 ;
  wire \shift_tx[2]_i_1_n_0 ;
  wire \shift_tx[3]_i_1_n_0 ;
  wire \shift_tx[4]_i_1_n_0 ;
  wire \shift_tx[5]_i_1_n_0 ;
  wire \shift_tx[6]_i_1_n_0 ;
  wire \shift_tx[7]_i_1_n_0 ;
  wire \shift_tx[7]_i_2_n_0 ;
  wire [0:0]\shift_tx_reg[0]_0 ;
  wire slave_done;
  wire ss;
  wire ss_i_1_n_0;
  wire start_IBUF;

  LUT6 #(
    .INIT(64'hFFFF0777FFFF0000)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(\FSM_onehot_state[1]_i_2_n_0 ),
        .I1(sclk),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(start_IBUF),
        .I4(\FSM_onehot_state_reg_n_0_[2] ),
        .I5(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\FSM_onehot_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF0F0F7F7F0F0F080)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(\FSM_onehot_state[1]_i_2_n_0 ),
        .I1(sclk),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(start_IBUF),
        .I4(\FSM_onehot_state_reg_n_0_[2] ),
        .I5(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\FSM_onehot_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \FSM_onehot_state[1]_i_2 
       (.I0(clk_count[0]),
        .I1(\bit_count_reg_n_0_[1] ),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(\bit_count_reg_n_0_[0] ),
        .I4(\bit_count_reg_n_0_[2] ),
        .I5(clk_count[1]),
        .O(\FSM_onehot_state[1]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \FSM_onehot_state[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state[2]_i_2_n_0 ),
        .I2(\FSM_onehot_state_reg_n_0_[2] ),
        .O(\FSM_onehot_state[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF888)) 
    \FSM_onehot_state[2]_i_2 
       (.I0(\FSM_onehot_state[1]_i_2_n_0 ),
        .I1(sclk),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(start_IBUF),
        .I4(\FSM_onehot_state_reg_n_0_[2] ),
        .O(\FSM_onehot_state[2]_i_2_n_0 ));
  (* FSM_ENCODED_STATES = "IDLE:001,TRANSFER:010,FINISH:100," *) 
  (* KEEP = "yes" *) 
  FDPE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(CLK),
        .CE(\<const1> ),
        .D(\FSM_onehot_state[0]_i_1_n_0 ),
        .PRE(AR),
        .Q(\FSM_onehot_state_reg_n_0_[0] ));
  (* FSM_ENCODED_STATES = "IDLE:001,TRANSFER:010,FINISH:100," *) 
  (* KEEP = "yes" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(\FSM_onehot_state[1]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[1] ));
  (* FSM_ENCODED_STATES = "IDLE:001,TRANSFER:010,FINISH:100," *) 
  (* KEEP = "yes" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(\FSM_onehot_state[2]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[2] ));
  VCC VCC
       (.P(\<const1> ));
  LUT6 #(
    .INIT(64'h003F3F3FAA808080)) 
    \bit_count[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\bit_count[0]_i_2_n_0 ),
        .I2(sclk),
        .I3(start_IBUF),
        .I4(\FSM_onehot_state_reg_n_0_[0] ),
        .I5(\bit_count_reg_n_0_[0] ),
        .O(\bit_count[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2AAA000000000000)) 
    \bit_count[0]_i_2 
       (.I0(clk_count[0]),
        .I1(\bit_count_reg_n_0_[0] ),
        .I2(\bit_count_reg_n_0_[1] ),
        .I3(\bit_count_reg_n_0_[2] ),
        .I4(\FSM_onehot_state_reg_n_0_[1] ),
        .I5(clk_count[1]),
        .O(\bit_count[0]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h2F80)) 
    \bit_count[1]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\bit_count_reg_n_0_[0] ),
        .I2(\bit_count[2]_i_2_n_0 ),
        .I3(\bit_count_reg_n_0_[1] ),
        .O(\bit_count[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h4CFF8000)) 
    \bit_count[2]_i_1 
       (.I0(\bit_count_reg_n_0_[0] ),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .I2(\bit_count_reg_n_0_[1] ),
        .I3(\bit_count[2]_i_2_n_0 ),
        .I4(\bit_count_reg_n_0_[2] ),
        .O(\bit_count[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \bit_count[2]_i_2 
       (.I0(\bit_count[0]_i_2_n_0 ),
        .I1(sclk),
        .I2(start_IBUF),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\bit_count[2]_i_2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \bit_count_reg[0] 
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(\bit_count[0]_i_1_n_0 ),
        .Q(\bit_count_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \bit_count_reg[1] 
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(\bit_count[1]_i_1_n_0 ),
        .Q(\bit_count_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \bit_count_reg[2] 
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(\bit_count[2]_i_1_n_0 ),
        .Q(\bit_count_reg_n_0_[2] ));
  LUT4 #(
    .INIT(16'h8B88)) 
    busy_i_1
       (.I0(start_IBUF),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(\FSM_onehot_state_reg_n_0_[2] ),
        .I3(master_busy),
        .O(busy_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    busy_reg
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(busy_i_1_n_0),
        .Q(master_busy));
  LUT2 #(
    .INIT(4'h2)) 
    \clk_count[0]_i_1 
       (.I0(master_busy),
        .I1(clk_count[0]),
        .O(\clk_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h60)) 
    \clk_count[1]_i_1 
       (.I0(clk_count[0]),
        .I1(clk_count[1]),
        .I2(master_busy),
        .O(\clk_count[1]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \clk_count_reg[0] 
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(\clk_count[0]_i_1_n_0 ),
        .Q(clk_count[0]));
  FDCE #(
    .INIT(1'b0)) 
    \clk_count_reg[1] 
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(\clk_count[1]_i_1_n_0 ),
        .Q(clk_count[1]));
  LUT2 #(
    .INIT(4'h8)) 
    \data_out[7]_i_1 
       (.I0(\FSM_onehot_state[1]_i_2_n_0 ),
        .I1(sclk),
        .O(\data_out[7]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \data_out_reg[0] 
       (.C(CLK),
        .CE(\data_out[7]_i_1_n_0 ),
        .CLR(AR),
        .D(miso_reg),
        .Q(Q[0]));
  FDCE #(
    .INIT(1'b0)) 
    \data_out_reg[1] 
       (.C(CLK),
        .CE(\data_out[7]_i_1_n_0 ),
        .CLR(AR),
        .D(shift_rx[0]),
        .Q(Q[1]));
  FDCE #(
    .INIT(1'b0)) 
    \data_out_reg[2] 
       (.C(CLK),
        .CE(\data_out[7]_i_1_n_0 ),
        .CLR(AR),
        .D(shift_rx[1]),
        .Q(Q[2]));
  FDCE #(
    .INIT(1'b0)) 
    \data_out_reg[3] 
       (.C(CLK),
        .CE(\data_out[7]_i_1_n_0 ),
        .CLR(AR),
        .D(shift_rx[2]),
        .Q(Q[3]));
  FDCE #(
    .INIT(1'b0)) 
    \data_out_reg[4] 
       (.C(CLK),
        .CE(\data_out[7]_i_1_n_0 ),
        .CLR(AR),
        .D(shift_rx[3]),
        .Q(Q[4]));
  FDCE #(
    .INIT(1'b0)) 
    \data_out_reg[5] 
       (.C(CLK),
        .CE(\data_out[7]_i_1_n_0 ),
        .CLR(AR),
        .D(shift_rx[4]),
        .Q(Q[5]));
  FDCE #(
    .INIT(1'b0)) 
    \data_out_reg[6] 
       (.C(CLK),
        .CE(\data_out[7]_i_1_n_0 ),
        .CLR(AR),
        .D(shift_rx[5]),
        .Q(Q[6]));
  FDCE #(
    .INIT(1'b0)) 
    \data_out_reg[7] 
       (.C(CLK),
        .CE(\data_out[7]_i_1_n_0 ),
        .CLR(AR),
        .D(shift_rx[6]),
        .Q(Q[7]));
  LUT2 #(
    .INIT(4'h8)) 
    done_OBUF_inst_i_1
       (.I0(master_done),
        .I1(slave_done),
        .O(done_OBUF));
  FDCE #(
    .INIT(1'b0)) 
    done_reg
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(\FSM_onehot_state_reg_n_0_[2] ),
        .Q(master_done));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT1 #(
    .INIT(2'h1)) 
    miso_i_1
       (.I0(ss),
        .O(E));
  LUT6 #(
    .INIT(64'hFFFFBFFF00008000)) 
    mosi_i_1
       (.I0(shift_tx[7]),
        .I1(clk_count[1]),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(clk_count[0]),
        .I4(sclk),
        .I5(D),
        .O(mosi_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    mosi_reg
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(mosi_i_1_n_0),
        .Q(D));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h7080)) 
    sclk_i_1
       (.I0(clk_count[1]),
        .I1(clk_count[0]),
        .I2(master_busy),
        .I3(sclk),
        .O(sclk_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    sclk_reg
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(sclk_i_1_n_0),
        .Q(sclk));
  LUT2 #(
    .INIT(4'h8)) 
    \shift_rx[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(miso_reg),
        .O(\shift_rx[0]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \shift_rx[1]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(shift_rx[0]),
        .O(\shift_rx[1]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \shift_rx[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(shift_rx[1]),
        .O(\shift_rx[2]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \shift_rx[3]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(shift_rx[2]),
        .O(\shift_rx[3]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \shift_rx[4]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(shift_rx[3]),
        .O(\shift_rx[4]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \shift_rx[5]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(shift_rx[4]),
        .O(\shift_rx[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF800080008000)) 
    \shift_rx[6]_i_1 
       (.I0(clk_count[0]),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .I2(clk_count[1]),
        .I3(sclk),
        .I4(start_IBUF),
        .I5(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\shift_rx[6]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \shift_rx[6]_i_2 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(shift_rx[5]),
        .O(\shift_rx[6]_i_2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \shift_rx_reg[0] 
       (.C(CLK),
        .CE(\shift_rx[6]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_rx[0]_i_1_n_0 ),
        .Q(shift_rx[0]));
  FDCE #(
    .INIT(1'b0)) 
    \shift_rx_reg[1] 
       (.C(CLK),
        .CE(\shift_rx[6]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_rx[1]_i_1_n_0 ),
        .Q(shift_rx[1]));
  FDCE #(
    .INIT(1'b0)) 
    \shift_rx_reg[2] 
       (.C(CLK),
        .CE(\shift_rx[6]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_rx[2]_i_1_n_0 ),
        .Q(shift_rx[2]));
  FDCE #(
    .INIT(1'b0)) 
    \shift_rx_reg[3] 
       (.C(CLK),
        .CE(\shift_rx[6]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_rx[3]_i_1_n_0 ),
        .Q(shift_rx[3]));
  FDCE #(
    .INIT(1'b0)) 
    \shift_rx_reg[4] 
       (.C(CLK),
        .CE(\shift_rx[6]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_rx[4]_i_1_n_0 ),
        .Q(shift_rx[4]));
  FDCE #(
    .INIT(1'b0)) 
    \shift_rx_reg[5] 
       (.C(CLK),
        .CE(\shift_rx[6]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_rx[5]_i_1_n_0 ),
        .Q(shift_rx[5]));
  FDCE #(
    .INIT(1'b0)) 
    \shift_rx_reg[6] 
       (.C(CLK),
        .CE(\shift_rx[6]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_rx[6]_i_2_n_0 ),
        .Q(shift_rx[6]));
  LUT2 #(
    .INIT(4'h8)) 
    \shift_tx[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(master_data_in_IBUF[0]),
        .O(\shift_tx[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \shift_tx[1]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(master_data_in_IBUF[1]),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(shift_tx[0]),
        .O(\shift_tx[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \shift_tx[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(master_data_in_IBUF[2]),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(shift_tx[1]),
        .O(\shift_tx[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \shift_tx[3]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(master_data_in_IBUF[3]),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(shift_tx[2]),
        .O(\shift_tx[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \shift_tx[4]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(master_data_in_IBUF[4]),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(shift_tx[3]),
        .O(\shift_tx[4]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \shift_tx[5]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(master_data_in_IBUF[5]),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(shift_tx[4]),
        .O(\shift_tx[5]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \shift_tx[6]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(master_data_in_IBUF[6]),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(shift_tx[5]),
        .O(\shift_tx[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hD5C0C0C0C0C0C0C0)) 
    \shift_tx[7]_i_1 
       (.I0(sclk),
        .I1(start_IBUF),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(clk_count[0]),
        .I4(\FSM_onehot_state_reg_n_0_[1] ),
        .I5(clk_count[1]),
        .O(\shift_tx[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \shift_tx[7]_i_1__0 
       (.I0(ss),
        .I1(AR),
        .O(\shift_tx_reg[0]_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \shift_tx[7]_i_2 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(master_data_in_IBUF[7]),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(shift_tx[6]),
        .O(\shift_tx[7]_i_2_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \shift_tx_reg[0] 
       (.C(CLK),
        .CE(\shift_tx[7]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_tx[0]_i_1_n_0 ),
        .Q(shift_tx[0]));
  FDCE #(
    .INIT(1'b0)) 
    \shift_tx_reg[1] 
       (.C(CLK),
        .CE(\shift_tx[7]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_tx[1]_i_1_n_0 ),
        .Q(shift_tx[1]));
  FDCE #(
    .INIT(1'b0)) 
    \shift_tx_reg[2] 
       (.C(CLK),
        .CE(\shift_tx[7]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_tx[2]_i_1_n_0 ),
        .Q(shift_tx[2]));
  FDCE #(
    .INIT(1'b0)) 
    \shift_tx_reg[3] 
       (.C(CLK),
        .CE(\shift_tx[7]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_tx[3]_i_1_n_0 ),
        .Q(shift_tx[3]));
  FDCE #(
    .INIT(1'b0)) 
    \shift_tx_reg[4] 
       (.C(CLK),
        .CE(\shift_tx[7]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_tx[4]_i_1_n_0 ),
        .Q(shift_tx[4]));
  FDCE #(
    .INIT(1'b0)) 
    \shift_tx_reg[5] 
       (.C(CLK),
        .CE(\shift_tx[7]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_tx[5]_i_1_n_0 ),
        .Q(shift_tx[5]));
  FDCE #(
    .INIT(1'b0)) 
    \shift_tx_reg[6] 
       (.C(CLK),
        .CE(\shift_tx[7]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_tx[6]_i_1_n_0 ),
        .Q(shift_tx[6]));
  FDCE #(
    .INIT(1'b0)) 
    \shift_tx_reg[7] 
       (.C(CLK),
        .CE(\shift_tx[7]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_tx[7]_i_2_n_0 ),
        .Q(shift_tx[7]));
  LUT5 #(
    .INIT(32'hFFBFFFB0)) 
    ss_i_1
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(start_IBUF),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(\FSM_onehot_state_reg_n_0_[2] ),
        .I4(ss),
        .O(ss_i_1_n_0));
  FDPE #(
    .INIT(1'b1)) 
    ss_reg
       (.C(CLK),
        .CE(\<const1> ),
        .D(ss_i_1_n_0),
        .PRE(AR),
        .Q(ss));
endmodule

module spi_slave
   (\data_out_reg[0] ,
    slave_done,
    busy_OBUF,
    Q,
    E,
    CLK,
    AR,
    master_busy,
    ss,
    ss_reg,
    D,
    mosi_reg);
  output [0:0]\data_out_reg[0] ;
  output slave_done;
  output busy_OBUF;
  output [7:0]Q;
  input [0:0]E;
  input CLK;
  input [0:0]AR;
  input master_busy;
  input ss;
  input [0:0]ss_reg;
  input [7:0]D;
  input [0:0]mosi_reg;

  wire \<const0> ;
  wire \<const1> ;
  wire [0:0]AR;
  wire CLK;
  wire [7:0]D;
  wire [0:0]E;
  wire [7:0]Q;
  wire [2:0]bit_count;
  wire \bit_count[0]_i_1_n_0 ;
  wire \bit_count[1]_i_1_n_0 ;
  wire \bit_count[2]_i_1_n_0 ;
  wire busy_OBUF;
  wire busy_i_1__0_n_0;
  wire [0:0]\data_out_reg[0] ;
  wire master_busy;
  wire [0:0]mosi_reg;
  wire \rx_data[7]_i_1_n_0 ;
  wire \shift_rx_reg_n_0_[0] ;
  wire \shift_rx_reg_n_0_[1] ;
  wire \shift_rx_reg_n_0_[2] ;
  wire \shift_rx_reg_n_0_[3] ;
  wire \shift_rx_reg_n_0_[4] ;
  wire \shift_rx_reg_n_0_[5] ;
  wire \shift_rx_reg_n_0_[6] ;
  wire [7:0]shift_tx;
  wire slave_busy;
  wire slave_done;
  wire ss;
  wire [0:0]ss_reg;

  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \bit_count[0]_i_1 
       (.I0(bit_count[0]),
        .I1(ss),
        .O(\bit_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \bit_count[1]_i_1 
       (.I0(bit_count[1]),
        .I1(bit_count[0]),
        .I2(ss),
        .O(\bit_count[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h0078)) 
    \bit_count[2]_i_1 
       (.I0(bit_count[1]),
        .I1(bit_count[0]),
        .I2(bit_count[2]),
        .I3(ss),
        .O(\bit_count[2]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \bit_count_reg[0] 
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(\bit_count[0]_i_1_n_0 ),
        .Q(bit_count[0]));
  FDCE #(
    .INIT(1'b0)) 
    \bit_count_reg[1] 
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(\bit_count[1]_i_1_n_0 ),
        .Q(bit_count[1]));
  FDCE #(
    .INIT(1'b0)) 
    \bit_count_reg[2] 
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(\bit_count[2]_i_1_n_0 ),
        .Q(bit_count[2]));
  LUT2 #(
    .INIT(4'hE)) 
    busy_OBUF_inst_i_1
       (.I0(slave_busy),
        .I1(master_busy),
        .O(busy_OBUF));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h1555)) 
    busy_i_1__0
       (.I0(ss),
        .I1(bit_count[2]),
        .I2(bit_count[0]),
        .I3(bit_count[1]),
        .O(busy_i_1__0_n_0));
  FDCE #(
    .INIT(1'b0)) 
    busy_reg
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(busy_i_1__0_n_0),
        .Q(slave_busy));
  FDCE #(
    .INIT(1'b0)) 
    done_reg
       (.C(CLK),
        .CE(\<const1> ),
        .CLR(AR),
        .D(\rx_data[7]_i_1_n_0 ),
        .Q(slave_done));
  FDCE #(
    .INIT(1'b0)) 
    miso_reg
       (.C(CLK),
        .CE(E),
        .CLR(AR),
        .D(shift_tx[7]),
        .Q(\data_out_reg[0] ));
  LUT4 #(
    .INIT(16'h0080)) 
    \rx_data[7]_i_1 
       (.I0(bit_count[2]),
        .I1(bit_count[0]),
        .I2(bit_count[1]),
        .I3(ss),
        .O(\rx_data[7]_i_1_n_0 ));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[0] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(AR),
        .D(mosi_reg),
        .Q(Q[0]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[1] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_rx_reg_n_0_[0] ),
        .Q(Q[1]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[2] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_rx_reg_n_0_[1] ),
        .Q(Q[2]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[3] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_rx_reg_n_0_[2] ),
        .Q(Q[3]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[4] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_rx_reg_n_0_[3] ),
        .Q(Q[4]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[5] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_rx_reg_n_0_[4] ),
        .Q(Q[5]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[6] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_rx_reg_n_0_[5] ),
        .Q(Q[6]));
  FDCE #(
    .INIT(1'b0)) 
    \rx_data_reg[7] 
       (.C(CLK),
        .CE(\rx_data[7]_i_1_n_0 ),
        .CLR(AR),
        .D(\shift_rx_reg_n_0_[6] ),
        .Q(Q[7]));
  FDCE #(
    .INIT(1'b0)) 
    \shift_rx_reg[0] 
       (.C(CLK),
        .CE(E),
        .CLR(AR),
        .D(mosi_reg),
        .Q(\shift_rx_reg_n_0_[0] ));
  FDCE #(
    .INIT(1'b0)) 
    \shift_rx_reg[1] 
       (.C(CLK),
        .CE(E),
        .CLR(AR),
        .D(\shift_rx_reg_n_0_[0] ),
        .Q(\shift_rx_reg_n_0_[1] ));
  FDCE #(
    .INIT(1'b0)) 
    \shift_rx_reg[2] 
       (.C(CLK),
        .CE(E),
        .CLR(AR),
        .D(\shift_rx_reg_n_0_[1] ),
        .Q(\shift_rx_reg_n_0_[2] ));
  FDCE #(
    .INIT(1'b0)) 
    \shift_rx_reg[3] 
       (.C(CLK),
        .CE(E),
        .CLR(AR),
        .D(\shift_rx_reg_n_0_[2] ),
        .Q(\shift_rx_reg_n_0_[3] ));
  FDCE #(
    .INIT(1'b0)) 
    \shift_rx_reg[4] 
       (.C(CLK),
        .CE(E),
        .CLR(AR),
        .D(\shift_rx_reg_n_0_[3] ),
        .Q(\shift_rx_reg_n_0_[4] ));
  FDCE #(
    .INIT(1'b0)) 
    \shift_rx_reg[5] 
       (.C(CLK),
        .CE(E),
        .CLR(AR),
        .D(\shift_rx_reg_n_0_[4] ),
        .Q(\shift_rx_reg_n_0_[5] ));
  FDCE #(
    .INIT(1'b0)) 
    \shift_rx_reg[6] 
       (.C(CLK),
        .CE(E),
        .CLR(AR),
        .D(\shift_rx_reg_n_0_[5] ),
        .Q(\shift_rx_reg_n_0_[6] ));
  FDRE #(
    .INIT(1'b0)) 
    \shift_tx_reg[0] 
       (.C(CLK),
        .CE(ss_reg),
        .D(\<const0> ),
        .Q(shift_tx[0]),
        .R(\<const0> ));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \shift_tx_reg[0]__0 
       (.C(ss),
        .CE(\<const1> ),
        .CLR(AR),
        .D(D[0]),
        .Q(shift_tx[0]));
  FDRE #(
    .INIT(1'b0)) 
    \shift_tx_reg[1] 
       (.C(CLK),
        .CE(ss_reg),
        .D(shift_tx[0]),
        .Q(shift_tx[1]),
        .R(\<const0> ));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \shift_tx_reg[1]__0 
       (.C(ss),
        .CE(\<const1> ),
        .CLR(AR),
        .D(D[1]),
        .Q(shift_tx[1]));
  FDRE #(
    .INIT(1'b0)) 
    \shift_tx_reg[2] 
       (.C(CLK),
        .CE(ss_reg),
        .D(shift_tx[1]),
        .Q(shift_tx[2]),
        .R(\<const0> ));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \shift_tx_reg[2]__0 
       (.C(ss),
        .CE(\<const1> ),
        .CLR(AR),
        .D(D[2]),
        .Q(shift_tx[2]));
  FDRE #(
    .INIT(1'b0)) 
    \shift_tx_reg[3] 
       (.C(CLK),
        .CE(ss_reg),
        .D(shift_tx[2]),
        .Q(shift_tx[3]),
        .R(\<const0> ));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \shift_tx_reg[3]__0 
       (.C(ss),
        .CE(\<const1> ),
        .CLR(AR),
        .D(D[3]),
        .Q(shift_tx[3]));
  FDRE #(
    .INIT(1'b0)) 
    \shift_tx_reg[4] 
       (.C(CLK),
        .CE(ss_reg),
        .D(shift_tx[3]),
        .Q(shift_tx[4]),
        .R(\<const0> ));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \shift_tx_reg[4]__0 
       (.C(ss),
        .CE(\<const1> ),
        .CLR(AR),
        .D(D[4]),
        .Q(shift_tx[4]));
  FDRE #(
    .INIT(1'b0)) 
    \shift_tx_reg[5] 
       (.C(CLK),
        .CE(ss_reg),
        .D(shift_tx[4]),
        .Q(shift_tx[5]),
        .R(\<const0> ));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \shift_tx_reg[5]__0 
       (.C(ss),
        .CE(\<const1> ),
        .CLR(AR),
        .D(D[5]),
        .Q(shift_tx[5]));
  FDRE #(
    .INIT(1'b0)) 
    \shift_tx_reg[6] 
       (.C(CLK),
        .CE(ss_reg),
        .D(shift_tx[5]),
        .Q(shift_tx[6]),
        .R(\<const0> ));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \shift_tx_reg[6]__0 
       (.C(ss),
        .CE(\<const1> ),
        .CLR(AR),
        .D(D[6]),
        .Q(shift_tx[6]));
  FDRE #(
    .INIT(1'b0)) 
    \shift_tx_reg[7] 
       (.C(CLK),
        .CE(ss_reg),
        .D(shift_tx[6]),
        .Q(shift_tx[7]),
        .R(\<const0> ));
  FDCE #(
    .INIT(1'b0),
    .IS_C_INVERTED(1'b1)) 
    \shift_tx_reg[7]__0 
       (.C(ss),
        .CE(\<const1> ),
        .CLR(AR),
        .D(D[7]),
        .Q(shift_tx[7]));
endmodule

(* CLK_DIV = "4" *) (* DATA_WIDTH = "8" *) 
(* STRUCTURAL_NETLIST = "yes" *)
module spi_top
   (clk,
    reset,
    start,
    master_data_in,
    slave_data_in,
    master_data_out,
    slave_data_out,
    busy,
    done);
  input clk;
  input reset;
  input start;
  input [7:0]master_data_in;
  input [7:0]slave_data_in;
  output [7:0]master_data_out;
  output [7:0]slave_data_out;
  output busy;
  output done;

  wire busy;
  wire busy_OBUF;
  wire clk;
  wire clk_IBUF;
  wire clk_IBUF_BUFG;
  wire done;
  wire done_OBUF;
  wire master_busy;
  wire [7:0]master_data_in;
  wire [7:0]master_data_in_IBUF;
  wire [7:0]master_data_out;
  wire [7:0]master_data_out_OBUF;
  wire master_inst_n_5;
  wire miso;
  wire mosi;
  wire p_0_in;
  wire reset;
  wire reset_IBUF;
  wire sclk;
  wire sclk_BUFG;
  wire [7:0]slave_data_in;
  wire [7:0]slave_data_in_IBUF;
  wire [7:0]slave_data_out;
  wire [7:0]slave_data_out_OBUF;
  wire slave_done;
  wire ss;
  wire start;
  wire start_IBUF;

  OBUF busy_OBUF_inst
       (.I(busy_OBUF),
        .O(busy));
  BUFG clk_IBUF_BUFG_inst
       (.I(clk_IBUF),
        .O(clk_IBUF_BUFG));
  IBUF clk_IBUF_inst
       (.I(clk),
        .O(clk_IBUF));
  OBUF done_OBUF_inst
       (.I(done_OBUF),
        .O(done));
  IBUF \master_data_in_IBUF[0]_inst 
       (.I(master_data_in[0]),
        .O(master_data_in_IBUF[0]));
  IBUF \master_data_in_IBUF[1]_inst 
       (.I(master_data_in[1]),
        .O(master_data_in_IBUF[1]));
  IBUF \master_data_in_IBUF[2]_inst 
       (.I(master_data_in[2]),
        .O(master_data_in_IBUF[2]));
  IBUF \master_data_in_IBUF[3]_inst 
       (.I(master_data_in[3]),
        .O(master_data_in_IBUF[3]));
  IBUF \master_data_in_IBUF[4]_inst 
       (.I(master_data_in[4]),
        .O(master_data_in_IBUF[4]));
  IBUF \master_data_in_IBUF[5]_inst 
       (.I(master_data_in[5]),
        .O(master_data_in_IBUF[5]));
  IBUF \master_data_in_IBUF[6]_inst 
       (.I(master_data_in[6]),
        .O(master_data_in_IBUF[6]));
  IBUF \master_data_in_IBUF[7]_inst 
       (.I(master_data_in[7]),
        .O(master_data_in_IBUF[7]));
  OBUF \master_data_out_OBUF[0]_inst 
       (.I(master_data_out_OBUF[0]),
        .O(master_data_out[0]));
  OBUF \master_data_out_OBUF[1]_inst 
       (.I(master_data_out_OBUF[1]),
        .O(master_data_out[1]));
  OBUF \master_data_out_OBUF[2]_inst 
       (.I(master_data_out_OBUF[2]),
        .O(master_data_out[2]));
  OBUF \master_data_out_OBUF[3]_inst 
       (.I(master_data_out_OBUF[3]),
        .O(master_data_out[3]));
  OBUF \master_data_out_OBUF[4]_inst 
       (.I(master_data_out_OBUF[4]),
        .O(master_data_out[4]));
  OBUF \master_data_out_OBUF[5]_inst 
       (.I(master_data_out_OBUF[5]),
        .O(master_data_out[5]));
  OBUF \master_data_out_OBUF[6]_inst 
       (.I(master_data_out_OBUF[6]),
        .O(master_data_out[6]));
  OBUF \master_data_out_OBUF[7]_inst 
       (.I(master_data_out_OBUF[7]),
        .O(master_data_out[7]));
  spi_master master_inst
       (.AR(reset_IBUF),
        .CLK(clk_IBUF_BUFG),
        .D(mosi),
        .E(p_0_in),
        .Q(master_data_out_OBUF),
        .done_OBUF(done_OBUF),
        .master_busy(master_busy),
        .master_data_in_IBUF(master_data_in_IBUF),
        .miso_reg(miso),
        .sclk(sclk),
        .\shift_tx_reg[0]_0 (master_inst_n_5),
        .slave_done(slave_done),
        .ss(ss),
        .start_IBUF(start_IBUF));
  IBUF reset_IBUF_inst
       (.I(reset),
        .O(reset_IBUF));
  BUFG sclk_BUFG_inst
       (.I(sclk),
        .O(sclk_BUFG));
  IBUF \slave_data_in_IBUF[0]_inst 
       (.I(slave_data_in[0]),
        .O(slave_data_in_IBUF[0]));
  IBUF \slave_data_in_IBUF[1]_inst 
       (.I(slave_data_in[1]),
        .O(slave_data_in_IBUF[1]));
  IBUF \slave_data_in_IBUF[2]_inst 
       (.I(slave_data_in[2]),
        .O(slave_data_in_IBUF[2]));
  IBUF \slave_data_in_IBUF[3]_inst 
       (.I(slave_data_in[3]),
        .O(slave_data_in_IBUF[3]));
  IBUF \slave_data_in_IBUF[4]_inst 
       (.I(slave_data_in[4]),
        .O(slave_data_in_IBUF[4]));
  IBUF \slave_data_in_IBUF[5]_inst 
       (.I(slave_data_in[5]),
        .O(slave_data_in_IBUF[5]));
  IBUF \slave_data_in_IBUF[6]_inst 
       (.I(slave_data_in[6]),
        .O(slave_data_in_IBUF[6]));
  IBUF \slave_data_in_IBUF[7]_inst 
       (.I(slave_data_in[7]),
        .O(slave_data_in_IBUF[7]));
  OBUF \slave_data_out_OBUF[0]_inst 
       (.I(slave_data_out_OBUF[0]),
        .O(slave_data_out[0]));
  OBUF \slave_data_out_OBUF[1]_inst 
       (.I(slave_data_out_OBUF[1]),
        .O(slave_data_out[1]));
  OBUF \slave_data_out_OBUF[2]_inst 
       (.I(slave_data_out_OBUF[2]),
        .O(slave_data_out[2]));
  OBUF \slave_data_out_OBUF[3]_inst 
       (.I(slave_data_out_OBUF[3]),
        .O(slave_data_out[3]));
  OBUF \slave_data_out_OBUF[4]_inst 
       (.I(slave_data_out_OBUF[4]),
        .O(slave_data_out[4]));
  OBUF \slave_data_out_OBUF[5]_inst 
       (.I(slave_data_out_OBUF[5]),
        .O(slave_data_out[5]));
  OBUF \slave_data_out_OBUF[6]_inst 
       (.I(slave_data_out_OBUF[6]),
        .O(slave_data_out[6]));
  OBUF \slave_data_out_OBUF[7]_inst 
       (.I(slave_data_out_OBUF[7]),
        .O(slave_data_out[7]));
  spi_slave slave_inst
       (.AR(reset_IBUF),
        .CLK(sclk_BUFG),
        .D(slave_data_in_IBUF),
        .E(p_0_in),
        .Q(slave_data_out_OBUF),
        .busy_OBUF(busy_OBUF),
        .\data_out_reg[0] (miso),
        .master_busy(master_busy),
        .mosi_reg(mosi),
        .slave_done(slave_done),
        .ss(ss),
        .ss_reg(master_inst_n_5));
  IBUF start_IBUF_inst
       (.I(start),
        .O(start_IBUF));
endmodule
