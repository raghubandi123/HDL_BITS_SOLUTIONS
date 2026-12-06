module top_module( 
    input a, b, sel,
    output out ); 

   /* wire and1;
    wire and2;
    wire sel_n;
    assign sel_n = ~sel;
    assign and1= sel_n & a;
    assign and2 = sel & b;
    assign out = and1 | and2 ;*/
    
   // assign out = sel ? b : a;
    
    always @(*)begin
        out = sel ? b : a;
    end
    
    
endmodule
