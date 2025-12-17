`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Steven Quintana
// Module Name: nano_hamming
// Project Name: NanoHD
//
// Description:
// Combinational FPGA accelerator for hyperdimensional computing inference.
// Computes the Hamming distance between two 64-bit hypervector words using
// associative XOR binding and population count logic in a single cycle.
//
//////////////////////////////////////////////////////////////////////////////////


module nano_hamming(
    input [63:0] test_hv_1,
    input [63:0] class_hv_1,
    output [6:0] ham_dist   // 0-64 hamming distance
    );
    
    reg [6:0] dist;
    integer i;
    
    always @(*) begin
        dist = 0;
        for (i = 0; i < 64; i = i + 1) begin
            dist = dist + (test_hv_1[i] ^ class_hv_1[i]);
        end
    end
    
    assign ham_dist = dist;
    
endmodule
