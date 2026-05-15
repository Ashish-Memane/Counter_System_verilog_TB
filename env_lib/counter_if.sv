interface counter_if (
    input bit clock
);

  // declaration of the signals
  logic reset_n;
  logic load;
  logic up_down;
  logic [3:0] data_in;

  logic [3:0] count;

  // declaration of the clocking blocks for driver and monitor
  // write driver cb
  clocking wr_drv_cb @(posedge clock);
    // clock skew
    default input #1 output #1;
    // signals to dut
    output reset_n;
    output load;
    output up_down;
    output data_in;
  endclocking : wr_drv_cb

  clocking wr_mon_cb @(posedge clock);
    // clock skew
    default input #1 output #1;
    // signals from dut
    input reset_n;
    input load;
    input up_down;
    input data_in;
  endclocking : wr_mon_cb

  // read monitor cb
  clocking rd_mon_cb @(posedge clock);
    // clock skew
    default input #1 output #1;
    // signals from dut
    input count;
  endclocking : rd_mon_cb

  // declaration of the modports
  modport WR_DRV_MP(clocking wr_drv_cb);

  modport WR_MON_MP(clocking wr_mon_cb);

  modport RD_MON_MP(clocking rd_mon_cb);

endinterface : counter_if
