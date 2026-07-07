`include "defines.sv"
class ram_transaction;
rand bit we;
rand bit re;
rand bit [`WIDTH-1:0]data_in;
rand bit [`AW-1:0]addr;
bit [`WIDTH-1:0]data_out;


constraint c1{ {we,re}inside {[0:3]};}
//constraint c2{ {we,re} !=2'b11;}


function ram_transaction copy();
copy=new();
copy.we= this.we;
copy.re= this.re;
copy.data_in= this.data_in;
copy.addr= this.addr;
return copy;
endfunction

endclass


class ram_transaction1 extends ram_transaction;

constraint cc1{ {we,re} ==2'b00;}

virtual function ram_transaction copy();
  ram_transaction1 copy1;
  copy1=new();
  copy1.data_in=this.data_in;
  copy1.we=this.we;
  copy1.re=this.re;
  copy1.addr=this.addr;
  return copy1;
  endfunction
endclass

class ram_transaction2 extends ram_transaction;

constraint cc2{ {we,re} ==2'b01;}
  
virtual function ram_transaction copy();
ram_transaction2 copy2;
  copy2=new();
  copy2.data_in=this.data_in;
  copy2.we=this.we;
  copy2.re=this.re;
  copy2.addr=this.addr;
  return copy2;
  endfunction
endclass

class ram_transaction3 extends ram_transaction;

constraint cc3{ {we,re} ==2'b10;}

virtual function ram_transaction copy();
  ram_transaction3 copy3;
  copy3=new();
  copy3.data_in=this.data_in;
  copy3.we=this.we;
  copy3.re=this.re;
  copy3.addr=this.addr;
  return copy3;
  endfunction
endclass


class ram_transaction4 extends ram_transaction;

constraint cc4{ {we,re} ==2'b11;}

virtual function ram_transaction copy();
  ram_transaction4 copy4;
  copy4=new();
  copy4.data_in=this.data_in;
  copy4.we=this.we;
  copy4.re=this.re;
  copy4.addr=this.addr;
  return copy4;
  endfunction
endclass




