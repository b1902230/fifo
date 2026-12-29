module fifo_buffer
#(
    parameter BUFFER_SIZE = 8,
    parameter WORD_SIZE = 8
)
(
    input clk,
    input rst,
    input write,
    input read,

    output reg empty,
    output reg full,

    output [WORD_SIZE-1:0] word_r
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
            if (write & read) begin
            end
            else if (read) begin
                if (front_ptr == back_ptr) begin
                    empty <= 1;
                    full <= 0;
                end
                else begin
                    front_ptr <= front_ptr + 1;
                end
            end
            else if (write) begin
            end
        end
    end

endmodule
