set_clock_latency -source -early -max   -0.009625 [get_pins {clk_inst/XC}] -clock clk 
set_clock_latency -source -late -max   -0.009625 [get_pins {clk_inst/XC}] -clock clk 
