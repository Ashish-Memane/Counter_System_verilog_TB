class counter_rm;

	// declaration of the properties
	counter_trans trans_h;

	mailbox #(counter_trans) rdmon2rm;
	mailbox #(counter_trans) rm2sb;

	// declaration of the static logic ref_count
	static logic [3:0] ref_count = 0;

	// declaration of contructor
	function new (mailbox #(counter_trans) rdmon2rm, mailbox #(counter_trans) rm2sb);
		this.rdmon2rm = rdmon2rm;
		this.rm2sb = rm2sb;
	endfunction : new

	// task count_mod
	virtual task count_mod (counter_trans count_model);
		begin
			if (!count_model.reset_n)
				ref_count <= 4'd0;
			else if (count_model.load)
				ref_count <= count_model.data_in;
			else if (count_model.up_down == 0) begin
				if (ref_count == 11)
					ref_count <= 4'd0;
				else
					ref_count <= ref_count + 1'b1;
			end else begin
				if (ref_count == 0)
					ref_count <= 4'd11;
				else
					ref_count <= ref_count - 1'b1;
			end	
		end
	endtask : count_mod
	
	// declaration of the start task
	virtual task start();
		fork
			forever begin
				rdmon2rm.get(trans_h);
				count_mod(trans_h);
				trans_h.count = ref_count;
				rm2sb.put(trans_h);	
			end
		join_none		
	endtask : start

endclass : counter_rm
