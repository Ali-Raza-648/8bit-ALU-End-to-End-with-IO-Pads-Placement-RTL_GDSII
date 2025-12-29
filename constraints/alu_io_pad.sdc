set sdc_version 2.0

# ==============================================
# Clock Definition
# ==============================================

# Clock on the internal net after the clock pad
create_clock -name clk -period 10 -waveform {0 5} [get_pins {clk_inst/XC}]

# ==============================================
# Clock Characteristics
# ==============================================

set_clock_uncertainty -setup 0.2 [get_clocks clk]
set_clock_uncertainty -hold  0.3 [get_clocks clk]

set_clock_transition -max 0.5 [get_clocks clk]
set_clock_transition -min 0.1 [get_clocks clk]

# ==============================================
# Input Constraints
# ==============================================

# 8-bit A inputs
set_input_delay -clock clk -max 2.0 [get_pins {A_inst0/C A_inst1/C A_inst2/C A_inst3/C A_inst4/C A_inst5/C A_inst6/C A_inst7/C}]
set_input_delay -clock clk -min 0.5 [get_pins {A_inst0/C A_inst1/C A_inst2/C A_inst3/C A_inst4/C A_inst5/C A_inst6/C A_inst7/C}]

# 8-bit B inputs
set_input_delay -clock clk -max 2.0 [get_pins {B_inst0/C B_inst1/C B_inst2/C B_inst3/C B_inst4/C B_inst5/C B_inst6/C B_inst7/C}]
set_input_delay -clock clk -min 0.5 [get_pins {B_inst0/C B_inst1/C B_inst2/C B_inst3/C B_inst4/C B_inst5/C B_inst6/C B_inst7/C}]

# 2-bit Sel inputs
set_input_delay -clock clk -max 2.0 [get_pins {S_0_inst/C S_1_inst/C}]
set_input_delay -clock clk -min 0.5 [get_pins {S_0_inst/C S_1_inst/C}]

# Async reset (relaxed timing or false path)
set_input_delay -clock clk -max 3.0 [get_pins {rst_inst/C}]
set_input_delay -clock clk -min 0.5 [get_pins {rst_inst/C}]
#set_false_path -from [get_pins {rst_inst/C}]

# ==============================================
# Output Constraints
# ==============================================

# 8-bit outputs (use I pin of pad cells)
set_output_delay -clock clk -max 5.0 [get_pins {out_inst0/I out_inst1/I out_inst2/I out_inst3/I out_inst4/I out_inst5/I out_inst6/I out_inst7/I}]
set_output_delay -clock clk -min 2.0 [get_pins {out_inst0/I out_inst1/I out_inst2/I out_inst3/I out_inst4/I out_inst5/I out_inst6/I out_inst7/I}]

# ==============================================
# Environmental Constraints
# ==============================================

# Input transition times at top ports
set_input_transition -max 0.5 [get_ports {A[*] B[*] Sel[*] rst}]
set_input_transition -min 0.1 [get_ports {A[*] B[*] Sel[*] rst}]

# Clock input transition
set_input_transition -max 0.3 [get_ports clk]
set_input_transition -min 0.1 [get_ports clk]

# Output load capacitance (typical pad + PCB trace + next device input)
set_load 50 [get_ports {Out[*]}]
