module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire [15:0]sum_c0;
    wire [15:0]sum_c1;
    wire cout0;
    wire cout1;
    wire c1;
    add16 cin0(.a(a[31:16]), .b(b[31:16]),.cin(1'b0),.sum(sum_c0),.cout(cout0));
    add16 cin1(.a(a[31:16]), .b(b[31:16]),.cin(1'b1),.sum(sum_c1),.cout(cout1));
    
    add16 inst1(.a(a[15:0]), .b(b[15:0]), .cin(1'b0), .sum(sum[15:0]), .cout(c1));
    
    assign sum = c1?{sum_c1,sum[15:0]} :{sum_c0,sum[15:0]};
endmodule
