# PMOD JA - Used by PMOD ALS
# Pins checked against Digilent Zybo-Z7-Master.xdc:
#   JA1 = N15, JA2 = L14, JA3 = K16, JA4 = K14
# Port names are the block-design external ports (Make External adds _0)
set_property PACKAGE_PIN N15 [get_ports {cs_n_0}]   ;# JA pin 1 (CS)
set_property PACKAGE_PIN L14 [get_ports {mosi_0}]   ;# JA pin 2 (NC)
set_property PACKAGE_PIN K16 [get_ports {miso_0}]   ;# JA pin 3 (SDO)
set_property PACKAGE_PIN K14 [get_ports {sclk_0}]   ;# JA pin 4 (SCK)
set_property IOSTANDARD LVCMOS33 [get_ports {cs_n_0 mosi_0 miso_0 sclk_0}]