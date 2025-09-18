`timescale 1ns / 1ps



module rom_tb();

     reg [31:0] rom_array[64:0];
     reg [31:0] k;
 initial begin

    $display("-----------rom tb start----------------");
        
        $readmemh("rom_test.mem", rom_array);

        for(k=0;k<=15;k=k+1) begin
            $display("%h ",rom_array[k]);
        end
        
     $display("-----------rom tb end----------------");
end
    
  
endmodule
