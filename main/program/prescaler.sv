`timescale 1ns / 1ps

module prescaler #(parameter RATIO = 2) (
    input logic src,
    input logic pin_n_reset,
    output logic out
    );
    logic [31:0] counter = 'b0;
    always_ff @(posedge src or negedge pin_n_reset)
        if(pin_n_reset == 0) begin
            out <= 0;
            counter <= 0;
        end else begin
            if(counter == (RATIO/2 - 1)) begin
                counter <= 0;
                out <= ~out;
            end else
                counter <= counter + 'd1;
        end
endmodule
