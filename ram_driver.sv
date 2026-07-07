`include "defines.sv"

class ram_driver;
 ram_transaction drv_trans;
 mailbox #(ram_transaction) mbx_gd;
 mailbox #(ram_transaction) mbx_dr;
 virtual ram_if.drv vif;


covergroup cg_drv;
 WRITE :coverpoint drv_trans.we{bins w[]={[0:1]};}
 READ :coverpoint drv_trans.re{bins r[]={[0:1]};}
 DATA_IN :coverpoint drv_trans.data_in{bins di={[0:255]};}
 ADDRESS :coverpoint drv_trans.addr{bins d={[0:31]};}
 WXRX: cross drv_trans.we,drv_trans.re;
endgroup

function new(mailbox #(ram_transaction) mbx_gd,mailbox #(ram_transaction) mbx_dr,virtual ram_if.drv vif);
 this.mbx_gd=mbx_gd;
 this.mbx_dr=mbx_dr;
 this.vif =vif;
 cg_drv=new();
endfunction


task start();
 repeat (3) @(vif.drv_cb);
 for(int i=0;i<`num_transaction;i++)
  begin
  drv_trans=new();
  mbx_gd.get(drv_trans);

  if(vif.drv_cb.rst==0)
   repeat(1) @(vif.drv_cb)
   begin
    vif.drv_cb.we<=0;
    vif.drv_cb.re<=0;
    vif.drv_cb.data_in<=8'bz;
    vif.drv_cb.addr<=0;
    repeat(1) @(vif.drv_cb);
    $display("Driver:we=%d|re=%d|data_in=%d|addr=%d",vif.drv_cb.we,vif.drv_cb.re,vif.drv_cb.data_in,vif.drv_cb.addr);
   end

  else
   repeat(1) @(vif.drv_cb)
   begin
    vif.drv_cb.we<=drv_trans.we;
    vif.drv_cb.re<=drv_trans.re;
    vif.drv_cb.data_in<=drv_trans.data_in;
    vif.drv_cb.addr<=drv_trans.addr;
    repeat(1) @(vif.drv_cb);
    $display("Driver:we=%d|re=%d|data_in=%d|addr=%d",vif.drv_cb.we,vif.drv_cb.re,vif.drv_cb.data_in,vif.drv_cb.addr);
    mbx_dr.put(drv_trans);
    cg_drv.sample();
   end
 end
endtask

endclass
