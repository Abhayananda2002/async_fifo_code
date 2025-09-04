class async_env extends uvm_env;

  `uvm_component_utils(async_env)
  `NEW_COMP
  async_agent_wr agent_wr;
  async_agent_rd agent_rd;
  async_mon mon;
  async_sbd sbd;
  async_cov cov;
  function void build();
    agent_wr=async_agent_wr::type_id::create("agent_wr",this);
    agent_rd=async_agent_rd::type_id::create("agent_rd",this);
    mon=async_mon::type_id::create("mon",this);
    sbd=async_sbd::type_id::create("sbd",this);
    cov=async_cov::type_id::create("cov",this);
  endfunction
  function void connect();
    mon.ap_port.connect(cov.analysis_export);

    mon.ap_port.connect(sbd.sbd_imp);
  endfunction
endclass
