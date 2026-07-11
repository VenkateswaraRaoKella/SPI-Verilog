module spi_top_tb;

parameter DATA_WIDTH = 8;
parameter CLK_DIV    = 4;

reg clk;
reg reset;

reg start;
reg [DATA_WIDTH-1:0] master_data_in;
reg [DATA_WIDTH-1:0] slave_data_in;

wire [DATA_WIDTH-1:0] master_data_out;
wire [DATA_WIDTH-1:0] slave_data_out;

wire busy;
wire done;

// DUT
spi_top #(
    .DATA_WIDTH(DATA_WIDTH),
    .CLK_DIV(CLK_DIV)
)
uut
(
    .clk(clk),
    .reset(reset),

    .start(start),
    .master_data_in(master_data_in),
    .slave_data_in(slave_data_in),

    .master_data_out(master_data_out),
    .slave_data_out(slave_data_out),

    .busy(busy),
    .done(done)
);

// Clock Generation
initial
begin
    clk = 1'b0;
    forever #5 clk = ~clk;
end

// Waveform
initial
begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, spi_top_tb);
end

// Test Stimulus
initial
begin

    reset = 1'b1;
    start = 1'b0;

    master_data_in = 8'h00;
    slave_data_in  = 8'h00;

    #20;
    reset = 1'b0;

    // Transfer 1
    master_data_in = 8'hB2;   //10110010
    slave_data_in  = 8'h3C;   //00111100

    #20;
    start = 1'b1;

    #10;
    start = 1'b0;

    wait(done);

    #100;

    // Transfer 2
    master_data_in = 8'h55;
    slave_data_in  = 8'hAA;

    #20;
    start = 1'b1;

    #10;
    start = 1'b0;

    wait(done);

    #100;

    $finish;

end

// Monitor
initial
begin

    $monitor(
        "Time=%0t  Busy=%b Done=%b Master_TX=%h Master_RX=%h Slave_TX=%h Slave_RX=%h",
        $time,
        busy,
        done,
        master_data_in,
        master_data_out,
        slave_data_in,
        slave_data_out
    );

end

endmodule
