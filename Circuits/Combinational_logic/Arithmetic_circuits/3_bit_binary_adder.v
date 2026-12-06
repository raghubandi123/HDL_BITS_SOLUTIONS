module top_module( 
    input  [2:0] a, b,
    input  cin,
    output [2:0] cout,
    output [2:0] sum );
    
    wire   [4:0]c;
    assign c[0]=cin;
    //assign c[4:1]=cout;
   //fadd a1(.a(a[0]),.b(b[0]),.cin(cin),.cout(cout[0]),.sum(sum[0]));
    //fadd a2(.a(a[1]),.b(b[1]),.cin(cout[0]),.cout(cout[1]),.sum(sum[1]));
    genvar i;
    generate
        for (i = 0; i < 3; i = i + 1) begin : fa_instant
            fadd fa (
                .a   (a[i]),
                .b   (b[i]),
                .cin (c[i]),
                .cout(c[i+1]),
                .sum (sum[i])
            );
        end
    endgenerate
    
    assign cout = c[4:1];
        

endmodule

module fadd(
	input  a,
  input  b,
  input cin,
	output cout,sum
);
    
    assign cout = a&b | cin&(a^b);
    assign sum  = a^b ^ cin;
endmodule
