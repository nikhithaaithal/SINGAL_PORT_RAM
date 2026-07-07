`include "defines.sv"

class ram_reference_model;
ram_transaction ref_trans;
mailbox #(ram_transaction) mbx_rs;
mailbox #(ram_transaction) mbx_dr;
virtual ram_if.ram_ref vif;

bit [`WIDTH-1:0]mem[`DEPTH-1:0];
function new(mailbox #(ram_transaction) mbx_rs,mailbox #(ram_transaction) mbx_dr,virtual ram_if.ram_ref vif);
 this.mbx_rs=mbx_rs;
 this.mbx_dr=mbx_dr;
 this.vif=vif;
endfunction
  

task start();
 for(int i=0;i<`num_transaction ;i++)
  begin
   ref_trans=new();
   mbx_dr.get(ref_trans);
   repeat(1) @(vif.ram_ref_cb);

   if(ref_trans.we)
     begin
       mem[ref_trans.addr]=ref_trans.data_in;
       $display("REFERENCE MODEL DATA IN MEMORY MEM[ADDRESS]=%d",mem[ref_trans.addr]);
     end
   if(ref_trans.re)
     begin
       ref_trans.data_out=mem[ref_trans.addr];
       $display("REFERENCE MODEL DATA OUT FROM MEMORY data_out=%d",ref_trans.data_out);
     end
   mbx_rs.put(ref_trans);
  end
endtask
endclass
