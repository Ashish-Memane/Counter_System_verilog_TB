class counter_trans;

	// declaration of the properties
	rand logic reset_n;
	rand logic load;
	rand logic up_down;
	rand logic [3:0] data_in;
	
	logic [3:0] count;

	// declaration of the static int to count the transaction
	static int trans_count;

 	// declaration of the constraints
	constraint valid_data_in {data_in inside {[0:11]};}
	constraint dist_load { load dist {1 := 50, 0 := 50};}
	constraint dist_reset_n { reset_n dist {0 := 10, 1 := 90};}
	constraint dist_up_down { up_down dist {0 := 50, 1 := 50};}

	// declaration of the methods
	virtual function void display(input string str);
		$display("----------------------------------------");
		$display("Message : %s", str);
		$display("reset_n : %0b", reset_n);
		$display("data_in : %0d", data_in);
		$display("load    : %0b", load);
		$display("up_down : %0b", up_down);
		$display("count   : %0d", count);
		$display("----------------------------------------");
	endfunction : display

	// post function method to count the transactions	
	function void post_randomize();
		trans_count++;
	endfunction : post_randomize	
	
endclass : counter_trans

