module tb_vlsi_digital_controller;
reg reset;
reg enable;
reg input_a;
reg input_b;
wire output_signal;
vlsi_digital_controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_signal(output_signal)
    );
    initial begin
        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1;
        #10;
        $display("Normal Case: output = %b", output_signal);
        reset = 1;
        #10;
        $display("Reset Case: output = %b", output_signal);
        reset = 0;
        enable = 0;
        input_a = 1;
        input_b = 1;
        #10;
        $display("Enable Off Case: output = %b", output_signal);
        reset = 0;
        enable = 1;
        input_a = 1'bx;
        input_b = 1;
        #10;
        $display("Missing Input Case: output = %b", output_signal);
        input_b = 2'b10;
        #10;
        $display("Constraint Violation Case: output = %b", output_signal);
        $finish;
        end
        endmodule