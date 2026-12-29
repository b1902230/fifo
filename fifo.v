module fifo_buffer
(
    parameter BUFFER_SIZE = 8,
    parameter WORD_SIZE = 8
)
(
    input clk,
    input rst,
    input w,
    input r
);

    reg [WORD_SIZE-1:0] buffer [BUFFER_SIZE-1:0];
    reg [BUFFER_SIZE-1:0] front_ptr;
    reg [BUFFER_SIZE-1:0] back_ptr;

    integer i;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < BUFFER_SIZE; i++) begin
                buffer[i] = 0;
            end
            front_ptr = 0;
            back_ptr = 0;
        end
        else begin
            if (w & r) begin
            end
            else if (r) begin

            end
            else if (w) begin
            end
        end
    end

endmodule
