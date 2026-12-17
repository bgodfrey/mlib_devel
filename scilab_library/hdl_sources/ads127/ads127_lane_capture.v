// One ADS127L1x frame-sync data port, in its own DCLK domain (data sheet SBASAM0, section 7.4.10).
// FSYNC and the data change on DCLK falling edges; both are sampled here on rising edges. The first rising
// edge that sees FSYNC high carries the MSB of the first channel packet; each lane then shifts out its
// CH_PER_LANE packets back to back (extra clocks up to the next FSYNC are ignored).
// When the last bit is in, hold takes all the lanes and toggle flips: hold then stays put for a whole
// conversion period, long enough for the fabric clock domain to read it.
module ads127_lane_capture #(
    parameter LANES       = 4,
    parameter CH_PER_LANE = 2,
    parameter PKT_BITS    = 24                  // 24, plus 8 for the status byte, plus 8 for the CRC byte
) (
    input                                   dclk,
    input                                   fsync,
    input      [LANES-1:0]                  dout,
    output reg [LANES*CH_PER_LANE*PKT_BITS-1:0] hold,
    output reg                              toggle
);
    localparam NBITS = CH_PER_LANE * PKT_BITS;

    reg              fsync_q = 1'b0;
    reg              running = 1'b0;
    reg [7:0]        nbit = 8'd0;               // bits already taken in this frame
    wire             start = fsync & ~fsync_q;

    initial toggle = 1'b0;

    always @(posedge dclk) begin
        fsync_q <= fsync;
        if (start) begin
            running <= 1'b1;
            nbit    <= 8'd1;
        end else if (running) begin
            nbit <= nbit + 8'd1;
            if (nbit == NBITS - 1)
                running <= 1'b0;
        end
    end

    genvar l;
    generate
        for (l = 0; l < LANES; l = l + 1) begin : lane
            reg [NBITS-2:0] sr;                 // the last bit goes straight from the pin into hold
            always @(posedge dclk) begin
                if (start | running)
                    sr <= {sr[NBITS-3:0], dout[l]};
                if (running && !start && nbit == NBITS - 1)
                    hold[l*NBITS +: NBITS] <= {sr, dout[l]};
            end
        end
    endgenerate

    always @(posedge dclk)
        if (running && !start && nbit == NBITS - 1)
            toggle <= ~toggle;
endmodule
