class async_sbd extends uvm_scoreboard;
  `uvm_component_utils(async_sbd)
  uvm_analysis_imp#(async_tx,async_sbd)sbd_imp;
  `NEW_COMP
  async_tx tx,txQ[$];
  logic [WIDTH-1:0]qw[$];
  logic [WIDTH-1:0]expected_data;
  logic [WIDTH-1:0]actual_data;
  function void build();
    sbd_imp=new("sbd_imp",this);
    tx=async_tx::type_id::create("tx");
  endfunction
  task run();
    forever begin
      wait (txQ.size() > 0);
      tx = txQ.pop_front();
      if(tx.wr_en_i)begin
        qw.push_back(tx.wdata_i);
        //   $display("qw=%p",qw);
      end
      if(tx.rd_en_i && qw.size()>0)begin
        expected_data=qw.pop_front();
        actual_data=tx.rdata_o;
        if(expected_data==actual_data)
          common::match_count++;
        else
          common::mismatch_count++;
      end 
    end
  endtask
  function void write(async_tx t);
    $display("%t - Getting tx in SBD", $time);
    //  t.print();
    txQ.push_back(t);
  endfunction
endclass
