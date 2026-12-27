`timescale 1ns / 1ps

module lif_neuron #(
    parameter integer V_WIDTH = 16;
    parameter integer THR_DEFAULT = 64
    parameter integer LEAK_SHIFT = 3
)(
    input wire signed [V_WIDTH-1:0] v_in,
    input wire signed [V_WIDTH-1:0] syn_current,
    input wire signed [V_WIDTH-1:0] threshold,
    input wire enable,
    output reg signed [V_WIDTH-1:0] v_out,
    output reg spike
);
    reg signed [V_WIDTH-1:0] leaked;
    reg signed [V_WIDTH-1:0] integrated;

    always @* begin
        spike = 1'b0;
        v_out = v_in;
        if(enable) begin
            leaked = v_in - (v_in >>> LEAK_SHIFT);
            intergrated = leaked + syn_current;
            if(integrated >= threshold) begin
                spike = 1'b1;
                v_out = {V_WIDTH{1'b0}};
            end
            else begin
                v_out = integrated;
            end
        end
    end
endmodule