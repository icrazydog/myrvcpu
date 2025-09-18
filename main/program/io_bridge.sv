`timescale 1ns / 1ps


module io_bridge(
    clk_bus_if.primary clk_bus,
    io_bus_if.primary io_bus,
    d_bus_if.replica d_bus
);
   
    logic [3:0] digit0,digit1;
    logic [6:0] a_to_g_led0,a_to_g_led1;
    logic [63:0] dbus_data_r, dbus_data_w;
  
    assign io_bus.seg_led[0] = a_to_g_led0;
    assign io_bus.seg_led[1] = a_to_g_led1;
    assign dbus_data_r = d_bus.data;
    assign d_bus.data = d_bus.write_en == 'b0 ? dbus_data_w : 'bz;

    always_ff @(posedge clk_bus.clk) begin
        if(d_bus.write_en) begin
            digit0 <= dbus_data_r[3:0];
            digit1 <= dbus_data_r[7:4];
        end else begin
            digit0 <= digit0;
            digit1 <= digit1;
        end
    end
    
    always_comb begin
        if(d_bus.write_en == 'b0) begin
            if(d_bus.addr == 64'b0000_0001)
	       dbus_data_w = {{56{1'b0}}, io_bus.switch[7:0]};
             else
               dbus_data_w ='b0;
        end else 
            dbus_data_w = 'bz;
    end
    
     always_comb begin    
         if(digit0|digit1)
            io_bus.seg_led_sel = {'b1,'b1};
         else
            io_bus.seg_led_sel = {'b0,'b0};
            
            case(digit0)
            0:a_to_g_led0 = 7'b1111110;
            1:a_to_g_led0 = 7'b0110000;
            2:a_to_g_led0 = 7'b1101101;
            3:a_to_g_led0 = 7'b1111001;
            4:a_to_g_led0 = 7'b0110011;
            5:a_to_g_led0 = 7'b1011011;
            6:a_to_g_led0 = 7'b1011111;
            7:a_to_g_led0 = 7'b1110000;
            8:a_to_g_led0 = 7'b1111111;
            9:a_to_g_led0 = 7'b1111011;
            'ha:a_to_g_led0 = 7'b1110111;
            'hb:a_to_g_led0 = 7'b0011111;
            'hc:a_to_g_led0 = 7'b1001110;
            'hd:a_to_g_led0 = 7'b0111101;
            'he:a_to_g_led0 = 7'b1001111;
            'hf:a_to_g_led0 = 7'b1000111;
            default:a_to_g_led0 = 7'b0000000;
        endcase
        case(digit1)
            0:a_to_g_led1 = 7'b1111110;
            1:a_to_g_led1 = 7'b0110000;
            2:a_to_g_led1 = 7'b1101101;
            3:a_to_g_led1 = 7'b1111001;
            4:a_to_g_led1 = 7'b0110011;
            5:a_to_g_led1 = 7'b1011011;
            6:a_to_g_led1 = 7'b1011111;
            7:a_to_g_led1 = 7'b1110000;
            8:a_to_g_led1 = 7'b1111111;
            9:a_to_g_led1 = 7'b1111011;
            'ha:a_to_g_led1 = 7'b1110111;
            'hb:a_to_g_led1 = 7'b0011111;
            'hc:a_to_g_led1 = 7'b1001110;
            'hd:a_to_g_led1 = 7'b0111101;
            'he:a_to_g_led1 = 7'b1001111;
            'hf:a_to_g_led1 = 7'b1000111;
            default:a_to_g_led1 = 7'b0000000;
        endcase
    end


endmodule
