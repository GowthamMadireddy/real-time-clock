

module RTC( input clk,rst, output reg[3:0] sec_1,sec_2,min_1,min_2,hr_1,hr_2);

always@(posedge clk or negedge rst)
 begin
      if (!rst)
  begin
      sec_1<=0;sec_2<=0;
      min_1<=0;min_2<=0;
      hr_1<=0;hr_2<=0;
  end
 else begin
 if(sec_1<9)
 sec_1<=sec_1+1;
 
 else begin
 sec_1<=0;
 if(sec_2<5)
 sec_2<=sec_2+1;

 else begin
 sec_2<=0;
 if(min_1<9)
 min_1<=min_1+1;
 
 else begin
 min_1<=0;
 if(min_2<5)
 min_2<=min_2+1;
 
 else begin
 min_2<=0;
 if(hr_1<9)
 hr_1<=hr_1+1;
 
 else begin 
      hr_1<=0;
     if(hr_2<2)
    hr_2<=hr_2+1;
 
  else begin
     hr_2<=0;
  end
end
end
end
end
end
end
end

endmodule  


  reg clk, rst;
  wire [3:0] sec_1, sec_2, min_1, min_2, hr_1, hr_2;


  RTC dut (
    .clk(clk),
    .rst(rst),
    .sec_1(sec_1),
    .sec_2(sec_2),
    .min_1(min_1),
    .min_2(min_2),
    .hr_1(hr_1),  
    .hr_2(hr_2)
  );

  
  initial begin
    clk = 0;
    forever #5 clk = ~clk; 
  end

  
  initial begin
    rst = 0; 
    #10 rst = 1; 
    

    $monitor("Time: %t | %0d%0d:%0d%0d:%0d%0d", 
              $time, hr_2, hr_1, min_2, min_1, sec_2, sec_1);
    
    
    #200; 
    $finish;
  end

endmodule
  


