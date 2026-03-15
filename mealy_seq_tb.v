module mealy_seq_tb;
reg clk;
reg rst_n;
reg x;
wire z;

mealy_seqd dut(clk,rst_n,x,z);

always #2 clk=~clk;

initial begin
$dumpfile("mealy_seq.vcd");
$dumpvars;

clk=0;
rst_n=0; x=0;
#2 rst_n=1;

        #4 x = 1; 
        #4 x = 1; 
        #4 x = 0; 
        #4 x = 1; 
        #4 x = 0; 
        #4 x = 1; 
        #4 x = 0; 
        #4 x = 1; 
        #4 x = 1; 
        #4 x = 1; 
        #4 x = 0; 
        #4 x = 1; 
        #4 x = 0; 
        #4 x = 1; 
        #4 x = 1; 
        #10; 
$finish; 

end
endmodule

