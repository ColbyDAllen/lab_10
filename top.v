`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/01/2026 06:02:29 PM
// Design Name: 
// Module Name: top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

// D Flip Flop
module d_ff(
    input D,        // input [0] sw,   // D FF D, IN
    input clk,      // input btnC,     // D FF clk, IN
    output reg Q,   // output [0] led, // D FF Q, OUT       // reg = "this signal is allowed to be assigned inside an always block."
    output notQ     // output [1] led  // D FF ~Q, OUT
    );
    
    // Output starts low/0
    initial begin
        Q <= 0;     // Q driver
    end
    
    // On each rising clock edge, copy input D to output Q
    // procedural assignment: inside always / initial
    always @(posedge clk) begin   // On the rising edge of clk, copy D into Q
        Q <= D;
    end
    
    // Don't forget to assign ~Q since we haven't used it
    assign notQ = ~Q;       // notQ driver
    
endmodule


// JK Flip Flop w/ Internal D Flip Flop
module jk_ff(
    input J,
    input K,
    input clk,  // clk is the clock input port of the JK module.
    output Q,
    output notQ
    );
    
    wire d_in;
    
    // JK combinational logic:
    // D = J~Q + ~KQ
    assign d_in = (J & notQ) | ((~K) & Q); // <-- review
    
    // Internal D FF
    d_ff jk_dff(
        .D(d_in),
        .clk(clk),      // jk_ff passes clock into d_ff
        .Q(Q),          // connect internal D FF Q directly to jk_ff output Q
        .notQ(notQ)     // connect internal D FF ~Q directly to jk_ff output ~Q
    );
    
endmodule


// T Flip Flop
module t_ff(
    input T,        // T=1 --> J=1, K=1 === toggle; T=0 --> J=0, K=0 === hold
    input clk,      // clk is the clock input port of this T FF module.
    output Q,
    output notQ
    );
    
    // T FF implemented using JK FF:
    // T=0 -> J=K=0 -> hold
    // T=1 -> J=K=1 -> toggle
    jk_ff t_jkff(
        .J(T),
        .K(T),
        .clk(clk),
        .Q(Q),
        .notQ(notQ)
    );
    
endmodule


// Main Top Level Module
module top(
    input [3:0] sw,
    input btnC,         // btnC is the actual board input.
    output [5:0] led
    );
    
    // D FF Wiring
    d_ff d0(
        .D(sw[0]),
        .clk(btnC),
        .Q(led[0]),
        .notQ(led[1])
    );
        
    // JK FF Wiring
    jk_ff jk0(
        .J(sw[1]),
        .K(sw[2]),
        .clk(btnC),
        .Q(led[2]),
        .notQ(led[3])
    );
        
    // T FF Wiring
    t_ff t0(
        .T(sw[3]),
        .clk(btnC),
        .Q(led[4]),
        .notQ(led[5])
    );
    
endmodule
