module spi_slave #(
    parameter DATA_WIDTH = 8
)(
    input clk,
    input reset,

    input sclk,
    input ss,

    input mosi,
    output reg miso,

    input  [DATA_WIDTH-1:0] tx_data,
    output reg [DATA_WIDTH-1:0] rx_data,

    output reg busy,
    output reg done
);

reg [DATA_WIDTH-1:0] shift_tx;
reg [DATA_WIDTH-1:0] shift_rx;

reg [2:0] bit_count;

// Load transmit register when Slave is selected
always @(negedge ss or posedge reset)
begin
    if(reset)
        shift_tx <= {DATA_WIDTH{1'b0}};
    else
        shift_tx <= tx_data;
end

// SPI Slave
always @(posedge sclk or posedge reset)
begin

    if(reset)
    begin
        
        shift_rx  <= {DATA_WIDTH{1'b0}};
        rx_data   <= {DATA_WIDTH{1'b0}};

        bit_count <= 3'd0;

        busy      <= 1'b0;
        done      <= 1'b0;

        miso      <= 1'b0;
    end

    else
    begin

        done <= 1'b0;

        if(!ss)
        begin

            busy <= 1'b1;

            // Receive MOSI (MSB first)
            shift_rx <= {shift_rx[DATA_WIDTH-2:0], mosi};

            // Transmit current MSB
            miso <= shift_tx[DATA_WIDTH-1];

            // Shift transmit register
            shift_tx <= {shift_tx[DATA_WIDTH-2:0],1'b0};

            if(bit_count == DATA_WIDTH-1)
            begin

                rx_data <= {shift_rx[DATA_WIDTH-2:0],mosi};

                bit_count <= 3'd0;

                busy <= 1'b0;
                done <= 1'b1;

            end

            else
            begin

                bit_count <= bit_count + 1'b1;

            end

        end

        else
        begin

            busy <= 1'b0;
            bit_count <= 3'd0;

        end

    end

end

endmodule
