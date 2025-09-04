interface async_intf_rd(input clk_rd,rst_i) ;
  parameter WIDTH =16;
  parameter DEPTH =16;
  parameter PTR_WIDTH=$clog2(DEPTH);

  bit rd_en_i;
  bit  [WIDTH-1:0]rdata_o;
  bit empty_o;
  bit underflow_o;



  clocking drv_cb_rd@(posedge clk_rd);
    default input #0 output #1;
    output rd_en_i;
    input rdata_o;
    input empty_o;
    input underflow_o;

  endclocking

  clocking mon_cb_rd@(posedge clk_rd);
    default input #0;
    input rd_en_i;
    input  rdata_o;
    input empty_o;
    input underflow_o;
  endclocking
endinterface
