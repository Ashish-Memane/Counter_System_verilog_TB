
module counter_top();

	// importing the package
	import counter_pkg::*;
	
	// declaration of the clock signal
	reg clock;

	// instantiation of the interface
	counter_if DUV_IF(clock);

	// handle for counter_test class	
	counter_test test_h;
	
	// instantiation of the dut
	counter dut (
			.clock(clock),
			.reset_n(DUV_IF.reset_n),
			.load(DUV_IF.load),
			.up_down(DUV_IF.up_down),
			.data_in(DUV_IF.data_in),
			.count(DUV_IF.count)
		);
	
	// clock generation
	initial begin
		forever #10 clock = ~ clock;
	end

	// TEST1	
	initial begin

		if($test$plusargs("TEST1")) 
			begin
				test_h = new(DUV_IF, DUV_IF, DUV_IF);
				no_of_transactions = 100;
				test_h.build();
				test_h.run();
				$finish;	
			end
	end

endmodule : counter_top
