module sar_adc #(parameter int WIDTH = 16) (
    input wire clk,

    input wire comparator,
    input wire sample_hold, // 0 = sampling, 1 = hold/calculate

    output reg [WIDTH-1:0] dac,
    output reg [WIDTH-1:0] data_out
);

    reg [clog2(WIDTH)-1:0] curr_bit;
    reg [1:0] state; // 0 = check comparator, 1 = update register, 2 = finished computation

    always @(posedge clk) begin
        if (~sample_hold) begin
            curr_bit <= WIDTH-1;
            dac <= '0;
            state <= '0;
        end else begin
            if (state == 2'b00) begin
                dac[curr_bit] <= 1'b1;
                state <= 2'b01;
            end else if (state == 2'b01) begin
                dac[curr_bit] <= comparator;
                if (curr_bit == 0) begin
                    state <= 2'b10;
                end else begin
                    curr_bit <= curr_bit - 1;
                    state <= 2'b00;
                end
            end else if (state == 2'b10) begin
                data_out <= dac;
                curr_bit <= WIDTH-1;
                dac <= '0;
            end 
        end
    end

    function integer clog2;
        input integer value;
        begin
            value = value - 1;
            for (clog2 = 0; value > 0; clog2 = clog2 + 1) begin
                value = value >> 1;
            end
        end
    endfunction
endmodule
