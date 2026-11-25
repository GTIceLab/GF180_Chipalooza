module sar_adc #(parameter int WIDTH = 16) (
    input wire clk,
    input wire rst_n,

    input wire comparator,
    input wire sample_hold, // 0 = sampling, 1 = hold/calculate

    output reg [WIDTH-1:0] dac,
    output reg [WIDTH-1:0] data_out,
    output reg data_ready
);

    reg [clog2(WIDTH)-1:0] curr_bit;
    reg [1:0] state; // 0 = check comparator, 1 = update register, 2 = finished computation

    always @(posedge clk) begin
        if (~rst_n) begin
            curr_bit <= WIDTH-1;
            data_out <= '0;
            dac <= '0;
            data_ready <= '0;
            state <= '0;
        end else if (sample_hold) begin
            if (state == 2'b00) begin
                dac[curr_bit] <= 1'b1;
                data_ready <= 0;
                state <= 2'b01;
            end else if (state == 2'b01) begin
                dac[curr_bit] <= comparator;
                data_ready <= 0;
                if (curr_bit == 0) begin
                    state <= 2'b10;
                end else begin
                    curr_bit <= curr_bit - 1;
                    state <= 2'b00;
                end
            end else if (state == 2'b10) begin
                data_out <= dac;
                data_ready <= 1;
                curr_bit <= WIDTH-1;
                dac <= '0;
            end 
        end else begin
            curr_bit <= WIDTH-1;
            state <= '0;
            dac <= '0;
            data_ready <= 0;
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