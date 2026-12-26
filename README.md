VLSI Digital Controller - Verilog Implementation

Project Description

This project implements a small synthesizable digital controller using Verilog HDL. The controller processes reset, enable, input A, and input B signals to produce a digital output.

Logic

The output is 1 only when reset is 0, enable is 1, input A is 1, and input B is 1.

Boolean expression:

"output_signal = !reset && enable && input_a && input_b"

Inputs and Output

Signal| Type| Description
reset| Input| Active-high reset signal
enable| Input| Enables the controller
input_a| Input| First logic input
input_b| Input| Second logic input
output_signal| Output| Controller output

Tools Used

- Verilog HDL
- Visual Studio Code
- Icarus Verilog 12.0
- Command Prompt

Project Files

- "vlsi_digital_controller.v" — Main Verilog controller module
- "tb_vlsi_digital_controller.v" — Verilog testbench
- "validation-results.xlsx" — Validation results
- "validation-evidence.png" — Simulation evidence
- "README.md" — Project documentation

Validation

The design was tested using a Verilog testbench with five validation cases.

Test Case| Expected| Observed| Status
Normal Case| 1| 1| PASS
Reset Case| 0| 0| PASS
Enable Off Case| 0| 0| PASS
Missing Input Case| X| X| PASS
Constraint Violation Case| 0| 0| PASS

Validation was performed using Icarus Verilog simulation. The Command Prompt simulation output was saved as validation evidence.

How to Run

1. Open Command Prompt in the project folder.

2. Compile the Verilog source and testbench:

iverilog -o tb_controller tb_vlsi_digital_controller.v vlsi_digital_controller.v

3. Run the simulation:

vvp tb_controller

4. Check the Command Prompt output against the expected validation results.

Assumptions

- All input signals are treated as 1-bit digital signals.
- "reset" is active-high.
- The design is combinational and does not use a clock.
- The validation inputs are synthetic test values.

Limitations

- This project is a small logic demonstration and not a complete hardware controller.
- Validation was performed through simulation using Icarus Verilog.
- No physical FPGA or ASIC implementation was performed.

Validation Evidence

The Verilog testbench was compiled and simulated using Icarus Verilog.

The simulation produced the expected outputs for all five validation cases.

Evidence:

- "validation-evidence.png" — Command Prompt screenshot showing the simulation results.
- "validation-results.xlsx" — Recorded expected and observed results.
