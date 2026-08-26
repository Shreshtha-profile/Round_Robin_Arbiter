`timescale 1ns / 1ps

module round_robin_arbiter(
    input clk,
    input rst,
    input [4:1] req,
    output reg [3:0] grnt
);

    parameter s0 = 3'b000,
              s1 = 3'b001,
              s2 = 3'b010,
              s3 = 3'b011,
              s4 = 3'b100;

    reg [2:0] pre_state, nxt_state;
    reg [1:0] count;

    always @(posedge clk) begin
        if (rst)
            pre_state <= s0;
        else
            pre_state <= nxt_state;
    end

    always @(*) begin
        nxt_state = pre_state;
        count = count;

        case (pre_state)
            s0: begin
                if (req[1])      nxt_state = s1;
                else if (req[2]) nxt_state = s2;
                else if (req[3]) nxt_state = s3;
                else if (req[4]) nxt_state = s4;
                else             nxt_state = s0;
            end

            s1: begin
                if (req[1]) begin
                    if (count == 2'd2) begin
                        count = 2'd0;
                        if (req[2])      nxt_state = s2;
                        else if (req[3]) nxt_state = s3;
                        else if (req[4]) nxt_state = s4;
                        else             nxt_state = s1;
                    end
                    else begin
                        count = count + 1'b1;
                        nxt_state = s1;
                    end
                end
                else if (req[2]) begin
                    count = 2'd0;
                    nxt_state = s2;
                end
                else if (req[3]) begin
                    count = 2'd0;
                    nxt_state = s3;
                end
                else if (req[4]) begin
                    count = 2'd0;
                    nxt_state = s4;
                end
                else begin
                    count = 2'd0;
                    nxt_state = s0;
                end
            end

            s2: begin
                if (req[2]) begin
                    if (count == 2'd2) begin
                        count = 2'd0;
                        if (req[3])      nxt_state = s3;
                        else if (req[4]) nxt_state = s4;
                        else if (req[1]) nxt_state = s1;
                        else             nxt_state = s2;
                    end
                    else begin
                        count = count + 1'b1;
                        nxt_state = s2;
                    end
                end
                else if (req[3]) begin
                    count = 2'd0;
                    nxt_state = s3;
                end
                else if (req[4]) begin
                    count = 2'd0;
                    nxt_state = s4;
                end
                else if (req[1]) begin
                    count = 2'd0;
                    nxt_state = s1;
                end
                else begin
                    count = 2'd0;
                    nxt_state = s0;
                end
            end

            s3: begin
                if (req[3]) begin
                    if (count == 2'd2) begin
                        count = 2'd0;
                        if (req[4])      nxt_state = s4;
                        else if (req[1]) nxt_state = s1;
                        else if (req[2]) nxt_state = s2;
                        else             nxt_state = s3;
                    end
                    else begin
                        count = count + 1'b1;
                        nxt_state = s3;
                    end
                end
                else if (req[4]) begin
                    count = 2'd0;
                    nxt_state = s4;
                end
                else if (req[1]) begin
                    count = 2'd0;
                    nxt_state = s1;
                end
                else if (req[2]) begin
                    count = 2'd0;
                    nxt_state = s2;
                end
                else begin
                    count = 2'd0;
                    nxt_state = s0;
                end
            end

            s4: begin
                if (req[4]) begin
                    if (count == 2'd2) begin
                        count = 2'd0;
                        if (req[1])      nxt_state = s1;
                        else if (req[2]) nxt_state = s2;
                        else if (req[3]) nxt_state = s3;
                        else             nxt_state = s4;
                    end
                    else begin
                        count = count + 1'b1;
                        nxt_state = s4;
                    end
                end
                else if (req[1]) begin
                    count = 2'd0;
                    nxt_state = s1;
                end
                else if (req[2]) begin
                    count = 2'd0;
                    nxt_state = s2;
                end
                else if (req[3]) begin
                    count = 2'd0;
                    nxt_state = s3;
                end
                else begin
                    count = 2'd0;
                    nxt_state = s0;
                end
            end

            default: begin
                nxt_state = s0;
                count = 2'd0;
            end
        endcase
    end

    always @(*) begin
        case (pre_state)
            s0: grnt = 4'b0000;
            s1: grnt = 4'b0001;
            s2: grnt = 4'b0010;
            s3: grnt = 4'b0100;
            s4: grnt = 4'b1000;
            default: grnt = 4'b0000;
        endcase
    end

endmodule
