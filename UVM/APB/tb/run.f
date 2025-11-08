// 64 bit option for AWS labs
-64

 -uvmhome $UVMHOME

// include directories
//*** add incdir include directories here

-incdir ../sv 
-incdir ../clock_and_reset/sv

+UVM_VERBOSITY=UVM_LOW


+UVM_TESTNAME=simple_test

-timescale 1ns/1ns

// compile files

../clock_and_reset/sv/clock_and_reset_pkg.sv // compile clock_and_reset package
../clock_and_reset/sv/clock_and_reset_if.sv 

../sv/apb_pkg.sv // compile APB package
../sv/apb_if.sv 



apb_slave.sv


tb_top.sv // compile top level module
clkgen.sv
hw_top.sv


