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
  RAM  DUV (.data_in(intrf.data_in),
            .write_enb(intrf.we),
            .read_enb(intrf.re),
            .data_out(intrf.data_out),
            .address(intrf.addr),
            .clk(clk),
            .reset(rst)
           );

  ram_test tb=new(interf.drv,interf.mon,interf.ram_ref);
  
  initial begin
    tb.run();
    $finish;
  end

endmodule
