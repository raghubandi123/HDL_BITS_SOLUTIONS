module top_module (
    input in1,
    input in2,
    input in3,
    output out);
    
    wire   XOR1;
    assign XOR1 = ~(in1 ^ in2);
    assign out = XOR1 ^ in3;

endmodule
