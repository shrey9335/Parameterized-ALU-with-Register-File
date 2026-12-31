`timescale 1ns / 1ps

module tb_register_waveform;

    parameter width=8;
    parameter depth=8;

    reg [width-1:0] data_in;
    reg [$clog2(depth)-1:0] address,add1,add2;
    reg clk=0;
    reg enb,rst;

    wire [width-1:0] data_out1,data_out2;

    register_8_bit #(width,depth) dut(
        data_in,address,clk,enb,rst,
        add1,add2,data_out1,data_out2
    );

    always #5 clk=~clk;

    initial begin

        // Initialization and reset
        {data_in,address,enb,rst,add1,add2}=0;
        rst=1;

        // Write R4 = 32
        @(negedge clk);
        rst=0;
        enb=1;
        address=4;
        data_in=32;

        // Write R5 = 25
        @(negedge clk);
        address=5;
        data_in=25;

        // Dual read operation
        @(negedge clk);
        enb=0;
        add1=4;
        add2=5;

        // Write disable verification
        @(negedge clk);
        address=7;
        data_in=90;
        add1=7;

        // Same register read from both ports
        @(negedge clk);
        add1=5;
        add2=5;

        // Read during write
        @(negedge clk);
        enb=1;
        address=5;
        data_in=50;

        // Synchronous reset
        @(negedge clk);
        enb=0;
        rst=1;

        #10;
        $finish;

    end

endmodule