module async_assert (clk_wr_i,clk_rd_i,rst_i,wr_en_i,rd_en_i,wdata_i,rdata_o,full_o,empty_o,overflow_o,underflow_o);

  parameter WIDTH =16;
  parameter DEPTH =16;
  parameter PTR_WIDTH=$clog2(DEPTH);

  input wire  clk_wr_i,clk_rd_i,rst_i;
  input wire wr_en_i,rd_en_i;
  input wire [WIDTH-1:0] wdata_i;
  input wire [WIDTH-1:0]rdata_o;
  input wire full_o,empty_o,overflow_o,underflow_o;
  reg [PTR_WIDTH-1:0] wr_ptr,rd_ptr;
  reg [WIDTH-1:0] mem [DEPTH-1:0];
  integer i;
  reg wr_toggle_f,rd_toggle_f;
  reg [PTR_WIDTH-1:0] wr_ptr_rd_clk,rd_ptr_wr_clk;
  reg wr_toggle_f_rd_clk,rd_toggle_f_wr_clk;
  property wdata;
    @(posedge clk_wr_i)wr_en_i==1 |-> !($isunknown(wdata_i));
  endproperty
  WDATA:assert property (wdata);

  property rdata;
    @(posedge clk_rd_i)rd_en_i==1 |-> !($isunknown(rdata_o)); 
  endproperty
  RDATA:assert property (rdata)
  property overflow;
    @(posedge clk_wr_i)(full_o==1 && wr_en_i==1 ) |=>overflow_o==1;
  endproperty
  OVERFLOW:assert property (overflo

  property underf
    @(posedge clk_rd_i)(empty_o==1 && rd_en_i==1 ) |=> underflow_o==1;
  endproperty
  UNDERFLOW:assert property (underflow);
endmodule