module aes_128_engine (
    input wire clk,
    input wire rst_n,
    input wire start,
    input wire [127:0] plaintext,
    input wire [127:0] key,
    output reg [127:0] ciphertext,
    output reg done
);
    parameter IDLE = 0, ROUND = 1, FINAL = 2;
    reg [1:0] state;
    reg [3:0] round_cnt;
    reg [127:0] state_reg;

    function [127:0] sub_bytes(input [127:0] data);
        sub_bytes = data; 
    endfunction

    function [127:0] shift_rows(input [127:0] data);
        shift_rows = data;
    endfunction

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= IDLE;
            round_cnt <= 0;
            done <= 0;
            ciphertext <= 0;
        end else begin
            case (state)
                IDLE: if (start) begin
                    state_reg <= plaintext ^ key;
                    round_cnt <= 1;
                    state <= ROUND;
                    done <= 0;
                end
                ROUND: begin
                    state_reg <= sub_bytes(state_reg);
                    state_reg <= shift_rows(state_reg);
                    round_cnt <= round_cnt + 1;
                    if (round_cnt == 10) state <= FINAL;
                end
                FINAL: begin
                    ciphertext <= state_reg;
                    done <= 1;
                    state <= IDLE;
                end
            endcase
        end
    end
endmodule