module alu_8_bit(a,b,opcode,alu_result,carry,zero,sign,overflow
    );
    parameter width=8;
    input wire [width-1:0]a,b;
    input wire [3:0]opcode;
    output reg [width-1:0]alu_result;
    output reg carry,zero,sign,overflow;
    
    
    always@(*)begin
    carry=1'b0;
    overflow=1'b0;
           case(opcode)
           4'b0000:begin
              {carry,alu_result}=a+b;
              overflow = (a[width-1] == b[width-1]) &&
              (alu_result[width-1] != a[width-1]);
              end     
           4'b0001:begin
              {carry,alu_result}=a-b;
              overflow = (a[width-1] != b[width-1]) &&
              (alu_result[width-1] != a[width-1]);
              end
           4'b0010:begin
              {carry,alu_result}=a+1'b1;
              overflow = (a[width-1] == 0) &&
              (alu_result[width-1] == 1);
              end
           4'b0011:begin
              {carry,alu_result}=a-1'b1;
              overflow = (a[width-1] == 1) &&
              (alu_result[width-1] == 0);
              end
           4'b0100:alu_result=~(a);
           4'b0101:{carry,alu_result}=a&b;
           4'b0110:{carry,alu_result}=a|b;
           4'b0111:{carry,alu_result}=a^b;
           4'b1000:{carry,alu_result}=a<<1;
           4'b1001:begin
           carry=a[0];
           alu_result=a>>1;
           end
           4'b1010:begin     //arithmetic right shift
           carry=a[0]; 
           alu_result=$signed(a)>>>1;
           end
           4'b1011:alu_result=(a>b)?8'b1:8'b0;
           4'b1100:alu_result=(a<b)?8'b1:8'b0;
           4'b1101:alu_result=(a==b)?8'b1:8'b0;
           default:alu_result=8'b0;
           endcase 
           
           zero=(alu_result==0)?1'b1:1'b0;
           sign=(alu_result[width-1]==1)?1'b1:1'b0;
           end
endmodule
