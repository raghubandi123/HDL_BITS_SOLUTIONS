module top_module( 
    input [99:0] a, b,
    input cin,
    output [99:0] cout,
    output [99:0] sum );
    
    wire [100:0]c;
    assign c[0]=cin;
    assign cout=c[100:1];
    genvar i;
    generate 
        for (i=0;i<100;i=i+1) begin : fadd_inst
            fadd f1(.a(a[i]),
                    .b(b[i]),
                    .cin(c[i]),
                    .cout(c[i+1]),
                    .sum(sum[i]));
        end
    endgenerate

endmodule


module fadd(input a,
           	input b,
            input cin,
            output sum,
            output cout) ;
    
    assign sum = a^b^cin;
    assign cout = a&b | cin&(a^b);
endmodule
