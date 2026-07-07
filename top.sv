`include "defines.sv"
`include "ram_pkg.sv"
module top();
  import ram_pkg :: *;
  bit clk;
  bit rst;
  
  initial begin
   forever #10 clk=~clk;
  end
  
  initial begin
    @(posedge clk);
    rst=0;
    @(posedge clk);
    rst=1;
  end
  
  ram_if interf(clk,rst);
  RAM  DUV (.data_in(interf.data_in),
            .write_enb(interf.we),
            .read_enb(interf.re),
            .data_out(interf.data_out),
            .address(interf.addr),
            .clk(clk),
            .reset(rst)
           );

  ram_test tb;
  test1 tb1;
  test2 tb2; 
  test3 tb3;
  test4 tb4;
  test_regression tb_regression ;

  initial begin
    tb=new(interf.drv,interf.mon,interf.ram_ref);
    tb.run();

    tb1=new(interf.drv,interf.mon,interf.ram_ref);
    tb2=new(interf.drv,interf.mon,interf.ram_ref);
    tb3=new(interf.drv,interf.mon,interf.ram_ref);
    tb4=new(interf.drv,interf.mon,interf.ram_ref);
    tb_regression =new(interf.drv,interf.mon,interf.ram_ref);

    tb1.run();
    tb2.run();
    tb3.run();
    tb4.run();
    tb_regression.run();

    $finish;
  end

endmodule
