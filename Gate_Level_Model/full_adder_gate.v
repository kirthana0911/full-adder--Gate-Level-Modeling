module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output carry
);

wire w1,w2,w3;

xor(w1,a,b);
xor(sum,w1,cin);

and(w2,a,b);
and(w3,w1,cin);

or(carry,w2,w3);

endmodule

module test;

reg a,b,cin;
wire sum,carry;

full_adder dut(
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .carry(carry)
);

initial begin
    $monitor("a=%b b=%b cin=%b sum=%b carry=%b",
             a,b,cin,sum,carry);

    a=0; b=0; cin=0; #10;
    a=0; b=0; cin=1; #10;
    a=0; b=1; cin=0; #10;
    a=0; b=1; cin=1; #10;
    a=1; b=0; cin=0; #10;
    a=1; b=0; cin=1; #10;
    a=1; b=1; cin=0; #10;
    a=1; b=1; cin=1; #10;

    $finish;
end

endmodule
