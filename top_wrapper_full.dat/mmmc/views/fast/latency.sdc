set_clock_latency -source -early -min   -0.006325 [get_pins {clk_inst/XC}] -clock clk 
set_clock_latency -source -late -min   -0.006325 [get_pins {clk_inst/XC}] -clock clk 
