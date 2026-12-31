module register_8_bit(data_in,address,clk,enb,rst,add1,add2,data_out1,data_out2
    );
    parameter width=8;
    parameter depth=8;
    
    input [width-1:0]data_in;
    input [$clog2(depth)-1:0]address,add1,add2;
    input clk,enb,rst;
    output [width-1:0]data_out1,data_out2;
    
    integer i;
    reg [width-1:0]register[0:depth-1];
    always@(posedge clk)begin
    if(rst)begin
    for(i=0;i<depth;i=i+1)
    register[i]<=0;
    end
    else if(enb) register[address]<=data_in;
    end
    assign data_out1=register[add1];
    assign data_out2=register[add2];
endmodule
