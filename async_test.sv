class async_test extends uvm_test;
  `uvm_component_utils(async_test)
  `NEW_COMP
  async_env env;
  function void build();
    uvm_config_db#(int)::set(this,"*","wr_count",16);    
    uvm_config_db#(int)::set(this,"*","rd_count",12);    
    env=async_env::type_id::create("env",this);
  endfunction
  function void end_of_elaboration_phase(uvm_phase phase);
    uvm_top.print_topology();
  endfunction
  task run_phase(uvm_phase phase);
  endtask
  function void report();
    if(common::match_count==0 && common::mismatch_count!=0)begin
      `uvm_info("testcase failed",$sformatf("match_count=%d mismatch_count=%d",common::match_count,common::mismatch_count),UVM_NONE)
    end
    if(common::match_count!=0 && common::mismatch_count==0)begin
      `uvm_info("testcase passed",$sformatf("match_count=%d mismatch_count=%d",common::match_count,common::mismatch_count),UVM_NONE)
    end
  endfunction
endclass

class test_1wr extends async_test;
  `uvm_component_utils(test_1wr)
  `NEW_COMP

  task run_phase(uvm_phase phase);
    seq_wr sqrw;
    sqrw=seq_wr::type_id::create("sqrw");
    phase.raise_objection(this);
    sqrw.start(env.agent_wr.sqr_wr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,100);
  endtask  
endclass


class test_nwr_nrd extends async_test;
  `uvm_component_utils(test_nwr_nrd)
  `NEW_COMP
  task run_phase(uvm_phase phase);
    seq_wr sqrw;
    seq_rd sqrd;
    sqrw=seq_wr::type_id::create("sqrw");
    sqrd=seq_rd::type_id::create("sqrd");
    phase.raise_objection(this);
    //  fork
    sqrw.start(env.agent_wr.sqr_wr);
    sqrd.start(env.agent_rd.sqr_rd);
    //  join
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,100);
  endtask  
endclass




