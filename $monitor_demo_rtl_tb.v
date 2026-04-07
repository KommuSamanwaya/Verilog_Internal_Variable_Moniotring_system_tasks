module monitor_demo(
input a,
input b
);

initial
begin
    $monitor("Time=%0t a=%b b=%b",$time,a,b);
end

endmodule

//*****************************************************test_bench

`timescale 1ns/1ps

module tb_monitor_demo;

reg a,b;

monitor_demo dut(
.a(a),
.b(b)
);

initial
begin
$dumpfile("monitor_wave.vcd");
$dumpvars(0,tb_monitor_demo);

a = 0;
b = 0;

#5 a = 1;
#5 b = 1;
#5 a = 0;
#5 b = 0;

#10 $finish;
end

endmodule