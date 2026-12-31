module tb_alu_reg_top(
    );
    parameter width=8;
    parameter depth=8;
    
    reg rst,enb;
    reg [width-1:0]external_data;
    reg [$clog2(depth)-1:0]address,add1,add2;
    reg [3:0]opcode;
    reg mux_select;
    wire [width-1:0]alu_result;
    wire carry,zero,sign,overflow;
    reg clk=1'b1;
    
    alu_reg_top #(width,depth) dut(clk,rst,enb,address,add1,add2,opcode,external_data,mux_select,alu_result,carry,zero,sign,overflow);
    
    always #5 clk=~clk;
    
    initial begin
    {rst,enb,address,add1,add2,opcode,external_data,mux_select}=0;
    #5;
    rst=1;
    #10;
    rst=0;
    enb=0;
    #10;
    enb=1;
    @(negedge clk);
    mux_select=0;
    address=5;
    external_data=32;
    #10;
    mux_select=0;
    address=6;
    external_data=25;
    #10;
    enb=0;
    add1=5;
    add2=6;
    opcode=2;
    #10;
    enb=1;
    mux_select=1;
    address=7;
    #10;
    enb=0;
    add1=5;
    add2=6;
    opcode=1;
    #10;
    enb=1;
    mux_select=1;
    address=8;
    #10;
    $finish;
    end
endmodule
