# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.18-s082_1 on Mon Oct 06 16:21:57 PKT 2025

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design top_wrapper

create_clock -name "clk" -period 10.0 -waveform {0.0 5.0} [get_pins clk_inst/XC]
set_clock_transition -min 0.1 [get_clocks clk]
set_clock_transition -max 0.5 [get_clocks clk]
set_load -pin_load 50.0 [get_ports {Out[7]}]
set_load -pin_load 50.0 [get_ports {Out[6]}]
set_load -pin_load 50.0 [get_ports {Out[5]}]
set_load -pin_load 50.0 [get_ports {Out[4]}]
set_load -pin_load 50.0 [get_ports {Out[3]}]
set_load -pin_load 50.0 [get_ports {Out[2]}]
set_load -pin_load 50.0 [get_ports {Out[1]}]
set_load -pin_load 50.0 [get_ports {Out[0]}]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks clk] -add_delay -max 2.0 [get_pins A_inst0/C]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.5 [get_pins A_inst0/C]
set_input_delay -clock [get_clocks clk] -add_delay -max 2.0 [get_pins B_inst0/C]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.5 [get_pins B_inst0/C]
set_input_delay -clock [get_clocks clk] -add_delay -max 3.0 [get_pins rst_inst/C]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.5 [get_pins rst_inst/C]
set_output_delay -clock [get_clocks clk] -add_delay -max 5.0 [get_pins out_inst0/I]
set_output_delay -clock [get_clocks clk] -add_delay -min 2.0 [get_pins out_inst0/I]
set_input_transition -min 0.1 [get_ports {A[7]}]
set_input_transition -max 0.5 [get_ports {A[7]}]
set_input_transition -min 0.1 [get_ports {A[6]}]
set_input_transition -max 0.5 [get_ports {A[6]}]
set_input_transition -min 0.1 [get_ports {A[5]}]
set_input_transition -max 0.5 [get_ports {A[5]}]
set_input_transition -min 0.1 [get_ports {A[4]}]
set_input_transition -max 0.5 [get_ports {A[4]}]
set_input_transition -min 0.1 [get_ports {A[3]}]
set_input_transition -max 0.5 [get_ports {A[3]}]
set_input_transition -min 0.1 [get_ports {A[2]}]
set_input_transition -max 0.5 [get_ports {A[2]}]
set_input_transition -min 0.1 [get_ports {A[1]}]
set_input_transition -max 0.5 [get_ports {A[1]}]
set_input_transition -min 0.1 [get_ports {A[0]}]
set_input_transition -max 0.5 [get_ports {A[0]}]
set_input_transition -min 0.1 [get_ports {B[7]}]
set_input_transition -max 0.5 [get_ports {B[7]}]
set_input_transition -min 0.1 [get_ports {B[6]}]
set_input_transition -max 0.5 [get_ports {B[6]}]
set_input_transition -min 0.1 [get_ports {B[5]}]
set_input_transition -max 0.5 [get_ports {B[5]}]
set_input_transition -min 0.1 [get_ports {B[4]}]
set_input_transition -max 0.5 [get_ports {B[4]}]
set_input_transition -min 0.1 [get_ports {B[3]}]
set_input_transition -max 0.5 [get_ports {B[3]}]
set_input_transition -min 0.1 [get_ports {B[2]}]
set_input_transition -max 0.5 [get_ports {B[2]}]
set_input_transition -min 0.1 [get_ports {B[1]}]
set_input_transition -max 0.5 [get_ports {B[1]}]
set_input_transition -min 0.1 [get_ports {B[0]}]
set_input_transition -max 0.5 [get_ports {B[0]}]
set_input_transition -min 0.1 [get_ports {Sel[1]}]
set_input_transition -max 0.5 [get_ports {Sel[1]}]
set_input_transition -min 0.1 [get_ports {Sel[0]}]
set_input_transition -max 0.5 [get_ports {Sel[0]}]
set_input_transition -min 0.1 [get_ports clk]
set_input_transition -max 0.3 [get_ports clk]
set_input_transition -min 0.1 [get_ports rst]
set_input_transition -max 0.5 [get_ports rst]
set_wire_load_mode "segmented"
set_clock_uncertainty -setup 0.2 [get_clocks clk]
set_clock_uncertainty -hold 0.3 [get_clocks clk]
