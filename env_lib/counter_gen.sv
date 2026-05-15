class counter_gen;

	// declaration of the properties
	counter_trans trans_h;
	mailbox #(counter_trans) gen2drv;
	
	integer i;
	
	// constructor 
	function new (mailbox #(counter_trans) gen2drv);
		this.gen2drv = gen2drv;
	endfunction : new

	// declaration of the start task
	virtual task start();
		fork
			for (i = 0; i < no_of_transactions; i++) begin

				// creating a object 
				trans_h = new();
			
				// randomizing the object
				assert(trans_h.randomize());
		
				gen2drv.put(trans_h);
			end
		join_none
	endtask : start

endclass : counter_gen
