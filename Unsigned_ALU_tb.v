`timescale 1ns/1ps

module Unsigned_ALU_tb();

reg          clk_tb;
reg  [15:0]  a_tb,b_tb;
reg  [3:0]   ALU_FUN_tb;
wire         arith_flag_tb,logic_flag_tb,cmp_flag_tb,shift_flag_tb;
wire [15:0]  ALU_OUT_tb;

Unsigned_ALU DUT(
.clk(clk_tb),
.a(a_tb),
.b(b_tb),
.ALU_FUN(ALU_FUN_tb),
.arith_flag(arith_flag_tb),
.logic_flag(logic_flag_tb),
.cmp_flag(cmp_flag_tb),
.shift_flag(shift_flag_tb),
.ALU_OUT(ALU_OUT_tb)
);
 
 //clk generation
 always #5 clk_tb=~clk_tb;
 
 initial
  begin
    
    $dumpfile("Unsigned_ALU.vcd");
    $dumpvars;
    
   clk_tb=1'b0;
   a_tb=16'b0000_0000_1001_0110;//150
   b_tb=16'b0000_0000_0011_0010;//50
   ALU_FUN_tb=4'b0000;
   
   // add test
   $display("add test");
   #10
   if(ALU_OUT_tb==16'b1100_1000 && arith_flag_tb==1'b1)
     $display("add test passed");
   else
     $display("add test failed");
   
   //sub test
   #10
   $display("sub test");
   ALU_FUN_tb=4'b0001;
   #20
   if(ALU_OUT_tb==16'b0110_0100 && arith_flag_tb==1'b1)
    $display("sub test passed");
   else
    $display("sub test failed");
    
    //mul test
    #10
   $display("mul test");
   ALU_FUN_tb=4'b0010;
   #20
   if(ALU_OUT_tb==16'b0001_1101_0100_1100&& arith_flag_tb==1'b1)
    $display("mul test passed");
   else
    $display("mul test failed");
 
   //div test
   #10
   $display("div test");
   ALU_FUN_tb=4'b0011;
   #20
   if(ALU_OUT_tb==16'b0011 && arith_flag_tb==1'b1)
    $display("div test passed");
   else
    $display("div test failed");
  
   // AND test
   #10
   $display("AND test");
   ALU_FUN_tb=4'b0100;
   #20
   if(ALU_OUT_tb==16'b0001_0010 && logic_flag_tb==1'b1)
    $display("AND test passed");
   else
    $display("AND test failed");
   
   //OR test
   #10
   $display("OR test");
   ALU_FUN_tb=4'b0101;
   #20
   if(ALU_OUT_tb==16'b1011_0110 && logic_flag_tb==1'b1)
    $display("OR test passed");
   else
    $display("OR test failed");
  
   //NAND test
   #10
   $display("NAND test");
   ALU_FUN_tb=4'b0110;
   #20
   if(ALU_OUT_tb==16'b1111_1111_1110_1101 && logic_flag_tb==1'b1)
    $display("NAND test passed");
   else
    $display("NAND test failed");
   
   //NOR test
   #10
   $display("NOR test");
   ALU_FUN_tb=4'b0111;
   #20
   if(ALU_OUT_tb==16'b1111_1111_0100_1001 && logic_flag_tb==1'b1)
    $display("NOR test passed");
   else
    $display("NOR test failed");
  
   // equal test
   #10
   $display(" equal test");
   ALU_FUN_tb=4'b1010;
   #20
   if(ALU_OUT_tb==16'b0 && cmp_flag_tb==1'b1)
    $display(" equal test passed");
   else
    $display(" equal test failed");
   
   //greater than test
   #10
   $display("greater than test");
   ALU_FUN_tb=4'b1011;
   #20
   if(ALU_OUT_tb==16'b10 && cmp_flag_tb==1'b1)
    $display("greater than test passed");
   else
    $display("greater than test failed");
   
   //less than test
   #10
   $display("less than test");
   ALU_FUN_tb=4'b1100;
   #20
   if(ALU_OUT_tb==16'b0 && cmp_flag_tb==1'b1)
    $display("less than test passed");
   else
    $display("less than test failed");
   
   //A shift right test
   #10
   $display("A shift right test");
   ALU_FUN_tb=4'b1101;
   #20
   if(ALU_OUT_tb==16'b0100_1011 && shift_flag_tb==1'b1)
    $display("A shift right test passed");
   else
    $display("A shift right test failed");
  
  //A shift left test
   #10
   $display("A shift left test");
   ALU_FUN_tb=4'b1110;
   #20
   if(ALU_OUT_tb==16'b0001_0010_1100 && shift_flag_tb==1'b1)
    $display("A shift left test passed");
   else 
    $display("A shift left test failed");
    
   //B shift right test
   #10
   a_tb=16'b0000_0000_0011_0010;
   $display("B shift right test");
   ALU_FUN_tb=4'b1101;
   #20
   if(ALU_OUT_tb==16'b0001_1001 && shift_flag_tb==1'b1)
    $display("B shift right test passed");
   else
    $display("B shift right test failed");
  
  //B shift left test
   #10
   $display("B shift left test");
   ALU_FUN_tb=4'b1110;
   #20
   if(ALU_OUT_tb==16'b0110_0100 && shift_flag_tb==1'b1)
    $display("B shift left test passed");
   else 
    $display("B shift left test failed");
   
   //nop test
   #10
   $display("nop test");
   ALU_FUN_tb=4'b1111;
   #20
   if(ALU_OUT_tb==16'b0)
    $display("nop test passed");
   else
    $display("nop test failed");
end
endmodule

