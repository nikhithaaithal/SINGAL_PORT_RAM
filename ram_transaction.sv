`include "defines.sv"
class ram_transaction;
rand logic we;
rand logic re;
rand logic [`WIDTH-1:0]data_in;
rand logic [`AW-1:0]addr;
logic [`WIDTH-1:0]data_out;


constraint c1{ {we,re}inside {[0:3]};}
constraint c2{ {we,re} !=2'b11;}


function ram_transaction copy();
copy=new();
copy.we= this.we;
copy.re= this.re;
copy.data_in= this.data_in;
copy.addr= this.addr;
return copy;
endfunction

endclass
