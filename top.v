`timescale 1ns / 1ps

module top #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH      = 8
)(
    input  wire                    clk,
    input  wire                    rst,

    // Input data channels
    input  wire [DATA_WIDTH-1:0]   data_in0,
    input  wire [DATA_WIDTH-1:0]   data_in1,
    input  wire [DATA_WIDTH-1:0]   data_in2,
    input  wire [DATA_WIDTH-1:0]   data_in3,

    // Write enable for each FIFO
    input  wire                    wr_en0,
    input  wire                    wr_en1,
    input  wire                    wr_en2,
    input  wire                    wr_en3,

    // Read enable
    input  wire                    rd_en,

    // Output
    output wire [DATA_WIDTH-1:0]   data_out,

    // FIFO status signals
    output wire [3:0]              full,
    output wire [3:0]              empty,

    // Arbiter grant signal
    output wire [3:0]              grant
);
    // FIFO DATA OUTPUTS
    wire [DATA_WIDTH-1:0] fifo0_data;
    wire [DATA_WIDTH-1:0] fifo1_data;
    wire [DATA_WIDTH-1:0] fifo2_data;
    wire [DATA_WIDTH-1:0] fifo3_data;
    // FIFO READ ENABLE SIGNALS
    wire rd_en0;
    wire rd_en1;
    wire rd_en2;
    wire rd_en3;
    // REQUEST SIGNALS TO ARBITER
    wire [3:0] req;
    assign req = ~empty;
    // GENERATE READ ENABLE

    assign rd_en0 = rd_en && grant[0];
    assign rd_en1 = rd_en && grant[1];
    assign rd_en2 = rd_en && grant[2];
    assign rd_en3 = rd_en && grant[3];
    // FIFO 0
    fifo #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH(DEPTH)
    ) fifo_0 (
        .clk      (clk),
        .rst      (rst),
        .wr_en    (wr_en0),
        .rd_en    (rd_en0),
        .data_in  (data_in0),
        .data_out (fifo0_data),
        .full     (full[0]),
        .empty    (empty[0])
    );
    // FIFO 1
    fifo #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH(DEPTH)
    ) fifo_1 (
        .clk      (clk),
        .rst      (rst),
        .wr_en    (wr_en1),
        .rd_en    (rd_en1),
        .data_in  (data_in1),
        .data_out (fifo1_data),
        .full     (full[1]),
        .empty    (empty[1])
    );
    // FIFO 2
    fifo #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH(DEPTH)
    ) fifo_2 (
        .clk      (clk),
        .rst      (rst),
        .wr_en    (wr_en2),
        .rd_en    (rd_en2),
        .data_in  (data_in2),
        .data_out (fifo2_data),
        .full     (full[2]),
        .empty    (empty[2])
    );
    // FIFO 3
    fifo #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH(DEPTH)
    ) fifo_3 (
        .clk      (clk),
        .rst      (rst),
        .wr_en    (wr_en3),
        .rd_en    (rd_en3),
        .data_in  (data_in3),
        .data_out (fifo3_data),
        .full     (full[3]),
        .empty    (empty[3])
    );
    // ROUND-ROBIN ARBITER
    round_robin_arbiter arbiter (
        .clk   (clk),
        .rst   (rst),
        .req   (req),
        .grant (grant)
    );
    // DATA MUX
    data_mux #(
        .DATA_WIDTH(DATA_WIDTH)
    ) mux (
        .fifo0_data (fifo0_data),
        .fifo1_data (fifo1_data),
        .fifo2_data (fifo2_data),
        .fifo3_data (fifo3_data),

        .grant      (grant),

        .data_out   (data_out)
    );

endmodule