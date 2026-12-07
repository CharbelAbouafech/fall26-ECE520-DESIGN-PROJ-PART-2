# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\Users\Char\Desktop\Projects\ece520-spi-master-soc\spi_controller_soc_caa\spi_controller_vitis\spi_controller_plat\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\Users\Char\Desktop\Projects\ece520-spi-master-soc\spi_controller_soc_caa\spi_controller_vitis\spi_controller_plat\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {spi_controller_plat}\
-hw {C:\Users\Char\Desktop\Projects\ece520-spi-master-soc\spi_controller_soc_caa\design_1_wrapper.xsa}\
-proc {ps7_cortexa9_0} -os {standalone} -out {C:/Users/Char/Desktop/Projects/ece520-spi-master-soc/spi_controller_soc_caa/spi_controller_vitis}

platform write
platform generate -domains 
platform active {spi_controller_plat}
platform generate
platform active {spi_controller_plat}
platform generate -domains 
