class async_agent_rd extends uvm_agent;
`uvm_component_utils(async_agent_rd)
   `NEW_COMP
async_drv_rd drv_rd;;
async_sqr_rd sqr_rd;
	 function void build();
drv_rd=async_drv_rd::type_id::create("drv_rd",this);
sqr_rd=async_sqr_rd::type_id::create("sqr_rd",this);
			endfunction
function void connect();
drv_rd.seq_item_port.connect(sqr_rd.seq_item_export);

endfunction
endclass
