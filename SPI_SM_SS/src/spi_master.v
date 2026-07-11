module spi_master #(
    parameter DATA_WIDTH = 8,
    parameter CLK_DIV    = 4
)(
    input clk,
    input reset,

    input start,
    input [DATA_WIDTH-1:0] data_in,

    input miso,

    output reg mosi,
    output reg sclk,
    output reg ss,

    output reg busy,
    output reg done,

    output reg [DATA_WIDTH-1:0] data_out
);

parameter IDLE     = 2'b00;
parameter TRANSFER = 2'b01;
parameter FINISH   = 2'b10;

reg [1:0] state;

reg [DATA_WIDTH-1:0] shift_tx;
reg [DATA_WIDTH-1:0] shift_rx;

reg [2:0] bit_count;

reg [$clog2(CLK_DIV)-1:0] clk_count;

// SPI Clock Generator
always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        clk_count <= 0;
        sclk <= 0;
    end
    else if(busy)
    begin
        if(clk_count == CLK_DIV-1)
        begin
            clk_count <= 0;
            sclk <= ~sclk;
        end
        else
            clk_count <= clk_count + 1'b1;
    end
    else
    begin
        clk_count <= 0;
        sclk <= 0;
    end
end

// SPI FSM
always @(posedge clk or posedge reset)
begin

    if(reset)
    begin

        state <= IDLE;

        ss <= 1'b1;

        busy <= 1'b0;
        done <= 1'b0;

        bit_count <= 0;

        shift_tx <= 0;
        shift_rx <= 0;

        mosi <= 0;
        data_out <= 0;

    end

    else
    begin

        done <= 1'b0;

        case(state)

        // IDLE
        IDLE:
        begin

            ss <= 1'b1;
            busy <= 1'b0;

            if(start)
            begin

                shift_tx <= data_in;
                shift_rx <= 0;

                bit_count <= 0;

                ss <= 1'b0;
                busy <= 1'b1;

                state <= TRANSFER;

            end

        end
        
        // TRANSFER
        TRANSFER:
        begin

            if(clk_count == CLK_DIV-1 && sclk == 1'b0)
            begin

                // Send MSB first
                mosi <= shift_tx[DATA_WIDTH-1];

                shift_tx <= {shift_tx[DATA_WIDTH-2:0],1'b0};

            end

            if(clk_count == CLK_DIV-1 && sclk == 1'b1)
            begin

                // Receive
                shift_rx <= {shift_rx[DATA_WIDTH-2:0],miso};

                if(bit_count == DATA_WIDTH-1)
                begin

                    shift_rx <= {shift_rx[DATA_WIDTH-2:0],miso};
                    data_out <= {shift_rx[DATA_WIDTH-2:0],miso};

                    state <= FINISH;

                end

                else
                    bit_count <= bit_count + 1'b1;

            end

        end

        // FINISH
        FINISH:
        begin

            busy <= 1'b0;

            ss <= 1'b1;

            done <= 1'b1;

            state <= IDLE;

        end

        default:

            state <= IDLE;

        endcase

    end

end

endmodule
