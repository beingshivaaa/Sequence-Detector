/* Mealy sequence detector to detect "1011" */

module mealy_seqd(input clk,rst_n,x,
output z);

reg [3:0] state,next_state;

//STATE ENCODING
parameter A=4'h1;
parameter B=4'h2;
parameter C=4'h3;
parameter D=4'h4;

//State register
always@(posedge clk or negedge rst_n) begin
    if(!rst_n) state<=A;
    else state<=next_state;
end

//Next State Logic
always@(state or x) begin
case(state)

        A: begin
                if(x==0) next_state<=A;
                else next_state<=B;
           end
        B: begin
                if(x==0) next_state<=C;
                else next_state<=B;
           end
        C: begin
                if(x==0) next_state<=A;
                else  next_state<=D;
           end
        D: begin
                if(x==0) next_state<=C;
                else next_state<=A  ;//non-overlapping
                /* next_state<=B; for overlapping */
           end 
endcase
end

//output
assign z=(state==D && x==1) ? 1:0;
endmodule
