module vlsi_digital_controller (
    input wire reset,
    input wire enable,
    input wire input_a,
    input wire input_b,
    output wire output_signal
);

    assign output_signal = !reset && enable && input_a && input_b;

endmodule