module top_module ( 
    input [15:0] a, b,
    input cin,
    output cout,
    output [15:0] sum );
	
    wire [4:0]c;
    //bcd_fadd fa1(.a(a[3:0]), .b(b[3:0]), .cin(cin),.cout(c[0]) ,.sum(sum[3:0]));
    //bcd_fadd fa2(.a(a[7:4]), .b(b[7:4]), .cin(c[0]),.cout(c[1]) ,.sum(sum[7:4]));
    //bcd_fadd fa3(.a(a[11:8]), .b(b[11:8]), .cin(c[1]),.cout(c[2]) ,.sum(sum[11:8]));
    //bcd_fadd fa4(.a(a[15:12]), .b(b[15:12]), .cin(c[2]),.cout(cout) ,.sum(sum[15:12]));
    assign c[0]=cin;
    
    genvar i;
    generate
        for (i=0; i<4;i=i+1) begin : bcd_inst
            bcd_fadd fa1(.a(a[4*i +: 4]), 
                         .b(b[4*i +: 4]), 
                         .cin(c[i]),
                         .cout(c[i+1]),
                         .sum(sum[4*i +: 4]));
        end
    endgenerate
    assign cout = c[4];
endmodule
