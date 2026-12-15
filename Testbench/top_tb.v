`timescale 1ns / 1ps

module top_tb;

    parameter DATA_WIDTH = 8;
    parameter DEPTH     = 8;

    reg clk;
    reg rst;

    reg [DATA_WIDTH-1:0] data_in0;
    reg [DATA_WIDTH-1:0] data_in1;
    reg [DATA_WIDTH-1:0] data_in2;
    reg [DATA_WIDTH-1:0] data_in3;

    reg wr_en0;
    reg wr_en1;
    reg wr_en2;
    reg wr_en3;

    reg rd_en;

    wire [DATA_WIDTH-1:0] data_out;
    wire [3:0] full;
    wire [3:0] empty;
    wire [3:0] grant;
    top #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH(DEPTH)
    ) DUT (

        .clk      (clk),
        .rst      (rst),

        .data_in0 (data_in0),
        .data_in1 (data_in1),
        .data_in2 (data_in2),
        .data_in3 (data_in3),

        .wr_en0   (wr_en0),
        .wr_en1   (wr_en1),
        .wr_en2   (wr_en2),
        .wr_en3   (wr_en3),

        .rd_en    (rd_en),

        .data_out (data_out),

        .full     (full),
        .empty    (empty),

        .grant    (grant)
    );
    // CLOCK
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    // MAIN TEST
    initial begin
        // INITIAL VALUES
        rst = 1;

        data_in0 = 8'h00;
        data_in1 = 8'h00;
        data_in2 = 8'h00;
        data_in3 = 8'h00;

        wr_en0 = 0;
        wr_en1 = 0;
        wr_en2 = 0;
        wr_en3 = 0;

        rd_en = 0;


        // ---------------------------------------------------------
        // RESET
        // ---------------------------------------------------------

        #20;
        rst = 0;
        // ---------------- WRITE ----------------

        @(negedge clk);

        data_in0 = 8'h10;
        data_in1 = 8'h20;
        data_in2 = 8'h30;
        data_in3 = 8'h40;

        wr_en0 = 1;
        wr_en1 = 1;
        wr_en2 = 1;
        wr_en3 = 1;
        @(negedge clk);

        wr_en0 = 0;
        wr_en1 = 0;
        wr_en2 = 0;
        wr_en3 = 0;

        // ---------------- READ ----------------

        rd_en = 1;

        repeat (4) begin

            @(negedge clk);


        end

        // ---------------- WRITE ----------------

        @(negedge clk);

        data_in0 = 8'h11;
        data_in1 = 8'h00;
        data_in2 = 8'h33;
        data_in3 = 8'h44;

        wr_en0 = 1;
        wr_en1 = 0;
        wr_en2 = 1;
        wr_en3 = 1;

        @(negedge clk);

        wr_en0 = 0;
        wr_en1 = 0;
        wr_en2 = 0;
        wr_en3 = 0;


        // ---------------- READ ----------------

        repeat (4) begin

            @(negedge clk);

        end

        // ---------------- WRITE ----------------

        @(negedge clk);

        data_in0 = 8'h51;
        data_in1 = 8'h61;
        data_in2 = 8'h00;
        data_in3 = 8'h00;

        wr_en0 = 1;
        wr_en1 = 1;
        wr_en2 = 0;
        wr_en3 = 0;
        @(negedge clk);

        wr_en0 = 0;
        wr_en1 = 0;
        wr_en2 = 0;
        wr_en3 = 0;
        repeat (4) begin

            @(negedge clk);

          
        end

        @(negedge clk);

        data_in0 = 8'hA0;
        data_in1 = 8'h00;
        data_in2 = 8'hC0;
        data_in3 = 8'h00;

        wr_en0 = 1;
        wr_en1 = 0;
        wr_en2 = 1;
        wr_en3 = 0;

        
        @(negedge clk);

        wr_en0 = 0;
        wr_en1 = 0;
        wr_en2 = 0;
        wr_en3 = 0;
        // ---------------- READ ----------------
        repeat (8) begin

            @(negedge clk);
        end
        rd_en = 0;

        #20;

        $finish;

    end

endmodule