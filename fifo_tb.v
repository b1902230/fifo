module fifo_buffer_tb;

    reg clk;
    reg rst;
    reg op;
    reg ena;

    wire empty;
    wire full;

    wire [7:0] word_r;
    reg [7:0] word_w;

    fifo_buffer dut(
        .clk(clk),
        .rst(rst),
        .op(op),
        .ena(ena),

        .empty(empty),
        .full(full),

        .word_r(word_r),
        .word_w(word_w)
    );

    initial begin
        clk = 0;
    end

    always #1 clk = !clk;

    initial begin
        $dumpfile("fifo.vcd");
        $dumpvars(0, fifo_buffer_tb);

        #20;
        $finish;
    end


endmodule
