module top_module (
    input [7:0] a,
    input [7:0] b,
    output [7:0] s,
    output overflow
); //
 
    wire [8:0]c;
    assign c[0]=1'b0;
    
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : fa_instant
            fadd fa (
                .a   (a[i]),
                .b   (b[i]),
                .cin (c[i]),
                .cout(c[i+1]),
                .sum (s[i])
            );
        end
    endgenerate
    // assign s = ...
    // assign overflow = ...
    assign overflow = c[8] ^ c[7];

endmodule


module fadd(
	input a,b,cin,
	output cout,sum
);
    
    assign cout = a&b | cin&(a^b);
    assign sum = a ^ b ^ cin;
endmodule
