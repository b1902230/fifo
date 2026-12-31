module fifo_buffer
#(
    parameter BUFFER_SIZE = 8,
    parameter WORD_SIZE = 8
)
(
    input clk,
    input rst,
    input op,
    input ena,

    output reg empty,
    output reg full,

    output [WORD_SIZE-1:0] word_r,
    input [WORD_SIZE-1:0] word_w
);

    always @(posedge clk or posedge rst) begin

    end

endmodule
