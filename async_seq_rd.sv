class async_seq_rd extends uvm_sequence#(async_tx);
  `uvm_object_utils(async_seq_rd)
  `NEW_OBJ


	task body();
	endtask
endclass



class seq_rd extends async_seq_rd;
    `uvm_object_utils(seq_rd)
  `NEW_OBJ

async_tx tx;
int rd_count;
	task body();
      tx=async_tx::type_id::create("tx");
      uvm_config_db#(int)::get(null,get_full_name(),"rd_count",rd_count);
      repeat(rd_count)begin
      `uvm_do_with(req,{req.rd_en_i==1;})
      end
	endtask
  
  
endclass