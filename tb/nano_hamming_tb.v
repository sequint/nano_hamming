`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Steven Quintana
// Module Name: nano_hamming_tb
// Project Name: NanoHD
//
// Description:
// Testbench for nano_hamming. Verifies correct Hamming distance computation
// for perfectly aligned and perfectly orthogonal hypervector inputs.
//
//////////////////////////////////////////////////////////////////////////////////


module nano_hamming_tb;
    reg [63:0] test_hv_1;
    reg [63:0] class_hv_1;
    wire [6:0] ham_dist;
    
    nano_hamming dut (
        .test_hv_1(test_hv_1),
        .class_hv_1(class_hv_1),
        .ham_dist(ham_dist)
    );
    
    initial begin
        test_hv_1  = 64'hFFFF_FFFF_FFFF_FFFF;
        class_hv_1 = 64'h0000_0000_0000_0000;
        #1;
        if (ham_dist !== 7'd64) $fatal("Test failed");
    
        test_hv_1  = 64'h0;
        class_hv_1 = 64'h0;
        #1;
        if (ham_dist !== 7'd0) $fatal("Test failed");
    
        $display("All tests passed");
        $finish;
    end
    
endmodule
