module tb_8_bit_alu();

    parameter width=8;

    reg [width-1:0] a,b;
    reg [3:0] opcode;

    wire [width-1:0] alu_result;
    wire carry,zero,sign,overflow;

    reg [width-1:0] expected_result;
    reg expected_carry,expected_zero;
    reg expected_sign,expected_overflow;

    reg signed [width:0] signed_a,signed_b;
    reg signed [width:0] signed_result;

    localparam signed [width:0] MAX_SIGNED =
        {2'b00,{(width-1){1'b1}}};

    localparam signed [width:0] MIN_SIGNED =
        {2'b11,{(width-1){1'b0}}};

    integer pass_count=0,fail_count=0;
    integer i,j,k;

    alu_8_bit #(width) dut(
        a,b,opcode,alu_result,
        carry,zero,sign,overflow
    );

    task check_result;
    begin
        #10;

        if ((alu_result === expected_result) &&
            (carry === expected_carry) &&
            (zero === expected_zero) &&
            (sign === expected_sign) &&
            (overflow === expected_overflow))

            pass_count = pass_count + 1;

        else begin
            fail_count = fail_count + 1;

            $display("FAIL: Opcode=%d A=%h B=%h",
                     opcode,a,b);

            $display("Result: Expected=%h Actual=%h",
                     expected_result,alu_result);

            $display("Carry: Expected=%b Actual=%b",
                     expected_carry,carry);

            $display("Zero: Expected=%b Actual=%b",
                     expected_zero,zero);

            $display("Sign: Expected=%b Actual=%b",
                     expected_sign,sign);

            $display("Overflow: Expected=%b Actual=%b",
                     expected_overflow,overflow);
        end
    end
    endtask

    initial begin

        for(k=0;k<14;k=k+1) begin
            opcode=k;

            for(i=0;i<2**width;i=i+1) begin
                for(j=0;j<2**width;j=j+1) begin

                    a=i;
                    b=j;

                    expected_carry=0;
                    expected_overflow=0;
                    expected_result=0;

                    signed_a=$signed(a);
                    signed_b=$signed(b);
                    signed_result=0;

                    case(opcode)

                        4'b0000: begin   // ADD
                            expected_result=a+b;
                            expected_carry=
                                (a>({width{1'b1}}-b));
                            signed_result=signed_a+signed_b;
                        end

                        4'b0001: begin   // SUB
                            expected_result=a-b;
                            expected_carry=(a<b);
                            signed_result=signed_a-signed_b;
                        end

                        4'b0010: begin   // INC
                            expected_result=a+1;
                            expected_carry=(&a);
                            signed_result=signed_a+1;
                        end

                        4'b0011: begin   // DEC
                            expected_result=a-1;
                            expected_carry=(a==0);
                            signed_result=signed_a-1;
                        end

                        4'b0100: expected_result=~a;

                        4'b0101: expected_result=a&b;

                        4'b0110: expected_result=a|b;

                        4'b0111: expected_result=a^b;

                        4'b1000: begin
                            expected_result=a<<1;
                            expected_carry=a[width-1];
                        end

                        4'b1001: begin
                            expected_result=a>>1;
                            expected_carry=a[0];
                        end

                        4'b1010: begin
                            expected_result=
                                {a[width-1],a[width-1:1]};
                            expected_carry=a[0];
                        end

                        4'b1011: expected_result=(a>b);

                        4'b1100: expected_result=(a<b);

                        4'b1101: expected_result=(a==b);

                        default: expected_result=0;

                    endcase

                    // Zero and Sign verification
                    expected_zero=(expected_result==0);
                    expected_sign=expected_result[width-1];

                    // Overflow verification
                    if(opcode<=4'd3)
                        expected_overflow=
                            (signed_result>MAX_SIGNED) ||
                            (signed_result<MIN_SIGNED);

                    check_result;

                end
            end
        end

        $display("Total Tests = %0d",pass_count+fail_count);
        $display("Passed      = %0d",pass_count);
        $display("Failed      = %0d",fail_count);

        $finish;
    end

endmodule