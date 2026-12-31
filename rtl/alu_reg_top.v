module alu_reg_top(clk,rst,enb,address,add1,add2,opcode,external_data,mux_select,alu_result,carry,zero,sign,overflow
    );
    parameter width=8;
    parameter depth=8;
    
    input wire clk,rst,enb;
    input wire [width-1:0]external_data;
    input wire [$clog2(depth)-1:0]address,add1,add2;
    input wire [3:0]opcode;
    input wire mux_select;
    output wire [width-1:0]alu_result;
    output wire carry,zero,sign,overflow;
    
    wire [width-1:0] w1,w2,w3,w4;
    assign alu_result = w3;
    assign w4=(mux_select==0)?external_data:w3;
    
    alu_8_bit #(width) a1 (w1,w2,opcode,w3,carry,zero,sign,overflow);
    register_8_bit #(width,depth) r1(w4,address,clk,enb,rst,add1,add2,w1,w2);
endmodule
