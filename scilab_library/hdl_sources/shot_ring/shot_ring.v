// Shot capture into a ring buffer that the processor drains while the shot is running.
//
// The RAM is the shared BRAM next to this block (2^ADDR_WIDTH words of 32 bits); this is its write side.
// While ctrl[0] is set, a rising edge of trig starts a shot: the next `length` words presented with we
// high are written to consecutive addresses (circular). count is the number of words written since ctrl[0]
// rose, so the processor reads ring[count_read % depth] onwards up to count. It runs on across shots:
// shot k occupies words k*length .. (k+1)*length - 1 of that stream. The processor must keep within one
// ring of count, or words are overwritten before it has read them (it can tell: count - its index > depth).
//
// status[31] = a shot is running; status[30:0] = triggers ignored because one already was.
// ctrl[0] low clears everything. Change length only while ctrl[0] is low.
module shot_ring #(
    parameter ADDR_WIDTH = 16
)(
    input                       clk,
    input  [31:0]               din,
    input                       we,
    input                       trig,

    input  [31:0]               ctrl,
    input  [31:0]               length,
    output reg [31:0]           count,
    output [31:0]               status,
    output                      busy,

    output reg [ADDR_WIDTH-1:0] bram_addr,
    output reg [31:0]           bram_data_in,
    output reg                  bram_we
);

    wire enable = ctrl[0];

    reg                  trig_d;
    reg                  active;
    reg [31:0]           remain;
    reg [30:0]           missed;
    reg [ADDR_WIDTH-1:0] wptr;
    reg [31:0]           written;

    wire start  = trig & ~trig_d;
    wire accept = active & we;

    assign busy   = active;
    assign status = {active, missed};

    always @(posedge clk) begin
        trig_d <= trig;
        if (!enable) begin
            active       <= 1'b0;
            remain       <= 32'd0;
            missed       <= 31'd0;
            wptr         <= {ADDR_WIDTH{1'b0}};
            written      <= 32'd0;
            count        <= 32'd0;
            bram_addr    <= {ADDR_WIDTH{1'b0}};
            bram_data_in <= 32'd0;
            bram_we      <= 1'b0;
        end else begin
            if (start) begin
                if (active)
                    missed <= missed + 1'b1;
                else if (length != 32'd0) begin
                    active <= 1'b1;
                    remain <= length;
                end
            end

            bram_we      <= accept;
            bram_addr    <= wptr;
            bram_data_in <= din;
            if (accept) begin
                wptr   <= wptr + 1'b1;
                remain <= remain - 1'b1;
                if (remain == 32'd1)
                    active <= 1'b0;
            end

            // count trails the RAM write, so a word it covers is already stored
            if (bram_we)
                written <= written + 1'b1;
            count <= written;
        end
    end

endmodule
