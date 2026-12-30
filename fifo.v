module fifo_buffer
#(
    parameter BUFFER_SIZE = 8,
    parameter WORD_SIZE = 8
)
(
    input clk,
    input rst,
    input op, // 0 for write, 1 for read

    output reg empty,
    output reg full,

    output [WORD_SIZE-1:0] word_r,
    input [WORD_SIZE-1:0] word_w;
);

    reg [WORD_SIZE-1:0] buffer [BUFFER_SIZE-1:0];
    reg [BUFFER_SIZE-1:0] front_ptr;
    reg [BUFFER_SIZE-1:0] back_ptr;

    integer i;

    assign word_r = buffer[front_ptr];

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < BUFFER_SIZE; i++) begin
                buffer[i] <= 0;
            end
            front_ptr <= 0;
            back_ptr <= 0;
        end
        else begin
            if (op) begin
                if (front_ptr == back_ptr) begin
                    empty <= 1;
                    full <= 0;
                end
                else begin
                    front_ptr <= front_ptr + 1;
                    empty <= 0;
                    full <= 0;
                end
            end
            else begin
                if (front_ptr == back_ptr == (BUFFER_SIZE - 1)) begin
                    front_ptr = 0;
                    back_ptr = 0;
                    buffer[front_ptr] = word_w;
                    back_ptr = back_ptr + 1;
                end
                else if (back_ptr == (BUFFER_SIZE - 1)) begin
                    empty <= 0;
                    full <= 1;
                end
                else begin
                    buffer[back_ptr] = word_w;
                    back_ptr = back_ptr + 1;
                    empty <= 0;
                    full <= 0;
                end
            end
        end
    end

endmodule
