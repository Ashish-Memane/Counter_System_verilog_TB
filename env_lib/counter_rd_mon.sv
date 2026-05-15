class counter_rd_mon;

  // declaration of the properties
  counter_trans trans_h;
  counter_trans data2sb;

  mailbox #(counter_trans) mon2sb;

  // declaration of the virtual interface
  virtual counter_if.RD_MON_MP mon_if;

  // constructor
  function new(virtual counter_if.RD_MON_MP mon_if, mailbox#(counter_trans) mon2sb);
    this.mon_if = mon_if;
    this.mon2sb = mon2sb;
    trans_h = new();
  endfunction : new

  // task monitor
  virtual task monitor();
    begin
      @(mon_if.rd_mon_cb) begin
        trans_h.count = mon_if.rd_mon_cb.count;
        trans_h.display("From read monitor");
      end
    end
  endtask : monitor

  //task start
  virtual task start();
    fork
      forever begin
        monitor();
        data2sb = new trans_h;
        mon2sb.put(data2sb);
      end
    join_none
  endtask : start


endclass : counter_rd_mon
