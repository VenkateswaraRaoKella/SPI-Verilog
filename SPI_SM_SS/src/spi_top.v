module spi_top #(
    parameter DATA_WIDTH = 8,
    parameter CLK_DIV    = 4
)(
    input clk,
    input reset,

    // Master Control
    input start,
    input [DATA_WIDTH-1:0] master_data_in,

    // Slave Transmit Data
    input [DATA_WIDTH-1:0] slave_data_in,

    // Outputs
    output [DATA_WIDTH-1:0] master_data_out,
    output [DATA_WIDTH-1:0] slave_data_out,

    output busy,
    output done
);

// Internal SPI Wires
wire sclk;
wire ss;
wire mosi;
wire miso;

wire master_busy;
wire master_done;

wire slave_busy;
wire slave_done;

// SPI Master
spi_master #(
    .DATA_WIDTH(DATA_WIDTH),
    .CLK_DIV(CLK_DIV)
)
master_inst
(
    .clk(clk),
    .reset(reset),

    .start(start),
    .data_in(master_data_in),

    .miso(miso),

    .mosi(mosi),
    .sclk(sclk),
    .ss(ss),

    .busy(master_busy),
    .done(master_done),

    .data_out(master_data_out)
);

// SPI Slave
spi_slave #(
    .DATA_WIDTH(DATA_WIDTH)
)
slave_inst
(
    .clk(clk),
    .reset(reset),

    .sclk(sclk),
    .ss(ss),

    .mosi(mosi),
    .miso(miso),

    .tx_data(slave_data_in),
    .rx_data(slave_data_out),

    .busy(slave_busy),
    .done(slave_done)
);

// Top-Level Status
assign busy = master_busy | slave_busy;
assign done = master_done & slave_done;

endmodule
