# ####################################################################

#  Created by Genus(TM) Synthesis Solution 23.18-s043_1 on Wed Nov 18 09:24:09 -03 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design neander_cpu

create_clock -name "clk" -period 20.0 -waveform {0.0 10.0} [get_ports clk]
set_false_path -from [get_ports rst]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_dout[7]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_dout[6]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_dout[5]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_dout[4]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_dout[3]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_dout[2]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_dout[1]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_dout[0]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports mem_rd]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports mem_wr]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_addr[7]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_addr[6]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_addr[5]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_addr[4]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_addr[3]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_addr[2]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_addr[1]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_addr[0]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_din[7]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_din[6]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_din[5]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_din[4]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_din[3]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_din[2]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_din[1]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {mem_din[0]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports halt]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {ac_out[7]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {ac_out[6]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {ac_out[5]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {ac_out[4]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {ac_out[3]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {ac_out[2]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {ac_out[1]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {ac_out[0]}]
set_wire_load_mode "enclosed"
