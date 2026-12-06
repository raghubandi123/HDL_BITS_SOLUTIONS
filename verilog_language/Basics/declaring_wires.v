`default_nettype none
module top_module(
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n   ); 

    wire p;
    wire q;
    wire r;
    assign p = a & b;
    assign q = c & d;
    
    assign out = p | q;
    assign r  = p | q;
    assign out_n = ~r;
endmodule
