module tb_register_8_bit(

    );
    parameter width=8;
    parameter depth=8;
    reg [width-1:0]data_in;
    reg [$clog2(depth)-1:0]address,add1,add2;
    reg enb,rst;
    reg clk=1'b1;
    wire [width-1:0]data_out1,data_out2;
    
    reg [width-1:0] expected_register [0:depth-1];
    
    register_8_bit #(width,depth) dut(data_in,address,clk,enb,rst,add1,add2,data_out1,data_out2);
    always #5 clk=~clk;
    integer i,j,k;
    initial begin
    
    {data_in,address,enb,rst,add1,add2}=0;
    #5;
    rst=1;
    for(k=0;k<depth;k=k+1)
    expected_register[k]=0;
    #10;
    rst=0;
    enb=0;
    #10;
    enb=1;
    
    for(i=0;i<depth;i=i+1)begin
     for(j=0;j<2**width;j=j+1)begin
     @(negedge clk);
     address=i;
     data_in=j;
     
     #10;
     
     expected_register[i]=j;
     for(k=0;k<depth;k=k+1)begin
     add1=k;
     #1; 
     if(expected_register[k]==data_out1) $display("pass: R%0d",k);
     else $display("FAIL: R%0d Expected=%0d Actual=%0d",k, expected_register[k], data_out1);
     add2=k;
     #1; 
     if(expected_register[k]==data_out2) $display("pass: R%0d",k);
     else $display("FAIL: R%0d Expected=%0d Actual=%0d",k, expected_register[k], data_out2);
     end
     end
     end
    $finish;
    end
endmodule
