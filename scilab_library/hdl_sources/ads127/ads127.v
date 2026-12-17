// The receiver board's three converters as one sample stream: two ADS127L18 (pixels, 4 lanes x 2 channels)
// and one ADS127L14 (reference), each captured on its own DCLK. The reference converter runs two data
// lanes, of which only DOUT0 (channels 0 and 1) is wired to the FPGA.
//
// For every conversion it puts 17 words on data, with valid: pixels 1..16 and then the reference, each the
// 24-bit two's-complement result sign-extended to 32 bits. first marks pixel 1. The board wires the pixels
// to the converter channels in reverse: pixel p is channel 8-p of ADC 1 (p = 1..8), 16-p of ADC 2 (9..16).
//
// A conversion is sent once every converter enabled in adc_en has delivered it. If one does not within
// TIMEOUT fabric clocks of the first, the words go out anyway (that converter's are its previous values)
// and missed counts it. frames counts conversions sent.
module ads127 #(
    parameter STATUS_BYTE = 0,
    parameter CRC_BYTE    = 0,
    parameter TIMEOUT     = 100                 // 2 us at 50 MHz: less than a conversion at 390 kS/s
) (
    input                 clk,
    input  [2:0]          dclk,                 // [0] ADC 1, [1] ADC 2, [2] reference
    input  [2:0]          fsync,
    input  [3:0]          dout1,
    input  [3:0]          dout2,
    input  [0:0]          dout3,
    input  [2:0]          adc_en,

    output reg [31:0]     data,
    output reg            valid,
    output reg            first,
    output reg            frame_start,          // high in the cycle before a conversion's first word
    output reg [31:0]     frames,
    output reg [31:0]     missed
);
    localparam PKT = 24 + 8 * STATUS_BYTE + 8 * CRC_BYTE;
    localparam W18 = 4 * 2 * PKT;
    localparam W14 = 2 * PKT;

    wire [W18-1:0] hold1, hold2;
    wire [W14-1:0] hold3;
    wire [2:0]     toggle;

    ads127_lane_capture #(.LANES(4), .CH_PER_LANE(2), .PKT_BITS(PKT)) c1
        (.dclk(dclk[0]), .fsync(fsync[0]), .dout(dout1), .hold(hold1), .toggle(toggle[0]));
    ads127_lane_capture #(.LANES(4), .CH_PER_LANE(2), .PKT_BITS(PKT)) c2
        (.dclk(dclk[1]), .fsync(fsync[1]), .dout(dout2), .hold(hold2), .toggle(toggle[1]));
    ads127_lane_capture #(.LANES(1), .CH_PER_LANE(2), .PKT_BITS(PKT)) c3
        (.dclk(dclk[2]), .fsync(fsync[2]), .dout(dout3), .hold(hold3), .toggle(toggle[2]));

    // the 24 data bits of channel ch (0..7) of an L18: lane ch/2, the even channel first (in the high bits)
    function [23:0] ch18(input [W18-1:0] h, input [2:0] ch);
        ch18 = h[(ch[2:1] * 2 + (1 - ch[0])) * PKT + PKT - 8 * STATUS_BYTE - 24 +: 24];
    endfunction
    function [23:0] ch14_0(input [W14-1:0] h);    // channel 0 of the L14: lane 0, first packet
        ch14_0 = h[PKT + PKT - 8 * STATUS_BYTE - 24 +: 24];
    endfunction

    // into the fabric clock domain: a change of toggle means a new conversion is in hold
    reg [2:0] t1, t2, t3;
    always @(posedge clk) begin
        t1 <= toggle;
        t2 <= t1;
        t3 <= t2;
    end
    wire [2:0] fresh = (t2 ^ t3) & adc_en;

    reg [2:0]  have = 3'd0;
    reg [15:0] wait_cnt = 16'd0;
    reg        sending = 1'b0;
    reg [4:0]  idx = 5'd0;

    wire [2:0] have_now = have | fresh;
    wire       complete = adc_en != 3'd0 && (have_now & adc_en) == adc_en;
    wire       late = have != 3'd0 && wait_cnt == TIMEOUT;

    wire [23:0] sample = idx < 5'd8  ? ch18(hold1, 3'd7 - idx[2:0]) :
                         idx < 5'd16 ? ch18(hold2, 3'd7 - idx[2:0]) : ch14_0(hold3);

    initial begin
        frames = 32'd0;
        missed = 32'd0;
    end

    always @(posedge clk) begin
        valid <= 1'b0;
        first <= 1'b0;
        frame_start <= adc_en != 3'd0 && (complete || late);

        if (adc_en == 3'd0) begin
            have     <= 3'd0;
            wait_cnt <= 16'd0;
            sending  <= 1'b0;
            frames   <= 32'd0;
            missed   <= 32'd0;
        end else begin
            if (complete || late) begin
                have     <= 3'd0;
                wait_cnt <= 16'd0;
                sending  <= 1'b1;
                idx      <= 5'd0;
                if (late && !complete)
                    missed <= missed + 1'b1;
            end else begin
                have <= have_now;
                if (have != 3'd0)
                    wait_cnt <= wait_cnt + 1'b1;
            end

            if (sending) begin
                data  <= {{8{sample[23]}}, sample};
                valid <= 1'b1;
                first <= idx == 5'd0;
                idx   <= idx + 1'b1;
                if (idx == 5'd16) begin
                    sending <= 1'b0;
                    frames  <= frames + 1'b1;
                end
            end
        end
    end
endmodule
