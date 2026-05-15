class counter_sb;

  // declaration of the EVENT
  event DONE;

  // declaration of the properties
  counter_trans rm_data;
  counter_trans sb_data;

  mailbox #(counter_trans) rm2sb;
  mailbox #(counter_trans) rdmon2sb;

  // declaration of the static properties to keep the trans count
  static int rm_data_count;
  static int mon_data_count;
  static int data_verified;

  // contructor 
  function new(mailbox#(counter_trans) rm2sb, mailbox#(counter_trans) rdmon2sb);
    this.rm2sb = rm2sb;
    this.rdmon2sb = rdmon2sb;
  endfunction : new

  // task start
  virtual task start();
    fork
      forever begin
        rm2sb.get(rm_data);
        rm_data_count++;

        rdmon2sb.get(sb_data);
        mon_data_count++;

        check(sb_data);
      end
    join_none
  endtask : start

  // virtual task check
  virtual task check(counter_trans rdata);
    begin
      if (rdata.count == rm_data.count) $display("Match confirmed");
      else $display("Missmatch detected");
    end
    data_verified++;

    if (data_verified >= no_of_transactions) begin
      ->DONE;
    end
  endtask : check

  virtual function void report();
    $display("--------------------- SCOREBOARD REPORT ----------------------");
    $display("rm_data_count  : %0d", rm_data_count);
    $display("mon_data_count : %0d", mon_data_count);
    $display("data_verified  : %0d", data_verified);
    $display("--------------------------------------------------------------");
  endfunction : report

endclass : counter_sb
