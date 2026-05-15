package counter_pkg;
	
	// declaration of the global variable
	int no_of_transactions = 1;

	// importing files
	`include "counter_trans.sv"
	`include "counter_gen.sv"
	`include "counter_wr_drv.sv"
	`include "counter_wr_mon.sv"
	`include "counter_rd_mon.sv"
	`include "counter_rm.sv"
	`include "counter_sb.sv"
	`include "counter_env.sv"
	`include "counter_test.sv"
	
endpackage : counter_pkg
