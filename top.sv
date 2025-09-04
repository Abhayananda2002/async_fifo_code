module top;
  reg clk_wr,clk_rd,rst_i;
  async_intf_wr pif_wr(.clk_wr(clk_wr),.rst_i(rst_i));

  async_intf_rd pif_rd(.clk_rd(clk_rd),.rst_i(rst_i));

  async_fifo #(.WIDTH(WIDTH),.DEPTH(DEPTH),.PTR_WIDTH(PTR_WIDTH)) dut( .clk_wr_i(clk_wr),
                                                                      .clk_rd_i(clk_rd),
                                                                      .rst_i( pif_wr.rst_i),
                                                                      .wr_en_i( pif_wr.wr_en_i),
                                                                      .rd_en_i( pif_rd.rd_en_i),
                                                                      .wdata_i( pif_wr.wdata_i),
                                                                      .rdata_o( pif_rd.rdata_o),
                                                                      .full_o( pif_wr.full_o),
                                                                      .empty_o ( pif_rd.empty_o),
                                                                      .overflow_o( pif_wr.overflow_o),
                                                                      .underflow_o( pif_rd.underflow_o));



  async_assert #(.WIDTH(WIDTH),.DEPTH(DEPTH),.PTR_WIDTH(PTR_WIDTH)) dut_assert(.clk_wr_i(clk_wr),
                                                                               .clk_rd_i(clk_rd),
                                                                               .rst_i( pif_wr.rst_i),
                                                                               .wr_en_i( pif_wr.wr_en_i),
                                                                               .rd_en_i( pif_rd.rd_en_i),
                                                                               .wdata_i( pif_wr.wdata_i),
                                                                               .rdata_o( pif_rd.rdata_o),
                                                                               .full_o( pif_wr.full_o),
                                                                               .empty_o ( pif_rd.empty_o),
                                                                               .overflow_o( pif_wr.overflow_o),
                                                                               .underflow_o( pif_rd.underflow_o));




  always #5 clk_wr=~clk_wr;  
  always #5 clk_rd=~clk_rd; 
  initial begin
    clk_wr=0;
    clk_rd=0;
    rst_i=1;
    repeat(2)@(posedge clk_wr);
    rst_i=0;
  end

  initial begin
    uvm_config_db#(virtual async_intf_wr)::set(uvm_root::get(),"*","vif",pif_wr);
    uvm_config_db#(virtual async_intf_rd)::set(uvm_root::get(),"*","vif",pif_rd);
  end
  initial begin

    run_test("test_nwr_nrd");

  end
  initial begin
    $dumpfile("dump.vcd"); 
    $dumpvars();
  end
endmodule
