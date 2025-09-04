class async_mon extends uvm_monitor;
  `uvm_component_utils(async_mon)
  uvm_analysis_port#(async_tx)ap_port;
  async_tx tx;
  virtual async_intf_wr vif_wr;
  virtual async_intf_rd vif_rd;



  `NEW_COMP
  function void build();
    ap_port=new("ap_port",this);
    tx=async_tx::type_id::create("tx");
    if(!uvm_config_db#(virtual async_intf_rd)::get(this,"","vif",vif_rd))begin
      `uvm_error("rd_mon","retrieval failed")
    end
    if(!uvm_config_db#(virtual async_intf_wr)::get(this,"","vif",vif_wr))begin
      `uvm_error("wr_mon","retrieval failed")
    end        
  endfunction

  task run_phase(uvm_phase phase);

    wait(vif_wr.rst_i==0);
    fork
      forever begin
        @(vif_wr.mon_cb_wr);
        if (vif_wr.mon_cb_wr.wr_en_i) begin
          tx.wr_en_i=1;
          tx.wdata_i=vif_wr.mon_cb_wr.wdata_i;
          tx.full_o=vif_wr.mon_cb_wr.full_o;
          tx.overflow_o=vif_wr.mon_cb_wr.overflow_o;
          ap_port.write(tx);
        end
      end
      forever begin
        @(vif_rd .mon_cb_rd);
        if (vif_rd.mon_cb_rd.rd_en_i) begin
          tx.rd_en_i=1;
        tx.rdata_o=vif_rd.mon_cb_rd.rdata_o;
        tx.empty_o=vif_rd.mon_cb_rd.empty_o;
        tx.underflow_o=vif_rd.mon_cb_rd.underflow_o;
          ap_port.write(tx);
        end
      end
    join
  endtask


endclass