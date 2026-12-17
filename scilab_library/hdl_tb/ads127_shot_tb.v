`timescale 1ns/1ns
// ads127_block feeding shot_ring, triggered at awkward times: every shot must start with pixel 1.
module tb_chain;
    reg clk = 0; always #10 clk = ~clk;
    reg run = 0; reg [31:0] ctrl = 0, rctrl = 0; reg [31:0] length = 34;   // two conversions per shot
    reg trig_pin = 0;
    wire [2:0] dclk, fsync; wire [3:0] d1, d2; wire [3:0] d3;
    wire [31:0] data, status, frames, count, rstat, bd; wire valid, first, trig, busy, bwe; wire [7:0] pins; wire [5:0] ba;
    adc_model #(.LANES(4), .ID(1), .SKEW(3))  a1 (run, dclk[0], fsync[0], d1);
    adc_model #(.LANES(4), .ID(2), .SKEW(11)) a2 (run, dclk[1], fsync[1], d2);
    adc_model #(.LANES(4), .ID(3), .SKEW(17)) a3 (run, dclk[2], fsync[2], d3);
    ads127_block dut (.clk(clk), .dclk(dclk), .fsync(fsync), .dout1(d1), .dout2(d2), .dout3(d3[0]),
        .pins_in({2'b00, trig_pin, 2'b00}), .pins_out(pins), .ctrl(ctrl), .status(status), .frames(frames),
        .data(data), .valid(valid), .first(first), .trig(trig));
    shot_ring #(.ADDR_WIDTH(6)) ring (.clk(clk), .din(data), .we(valid), .trig(trig), .ctrl(rctrl),
        .length(length), .count(count), .status(rstat), .busy(busy), .bram_addr(ba), .bram_data_in(bd), .bram_we(bwe));
    reg [31:0] ram [0:63];
    always @(posedge clk) if (bwe) ram[ba] <= bd;

    integer errors = 0, k, base;
    initial begin
        repeat (10) @(posedge clk);
        if (pins !== 8'b00011100) begin errors = errors + 1; $display("idle pins %b", pins); end
        ctrl = 32'h700; rctrl = 1; run = 1;
        #30000;
        if (count !== 0) begin errors = errors + 1; $display("wrote without a trigger"); end
        for (k = 0; k < 8; k = k + 1) begin
            #(10240 + 1237 * k);                 // a different phase of the frame every time
            trig_pin = 1; #200; trig_pin = 0;
            #40000;
            base = 34 * k;
            if (count !== base + 34) begin errors = errors + 1; $display("shot %0d count %0d", k, count); end
            // pixel 1 is channel 7 of converter 1, pixel 9 is channel 7 of converter 2, word 16 the reference
            if (ram[base[5:0]][23:16] !== 8'h17 || ram[(base + 8) % 64][23:16] !== 8'hA7 ||
                ram[(base + 16) % 64][23:16] !== 8'h30 || ram[(base + 17) % 64][23:16] !== 8'h17) begin
                errors = errors + 1;
                $display("shot %0d misaligned: %h %h %h %h", k, ram[base % 64], ram[(base+8) % 64], ram[(base+16) % 64], ram[(base+17) % 64]);
            end
        end
        if (errors == 0) $display("PASS: 8 shots, each starting at pixel 1"); else $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
