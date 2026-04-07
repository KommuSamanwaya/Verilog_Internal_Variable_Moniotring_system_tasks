module strobe_demo;

reg a,b;

initial
begin
    a = 0;
    b = 0;

    #5 a = 1;
    #5 b = 1;
    #5 a = 0;
    #5 b = 0;
end

initial
begin
    #5  $strobe("Time=%0t a=%b b=%b",$time,a,b);
    #5  $strobe("Time=%0t a=%b b=%b",$time,a,b);
    #5  $strobe("Time=%0t a=%b b=%b",$time,a,b);
    #5  $strobe("Time=%0t a=%b b=%b",$time,a,b);
end

endmodule

//**********************************************************************************test_bench

`timescale 1ns/1ps

module tb_strobe_demo;

strobe_demo dut();

initial
begin
    $dumpfile("strobe_wave.vcd");
    $dumpvars(0,tb_strobe_demo);
end

endmodule