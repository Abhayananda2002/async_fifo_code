class async_drv_wr extends uvm_driver#(async_tx);
  `uvm_component_utils(async_drv_wr)
  `NEW_COMP
  virtual async_intf_wr vif_wr;
  async_tx tx;
  function void build();
    tx=async_tx::type_id::create("tx");
    if(!uvm_config_db#(virtual async_intf_wr)::get(this,"","vif",vif_wr))begin
      `uvm_error("wr_drv","retrieval failed")
    end  
  endfunction

  task run_phase(uvm_phase phase);
    wait(vif_wr.rst_i==0);
    forever begin
      seq_item_port.get_next_item(req);
      drive_tx(req);
      // req.print();
      seq_item_port.item_done();
    end


  endtask
  task drive_tx(async_tx tx);

    @(vif_wr.drv_cb_wr);
    vif_wr.drv_cb_wr.wr_en_i<=tx.wr_en_i;

    vif_wr.drv_cb_wr.wr_en_i<=1;
    vif_wr.drv_cb_wr.wdata_i<=tx.wdata_i;
    tx.full_o=vif_wr.drv_cb_wr.full_o;
    tx.overflow_o= vif_wr.drv_cb_wr.overflow_o;

    @(vif_wr.drv_cb_wr);
    vif_wr.drv_cb_wr.wr_en_i<=0;
    //  vif_wr.drv_cb_wr.wdata_i<=0;    

  endtask

endclass
