class counter_wr_drv;

	// declaration of the properties
	counter_trans trans_h;
	mailbox #(counter_trans) gen2drv;
	
	// declaration of the virtual interface
	virtual counter_if.WR_DRV_MP drv_if;

	// contructor
	function new (virtual counter_if.WR_DRV_MP drv_if, mailbox #(counter_trans) gen2drv);
		this.drv_if = drv_if;
		this.gen2drv = gen2drv;
	endfunction : new

	// virtual task drive
	virtual task drive();
		begin
			@(drv_if.wr_drv_cb);
			drv_if.wr_drv_cb.reset_n <= trans_h.reset_n;
			drv_if.wr_drv_cb.load    <= trans_h.load;
			drv_if.wr_drv_cb.up_down <= trans_h.up_down;
			drv_if.wr_drv_cb.data_in <= trans_h.data_in;
			@(drv_if.wr_drv_cb);
		end
	endtask : drive		
	
	// virtual task start
	virtual task start();
		fork	
			forever begin
				gen2drv.get(trans_h);
				drive();
			end
		join_none
	endtask : start
endclass : counter_wr_drv
