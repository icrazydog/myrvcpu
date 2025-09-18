
set_property PACKAGE_PIN P17 [get_ports pin_clk]
set_property IOSTANDARD LVCMOS33 [get_ports pin_clk]
set_property -dict {PACKAGE_PIN R17 IOSTANDARD LVCMOS33} [get_ports pin_n_reset]


set_property -dict {PACKAGE_PIN K3 IOSTANDARD LVCMOS33} [get_ports tp_led]

set_property -dict {PACKAGE_PIN R1 IOSTANDARD LVCMOS33} [get_ports {pin_sw[0]}]
set_property -dict {PACKAGE_PIN N4 IOSTANDARD LVCMOS33} [get_ports {pin_sw[1]}]
set_property -dict {PACKAGE_PIN M4 IOSTANDARD LVCMOS33} [get_ports {pin_sw[2]}]
set_property -dict {PACKAGE_PIN R2 IOSTANDARD LVCMOS33} [get_ports {pin_sw[3]}]
set_property -dict {PACKAGE_PIN P2 IOSTANDARD LVCMOS33} [get_ports {pin_sw[4]}]
set_property -dict {PACKAGE_PIN P3 IOSTANDARD LVCMOS33} [get_ports {pin_sw[5]}]
set_property -dict {PACKAGE_PIN P4 IOSTANDARD LVCMOS33} [get_ports {pin_sw[6]}]
set_property -dict {PACKAGE_PIN P5 IOSTANDARD LVCMOS33} [get_ports {pin_sw[7]}]


set_property -dict {PACKAGE_PIN D4 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led[0][6]}]
set_property -dict {PACKAGE_PIN E3 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led[0][5]}]
set_property -dict {PACKAGE_PIN D3 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led[0][4]}]
set_property -dict {PACKAGE_PIN F4 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led[0][3]}]
set_property -dict {PACKAGE_PIN F3 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led[0][2]}]
set_property -dict {PACKAGE_PIN E2 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led[0][1]}]
set_property -dict {PACKAGE_PIN D2 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led[0][0]}]
set_property -dict {PACKAGE_PIN G6 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led_sel[0]}]


set_property -dict {PACKAGE_PIN B4 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led[1][6]}]
set_property -dict {PACKAGE_PIN A4 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led[1][5]}]
set_property -dict {PACKAGE_PIN A3 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led[1][4]}]
set_property -dict {PACKAGE_PIN B1 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led[1][3]}]
set_property -dict {PACKAGE_PIN A1 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led[1][2]}]
set_property -dict {PACKAGE_PIN B3 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led[1][1]}]
set_property -dict {PACKAGE_PIN B2 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led[1][0]}]
set_property -dict {PACKAGE_PIN H1 IOSTANDARD LVCMOS33} [get_ports {pin_seg_led_sel[1]}]

create_clock -period 10.000 -name clk_main [get_ports pin_clk]
create_generated_clock -name clk_cpu  -source [get_ports pin_clk] -divide_by 25000000  [get_pins prescaler/out_reg/Q]
create_clock -period 250000000 -name virt_clk


set_clock_groups -asynchronous -group clk_main -group clk_cpu
set_clock_groups -asynchronous -group clk_cpu  -group virt_clk


set_input_delay -clock virt_clk -max 0.000 [get_ports pin_sw[0]]
set_input_delay -clock virt_clk -min -0.500 [get_ports pin_sw[0]]
set_input_delay -clock virt_clk -max 0.000 [get_ports pin_sw[1]]
set_input_delay -clock virt_clk -min -0.500 [get_ports pin_sw[1]]
set_input_delay -clock virt_clk -max 0.000 [get_ports pin_sw[2]]
set_input_delay -clock virt_clk -min -0.500 [get_ports pin_sw[2]]
set_input_delay -clock virt_clk -max 0.000 [get_ports pin_sw[3]]
set_input_delay -clock virt_clk -min -0.500 [get_ports pin_sw[3]]
set_input_delay -clock virt_clk -max 0.000 [get_ports pin_sw[4]]
set_input_delay -clock virt_clk -min -0.500 [get_ports pin_sw[4]]
set_input_delay -clock virt_clk -max 0.000 [get_ports pin_sw[5]]
set_input_delay -clock virt_clk -min -0.500 [get_ports pin_sw[5]]
set_input_delay -clock virt_clk -max 0.000 [get_ports pin_sw[6]]
set_input_delay -clock virt_clk -min -0.500 [get_ports pin_sw[6]]
set_input_delay -clock virt_clk -max 0.000 [get_ports pin_sw[7]]
set_input_delay -clock virt_clk -min -0.500 [get_ports pin_sw[7]]

set_output_delay -clock virt_clk -max 0.000 [get_ports tp_led]
set_output_delay -clock virt_clk -min -0.500 [get_ports tp_led]

set_output_delay -clock virt_clk -max 1.000 [get_ports pin_seg_led_sel[*]]
set_output_delay -clock virt_clk -min -1.000 [get_ports pin_seg_led_sel[*]]
set_output_delay -clock virt_clk -max 1.000 [get_ports pin_seg_led[*][*]]
set_output_delay -clock virt_clk -min -1.000 [get_ports pin_seg_led[*][*]]


set_false_path -from [get_ports pin_n_reset]