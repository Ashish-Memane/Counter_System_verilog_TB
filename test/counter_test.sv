
import counter_pkg::*;

class counter_test;
	
	// declaration of the properties (env)
	counter_env env_h;

	// declaration of the interfaces
	virtual counter_if.WR_DRV_MP drv_if;
	virtual counter_if.WR_MON_MP wr_mon_if;
	virtual counter_if.RD_MON_MP rd_mon_if;

	// constructor
	function new (virtual counter_if.WR_DRV_MP drv_if,
		      virtual counter_if.WR_MON_MP wr_mon_if,
		      virtual counter_if.RD_MON_MP rd_mon_if);

		this.drv_if    = drv_if;
		this.wr_mon_if = wr_mon_if;
		this.rd_mon_if = rd_mon_if;
		env_h = new(drv_if, wr_mon_if, rd_mon_if);

	endfunction : new
	
	//task build and run
	virtual task build();
		env_h.build();
	endtask : build 

	virtual task run();
		env_h.run();
	endtask : run

endclass : counter_test
