`timescale 1ns/1ns
// One converter as the data sheet describes it: FSYNC rises with a DCLK falling edge; data changes up to
// 7 ns after each falling edge (the MSB with the FSYNC edge); PKT bits per channel, two channels per lane.
module adc_model #(parameter LANES = 4, parameter PKT = 24, parameter STAT = 0, parameter ID = 1,
                   parameter SKEW = 0, parameter TDP = 7) (input run, output reg dclk, output reg fsync,
                   output reg [LANES-1:0] dout);
    integer n = 0, bitn, l, ch;
    reg [23:0] val;
    reg [39:0] pkt;
    initial begin dclk = 0; fsync = 0; dout = 0; #(SKEW); forever #20 dclk = ~dclk; end
    function [23:0] value(input integer frame, input integer channel);
        value = (ID << 20) + (channel << 16) + frame[15:0] + (ID == 2 ? 24'h800000 : 0);
    endfunction
    always @(negedge dclk) if (run) begin
        bitn = n % 256;                        // 256 DCLK per conversion (97.7 kS/s at 25 MHz)
        fsync <= #1 (bitn < 128);
        for (l = 0; l < LANES; l = l + 1) begin
            if (bitn < 2 * PKT) begin
                ch = 2 * l + bitn / PKT;
                val = value(n / 256, ch);
                pkt = STAT ? {8'hA5, val, 8'h3C} : {val, 16'h3C3C};   // left-aligned in 40 bits
                dout[l] <= #(TDP) pkt[39 - (bitn % PKT)];
            end else
                dout[l] <= #(TDP) 1'b1;
        end
        n = n + 1;
    end
endmodule

module tb;
    parameter STAT = 0, CRCB = 0;
    localparam PKT = 24 + 8 * STAT + 8 * CRCB;
    reg clk = 0; always #10 clk = ~clk;
    reg run = 0; reg [2:0] en = 0;
    wire [2:0] dclk, fsync; wire [3:0] d1, d2; wire [1:0] d3m; wire [0:0] d3 = d3m[0];
    wire [31:0] data, frames, missed; wire valid, first;
    reg dead = 0;
    adc_model #(.LANES(4), .PKT(PKT), .STAT(STAT), .ID(1), .SKEW(3))  a1 (run, dclk[0], fsync[0], d1);
    adc_model #(.LANES(4), .PKT(PKT), .STAT(STAT), .ID(2), .SKEW(11)) a2 (run & ~dead, dclk[1], fsync[1], d2);
    adc_model #(.LANES(2), .PKT(PKT), .STAT(STAT), .ID(3), .SKEW(17)) a3 (run, dclk[2], fsync[2], d3m);
    ads127 #(.STATUS_BYTE(STAT), .CRC_BYTE(CRCB)) dut (.clk(clk), .dclk(dclk), .fsync(fsync), .dout1(d1),
        .dout2(d2), .dout3(d3), .adc_en(en), .data(data), .valid(valid), .first(first), .frames(frames),
        .missed(missed));

    integer errors = 0, i = 0, frame = 0, p, k;
    reg [23:0] want; reg [31:0] ext;
    always @(posedge clk) if (valid) begin
        if (first !== (i == 0)) begin errors = errors + 1; $display("first wrong at word %0d", i); end
        if (i < 8)       want = a1.value(frame, 7 - i);
        else if (i < 16) want = a2.value(frame, 15 - i);
        else             want = a3.value(frame, 0);
        if (dead && i >= 8 && i < 16) ;        // stale by design
        else begin
            ext = {{8{want[23]}}, want};
            if (data !== ext) begin errors = errors + 1; if (errors < 12) $display("frame %0d word %0d: %h want %h", frame, i, data, ext); end
        end
        i = i + 1;
        if (i == 17) begin i = 0; frame = frame + 1; end
    end
    initial begin
        repeat (10) @(posedge clk);
        en = 3'b111; run = 1;
        #(20 * 10240 + 200);                   // 20 conversions of 10.24 us
        if (frame < 19 || missed != 0 || frames != frame) begin errors = errors + 1; $display("frames %0d sent %0d missed %0d", frame, frames, missed); end
        k = frame; @(negedge clk); dead = 1;   // converter 2 stops delivering
        #(5 * 10240);
        if (missed < 4 || frame < k + 4) begin errors = errors + 1; $display("timeout path: frames %0d missed %0d", frame - k, missed); end
        if (errors == 0) $display("PASS status=%0d crc=%0d: %0d conversions", STAT, CRCB, frame); else $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
