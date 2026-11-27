`timescale 1ns / 1ps

module round_robin_arbiter (
    input  wire       clk,
    input  wire       rst,

    input  wire [3:0] req,

    output reg  [3:0] grant
);
    reg [1:0] priority_ptr;

    integer i;
    reg found;

    always @(*) begin
        // Default: no FIFO is granted
        grant = 4'b0000;
        found = 1'b0;

        for (i = 0; i < 4; i = i + 1) begin

            if (!found) begin

                case ((priority_ptr + i) % 4)

                    0: begin
                        if (req[0]) begin
                            grant[0] = 1'b1;
                            found = 1'b1;
                        end
                    end

                    1: begin
                        if (req[1]) begin
                            grant[1] = 1'b1;
                            found = 1'b1;
                        end
                    end

                    2: begin
                        if (req[2]) begin
                            grant[2] = 1'b1;
                            found = 1'b1;
                        end
                    end

                    3: begin
                        if (req[3]) begin
                            grant[3] = 1'b1;
                            found = 1'b1;
                        end
                    end

                endcase
            end
        end
    end


    // Update of a priority pointer 
    always @(posedge clk) begin

        if (rst) begin
            priority_ptr <= 2'b00;
        end

        else begin

            if (grant[0])
                priority_ptr <= 2'b01;

            else if (grant[1])
                priority_ptr <= 2'b10;

            else if (grant[2])
                priority_ptr <= 2'b11;

            else if (grant[3])
                priority_ptr <= 2'b00;

        end
    end

endmodule