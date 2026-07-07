`include "defines.sv"
class ram_monitor;
    ram_transaction mon_trans;
    mailbox #(ram_transaction) mbx_ms;
    virtual ram_if.mon vif;
    covergroup mon_cg;
        DATA_OUT : coverpoint mon_trans.data_out { bins dout = {[0:255]};}
    endgroup
    function new(mailbox #(ram_transaction) mbx_ms,virtual ram_if.mon vif);
        this.mbx_ms= mbx_ms;
        this.vif=vif;
        mon_cg=new();
    endfunction
    task start();
        repeat(4) @(vif.mon_cb);
        for(int i=0;i<`num_transaction;i++)begin
            mon_trans=new();
            repeat(1) @(vif.mon_cb);
            begin 
                mon_trans.data_out =vif.mon_cb.data_out;
                mon_trans.addr=vif.mon_cb.addr;
            end
            $display("Monitor:Data_out =%d",mon_trans.data_out);
            mbx_ms.put(mon_trans);
            mon_cg.sample();
            repeat(1) @(vif.mon_cb);
        end
    endtask
endclass
