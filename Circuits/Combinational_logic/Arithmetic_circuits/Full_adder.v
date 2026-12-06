module top_module( 
    input  a,
    input  b,
    input cin,
    output cout, sum );

    assign cout = a&b | cin & (a^b);
    assign sum  = a^b ^ cin;
endmodule
