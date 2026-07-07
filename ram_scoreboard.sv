`include "defines.sv"

class ram_scoreboard;
  ram_transaction sr_trans,sm_trans;
  mailbox #(ram_transaction) mbx_rs;
  mailbox #(ram_transaction) mbx_ms;

 function new(mailbox #(ram_transaction) mbx_rs,mailbox #(ram_transaction) mbx_ms);
  this.mbx_rs=mbx_rs;
  this.mbx_ms=mbx_ms;
 endfunction

 bit[`WIDTH-1:0] sr [`DEPTH-1:0];
 bit[`WIDTH-1:0] sm [`DEPTH-1:0];
 int match;
 int mismatch;


task start();
 for(int i=0;i<`num_transaction ;i++)
 begin
  sr_trans=new();
  sm_trans=new();
  //begin
    mbx_rs.get(sr_trans);
    sr[sr_trans.addr]=sr_trans.data_out;
    $display("Scoreboard:REF data-> data_out=%d|Addr=%d",sr[sr_trans.addr],sr_trans.addr);
  //end

  //begin
    mbx_ms.get(sm_trans);
    sm[sm_trans.addr]=sm_trans.data_out;
    $display("Scoreboard:MON data-> data_out=%d|Addr=%d",sm[sm_trans.addr],sm_trans.addr);
  //end
  compare_report();
 end
endtask

task compare_report();
 if(sr[sr_trans.addr]==sm[sm_trans.addr])
 begin
  $display("SCOREBOARD DATA MATCHED:REF Data=%d| MON Data=%d",sr[sr_trans.addr],sm[sm_trans.addr]);
  match++;
  $display("MATCH =%d",match);
 end

 else
 begin
  $display("SCOREBOARD DATA MIS-MATCHED:REF Data=%d| MON Data=%d",sr[sr_trans.addr],sm[sm_trans.addr]);
  mismatch++;
  $display("MISMATCH =%d",mismatch);
 end
endtask
endclass
