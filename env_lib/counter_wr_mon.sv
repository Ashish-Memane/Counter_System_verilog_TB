class counter_wr_mon;

  // declaration of the properties
  counter_trans trans_h;
  counter_trans data2rm;
  mailbox #(counter_trans) wrmon2rm;

  // declaration of the virtual interface
  virtual counter_if.WR_MON_MP mon_if;

  // constructor
  function new(virtual counter_if.WR_MON_MP mon_if, mailbox#(counter_trans) wrmon2rm);
    this.mon_if = mon_if;
    this.wrmon2rm = wrmon2rm;
    trans_h = new();
  endfunction : new

  // task monitor
  virtual task monitor();
    begin
      @(mon_if.wr_mon_cb);
      trans_h.reset_n = mon_if.wr_mon_cb.reset_n;
      trans_h.load    = mon_if.wr_mon_cb.load;
      trans_h.up_down = mon_if.wr_mon_cb.up_down;
      trans_h.data_in = mon_if.wr_mon_cb.data_in;
      @(mon_if.wr_mon_cb);
      // display
      trans_h.display("Data from write monitor");
    end
  endtask : monitor

  // task start
  virtual task start();
    fork
      forever begin
        monitor();
        data2rm = new trans_h;
        wrmon2rm.put(data2rm);
      end
    join_none

  endtask : start

endclass : counter_wr_mon
