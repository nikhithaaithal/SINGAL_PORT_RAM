`include "defines.sv"

class ram_generator;
ram_transaction trans;
mailbox #(ram_transaction) mbx_gd;

function new(mailbox#(ram_transaction) mbx_gd);
trans=new();
this.mbx_gd=mbx.gd;
endfunction

task start();
for (int i=0; i< `num_transaction; i++)
begin
assert(trans.randomize()==1);
mbx_gd.put(trans.copy());
$display("Generator:we=%d|re=%d|data_in=%d",trans.we,trans.re,trans.data_in);
end

endtask

endclass
