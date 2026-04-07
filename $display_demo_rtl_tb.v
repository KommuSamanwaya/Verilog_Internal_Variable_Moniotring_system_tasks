module display_demo;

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
    $display("Time=%0t a=%b b=%b",$time,a,b);
    #5  $display("Time=%0t a=%b b=%b",$time,a,b);
    #5  $display("Time=%0t a=%b b=%b",$time,a,b);
    #5  $display("Time=%0t a=%b b=%b",$time,a,b);
    #5  $display("Time=%0t a=%b b=%b",$time,a,b);
end

endmodule


//*******************************************test_bench

`timescale 1ns/1ps

module tb_display_demo;

    // Signals
    reg a, b;

    // Instantiate the design under test (DUT)
    display_demo dut();

    // Driving signals
    initial begin
        a = 0;
        b = 0;

        #5 a = 1;
        #5 b = 1;
        #5 a = 0;
        #5 b = 0;
    end

    // Monitor signals
    initial begin
        $monitor("Time=%0t | a=%b | b=%b", $time, a, b);
    end

endmodule