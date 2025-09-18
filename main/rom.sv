`timescale 1ns / 1ps

module rom(
    i_bus_if.replica i_bus
);
    logic [31:0] rom_array[64];
    initial begin 
        integer k;
        $readmemh("rom_boot.mem", rom_array);
        for(k=0;k<=15;k=k+1) begin
        $display("%h ",rom_array[k]);
        end
    end
    assign i_bus.data = rom_array[i_bus.addr >> 2];
endmodule