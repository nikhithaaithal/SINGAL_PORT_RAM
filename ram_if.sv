`include "defines.sv"
interface ram_if (input bit clk,input bit rst);
    bit we,re;
    bit [`WIDTH-1:0]data_in, data_out;
    bit [`AW-1:0]addr;
    clocking drv_cb @(posedge clk);
        default input #0 output #0;
        output we,re,data_in,addr;
        input rst;
    endclocking
    clocking mon_cb@(posedge clk);
        default input #0 output #0;
        input we,re,data_in,addr;
        input data_out;
    endclocking
    clocking ram_ref_cb @(posedge clk);
        default input #0 output #0;
        //input we,re,data_in,addr,data_out;
    endclocking
    modport drv(clocking drv_cb);
    modport mon(clocking mon_cb);
    modport ram_ref(clocking ram_ref_cb);
endinterface
