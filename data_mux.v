`timescale 1ns / 1ps

module data_mux #(
    parameter DATA_WIDTH = 8
)(
    input  wire [DATA_WIDTH-1:0] fifo0_data,
    input  wire [DATA_WIDTH-1:0] fifo1_data,
    input  wire [DATA_WIDTH-1:0] fifo2_data,
    input  wire [DATA_WIDTH-1:0] fifo3_data,

    input  wire [3:0] grant,

    output reg [DATA_WIDTH-1:0] data_out
);

    always @(*) begin

        // Default output
        data_out = {DATA_WIDTH{1'b0}};

        case (grant)

            4'b0001: begin
                data_out = fifo0_data;
            end

            4'b0010: begin
                data_out = fifo1_data;
            end

            4'b0100: begin
                data_out = fifo2_data;
            end

            4'b1000: begin
                data_out = fifo3_data;
            end


        endcase
    end

endmodule