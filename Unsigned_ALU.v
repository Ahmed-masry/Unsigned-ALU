module Unsigned_ALU(
                    input wire         clk,
                    input wire [15:0]  a,b,
                    input wire [3:0]   ALU_FUN,
                    output reg         arith_flag,
                    output reg         logic_flag,
                    output reg         cmp_flag,
                    output reg         shift_flag,
                    output reg [15:0]  ALU_OUT

                    );

reg [15:0]OUT;
always@(posedge clk)
  begin
    ALU_OUT<=OUT;
  end
  
always@(*)
  begin
    case(ALU_FUN)
      4'b0000:
       begin
         OUT=a+b;
         arith_flag=1'b1;
         logic_flag=1'b0;
         cmp_flag  =1'b0;
         shift_flag=1'b0;
       end
      4'b0001:
       begin
         OUT=a-b;
         arith_flag=1'b1;
         logic_flag=1'b0;
         cmp_flag  =1'b0;
         shift_flag=1'b0;
       end
      4'b0010:
       begin
         OUT=a*b;
         arith_flag=1'b1;
         logic_flag=1'b0;
         cmp_flag  =1'b0;
         shift_flag=1'b0;
       end
      4'b0011:
       begin
         OUT=a/b;
         arith_flag=1'b1;
         logic_flag=1'b0;
         cmp_flag  =1'b0;
         shift_flag=1'b0;
       end
      4'b0100:
       begin
         OUT=a&b;
         arith_flag=1'b0;
         logic_flag=1'b1;
         cmp_flag  =1'b0;
         shift_flag=1'b0;
       end
      4'b0101:
       begin
         OUT=a|b;
         arith_flag=1'b0;
         logic_flag=1'b1;
         cmp_flag  =1'b0;
         shift_flag=1'b0;
       end
      4'b0110:
       begin
         OUT=~(a&b);
         arith_flag=1'b0;
         logic_flag=1'b1;
         cmp_flag  =1'b0;
         shift_flag=1'b0;
       end
      4'b0111:
       begin
         OUT=~(a|b);
         arith_flag=1'b0;
         logic_flag=1'b1;
         cmp_flag  =1'b0;
         shift_flag=1'b0;
       end
      4'b1000:
       begin
         OUT=a^b;
         arith_flag=1'b0;
         logic_flag=1'b1;
         cmp_flag  =1'b0;
         shift_flag=1'b0;
       end
      4'b1001:
       begin
         OUT=a~^b;
         arith_flag=1'b0;
         logic_flag=1'b1;
         cmp_flag  =1'b0;
         shift_flag=1'b0;
       end
      4'b1010:
       begin
         if(a==b)
           begin
             OUT=16'b1;
           end
         else
           begin
             OUT=16'b0;
           end
         arith_flag=1'b0;
         logic_flag=1'b0;
         cmp_flag  =1'b1;
         shift_flag=1'b0;
       end
      4'b1011:
       begin
         if(a>b)
           begin
             OUT=16'b10;
           end
         else
           begin
             OUT=16'b0;
           end
         arith_flag=1'b0;
         logic_flag=1'b0;
         cmp_flag  =1'b1;
         shift_flag=1'b0;
       end
      4'b1100:
       begin
         if(a<b)
           begin
             OUT=16'b11;
           end
         else
           begin
             OUT=16'b0;
           end
         arith_flag=1'b0;
         logic_flag=1'b0;
         cmp_flag  =1'b1;
         shift_flag=1'b0;
       end
      4'b1101:
       begin
         OUT=a>>1;
         arith_flag=1'b0;
         logic_flag=1'b0;
         cmp_flag  =1'b0;
         shift_flag=1'b1;
       end
      4'b1110:
       begin
         OUT=a<<1;
         arith_flag=1'b0;
         logic_flag=1'b0;
         cmp_flag  =1'b0;
         shift_flag=1'b1;
       end
      default
        begin
         OUT=16'b0;
         arith_flag=1'b0;
         logic_flag=1'b0;
         cmp_flag  =1'b0;
         shift_flag=1'b0;
        end
      endcase
    end
  endmodule
      