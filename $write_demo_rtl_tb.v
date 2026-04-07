module write_demo(a,b);

input a;
input b;

initial
begin
    $write("Time=%0t a=%b b=%b",$time,a,b);
    #5 $write(" Time=%0t a=%b b=%b",$time,a,b);
    #5 $write(" Time=%0t a=%b b=%b",$time,a,b);
    #5 $write(" Time=%0t a=%b b=%b",$time,a,b);
end

endmodule

//************************************************test_bench

module tb_write_demo;

reg a,b;

write_demo dut(
.a(a),
.b(b)
);

initial
begin
$dumpfile("write_wave.vcd");
$dumpvars(0,tb_write_demo);

a = 0;
b = 0;

#5 a = 1;
#5 b = 1;
#5 a = 0;
#5 b = 0;

#10 $finish;
end

endmodule