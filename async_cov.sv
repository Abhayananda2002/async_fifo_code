class async_cov extends uvm_subscriber#(async_tx);
  `uvm_component_utils(async_cov)
  //  `NEW_COMP
  async_tx tx;
  covergroup cgw;

    cp1:coverpoint tx.wr_en_i
    {
      bins write={1'b1};
      ignore_bins r={1'b0};
    }
    cp2:coverpoint tx.full_o;
    cp3:coverpoint tx.overflow_o;    
  endgroup
  covergroup cgr;

    cp1:coverpoint tx.rd_en_i
    {
      bins read={1'b1};
      ignore_bins w={1'b0};
    }
    cp2:coverpoint tx.empty_o;
    cp3:coverpoint tx.underflow_o;    
  endgroup

  function new(string name,uvm_component parent);
    super.new(name,parent);
    cgw=new();
    cgr=new();
  endfunction

  function void write(async_tx t);
    tx=t;
    cgw.sample();
    cgr.sample();
  endfunction



  function void extract;
    `uvm_info("COV",$sformatf("write=%0.3f, read=%0.3f",cgw.get_coverage,cgr.get_coverage),UVM_NONE)
  endfunction  


endclass
