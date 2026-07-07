`include "defines.sv"

class ram_generator;
 ram_transaction blueprint;
 mailbox #(ram_transaction) mbx_gd;

function new(mailbox#(ram_transaction) mbx_gd);
 blueprint=new();
 this.mbx_gd=mbx_gd;
endfunction

task start();
 for (int i=0; i< `num_transaction; i++)
  begin
   assert(blueprint.randomize()==1);
   mbx_gd.put(blueprint.copy());
   $display("Generator:we=%d|re=%d|data_in=%d|addr=%d",blueprint.we,blueprint.re,blueprint.data_in,blueprint.addr);
  end
endtask

endclass
