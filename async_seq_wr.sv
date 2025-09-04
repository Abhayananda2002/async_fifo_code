class async_seq_wr extends uvm_sequence#(async_tx);
  `uvm_object_utils(async_seq_wr)
  `NEW_OBJ
  async_tx tx;

  task body();
  endtask
endclass


int wr_count;
class seq_wr extends async_seq_wr;
  `uvm_object_utils(seq_wr)
  `NEW_OBJ
  int wr_count;
  async_tx tx;

  task body();
    tx=async_tx::type_id::create("tx");
    uvm_config_db#(int)::get(null,get_full_name(),"wr_count",wr_count);
    repeat(wr_count)begin
      `uvm_do_with(req,{req.wr_en_i==1;})
    end
  endtask
endclass