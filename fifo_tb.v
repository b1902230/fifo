module fifo_buffer_tb;

    reg clk;
    reg rst;
    reg write;
    reg read;

    wire empty;
    wire full;

    wire [7:0] word_r;

    fifo_buffer dut(
        .clk(clk),
        .rst(rst),
        .write(write),
        .read(read),

        .empty(empty),
        .full(full),

        .word_r(word_r)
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

    task reset_test(input r);
        begin
            rst = r;
        end
    endtask

    task modes_test(input w, input r);
        begin
            write = w;
            read = r;
        end
    endtask

    initial begin
        reset_test(1);
        #1
        reset_test(0);
        modes_test(0,1);
        #1;
    end

endmodule
