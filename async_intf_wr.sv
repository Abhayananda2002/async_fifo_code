
interface async_intf_wr(input clk_wr,rst_i) ;

  parameter WIDTH =16;
  parameter DEPTH =16;
  parameter PTR_WIDTH=$clog2(DEPTH);

  bit wr_en_i;
  bit [WIDTH-1:0] wdata_i;
  bit  full_o;
  bit overflow_o;


  clocking drv_cb_wr@(posedge clk_wr);
    default input #0 output #1;
    output wr_en_i;
    output wdata_i;
    input  full_o;
    input overflow_o;

  endclocking

  clocking mon_cb_wr@(posedge clk_wr);
    default input #0;
    input wr_en_i;
    input wdata_i;
    input  full_o;
    input overflow_o;

  endclocking

endinterface
