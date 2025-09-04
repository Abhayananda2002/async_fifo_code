class async_agent_wr extends uvm_agent;

  `uvm_component_utils(async_agent_wr)
  `NEW_COMP
  async_drv_wr drv_wr;;
  async_sqr_wr sqr_wr;
  function void build();
    drv_wr=async_drv_wr::type_id::create("drv_wr",this);
    sqr_wr=async_sqr_wr::type_id::create("sqr_wr",this);
  endfunction
  function void connect();
    drv_wr.seq_item_port.connect(sqr_wr.seq_item_export);
  endfunction
endclass
