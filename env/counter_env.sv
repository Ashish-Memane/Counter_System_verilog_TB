class counter_env;

  // declaration of the virtual interfaces
  virtual counter_if.WR_DRV_MP drv_if;
  virtual counter_if.WR_MON_MP wr_mon_if;
  virtual counter_if.RD_MON_MP rd_mon_if;

  // declaration of the mailboxes
  mailbox #(counter_trans) gen2drv = new();
  mailbox #(counter_trans) wrmon2rm = new();
  mailbox #(counter_trans) rm2sb = new();
  mailbox #(counter_trans) rdmon2sb = new();

  // declaration of the object handles
  counter_gen gen_h;
  counter_wr_drv drv_h;
  counter_wr_mon wrmon_h;
  counter_rd_mon rdmon_h;
  counter_rm rm_h;
  counter_sb sb_h;

  // constructor
  function new(virtual counter_if.WR_DRV_MP drv_if, virtual counter_if.WR_MON_MP wr_mon_if,
               virtual counter_if.RD_MON_MP rd_mon_if);

    this.drv_if    = drv_if;
    this.wr_mon_if = wr_mon_if;
    this.rd_mon_if = rd_mon_if;

  endfunction : new

  // task build
  virtual task build();

    gen_h   = new(gen2drv);
    drv_h   = new(drv_if, gen2drv);
    wrmon_h = new(wr_mon_if, wrmon2rm);
    rdmon_h = new(rd_mon_if, rdmon2sb);
    rm_h    = new(wrmon2rm, rm2sb);
    sb_h    = new(rm2sb, rdmon2sb);

  endtask : build

  // task for reseting duv
  virtual task reset_duv();

    @(drv_if.wr_drv_cb);
    drv_if.wr_drv_cb.reset_n <= 1'b0;
    repeat (2) @(drv_if.wr_drv_cb);
    drv_if.wr_drv_cb.reset_n <= 1'b1;

  endtask : reset_duv

  // virtual task start
  virtual task start();
    fork
      gen_h.start();
      drv_h.start();
      wrmon_h.start();
      rdmon_h.start();
      rm_h.start();
      sb_h.start();

    join_none
  endtask : start

  // virtual task stop 
  virtual task stop();
    wait (sb_h.DONE.triggered);
  endtask : stop

  // virtual task run
  virtual task run();

    reset_duv;
    start();
    stop();
    sb_h.report();
    $finish;

  endtask : run

endclass : counter_env
