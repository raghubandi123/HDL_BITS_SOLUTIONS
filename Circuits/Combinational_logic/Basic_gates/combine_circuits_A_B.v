module top_module (input x, input y, output z);

    wire out1;
    wire out2;
    assign out1 = (x^y) & x;
    assign out2 = ~(x^y);
    assign z = (out1 | out2 ) ^ (out1 & out2);
    
endmodule
