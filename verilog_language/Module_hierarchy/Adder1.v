module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);	
    	wire cin_1;
    	wire cout_1;
    	wire cout_2;
		assign cin_1=1'b0;
    	
    add16 add_inst1(.a(a[15:0]),  .b(b[15:0] ), .cin(cin_1), .sum(sum[15:0] ), .cout(cout_1));
    add16 add_inst2(.a(a[31:16]), .b(b[31:16]), .cin(cout_1), .sum(sum[31:16]), .cout(cout_2));
    
endmodule
