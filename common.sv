parameter DEPTH =16;
parameter PTR_WIDTH=$clog2(DEPTH);
`define NEW_COMP\
function new(string name,uvm_component parent);\
  super.new(name,parent);\
endfunction
`define NEW_OBJ\
function new(string name="");\
  super.new(name);\
endfunction
class common;
  static int match_count;
  static int mismatch_count;
endclass