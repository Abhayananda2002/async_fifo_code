class async_drv_rd extends uvm_driver#(async_tx);
	`uvm_component_utils(async_drv_rd)
   `NEW_COMP
  virtual async_intf_rd vif_rd;
	 async_tx tx;
	 function void build();
       tx=async_tx::type_id::create("tx");
			

    if(!uvm_config_db#(virtual async_intf_rd)::get(this,"","vif",vif_rd))begin
      `uvm_error("rd_drv","retrieval failed")
    
    end
endfunction
  
  
  
 task run_phase(uvm_phase phase);
   wait(vif_rd.rst_i==0);
   forever begin
     seq_item_port.get_next_item(req);
     drive_tx(req);
     req.print();
     seq_item_port.item_done();
   end
   
 endtask
  task drive_tx(async_tx tx);
         vif_rd.drv_cb_rd.rd_en_i<=tx.rd_en_i;

    @(vif_rd.drv_cb_rd);

      vif_rd.drv_cb_rd.rd_en_i<=1;
        tx.rdata_o=vif_rd.drv_cb_rd.rdata_o;
         tx.empty_o=vif_rd.drv_cb_rd.empty_o;
         tx.underflow_o= vif_rd.drv_cb_rd.underflow_o;
      
    //@(vif_rd.drv_cb_rd);
     vif_rd.drv_cb_rd.rd_en_i<=0;
  endtask
endclass


