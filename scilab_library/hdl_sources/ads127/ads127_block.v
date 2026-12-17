// The ads127 Xcos block: the capture logic (ads127.v) plus the control and status of the converter pins,
// which the processor drives bit by bit (register writes and SPI are software, SCLK well under 4 MHz).
//
// ctrl (from the processor):
//   [0] SCLK  [1] SDI  [2] CS1  [3] CS2  [4] CS3  (CS bits: 1 = selected, pin driven low)
//   [5] START  [6] RESET released (0 = converters held in reset)  [7] SYNC OUT
//   [10:8] capture enable for ADC 1, ADC 2, reference   [11] software trigger
// status (to the processor): [0] SDO  [1] ERROR pin (low = fault)  [2] TRIG  [3] CLK_N  [4] START_SYNC
//   [31:16] conversions sent without one of the converters.   frames: conversions sent.
module ads127_block #(
    parameter STATUS_BYTE = 0,
    parameter CRC_BYTE    = 0
) (
    input             clk,
    input  [2:0]      dclk,
    input  [2:0]      fsync,
    input  [3:0]      dout1,
    input  [3:0]      dout2,
    input  [0:0]      dout3,
    input  [4:0]      pins_in,           // {START_SYNC, CLK_N, TRIG, ERROR, SDO}
    output reg [7:0]  pins_out,          // {SYNC_OUT, RESET, START, CS3, CS2, CS1, SDI, SCLK} as pin levels
    input  [31:0]     ctrl,
    output [31:0]     status,
    output [31:0]     frames,
    output [31:0]     data,
    output            valid,
    output            first,
    output            trig
);
    initial pins_out = 8'b00011100;      // chip selects high, converters in reset
    always @(posedge clk)
        pins_out <= {ctrl[7], ctrl[6], ctrl[5], ~ctrl[4], ~ctrl[3], ~ctrl[2], ctrl[1], ctrl[0]};

    reg [4:0] in1, in2;
    always @(posedge clk) begin
        in1 <= pins_in;
        in2 <= in1;
    end

    // A trigger is held until the next conversion's words are about to go out, so that a shot started by
    // trig (shot_ring) begins with pixel 1. It therefore acts up to one conversion period late.
    wire       request = in2[2] | ctrl[11];
    reg        request_d = 1'b0;
    reg        pending = 1'b0;
    wire       frame_start;
    always @(posedge clk) begin
        request_d <= request;
        if (request & ~request_d)
            pending <= 1'b1;
        else if (frame_start)
            pending <= 1'b0;
    end

    wire [31:0] missed;
    assign status = {missed[15:0], 11'd0, in2};
    assign trig   = pending & frame_start;

    ads127 #(.STATUS_BYTE(STATUS_BYTE), .CRC_BYTE(CRC_BYTE)) capture (
        .clk(clk), .dclk(dclk), .fsync(fsync), .dout1(dout1), .dout2(dout2), .dout3(dout3),
        .adc_en(ctrl[10:8]), .data(data), .valid(valid), .first(first), .frame_start(frame_start),
        .frames(frames), .missed(missed));
endmodule
