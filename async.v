module async_fifo(clk_wr_i,clk_rd_i,rst_i,wr_en_i,rd_en_i,wdata_i,rdata_o,full_o,empty_o,overflow_o,underflow_o);

parameter WIDTH =16;
parameter DEPTH =16;
parameter PTR_WIDTH=$clog2(DEPTH);

input clk_wr_i,clk_rd_i,rst_i;
input wr_en_i,rd_en_i;
input [WIDTH-1:0] wdata_i;
output reg [WIDTH-1:0]rdata_o;
output reg full_o,empty_o,overflow_o,underflow_o;
reg [PTR_WIDTH-1:0] wr_ptr,rd_ptr;
reg [WIDTH-1:0] mem [DEPTH-1:0];
integer i;
reg wr_toggle_f,rd_toggle_f;
reg [PTR_WIDTH-1:0] wr_ptr_rd_clk,rd_ptr_wr_clk;
reg wr_toggle_f_rd_clk,rd_toggle_f_wr_clk;
  
always@(posedge clk_wr_i or posedge rst_i) begin
       if(rst_i) begin
       full_o=0;//fifo is  not full
      empty_o=1;// fifo is empty
   overflow_o=0;
  underflow_o=0;
       wr_ptr=0;
  rd_ptr_wr_clk=0;
  wr_toggle_f=0;
  rd_toggle_f_wr_clk=0;
     for(i=0;i<DEPTH;i=i+1) mem[i]=0;
     end
     else begin
            //write
         overflow_o=0;
        if(wr_en_i==1) begin
           if(full_o) begin     //fifo is full                   
              overflow_o=1;          //issue overflow error
           end
           else begin
           //fifo is not full
     	  //performs write to fifo
     	  mem[wr_ptr]=wdata_i;
           if(wr_ptr==DEPTH-1) wr_toggle_f=~wr_toggle_f;
     	  wr_ptr=wr_ptr+1;
     	  //internal updatation of pointer
     	  //helps me to avoid the address port
           end
         end
     end
end
    
    always@(posedge clk_rd_i or posedge rst_i)begin
              if(rst_i) begin
                full_o=0;
                empty_o=0;
                overflow_o=0;
                underflow_o=0;
                rd_ptr=0;
                wr_ptr_rd_clk=0;
                rd_toggle_f=0;
                wr_toggle_f_rd_clk=0;
                rdata_o=0;
                for(i=0;i<DEPTH;i=i+1) mem[i]=0;
              end
                else begin
                 //reads
           if(rd_en_i)begin
                if(empty_o) begin
                 //fifo is empty
                //issue underflow error
                underflow_o=1;
                 end
                 else begin
                //fifo is not empty
                	//perform reads from fifo
                rdata_o=mem[rd_ptr];
                   if(rd_ptr==DEPTH-1)  rd_toggle_f=!rd_toggle_f;
                rd_ptr=rd_ptr+1;
                 //internall updatation of pointer helps me to avoid address
                 end
            end
      end
    end
//used to define fifo full or empty
    always@(*)begin
      if(wr_ptr==rd_ptr_wr_clk && wr_toggle_f !=rd_toggle_f_wr_clk) full_o=1;
 else full_o=0;
      if(wr_ptr_rd_clk==rd_ptr && wr_toggle_f_rd_clk==rd_toggle_f) empty_o=1;
 else empty_o=0;
 end
    //to synchronize the ptr signal
  always@(posedge clk_wr_i) begin
    rd_ptr_wr_clk<=rd_ptr;
      rd_toggle_f_wr_clk<=rd_toggle_f;
    end
  always@(posedge clk_rd_i) begin
    wr_ptr_rd_clk<=wr_ptr;
      wr_toggle_f_rd_clk<=wr_toggle_f;
    end
    
    
    
    
endmodule

