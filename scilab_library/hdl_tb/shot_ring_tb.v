`timescale 1ns/1ns
module tb;
    reg clk = 0; always #10 clk = ~clk;
    reg [31:0] din = 0, ctrl = 0, length = 0; reg we = 0, trig = 0;
    wire [31:0] count, status, bd; wire [3:0] ba; wire bwe, busy;
    reg [31:0] ram [0:15];
    integer errors = 0, k, idx;
    shot_ring #(.ADDR_WIDTH(4)) dut (.clk(clk), .din(din), .we(we), .trig(trig), .ctrl(ctrl), .length(length),
        .count(count), .status(status), .busy(busy), .bram_addr(ba), .bram_data_in(bd), .bram_we(bwe));
    always @(posedge clk) if (bwe) ram[ba] <= bd;

    // reader: take words as count advances; the source is a counter of accepted words
    reg [31:0] rd = 0, next_val = 1000;
    always @(negedge clk) if (ctrl[0]) begin
        while (rd < count) begin
            if (ram[rd[3:0]] !== 1000 + rd) begin errors = errors + 1; $display("word %0d = %0d, want %0d", rd, ram[rd[3:0]], 1000 + rd); end
            rd = rd + 1;
        end
    end
    initial din = 1000;
    always @(posedge clk) if (we && busy) din <= din + 1;

    task pulse; begin @(negedge clk) trig = 1; repeat (3) @(negedge clk); trig = 0; end endtask
    initial begin
        length = 40;                       // longer than the 16-word ring
        repeat (3) @(negedge clk); ctrl = 1;
        repeat (3) @(negedge clk);
        we = 1; repeat (5) @(negedge clk);  // before any trigger: nothing is written
        if (count !== 0) begin errors = errors + 1; $display("wrote without a trigger"); end
        for (k = 0; k < 3; k = k + 1) begin
            pulse;
            repeat (10) @(negedge clk); pulse;      // during the shot: counted as missed
            // gaps in we
            repeat (100) begin @(negedge clk) we = ($random % 3) != 0; end
            we = 1; repeat (60) @(negedge clk);
        end
        repeat (10) @(negedge clk);
        if (count !== 120 || rd !== 120) begin errors = errors + 1; $display("count %0d rd %0d", count, rd); end
        if (status !== 32'd3) begin errors = errors + 1; $display("status %h", status); end
        ctrl = 0; repeat (3) @(negedge clk);
        if (count !== 0 || status !== 0) begin errors = errors + 1; $display("disable did not clear"); end
        if (errors == 0) $display("PASS"); else $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
