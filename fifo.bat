iverilog -o fifo.vvp fifo_tb.v fifo.v
vvp fifo.vvp
gtkwave fifo.vcd
