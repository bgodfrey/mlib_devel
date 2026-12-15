// casper_dsp_v2005.v -- GENERATED, do not edit.
// Verilog-2005 version of the casper_dsp library for Quartus Prime Lite.
// Regenerate with scilab_library/utils/make_quartus_lib.py (see its docstring).
//   casper_dsp commit : 458070dbc6d6
//   sv2v              : sv2v v0.0.13
//   source hash       : f576910d57812ae91286118e9642acffa5659a5c8205fbf6aba83214b8c48ecc
module simple_bram_vacc (
	clk,
	new_acc,
	din,
	dout,
	valid
);
	parameter signed [31:0] VEC_LEN = 16;
	parameter signed [31:0] ARITH_TYPE = 0;
	parameter signed [31:0] N_BITS = 32;
	parameter signed [31:0] BIN_PT = 0;
	parameter signed [31:0] N_BITS_IN = 8;
	parameter signed [31:0] BIN_PT_IN = 0;
	parameter signed [31:0] TYPE_IN = 0;
	parameter PLATFORM = "GENERIC";
	input wire clk;
	input wire new_acc;
	input wire [N_BITS_IN - 1:0] din;
	output wire [N_BITS - 1:0] dout;
	output wire valid;
	initial begin
		if (VEC_LEN < 6) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Accumulators/simple_bram_vacc.sv:90:13 - simple_bram_vacc.<unnamed_block>.<unnamed_block>\n msg: ", $time, "simple_bram_vacc: VEC_LEN = %0d must be greater than 5", VEC_LEN);
			$finish(1);
		end
		if (N_BITS < 1) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Accumulators/simple_bram_vacc.sv:92:13 - simple_bram_vacc.<unnamed_block>.<unnamed_block>\n msg: ", $time, "simple_bram_vacc: N_BITS = %0d must be greater than 0", N_BITS);
			$finish(1);
		end
		if (BIN_PT > N_BITS) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Accumulators/simple_bram_vacc.sv:94:13 - simple_bram_vacc.<unnamed_block>.<unnamed_block>\n msg: ", $time, "simple_bram_vacc: BIN_PT = %0d cannot be greater than N_BITS = %0d", BIN_PT, N_BITS);
			$finish(1);
		end
		if ((ARITH_TYPE != 0) && (ARITH_TYPE != 1)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Accumulators/simple_bram_vacc.sv:96:13 - simple_bram_vacc.<unnamed_block>.<unnamed_block>\n msg: ", $time, "simple_bram_vacc: invalid ARITH_TYPE = %0d (0 Unsigned, 1 Signed)", ARITH_TYPE);
			$finish(1);
		end
	end
	wire [N_BITS - 1:0] zero;
	wire [N_BITS - 1:0] fb;
	wire [N_BITS - 1:0] mux_out;
	wire [N_BITS - 1:0] sum;
	wire [(2 * N_BITS) - 1:0] mux_in;
	pulse_ext #(.PULSE_LEN(VEC_LEN)) u_pulse_ext(
		.clk(clk),
		.in(new_acc),
		.out(valid)
	);
	assign zero = 1'sb0;
	assign mux_in = {fb, zero};
	localparam reg sv2v_pd_u_mux_en = 1'b1;
	multiplexer #(
		.NBITS(N_BITS),
		.NINPUTS(2),
		.LATENCY(0)
	) u_mux(
		.en(sv2v_pd_u_mux_en),
		.clk(clk),
		.din(mux_in),
		.sel(valid),
		.dout(mux_out)
	);
	localparam signed [31:0] sv2v_pd_u_adder_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_adder_MISC_WIDTH - 1:0] sv2v_pd_u_adder_misci = 1'sb0;
	localparam reg sv2v_pd_u_adder_en = 1'b1;
	adder_subtractor #(
		.N_BITS_A(N_BITS_IN),
		.BIN_PT_A(BIN_PT_IN),
		.TYPE_A(TYPE_IN),
		.N_BITS_B(N_BITS),
		.BIN_PT_B(BIN_PT),
		.TYPE_B(ARITH_TYPE),
		.N_BITS_OUT(N_BITS),
		.BIN_PT_OUT(BIN_PT),
		.TYPE_OUT(ARITH_TYPE),
		.OPMODE(0),
		.QUANTIZATION(0),
		.OVERFLOW(0),
		.CSP_LATENCY(2)
	) u_adder(
		.misci(sv2v_pd_u_adder_misci),
		.en(sv2v_pd_u_adder_en),
		.clk(clk),
		.a(din),
		.b(mux_out),
		.dout(sum),
		.misco(),
		.dvalid()
	);
	localparam reg sv2v_pd_u_delay_bram_en = 1'b1;
	delay_bram #(
		.BITWIDTH(N_BITS),
		.DELAY_LEN(VEC_LEN - 2),
		.BRAM_LATENCY(2),
		.PLATFORM(PLATFORM)
	) u_delay_bram(
		.en(sv2v_pd_u_delay_bram_en),
		.clk(clk),
		.din(sum),
		.dout(fb)
	);
	assign dout = fb;
endmodule
module constant (out);
	parameter signed [31:0] NBITS = 8;
	parameter signed [31:0] VAL = 0;
	output wire [NBITS - 1:0] out;
	assign out = VAL[NBITS - 1:0];
endmodule
module counter (
	clk,
	rst,
	enable,
	load,
	din,
	up,
	dout
);
	parameter signed [31:0] COUNTER_TYPE = 0;
	parameter signed [31:0] NBITS = 8;
	parameter signed [31:0] COUNT_TO_VAL = 0;
	parameter signed [31:0] COUNT_DIR = 0;
	parameter signed [31:0] INIT_VAL = 0;
	parameter signed [31:0] STEP = 1;
	parameter signed [31:0] BIN_P = 0;
	parameter signed [31:0] ENABLE_LOAD = 0;
	parameter signed [31:0] ENABLE_SYNC_RST = 0;
	parameter signed [31:0] ENABLE_ENABLE = 0;
	parameter signed [31:0] RST_VAL = INIT_VAL;
	input clk;
	input rst;
	input enable;
	input load;
	input [NBITS - 1:0] din;
	input up;
	output wire [NBITS - 1:0] dout;
	localparam signed [31:0] FREE_RUNNING = 0;
	localparam signed [31:0] COUNT_LIMIT = 1;
	localparam signed [31:0] DIR_UP = 0;
	localparam signed [31:0] DIR_DOWN = 1;
	localparam signed [31:0] DIR_UP_DOWN = 2;
	initial begin
		if ((COUNTER_TYPE != FREE_RUNNING) && (COUNTER_TYPE != COUNT_LIMIT)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/BasicModules/counter.sv:172:9 - counter.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: Invalid COUNTER_TYPE = %0d. (0=free_running, 1=count_limit)", COUNTER_TYPE);
			$finish(1);
		end
		if (((COUNT_DIR != DIR_UP) && (COUNT_DIR != DIR_DOWN)) && (COUNT_DIR != DIR_UP_DOWN)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/BasicModules/counter.sv:176:9 - counter.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: Invalid COUNT_DIR = %0d. (0=up, 1=down, 2=up_down)", COUNT_DIR);
			$finish(1);
		end
	end
	function automatic signed [NBITS - 1:0] sv2v_cast_C89A2_signed;
		input reg signed [NBITS - 1:0] inp;
		sv2v_cast_C89A2_signed = inp;
	endfunction
	localparam [NBITS - 1:0] STEP_VAL = sv2v_cast_C89A2_signed(STEP);
	localparam [NBITS - 1:0] INIT_VAL_ = sv2v_cast_C89A2_signed(INIT_VAL);
	localparam [NBITS - 1:0] RST_VAL_ = sv2v_cast_C89A2_signed(RST_VAL);
	reg [NBITS - 1:0] cnt = INIT_VAL_;
	assign dout = cnt;
	wire count_up;
	assign count_up = (COUNT_DIR == DIR_UP_DOWN ? up : COUNT_DIR == DIR_UP);
	always @(posedge clk)
		if ((ENABLE_SYNC_RST != 0) && rst)
			cnt <= RST_VAL_;
		else if ((ENABLE_ENABLE == 0) || enable) begin
			if ((COUNTER_TYPE == COUNT_LIMIT) && (cnt == sv2v_cast_C89A2_signed(COUNT_TO_VAL)))
				cnt <= INIT_VAL_;
			else if ((ENABLE_LOAD != 0) && load)
				cnt <= din;
			else if (count_up)
				cnt <= cnt + STEP_VAL;
			else
				cnt <= cnt - STEP_VAL;
		end
endmodule
module delay (
	clk,
	din,
	rst,
	en,
	dout
);
	parameter LATENCY = 1;
	parameter BITWIDTH = 1;
	parameter USE_RST = 0;
	parameter USE_ENABLE = 0;
	input clk;
	input [BITWIDTH - 1:0] din;
	input rst;
	input en;
	output wire [BITWIDTH - 1:0] dout;
	generate
		if (LATENCY <= 0) begin : GEN_WIRE
			assign dout = din;
		end
		else begin : GEN_REG
			reg [BITWIDTH - 1:0] shift_reg [0:LATENCY - 1];
			wire do_rst = (USE_RST != 0) && rst;
			wire do_shift = (USE_ENABLE == 0) || en;
			integer i;
			initial for (i = 0; i < LATENCY; i = i + 1)
				shift_reg[i] = {BITWIDTH {1'b0}};
			always @(posedge clk)
				if (do_rst)
					for (i = 0; i < LATENCY; i = i + 1)
						shift_reg[i] <= {BITWIDTH {1'b0}};
				else if (do_shift) begin
					shift_reg[0] <= din;
					for (i = 1; i < LATENCY; i = i + 1)
						shift_reg[i] <= shift_reg[i - 1];
				end
			assign dout = shift_reg[LATENCY - 1];
		end
	endgenerate
endmodule
module fifo (
	clk,
	din,
	we,
	re,
	rst,
	en,
	dout,
	empty,
	percent_full,
	full,
	dcount,
	ae,
	af,
	rd_rst_busy,
	wr_rst_busy
);
	reg _sv2v_0;
	parameter signed [31:0] DATA_WIDTH = 8;
	parameter signed [31:0] MEM_TYPE = 0;
	parameter signed [31:0] PERFORMANCE_OPTIONS = 0;
	parameter signed [31:0] EMBEDDED_REGISTERS = 0;
	parameter signed [31:0] DEPTH = 16;
	parameter signed [31:0] PERCENT_NBITS = 1;
	parameter signed [31:0] RST = 0;
	parameter signed [31:0] RST_LATENCY = 1;
	parameter signed [31:0] EN = 0;
	parameter signed [31:0] USE_DCOUNT = 0;
	parameter signed [31:0] USE_PERCENT_FULL_PORT = 1;
	parameter signed [31:0] USE_ALMOST_EMPTY = 0;
	parameter signed [31:0] ALMOST_EMPTY_THRESH = 2;
	parameter signed [31:0] USE_ALMOST_FULL = 0;
	parameter signed [31:0] ALMOST_FULL_THRESH = 14;
	parameter signed [31:0] USE_RD_RST_BUSY = 0;
	parameter signed [31:0] USE_WR_RST_BUSY = 0;
	localparam signed [31:0] PW = $clog2(DEPTH);
	localparam signed [31:0] DCOUNT_WIDTH = (PERFORMANCE_OPTIONS != 0 ? PW + 1 : PW);
	input wire clk;
	input wire [DATA_WIDTH - 1:0] din;
	input wire we;
	input wire re;
	input wire rst;
	input wire en;
	output wire [DATA_WIDTH - 1:0] dout;
	output wire empty;
	output wire [PERCENT_NBITS - 1:0] percent_full;
	output wire full;
	output wire [DCOUNT_WIDTH - 1:0] dcount;
	output wire ae;
	output wire af;
	output wire rd_rst_busy;
	output wire wr_rst_busy;
	localparam [0:0] FWFT = PERFORMANCE_OPTIONS != 0;
	localparam [0:0] EMB = EMBEDDED_REGISTERS != 0;
	localparam signed [31:0] TH_MIN = (FWFT ? 5 : 3);
	localparam signed [31:0] TH_MAX = DEPTH - TH_MIN;
	localparam signed [31:0] AE_ADJ = (FWFT ? ALMOST_EMPTY_THRESH - 2 : ALMOST_EMPTY_THRESH);
	localparam signed [31:0] AF_ADJ = (FWFT ? ALMOST_FULL_THRESH - 2 : ALMOST_FULL_THRESH);
	localparam signed [31:0] RST_DLY = (RST_LATENCY > 1 ? RST_LATENCY - 1 : 0);
	initial begin
		if (((DEPTH < 16) || (DEPTH > 4194304)) || ((1 << PW) != DEPTH)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/BasicModules/fifo.sv:303:9 - fifo.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: DEPTH = %0d must be a power of two from 16 to 4M.", DEPTH);
			$finish(1);
		end
		if ((MEM_TYPE < 0) || (MEM_TYPE > 3)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/BasicModules/fifo.sv:305:9 - fifo.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: Invalid MEM_TYPE = %0d. (0=Block RAM, 1=Distributed RAM, 2=Shift Register, 3=Built-in FIFO)", MEM_TYPE);
			$finish(1);
		end
		if ((PERFORMANCE_OPTIONS != 0) && (PERFORMANCE_OPTIONS != 1)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/BasicModules/fifo.sv:307:9 - fifo.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: Invalid PERFORMANCE_OPTIONS = %0d. (0=Standard FIFO, 1=First Word Fall Through)", PERFORMANCE_OPTIONS);
			$finish(1);
		end
		if (FWFT && (MEM_TYPE == 2)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/BasicModules/fifo.sv:309:9 - fifo.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: the Shift Register FIFO does not support First Word Fall Through.");
			$finish(1);
		end
		if (((PERCENT_NBITS < 1) || (PERCENT_NBITS > 22)) || (PERCENT_NBITS > PW)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/BasicModules/fifo.sv:311:9 - fifo.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: PERCENT_NBITS = %0d must be 1..22 and at most log2(DEPTH) = %0d.", PERCENT_NBITS, PW);
			$finish(1);
		end
		if ((RST_LATENCY < 0) || (RST_LATENCY > 5)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/BasicModules/fifo.sv:313:9 - fifo.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: RST_LATENCY = %0d must be 0..5.", RST_LATENCY);
			$finish(1);
		end
		if ((USE_ALMOST_EMPTY != 0) && ((ALMOST_EMPTY_THRESH < TH_MIN) || (ALMOST_EMPTY_THRESH > TH_MAX))) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/BasicModules/fifo.sv:315:9 - fifo.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: ALMOST_EMPTY_THRESH = %0d must be between %0d and %0d.", ALMOST_EMPTY_THRESH, TH_MIN, TH_MAX);
			$finish(1);
		end
		if ((USE_ALMOST_FULL != 0) && ((ALMOST_FULL_THRESH < TH_MIN) || (ALMOST_FULL_THRESH > TH_MAX))) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/BasicModules/fifo.sv:317:9 - fifo.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: ALMOST_FULL_THRESH = %0d must be between %0d and %0d.", ALMOST_FULL_THRESH, TH_MIN, TH_MAX);
			$finish(1);
		end
	end
	wire rst_i;
	wire en_i;
	assign rst_i = (RST != 0 ? rst : 1'b0);
	assign en_i = (EN != 0 ? en : 1'b1);
	wire rst_q;
	generate
		if (RST_DLY == 0) begin : GEN_RST_NODELAY
			assign rst_q = rst_i;
		end
		else begin : GEN_RST_DELAY
			reg [RST_DLY - 1:0] rst_sr = 1'sb0;
			always @(posedge clk) begin
				rst_sr[0] <= rst_i;
				begin : sv2v_autoblock_1
					reg signed [31:0] k;
					for (k = 1; k < RST_DLY; k = k + 1)
						rst_sr[k] <= rst_sr[k - 1];
				end
			end
			assign rst_q = rst_sr[RST_DLY - 1];
		end
	endgenerate
	localparam [1:0] INVALID = 2'd0;
	localparam [1:0] STAGE2 = 2'd1;
	localparam [1:0] STAGE1 = 2'd2;
	localparam [1:0] BOTH = 2'd3;
	function automatic [DATA_WIDTH - 1:0] sv2v_cast_DD846;
		input reg [DATA_WIDTH - 1:0] inp;
		sv2v_cast_DD846 = inp;
	endfunction
	reg [(DEPTH * DATA_WIDTH) - 1:0] mem = {DEPTH {sv2v_cast_DD846(1'sb0)}};
	reg [PW:0] wr_ext = 1'sb0;
	reg [PW:0] rd_ext = 1'sb0;
	wire [PW - 1:0] wr_p;
	wire [PW - 1:0] rd_p;
	reg empty_int = 1'b1;
	reg empty_fwft = 1'b1;
	reg full_int = 1'b0;
	reg prog_empty = 1'b1;
	reg prog_full = 1'b0;
	reg wr_en_dly = 1'b0;
	reg rd_en_dly = 1'b0;
	reg wr_only_dly = 1'b0;
	reg rd_only_dly = 1'b0;
	reg [PW - 1:0] diff_pe = 1'sb0;
	reg [1:0] curr = INVALID;
	reg [1:0] nxt;
	reg [1:0] extra = 1'sb0;
	reg regce = 1'b0;
	reg [DATA_WIDTH - 1:0] dout_i = 1'sb0;
	reg [DATA_WIDTH - 1:0] dout_pipe = 1'sb0;
	assign wr_p = wr_ext[PW - 1:0];
	assign rd_p = rd_ext[PW - 1:0];
	wire rd_req;
	wire wr_en;
	wire rd_en;
	assign rd_req = (FWFT ? (curr == BOTH ? ~empty_int & re : ~empty_int) : re);
	assign wr_en = ((we & en_i) & ~rst_q) & ~full_int;
	assign rd_en = (rd_req & en_i) & ~empty_int;
	reg regout_en;
	always @(*) begin
		if (_sv2v_0)
			;
		nxt = INVALID;
		regout_en = 1'b0;
		if (FWFT) begin
			(* full_case, parallel_case *)
			case (curr)
				INVALID: nxt = (empty_int ? INVALID : STAGE1);
				STAGE1: nxt = (empty_int ? STAGE2 : BOTH);
				STAGE2: nxt = (empty_int & re ? INVALID : (~empty_int & re ? STAGE1 : (~empty_int ? BOTH : STAGE2)));
				BOTH: nxt = (empty_int & re ? STAGE2 : BOTH);
			endcase
			regout_en = (curr == STAGE1) | ((curr == BOTH) & re);
		end
	end
	wire going_empty;
	wire leaving_empty;
	wire going_full;
	wire leaving_full;
	function automatic [PW - 1:0] sv2v_cast_D1740;
		input reg [PW - 1:0] inp;
		sv2v_cast_D1740 = inp;
	endfunction
	assign going_empty = ((wr_p == sv2v_cast_D1740(rd_p + 1'b1)) & ~wr_en) & rd_en;
	assign leaving_empty = (wr_p == rd_p) & wr_en;
	assign going_full = ((rd_p == sv2v_cast_D1740(wr_p + 1'b1)) & wr_en) & ~rd_en;
	assign leaving_full = (rd_p == wr_p) & rd_en;
	wire [PW - 1:0] diff_pf;
	function automatic signed [PW - 1:0] sv2v_cast_D1740_signed;
		input reg signed [PW - 1:0] inp;
		sv2v_cast_D1740_signed = inp;
	endfunction
	assign diff_pf = (rst_q ? {PW {1'sb0}} : (wr_p - rd_p) + (wr_en_dly ? sv2v_cast_D1740_signed(0) : sv2v_cast_D1740_signed(1)));
	wire wr_only;
	wire rd_only;
	assign wr_only = wr_en & ~rd_en;
	assign rd_only = rd_en & ~wr_en;
	wire count_up;
	wire count_down;
	assign count_up = (((nxt == STAGE1) && (curr == INVALID)) || ((curr == STAGE1) && (nxt == BOTH))) || ((curr == STAGE2) && (nxt == BOTH));
	assign count_down = ((nxt == STAGE2) && (curr == BOTH)) || ((curr == STAGE2) && (nxt == INVALID));
	always @(posedge clk) begin
		wr_en_dly <= wr_en;
		rd_en_dly <= rd_en;
		if (wr_en)
			mem[((DEPTH - 1) - wr_p) * DATA_WIDTH+:DATA_WIDTH] <= din;
		if (rst_q) begin
			wr_ext <= 1'sb0;
			rd_ext <= 1'sb0;
			empty_int <= 1'b1;
			empty_fwft <= 1'b1;
			full_int <= 1'b0;
			prog_full <= 1'b0;
			prog_empty <= 1'b1;
			wr_only_dly <= 1'b0;
			rd_only_dly <= 1'b0;
			diff_pe <= 1'sb0;
			curr <= INVALID;
			extra <= 1'sb0;
			regce <= 1'b0;
			dout_pipe <= 1'sb0;
		end
		else begin
			if (wr_en)
				wr_ext <= wr_ext + 1'b1;
			if (rd_en)
				rd_ext <= rd_ext + 1'b1;
			empty_int <= going_empty | (~leaving_empty & empty_int);
			empty_fwft <= ((curr == STAGE2) & re) | ((curr != STAGE1) & empty_fwft);
			if (going_full)
				full_int <= 1'b1;
			else if (leaving_full)
				full_int <= 1'b0;
			if (((diff_pf == sv2v_cast_D1740_signed(AF_ADJ)) && wr_en_dly) && !rd_en_dly)
				prog_full <= 1'b1;
			else if (((diff_pf == sv2v_cast_D1740_signed(AF_ADJ)) && !wr_en_dly) && rd_en_dly)
				prog_full <= 1'b0;
			if ((diff_pe == sv2v_cast_D1740_signed(AE_ADJ)) && rd_only_dly)
				prog_empty <= 1'b1;
			else if ((diff_pe == sv2v_cast_D1740_signed(AE_ADJ)) && wr_only_dly)
				prog_empty <= 1'b0;
			wr_only_dly <= wr_only;
			rd_only_dly <= rd_only;
			diff_pe <= (wr_p - rd_p) - sv2v_cast_D1740(rd_only);
			if (FWFT)
				curr <= nxt;
			if ((curr == INVALID) && (nxt == INVALID))
				extra <= 1'sb0;
			else if (count_up != count_down)
				extra <= (count_up ? extra + 1'b1 : extra - 1'b1);
			regce <= rd_en;
			if ((FWFT ? regout_en & en_i : regce))
				dout_pipe <= dout_i;
		end
		if ((!FWFT && !EMB) && rst_q)
			dout_i <= 1'sb0;
		else if (rd_en)
			dout_i <= mem[((DEPTH - 1) - rd_p) * DATA_WIDTH+:DATA_WIDTH];
	end
	wire [PW:0] words;
	function automatic [((PW + 0) >= 0 ? PW + 1 : 1 - (PW + 0)) - 1:0] sv2v_cast_49B04;
		input reg [((PW + 0) >= 0 ? PW + 1 : 1 - (PW + 0)) - 1:0] inp;
		sv2v_cast_49B04 = inp;
	endfunction
	assign words = (FWFT ? sv2v_cast_49B04((wr_ext - rd_ext) + extra) : wr_ext - rd_ext);
	wire [PW:0] pf_raw;
	assign pf_raw = (FWFT ? words >> ((PW + 1) - PERCENT_NBITS) : words >> (PW - PERCENT_NBITS));
	assign dout = (!FWFT && !EMB ? dout_i : dout_pipe);
	assign empty = (FWFT ? empty_fwft : empty_int);
	assign full = full_int;
	function automatic [DCOUNT_WIDTH - 1:0] sv2v_cast_36157;
		input reg [DCOUNT_WIDTH - 1:0] inp;
		sv2v_cast_36157 = inp;
	endfunction
	assign dcount = (USE_DCOUNT != 0 ? sv2v_cast_36157(words) : {DCOUNT_WIDTH {1'sb0}});
	function automatic signed [((PW + 0) >= 0 ? PW + 1 : 1 - (PW + 0)) - 1:0] sv2v_cast_49B04_signed;
		input reg signed [((PW + 0) >= 0 ? PW + 1 : 1 - (PW + 0)) - 1:0] inp;
		sv2v_cast_49B04_signed = inp;
	endfunction
	function automatic [PERCENT_NBITS - 1:0] sv2v_cast_F359E;
		input reg [PERCENT_NBITS - 1:0] inp;
		sv2v_cast_F359E = inp;
	endfunction
	assign percent_full = (USE_PERCENT_FULL_PORT == 0 ? {PERCENT_NBITS {1'sb0}} : (full_int || (pf_raw >= sv2v_cast_49B04_signed(1 << PERCENT_NBITS)) ? {PERCENT_NBITS {1'sb1}} : sv2v_cast_F359E(pf_raw)));
	assign ae = (USE_ALMOST_EMPTY != 0 ? prog_empty : 1'b0);
	assign af = (USE_ALMOST_FULL != 0 ? prog_full : 1'b0);
	reg [1:0] por = 2'b11;
	reg [2:0] wr_rst = 1'sb0;
	reg busy_i = 1'b0;
	reg busy_dly = 1'b0;
	wire busy;
	always @(posedge clk) begin
		por <= {por[0], 1'b0};
		wr_rst <= (por[1] | rst_i ? 3'b111 : {wr_rst[1:0], 1'b0});
		busy_dly <= busy_i;
		busy_i <= (por[1] | rst_i ? 1'b1 : wr_rst[1]);
	end
	assign busy = busy_i | busy_dly;
	assign rd_rst_busy = (USE_RD_RST_BUSY != 0 ? busy : 1'b0);
	assign wr_rst_busy = (USE_WR_RST_BUSY != 0 ? busy : 1'b0);
	initial _sv2v_0 = 0;
endmodule
module inverter (
	clk,
	en,
	din,
	dout
);
	parameter signed [31:0] NBITS = 8;
	parameter signed [31:0] LATENCY = 1;
	parameter signed [31:0] USE_ENABLE = 0;
	input wire clk;
	input wire en;
	input wire [NBITS - 1:0] din;
	output wire [NBITS - 1:0] dout;
	wire [NBITS - 1:0] result;
	assign result = ~din;
	function automatic [NBITS - 1:0] sv2v_cast_C89A2;
		input reg [NBITS - 1:0] inp;
		sv2v_cast_C89A2 = inp;
	endfunction
	generate
		if (LATENCY == 0) begin : GEN_COMB
			assign dout = result;
		end
		else begin : GEN_PIPE
			reg [(LATENCY * NBITS) - 1:0] shift_reg = {LATENCY {sv2v_cast_C89A2(1'sb0)}};
			always @(posedge clk)
				if ((USE_ENABLE == 0) || en) begin
					shift_reg[(LATENCY - 1) * NBITS+:NBITS] <= result;
					begin : sv2v_autoblock_1
						reg signed [31:0] k;
						for (k = 1; k < LATENCY; k = k + 1)
							shift_reg[((LATENCY - 1) - k) * NBITS+:NBITS] <= shift_reg[((LATENCY - 1) - (k - 1)) * NBITS+:NBITS];
					end
				end
			assign dout = shift_reg[((LATENCY - 1) - (LATENCY - 1)) * NBITS+:NBITS];
		end
	endgenerate
endmodule
module logical (
	clk,
	en,
	din,
	dout
);
	reg _sv2v_0;
	parameter signed [31:0] NBITS = 8;
	parameter signed [31:0] NINPUTS = 2;
	parameter signed [31:0] LATENCY = 1;
	parameter signed [31:0] FUNC = 0;
	parameter signed [31:0] USE_ENABLE = 0;
	input wire clk;
	input wire en;
	input wire [(NINPUTS * NBITS) - 1:0] din;
	output wire [NBITS - 1:0] dout;
	reg [NBITS - 1:0] acc;
	reg [NBITS - 1:0] result;
	always @(*) begin
		if (_sv2v_0)
			;
		acc = din[(NINPUTS - 1) * NBITS+:NBITS];
		begin : sv2v_autoblock_1
			reg signed [31:0] i;
			for (i = 1; i < NINPUTS; i = i + 1)
				if ((FUNC == 0) || (FUNC == 1))
					acc = acc & din[((NINPUTS - 1) - i) * NBITS+:NBITS];
				else if ((FUNC == 2) || (FUNC == 3))
					acc = acc | din[((NINPUTS - 1) - i) * NBITS+:NBITS];
				else
					acc = acc ^ din[((NINPUTS - 1) - i) * NBITS+:NBITS];
		end
		result = (((FUNC == 1) || (FUNC == 3)) || (FUNC == 5) ? ~acc : acc);
	end
	function automatic [NBITS - 1:0] sv2v_cast_C89A2;
		input reg [NBITS - 1:0] inp;
		sv2v_cast_C89A2 = inp;
	endfunction
	generate
		if (LATENCY == 0) begin : GEN_COMB
			assign dout = result;
		end
		else begin : GEN_PIPE
			reg [(LATENCY * NBITS) - 1:0] shift_reg = {LATENCY {sv2v_cast_C89A2(1'sb0)}};
			always @(posedge clk)
				if ((USE_ENABLE == 0) || en) begin
					shift_reg[(LATENCY - 1) * NBITS+:NBITS] <= result;
					begin : sv2v_autoblock_2
						reg signed [31:0] k;
						for (k = 1; k < LATENCY; k = k + 1)
							shift_reg[((LATENCY - 1) - k) * NBITS+:NBITS] <= shift_reg[((LATENCY - 1) - (k - 1)) * NBITS+:NBITS];
					end
				end
			assign dout = shift_reg[((LATENCY - 1) - (LATENCY - 1)) * NBITS+:NBITS];
		end
	endgenerate
	initial _sv2v_0 = 0;
endmodule
module multiplexer (
	clk,
	en,
	din,
	sel,
	dout
);
	reg _sv2v_0;
	parameter signed [31:0] NBITS = 8;
	parameter signed [31:0] NINPUTS = 2;
	parameter signed [31:0] LATENCY = 1;
	parameter signed [31:0] USE_ENABLE = 0;
	input wire clk;
	input wire en;
	input wire [(NINPUTS * NBITS) - 1:0] din;
	input wire [$clog2(NINPUTS) - 1:0] sel;
	output wire [NBITS - 1:0] dout;
	reg [NBITS - 1:0] result;
	always @(*) begin
		if (_sv2v_0)
			;
		result = din[((NINPUTS - 1) - sel) * NBITS+:NBITS];
	end
	function automatic [NBITS - 1:0] sv2v_cast_C89A2;
		input reg [NBITS - 1:0] inp;
		sv2v_cast_C89A2 = inp;
	endfunction
	generate
		if (LATENCY == 0) begin : GEN_COMB
			assign dout = result;
		end
		else begin : GEN_PIPE
			reg [(LATENCY * NBITS) - 1:0] shift_reg = {LATENCY {sv2v_cast_C89A2(1'sb0)}};
			always @(posedge clk)
				if ((USE_ENABLE == 0) || en) begin
					shift_reg[(LATENCY - 1) * NBITS+:NBITS] <= result;
					begin : sv2v_autoblock_1
						reg signed [31:0] k;
						for (k = 1; k < LATENCY; k = k + 1)
							shift_reg[((LATENCY - 1) - k) * NBITS+:NBITS] <= shift_reg[((LATENCY - 1) - (k - 1)) * NBITS+:NBITS];
					end
				end
			assign dout = shift_reg[((LATENCY - 1) - (LATENCY - 1)) * NBITS+:NBITS];
		end
	endgenerate
	initial _sv2v_0 = 0;
endmodule
module register (
	clk,
	rst,
	en,
	d,
	q
);
	parameter BITWIDTH = 1;
	parameter USE_RST = 0;
	parameter USE_ENABLE = 0;
	parameter INIT_VAL = 0;
	input clk;
	input rst;
	input en;
	input [BITWIDTH - 1:0] d;
	function automatic signed [BITWIDTH - 1:0] sv2v_cast_889E4_signed;
		input reg signed [BITWIDTH - 1:0] inp;
		sv2v_cast_889E4_signed = inp;
	endfunction
	output reg [BITWIDTH - 1:0] q = sv2v_cast_889E4_signed(INIT_VAL);
	generate
		if (USE_RST && USE_ENABLE) begin : genblk1
			always @(posedge clk)
				if (rst)
					q <= sv2v_cast_889E4_signed(INIT_VAL);
				else if (en)
					q <= d;
		end
		else if (USE_RST && !USE_ENABLE) begin : genblk1
			always @(posedge clk)
				if (rst)
					q <= sv2v_cast_889E4_signed(INIT_VAL);
				else
					q <= d;
		end
		else if (!USE_RST && USE_ENABLE) begin : genblk1
			always @(posedge clk)
				if (en)
					q <= d;
		end
		else begin : genblk1
			always @(posedge clk) q <= d;
		end
	endgenerate
endmodule
module relational (
	clk,
	en,
	a,
	b,
	out
);
	reg _sv2v_0;
	parameter signed [31:0] NBITS = 8;
	parameter signed [31:0] COMP = 0;
	parameter signed [31:0] SIGNED = 0;
	parameter signed [31:0] LATENCY = 1;
	parameter signed [31:0] USE_ENABLE = 0;
	input wire clk;
	input wire en;
	input wire [NBITS - 1:0] a;
	input wire [NBITS - 1:0] b;
	output wire out;
	initial begin
		if ((COMP < 0) || (COMP > 5)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/BasicModules/relational.sv:71:13 - relational.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: Invalid COMP = %0d. (0=eq,1=ne,2=lt,3=gt,4=le,5=ge)", COMP);
			$finish(1);
		end
		if ((SIGNED != 0) && (SIGNED != 1)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/BasicModules/relational.sv:73:13 - relational.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: Invalid SIGNED = %0d. (0=unsigned, 1=signed)", SIGNED);
			$finish(1);
		end
	end
	reg result;
	wire signed [NBITS:0] a_x;
	wire signed [NBITS:0] b_x;
	assign a_x = {(SIGNED != 0) & a[NBITS - 1], a};
	assign b_x = {(SIGNED != 0) & b[NBITS - 1], b};
	always @(*) begin
		if (_sv2v_0)
			;
		case (COMP)
			0: result = a_x == b_x;
			1: result = a_x != b_x;
			2: result = a_x < b_x;
			3: result = a_x > b_x;
			4: result = a_x <= b_x;
			5: result = a_x >= b_x;
			default: result = 1'b0;
		endcase
	end
	generate
		if (LATENCY == 0) begin : GEN_COMB
			assign out = result;
		end
		else begin : GEN_PIPE
			reg [0:LATENCY - 1] shift_reg = {LATENCY {1'b0}};
			always @(posedge clk)
				if ((USE_ENABLE == 0) || en) begin
					shift_reg[0] <= result;
					begin : sv2v_autoblock_1
						reg signed [31:0] k;
						for (k = 1; k < LATENCY; k = k + 1)
							shift_reg[k] <= shift_reg[k - 1];
					end
				end
			assign out = shift_reg[LATENCY - 1];
		end
	endgenerate
	initial _sv2v_0 = 0;
endmodule
module slice (
	din,
	dout
);
	parameter NBITS = 8;
	parameter START_BIT = 0;
	parameter WIDTH = 1;
	input [NBITS - 1:0] din;
	output wire [WIDTH - 1:0] dout;
	assign dout = din[(START_BIT + WIDTH) - 1:START_BIT];
endmodule
module adder_subtractor (
	clk,
	a,
	b,
	misci,
	en,
	dout,
	misco,
	dvalid
);
	parameter signed [31:0] N_BITS_A = 8;
	parameter signed [31:0] BIN_PT_A = 4;
	parameter signed [31:0] TYPE_A = 1;
	parameter signed [31:0] N_BITS_B = 8;
	parameter signed [31:0] BIN_PT_B = 4;
	parameter signed [31:0] TYPE_B = 1;
	parameter signed [31:0] N_BITS_OUT = 9;
	parameter signed [31:0] BIN_PT_OUT = 4;
	parameter signed [31:0] TYPE_OUT = 1;
	parameter signed [31:0] OPMODE = 0;
	parameter signed [31:0] QUANTIZATION = 0;
	parameter signed [31:0] OVERFLOW = 0;
	parameter signed [31:0] CSP_LATENCY = 1;
	parameter signed [31:0] ASYNC = 0;
	parameter signed [31:0] MISC = 0;
	parameter signed [31:0] MISC_WIDTH = 1;
	input wire clk;
	input wire [N_BITS_A - 1:0] a;
	input wire [N_BITS_B - 1:0] b;
	input wire [MISC_WIDTH - 1:0] misci;
	input wire en;
	output wire [N_BITS_OUT - 1:0] dout;
	output wire [MISC_WIDTH - 1:0] misco;
	output wire dvalid;
	localparam signed [31:0] INT_A = N_BITS_A - BIN_PT_A;
	localparam signed [31:0] INT_B = N_BITS_B - BIN_PT_B;
	localparam signed [31:0] BIN_PT_FULL = (BIN_PT_A > BIN_PT_B ? BIN_PT_A : BIN_PT_B);
	localparam signed [31:0] INT_FULL = (INT_A > INT_B ? INT_A : INT_B) + 2;
	localparam signed [31:0] N_BITS_FULL = INT_FULL + BIN_PT_FULL;
	wire signed [N_BITS_FULL - 1:0] a_full;
	wire signed [N_BITS_FULL - 1:0] b_full;
	wire signed [N_BITS_FULL - 1:0] full;
	localparam signed [31:0] sv2v_pd_u_align_a_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_align_a_MISC_WIDTH - 1:0] sv2v_pd_u_align_a_misci = 1'sb0;
	convert #(
		.N_BITS_IN(N_BITS_A),
		.BIN_PT_IN(BIN_PT_A),
		.TYPE_IN(TYPE_A),
		.N_BITS_OUT(N_BITS_FULL),
		.BIN_PT_OUT(BIN_PT_FULL),
		.TYPE_OUT(1),
		.QUANTIZATION(0),
		.OVERFLOW(0),
		.CSP_LATENCY(0)
	) u_align_a(
		.misci(sv2v_pd_u_align_a_misci),
		.clk(clk),
		.din(a),
		.dout(a_full),
		.overflow(),
		.misco()
	);
	localparam signed [31:0] sv2v_pd_u_align_b_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_align_b_MISC_WIDTH - 1:0] sv2v_pd_u_align_b_misci = 1'sb0;
	convert #(
		.N_BITS_IN(N_BITS_B),
		.BIN_PT_IN(BIN_PT_B),
		.TYPE_IN(TYPE_B),
		.N_BITS_OUT(N_BITS_FULL),
		.BIN_PT_OUT(BIN_PT_FULL),
		.TYPE_OUT(1),
		.QUANTIZATION(0),
		.OVERFLOW(0),
		.CSP_LATENCY(0)
	) u_align_b(
		.misci(sv2v_pd_u_align_b_misci),
		.clk(clk),
		.din(b),
		.dout(b_full),
		.overflow(),
		.misco()
	);
	generate
		if (OPMODE == 0) begin : GEN_ADD
			assign full = a_full + b_full;
		end
		else begin : GEN_SUB
			assign full = a_full - b_full;
		end
	endgenerate
	wire [N_BITS_OUT - 1:0] q;
	localparam signed [31:0] sv2v_pd_u_convert_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_convert_MISC_WIDTH - 1:0] sv2v_pd_u_convert_misci = 1'sb0;
	convert #(
		.N_BITS_IN(N_BITS_FULL),
		.BIN_PT_IN(BIN_PT_FULL),
		.TYPE_IN(1),
		.N_BITS_OUT(N_BITS_OUT),
		.BIN_PT_OUT(BIN_PT_OUT),
		.TYPE_OUT(TYPE_OUT),
		.QUANTIZATION(QUANTIZATION),
		.OVERFLOW(OVERFLOW),
		.CSP_LATENCY((ASYNC != 0 ? 0 : CSP_LATENCY))
	) u_convert(
		.misci(sv2v_pd_u_convert_misci),
		.clk(clk),
		.din(full),
		.dout(q),
		.overflow(),
		.misco()
	);
	generate
		if (ASYNC != 0) begin : GEN_ASYNC
			localparam [0:0] sv2v_pd_u_stall_rst = 1'b0;
			delay #(
				.LATENCY(CSP_LATENCY),
				.BITWIDTH(N_BITS_OUT),
				.USE_ENABLE(1)
			) u_stall(
				.rst(sv2v_pd_u_stall_rst),
				.clk(clk),
				.din(q),
				.en(en),
				.dout(dout)
			);
			localparam [0:0] sv2v_pd_u_dvalid_rst = 1'b0;
			localparam [0:0] sv2v_pd_u_dvalid_en = 1'b1;
			delay #(
				.LATENCY(CSP_LATENCY),
				.BITWIDTH(1)
			) u_dvalid(
				.rst(sv2v_pd_u_dvalid_rst),
				.en(sv2v_pd_u_dvalid_en),
				.clk(clk),
				.din(en),
				.dout(dvalid)
			);
		end
		else begin : GEN_SYNC
			assign dout = q;
			assign dvalid = 1'b0;
		end
		if (MISC != 0) begin : GEN_MISC
			localparam [0:0] sv2v_pd_u_misc_rst = 1'b0;
			localparam [0:0] sv2v_pd_u_misc_en = 1'b1;
			delay #(
				.LATENCY(CSP_LATENCY),
				.BITWIDTH(MISC_WIDTH)
			) u_misc(
				.rst(sv2v_pd_u_misc_rst),
				.en(sv2v_pd_u_misc_en),
				.clk(clk),
				.din(misci),
				.dout(misco)
			);
		end
		else begin : GEN_NO_MISC
			assign misco = 1'sb0;
		end
	endgenerate
endmodule
module convert (
	clk,
	din,
	misci,
	dout,
	overflow,
	misco
);
	reg _sv2v_0;
	parameter signed [31:0] N_BITS_IN = 16;
	parameter signed [31:0] BIN_PT_IN = 8;
	parameter signed [31:0] TYPE_IN = 1;
	parameter signed [31:0] N_BITS_OUT = 8;
	parameter signed [31:0] BIN_PT_OUT = 4;
	parameter signed [31:0] TYPE_OUT = 1;
	parameter signed [31:0] QUANTIZATION = 0;
	parameter signed [31:0] OVERFLOW = 0;
	parameter signed [31:0] CSP_LATENCY = 0;
	parameter signed [31:0] OF = 0;
	parameter signed [31:0] MISC = 0;
	parameter signed [31:0] MISC_WIDTH = 1;
	input wire clk;
	input wire [N_BITS_IN - 1:0] din;
	input wire [MISC_WIDTH - 1:0] misci;
	output wire [N_BITS_OUT - 1:0] dout;
	output wire overflow;
	output wire [MISC_WIDTH - 1:0] misco;
	localparam signed [31:0] SHIFT = BIN_PT_IN - BIN_PT_OUT;
	localparam signed [31:0] LSH = (SHIFT < 0 ? -SHIFT : 0);
	localparam signed [31:0] RSH = (SHIFT > 0 ? SHIFT : 0);
	localparam signed [31:0] W0 = ((N_BITS_IN + LSH) > N_BITS_OUT ? N_BITS_IN + LSH : N_BITS_OUT);
	localparam signed [31:0] W1 = (W0 > RSH ? W0 : RSH);
	localparam signed [31:0] W = W1 + 3;
	localparam signed [W - 1:0] ONE = 1;
	localparam signed [W - 1:0] MAXV = (TYPE_OUT != 0 ? (ONE <<< (N_BITS_OUT - 1)) - ONE : (ONE <<< N_BITS_OUT) - ONE);
	localparam signed [W - 1:0] MINV = (TYPE_OUT != 0 ? -(ONE <<< (N_BITS_OUT - 1)) : {W {1'sb0}});
	wire signed [W - 1:0] x_ext;
	wire signed [W - 1:0] aligned;
	wire signed [W - 1:0] rnd;
	wire signed [W - 1:0] sum;
	wire signed [W - 1:0] q;
	reg [N_BITS_OUT - 1:0] result;
	generate
		if (TYPE_IN != 0) begin : GEN_SEXT
			assign x_ext = {{W - N_BITS_IN {din[N_BITS_IN - 1]}}, din};
		end
		else begin : GEN_ZEXT
			assign x_ext = {{W - N_BITS_IN {1'b0}}, din};
		end
	endgenerate
	assign aligned = x_ext <<< LSH;
	generate
		if ((RSH == 0) || (QUANTIZATION == 0)) begin : GEN_TRUNC
			assign rnd = 1'sb0;
		end
		else if (QUANTIZATION == 1) begin : GEN_ROUND_INF
			assign rnd = (ONE <<< (RSH - 1)) - (aligned[W - 1] ? ONE : {W {1'sb0}});
		end
		else begin : GEN_ROUND_EVEN
			assign rnd = ((ONE <<< (RSH - 1)) - ONE) + (aligned[RSH] ? ONE : {W {1'sb0}});
		end
	endgenerate
	assign sum = aligned + rnd;
	assign q = sum >>> RSH;
	generate
		if (OVERFLOW == 1) begin : GEN_SAT
			always @(*) begin
				if (_sv2v_0)
					;
				if (q > MAXV)
					result = MAXV[N_BITS_OUT - 1:0];
				else if (q < MINV)
					result = MINV[N_BITS_OUT - 1:0];
				else
					result = q[N_BITS_OUT - 1:0];
			end
		end
		else begin : GEN_WRAP
			wire [N_BITS_OUT:1] sv2v_tmp_ED110;
			assign sv2v_tmp_ED110 = q[N_BITS_OUT - 1:0];
			always @(*) result = sv2v_tmp_ED110;
		end
		if (CSP_LATENCY == 0) begin : GEN_COMB
			assign dout = result;
		end
		else begin : GEN_PIPE
			wire [N_BITS_OUT - 1:0] stage [0:CSP_LATENCY];
			assign stage[0] = result;
			genvar _gv_i_1;
			for (_gv_i_1 = 0; _gv_i_1 < CSP_LATENCY; _gv_i_1 = _gv_i_1 + 1) begin : GEN_STAGE
				localparam i = _gv_i_1;
				register #(
					.BITWIDTH(N_BITS_OUT),
					.USE_RST(0),
					.USE_ENABLE(0),
					.INIT_VAL(0)
				) u_register(
					.clk(clk),
					.rst(1'b0),
					.en(1'b1),
					.d(stage[i]),
					.q(stage[i + 1])
				);
			end
			assign dout = stage[CSP_LATENCY];
		end
	endgenerate
	localparam signed [31:0] WB_LOST = (N_BITS_IN - BIN_PT_IN) - (N_BITS_OUT - BIN_PT_OUT);
	localparam signed [31:0] N_TOP = ((WB_LOST + 1) > N_BITS_IN ? N_BITS_IN : WB_LOST + 1);
	generate
		if ((OF != 0) && (WB_LOST > 0)) begin : GEN_OF
			wire [N_TOP - 1:0] top;
			assign top = din[N_BITS_IN - 1-:N_TOP];
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(CSP_LATENCY)
			) u_of_dly(
				.clk(clk),
				.din(!(&top || !(|top))),
				.dout(overflow)
			);
		end
		else begin : GEN_NO_OF
			assign overflow = 1'b0;
		end
		if (MISC != 0) begin : GEN_MISC
			localparam [0:0] sv2v_pd_u_misc_rst = 1'b0;
			localparam [0:0] sv2v_pd_u_misc_en = 1'b1;
			delay #(
				.LATENCY(CSP_LATENCY),
				.BITWIDTH(MISC_WIDTH)
			) u_misc(
				.rst(sv2v_pd_u_misc_rst),
				.en(sv2v_pd_u_misc_en),
				.clk(clk),
				.din(misci),
				.dout(misco)
			);
		end
		else begin : GEN_NO_MISC
			assign misco = 1'sb0;
		end
	endgenerate
	initial _sv2v_0 = 0;
endmodule
module multiplier (
	clk,
	a,
	b,
	misci,
	dout,
	misco
);
	parameter signed [31:0] N_BITS_A = 8;
	parameter signed [31:0] BIN_PT_A = 7;
	parameter signed [31:0] TYPE_A = 1;
	parameter signed [31:0] N_BITS_B = 8;
	parameter signed [31:0] BIN_PT_B = 7;
	parameter signed [31:0] TYPE_B = 1;
	parameter signed [31:0] N_BITS_OUT = 16;
	parameter signed [31:0] BIN_PT_OUT = 14;
	parameter signed [31:0] TYPE_OUT = 1;
	parameter signed [31:0] QUANTIZATION = 0;
	parameter signed [31:0] OVERFLOW = 0;
	parameter signed [31:0] MULT_LATENCY = 1;
	parameter signed [31:0] MISC = 0;
	parameter signed [31:0] MISC_WIDTH = 1;
	input wire clk;
	input wire [N_BITS_A - 1:0] a;
	input wire [N_BITS_B - 1:0] b;
	input wire [MISC_WIDTH - 1:0] misci;
	output wire [N_BITS_OUT - 1:0] dout;
	output wire [MISC_WIDTH - 1:0] misco;
	localparam signed [31:0] N_BITS_FULL = (N_BITS_A + N_BITS_B) + 2;
	localparam signed [31:0] BIN_PT_FULL = BIN_PT_A + BIN_PT_B;
	wire signed [N_BITS_A:0] a_s;
	wire signed [N_BITS_B:0] b_s;
	wire signed [N_BITS_FULL - 1:0] full;
	assign a_s = {(TYPE_A != 0 ? a[N_BITS_A - 1] : 1'b0), a};
	assign b_s = {(TYPE_B != 0 ? b[N_BITS_B - 1] : 1'b0), b};
	function automatic signed [N_BITS_FULL - 1:0] sv2v_cast_17A5F_signed;
		input reg signed [N_BITS_FULL - 1:0] inp;
		sv2v_cast_17A5F_signed = inp;
	endfunction
	assign full = sv2v_cast_17A5F_signed(a_s) * sv2v_cast_17A5F_signed(b_s);
	localparam signed [31:0] sv2v_pd_u_convert_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_convert_MISC_WIDTH - 1:0] sv2v_pd_u_convert_misci = 1'sb0;
	convert #(
		.N_BITS_IN(N_BITS_FULL),
		.BIN_PT_IN(BIN_PT_FULL),
		.TYPE_IN(1),
		.N_BITS_OUT(N_BITS_OUT),
		.BIN_PT_OUT(BIN_PT_OUT),
		.TYPE_OUT(TYPE_OUT),
		.QUANTIZATION(QUANTIZATION),
		.OVERFLOW(OVERFLOW),
		.CSP_LATENCY(MULT_LATENCY)
	) u_convert(
		.misci(sv2v_pd_u_convert_misci),
		.clk(clk),
		.din(full),
		.dout(dout),
		.overflow(),
		.misco()
	);
	generate
		if (MISC != 0) begin : GEN_MISC
			localparam [0:0] sv2v_pd_u_misc_rst = 1'b0;
			localparam [0:0] sv2v_pd_u_misc_en = 1'b1;
			delay #(
				.LATENCY(MULT_LATENCY),
				.BITWIDTH(MISC_WIDTH)
			) u_misc(
				.rst(sv2v_pd_u_misc_rst),
				.en(sv2v_pd_u_misc_en),
				.clk(clk),
				.din(misci),
				.dout(misco)
			);
		end
		else begin : GEN_NO_MISC
			assign misco = 1'sb0;
		end
	endgenerate
endmodule
module negate (
	clk,
	din,
	misci,
	dout,
	misco
);
	parameter signed [31:0] N_BITS_IN = 8;
	parameter signed [31:0] BIN_PT_IN = 4;
	parameter signed [31:0] TYPE_IN = 1;
	parameter signed [31:0] N_BITS_OUT = 8;
	parameter signed [31:0] BIN_PT_OUT = 4;
	parameter signed [31:0] TYPE_OUT = 1;
	parameter signed [31:0] QUANTIZATION = 0;
	parameter signed [31:0] OVERFLOW = 0;
	parameter signed [31:0] CSP_LATENCY = 1;
	parameter signed [31:0] MISC = 0;
	parameter signed [31:0] MISC_WIDTH = 1;
	input wire clk;
	input wire [N_BITS_IN - 1:0] din;
	input wire [MISC_WIDTH - 1:0] misci;
	output wire [N_BITS_OUT - 1:0] dout;
	output wire [MISC_WIDTH - 1:0] misco;
	localparam signed [31:0] N_BITS_FULL = N_BITS_IN + 1;
	wire signed [N_BITS_FULL - 1:0] din_s;
	wire signed [N_BITS_FULL - 1:0] neg;
	assign din_s = {(TYPE_IN != 0 ? din[N_BITS_IN - 1] : 1'b0), din};
	assign neg = -din_s;
	localparam signed [31:0] sv2v_pd_u_convert_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_convert_MISC_WIDTH - 1:0] sv2v_pd_u_convert_misci = 1'sb0;
	convert #(
		.N_BITS_IN(N_BITS_FULL),
		.BIN_PT_IN(BIN_PT_IN),
		.TYPE_IN(1),
		.N_BITS_OUT(N_BITS_OUT),
		.BIN_PT_OUT(BIN_PT_OUT),
		.TYPE_OUT(TYPE_OUT),
		.QUANTIZATION(QUANTIZATION),
		.OVERFLOW(OVERFLOW),
		.CSP_LATENCY(CSP_LATENCY)
	) u_convert(
		.misci(sv2v_pd_u_convert_misci),
		.clk(clk),
		.din(neg),
		.dout(dout),
		.overflow(),
		.misco()
	);
	generate
		if (MISC != 0) begin : GEN_MISC
			localparam [0:0] sv2v_pd_u_misc_rst = 1'b0;
			localparam [0:0] sv2v_pd_u_misc_en = 1'b1;
			delay #(
				.LATENCY(CSP_LATENCY),
				.BITWIDTH(MISC_WIDTH)
			) u_misc(
				.rst(sv2v_pd_u_misc_rst),
				.en(sv2v_pd_u_misc_en),
				.clk(clk),
				.din(misci),
				.dout(misco)
			);
		end
		else begin : GEN_NO_MISC
			assign misco = 1'sb0;
		end
	endgenerate
endmodule
module scale (
	clk,
	din,
	misci,
	dout,
	misco
);
	parameter signed [31:0] N_BITS_IN = 16;
	parameter signed [31:0] BIN_PT_IN = 8;
	parameter signed [31:0] TYPE_IN = 1;
	parameter signed [31:0] SCALE_FACTOR = -1;
	parameter signed [31:0] N_BITS_OUT = 16;
	parameter signed [31:0] BIN_PT_OUT = 8;
	parameter signed [31:0] TYPE_OUT = 1;
	parameter signed [31:0] QUANTIZATION = 0;
	parameter signed [31:0] OVERFLOW = 0;
	parameter signed [31:0] LATENCY = 1;
	parameter signed [31:0] MISC = 0;
	parameter signed [31:0] MISC_WIDTH = 1;
	input wire clk;
	input wire [N_BITS_IN - 1:0] din;
	input wire [MISC_WIDTH - 1:0] misci;
	output wire [N_BITS_OUT - 1:0] dout;
	output wire [MISC_WIDTH - 1:0] misco;
	localparam signed [31:0] sv2v_pd_u_convert_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_convert_MISC_WIDTH - 1:0] sv2v_pd_u_convert_misci = 1'sb0;
	convert #(
		.N_BITS_IN(N_BITS_IN),
		.BIN_PT_IN(BIN_PT_IN - SCALE_FACTOR),
		.TYPE_IN(TYPE_IN),
		.N_BITS_OUT(N_BITS_OUT),
		.BIN_PT_OUT(BIN_PT_OUT),
		.TYPE_OUT(TYPE_OUT),
		.QUANTIZATION(QUANTIZATION),
		.OVERFLOW(OVERFLOW),
		.CSP_LATENCY(LATENCY)
	) u_convert(
		.misci(sv2v_pd_u_convert_misci),
		.clk(clk),
		.din(din),
		.dout(dout),
		.overflow(),
		.misco()
	);
	generate
		if (MISC != 0) begin : GEN_MISC
			localparam [0:0] sv2v_pd_u_misc_rst = 1'b0;
			localparam [0:0] sv2v_pd_u_misc_en = 1'b1;
			delay #(
				.LATENCY(0),
				.BITWIDTH(MISC_WIDTH)
			) u_misc(
				.rst(sv2v_pd_u_misc_rst),
				.en(sv2v_pd_u_misc_en),
				.clk(clk),
				.din(misci),
				.dout(misco)
			);
		end
		else begin : GEN_NO_MISC
			assign misco = 1'sb0;
		end
	endgenerate
endmodule
module cmac_acc (
	clk,
	rst,
	din,
	acc_in,
	valid_in,
	acc_out,
	valid_out
);
	parameter signed [31:0] N_BITS = 16;
	input wire clk;
	input wire rst;
	input wire [N_BITS - 1:0] din;
	input wire [N_BITS - 1:0] acc_in;
	input wire valid_in;
	output wire [N_BITS - 1:0] acc_out;
	output wire valid_out;
	wire [N_BITS - 1:0] q;
	wire [N_BITS - 1:0] q_next;
	assign q_next = (rst ? din : q + din);
	register #(
		.BITWIDTH(N_BITS),
		.USE_RST(0),
		.USE_ENABLE(0),
		.INIT_VAL(0)
	) u_acc(
		.clk(clk),
		.rst(1'b0),
		.en(1'b1),
		.d(q_next),
		.q(q)
	);
	wire [(2 * N_BITS) - 1:0] dmux_in;
	assign dmux_in[N_BITS+:N_BITS] = acc_in;
	assign dmux_in[0+:N_BITS] = q;
	localparam reg sv2v_pd_u_mux_data_en = 1'b1;
	multiplexer #(
		.NBITS(N_BITS),
		.NINPUTS(2),
		.LATENCY(2)
	) u_mux_data(
		.en(sv2v_pd_u_mux_data_en),
		.clk(clk),
		.din(dmux_in),
		.sel(rst),
		.dout(acc_out)
	);
	wire [1:0] vmux_in;
	wire [0:0] vmux_out;
	assign vmux_in[1+:1] = valid_in;
	assign vmux_in[0+:1] = 1'b1;
	localparam reg sv2v_pd_u_mux_valid_en = 1'b1;
	multiplexer #(
		.NBITS(1),
		.NINPUTS(2),
		.LATENCY(2)
	) u_mux_valid(
		.en(sv2v_pd_u_mux_valid_en),
		.clk(clk),
		.din(vmux_in),
		.sel(rst),
		.dout(vmux_out)
	);
	assign valid_out = vmux_out[0];
endmodule
module read_ctrl (
	clk,
	start,
	read_addr,
	enable
);
	parameter signed [31:0] DEL = 2;
	parameter signed [31:0] CNT = 288;
	parameter signed [31:0] DEL_BITS = 2;
	parameter signed [31:0] RD_BITS = 9;
	input wire clk;
	input wire start;
	output wire [RD_BITS - 1:0] read_addr;
	output wire enable;
	wire [DEL_BITS - 1:0] dly;
	wire [DEL_BITS - 1:0] del_c;
	wire [RD_BITS - 1:0] cnt_c;
	wire pace;
	wire at_end;
	wire done;
	wire dly_rst;
	constant #(
		.NBITS(DEL_BITS),
		.VAL(DEL)
	) u_del(.out(del_c));
	constant #(
		.NBITS(RD_BITS),
		.VAL(CNT)
	) u_cnt_c(.out(cnt_c));
	localparam reg sv2v_pd_u_pace_en = 1'b1;
	relational #(
		.NBITS(DEL_BITS),
		.COMP(4),
		.LATENCY(0),
		.SIGNED(0)
	) u_pace(
		.en(sv2v_pd_u_pace_en),
		.clk(clk),
		.a(del_c),
		.b(dly),
		.out(pace)
	);
	assign dly_rst = start | pace;
	localparam [0:0] sv2v_pd_u_dly_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_dly_NBITS = DEL_BITS;
	localparam [sv2v_pd_u_dly_NBITS - 1:0] sv2v_pd_u_dly_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_dly_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(DEL_BITS),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(0),
		.RST_VAL(0)
	) u_dly(
		.load(sv2v_pd_u_dly_load),
		.din(sv2v_pd_u_dly_din),
		.up(sv2v_pd_u_dly_up),
		.clk(clk),
		.rst(dly_rst),
		.enable(1'b1),
		.dout(dly)
	);
	assign enable = pace & ~done;
	localparam [0:0] sv2v_pd_u_rd_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_rd_NBITS = RD_BITS;
	localparam [sv2v_pd_u_rd_NBITS - 1:0] sv2v_pd_u_rd_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_rd_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(RD_BITS),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(1),
		.RST_VAL(0)
	) u_rd(
		.load(sv2v_pd_u_rd_load),
		.din(sv2v_pd_u_rd_din),
		.up(sv2v_pd_u_rd_up),
		.clk(clk),
		.rst(start),
		.enable(enable),
		.dout(read_addr)
	);
	localparam reg sv2v_pd_u_at_end_en = 1'b1;
	relational #(
		.NBITS(RD_BITS),
		.COMP(4),
		.LATENCY(0),
		.SIGNED(0)
	) u_at_end(
		.en(sv2v_pd_u_at_end_en),
		.clk(clk),
		.a(cnt_c),
		.b(read_addr),
		.out(at_end)
	);
	register #(
		.BITWIDTH(1),
		.USE_RST(1),
		.USE_ENABLE(1),
		.INIT_VAL(0)
	) u_done(
		.clk(clk),
		.rst(start),
		.en(at_end),
		.d(at_end),
		.q(done)
	);
endmodule
module write_ctrl (
	clk,
	sync,
	data_in,
	xeng_valid,
	window_valid,
	start_readout,
	write_addr,
	data_out,
	enable
);
	parameter signed [31:0] NUM_ANTS = 8;
	parameter signed [31:0] ACC_LEN = 128;
	parameter signed [31:0] W = 16;
	parameter signed [31:0] T = (NUM_ANTS / 2) + 1;
	parameter signed [31:0] NV = NUM_ANTS * T;
	parameter signed [31:0] E = (NUM_ANTS * (NUM_ANTS + 1)) / 2;
	parameter signed [31:0] PIVOT = ((NUM_ANTS / 2) * T) + ((T * NUM_ANTS) / 4);
	parameter signed [31:0] WA_BITS = $clog2(E);
	parameter signed [31:0] K_START = ((3 * NV) + 3) / 4;
	parameter signed [31:0] PULSE_LEN = ((NUM_ANTS + 1) / 2) * ACC_LEN;
	input wire clk;
	input wire sync;
	input wire [(8 * W) - 1:0] data_in;
	input wire xeng_valid;
	input wire window_valid;
	output wire start_readout;
	output wire [WA_BITS - 1:0] write_addr;
	output wire [(8 * W) - 1:0] data_out;
	output wire enable;
	localparam signed [31:0] TAPS_BITS = $clog2(T + 1);
	localparam signed [31:0] ANT_BITS = $clog2(NUM_ANTS);
	localparam signed [31:0] VI_BITS = $clog2(NV + 1);
	localparam signed [31:0] CW = (TAPS_BITS > ANT_BITS ? TAPS_BITS : ANT_BITS) + 2;
	wire sync_d;
	wire win_rise;
	wire rst_in;
	wire win_ext;
	wire valid_in;
	wire rst;
	wire vld;
	wire [(8 * W) - 1:0] dat;
	localparam [0:0] sv2v_pd_u_sync_d_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_sync_d_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(1)
	) u_sync_d(
		.rst(sv2v_pd_u_sync_d_rst),
		.en(sv2v_pd_u_sync_d_en),
		.clk(clk),
		.din(sync),
		.dout(sync_d)
	);
	edge_detect #(
		.EDGE(0),
		.POLARITY(0)
	) u_posedge(
		.clk(clk),
		.din(window_valid),
		.dout(win_rise)
	);
	assign rst_in = sync_d | win_rise;
	negedge_delay #(.PULSE_LEN(PULSE_LEN)) u_negedge_delay(
		.clk(clk),
		.din(window_valid),
		.dout(win_ext)
	);
	localparam [0:0] sv2v_pd_u_valid_in_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_valid_in_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(1)
	) u_valid_in(
		.rst(sv2v_pd_u_valid_in_rst),
		.en(sv2v_pd_u_valid_in_en),
		.clk(clk),
		.din(win_ext & xeng_valid),
		.dout(valid_in)
	);
	localparam [0:0] sv2v_pd_u_rst_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_rst_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(1)
	) u_rst(
		.rst(sv2v_pd_u_rst_rst),
		.en(sv2v_pd_u_rst_en),
		.clk(clk),
		.din(rst_in),
		.dout(rst)
	);
	localparam [0:0] sv2v_pd_u_vld_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_vld_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(1)
	) u_vld(
		.rst(sv2v_pd_u_vld_rst),
		.en(sv2v_pd_u_vld_en),
		.clk(clk),
		.din(valid_in),
		.dout(vld)
	);
	localparam [0:0] sv2v_pd_u_dat_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_dat_en = 1'b1;
	delay #(
		.LATENCY(2),
		.BITWIDTH(8 * W)
	) u_dat(
		.rst(sv2v_pd_u_dat_rst),
		.en(sv2v_pd_u_dat_en),
		.clk(clk),
		.din(data_in),
		.dout(dat)
	);
	wire [TAPS_BITS - 1:0] tap;
	wire [TAPS_BITS - 1:0] tap_max;
	wire [ANT_BITS - 1:0] line;
	wire [VI_BITS - 1:0] element;
	wire [VI_BITS - 1:0] k_start;
	wire tap_end;
	constant #(
		.NBITS(TAPS_BITS),
		.VAL(T - 1)
	) u_tap_max(.out(tap_max));
	localparam reg sv2v_pd_u_tap_end_en = 1'b1;
	relational #(
		.NBITS(TAPS_BITS),
		.COMP(0),
		.LATENCY(0),
		.SIGNED(0)
	) u_tap_end(
		.en(sv2v_pd_u_tap_end_en),
		.clk(clk),
		.a(tap_max),
		.b(tap),
		.out(tap_end)
	);
	localparam [0:0] sv2v_pd_u_tap_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_tap_NBITS = TAPS_BITS;
	localparam [sv2v_pd_u_tap_NBITS - 1:0] sv2v_pd_u_tap_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_tap_up = 1'b1;
	counter #(
		.COUNTER_TYPE(1),
		.NBITS(TAPS_BITS),
		.COUNT_TO_VAL(T - 1),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(1),
		.RST_VAL(0)
	) u_tap(
		.load(sv2v_pd_u_tap_load),
		.din(sv2v_pd_u_tap_din),
		.up(sv2v_pd_u_tap_up),
		.clk(clk),
		.rst(rst_in),
		.enable(tap_end | valid_in),
		.dout(tap)
	);
	localparam [0:0] sv2v_pd_u_line_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_line_NBITS = ANT_BITS;
	localparam [sv2v_pd_u_line_NBITS - 1:0] sv2v_pd_u_line_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_line_up = 1'b1;
	counter #(
		.COUNTER_TYPE(1),
		.NBITS(ANT_BITS),
		.COUNT_TO_VAL(NUM_ANTS - 1),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(1),
		.RST_VAL(0)
	) u_line(
		.load(sv2v_pd_u_line_load),
		.din(sv2v_pd_u_line_din),
		.up(sv2v_pd_u_line_up),
		.clk(clk),
		.rst(rst_in),
		.enable(tap_end & valid_in),
		.dout(line)
	);
	localparam [0:0] sv2v_pd_u_element_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_element_NBITS = VI_BITS;
	localparam [sv2v_pd_u_element_NBITS - 1:0] sv2v_pd_u_element_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_element_up = 1'b1;
	counter #(
		.COUNTER_TYPE(1),
		.NBITS(VI_BITS),
		.COUNT_TO_VAL(NV - 1),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(1),
		.RST_VAL(0)
	) u_element(
		.load(sv2v_pd_u_element_load),
		.din(sv2v_pd_u_element_din),
		.up(sv2v_pd_u_element_up),
		.clk(clk),
		.rst(rst_in),
		.enable(valid_in),
		.dout(element)
	);
	wire [CW - 1:0] tap_x;
	wire [CW - 1:0] lim;
	wire ge;
	wire last;
	wire tap0_d;
	wire blank;
	function automatic [CW - 1:0] sv2v_cast_3D2D3;
		input reg [CW - 1:0] inp;
		sv2v_cast_3D2D3 = inp;
	endfunction
	assign tap_x = sv2v_cast_3D2D3(tap);
	function automatic signed [CW - 1:0] sv2v_cast_3D2D3_signed;
		input reg signed [CW - 1:0] inp;
		sv2v_cast_3D2D3_signed = inp;
	endfunction
	assign lim = sv2v_cast_3D2D3_signed(T - 1) - sv2v_cast_3D2D3(line);
	localparam reg sv2v_pd_u_ge_en = 1'b1;
	relational #(
		.NBITS(CW),
		.COMP(5),
		.LATENCY(1),
		.SIGNED(1)
	) u_ge(
		.en(sv2v_pd_u_ge_en),
		.clk(clk),
		.a(tap_x),
		.b(lim),
		.out(ge)
	);
	assign last = ~ge;
	wire [TAPS_BITS - 1:0] zero_t;
	constant #(
		.NBITS(TAPS_BITS),
		.VAL(0)
	) u_zero_t(.out(zero_t));
	localparam reg sv2v_pd_u_tap0_en = 1'b1;
	relational #(
		.NBITS(TAPS_BITS),
		.COMP(0),
		.LATENCY(1),
		.SIGNED(0)
	) u_tap0(
		.en(sv2v_pd_u_tap0_en),
		.clk(clk),
		.a(zero_t),
		.b(tap),
		.out(tap0_d)
	);
	assign blank = tap0_d & last;
	wire [WA_BITS - 1:0] c3_addr;
	wire [WA_BITS - 1:0] c2_addr;
	localparam [0:0] sv2v_pd_u_counter3_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_counter3_NBITS = WA_BITS;
	localparam [sv2v_pd_u_counter3_NBITS - 1:0] sv2v_pd_u_counter3_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_counter3_up = 1'b1;
	counter #(
		.COUNTER_TYPE(1),
		.NBITS(WA_BITS),
		.COUNT_TO_VAL(PIVOT - 1),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(1),
		.RST_VAL(0)
	) u_counter3(
		.load(sv2v_pd_u_counter3_load),
		.din(sv2v_pd_u_counter3_din),
		.up(sv2v_pd_u_counter3_up),
		.clk(clk),
		.rst(rst),
		.enable(vld & ~last),
		.dout(c3_addr)
	);
	localparam [0:0] sv2v_pd_u_counter2_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_counter2_NBITS = WA_BITS;
	localparam [sv2v_pd_u_counter2_NBITS - 1:0] sv2v_pd_u_counter2_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_counter2_up = 1'b1;
	counter #(
		.COUNTER_TYPE(1),
		.NBITS(WA_BITS),
		.COUNT_TO_VAL(E - 1),
		.COUNT_DIR(0),
		.INIT_VAL(PIVOT),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(1),
		.RST_VAL(PIVOT)
	) u_counter2(
		.load(sv2v_pd_u_counter2_load),
		.din(sv2v_pd_u_counter2_din),
		.up(sv2v_pd_u_counter2_up),
		.clk(clk),
		.rst(rst),
		.enable((last & ~blank) & vld),
		.dout(c2_addr)
	);
	wire [(2 * WA_BITS) - 1:0] addr_in;
	assign addr_in[WA_BITS+:WA_BITS] = c3_addr;
	assign addr_in[0+:WA_BITS] = c2_addr;
	localparam reg sv2v_pd_u_addr_mux_en = 1'b1;
	multiplexer #(
		.NBITS(WA_BITS),
		.NINPUTS(2),
		.LATENCY(0)
	) u_addr_mux(
		.en(sv2v_pd_u_addr_mux_en),
		.clk(clk),
		.din(addr_in),
		.sel(last),
		.dout(write_addr)
	);
	assign enable = vld & ~blank;
	wire [(2 * W) - 1:0] cpx [0:3];
	wire [(2 * W) - 1:0] conj [0:3];
	genvar _gv_i_2;
	generate
		for (_gv_i_2 = 0; _gv_i_2 < 4; _gv_i_2 = _gv_i_2 + 1) begin : GEN_CONJ
			localparam i = _gv_i_2;
			wire [W - 1:0] im_neg;
			assign cpx[i] = dat[(2 * W) * i+:2 * W];
			localparam signed [31:0] sv2v_pd_u_neg_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_neg_MISC_WIDTH - 1:0] sv2v_pd_u_neg_misci = 1'sb0;
			negate #(
				.N_BITS_IN(W),
				.BIN_PT_IN(0),
				.TYPE_IN(1),
				.N_BITS_OUT(W),
				.BIN_PT_OUT(0),
				.TYPE_OUT(1),
				.QUANTIZATION(0),
				.OVERFLOW(0),
				.CSP_LATENCY(0)
			) u_neg(
				.misci(sv2v_pd_u_neg_misci),
				.clk(clk),
				.din(cpx[i][W - 1:0]),
				.dout(im_neg),
				.misco()
			);
			assign conj[i] = {cpx[i][(2 * W) - 1:W], im_neg};
		end
	endgenerate
	wire [(2 * (8 * W)) - 1:0] data_in_sel;
	assign data_in_sel[8 * W+:8 * W] = dat;
	assign data_in_sel[0+:8 * W] = {conj[3], conj[2], conj[0], conj[1]};
	localparam reg sv2v_pd_u_sel_conj_en = 1'b1;
	multiplexer #(
		.NBITS(8 * W),
		.NINPUTS(2),
		.LATENCY(0)
	) u_sel_conj(
		.en(sv2v_pd_u_sel_conj_en),
		.clk(clk),
		.din(data_in_sel),
		.sel(last),
		.dout(data_out)
	);
	wire at_k;
	constant #(
		.NBITS(VI_BITS),
		.VAL(K_START)
	) u_k_start(.out(k_start));
	localparam reg sv2v_pd_u_at_k_en = 1'b1;
	relational #(
		.NBITS(VI_BITS),
		.COMP(0),
		.LATENCY(1),
		.SIGNED(0)
	) u_at_k(
		.en(sv2v_pd_u_at_k_en),
		.clk(clk),
		.a(element),
		.b(k_start),
		.out(at_k)
	);
	edge_detect #(
		.EDGE(0),
		.POLARITY(0)
	) u_posedge1(
		.clk(clk),
		.din(at_k),
		.dout(start_readout)
	);
endmodule
module x_cast (
	din,
	dout
);
	parameter signed [31:0] N_BITS_IN = 16;
	parameter signed [31:0] N_BITS_OUT = 16;
	parameter signed [31:0] FIX_PNT_POS = 6;
	parameter signed [31:0] DEMUX_FACTOR = 8;
	input wire [(8 * N_BITS_IN) - 1:0] din;
	output wire [(8 * N_BITS_OUT) - 1:0] dout;
	initial begin
		if ((((DEMUX_FACTOR != 1) && (DEMUX_FACTOR != 2)) && (DEMUX_FACTOR != 4)) && (DEMUX_FACTOR != 8)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/Internal/x_cast.sv:66:13 - x_cast.<unnamed_block>.<unnamed_block>\n msg: ", $time, "x_cast: DEMUX_FACTOR must be 1, 2, 4 or 8 (got %0d)", DEMUX_FACTOR);
			$finish(1);
		end
		if (N_BITS_OUT < N_BITS_IN) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/Internal/x_cast.sv:68:13 - x_cast.<unnamed_block>.<unnamed_block>\n msg: ", $time, "x_cast: N_BITS_OUT (%0d) must be >= N_BITS_IN (%0d)", N_BITS_OUT, N_BITS_IN);
			$finish(1);
		end
	end
	localparam signed [31:0] FLIP = (8 / DEMUX_FACTOR) - 1;
	genvar _gv_j_1;
	function automatic signed [N_BITS_OUT - 1:0] sv2v_cast_A25B3_signed;
		input reg signed [N_BITS_OUT - 1:0] inp;
		sv2v_cast_A25B3_signed = inp;
	endfunction
	generate
		for (_gv_j_1 = 0; _gv_j_1 < 8; _gv_j_1 = _gv_j_1 + 1) begin : GEN_FIELD
			localparam j = _gv_j_1;
			wire signed [N_BITS_IN - 1:0] field;
			assign field = din[(j ^ FLIP) * N_BITS_IN+:N_BITS_IN];
			assign dout[(7 - j) * N_BITS_OUT+:N_BITS_OUT] = sv2v_cast_A25B3_signed(field);
		end
	endgenerate
endmodule
module auto_tap (
	clk,
	a_del,
	a_ndel,
	a_loop,
	acc_in,
	valid_in,
	sync_in,
	a_del_out,
	a_ndel_out,
	a_end_out,
	acc_out,
	valid_out,
	rst_out,
	sync_out
);
	parameter signed [31:0] N_ANTS = 4;
	parameter signed [31:0] N_SIMULTAN = 2;
	parameter signed [31:0] N_BITS = 4;
	parameter signed [31:0] ACC_LEN = 64;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] BRAM_LATENCY = 2;
	parameter signed [31:0] MULT_TYPE = 0;
	parameter signed [31:0] USE_BRAM_DELAY = 1;
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] N_BITS_OUT = ((2 * N_BITS) + 1) + $clog2(ACC_LEN);
	input wire clk;
	input wire [(4 * N_BITS) - 1:0] a_del;
	input wire [(4 * N_BITS) - 1:0] a_ndel;
	input wire [(4 * N_BITS) - 1:0] a_loop;
	input wire [(8 * N_BITS_OUT) - 1:0] acc_in;
	input wire valid_in;
	input wire sync_in;
	output wire [(4 * N_BITS) - 1:0] a_del_out;
	output wire [(4 * N_BITS) - 1:0] a_ndel_out;
	output wire [(4 * N_BITS) - 1:0] a_end_out;
	output wire [(8 * N_BITS_OUT) - 1:0] acc_out;
	output wire valid_out;
	output wire rst_out;
	output wire sync_out;
	localparam signed [31:0] D = ((ACC_LEN - 1) * ((N_ANTS + 1) / 2)) + (N_ANTS % 2);
	localparam signed [31:0] S = (((ADD_LATENCY + MULT_LATENCY) + ACC_LEN) + ((N_ANTS / 2) + 1)) + 1;
	localparam signed [31:0] MULT_IMP = (MULT_TYPE == 2 ? 1 : (MULT_TYPE == 1 ? 2 : 0));
	initial begin
		if (N_BITS_OUT != (((2 * N_BITS) + 1) + $clog2(ACC_LEN))) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/auto_tap.sv:113:13 - auto_tap.<unnamed_block>.<unnamed_block>\n msg: ", $time, "auto_tap: N_BITS_OUT is derived, do not override");
			$finish(1);
		end
		if (((USE_BRAM_DELAY != 0) && (D != 0)) && (D <= (BRAM_LATENCY + 1))) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/auto_tap.sv:115:13 - auto_tap.<unnamed_block>.<unnamed_block>\n msg: ", $time, "auto_tap: delay_bram value (%0d) must be greater than BRAM_LATENCY + 1 (%0d)", D, BRAM_LATENCY + 1);
			$finish(1);
		end
	end
	assign a_del_out = a_del;
	assign a_ndel_out = a_ndel;
	assign rst_out = sync_in;
	dual_pol_cmac #(
		.ACC_LEN(ACC_LEN),
		.N_BITS_IN(N_BITS),
		.BIN_PT_IN(N_BITS - 1),
		.MULT_LATENCY(MULT_LATENCY),
		.ADD_LATENCY(ADD_LATENCY),
		.MULTIPLIER_IMPLEMENTATION(MULT_IMP)
	) u_dual_pol_cmac(
		.clk(clk),
		.a1(a_del),
		.a2(a_ndel),
		.acc_in(acc_in),
		.sync(sync_in),
		.valid_in(valid_in),
		.acc_out(acc_out),
		.valid_out(valid_out)
	);
	generate
		if (USE_BRAM_DELAY != 0) begin : GEN_BRAM
			localparam reg sv2v_pd_u_delay_en = 1'b1;
			delay_bram #(
				.BITWIDTH(4 * N_BITS),
				.DELAY_LEN(D),
				.PLATFORM(PLATFORM)
			) u_delay(
				.en(sv2v_pd_u_delay_en),
				.clk(clk),
				.din(a_loop),
				.dout(a_end_out)
			);
		end
		else begin : GEN_SRL
			delay_srl #(
				.BITWIDTH(4 * N_BITS),
				.DELAY_LEN(D),
				.USE_ENABLE(0),
				.USE_RST(0)
			) u_delay(
				.clk(clk),
				.rst(1'b0),
				.en(1'b1),
				.din(a_loop),
				.dout(a_end_out)
			);
		end
	endgenerate
	sync_delay #(.DELAY_LEN(S)) u_sync_delay(
		.clk(clk),
		.din(sync_in),
		.dout(sync_out)
	);
endmodule
module baseline_tap (
	clk,
	a_del,
	a_ndel,
	a_end,
	acc_in,
	valid_in,
	rst,
	sync1,
	a_del_out,
	a_ndel_out,
	a_end_out,
	acc_out,
	valid_out,
	rst_out,
	sync_out
);
	parameter signed [31:0] N_ANTS = 4;
	parameter signed [31:0] ANT_SEP = 1;
	parameter signed [31:0] N_BITS = 4;
	parameter signed [31:0] ACC_LEN = 32;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] BRAM_LATENCY = 2;
	parameter signed [31:0] MULT_TYPE = 2;
	parameter signed [31:0] USE_BRAM_DELAY = 1;
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] N_BITS_OUT = ((2 * N_BITS) + 1) + $clog2(ACC_LEN);
	input wire clk;
	input wire [(4 * N_BITS) - 1:0] a_del;
	input wire [(4 * N_BITS) - 1:0] a_ndel;
	input wire [(4 * N_BITS) - 1:0] a_end;
	input wire [(8 * N_BITS_OUT) - 1:0] acc_in;
	input wire valid_in;
	input wire rst;
	input wire sync1;
	output wire [(4 * N_BITS) - 1:0] a_del_out;
	output wire [(4 * N_BITS) - 1:0] a_ndel_out;
	output wire [(4 * N_BITS) - 1:0] a_end_out;
	output wire [(8 * N_BITS_OUT) - 1:0] acc_out;
	output wire valid_out;
	output wire rst_out;
	output wire sync_out;
	localparam signed [31:0] CNT_BITS = $clog2(N_ANTS) + $clog2(ACC_LEN);
	localparam signed [31:0] MULT_IMP = (MULT_TYPE == 2 ? 1 : (MULT_TYPE == 1 ? 2 : 0));
	localparam signed [31:0] W = 4 * N_BITS;
	initial begin
		if (N_BITS_OUT != (((2 * N_BITS) + 1) + $clog2(ACC_LEN))) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/baseline_tap.sv:111:13 - baseline_tap.<unnamed_block>.<unnamed_block>\n msg: ", $time, "baseline_tap: N_BITS_OUT is derived, do not override");
			$finish(1);
		end
		if ((USE_BRAM_DELAY != 0) && (ACC_LEN <= (BRAM_LATENCY + 1))) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/baseline_tap.sv:113:13 - baseline_tap.<unnamed_block>.<unnamed_block>\n msg: ", $time, "baseline_tap: delay_bram value ACC_LEN (%0d) must be greater than BRAM_LATENCY + 1 (%0d)", ACC_LEN, BRAM_LATENCY + 1);
			$finish(1);
		end
		if ((ANT_SEP * ACC_LEN) >= (1 << CNT_BITS)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/baseline_tap.sv:116:13 - baseline_tap.<unnamed_block>.<unnamed_block>\n msg: ", $time, "baseline_tap: ANT_SEP*ACC_LEN (%0d) does not fit the %0d-bit counter constant", ANT_SEP * ACC_LEN, CNT_BITS);
			$finish(1);
		end
	end
	wire [W - 1:0] a_del_d;
	generate
		if (USE_BRAM_DELAY != 0) begin : GEN_BRAM
			localparam reg sv2v_pd_u_delay_en = 1'b1;
			delay_bram #(
				.BITWIDTH(W),
				.DELAY_LEN(ACC_LEN),
				.PLATFORM(PLATFORM)
			) u_delay(
				.en(sv2v_pd_u_delay_en),
				.clk(clk),
				.din(a_del),
				.dout(a_del_d)
			);
		end
		else begin : GEN_SRL
			delay_srl #(
				.BITWIDTH(W),
				.DELAY_LEN(ACC_LEN),
				.USE_ENABLE(0),
				.USE_RST(0)
			) u_delay(
				.clk(clk),
				.rst(1'b0),
				.en(1'b1),
				.din(a_del),
				.dout(a_del_d)
			);
		end
	endgenerate
	localparam [0:0] sv2v_pd_u_delay3_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_delay3_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(W)
	) u_delay3(
		.rst(sv2v_pd_u_delay3_rst),
		.en(sv2v_pd_u_delay3_en),
		.clk(clk),
		.din(a_del_d),
		.dout(a_del_out)
	);
	localparam [0:0] sv2v_pd_u_delay7_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_delay7_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(W)
	) u_delay7(
		.rst(sv2v_pd_u_delay7_rst),
		.en(sv2v_pd_u_delay7_en),
		.clk(clk),
		.din(a_ndel),
		.dout(a_ndel_out)
	);
	localparam [0:0] sv2v_pd_u_delay8_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_delay8_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(W)
	) u_delay8(
		.rst(sv2v_pd_u_delay8_rst),
		.en(sv2v_pd_u_delay8_en),
		.clk(clk),
		.din(a_end),
		.dout(a_end_out)
	);
	localparam [0:0] sv2v_pd_u_delay1_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_delay1_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(1)
	) u_delay1(
		.rst(sv2v_pd_u_delay1_rst),
		.en(sv2v_pd_u_delay1_en),
		.clk(clk),
		.din(rst),
		.dout(rst_out)
	);
	assign sync_out = sync1;
	wire [CNT_BITS - 1:0] cnt;
	wire [CNT_BITS - 1:0] sep;
	wire sel;
	localparam [0:0] sv2v_pd_u_cnt_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_cnt_NBITS = CNT_BITS;
	localparam [sv2v_pd_u_cnt_NBITS - 1:0] sv2v_pd_u_cnt_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_cnt_up = 1'b1;
	counter #(
		.COUNTER_TYPE(1),
		.NBITS(CNT_BITS),
		.COUNT_TO_VAL((N_ANTS * ACC_LEN) - 1),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(0),
		.RST_VAL(0)
	) u_cnt(
		.load(sv2v_pd_u_cnt_load),
		.din(sv2v_pd_u_cnt_din),
		.up(sv2v_pd_u_cnt_up),
		.clk(clk),
		.rst(rst),
		.enable(1'b1),
		.dout(cnt)
	);
	constant #(
		.NBITS(CNT_BITS),
		.VAL(ANT_SEP * ACC_LEN)
	) u_sep(.out(sep));
	localparam reg sv2v_pd_u_lt_en = 1'b1;
	relational #(
		.NBITS(CNT_BITS),
		.COMP(2),
		.LATENCY(0),
		.SIGNED(0)
	) u_lt(
		.en(sv2v_pd_u_lt_en),
		.clk(clk),
		.a(cnt),
		.b(sep),
		.out(sel)
	);
	wire [(2 * W) - 1:0] mux_in;
	wire [W - 1:0] a2;
	assign mux_in[W+:W] = a_ndel;
	assign mux_in[0+:W] = a_end;
	localparam reg sv2v_pd_u_mux_en = 1'b1;
	multiplexer #(
		.NBITS(W),
		.NINPUTS(2),
		.LATENCY(1)
	) u_mux(
		.en(sv2v_pd_u_mux_en),
		.clk(clk),
		.din(mux_in),
		.sel(sel),
		.dout(a2)
	);
	dual_pol_cmac #(
		.ACC_LEN(ACC_LEN),
		.N_BITS_IN(N_BITS),
		.BIN_PT_IN(N_BITS - 1),
		.MULT_LATENCY(MULT_LATENCY),
		.ADD_LATENCY(ADD_LATENCY),
		.MULTIPLIER_IMPLEMENTATION(MULT_IMP)
	) u_dual_pol_cmac(
		.clk(clk),
		.a1(a_del_out),
		.a2(a2),
		.acc_in(acc_in),
		.sync(rst_out),
		.valid_in(valid_in),
		.acc_out(acc_out),
		.valid_out(valid_out)
	);
endmodule
module cmac (
	clk,
	a,
	b,
	acc_in,
	sync,
	valid_in,
	acc_out,
	valid_out
);
	parameter signed [31:0] ACC_LEN = 128;
	parameter signed [31:0] N_BITS_A = 4;
	parameter signed [31:0] BIN_PT_A = 3;
	parameter signed [31:0] N_BITS_B = 4;
	parameter signed [31:0] BIN_PT_B = 3;
	parameter signed [31:0] QUANTIZATION = 0;
	parameter signed [31:0] OVERFLOW = 0;
	parameter signed [31:0] MULT_LATENCY = 1;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] IN_LATENCY = 0;
	parameter signed [31:0] CONV_LATENCY = 0;
	parameter signed [31:0] MULTIPLIER_IMPLEMENTATION = 2;
	parameter signed [31:0] BIT_GROWTH = $clog2(ACC_LEN);
	parameter signed [31:0] N_BITS_OUT = ((N_BITS_A + N_BITS_B) + 1) + BIT_GROWTH;
	parameter signed [31:0] BIN_PT_OUT = BIN_PT_A + BIN_PT_B;
	input wire clk;
	input wire [(2 * N_BITS_A) - 1:0] a;
	input wire [(2 * N_BITS_B) - 1:0] b;
	input wire [(2 * N_BITS_OUT) - 1:0] acc_in;
	input wire sync;
	input wire valid_in;
	output wire [(2 * N_BITS_OUT) - 1:0] acc_out;
	output wire valid_out;
	initial begin
		if (ACC_LEN < 2) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/cmac.sv:141:13 - cmac.<unnamed_block>.<unnamed_block>\n msg: ", $time, "cmac: ACC_LEN must be >= 2 (bit_growth = 0 gives a 0-bit counter)");
			$finish(1);
		end
		if ((MULT_LATENCY + ADD_LATENCY) < 1) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/cmac.sv:143:13 - cmac.<unnamed_block>.<unnamed_block>\n msg: ", $time, "cmac: MULT_LATENCY + ADD_LATENCY must be >= 1 (sync delay = sum - 1)");
			$finish(1);
		end
		if ((BIN_PT_A + BIN_PT_B) != ((N_BITS_A + N_BITS_B) - 2)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/cmac.sv:145:13 - cmac.<unnamed_block>.<unnamed_block>\n msg: ", $time, "cmac: constraint A, BIN_PT_A + BIN_PT_B (%0d) must equal N_BITS_A + N_BITS_B - 2 (%0d), the binary point c_to_ri2 hardcodes for acc_in", BIN_PT_A + BIN_PT_B, (N_BITS_A + N_BITS_B) - 2);
			$finish(1);
		end
		if (((BIT_GROWTH != $clog2(ACC_LEN)) || (N_BITS_OUT != (((N_BITS_A + N_BITS_B) + 1) + BIT_GROWTH))) || (BIN_PT_OUT != (BIN_PT_A + BIN_PT_B))) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/cmac.sv:149:13 - cmac.<unnamed_block>.<unnamed_block>\n msg: ", $time, "cmac: BIT_GROWTH / N_BITS_OUT / BIN_PT_OUT are derived, do not override");
			$finish(1);
		end
		if ((IN_LATENCY != 0) || (CONV_LATENCY != 0))
			$display("Warning [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/cmac.sv:151:13 - cmac.<unnamed_block>.<unnamed_block>\n msg: ", $time, "cmac: IN_LATENCY / CONV_LATENCY are unused (the mask forces 0 into cmult)");
	end
	wire [(2 * N_BITS_OUT) - 1:0] prod;
	localparam reg sv2v_pd_u_cmult_en = 1'b1;
	cmult #(
		.N_BITS_A(N_BITS_A),
		.BIN_PT_A(BIN_PT_A),
		.N_BITS_B(N_BITS_B),
		.BIN_PT_B(BIN_PT_B),
		.N_BITS_AB(N_BITS_OUT),
		.BIN_PT_AB(BIN_PT_OUT),
		.QUANTIZATION(0),
		.OVERFLOW(0),
		.MULT_LATENCY(MULT_LATENCY),
		.ADD_LATENCY(ADD_LATENCY),
		.CONV_LATENCY(0),
		.IN_LATENCY(0),
		.PIPELINE_CMULT_EN(0),
		.CONJUGATED(1),
		.MULTIPLIER_IMPLEMENTATION(MULTIPLIER_IMPLEMENTATION)
	) u_cmult(
		.en(sv2v_pd_u_cmult_en),
		.clk(clk),
		.a(a),
		.b(b),
		.ab(prod),
		.dvalid()
	);
	wire [N_BITS_OUT - 1:0] prod_re;
	wire [N_BITS_OUT - 1:0] prod_im;
	wire [N_BITS_OUT - 1:0] acc_in_re;
	wire [N_BITS_OUT - 1:0] acc_in_im;
	wire [N_BITS_OUT - 1:0] out_re;
	wire [N_BITS_OUT - 1:0] out_im;
	c_to_ri #(
		.N_BITS(N_BITS_OUT),
		.BIN_PT(BIN_PT_OUT)
	) u_c_to_ri1(
		.c(prod),
		.re(prod_re),
		.im(prod_im)
	);
	c_to_ri #(
		.N_BITS(N_BITS_OUT),
		.BIN_PT((N_BITS_A + N_BITS_B) - 2)
	) u_c_to_ri2(
		.c(acc_in),
		.re(acc_in_re),
		.im(acc_in_im)
	);
	wire sync_d;
	wire rst;
	wire [BIT_GROWTH - 1:0] cnt;
	wire [BIT_GROWTH - 1:0] zero;
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY((MULT_LATENCY + ADD_LATENCY) - 1)
	) u_sync_dly(
		.clk(clk),
		.din(sync),
		.dout(sync_d)
	);
	localparam [0:0] sv2v_pd_u_cnt_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_cnt_NBITS = BIT_GROWTH;
	localparam [sv2v_pd_u_cnt_NBITS - 1:0] sv2v_pd_u_cnt_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_cnt_up = 1'b1;
	counter #(
		.COUNTER_TYPE(1),
		.NBITS(BIT_GROWTH),
		.COUNT_TO_VAL(ACC_LEN - 1),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(0),
		.RST_VAL(0)
	) u_cnt(
		.load(sv2v_pd_u_cnt_load),
		.din(sv2v_pd_u_cnt_din),
		.up(sv2v_pd_u_cnt_up),
		.clk(clk),
		.rst(sync_d),
		.enable(1'b1),
		.dout(cnt)
	);
	constant #(
		.NBITS(BIT_GROWTH),
		.VAL(0)
	) u_zero(.out(zero));
	localparam reg sv2v_pd_u_is_zero_en = 1'b1;
	relational #(
		.NBITS(BIT_GROWTH),
		.COMP(0),
		.LATENCY(1),
		.SIGNED(0)
	) u_is_zero(
		.en(sv2v_pd_u_is_zero_en),
		.clk(clk),
		.a(cnt),
		.b(zero),
		.out(rst)
	);
	cmac_acc #(.N_BITS(N_BITS_OUT)) u_acc(
		.clk(clk),
		.rst(rst),
		.din(prod_re),
		.acc_in(acc_in_re),
		.valid_in(1'b0),
		.acc_out(out_re),
		.valid_out()
	);
	cmac_acc #(.N_BITS(N_BITS_OUT)) u_acc1(
		.clk(clk),
		.rst(rst),
		.din(prod_im),
		.acc_in(acc_in_im),
		.valid_in(valid_in),
		.acc_out(out_im),
		.valid_out(valid_out)
	);
	ri_to_c #(.NBITS(N_BITS_OUT)) u_ri_to_c(
		.re(out_re),
		.im(out_im),
		.c(acc_out)
	);
endmodule
module cross_multiplier (
	clk,
	sync_in,
	din,
	sync_out,
	dout
);
	parameter signed [31:0] STREAMS = 2;
	parameter signed [31:0] AGGREGATION = 2;
	parameter signed [31:0] BIT_WIDTH_IN = 4;
	parameter signed [31:0] BINARY_POINT_IN = 3;
	parameter signed [31:0] BIT_WIDTH_OUT = 9;
	parameter signed [31:0] BINARY_POINT_OUT = 6;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] OVERFLOW = 0;
	parameter signed [31:0] QUANTISATION = 0;
	parameter signed [31:0] CONV_LATENCY = 0;
	parameter signed [31:0] NOUT = (STREAMS * (STREAMS + 1)) / 2;
	input wire clk;
	input wire sync_in;
	input wire [(STREAMS * ((AGGREGATION * 2) * BIT_WIDTH_IN)) - 1:0] din;
	output wire sync_out;
	output wire [(NOUT * ((AGGREGATION * 2) * BIT_WIDTH_OUT)) - 1:0] dout;
	localparam signed [31:0] W = BIT_WIDTH_IN;
	localparam signed [31:0] WO = BIT_WIDTH_OUT;
	localparam signed [31:0] A = AGGREGATION;
	initial begin
		if (STREAMS < 1) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/cross_multiplier.sv:118:13 - cross_multiplier.<unnamed_block>.<unnamed_block>\n msg: ", $time, "cross_multiplier: STREAMS must be >= 1 (the library's stored 0 builds no multipliers)");
			$finish(1);
		end
		if (AGGREGATION < 1) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/cross_multiplier.sv:120:13 - cross_multiplier.<unnamed_block>.<unnamed_block>\n msg: ", $time, "cross_multiplier: AGGREGATION must be >= 1");
			$finish(1);
		end
		if (NOUT != ((STREAMS * (STREAMS + 1)) / 2)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/cross_multiplier.sv:122:13 - cross_multiplier.<unnamed_block>.<unnamed_block>\n msg: ", $time, "cross_multiplier: NOUT is derived, do not override");
			$finish(1);
		end
		if ((((QUANTISATION < 0) || (QUANTISATION > 2)) || (OVERFLOW < 0)) || (OVERFLOW > 2)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/cross_multiplier.sv:124:13 - cross_multiplier.<unnamed_block>.<unnamed_block>\n msg: ", $time, "cross_multiplier: invalid QUANTISATION %0d / OVERFLOW %0d", QUANTISATION, OVERFLOW);
			$finish(1);
		end
	end
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(((1 + MULT_LATENCY) + ADD_LATENCY) + CONV_LATENCY)
	) u_sync(
		.clk(clk),
		.din(sync_in),
		.dout(sync_out)
	);
	genvar _gv_x_1;
	generate
		for (_gv_x_1 = 0; _gv_x_1 < STREAMS; _gv_x_1 = _gv_x_1 + 1) begin : GEN_X
			localparam x = _gv_x_1;
			genvar _gv_y_1;
			for (_gv_y_1 = x; _gv_y_1 < STREAMS; _gv_y_1 = _gv_y_1 + 1) begin : GEN_Y
				localparam y = _gv_y_1;
				localparam signed [31:0] K = ((x * STREAMS) - ((x * (x - 1)) / 2)) + (y - x);
				genvar _gv_s_1;
				for (_gv_s_1 = 0; _gv_s_1 < A; _gv_s_1 = _gv_s_1 + 1) begin : GEN_SUB
					localparam s = _gv_s_1;
					wire [W - 1:0] xr;
					wire [W - 1:0] xi;
					wire [W - 1:0] yr;
					wire [W - 1:0] yi;
					wire [W - 1:0] xr_d;
					wire [W - 1:0] xi_d;
					wire [W - 1:0] yr_d;
					wire [W - 1:0] yi_d;
					wire [2 * W:0] p_re;
					wire [2 * W:0] p_im;
					wire [(4 * W) + 1:0] prod;
					wire [WO - 1:0] o_re;
					wire [WO - 1:0] o_im;
					c_to_ri #(
						.N_BITS(W),
						.BIN_PT(BINARY_POINT_IN)
					) u_c_to_ri_x(
						.c(din[(x * ((AGGREGATION * 2) * BIT_WIDTH_IN)) + ((((A - s) * 2) * W) - 1)-:2 * W]),
						.re(xr),
						.im(xi)
					);
					c_to_ri #(
						.N_BITS(W),
						.BIN_PT(BINARY_POINT_IN)
					) u_c_to_ri_y(
						.c(din[(y * ((AGGREGATION * 2) * BIT_WIDTH_IN)) + ((((A - s) * 2) * W) - 1)-:2 * W]),
						.re(yr),
						.im(yi)
					);
					localparam [0:0] sv2v_pd_u_d0_rst = 1'b0;
					localparam [0:0] sv2v_pd_u_d0_en = 1'b1;
					delay #(
						.LATENCY(1),
						.BITWIDTH(W)
					) u_d0(
						.rst(sv2v_pd_u_d0_rst),
						.en(sv2v_pd_u_d0_en),
						.clk(clk),
						.din(xr),
						.dout(xr_d)
					);
					localparam [0:0] sv2v_pd_u_d1_rst = 1'b0;
					localparam [0:0] sv2v_pd_u_d1_en = 1'b1;
					delay #(
						.LATENCY(1),
						.BITWIDTH(W)
					) u_d1(
						.rst(sv2v_pd_u_d1_rst),
						.en(sv2v_pd_u_d1_en),
						.clk(clk),
						.din(xi),
						.dout(xi_d)
					);
					localparam [0:0] sv2v_pd_u_d2_rst = 1'b0;
					localparam [0:0] sv2v_pd_u_d2_en = 1'b1;
					delay #(
						.LATENCY(1),
						.BITWIDTH(W)
					) u_d2(
						.rst(sv2v_pd_u_d2_rst),
						.en(sv2v_pd_u_d2_en),
						.clk(clk),
						.din(yr),
						.dout(yr_d)
					);
					localparam [0:0] sv2v_pd_u_d3_rst = 1'b0;
					localparam [0:0] sv2v_pd_u_d3_en = 1'b1;
					delay #(
						.LATENCY(1),
						.BITWIDTH(W)
					) u_d3(
						.rst(sv2v_pd_u_d3_rst),
						.en(sv2v_pd_u_d3_en),
						.clk(clk),
						.din(yi),
						.dout(yi_d)
					);
					localparam reg sv2v_pd_u_cmult_en = 1'b1;
					cmult #(
						.N_BITS_A(W),
						.BIN_PT_A(BINARY_POINT_IN),
						.N_BITS_B(W),
						.BIN_PT_B(BINARY_POINT_IN),
						.N_BITS_AB((2 * W) + 1),
						.BIN_PT_AB(2 * BINARY_POINT_IN),
						.QUANTIZATION(0),
						.OVERFLOW(0),
						.MULT_LATENCY(MULT_LATENCY),
						.ADD_LATENCY(ADD_LATENCY),
						.CONV_LATENCY(0),
						.IN_LATENCY(0),
						.CONJUGATED(1)
					) u_cmult(
						.en(sv2v_pd_u_cmult_en),
						.clk(clk),
						.a({xr_d, xi_d}),
						.b({yr_d, yi_d}),
						.ab(prod),
						.dvalid()
					);
					assign {p_re, p_im} = prod;
					convert_of #(
						.BIT_WIDTH_I((2 * W) + 1),
						.BINARY_POINT_I(2 * BINARY_POINT_IN),
						.BIT_WIDTH_O(WO),
						.BINARY_POINT_O(BINARY_POINT_OUT),
						.QUANTIZATION(QUANTISATION),
						.OVERFLOW((OVERFLOW == 1 ? 1 : 0)),
						.CSP_LATENCY(CONV_LATENCY)
					) u_cvrt_real(
						.clk(clk),
						.din(p_re),
						.dout(o_re),
						.of()
					);
					convert_of #(
						.BIT_WIDTH_I((2 * W) + 1),
						.BINARY_POINT_I(2 * BINARY_POINT_IN),
						.BIT_WIDTH_O(WO),
						.BINARY_POINT_O(BINARY_POINT_OUT),
						.QUANTIZATION(QUANTISATION),
						.OVERFLOW((OVERFLOW == 1 ? 1 : 0)),
						.CSP_LATENCY(CONV_LATENCY)
					) u_cvrt_imag(
						.clk(clk),
						.din(p_im),
						.dout(o_im),
						.of()
					);
					ri_to_c #(.NBITS(WO)) u_ri_to_c(
						.re(o_re),
						.im(o_im),
						.c(dout[(K * ((AGGREGATION * 2) * BIT_WIDTH_OUT)) + ((((A - s) * 2) * WO) - 1)-:2 * WO])
					);
				end
			end
		end
	endgenerate
endmodule
module dual_pol_cmac (
	clk,
	a1,
	a2,
	acc_in,
	sync,
	valid_in,
	acc_out,
	valid_out
);
	parameter signed [31:0] ACC_LEN = 128;
	parameter signed [31:0] N_BITS_IN = 4;
	parameter signed [31:0] BIN_PT_IN = 3;
	parameter signed [31:0] MULT_LATENCY = 1;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] MULTIPLIER_IMPLEMENTATION = 2;
	parameter signed [31:0] N_BITS_OUT = ((2 * N_BITS_IN) + 1) + $clog2(ACC_LEN);
	input wire clk;
	input wire [(4 * N_BITS_IN) - 1:0] a1;
	input wire [(4 * N_BITS_IN) - 1:0] a2;
	input wire [(8 * N_BITS_OUT) - 1:0] acc_in;
	input wire sync;
	input wire valid_in;
	output wire [(8 * N_BITS_OUT) - 1:0] acc_out;
	output wire valid_out;
	localparam signed [31:0] N = N_BITS_IN;
	localparam signed [31:0] M = N_BITS_OUT;
	initial if (N_BITS_OUT != (((2 * N_BITS_IN) + 1) + $clog2(ACC_LEN))) begin
		$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/dual_pol_cmac.sv:90:13 - dual_pol_cmac.<unnamed_block>.<unnamed_block>\n msg: ", $time, "dual_pol_cmac: N_BITS_OUT is derived, do not override");
		$finish(1);
	end
	wire [(2 * N) - 1:0] a1_p0;
	wire [(2 * N) - 1:0] a1_p1;
	wire [(2 * N) - 1:0] a2_p0;
	wire [(2 * N) - 1:0] a2_p1;
	assign {a1_p0, a1_p1} = a1;
	assign {a2_p0, a2_p1} = a2;
	wire [(2 * M) - 1:0] xx;
	wire [(2 * M) - 1:0] yy;
	wire [(2 * M) - 1:0] xy;
	wire [(2 * M) - 1:0] yx;
	cmac #(
		.ACC_LEN(ACC_LEN),
		.N_BITS_A(N),
		.BIN_PT_A(N - 1),
		.N_BITS_B(N),
		.BIN_PT_B(N - 1),
		.MULT_LATENCY(MULT_LATENCY),
		.ADD_LATENCY(ADD_LATENCY),
		.MULTIPLIER_IMPLEMENTATION(MULTIPLIER_IMPLEMENTATION)
	) u_cmac(
		.clk(clk),
		.a(a1_p0),
		.b(a2_p0),
		.acc_in(acc_in[(8 * M) - 1-:2 * M]),
		.sync(sync),
		.valid_in(1'b0),
		.acc_out(xx),
		.valid_out()
	);
	cmac #(
		.ACC_LEN(ACC_LEN),
		.N_BITS_A(N),
		.BIN_PT_A(N - 1),
		.N_BITS_B(N),
		.BIN_PT_B(N - 1),
		.MULT_LATENCY(MULT_LATENCY),
		.ADD_LATENCY(ADD_LATENCY),
		.MULTIPLIER_IMPLEMENTATION(MULTIPLIER_IMPLEMENTATION)
	) u_cmac1(
		.clk(clk),
		.a(a1_p1),
		.b(a2_p1),
		.acc_in(acc_in[(6 * M) - 1-:2 * M]),
		.sync(sync),
		.valid_in(1'b0),
		.acc_out(yy),
		.valid_out()
	);
	cmac #(
		.ACC_LEN(ACC_LEN),
		.N_BITS_A(N),
		.BIN_PT_A(N - 1),
		.N_BITS_B(N),
		.BIN_PT_B(N - 1),
		.MULT_LATENCY(MULT_LATENCY),
		.ADD_LATENCY(ADD_LATENCY),
		.MULTIPLIER_IMPLEMENTATION(MULTIPLIER_IMPLEMENTATION)
	) u_cmac2(
		.clk(clk),
		.a(a1_p0),
		.b(a2_p1),
		.acc_in(acc_in[(4 * M) - 1-:2 * M]),
		.sync(sync),
		.valid_in(1'b0),
		.acc_out(xy),
		.valid_out()
	);
	cmac #(
		.ACC_LEN(ACC_LEN),
		.N_BITS_A(N),
		.BIN_PT_A(N - 1),
		.N_BITS_B(N),
		.BIN_PT_B(N - 1),
		.MULT_LATENCY(MULT_LATENCY),
		.ADD_LATENCY(ADD_LATENCY),
		.MULTIPLIER_IMPLEMENTATION(MULTIPLIER_IMPLEMENTATION)
	) u_cmac3(
		.clk(clk),
		.a(a1_p1),
		.b(a2_p0),
		.acc_in(acc_in[(2 * M) - 1-:2 * M]),
		.sync(sync),
		.valid_in(valid_in),
		.acc_out(yx),
		.valid_out(valid_out)
	);
	assign acc_out = {xx, yy, xy, yx};
endmodule
module xeng (
	clk,
	sync_in,
	ant,
	window_valid,
	mcnt_in,
	sync_out,
	acc,
	valid,
	mcnt_out
);
	parameter signed [31:0] N_ANTS = 8;
	parameter signed [31:0] N_BITS = 4;
	parameter signed [31:0] ACC_LEN = 128;
	parameter signed [31:0] DEMUX_FACTOR = 4;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] MULT_LATENCY = 1;
	parameter signed [31:0] BRAM_LATENCY = 2;
	parameter signed [31:0] USE_DED_MULT = 1;
	parameter signed [31:0] USE_BRAM_DELAY = 1;
	parameter signed [31:0] MCNT_BITS = 32;
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] N_BITS_OUT = ((2 * N_BITS) + 1) + $clog2(ACC_LEN);
	parameter signed [31:0] W = (2 * N_BITS) + $clog2(ACC_LEN + 1);
	parameter signed [31:0] OW = (8 * (1 << $clog2(W))) / DEMUX_FACTOR;
	input wire clk;
	input wire sync_in;
	input wire [(4 * N_BITS) - 1:0] ant;
	input wire window_valid;
	input wire [MCNT_BITS - 1:0] mcnt_in;
	output wire sync_out;
	output wire [OW - 1:0] acc;
	output wire valid;
	output wire [MCNT_BITS - 1:0] mcnt_out;
	localparam signed [31:0] K = N_ANTS / 2;
	localparam signed [31:0] M = N_BITS_OUT;
	localparam signed [31:0] AW = 4 * N_BITS;
	localparam signed [31:0] XENG_DELAY = (((ADD_LATENCY + MULT_LATENCY) + ACC_LEN) + ((N_ANTS / 2) + 1)) + 1;
	localparam signed [31:0] MULT_TYPE = 1;
	initial begin
		if (N_ANTS < 4) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/xeng.sv:149:13 - xeng.<unnamed_block>.<unnamed_block>\n msg: ", $time, "xeng: N_ANTS must be >= 4 (the mask replaces %0d by 4)", N_ANTS);
			$finish(1);
		end
		if (N_ANTS == 5) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/xeng.sv:151:13 - xeng.<unnamed_block>.<unnamed_block>\n msg: ", $time, "xeng: 5 antennas are not supported (xeng_init.m: special case)");
			$finish(1);
		end
		if ((N_ANTS % 2) != 0) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/xeng.sv:153:13 - xeng.<unnamed_block>.<unnamed_block>\n msg: ", $time, "xeng: N_ANTS must be even (xeng_descramble needs it; got %0d)", N_ANTS);
			$finish(1);
		end
		if (ACC_LEN <= ((N_ANTS / 2) + 1)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/xeng.sv:155:13 - xeng.<unnamed_block>.<unnamed_block>\n msg: ", $time, "xeng: ACC_LEN (%0d) must be > floor(N_ANTS/2 + 1) = %0d", ACC_LEN, (N_ANTS / 2) + 1);
			$finish(1);
		end
		if (((N_BITS_OUT != (((2 * N_BITS) + 1) + $clog2(ACC_LEN))) || (W != ((2 * N_BITS) + $clog2(ACC_LEN + 1)))) || (OW != ((8 * (1 << $clog2(W))) / DEMUX_FACTOR))) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/xeng.sv:158:13 - xeng.<unnamed_block>.<unnamed_block>\n msg: ", $time, "xeng: N_BITS_OUT / W / OW are derived, do not override");
			$finish(1);
		end
		if (W != N_BITS_OUT)
			$display("Warning [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/xeng.sv:160:13 - xeng.<unnamed_block>.<unnamed_block>\n msg: ", $time, "xeng: ACC_LEN %0d is not a power of 2: the descramble slices %0d-bit fields out of the %0d-bit tap outputs, its output fields are misaligned (as in the library)", ACC_LEN, W, N_BITS_OUT);
	end
	wire [AW - 1:0] auto_a_del;
	wire [AW - 1:0] auto_a_ndel;
	wire [AW - 1:0] auto_a_end;
	wire [AW - 1:0] a_loop;
	wire [(8 * M) - 1:0] auto_acc;
	wire auto_valid;
	wire auto_rst;
	wire auto_sync;
	localparam signed [31:0] sv2v_uu_u_auto_tap_ACC_LEN = ACC_LEN;
	localparam signed [31:0] sv2v_uu_u_auto_tap_N_BITS = N_BITS;
	localparam signed [31:0] sv2v_uu_u_auto_tap_N_BITS_OUT = ((2 * sv2v_uu_u_auto_tap_N_BITS) + 1) + $clog2(sv2v_uu_u_auto_tap_ACC_LEN);
	localparam [(8 * sv2v_uu_u_auto_tap_N_BITS_OUT) - 1:0] sv2v_uu_u_auto_tap_ext_acc_in_0 = 1'sb0;
	auto_tap #(
		.N_ANTS(N_ANTS),
		.N_BITS(N_BITS),
		.ACC_LEN(ACC_LEN),
		.ADD_LATENCY(ADD_LATENCY),
		.MULT_LATENCY(MULT_LATENCY),
		.BRAM_LATENCY(BRAM_LATENCY),
		.MULT_TYPE(MULT_TYPE),
		.USE_BRAM_DELAY(USE_BRAM_DELAY),
		.PLATFORM(PLATFORM)
	) u_auto_tap(
		.clk(clk),
		.a_del(ant),
		.a_ndel(ant),
		.a_loop(a_loop),
		.acc_in(sv2v_uu_u_auto_tap_ext_acc_in_0),
		.valid_in(1'b0),
		.sync_in(sync_in),
		.a_del_out(auto_a_del),
		.a_ndel_out(auto_a_ndel),
		.a_end_out(auto_a_end),
		.acc_out(auto_acc),
		.valid_out(auto_valid),
		.rst_out(auto_rst),
		.sync_out(auto_sync)
	);
	genvar _gv_i_3;
	generate
		for (_gv_i_3 = 1; _gv_i_3 <= K; _gv_i_3 = _gv_i_3 + 1) begin : GEN_TAP
			localparam i = _gv_i_3;
			wire [AW - 1:0] a_del_i;
			wire [AW - 1:0] a_ndel_i;
			wire [AW - 1:0] a_end_i;
			wire [(8 * M) - 1:0] acc_i;
			wire valid_i;
			wire rst_i;
			wire sync_i;
			wire [AW - 1:0] a_del_o;
			wire [AW - 1:0] a_ndel_o;
			wire [AW - 1:0] a_end_o;
			wire [(8 * M) - 1:0] acc_o;
			wire valid_o;
			wire rst_o;
			wire sync_o;
			if (i == 1) begin : GEN_FROM_AUTO
				assign {a_del_i, a_ndel_i, a_end_i} = {auto_a_del, auto_a_ndel, auto_a_end};
				assign {acc_i, valid_i, rst_i, sync_i} = {auto_acc, auto_valid, auto_rst, auto_sync};
			end
			else begin : GEN_FROM_PREV
				assign {a_del_i, a_ndel_i, a_end_i} = {GEN_TAP[i - 1].a_del_o, GEN_TAP[i - 1].a_ndel_o, GEN_TAP[i - 1].a_end_o};
				assign {acc_i, valid_i, rst_i, sync_i} = {GEN_TAP[i - 1].acc_o, GEN_TAP[i - 1].valid_o, GEN_TAP[i - 1].rst_o, GEN_TAP[i - 1].sync_o};
			end
			baseline_tap #(
				.N_ANTS(N_ANTS),
				.ANT_SEP(i),
				.N_BITS(N_BITS),
				.ACC_LEN(ACC_LEN),
				.ADD_LATENCY(ADD_LATENCY),
				.MULT_LATENCY(MULT_LATENCY),
				.BRAM_LATENCY(BRAM_LATENCY),
				.MULT_TYPE(MULT_TYPE),
				.USE_BRAM_DELAY(USE_BRAM_DELAY),
				.PLATFORM(PLATFORM)
			) u_baseline_tap(
				.clk(clk),
				.a_del(a_del_i),
				.a_ndel(a_ndel_i),
				.a_end(a_end_i),
				.acc_in(acc_i),
				.valid_in(valid_i),
				.rst(rst_i),
				.sync1(sync_i),
				.a_del_out(a_del_o),
				.a_ndel_out(a_ndel_o),
				.a_end_out(a_end_o),
				.acc_out(acc_o),
				.valid_out(valid_o),
				.rst_out(rst_o),
				.sync_out(sync_o)
			);
		end
	endgenerate
	assign a_loop = GEN_TAP[K].a_del_o;
	wire [(8 * M) - 1:0] tap_acc;
	wire tap_valid;
	wire tap_sync;
	assign tap_acc = GEN_TAP[K].acc_o;
	assign tap_valid = GEN_TAP[K].valid_o;
	assign tap_sync = GEN_TAP[K].sync_o;
	wire win_valid;
	wire desc_sync;
	window_delay #(.DELAY(XENG_DELAY)) u_window_delay(
		.clk(clk),
		.din(window_valid),
		.dout(win_valid)
	);
	generate
		if (N_ANTS == 4) begin : GEN_DESC_4ANT
			xeng_descramble_4ant #(
				.N_BITS(N_BITS),
				.ACC_LEN(ACC_LEN),
				.DEMUX_FACTOR(DEMUX_FACTOR),
				.PLATFORM(PLATFORM)
			) u_descramble(
				.clk(clk),
				.acc(tap_acc[(8 * W) - 1:0]),
				.valid(tap_valid),
				.sync(tap_sync),
				.win_valid(win_valid),
				.acc_out(acc),
				.valid_out(valid),
				.sync_out(desc_sync)
			);
		end
		else begin : GEN_DESC
			xeng_descramble #(
				.NUM_ANTS(N_ANTS),
				.N_BITS(N_BITS),
				.ACC_LEN(ACC_LEN),
				.DEMUX_FACTOR(DEMUX_FACTOR),
				.PLATFORM(PLATFORM)
			) u_descramble(
				.clk(clk),
				.acc(tap_acc[(8 * W) - 1:0]),
				.valid(tap_valid),
				.sync(tap_sync),
				.win_valid(win_valid),
				.acc_out(acc),
				.valid_out(valid),
				.sync_out(desc_sync)
			);
		end
	endgenerate
	assign sync_out = desc_sync;
	wire [MCNT_BITS - 1:0] mcnt1;
	wire [MCNT_BITS - 1:0] mcnt2;
	wire [MCNT_BITS - 1:0] mcnt3;
	sample_and_hold #(
		.PERIOD(N_ANTS * ACC_LEN),
		.BITWIDTH(MCNT_BITS)
	) u_sample_and_hold1(
		.clk(clk),
		.sync(sync_in),
		.din(mcnt_in),
		.dout(mcnt1)
	);
	sample_and_hold #(
		.PERIOD(N_ANTS * ACC_LEN),
		.BITWIDTH(MCNT_BITS)
	) u_sample_and_hold2(
		.clk(clk),
		.sync(tap_sync),
		.din(mcnt1),
		.dout(mcnt2)
	);
	sample_and_hold #(
		.PERIOD(N_ANTS * ACC_LEN),
		.BITWIDTH(MCNT_BITS)
	) u_sample_and_hold3(
		.clk(clk),
		.sync(desc_sync),
		.din(mcnt2),
		.dout(mcnt3)
	);
	localparam [0:0] sv2v_pd_u_mcnt_delay_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_mcnt_delay_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(MCNT_BITS)
	) u_mcnt_delay(
		.rst(sv2v_pd_u_mcnt_delay_rst),
		.en(sv2v_pd_u_mcnt_delay_en),
		.clk(clk),
		.din(mcnt3),
		.dout(mcnt_out)
	);
endmodule
module xeng_descramble (
	clk,
	acc,
	valid,
	sync,
	win_valid,
	acc_out,
	valid_out,
	sync_out
);
	parameter signed [31:0] NUM_ANTS = 8;
	parameter signed [31:0] N_BITS = 4;
	parameter signed [31:0] ACC_LEN = 128;
	parameter signed [31:0] DEMUX_FACTOR = 8;
	parameter signed [31:0] RAM_LATENCY = 1;
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] W = (2 * N_BITS) + $clog2(ACC_LEN + 1);
	parameter signed [31:0] P = 1 << $clog2(W);
	parameter signed [31:0] OW = (8 * P) / DEMUX_FACTOR;
	input wire clk;
	input wire [(8 * W) - 1:0] acc;
	input wire valid;
	input wire sync;
	input wire win_valid;
	output wire [OW - 1:0] acc_out;
	output wire valid_out;
	output wire sync_out;
	localparam signed [31:0] N = NUM_ANTS;
	localparam signed [31:0] D = DEMUX_FACTOR;
	localparam signed [31:0] T = (N / 2) + 1;
	localparam signed [31:0] NV = N * T;
	localparam signed [31:0] E = (N * (N + 1)) / 2;
	localparam signed [31:0] DEL_RAW = ((ACC_LEN * N) / (NV * D)) - 1;
	localparam signed [31:0] DEL = (DEL_RAW < 0 ? 0 : DEL_RAW);
	localparam signed [31:0] CNT = (DEL == 0 ? (D * E) - 1 : D * E);
	localparam signed [31:0] DEL_BITS = ($clog2(DEL + 1) < 1 ? 1 : $clog2(DEL + 1));
	localparam signed [31:0] RD_BITS = $clog2(CNT + 1);
	localparam signed [31:0] WA_BITS = $clog2(E);
	localparam signed [31:0] RAM_AW = $clog2(E + 1);
	localparam signed [31:0] SUB_BITS = (D > 1 ? $clog2(D) : 1);
	function automatic signed [OW - 1:0] sv2v_cast_0975F_signed;
		input reg signed [OW - 1:0] inp;
		sv2v_cast_0975F_signed = inp;
	endfunction
	function automatic [(((1 << RAM_AW) * 8) * P) - 1:0] ram_init;
		input reg _sv2v_unused;
		reg [(((1 << RAM_AW) * 8) * P) - 1:0] m;
		begin
			m = 1'sb0;
			begin : sv2v_autoblock_1
				reg signed [31:0] n;
				for (n = 0; (n < 288) && (n < ((E + 1) * D)); n = n + 1)
					m[n * OW+:OW] = ((OW < 9) && ((n + 1) > ((1 << OW) - 1)) ? sv2v_cast_0975F_signed((1 << OW) - 1) : sv2v_cast_0975F_signed(n + 1));
			end
			ram_init = m;
		end
	endfunction
	localparam [(((1 << RAM_AW) * 8) * P) - 1:0] RAM_INIT = (PLATFORM == "GENERIC" ? ram_init(0) : {((1 << RAM_AW) * 8) * P {1'sb0}});
	initial begin
		if ((N < 4) || ((N % 2) != 0)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/xeng_descramble.sv:142:13 - xeng_descramble.<unnamed_block>.<unnamed_block>\n msg: ", $time, "xeng_descramble: NUM_ANTS must be even and >= 4 (got %0d)", N);
			$finish(1);
		end
		if ((((D != 1) && (D != 2)) && (D != 4)) && (D != 8)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/xeng_descramble.sv:144:13 - xeng_descramble.<unnamed_block>.<unnamed_block>\n msg: ", $time, "xeng_descramble: DEMUX_FACTOR must be 1, 2, 4 or 8 (got %0d)", D);
			$finish(1);
		end
		if (RAM_LATENCY < 1) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/xeng_descramble.sv:146:13 - xeng_descramble.<unnamed_block>.<unnamed_block>\n msg: ", $time, "xeng_descramble: RAM_LATENCY must be >= 1");
			$finish(1);
		end
		if (((W != ((2 * N_BITS) + $clog2(ACC_LEN + 1))) || (P != (1 << $clog2(W)))) || (OW != ((8 * P) / D))) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/xeng_descramble.sv:148:13 - xeng_descramble.<unnamed_block>.<unnamed_block>\n msg: ", $time, "xeng_descramble: W / P / OW are derived, do not override");
			$finish(1);
		end
		if (DEL_RAW < 0)
			$display("Warning [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/xeng_descramble.sv:150:13 - xeng_descramble.<unnamed_block>.<unnamed_block>\n msg: ", $time, "xeng_descramble: insufficient output space for this configuration (ship_el_del < 0), using 0 as the mask does");
	end
	wire start;
	wire [WA_BITS - 1:0] waddr;
	wire [(8 * W) - 1:0] wdata;
	wire we;
	wire [(8 * P) - 1:0] wide_in;
	write_ctrl #(
		.NUM_ANTS(N),
		.ACC_LEN(ACC_LEN),
		.W(W)
	) u_write_ctrl(
		.clk(clk),
		.sync(sync),
		.data_in(acc),
		.xeng_valid(valid),
		.window_valid(win_valid),
		.start_readout(start),
		.write_addr(waddr),
		.data_out(wdata),
		.enable(we)
	);
	x_cast #(
		.N_BITS_IN(W),
		.N_BITS_OUT(P),
		.FIX_PNT_POS((N_BITS - 1) * 2),
		.DEMUX_FACTOR(D)
	) u_x_cast(
		.din(wdata),
		.dout(wide_in)
	);
	wire [RD_BITS - 1:0] raddr;
	wire ren;
	read_ctrl #(
		.DEL(DEL),
		.CNT(CNT),
		.DEL_BITS(DEL_BITS),
		.RD_BITS(RD_BITS)
	) u_read_ctrl(
		.clk(clk),
		.start(start),
		.read_addr(raddr),
		.enable(ren)
	);
	wire [RAM_AW - 1:0] ra_wide;
	wire [SUB_BITS - 1:0] ra_sub;
	wire [SUB_BITS - 1:0] ra_sub_d;
	wire [(8 * P) - 1:0] rdata;
	wire [(8 * P) - 1:0] rdata_d;
	function automatic [RAM_AW - 1:0] sv2v_cast_CC934;
		input reg [RAM_AW - 1:0] inp;
		sv2v_cast_CC934 = inp;
	endfunction
	assign ra_wide = sv2v_cast_CC934(raddr / D);
	function automatic [SUB_BITS - 1:0] sv2v_cast_36B0A;
		input reg [SUB_BITS - 1:0] inp;
		sv2v_cast_36B0A = inp;
	endfunction
	assign ra_sub = sv2v_cast_36B0A(raddr % D);
	localparam signed [31:0] sv2v_uu_u_ram_DATA_WIDTH = 8 * P;
	localparam [sv2v_uu_u_ram_DATA_WIDTH - 1:0] sv2v_uu_u_ram_ext_din_a_0 = 1'sb0;
	localparam reg sv2v_pd_u_ram_rsta = 1'b0;
	localparam reg sv2v_pd_u_ram_rstb = 1'b0;
	localparam reg sv2v_pd_u_ram_ena = 1'b1;
	localparam reg sv2v_pd_u_ram_enb = 1'b1;
	dual_port_ram #(
		.DATA_WIDTH(8 * P),
		.ADDR_WIDTH(RAM_AW),
		.INIT_MEM(RAM_INIT),
		.PLATFORM(PLATFORM)
	) u_ram(
		.rsta(sv2v_pd_u_ram_rsta),
		.rstb(sv2v_pd_u_ram_rstb),
		.ena(sv2v_pd_u_ram_ena),
		.enb(sv2v_pd_u_ram_enb),
		.clk(clk),
		.we_a(1'b0),
		.addr_a(ra_wide),
		.din_a(sv2v_uu_u_ram_ext_din_a_0),
		.dout_a(rdata),
		.we_b(we),
		.addr_b(sv2v_cast_CC934(waddr)),
		.din_b(wide_in),
		.dout_b()
	);
	pipeline #(
		.BITWIDTH(8 * P),
		.CSP_LATENCY(RAM_LATENCY - 1)
	) u_rdata_dly(
		.clk(clk),
		.din(rdata),
		.dout(rdata_d)
	);
	pipeline #(
		.BITWIDTH(SUB_BITS),
		.CSP_LATENCY(RAM_LATENCY)
	) u_sub_dly(
		.clk(clk),
		.din(ra_sub),
		.dout(ra_sub_d)
	);
	assign acc_out = rdata_d[ra_sub_d * OW+:OW];
	wire sync_seen;
	wire sync_out_raw;
	localparam [0:0] sv2v_pd_u_valid_out_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_valid_out_en = 1'b1;
	delay #(
		.LATENCY(RAM_LATENCY),
		.BITWIDTH(1)
	) u_valid_out(
		.rst(sv2v_pd_u_valid_out_rst),
		.en(sv2v_pd_u_valid_out_en),
		.clk(clk),
		.din(ren),
		.dout(valid_out)
	);
	register #(
		.BITWIDTH(1),
		.USE_RST(1),
		.USE_ENABLE(1),
		.INIT_VAL(0)
	) u_sync_seen(
		.clk(clk),
		.rst(start),
		.en(sync),
		.d(sync),
		.q(sync_seen)
	);
	wire [1:0] and_in;
	wire [0:0] and_out;
	assign and_in[1+:1] = start;
	assign and_in[0+:1] = sync_seen;
	localparam reg sv2v_pd_u_sync_out_en = 1'b1;
	logical #(
		.NBITS(1),
		.NINPUTS(2),
		.LATENCY(RAM_LATENCY),
		.FUNC(0)
	) u_sync_out(
		.en(sv2v_pd_u_sync_out_en),
		.clk(clk),
		.din(and_in),
		.dout(and_out)
	);
	assign sync_out = and_out[0];
endmodule
module xeng_descramble_4ant (
	clk,
	acc,
	valid,
	sync,
	win_valid,
	acc_out,
	valid_out,
	sync_out
);
	parameter signed [31:0] N_BITS = 8;
	parameter signed [31:0] ACC_LEN = 256;
	parameter signed [31:0] DEMUX_FACTOR = 1;
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] W = (2 * N_BITS) + $clog2(ACC_LEN + 1);
	parameter signed [31:0] P = 1 << $clog2(W);
	parameter signed [31:0] OW = (8 * P) / DEMUX_FACTOR;
	input wire clk;
	input wire [(8 * W) - 1:0] acc;
	input wire valid;
	input wire sync;
	input wire win_valid;
	output wire [OW - 1:0] acc_out;
	output wire valid_out;
	output wire sync_out;
	xeng_descramble #(
		.NUM_ANTS(4),
		.N_BITS(N_BITS),
		.ACC_LEN(ACC_LEN),
		.DEMUX_FACTOR(DEMUX_FACTOR),
		.RAM_LATENCY(2),
		.PLATFORM(PLATFORM)
	) u_descramble(
		.clk(clk),
		.acc(acc),
		.valid(valid),
		.sync(sync),
		.win_valid(win_valid),
		.acc_out(acc_out),
		.valid_out(valid_out),
		.sync_out(sync_out)
	);
endmodule
module xeng_tvg (
	clk,
	tvg_sel,
	sync,
	data_in,
	valid_in,
	tv,
	sync_out,
	data_out,
	valid_out
);
	parameter signed [31:0] ANT_BITS = 2;
	parameter signed [31:0] X_INT_BITS = 5;
	parameter signed [31:0] SYNC_PERIOD = 15;
	parameter signed [31:0] DATA_WIDTH = 16;
	parameter signed [31:0] OUT_WIDTH = (DATA_WIDTH > 16 ? DATA_WIDTH : 16);
	input wire clk;
	input wire [1:0] tvg_sel;
	input wire sync;
	input wire [DATA_WIDTH - 1:0] data_in;
	input wire valid_in;
	input wire [255:0] tv;
	output wire sync_out;
	output wire [OUT_WIDTH - 1:0] data_out;
	output wire valid_out;
	initial begin
		if ((X_INT_BITS < 1) || (SYNC_PERIOD < 1)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/xeng_tvg.sv:102:13 - xeng_tvg.<unnamed_block>.<unnamed_block>\n msg: ", $time, "xeng_tvg: X_INT_BITS and SYNC_PERIOD must be >= 1");
			$finish(1);
		end
		if (OUT_WIDTH != (DATA_WIDTH > 16 ? DATA_WIDTH : 16)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Correlator/xeng_tvg.sv:104:13 - xeng_tvg.<unnamed_block>.<unnamed_block>\n msg: ", $time, "xeng_tvg: OUT_WIDTH is derived, do not override");
			$finish(1);
		end
	end
	wire [1:0] zero2;
	wire [1:0] sel_d;
	wire tvg_on;
	wire use_tvg;
	constant #(
		.NBITS(2),
		.VAL(0)
	) u_zero2(.out(zero2));
	localparam reg sv2v_pd_u_rel_en = 1'b1;
	relational #(
		.NBITS(2),
		.COMP(1),
		.LATENCY(1),
		.SIGNED(0)
	) u_rel(
		.en(sv2v_pd_u_rel_en),
		.clk(clk),
		.a(tvg_sel),
		.b(zero2),
		.out(tvg_on)
	);
	localparam [0:0] sv2v_pd_u_delay10_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_delay10_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(1)
	) u_delay10(
		.rst(sv2v_pd_u_delay10_rst),
		.en(sv2v_pd_u_delay10_en),
		.clk(clk),
		.din(tvg_on),
		.dout(use_tvg)
	);
	localparam [0:0] sv2v_pd_u_delay6_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_delay6_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(2)
	) u_delay6(
		.rst(sv2v_pd_u_delay6_rst),
		.en(sv2v_pd_u_delay6_en),
		.clk(clk),
		.din(tvg_sel),
		.dout(sel_d)
	);
	wire [SYNC_PERIOD:0] cnt4;
	wire edge2;
	wire sync_int;
	wire rst_d;
	localparam [0:0] sv2v_pd_u_counter4_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_counter4_NBITS = SYNC_PERIOD + 1;
	localparam [sv2v_pd_u_counter4_NBITS - 1:0] sv2v_pd_u_counter4_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_counter4_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(SYNC_PERIOD + 1),
		.COUNT_DIR(0),
		.INIT_VAL((1 << SYNC_PERIOD) - 2),
		.STEP(1),
		.ENABLE_SYNC_RST(0),
		.ENABLE_ENABLE(0)
	) u_counter4(
		.load(sv2v_pd_u_counter4_load),
		.din(sv2v_pd_u_counter4_din),
		.up(sv2v_pd_u_counter4_up),
		.clk(clk),
		.rst(1'b0),
		.enable(1'b1),
		.dout(cnt4)
	);
	edge_detect #(
		.EDGE(2),
		.POLARITY(0)
	) u_edge2(
		.clk(clk),
		.din(cnt4[SYNC_PERIOD]),
		.dout(edge2)
	);
	wire [1:0] sync_mux_in;
	wire [0:0] sync_mux_out;
	assign sync_mux_in[1+:1] = sync;
	assign sync_mux_in[0+:1] = edge2;
	localparam reg sv2v_pd_u_mux4_en = 1'b1;
	multiplexer #(
		.NBITS(1),
		.NINPUTS(2),
		.LATENCY(0)
	) u_mux4(
		.en(sv2v_pd_u_mux4_en),
		.clk(clk),
		.din(sync_mux_in),
		.sel(use_tvg),
		.dout(sync_mux_out)
	);
	assign sync_int = sync_mux_out[0];
	localparam [0:0] sv2v_pd_u_delay8_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_delay8_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(1)
	) u_delay8(
		.rst(sv2v_pd_u_delay8_rst),
		.en(sv2v_pd_u_delay8_en),
		.clk(clk),
		.din(sync_int),
		.dout(rst_d)
	);
	wire [X_INT_BITS:0] cnt;
	wire ant_en;
	wire [3:0] c1;
	wire [3:0] c3;
	wire [2:0] c2;
	localparam [0:0] sv2v_pd_u_counter_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_counter_NBITS = X_INT_BITS + 1;
	localparam [sv2v_pd_u_counter_NBITS - 1:0] sv2v_pd_u_counter_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_counter_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(X_INT_BITS + 1),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(0),
		.RST_VAL(0)
	) u_counter(
		.load(sv2v_pd_u_counter_load),
		.din(sv2v_pd_u_counter_din),
		.up(sv2v_pd_u_counter_up),
		.clk(clk),
		.rst(sync_int),
		.enable(1'b1),
		.dout(cnt)
	);
	edge_detect #(
		.EDGE(2),
		.POLARITY(0)
	) u_ant_edge(
		.clk(clk),
		.din(cnt[X_INT_BITS]),
		.dout(ant_en)
	);
	localparam [0:0] sv2v_pd_u_counter1_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_counter1_NBITS = 4;
	localparam [sv2v_pd_u_counter1_NBITS - 1:0] sv2v_pd_u_counter1_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_counter1_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(4),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(1),
		.RST_VAL(0)
	) u_counter1(
		.load(sv2v_pd_u_counter1_load),
		.din(sv2v_pd_u_counter1_din),
		.up(sv2v_pd_u_counter1_up),
		.clk(clk),
		.rst(rst_d),
		.enable(ant_en),
		.dout(c1)
	);
	localparam [0:0] sv2v_pd_u_counter2_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_counter2_NBITS = 3;
	localparam [sv2v_pd_u_counter2_NBITS - 1:0] sv2v_pd_u_counter2_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_counter2_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(3),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(1),
		.RST_VAL(0)
	) u_counter2(
		.load(sv2v_pd_u_counter2_load),
		.din(sv2v_pd_u_counter2_din),
		.up(sv2v_pd_u_counter2_up),
		.clk(clk),
		.rst(rst_d),
		.enable(ant_en),
		.dout(c2)
	);
	localparam [0:0] sv2v_pd_u_counter3_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_counter3_NBITS = 4;
	localparam [sv2v_pd_u_counter3_NBITS - 1:0] sv2v_pd_u_counter3_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_counter3_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(4),
		.COUNT_DIR(1),
		.INIT_VAL(15),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(1),
		.RST_VAL(15)
	) u_counter3(
		.load(sv2v_pd_u_counter3_load),
		.din(sv2v_pd_u_counter3_din),
		.up(sv2v_pd_u_counter3_up),
		.clk(clk),
		.rst(rst_d),
		.enable(ant_en),
		.dout(c3)
	);
	wire [DATA_WIDTH - 1:0] data_d;
	wire [15:0] concat1_d;
	wire [15:0] concat2;
	wire [15:0] tv_sel_out;
	localparam [0:0] sv2v_pd_u_delay2_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_delay2_en = 1'b1;
	delay #(
		.LATENCY(2),
		.BITWIDTH(DATA_WIDTH)
	) u_delay2(
		.rst(sv2v_pd_u_delay2_rst),
		.en(sv2v_pd_u_delay2_en),
		.clk(clk),
		.din(data_in),
		.dout(data_d)
	);
	localparam [0:0] sv2v_pd_u_delay4_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_delay4_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(16)
	) u_delay4(
		.rst(sv2v_pd_u_delay4_rst),
		.en(sv2v_pd_u_delay4_en),
		.clk(clk),
		.din({c1, c3, c1, c3}),
		.dout(concat1_d)
	);
	constant #(
		.NBITS(16),
		.VAL(32'h00001a4e)
	) u_concat2(.out(concat2));
	wire [127:0] tv_in;
	genvar _gv_k_1;
	generate
		for (_gv_k_1 = 0; _gv_k_1 < 8; _gv_k_1 = _gv_k_1 + 1) begin : GEN_TV
			localparam k = _gv_k_1;
			assign tv_in[(7 - k) * 16+:16] = tv[(k * 32) + 15-:16];
		end
	endgenerate
	localparam reg sv2v_pd_u_mux2_en = 1'b1;
	multiplexer #(
		.NBITS(16),
		.NINPUTS(8),
		.LATENCY(1)
	) u_mux2(
		.en(sv2v_pd_u_mux2_en),
		.clk(clk),
		.din(tv_in),
		.sel(c2),
		.dout(tv_sel_out)
	);
	wire [(4 * OUT_WIDTH) - 1:0] mux3_in;
	function automatic [OUT_WIDTH - 1:0] sv2v_cast_E9F1B;
		input reg [OUT_WIDTH - 1:0] inp;
		sv2v_cast_E9F1B = inp;
	endfunction
	assign mux3_in[3 * OUT_WIDTH+:OUT_WIDTH] = sv2v_cast_E9F1B(data_d);
	assign mux3_in[2 * OUT_WIDTH+:OUT_WIDTH] = sv2v_cast_E9F1B(concat1_d);
	assign mux3_in[OUT_WIDTH+:OUT_WIDTH] = sv2v_cast_E9F1B(concat2);
	assign mux3_in[0+:OUT_WIDTH] = sv2v_cast_E9F1B(tv_sel_out);
	localparam reg sv2v_pd_u_mux3_en = 1'b1;
	multiplexer #(
		.NBITS(OUT_WIDTH),
		.NINPUTS(4),
		.LATENCY(1)
	) u_mux3(
		.en(sv2v_pd_u_mux3_en),
		.clk(clk),
		.din(mux3_in),
		.sel(sel_d),
		.dout(data_out)
	);
	wire [1:0] valid_mux_in;
	wire [0:0] valid_mux_out;
	assign valid_mux_in[1+:1] = valid_in;
	assign valid_mux_in[0+:1] = 1'b1;
	localparam reg sv2v_pd_u_mux1_en = 1'b1;
	multiplexer #(
		.NBITS(1),
		.NINPUTS(2),
		.LATENCY(0)
	) u_mux1(
		.en(sv2v_pd_u_mux1_en),
		.clk(clk),
		.din(valid_mux_in),
		.sel(use_tvg),
		.dout(valid_mux_out)
	);
	localparam [0:0] sv2v_pd_u_valid_dly_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_valid_dly_en = 1'b1;
	delay #(
		.LATENCY(3),
		.BITWIDTH(1)
	) u_valid_dly(
		.rst(sv2v_pd_u_valid_dly_rst),
		.en(sv2v_pd_u_valid_dly_en),
		.clk(clk),
		.din(valid_mux_out[0]),
		.dout(valid_out)
	);
	localparam [0:0] sv2v_pd_u_sync_dly_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_sync_dly_en = 1'b1;
	delay #(
		.LATENCY(2),
		.BITWIDTH(1)
	) u_sync_dly(
		.rst(sv2v_pd_u_sync_dly_rst),
		.en(sv2v_pd_u_sync_dly_en),
		.clk(clk),
		.din(rst_d),
		.dout(sync_out)
	);
endmodule
module delay_bram (
	clk,
	din,
	en,
	dout
);
	parameter signed [31:0] BITWIDTH = 8;
	parameter signed [31:0] DELAY_LEN = 16;
	parameter signed [31:0] BRAM_LATENCY = 2;
	parameter signed [31:0] ASYNC = 0;
	parameter PLATFORM = "GENERIC";
	input wire clk;
	input wire [BITWIDTH - 1:0] din;
	input wire en;
	output wire [BITWIDTH - 1:0] dout;
	function automatic signed [31:0] sv2v_cast_32_signed;
		input reg signed [31:0] inp;
		sv2v_cast_32_signed = inp;
	endfunction
	generate
		if (DELAY_LEN < 2) begin : GEN_SHORT
			localparam [0:0] sv2v_pd_u_pipeline_rst = 1'b0;
			delay #(
				.LATENCY(DELAY_LEN),
				.BITWIDTH(BITWIDTH),
				.USE_ENABLE(sv2v_cast_32_signed(ASYNC != 0))
			) u_pipeline(
				.rst(sv2v_pd_u_pipeline_rst),
				.clk(clk),
				.din(din),
				.en(en),
				.dout(dout)
			);
		end
		else begin : GEN_RAM
			localparam signed [31:0] M = DELAY_LEN - 1;
			localparam signed [31:0] ADDR_WIDTH = (M > 1 ? $clog2(M) : 1);
			wire [ADDR_WIDTH - 1:0] addr;
			localparam [0:0] sv2v_pd_u_counter_load = 1'b0;
			localparam signed [31:0] sv2v_pd_u_counter_NBITS = ADDR_WIDTH;
			localparam [sv2v_pd_u_counter_NBITS - 1:0] sv2v_pd_u_counter_din = 1'sb0;
			localparam [0:0] sv2v_pd_u_counter_up = 1'b1;
			counter #(
				.COUNTER_TYPE(1),
				.NBITS(ADDR_WIDTH),
				.COUNT_TO_VAL(M - 1),
				.COUNT_DIR(0),
				.INIT_VAL(0),
				.STEP(1),
				.ENABLE_SYNC_RST(0),
				.ENABLE_ENABLE(sv2v_cast_32_signed(ASYNC != 0))
			) u_counter(
				.load(sv2v_pd_u_counter_load),
				.din(sv2v_pd_u_counter_din),
				.up(sv2v_pd_u_counter_up),
				.clk(clk),
				.rst(1'b0),
				.enable(en),
				.dout(addr)
			);
			localparam reg sv2v_pd_u_ram_rst = 1'b0;
			single_port_ram #(
				.DATA_WIDTH(BITWIDTH),
				.ADDR_WIDTH(ADDR_WIDTH),
				.EN(sv2v_cast_32_signed(ASYNC != 0)),
				.PLATFORM(PLATFORM)
			) u_ram(
				.rst(sv2v_pd_u_ram_rst),
				.clk(clk),
				.we(1'b1),
				.addr(addr),
				.din(din),
				.en(en),
				.dout(dout)
			);
		end
	endgenerate
endmodule
module delay_srl (
	clk,
	rst,
	en,
	din,
	dout
);
	parameter signed [31:0] BITWIDTH = 8;
	parameter signed [31:0] DELAY_LEN = 4;
	parameter signed [31:0] USE_ENABLE = 1;
	parameter signed [31:0] USE_RST = 1;
	input wire clk;
	input wire rst;
	input wire en;
	input wire [BITWIDTH - 1:0] din;
	output wire [BITWIDTH - 1:0] dout;
	generate
		if (DELAY_LEN == 0) begin : GEN_COMB
			assign dout = din;
		end
		else begin : GEN_CHAIN
			wire [BITWIDTH - 1:0] stage [0:DELAY_LEN];
			assign stage[0] = din;
			genvar _gv_i_4;
			for (_gv_i_4 = 0; _gv_i_4 < DELAY_LEN; _gv_i_4 = _gv_i_4 + 1) begin : GEN_STAGE
				localparam i = _gv_i_4;
				register #(
					.BITWIDTH(BITWIDTH),
					.USE_RST(USE_RST),
					.USE_ENABLE(USE_ENABLE),
					.INIT_VAL(0)
				) u_register(
					.clk(clk),
					.rst(rst),
					.en(en),
					.d(stage[i]),
					.q(stage[i + 1])
				);
			end
			assign dout = stage[DELAY_LEN];
		end
	endgenerate
endmodule
module dual_port_ram (
	clk,
	we_a,
	addr_a,
	din_a,
	dout_a,
	we_b,
	addr_b,
	din_b,
	dout_b,
	rsta,
	rstb,
	ena,
	enb
);
	parameter signed [31:0] DATA_WIDTH = 8;
	parameter signed [31:0] ADDR_WIDTH = 4;
	parameter signed [31:0] RST_A = 0;
	parameter signed [31:0] RST_B = 0;
	parameter signed [31:0] EN_A = 0;
	parameter signed [31:0] EN_B = 0;
	parameter INIT_A = 0;
	parameter INIT_B = 0;
	parameter [((1 << ADDR_WIDTH) * DATA_WIDTH) - 1:0] INIT_MEM = 0;
	parameter PLATFORM = "GENERIC";
	input wire clk;
	input wire we_a;
	input wire [ADDR_WIDTH - 1:0] addr_a;
	input wire [DATA_WIDTH - 1:0] din_a;
	output wire [DATA_WIDTH - 1:0] dout_a;
	input wire we_b;
	input wire [ADDR_WIDTH - 1:0] addr_b;
	input wire [DATA_WIDTH - 1:0] din_b;
	output wire [DATA_WIDTH - 1:0] dout_b;
	input wire rsta;
	input wire rstb;
	input wire ena;
	input wire enb;
	function automatic signed [DATA_WIDTH - 1:0] sv2v_cast_DD846_signed;
		input reg signed [DATA_WIDTH - 1:0] inp;
		sv2v_cast_DD846_signed = inp;
	endfunction
	localparam [DATA_WIDTH - 1:0] INIT_A_W = sv2v_cast_DD846_signed(INIT_A);
	localparam [DATA_WIDTH - 1:0] INIT_B_W = sv2v_cast_DD846_signed(INIT_B);
	generate
		if (PLATFORM == "GENERIC") begin : GEN_GENERIC
			reg [DATA_WIDTH - 1:0] mem [0:(1 << ADDR_WIDTH) - 1];
			initial begin : sv2v_autoblock_1
				reg signed [31:0] w;
				for (w = 0; w < (1 << ADDR_WIDTH); w = w + 1)
					mem[w] = INIT_MEM[w * DATA_WIDTH+:DATA_WIDTH];
			end
			reg [DATA_WIDTH - 1:0] dout_a_r = 1'sb0;
			reg [DATA_WIDTH - 1:0] dout_b_r = 1'sb0;
			reg first = 1'b1;
			wire a_en;
			wire b_en;
			assign a_en = (EN_A == 0) || ena;
			assign b_en = (EN_B == 0) || enb;
			always @(posedge clk) begin
				first <= 1'b0;
				if ((RST_A != 0) && rsta)
					dout_a_r <= INIT_A_W;
				else if (a_en)
					dout_a_r <= mem[addr_a];
				if ((RST_B != 0) && rstb)
					dout_b_r <= INIT_B_W;
				else if (b_en)
					dout_b_r <= mem[addr_b];
				if (a_en && we_a)
					mem[addr_a] <= din_a;
				if (b_en && we_b)
					mem[addr_b] <= din_b;
			end
			assign dout_a = (first ? INIT_A_W : dout_a_r);
			assign dout_b = (first ? INIT_B_W : dout_b_r);
		end
		else if (((((((RST_A != 0) || (RST_B != 0)) || (EN_A != 0)) || (EN_B != 0)) || (INIT_A_W != {DATA_WIDTH {1'sb0}})) || (INIT_B_W != {DATA_WIDTH {1'sb0}})) || |INIT_MEM) begin : GEN_BAD_OPTIONS
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Delays/dual_port_ram.sv:195:13 - dual_port_ram.GEN_BAD_OPTIONS\n msg: ", "dual_port_ram: RST_x / EN_x / INIT_x / INIT_MEM are implemented for PLATFORM \"GENERIC\" only");
				$finish(1);
			end
		end
		else if (PLATFORM == "XILINX") begin : GEN_XILINX
			dual_port_ram_xilinx #(
				.DATA_WIDTH(DATA_WIDTH),
				.ADDR_WIDTH(ADDR_WIDTH)
			) u_ram(
				.clk(clk),
				.we_a(we_a),
				.addr_a(addr_a),
				.din_a(din_a),
				.dout_a(dout_a),
				.we_b(we_b),
				.addr_b(addr_b),
				.din_b(din_b),
				.dout_b(dout_b)
			);
		end
		else if (PLATFORM == "ALTERA") begin : GEN_ALTERA
			dual_port_ram_altera #(
				.DATA_WIDTH(DATA_WIDTH),
				.ADDR_WIDTH(ADDR_WIDTH)
			) u_ram(
				.clk(clk),
				.we_a(we_a),
				.addr_a(addr_a),
				.din_a(din_a),
				.dout_a(dout_a),
				.we_b(we_b),
				.addr_b(addr_b),
				.din_b(din_b),
				.dout_b(dout_b)
			);
		end
		else begin : GEN_BAD_PLATFORM
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Delays/dual_port_ram.sv:215:13 - dual_port_ram.GEN_BAD_PLATFORM\n msg: ", "dual_port_ram: unsupported PLATFORM \"%s\" (GENERIC, XILINX, ALTERA)", PLATFORM);
				$finish(1);
			end
		end
	endgenerate
endmodule
module pipeline (
	clk,
	din,
	dout
);
	parameter signed [31:0] BITWIDTH = 8;
	parameter signed [31:0] CSP_LATENCY = 1;
	input wire clk;
	input wire [BITWIDTH - 1:0] din;
	output wire [BITWIDTH - 1:0] dout;
	delay_srl #(
		.BITWIDTH(BITWIDTH),
		.DELAY_LEN(CSP_LATENCY),
		.USE_ENABLE(0),
		.USE_RST(0)
	) u_delay_srl(
		.clk(clk),
		.rst(1'b0),
		.en(1'b1),
		.din(din),
		.dout(dout)
	);
endmodule
module rom (
	clk,
	addr,
	rst,
	en,
	dout
);
	parameter signed [31:0] DATA_WIDTH = 8;
	parameter signed [31:0] ADDR_WIDTH = 4;
	parameter INIT_FILE = "";
	parameter signed [31:0] RST = 0;
	parameter signed [31:0] EN = 0;
	parameter INIT_REG = 0;
	parameter PLATFORM = "GENERIC";
	input wire clk;
	input wire [ADDR_WIDTH - 1:0] addr;
	input wire rst;
	input wire en;
	output wire [DATA_WIDTH - 1:0] dout;
	function automatic signed [DATA_WIDTH - 1:0] sv2v_cast_DD846_signed;
		input reg signed [DATA_WIDTH - 1:0] inp;
		sv2v_cast_DD846_signed = inp;
	endfunction
	localparam [DATA_WIDTH - 1:0] INIT_REG_W = sv2v_cast_DD846_signed(INIT_REG);
	generate
		if (PLATFORM == "GENERIC") begin : GEN_GENERIC
			reg [DATA_WIDTH - 1:0] mem [0:(1 << ADDR_WIDTH) - 1];
			reg [DATA_WIDTH - 1:0] dout_r = 1'sb0;
			reg first = 1'b1;
			initial begin
				begin : sv2v_autoblock_1
					reg signed [31:0] i;
					for (i = 0; i < (1 << ADDR_WIDTH); i = i + 1)
						mem[i] = 1'sb0;
				end
				if (INIT_FILE != "")
					$readmemh(INIT_FILE, mem);
			end
			always @(posedge clk) begin
				first <= 1'b0;
				if ((RST != 0) && rst)
					dout_r <= INIT_REG_W;
				else if ((EN == 0) || en)
					dout_r <= mem[addr];
			end
			assign dout = (first ? INIT_REG_W : dout_r);
		end
		else if (((RST != 0) || (EN != 0)) || (INIT_REG_W != {DATA_WIDTH {1'sb0}})) begin : GEN_BAD_OPTIONS
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Delays/rom.sv:147:13 - rom.GEN_BAD_OPTIONS\n msg: ", "rom: RST / EN / INIT_REG are implemented for PLATFORM \"GENERIC\" only");
				$finish(1);
			end
		end
		else if (PLATFORM == "XILINX") begin : GEN_XILINX
			rom_xilinx #(
				.DATA_WIDTH(DATA_WIDTH),
				.ADDR_WIDTH(ADDR_WIDTH),
				.INIT_FILE(INIT_FILE)
			) u_rom(
				.clk(clk),
				.addr(addr),
				.dout(dout)
			);
		end
		else if (PLATFORM == "ALTERA") begin : GEN_ALTERA
			rom_altera #(
				.DATA_WIDTH(DATA_WIDTH),
				.ADDR_WIDTH(ADDR_WIDTH),
				.INIT_FILE(INIT_FILE)
			) u_rom(
				.clk(clk),
				.addr(addr),
				.dout(dout)
			);
		end
		else begin : GEN_BAD_PLATFORM
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Delays/rom.sv:161:13 - rom.GEN_BAD_PLATFORM\n msg: ", "rom: unsupported PLATFORM \"%s\" (GENERIC, XILINX, ALTERA)", PLATFORM);
				$finish(1);
			end
		end
	endgenerate
endmodule
module single_port_ram (
	clk,
	we,
	addr,
	din,
	rst,
	en,
	dout
);
	parameter signed [31:0] DATA_WIDTH = 8;
	parameter signed [31:0] ADDR_WIDTH = 4;
	parameter signed [31:0] DEPTH = 2 ** ADDR_WIDTH;
	parameter signed [31:0] MEM_TYPE = 1;
	parameter signed [31:0] WRITE_MODE = 1;
	parameter signed [31:0] LATENCY = 1;
	parameter signed [31:0] RST = 0;
	parameter signed [31:0] EN = 0;
	parameter signed [31:0] OPTIMIZE_LATENCY = 0;
	parameter INIT_REG = 0;
	parameter INIT_FILE = "";
	parameter PLATFORM = "GENERIC";
	input wire clk;
	input wire we;
	input wire [ADDR_WIDTH - 1:0] addr;
	input wire [DATA_WIDTH - 1:0] din;
	input wire rst;
	input wire en;
	output wire [DATA_WIDTH - 1:0] dout;
	function automatic signed [DATA_WIDTH - 1:0] sv2v_cast_DD846_signed;
		input reg signed [DATA_WIDTH - 1:0] inp;
		sv2v_cast_DD846_signed = inp;
	endfunction
	localparam [DATA_WIDTH - 1:0] INIT_REG_W = sv2v_cast_DD846_signed(INIT_REG);
	localparam [0:0] URAM = MEM_TYPE == 2;
	localparam [0:0] USE_RST = (RST != 0) && (MEM_TYPE != 0);
	localparam [0:0] USE_EN = EN != 0;
	localparam [DATA_WIDTH - 1:0] INIT_OUT = (USE_RST && !URAM ? INIT_REG_W : {DATA_WIDTH {1'sb0}});
	localparam [0:0] FREE = URAM || ((MEM_TYPE == 1) && (OPTIMIZE_LATENCY != 0));
	localparam [0:0] DEFAULT_CFG = ((((((((DEPTH == (2 ** ADDR_WIDTH)) && (MEM_TYPE == 1)) && (WRITE_MODE == 1)) && (LATENCY == 1)) && (RST == 0)) && (EN == 0)) && (OPTIMIZE_LATENCY == 0)) && (INIT_REG_W == {DATA_WIDTH {1'sb0}})) && (INIT_FILE == "");
	initial begin
		if ((MEM_TYPE < 0) || (MEM_TYPE > 2)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Delays/single_port_ram.sv:185:13 - single_port_ram.<unnamed_block>.<unnamed_block>\n msg: ", $time, "single_port_ram: invalid MEM_TYPE = %0d (0 Distributed memory, 1 Block RAM, 2 Ultra RAM)", MEM_TYPE);
			$finish(1);
		end
		if ((WRITE_MODE < 0) || (WRITE_MODE > 2)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Delays/single_port_ram.sv:187:13 - single_port_ram.<unnamed_block>.<unnamed_block>\n msg: ", $time, "single_port_ram: invalid WRITE_MODE = %0d (0 Read After Write, 1 Read Before Write, 2 No Read On Write)", WRITE_MODE);
			$finish(1);
		end
		if ((DEPTH < 1) || (DEPTH > (2 ** ADDR_WIDTH))) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Delays/single_port_ram.sv:189:13 - single_port_ram.<unnamed_block>.<unnamed_block>\n msg: ", $time, "single_port_ram: DEPTH = %0d must be 1 .. 2^ADDR_WIDTH = %0d", DEPTH, 2 ** ADDR_WIDTH);
			$finish(1);
		end
		if (LATENCY < 0) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Delays/single_port_ram.sv:191:13 - single_port_ram.<unnamed_block>.<unnamed_block>\n msg: ", $time, "single_port_ram: LATENCY = %0d must not be negative", LATENCY);
			$finish(1);
		end
		if ((LATENCY == 0) && (MEM_TYPE != 0)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Delays/single_port_ram.sv:194:13 - single_port_ram.<unnamed_block>.<unnamed_block>\n msg: ", $time, "single_port_ram: LATENCY = 0 needs Distributed memory (MEM_TYPE = 0)");
			$finish(1);
		end
		if ((LATENCY == 0) && (WRITE_MODE != 1)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Delays/single_port_ram.sv:197:13 - single_port_ram.<unnamed_block>.<unnamed_block>\n msg: ", $time, "single_port_ram: LATENCY = 0 needs Read Before Write (WRITE_MODE = 1)");
			$finish(1);
		end
		if ((LATENCY == 0) && (EN != 0)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Delays/single_port_ram.sv:200:13 - single_port_ram.<unnamed_block>.<unnamed_block>\n msg: ", $time, "single_port_ram: LATENCY = 0 has no en port (EN = 0)");
			$finish(1);
		end
		if ((MEM_TYPE == 0) && (WRITE_MODE == 2)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Delays/single_port_ram.sv:203:13 - single_port_ram.<unnamed_block>.<unnamed_block>\n msg: ", $time, "single_port_ram: Distributed memory does not support No Read On Write");
			$finish(1);
		end
	end
	function automatic signed [31:0] sv2v_cast_32_signed;
		input reg signed [31:0] inp;
		sv2v_cast_32_signed = inp;
	endfunction
	generate
		if (PLATFORM == "GENERIC") begin : GEN_GENERIC
			reg [DATA_WIDTH - 1:0] mem [0:DEPTH - 1];
			initial begin
				begin : sv2v_autoblock_1
					reg signed [31:0] i;
					for (i = 0; i < DEPTH; i = i + 1)
						mem[i] = 1'sb0;
				end
				if ((INIT_FILE != "") && !URAM)
					$readmemh(INIT_FILE, mem);
			end
			wire in_range;
			wire [DATA_WIDTH - 1:0] rd;
			assign in_range = sv2v_cast_32_signed(addr) < DEPTH;
			assign rd = (in_range ? mem[addr] : {DATA_WIDTH {1'sb0}});
			if (LATENCY == 0) begin : GEN_ASYNC
				always @(posedge clk)
					if (we && in_range)
						mem[addr] <= din;
				assign dout = rd;
			end
			else begin : GEN_SYNC
				wire en_i;
				wire rst_i;
				assign en_i = !USE_EN || en;
				assign rst_i = USE_RST && rst;
				reg [(LATENCY * DATA_WIDTH) - 1:0] pipe = {(LATENCY * DATA_WIDTH){1'b0}} | (INIT_OUT << ((LATENCY - 1) * DATA_WIDTH));
				reg rst_q = 1'b0;
				wire [DATA_WIDTH - 1:0] rd_word;
				assign rd_word = (!we ? rd : (WRITE_MODE == 0 ? din : (WRITE_MODE == 1 ? rd : pipe[(LATENCY - 1) * DATA_WIDTH+:DATA_WIDTH])));
				always @(posedge clk) begin
					if (en_i) begin
						pipe[(LATENCY - 1) * DATA_WIDTH+:DATA_WIDTH] <= rd_word;
						if (we && in_range)
							mem[addr] <= din;
					end
					begin : sv2v_autoblock_2
						reg signed [31:0] k;
						for (k = 1; k < LATENCY; k = k + 1)
							if (en_i || FREE)
								pipe[((LATENCY - 1) - k) * DATA_WIDTH+:DATA_WIDTH] <= pipe[((LATENCY - 1) - (k - 1)) * DATA_WIDTH+:DATA_WIDTH];
					end
					if (rst_i) begin
						if (!URAM)
							pipe[((LATENCY - 1) - (LATENCY - 1)) * DATA_WIDTH+:DATA_WIDTH] <= INIT_OUT;
						else if (en_i || (LATENCY > 1))
							pipe[((LATENCY - 1) - (LATENCY - 1)) * DATA_WIDTH+:DATA_WIDTH] <= 1'sb0;
					end
					rst_q <= URAM && rst_i;
				end
				assign dout = (rst_q ? {DATA_WIDTH {1'sb0}} : pipe[((LATENCY - 1) - (LATENCY - 1)) * DATA_WIDTH+:DATA_WIDTH]);
			end
		end
		else if (!DEFAULT_CFG) begin : GEN_BAD_OPTIONS
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Delays/single_port_ram.sv:254:13 - single_port_ram.GEN_BAD_OPTIONS\n msg: ", "single_port_ram: only the default configuration is implemented for PLATFORM \"%s\" (non-default options are GENERIC only)", PLATFORM);
				$finish(1);
			end
		end
		else if (PLATFORM == "XILINX") begin : GEN_XILINX
			single_port_ram_xilinx #(
				.DATA_WIDTH(DATA_WIDTH),
				.ADDR_WIDTH(ADDR_WIDTH)
			) u_ram(
				.clk(clk),
				.we(we),
				.addr(addr),
				.din(din),
				.dout(dout)
			);
		end
		else if (PLATFORM == "ALTERA") begin : GEN_ALTERA
			single_port_ram_altera #(
				.DATA_WIDTH(DATA_WIDTH),
				.ADDR_WIDTH(ADDR_WIDTH)
			) u_ram(
				.clk(clk),
				.we(we),
				.addr(addr),
				.din(din),
				.dout(dout)
			);
		end
		else begin : GEN_BAD_PLATFORM
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Delays/single_port_ram.sv:266:13 - single_port_ram.GEN_BAD_PLATFORM\n msg: ", "single_port_ram: unsupported PLATFORM \"%s\" (GENERIC, XILINX, ALTERA)", PLATFORM);
				$finish(1);
			end
		end
	endgenerate
endmodule
module sync_delay (
	clk,
	din,
	dout
);
	reg _sv2v_0;
	parameter signed [31:0] DELAY_LEN = 16;
	input wire clk;
	input wire din;
	output wire dout;
	generate
		if (DELAY_LEN == 0) begin : GEN_PASS
			assign dout = din;
		end
		else begin : GEN_COUNT
			localparam signed [31:0] NB = ($clog2(DELAY_LEN + 1) > 2 ? $clog2(DELAY_LEN + 1) : 2);
			wire [NB - 1:0] cnt;
			reg [NB - 1:0] cnt_next;
			always @(*) begin
				if (_sv2v_0)
					;
				if (din) begin : sv2v_autoblock_1
					reg signed [NB - 1:0] sv2v_tmp_cast;
					sv2v_tmp_cast = DELAY_LEN;
					cnt_next = sv2v_tmp_cast;
				end
				else if (cnt != {NB {1'sb0}})
					cnt_next = cnt - 1'b1;
				else
					cnt_next = 1'sb0;
			end
			register #(
				.BITWIDTH(NB),
				.USE_RST(0),
				.USE_ENABLE(0),
				.INIT_VAL(0)
			) u_cnt(
				.clk(clk),
				.rst(1'b0),
				.en(1'b1),
				.d(cnt_next),
				.q(cnt)
			);
			function automatic signed [NB - 1:0] sv2v_cast_EFBBB_signed;
				input reg signed [NB - 1:0] inp;
				sv2v_cast_EFBBB_signed = inp;
			endfunction
			assign dout = cnt == sv2v_cast_EFBBB_signed(1);
		end
	endgenerate
	initial _sv2v_0 = 0;
endmodule
module window_delay (
	clk,
	din,
	dout
);
	parameter signed [31:0] DELAY = 10;
	input wire clk;
	input wire din;
	output wire dout;
	initial if (DELAY < 1) begin
		$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Delays/window_delay.sv:64:13 - window_delay.<unnamed_block>.<unnamed_block>\n msg: ", $time, "window_delay: DELAY must be >= 1 (got %0d)", DELAY);
		$finish(1);
	end
	wire rise;
	wire fall;
	wire rise_d;
	wire fall_d;
	edge_detect #(
		.EDGE(0),
		.POLARITY(0)
	) u_posedge(
		.clk(clk),
		.din(din),
		.dout(rise)
	);
	edge_detect #(
		.EDGE(1),
		.POLARITY(0)
	) u_negedge(
		.clk(clk),
		.din(din),
		.dout(fall)
	);
	sync_delay #(.DELAY_LEN(DELAY - 1)) u_rise_dly(
		.clk(clk),
		.din(rise),
		.dout(rise_d)
	);
	sync_delay #(.DELAY_LEN(DELAY - 1)) u_fall_dly(
		.clk(clk),
		.din(fall),
		.dout(fall_d)
	);
	register #(
		.BITWIDTH(1),
		.USE_RST(1),
		.USE_ENABLE(1),
		.INIT_VAL(0)
	) u_reg(
		.clk(clk),
		.rst(fall_d),
		.en(rise_d),
		.d(rise_d),
		.q(dout)
	);
endmodule
module bi_real_unscr_4x (
	clk,
	sync,
	even_re,
	even_im,
	odd_re,
	odd_im,
	en,
	sync_out,
	pol1_out_re,
	pol1_out_im,
	pol2_out_re,
	pol2_out_im,
	pol3_out_re,
	pol3_out_im,
	pol4_out_re,
	pol4_out_im,
	dvalid
);
	reg _sv2v_0;
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] FFT_SIZE = 3;
	parameter signed [31:0] N_BITS = 18;
	parameter signed [31:0] BIN_PT = 17;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] CONV_LATENCY = 1;
	parameter signed [31:0] BRAM_LATENCY = 2;
	parameter signed [31:0] BRAM_MAP = 0;
	parameter signed [31:0] BRAM_DELAYS = 0;
	parameter MAP_DIR = "";
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] DSP48_ADDERS = 0;
	parameter signed [31:0] ASYNC = 0;
	input wire clk;
	input wire sync;
	input wire [(N_INPUTS * N_BITS) - 1:0] even_re;
	input wire [(N_INPUTS * N_BITS) - 1:0] even_im;
	input wire [(N_INPUTS * N_BITS) - 1:0] odd_re;
	input wire [(N_INPUTS * N_BITS) - 1:0] odd_im;
	input wire en;
	output wire sync_out;
	output wire [(N_INPUTS * N_BITS) - 1:0] pol1_out_re;
	output wire [(N_INPUTS * N_BITS) - 1:0] pol1_out_im;
	output wire [(N_INPUTS * N_BITS) - 1:0] pol2_out_re;
	output wire [(N_INPUTS * N_BITS) - 1:0] pol2_out_im;
	output wire [(N_INPUTS * N_BITS) - 1:0] pol3_out_re;
	output wire [(N_INPUTS * N_BITS) - 1:0] pol3_out_im;
	output wire [(N_INPUTS * N_BITS) - 1:0] pol4_out_re;
	output wire [(N_INPUTS * N_BITS) - 1:0] pol4_out_im;
	output wire dvalid;
	localparam signed [31:0] B = N_BITS;
	localparam signed [31:0] W = (2 * B) * N_INPUTS;
	localparam signed [31:0] HALF = 1 << (FFT_SIZE - 1);
	localparam signed [31:0] MAP_LATENCY = (BRAM_MAP != 0 ? 3 : 1);
	localparam signed [31:0] FANOUT_RAW = (FFT_SIZE + $clog2(W)) - 15;
	localparam signed [31:0] FANOUT = (FANOUT_RAW > 0 ? FANOUT_RAW : 0);
	localparam signed [31:0] MS_BRAM = ((BRAM_LATENCY + MAP_LATENCY) + 2) + FANOUT;
	localparam signed [31:0] ORDER_EVEN = (FFT_SIZE == 2 ? 1 : 2);
	localparam signed [31:0] AS = (ASYNC != 0 ? 1 : 0);
	generate
		if (FFT_SIZE < 2) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/Internal/bi_real_unscr_4x.sv:173:23 - bi_real_unscr_4x.genblk1\n msg: ", "bi_real_unscr_4x: FFT_SIZE must be >= 2");
				$finish(1);
			end
		end
	endgenerate
	function automatic [W - 1:0] pack;
		input reg [(N_INPUTS * B) - 1:0] re;
		input reg [(N_INPUTS * B) - 1:0] im;
		reg [W - 1:0] w;
		begin
			begin : sv2v_autoblock_1
				reg signed [31:0] n;
				for (n = 0; n < N_INPUTS; n = n + 1)
					begin
						w[(2 * n) * B+:B] = re[((N_INPUTS - 1) - n) * B+:B];
						w[((2 * n) + 1) * B+:B] = im[((N_INPUTS - 1) - n) * B+:B];
					end
			end
			pack = w;
		end
	endfunction
	wire [W - 1:0] even_w;
	wire [W - 1:0] odd_w;
	assign even_w = pack(even_re, even_im);
	assign odd_w = pack(odd_re, odd_im);
	wire [W - 1:0] reo_e;
	wire [W - 1:0] reo_o;
	wire [W - 1:0] odd_d;
	wire [W - 1:0] mux [0:3];
	wire reo_sync;
	wire val_e;
	wire val_o;
	reorder #(
		.N_INPUTS(1),
		.N_BITS(W),
		.MAP_LEN(HALF),
		.ORDER(ORDER_EVEN),
		.MAP_INIT_FILE({MAP_DIR, "map_even.mem"}),
		.MAP_LATENCY(MAP_LATENCY),
		.BRAM_LATENCY(BRAM_LATENCY),
		.FANOUT_LATENCY(FANOUT),
		.BRAM_MAP(BRAM_MAP),
		.PLATFORM(PLATFORM)
	) u_reorder_even(
		.clk(clk),
		.sync(sync),
		.en((AS != 0 ? en : 1'b1)),
		.din({even_w}),
		.sync_out(reo_sync),
		.valid(val_e),
		.dout(reo_e)
	);
	reorder #(
		.N_INPUTS(1),
		.N_BITS(W),
		.MAP_LEN(HALF),
		.ORDER(2),
		.MAP_INIT_FILE({MAP_DIR, "map_odd.mem"}),
		.MAP_LATENCY(MAP_LATENCY),
		.BRAM_LATENCY(BRAM_LATENCY),
		.FANOUT_LATENCY(FANOUT),
		.BRAM_MAP(BRAM_MAP),
		.PLATFORM(PLATFORM)
	) u_reorder_odd(
		.clk(clk),
		.sync(sync),
		.en((AS != 0 ? en : 1'b1)),
		.din({odd_w}),
		.sync_out(),
		.valid(val_o),
		.dout(reo_o)
	);
	delay_srl #(
		.BITWIDTH(W),
		.DELAY_LEN(1),
		.USE_ENABLE(1),
		.USE_RST(0)
	) u_d0(
		.clk(clk),
		.rst(1'b0),
		.en((AS != 0 ? val_o : 1'b1)),
		.din(reo_o[0+:W]),
		.dout(odd_d)
	);
	wire [FFT_SIZE - 1:0] count;
	wire r0;
	wire r1;
	localparam [0:0] sv2v_pd_u_count_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_count_NBITS = FFT_SIZE;
	localparam [sv2v_pd_u_count_NBITS - 1:0] sv2v_pd_u_count_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_count_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(FFT_SIZE),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(AS)
	) u_count(
		.load(sv2v_pd_u_count_load),
		.din(sv2v_pd_u_count_din),
		.up(sv2v_pd_u_count_up),
		.clk(clk),
		.rst((AS != 0 ? reo_sync & val_e : reo_sync)),
		.enable((AS != 0 ? val_e : 1'b1)),
		.dout(count)
	);
	function automatic signed [FFT_SIZE - 1:0] sv2v_cast_36B83_signed;
		input reg signed [FFT_SIZE - 1:0] inp;
		sv2v_cast_36B83_signed = inp;
	endfunction
	localparam reg sv2v_pd_u_r0_en = 1'b1;
	relational #(
		.NBITS(FFT_SIZE),
		.COMP(0),
		.LATENCY(0)
	) u_r0(
		.en(sv2v_pd_u_r0_en),
		.clk(clk),
		.a(sv2v_cast_36B83_signed(HALF)),
		.b(count),
		.out(r0)
	);
	localparam reg sv2v_pd_u_r1_en = 1'b1;
	relational #(
		.NBITS(FFT_SIZE),
		.COMP(0),
		.LATENCY(0)
	) u_r1(
		.en(sv2v_pd_u_r1_en),
		.clk(clk),
		.a(count),
		.b(sv2v_cast_36B83_signed(0)),
		.out(r1)
	);
	localparam reg sv2v_pd_u_mux0_en = 1'b1;
	multiplexer #(
		.NBITS(W),
		.NINPUTS(2),
		.LATENCY(1)
	) u_mux0(
		.en(sv2v_pd_u_mux0_en),
		.clk(clk),
		.din({reo_e[0+:W], odd_d}),
		.sel(r0),
		.dout(mux[0])
	);
	localparam reg sv2v_pd_u_mux1_en = 1'b1;
	multiplexer #(
		.NBITS(W),
		.NINPUTS(2),
		.LATENCY(1)
	) u_mux1(
		.en(sv2v_pd_u_mux1_en),
		.clk(clk),
		.din({odd_d, reo_e[0+:W]}),
		.sel(r1),
		.dout(mux[1])
	);
	localparam reg sv2v_pd_u_mux2_en = 1'b1;
	multiplexer #(
		.NBITS(W),
		.NINPUTS(2),
		.LATENCY(1)
	) u_mux2(
		.en(sv2v_pd_u_mux2_en),
		.clk(clk),
		.din({reo_e[0+:W], odd_d}),
		.sel(r1),
		.dout(mux[2])
	);
	localparam reg sv2v_pd_u_mux3_en = 1'b1;
	multiplexer #(
		.NBITS(W),
		.NINPUTS(2),
		.LATENCY(1)
	) u_mux3(
		.en(sv2v_pd_u_mux3_en),
		.clk(clk),
		.din({odd_d, reo_e[0+:W]}),
		.sel(r0),
		.dout(mux[3])
	);
	wire [(N_INPUTS * B) - 1:0] m_re [0:3];
	wire [(N_INPUTS * B) - 1:0] m_im [0:3];
	wire [(N_INPUTS * B) - 1:0] h_re [0:1][0:1];
	wire [(N_INPUTS * B) - 1:0] h_im [0:1][0:1];
	wire d1;
	wire h_misc [0:1];
	wire den;
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(1)
	) u_d1(
		.clk(clk),
		.din(val_e),
		.dout(d1)
	);
	genvar _gv_i_5;
	generate
		for (_gv_i_5 = 0; _gv_i_5 < 4; _gv_i_5 = _gv_i_5 + 1) begin : GEN_UNPACK
			localparam i = _gv_i_5;
			genvar _gv_n_1;
			for (_gv_n_1 = 0; _gv_n_1 < N_INPUTS; _gv_n_1 = _gv_n_1 + 1) begin : GEN_LANE
				localparam n = _gv_n_1;
				assign m_re[i][((N_INPUTS - 1) - n) * B+:B] = mux[i][(2 * n) * B+:B];
				assign m_im[i][((N_INPUTS - 1) - n) * B+:B] = mux[i][((2 * n) + 1) * B+:B];
			end
		end
	endgenerate
	genvar _gv_h_1;
	generate
		for (_gv_h_1 = 0; _gv_h_1 < 2; _gv_h_1 = _gv_h_1 + 1) begin : GEN_HILBERT
			localparam h = _gv_h_1;
			wire [(N_INPUTS * B) - 1:0] e_re;
			wire [(N_INPUTS * B) - 1:0] e_im;
			wire [(N_INPUTS * B) - 1:0] o_re_h;
			wire [(N_INPUTS * B) - 1:0] o_im_h;
			hilbert #(
				.N_INPUTS(N_INPUTS),
				.BIT_WIDTH(B),
				.BIN_PT_IN(BIN_PT),
				.ADD_LATENCY(ADD_LATENCY),
				.CONV_LATENCY(CONV_LATENCY),
				.MISC(AS)
			) u_hilbert(
				.clk(clk),
				.a_re(m_re[2 * h]),
				.a_im(m_im[2 * h]),
				.b_re(m_re[(2 * h) + 1]),
				.b_im(m_im[(2 * h) + 1]),
				.misci(d1),
				.even_re(e_re),
				.even_im(e_im),
				.odd_re(o_re_h),
				.odd_im(o_im_h),
				.misco(h_misc[h])
			);
			genvar _gv_n_2;
			for (_gv_n_2 = 0; _gv_n_2 < N_INPUTS; _gv_n_2 = _gv_n_2 + 1) begin : GEN_DD
				localparam n = _gv_n_2;
				pipeline #(
					.BITWIDTH(4 * B),
					.CSP_LATENCY(AS)
				) u_dd(
					.clk(clk),
					.din({e_re[((N_INPUTS - 1) - n) * B+:B], e_im[((N_INPUTS - 1) - n) * B+:B], o_re_h[((N_INPUTS - 1) - n) * B+:B], o_im_h[((N_INPUTS - 1) - n) * B+:B]}),
					.dout({h_re[h][0][((N_INPUTS - 1) - n) * B+:B], h_im[h][0][((N_INPUTS - 1) - n) * B+:B], h_re[h][1][((N_INPUTS - 1) - n) * B+:B], h_im[h][1][((N_INPUTS - 1) - n) * B+:B]})
				);
			end
		end
	endgenerate
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(1)
	) u_den(
		.clk(clk),
		.din(h_misc[0]),
		.dout(den)
	);
	wire den_en = (AS != 0 ? den : 1'b1);
	wire [W - 1:0] h0_w [0:1];
	wire [W - 1:0] h1_w [0:1];
	wire [W - 1:0] dly_w [0:1];
	wire [(4 * W) - 1:0] ch_w;
	wire sync_d2;
	wire ms_sync;
	genvar _gv_o_1;
	generate
		for (_gv_o_1 = 0; _gv_o_1 < 2; _gv_o_1 = _gv_o_1 + 1) begin : GEN_DELAY
			localparam o = _gv_o_1;
			assign h0_w[o] = pack(h_re[0][o], h_im[0][o]);
			assign h1_w[o] = pack(h_re[1][o], h_im[1][o]);
			if ((BRAM_DELAYS != 0) || (HALF > 52)) begin : GEN_BRAM
				delay_bram #(
					.BITWIDTH(W),
					.DELAY_LEN(HALF),
					.BRAM_LATENCY((BRAM_DELAYS != 0 ? BRAM_LATENCY : 2)),
					.ASYNC(AS),
					.PLATFORM(PLATFORM)
				) u_delay(
					.clk(clk),
					.din(h0_w[o]),
					.en(den_en),
					.dout(dly_w[o])
				);
			end
			else begin : GEN_SRL
				delay_srl #(
					.BITWIDTH(W),
					.DELAY_LEN(HALF),
					.USE_ENABLE(1),
					.USE_RST(0)
				) u_delay(
					.clk(clk),
					.rst(1'b0),
					.en(den_en),
					.din(h0_w[o]),
					.dout(dly_w[o])
				);
			end
		end
	endgenerate
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(((ADD_LATENCY + CONV_LATENCY) + 1) + AS)
	) u_d2(
		.clk(clk),
		.din(reo_sync),
		.dout(sync_d2)
	);
	wire sync_dl;
	generate
		if ((HALF > 52) && (AS == 0)) begin : GEN_SYNC_DELAY
			sync_delay #(.DELAY_LEN(HALF)) u_sync_delay(
				.clk(clk),
				.din(sync_d2),
				.dout(sync_dl)
			);
		end
		else if (HALF > 52) begin : GEN_SYNC_DELAY_EN
			localparam signed [31:0] SB = ($clog2(HALF + 1) > 2 ? $clog2(HALF + 1) : 2);
			wire [SB - 1:0] scnt;
			reg [SB - 1:0] scnt_next;
			always @(*) begin
				if (_sv2v_0)
					;
				if (sync_d2) begin : sv2v_autoblock_2
					reg signed [SB - 1:0] sv2v_tmp_cast;
					sv2v_tmp_cast = HALF;
					scnt_next = sv2v_tmp_cast;
				end
				else if (den && (scnt != {SB {1'sb0}}))
					scnt_next = scnt - 1'b1;
				else
					scnt_next = scnt;
			end
			register #(
				.BITWIDTH(SB),
				.USE_RST(0),
				.USE_ENABLE(0),
				.INIT_VAL(0)
			) u_scnt(
				.clk(clk),
				.rst(1'b0),
				.en(1'b1),
				.d(scnt_next),
				.q(scnt)
			);
			function automatic signed [SB - 1:0] sv2v_cast_C2F86_signed;
				input reg signed [SB - 1:0] inp;
				sv2v_cast_C2F86_signed = inp;
			endfunction
			assign sync_dl = scnt == sv2v_cast_C2F86_signed(1);
		end
		else begin : GEN_SYNC_SRL
			delay_srl #(
				.BITWIDTH(1),
				.DELAY_LEN(HALF),
				.USE_ENABLE(1),
				.USE_RST(0)
			) u_sync_delay(
				.clk(clk),
				.rst(1'b0),
				.en(den_en),
				.din(sync_d2),
				.dout(sync_dl)
			);
		end
	endgenerate
	assign ms_sync = (AS != 0 ? sync_dl & den : sync_dl);
	assign ch_w = {dly_w[0], dly_w[1], h1_w[0], h1_w[1]};
	wire [(4 * W) - 1:0] reo_out;
	wire [W - 1:0] reo_out_d [0:3];
	wire val_out;
	wire [(N_INPUTS * B) - 1:0] c_re [0:3];
	wire [(N_INPUTS * B) - 1:0] c_im [0:3];
	wire [(N_INPUTS * B) - 1:0] r_re [0:3];
	wire [(N_INPUTS * B) - 1:0] r_im [0:3];
	wire [(N_INPUTS * B) - 1:0] o_re [0:3];
	wire [(N_INPUTS * B) - 1:0] o_im [0:3];
	reorder #(
		.N_INPUTS(4),
		.N_BITS(W),
		.MAP_LEN(HALF),
		.ORDER(2),
		.MAP_INIT_FILE({MAP_DIR, "map_out.mem"}),
		.MAP_LATENCY(MAP_LATENCY),
		.BRAM_LATENCY(BRAM_LATENCY),
		.FANOUT_LATENCY(FANOUT),
		.BRAM_MAP(BRAM_MAP),
		.PLATFORM(PLATFORM)
	) u_reorder_out(
		.clk(clk),
		.sync(ms_sync),
		.en(den_en),
		.din(ch_w),
		.sync_out(),
		.valid(val_out),
		.dout(reo_out)
	);
	genvar _gv_i_6;
	generate
		for (_gv_i_6 = 0; _gv_i_6 < 4; _gv_i_6 = _gv_i_6 + 1) begin : GEN_CH
			localparam i = _gv_i_6;
			delay_srl #(
				.BITWIDTH(W),
				.DELAY_LEN(1),
				.USE_ENABLE(1),
				.USE_RST(0)
			) u_d(
				.clk(clk),
				.rst(1'b0),
				.en((AS != 0 ? val_out : 1'b1)),
				.din(reo_out[(3 - i) * W+:W]),
				.dout(reo_out_d[i])
			);
			genvar _gv_n_3;
			for (_gv_n_3 = 0; _gv_n_3 < N_INPUTS; _gv_n_3 = _gv_n_3 + 1) begin : GEN_LANE
				localparam n = _gv_n_3;
				assign c_re[i][((N_INPUTS - 1) - n) * B+:B] = ch_w[((3 - i) * W) + ((2 * n) * B)+:B];
				assign c_im[i][((N_INPUTS - 1) - n) * B+:B] = ch_w[((3 - i) * W) + (((2 * n) + 1) * B)+:B];
				assign r_re[i][((N_INPUTS - 1) - n) * B+:B] = reo_out_d[i][(2 * n) * B+:B];
				assign r_im[i][((N_INPUTS - 1) - n) * B+:B] = reo_out_d[i][((2 * n) + 1) * B+:B];
			end
		end
	endgenerate
	mirror_spectrum #(
		.N_INPUTS(N_INPUTS),
		.FFT_SIZE(FFT_SIZE),
		.INPUT_BITWIDTH(B),
		.BIN_PT_IN(BIN_PT),
		.BRAM_LATENCY(MS_BRAM),
		.NEGATE_LATENCY(0),
		.NEGATE_MODE(0),
		.ASYNC(ASYNC)
	) u_mirror_spectrum(
		.clk(clk),
		.sync(ms_sync),
		.en(den_en),
		.din0_re(c_re[0]),
		.din0_im(c_im[0]),
		.reo_in0_re(r_re[0]),
		.reo_in0_im(r_im[0]),
		.din1_re(c_re[1]),
		.din1_im(c_im[1]),
		.reo_in1_re(r_re[1]),
		.reo_in1_im(r_im[1]),
		.din2_re(c_re[2]),
		.din2_im(c_im[2]),
		.reo_in2_re(r_re[2]),
		.reo_in2_im(r_im[2]),
		.din3_re(c_re[3]),
		.din3_im(c_im[3]),
		.reo_in3_re(r_re[3]),
		.reo_in3_im(r_im[3]),
		.sync_out(sync_out),
		.dout0_re(o_re[0]),
		.dout0_im(o_im[0]),
		.dout1_re(o_re[1]),
		.dout1_im(o_im[1]),
		.dout2_re(o_re[2]),
		.dout2_im(o_im[2]),
		.dout3_re(o_re[3]),
		.dout3_im(o_im[3]),
		.dvalid(dvalid)
	);
	assign pol1_out_re = o_re[0];
	assign pol1_out_im = o_im[0];
	assign pol2_out_re = o_re[1];
	assign pol2_out_im = o_im[1];
	assign pol3_out_re = o_re[2];
	assign pol3_out_im = o_im[2];
	assign pol4_out_re = o_re[3];
	assign pol4_out_im = o_im[3];
	initial _sv2v_0 = 0;
endmodule
module complex_conj (
	clk,
	din_re,
	din_im,
	dout_re,
	dout_im
);
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] N_BITS = 18;
	parameter signed [31:0] BIN_PT = 17;
	parameter signed [31:0] CSP_LATENCY = 1;
	parameter signed [31:0] OVERFLOW = 0;
	input wire clk;
	input wire [(N_INPUTS * N_BITS) - 1:0] din_re;
	input wire [(N_INPUTS * N_BITS) - 1:0] din_im;
	output wire [(N_INPUTS * N_BITS) - 1:0] dout_re;
	output wire [(N_INPUTS * N_BITS) - 1:0] dout_im;
	genvar _gv_n_4;
	generate
		for (_gv_n_4 = 0; _gv_n_4 < N_INPUTS; _gv_n_4 = _gv_n_4 + 1) begin : GEN_LANE
			localparam n = _gv_n_4;
			pipeline #(
				.BITWIDTH(N_BITS),
				.CSP_LATENCY(CSP_LATENCY)
			) u_real_delay(
				.clk(clk),
				.din(din_re[((N_INPUTS - 1) - n) * N_BITS+:N_BITS]),
				.dout(dout_re[((N_INPUTS - 1) - n) * N_BITS+:N_BITS])
			);
			localparam signed [31:0] sv2v_pd_u_imag_negate_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_imag_negate_MISC_WIDTH - 1:0] sv2v_pd_u_imag_negate_misci = 1'sb0;
			negate #(
				.N_BITS_IN(N_BITS),
				.BIN_PT_IN(BIN_PT),
				.TYPE_IN(1),
				.N_BITS_OUT(N_BITS),
				.BIN_PT_OUT(BIN_PT),
				.TYPE_OUT(1),
				.QUANTIZATION(0),
				.OVERFLOW(OVERFLOW),
				.CSP_LATENCY(CSP_LATENCY)
			) u_imag_negate(
				.misci(sv2v_pd_u_imag_negate_misci),
				.clk(clk),
				.din(din_im[((N_INPUTS - 1) - n) * N_BITS+:N_BITS]),
				.dout(dout_im[((N_INPUTS - 1) - n) * N_BITS+:N_BITS]),
				.misco()
			);
		end
	endgenerate
endmodule
module hilbert (
	clk,
	a_re,
	a_im,
	b_re,
	b_im,
	misci,
	even_re,
	even_im,
	odd_re,
	odd_im,
	misco
);
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] BIT_WIDTH = 18;
	parameter signed [31:0] BIN_PT_IN = 17;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] CONV_LATENCY = 1;
	parameter signed [31:0] MISC = 0;
	parameter signed [31:0] MISC_WIDTH = 1;
	input wire clk;
	input wire [(N_INPUTS * BIT_WIDTH) - 1:0] a_re;
	input wire [(N_INPUTS * BIT_WIDTH) - 1:0] a_im;
	input wire [(N_INPUTS * BIT_WIDTH) - 1:0] b_re;
	input wire [(N_INPUTS * BIT_WIDTH) - 1:0] b_im;
	input wire [MISC_WIDTH - 1:0] misci;
	output wire [(N_INPUTS * BIT_WIDTH) - 1:0] even_re;
	output wire [(N_INPUTS * BIT_WIDTH) - 1:0] even_im;
	output wire [(N_INPUTS * BIT_WIDTH) - 1:0] odd_re;
	output wire [(N_INPUTS * BIT_WIDTH) - 1:0] odd_im;
	output wire [MISC_WIDTH - 1:0] misco;
	localparam signed [31:0] BW = BIT_WIDTH;
	genvar _gv_n_5;
	generate
		for (_gv_n_5 = 0; _gv_n_5 < N_INPUTS; _gv_n_5 = _gv_n_5 + 1) begin : GEN_LANE
			localparam n = _gv_n_5;
			wire [(4 * BW) - 1:0] op_a;
			wire [(4 * BW) - 1:0] op_b;
			wire [BW - 1:0] res [0:3];
			wire [BW:0] sum [0:3];
			assign op_a = {a_re[((N_INPUTS - 1) - n) * BIT_WIDTH+:BIT_WIDTH], b_re[((N_INPUTS - 1) - n) * BIT_WIDTH+:BIT_WIDTH], a_im[((N_INPUTS - 1) - n) * BIT_WIDTH+:BIT_WIDTH], a_im[((N_INPUTS - 1) - n) * BIT_WIDTH+:BIT_WIDTH]};
			assign op_b = {b_re[((N_INPUTS - 1) - n) * BIT_WIDTH+:BIT_WIDTH], a_re[((N_INPUTS - 1) - n) * BIT_WIDTH+:BIT_WIDTH], b_im[((N_INPUTS - 1) - n) * BIT_WIDTH+:BIT_WIDTH], b_im[((N_INPUTS - 1) - n) * BIT_WIDTH+:BIT_WIDTH]};
			genvar _gv_i_7;
			for (_gv_i_7 = 0; _gv_i_7 < 4; _gv_i_7 = _gv_i_7 + 1) begin : GEN_OP
				localparam i = _gv_i_7;
				localparam signed [31:0] sv2v_pd_u_addsub_MISC_WIDTH = 1;
				localparam reg [sv2v_pd_u_addsub_MISC_WIDTH - 1:0] sv2v_pd_u_addsub_misci = 1'sb0;
				localparam reg sv2v_pd_u_addsub_en = 1'b1;
				adder_subtractor #(
					.N_BITS_A(BW),
					.BIN_PT_A(BIN_PT_IN),
					.TYPE_A(1),
					.N_BITS_B(BW),
					.BIN_PT_B(BIN_PT_IN),
					.TYPE_B(1),
					.N_BITS_OUT(BW + 1),
					.BIN_PT_OUT(BIN_PT_IN),
					.TYPE_OUT(1),
					.OPMODE(((i == 1) || (i == 2) ? 1 : 0)),
					.QUANTIZATION(0),
					.OVERFLOW(0),
					.CSP_LATENCY(ADD_LATENCY)
				) u_addsub(
					.misci(sv2v_pd_u_addsub_misci),
					.en(sv2v_pd_u_addsub_en),
					.clk(clk),
					.a(op_a[(3 - i) * BW+:BW]),
					.b(op_b[(3 - i) * BW+:BW]),
					.dout(sum[i]),
					.misco(),
					.dvalid()
				);
				localparam signed [31:0] sv2v_pd_u_convert_MISC_WIDTH = 1;
				localparam reg [sv2v_pd_u_convert_MISC_WIDTH - 1:0] sv2v_pd_u_convert_misci = 1'sb0;
				convert #(
					.N_BITS_IN(BW + 1),
					.BIN_PT_IN(BIN_PT_IN + 1),
					.TYPE_IN(1),
					.N_BITS_OUT(BW),
					.BIN_PT_OUT(BIN_PT_IN),
					.TYPE_OUT(1),
					.QUANTIZATION(2),
					.OVERFLOW(0),
					.CSP_LATENCY(CONV_LATENCY)
				) u_convert(
					.misci(sv2v_pd_u_convert_misci),
					.clk(clk),
					.din(sum[i]),
					.dout(res[i]),
					.overflow(),
					.misco()
				);
			end
			assign even_re[((N_INPUTS - 1) - n) * BIT_WIDTH+:BIT_WIDTH] = res[0];
			assign even_im[((N_INPUTS - 1) - n) * BIT_WIDTH+:BIT_WIDTH] = res[2];
			assign odd_re[((N_INPUTS - 1) - n) * BIT_WIDTH+:BIT_WIDTH] = res[3];
			assign odd_im[((N_INPUTS - 1) - n) * BIT_WIDTH+:BIT_WIDTH] = res[1];
		end
		if (MISC != 0) begin : GEN_MISC
			localparam [0:0] sv2v_pd_u_misc_rst = 1'b0;
			localparam [0:0] sv2v_pd_u_misc_en = 1'b1;
			delay #(
				.LATENCY(ADD_LATENCY + CONV_LATENCY),
				.BITWIDTH(MISC_WIDTH)
			) u_misc(
				.rst(sv2v_pd_u_misc_rst),
				.en(sv2v_pd_u_misc_en),
				.clk(clk),
				.din(misci),
				.dout(misco)
			);
		end
		else begin : GEN_NO_MISC
			assign misco = 1'sb0;
		end
	endgenerate
endmodule
module mirror_spectrum (
	clk,
	sync,
	din0_re,
	din0_im,
	reo_in0_re,
	reo_in0_im,
	din1_re,
	din1_im,
	reo_in1_re,
	reo_in1_im,
	din2_re,
	din2_im,
	reo_in2_re,
	reo_in2_im,
	din3_re,
	din3_im,
	reo_in3_re,
	reo_in3_im,
	en,
	sync_out,
	dout0_re,
	dout0_im,
	dout1_re,
	dout1_im,
	dout2_re,
	dout2_im,
	dout3_re,
	dout3_im,
	dvalid
);
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] FFT_SIZE = 8;
	parameter signed [31:0] INPUT_BITWIDTH = 18;
	parameter signed [31:0] BIN_PT_IN = 17;
	parameter signed [31:0] BRAM_LATENCY = 2;
	parameter signed [31:0] NEGATE_LATENCY = 1;
	parameter signed [31:0] NEGATE_MODE = 0;
	parameter signed [31:0] ASYNC = 0;
	input wire clk;
	input wire sync;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] din0_re;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] din0_im;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] reo_in0_re;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] reo_in0_im;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] din1_re;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] din1_im;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] reo_in1_re;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] reo_in1_im;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] din2_re;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] din2_im;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] reo_in2_re;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] reo_in2_im;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] din3_re;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] din3_im;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] reo_in3_re;
	input wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] reo_in3_im;
	input wire en;
	output wire sync_out;
	output wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] dout0_re;
	output wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] dout0_im;
	output wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] dout1_re;
	output wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] dout1_im;
	output wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] dout2_re;
	output wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] dout2_im;
	output wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] dout3_re;
	output wire [(N_INPUTS * INPUT_BITWIDTH) - 1:0] dout3_im;
	output wire dvalid;
	localparam signed [31:0] BW = INPUT_BITWIDTH;
	localparam signed [31:0] REP = $clog2(N_INPUTS);
	localparam signed [31:0] DLY = (1 + BRAM_LATENCY) + NEGATE_LATENCY;
	localparam signed [31:0] CC = (NEGATE_MODE == 1 ? 3 : NEGATE_LATENCY);
	localparam signed [31:0] HALF = 1 << (FFT_SIZE - 1);
	generate
		if (FFT_SIZE < 1) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/Internal/mirror_spectrum.sv:135:24 - mirror_spectrum.genblk1\n msg: ", "mirror_spectrum: FFT_SIZE must be >= 1");
				$finish(1);
			end
		end
		if (DLY < REP) begin : genblk2
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/Internal/mirror_spectrum.sv:136:24 - mirror_spectrum.genblk2\n msg: ", "mirror_spectrum: 1 + BRAM_LATENCY + NEGATE_LATENCY < ceil(log2(N_INPUTS))");
				$finish(1);
			end
		end
	endgenerate
	wire [((4 * N_INPUTS) * BW) - 1:0] din_re;
	wire [((4 * N_INPUTS) * BW) - 1:0] din_im;
	wire [((4 * N_INPUTS) * BW) - 1:0] reo_re;
	wire [((4 * N_INPUTS) * BW) - 1:0] reo_im;
	wire [(N_INPUTS * BW) - 1:0] out_re [0:3];
	wire [(N_INPUTS * BW) - 1:0] out_im [0:3];
	assign din_re = {din0_re, din1_re, din2_re, din3_re};
	assign din_im = {din0_im, din1_im, din2_im, din3_im};
	assign reo_re = {reo_in0_re, reo_in1_re, reo_in2_re, reo_in3_re};
	assign reo_im = {reo_in0_im, reo_in1_im, reo_in2_im, reo_in3_im};
	assign dout0_re = out_re[0];
	assign dout0_im = out_im[0];
	assign dout1_re = out_re[1];
	assign dout1_im = out_im[1];
	assign dout2_re = out_re[2];
	assign dout2_im = out_im[2];
	assign dout3_re = out_re[3];
	assign dout3_im = out_im[3];
	wire sync0;
	wire upper;
	wire sel;
	wire en0;
	wire en1;
	wire [FFT_SIZE - 1:0] cnt;
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(DLY - REP)
	) u_sync_delay0(
		.clk(clk),
		.din(sync),
		.dout(sync0)
	);
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(1 + REP)
	) u_sync_delay1(
		.clk(clk),
		.din(sync0),
		.dout(sync_out)
	);
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(DLY - REP)
	) u_en_delay0(
		.clk(clk),
		.din(en),
		.dout(en0)
	);
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(1 + REP)
	) u_en_delay1(
		.clk(clk),
		.din(en0),
		.dout(en1)
	);
	assign dvalid = (ASYNC != 0 ? en1 : 1'b0);
	localparam [0:0] sv2v_pd_u_counter_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_counter_NBITS = FFT_SIZE;
	localparam [sv2v_pd_u_counter_NBITS - 1:0] sv2v_pd_u_counter_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_counter_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(FFT_SIZE),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE((ASYNC != 0 ? 1 : 0))
	) u_counter(
		.load(sv2v_pd_u_counter_load),
		.din(sv2v_pd_u_counter_din),
		.up(sv2v_pd_u_counter_up),
		.clk(clk),
		.rst(sync0),
		.enable((ASYNC != 0 ? en0 : 1'b1)),
		.dout(cnt)
	);
	function automatic signed [FFT_SIZE - 1:0] sv2v_cast_36B83_signed;
		input reg signed [FFT_SIZE - 1:0] inp;
		sv2v_cast_36B83_signed = inp;
	endfunction
	localparam reg sv2v_pd_u_relational_en = 1'b1;
	relational #(
		.NBITS(FFT_SIZE),
		.COMP(3),
		.LATENCY(0)
	) u_relational(
		.en(sv2v_pd_u_relational_en),
		.clk(clk),
		.a(cnt),
		.b(sv2v_cast_36B83_signed(HALF)),
		.out(upper)
	);
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(REP)
	) u_sel_replicate(
		.clk(clk),
		.din(upper),
		.dout(sel)
	);
	genvar _gv_i_8;
	generate
		for (_gv_i_8 = 0; _gv_i_8 < 4; _gv_i_8 = _gv_i_8 + 1) begin : GEN_CH
			localparam i = _gv_i_8;
			wire [(N_INPUTS * BW) - 1:0] conj_re;
			wire [(N_INPUTS * BW) - 1:0] conj_im;
			complex_conj #(
				.N_INPUTS(N_INPUTS),
				.N_BITS(BW),
				.BIN_PT(BIN_PT_IN),
				.CSP_LATENCY(CC),
				.OVERFLOW(0)
			) u_complex_conj(
				.clk(clk),
				.din_re(reo_re[BW * ((3 - i) * N_INPUTS)+:BW * N_INPUTS]),
				.din_im(reo_im[BW * ((3 - i) * N_INPUTS)+:BW * N_INPUTS]),
				.dout_re(conj_re),
				.dout_im(conj_im)
			);
			genvar _gv_n_6;
			for (_gv_n_6 = 0; _gv_n_6 < N_INPUTS; _gv_n_6 = _gv_n_6 + 1) begin : GEN_LANE
				localparam n = _gv_n_6;
				wire [BW - 1:0] d_re;
				wire [BW - 1:0] d_im;
				pipeline #(
					.BITWIDTH(BW),
					.CSP_LATENCY(DLY)
				) u_delay_re(
					.clk(clk),
					.din(din_re[(((3 - i) * N_INPUTS) + ((N_INPUTS - 1) - n)) * BW+:BW]),
					.dout(d_re)
				);
				pipeline #(
					.BITWIDTH(BW),
					.CSP_LATENCY(DLY)
				) u_delay_im(
					.clk(clk),
					.din(din_im[(((3 - i) * N_INPUTS) + ((N_INPUTS - 1) - n)) * BW+:BW]),
					.dout(d_im)
				);
				localparam reg sv2v_pd_u_dmux_re_en = 1'b1;
				multiplexer #(
					.NBITS(BW),
					.NINPUTS(2),
					.LATENCY(1)
				) u_dmux_re(
					.en(sv2v_pd_u_dmux_re_en),
					.clk(clk),
					.din({d_re, conj_re[((N_INPUTS - 1) - n) * BW+:BW]}),
					.sel(sel),
					.dout(out_re[i][((N_INPUTS - 1) - n) * BW+:BW])
				);
				localparam reg sv2v_pd_u_dmux_im_en = 1'b1;
				multiplexer #(
					.NBITS(BW),
					.NINPUTS(2),
					.LATENCY(1)
				) u_dmux_im(
					.en(sv2v_pd_u_dmux_im_en),
					.clk(clk),
					.din({d_im, conj_im[((N_INPUTS - 1) - n) * BW+:BW]}),
					.sel(sel),
					.dout(out_im[i][((N_INPUTS - 1) - n) * BW+:BW])
				);
			end
		end
	endgenerate
endmodule
module twiddle_coeff_0 (
	clk,
	ai_re,
	ai_im,
	bi_re,
	bi_im,
	sync_in,
	ao_re,
	ao_im,
	bwo_re,
	bwo_im,
	en,
	sync_out,
	dvalid
);
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] INPUT_BIT_WIDTH = 18;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] BRAM_LATENCY = 1;
	parameter signed [31:0] CONV_LATENCY = 1;
	parameter signed [31:0] ASYNC = 0;
	input wire clk;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ai_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ai_im;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bi_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bi_im;
	input wire sync_in;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ao_re;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ao_im;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bwo_re;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bwo_im;
	input wire en;
	output wire sync_out;
	output wire dvalid;
	localparam signed [31:0] LATENCY = ((1 + MULT_LATENCY) + ADD_LATENCY) + CONV_LATENCY;
	generate
		if (ASYNC != 0) begin : GEN_DVALID
			localparam [0:0] sv2v_pd_u_dvalid_rst = 1'b0;
			localparam [0:0] sv2v_pd_u_dvalid_en = 1'b1;
			delay #(
				.LATENCY(LATENCY),
				.BITWIDTH(1)
			) u_dvalid(
				.rst(sv2v_pd_u_dvalid_rst),
				.en(sv2v_pd_u_dvalid_en),
				.clk(clk),
				.din(en),
				.dout(dvalid)
			);
		end
		else begin : GEN_NO_DVALID
			assign dvalid = 1'b0;
		end
	endgenerate
	genvar _gv_n_7;
	generate
		for (_gv_n_7 = 0; _gv_n_7 < N_INPUTS; _gv_n_7 = _gv_n_7 + 1) begin : GEN_LANE
			localparam n = _gv_n_7;
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(LATENCY)
			) u_a_re(
				.clk(clk),
				.din(ai_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(ao_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH])
			);
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(LATENCY)
			) u_a_im(
				.clk(clk),
				.din(ai_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(ao_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH])
			);
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(LATENCY)
			) u_b_re(
				.clk(clk),
				.din(bi_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(bwo_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH])
			);
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(LATENCY)
			) u_b_im(
				.clk(clk),
				.din(bi_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(bwo_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH])
			);
		end
	endgenerate
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(LATENCY)
	) u_sync(
		.clk(clk),
		.din(sync_in),
		.dout(sync_out)
	);
endmodule
module twiddle_coeff_1 (
	clk,
	ai_re,
	ai_im,
	bi_re,
	bi_im,
	sync_in,
	ao_re,
	ao_im,
	bwo_re,
	bwo_im,
	en,
	sync_out,
	dvalid
);
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] INPUT_BIT_WIDTH = 18;
	parameter signed [31:0] BIN_PT_IN = 17;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] BRAM_LATENCY = 1;
	parameter signed [31:0] CONV_LATENCY = 1;
	parameter signed [31:0] ASYNC = 0;
	input wire clk;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ai_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ai_im;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bi_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bi_im;
	input wire sync_in;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ao_re;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ao_im;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bwo_re;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bwo_im;
	input wire en;
	output wire sync_out;
	output wire dvalid;
	localparam signed [31:0] LATENCY = ((1 + MULT_LATENCY) + ADD_LATENCY) + CONV_LATENCY;
	generate
		if (ASYNC != 0) begin : GEN_DVALID
			localparam [0:0] sv2v_pd_u_dvalid_rst = 1'b0;
			localparam [0:0] sv2v_pd_u_dvalid_en = 1'b1;
			delay #(
				.LATENCY(LATENCY),
				.BITWIDTH(1)
			) u_dvalid(
				.rst(sv2v_pd_u_dvalid_rst),
				.en(sv2v_pd_u_dvalid_en),
				.clk(clk),
				.din(en),
				.dout(dvalid)
			);
		end
		else begin : GEN_NO_DVALID
			assign dvalid = 1'b0;
		end
	endgenerate
	genvar _gv_n_8;
	generate
		for (_gv_n_8 = 0; _gv_n_8 < N_INPUTS; _gv_n_8 = _gv_n_8 + 1) begin : GEN_LANE
			localparam n = _gv_n_8;
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(LATENCY)
			) u_a_re(
				.clk(clk),
				.din(ai_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(ao_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH])
			);
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(LATENCY)
			) u_a_im(
				.clk(clk),
				.din(ai_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(ao_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH])
			);
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(LATENCY)
			) u_b_im(
				.clk(clk),
				.din(bi_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(bwo_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH])
			);
			localparam signed [31:0] sv2v_pd_u_neg_re_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_neg_re_MISC_WIDTH - 1:0] sv2v_pd_u_neg_re_misci = 1'sb0;
			negate #(
				.N_BITS_IN(INPUT_BIT_WIDTH),
				.BIN_PT_IN(BIN_PT_IN),
				.TYPE_IN(1),
				.N_BITS_OUT(INPUT_BIT_WIDTH),
				.BIN_PT_OUT(BIN_PT_IN),
				.TYPE_OUT(1),
				.QUANTIZATION(0),
				.OVERFLOW(1),
				.CSP_LATENCY(LATENCY)
			) u_neg_re(
				.misci(sv2v_pd_u_neg_re_misci),
				.clk(clk),
				.din(bi_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(bwo_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.misco()
			);
		end
	endgenerate
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(LATENCY)
	) u_sync(
		.clk(clk),
		.din(sync_in),
		.dout(sync_out)
	);
endmodule
module twiddle_general (
	clk,
	ai_re,
	ai_im,
	bi_re,
	bi_im,
	sync_in,
	en,
	ao_re,
	ao_im,
	bwo_re,
	bwo_im,
	sync_out,
	dvalid
);
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] FFT_SIZE = 2;
	parameter signed [31:0] N_COEFFS = 2;
	parameter signed [31:0] STEP_PERIOD = 0;
	parameter signed [31:0] INPUT_BIT_WIDTH = 18;
	parameter signed [31:0] BIN_PT_IN = 17;
	parameter signed [31:0] COEFF_BIT_WIDTH = 18;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] CONV_LATENCY = 1;
	parameter signed [31:0] BRAM_LATENCY = 1;
	parameter signed [31:0] QUANTIZATION = 1;
	parameter signed [31:0] OVERFLOW = 0;
	parameter INIT_FILE = "";
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] ASYNC = 0;
	parameter signed [31:0] FLOATING_POINT = 0;
	parameter signed [31:0] FLOAT_TYPE = 1;
	parameter signed [31:0] EXP_WIDTH = 8;
	parameter signed [31:0] FRAC_WIDTH = 24;
	parameter signed [31:0] COEFF_SHARING = 1;
	parameter signed [31:0] COEFF_DECIMATION = 1;
	parameter signed [31:0] COEFF_GENERATION = 1;
	parameter signed [31:0] CAL_BITS = 1;
	parameter signed [31:0] N_BITS_ROTATION = 25;
	parameter signed [31:0] MAX_FANOUT = 4;
	parameter signed [31:0] USE_HDL = 0;
	parameter signed [31:0] USE_EMBEDDED = 0;
	parameter signed [31:0] COEFFS_BIT_LIMIT = 9;
	input wire clk;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ai_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ai_im;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bi_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bi_im;
	input wire sync_in;
	input wire en;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ao_re;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ao_im;
	output wire [(INPUT_BIT_WIDTH >= 0 ? (N_INPUTS * (INPUT_BIT_WIDTH + 1)) - 1 : (N_INPUTS * (1 - INPUT_BIT_WIDTH)) + (INPUT_BIT_WIDTH - 1)):(INPUT_BIT_WIDTH >= 0 ? 0 : INPUT_BIT_WIDTH + 0)] bwo_re;
	output wire [(INPUT_BIT_WIDTH >= 0 ? (N_INPUTS * (INPUT_BIT_WIDTH + 1)) - 1 : (N_INPUTS * (1 - INPUT_BIT_WIDTH)) + (INPUT_BIT_WIDTH - 1)):(INPUT_BIT_WIDTH >= 0 ? 0 : INPUT_BIT_WIDTH + 0)] bwo_im;
	output wire sync_out;
	output wire dvalid;
	localparam signed [31:0] CG_LATENCY = (N_COEFFS == 1 ? 0 : ((BRAM_LATENCY + ADD_LATENCY) + CONV_LATENCY) + 2);
	localparam signed [31:0] LATENCY = ((CG_LATENCY + MULT_LATENCY) + ADD_LATENCY) + CONV_LATENCY;
	localparam signed [31:0] PERIOD = N_COEFFS << STEP_PERIOD;
	localparam signed [31:0] CNT_BITS = (PERIOD > 1 ? $clog2(PERIOD) : 1);
	localparam signed [31:0] ADDR_WIDTH = (N_COEFFS > 1 ? $clog2(N_COEFFS) : 1);
	localparam signed [31:0] CW = COEFF_BIT_WIDTH;
	localparam signed [31:0] N_BITS_PROD = (INPUT_BIT_WIDTH + COEFF_BIT_WIDTH) + 1;
	localparam signed [31:0] BIN_PT_PROD = (BIN_PT_IN + COEFF_BIT_WIDTH) - 1;
	generate
		if (FLOATING_POINT != 0) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/Twiddle/twiddle_general.sv:262:30 - twiddle_general.genblk1\n msg: ", "twiddle_general: FLOATING_POINT is not implemented");
				$finish(1);
			end
		end
		if (BRAM_LATENCY < 0) begin : genblk2
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/Twiddle/twiddle_general.sv:263:30 - twiddle_general.genblk2\n msg: ", "twiddle_general: BRAM_LATENCY must be >= 0");
				$finish(1);
			end
		end
	endgenerate
	wire [(2 * CW) - 1:0] coeff;
	function automatic [ADDR_WIDTH - 1:0] sv2v_cast_A5DC5;
		input reg [ADDR_WIDTH - 1:0] inp;
		sv2v_cast_A5DC5 = inp;
	endfunction
	function automatic signed [31:0] sv2v_cast_32_signed;
		input reg signed [31:0] inp;
		sv2v_cast_32_signed = inp;
	endfunction
	generate
		if (N_COEFFS == 1) begin : GEN_CONST
			reg [(2 * CW) - 1:0] cmem [0:0];
			initial begin
				cmem[0] = 1'sb0;
				if (INIT_FILE != "")
					$readmemh(INIT_FILE, cmem);
			end
			assign coeff = cmem[0];
		end
		else begin : GEN_TABLE
			wire [CNT_BITS - 1:0] cnt;
			wire [ADDR_WIDTH - 1:0] addr;
			wire [(2 * CW) - 1:0] coeff_rom;
			localparam [0:0] sv2v_pd_u_counter_load = 1'b0;
			localparam signed [31:0] sv2v_pd_u_counter_NBITS = CNT_BITS;
			localparam [sv2v_pd_u_counter_NBITS - 1:0] sv2v_pd_u_counter_din = 1'sb0;
			localparam [0:0] sv2v_pd_u_counter_up = 1'b1;
			counter #(
				.COUNTER_TYPE(1),
				.NBITS(CNT_BITS),
				.COUNT_TO_VAL(PERIOD - 1),
				.COUNT_DIR(0),
				.INIT_VAL(0),
				.STEP(1),
				.ENABLE_SYNC_RST(1),
				.ENABLE_ENABLE(sv2v_cast_32_signed(ASYNC != 0))
			) u_counter(
				.load(sv2v_pd_u_counter_load),
				.din(sv2v_pd_u_counter_din),
				.up(sv2v_pd_u_counter_up),
				.clk(clk),
				.rst(sync_in),
				.enable(en),
				.dout(cnt)
			);
			assign addr = sv2v_cast_A5DC5(cnt >> STEP_PERIOD);
			localparam reg sv2v_pd_u_rom_rst = 1'b0;
			localparam reg sv2v_pd_u_rom_en = 1'b1;
			rom #(
				.DATA_WIDTH(2 * CW),
				.ADDR_WIDTH(ADDR_WIDTH),
				.INIT_FILE(INIT_FILE),
				.PLATFORM(PLATFORM)
			) u_rom(
				.rst(sv2v_pd_u_rom_rst),
				.en(sv2v_pd_u_rom_en),
				.clk(clk),
				.addr(addr),
				.dout(coeff_rom)
			);
			pipeline #(
				.BITWIDTH(2 * CW),
				.CSP_LATENCY(CG_LATENCY - 1)
			) u_coeff_dly(
				.clk(clk),
				.din(coeff_rom),
				.dout(coeff)
			);
		end
	endgenerate
	genvar _gv_n_9;
	generate
		for (_gv_n_9 = 0; _gv_n_9 < N_INPUTS; _gv_n_9 = _gv_n_9 + 1) begin : GEN_LANE
			localparam n = _gv_n_9;
			wire [INPUT_BIT_WIDTH - 1:0] b_re_d;
			wire [INPUT_BIT_WIDTH - 1:0] b_im_d;
			wire [N_BITS_PROD - 1:0] p_re;
			wire [N_BITS_PROD - 1:0] p_im;
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(CG_LATENCY)
			) u_b_re_dly(
				.clk(clk),
				.din(bi_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(b_re_d)
			);
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(CG_LATENCY)
			) u_b_im_dly(
				.clk(clk),
				.din(bi_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(b_im_d)
			);
			localparam reg sv2v_pd_u_cmult_a_tvalid = 1'b1;
			localparam reg sv2v_pd_u_cmult_b_tvalid = 1'b1;
			complex_multiplier #(
				.N_BITS_A(INPUT_BIT_WIDTH),
				.BIN_PT_A(BIN_PT_IN),
				.TYPE_A(1),
				.N_BITS_B(CW),
				.BIN_PT_B(CW - 1),
				.TYPE_B(1),
				.N_BITS_OUT(N_BITS_PROD),
				.BIN_PT_OUT(BIN_PT_PROD),
				.TYPE_OUT(1),
				.QUANTIZATION(0),
				.OVERFLOW(0),
				.MULT_SPEC(0),
				.MULT_LATENCY(MULT_LATENCY),
				.ADD_LATENCY(ADD_LATENCY)
			) u_cmult(
				.a_tvalid(sv2v_pd_u_cmult_a_tvalid),
				.b_tvalid(sv2v_pd_u_cmult_b_tvalid),
				.clk(clk),
				.a_re(b_re_d),
				.a_im(b_im_d),
				.b_re(coeff[(2 * CW) - 1:CW]),
				.b_im(coeff[CW - 1:0]),
				.dout_re(p_re),
				.dout_im(p_im),
				.dout_tvalid()
			);
			localparam signed [31:0] sv2v_pd_u_conv_re_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_conv_re_MISC_WIDTH - 1:0] sv2v_pd_u_conv_re_misci = 1'sb0;
			convert #(
				.N_BITS_IN(N_BITS_PROD),
				.BIN_PT_IN(BIN_PT_PROD),
				.TYPE_IN(1),
				.N_BITS_OUT(INPUT_BIT_WIDTH + 1),
				.BIN_PT_OUT(BIN_PT_IN),
				.TYPE_OUT(1),
				.QUANTIZATION(QUANTIZATION),
				.OVERFLOW(OVERFLOW),
				.CSP_LATENCY(CONV_LATENCY)
			) u_conv_re(
				.misci(sv2v_pd_u_conv_re_misci),
				.clk(clk),
				.din(p_re),
				.dout(bwo_re[(INPUT_BIT_WIDTH >= 0 ? 0 : INPUT_BIT_WIDTH) + (((N_INPUTS - 1) - n) * (INPUT_BIT_WIDTH >= 0 ? INPUT_BIT_WIDTH + 1 : 1 - INPUT_BIT_WIDTH))+:(INPUT_BIT_WIDTH >= 0 ? INPUT_BIT_WIDTH + 1 : 1 - INPUT_BIT_WIDTH)]),
				.overflow(),
				.misco()
			);
			localparam signed [31:0] sv2v_pd_u_conv_im_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_conv_im_MISC_WIDTH - 1:0] sv2v_pd_u_conv_im_misci = 1'sb0;
			convert #(
				.N_BITS_IN(N_BITS_PROD),
				.BIN_PT_IN(BIN_PT_PROD),
				.TYPE_IN(1),
				.N_BITS_OUT(INPUT_BIT_WIDTH + 1),
				.BIN_PT_OUT(BIN_PT_IN),
				.TYPE_OUT(1),
				.QUANTIZATION(QUANTIZATION),
				.OVERFLOW(OVERFLOW),
				.CSP_LATENCY(CONV_LATENCY)
			) u_conv_im(
				.misci(sv2v_pd_u_conv_im_misci),
				.clk(clk),
				.din(p_im),
				.dout(bwo_im[(INPUT_BIT_WIDTH >= 0 ? 0 : INPUT_BIT_WIDTH) + (((N_INPUTS - 1) - n) * (INPUT_BIT_WIDTH >= 0 ? INPUT_BIT_WIDTH + 1 : 1 - INPUT_BIT_WIDTH))+:(INPUT_BIT_WIDTH >= 0 ? INPUT_BIT_WIDTH + 1 : 1 - INPUT_BIT_WIDTH)]),
				.overflow(),
				.misco()
			);
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(LATENCY)
			) u_a_re_dly(
				.clk(clk),
				.din(ai_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(ao_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH])
			);
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(LATENCY)
			) u_a_im_dly(
				.clk(clk),
				.din(ai_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(ao_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH])
			);
		end
	endgenerate
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(LATENCY)
	) u_sync_dly(
		.clk(clk),
		.din(sync_in),
		.dout(sync_out)
	);
	generate
		if (ASYNC != 0) begin : GEN_DVALID
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(LATENCY)
			) u_dvalid(
				.clk(clk),
				.din(en),
				.dout(dvalid)
			);
		end
		else begin : GEN_NO_DVALID
			assign dvalid = 1'b0;
		end
	endgenerate
endmodule
module twiddle_pass_through (
	clk,
	ai_re,
	ai_im,
	bi_re,
	bi_im,
	sync_in,
	ao_re,
	ao_im,
	bwo_re,
	bwo_im,
	dvi,
	sync_out,
	dvo
);
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] INPUT_BIT_WIDTH = 18;
	parameter signed [31:0] ASYNC = 0;
	input wire clk;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ai_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ai_im;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bi_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bi_im;
	input wire sync_in;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ao_re;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ao_im;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bwo_re;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bwo_im;
	input wire dvi;
	output wire sync_out;
	output wire dvo;
	assign dvo = (ASYNC != 0 ? dvi : 1'b0);
	assign ao_re = ai_re;
	assign ao_im = ai_im;
	assign bwo_re = bi_re;
	assign bwo_im = bi_im;
	assign sync_out = sync_in;
endmodule
module twiddle_stage_2 (
	clk,
	ai_re,
	ai_im,
	bi_re,
	bi_im,
	sync_in,
	dvi,
	ao_re,
	ao_im,
	bwo_re,
	bwo_im,
	sync_out,
	dvo
);
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] FFT_SIZE = 5;
	parameter signed [31:0] INPUT_BIT_WIDTH = 18;
	parameter signed [31:0] BIN_PT_IN = 17;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] BRAM_LATENCY = 2;
	parameter signed [31:0] CONV_LATENCY = 2;
	parameter signed [31:0] ASYNC = 0;
	parameter signed [31:0] FLOATING_POINT = 0;
	parameter signed [31:0] FLOAT_TYPE = 1;
	parameter signed [31:0] EXP_WIDTH = 8;
	parameter signed [31:0] FRAC_WIDTH = 24;
	input wire clk;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ai_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ai_im;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bi_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bi_im;
	input wire sync_in;
	input wire dvi;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ao_re;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] ao_im;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bwo_re;
	output wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] bwo_im;
	output wire sync_out;
	output wire dvo;
	localparam signed [31:0] MUX_LATENCY = (MULT_LATENCY + CONV_LATENCY) + ADD_LATENCY;
	localparam signed [31:0] LATENCY = BRAM_LATENCY + MUX_LATENCY;
	localparam signed [31:0] CNT_BITS = FFT_SIZE - 1;
	generate
		if (FLOATING_POINT != 0) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/Twiddle/twiddle_stage_2.sv:135:30 - twiddle_stage_2.genblk1\n msg: ", "twiddle_stage_2: FLOATING_POINT is not implemented");
				$finish(1);
			end
		end
		if (FFT_SIZE < 2) begin : genblk2
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/Twiddle/twiddle_stage_2.sv:136:30 - twiddle_stage_2.genblk2\n msg: ", "twiddle_stage_2: FFT_SIZE must be >= 2");
				$finish(1);
			end
		end
	endgenerate
	wire sync_d;
	wire [CNT_BITS - 1:0] cnt;
	wire sel;
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(BRAM_LATENCY)
	) u_sync_d(
		.clk(clk),
		.din(sync_in),
		.dout(sync_d)
	);
	wire dvi_d;
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(BRAM_LATENCY)
	) u_dvi_d(
		.clk(clk),
		.din(dvi),
		.dout(dvi_d)
	);
	function automatic signed [31:0] sv2v_cast_32_signed;
		input reg signed [31:0] inp;
		sv2v_cast_32_signed = inp;
	endfunction
	localparam [0:0] sv2v_pd_u_counter_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_counter_NBITS = CNT_BITS;
	localparam [sv2v_pd_u_counter_NBITS - 1:0] sv2v_pd_u_counter_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_counter_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(CNT_BITS),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(sv2v_cast_32_signed(ASYNC != 0))
	) u_counter(
		.load(sv2v_pd_u_counter_load),
		.din(sv2v_pd_u_counter_din),
		.up(sv2v_pd_u_counter_up),
		.clk(clk),
		.rst(sync_d),
		.enable(dvi_d),
		.dout(cnt)
	);
	assign sel = cnt[CNT_BITS - 1];
	genvar _gv_n_10;
	generate
		for (_gv_n_10 = 0; _gv_n_10 < N_INPUTS; _gv_n_10 = _gv_n_10 + 1) begin : GEN_LANE
			localparam n = _gv_n_10;
			wire [INPUT_BIT_WIDTH - 1:0] b_re_d;
			wire [INPUT_BIT_WIDTH - 1:0] b_im_d;
			wire [INPUT_BIT_WIDTH - 1:0] b_re_neg;
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(BRAM_LATENCY)
			) u_b_re_d(
				.clk(clk),
				.din(bi_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(b_re_d)
			);
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(BRAM_LATENCY)
			) u_b_im_d(
				.clk(clk),
				.din(bi_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(b_im_d)
			);
			localparam signed [31:0] sv2v_pd_u_neg_re_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_neg_re_MISC_WIDTH - 1:0] sv2v_pd_u_neg_re_misci = 1'sb0;
			negate #(
				.N_BITS_IN(INPUT_BIT_WIDTH),
				.BIN_PT_IN(BIN_PT_IN),
				.TYPE_IN(1),
				.N_BITS_OUT(INPUT_BIT_WIDTH),
				.BIN_PT_OUT(BIN_PT_IN),
				.TYPE_OUT(1),
				.QUANTIZATION(0),
				.OVERFLOW(1),
				.CSP_LATENCY(0)
			) u_neg_re(
				.misci(sv2v_pd_u_neg_re_misci),
				.clk(clk),
				.din(b_re_d),
				.dout(b_re_neg),
				.misco()
			);
			localparam reg sv2v_pd_u_mux_re_en = 1'b1;
			multiplexer #(
				.NBITS(INPUT_BIT_WIDTH),
				.NINPUTS(2),
				.LATENCY(MUX_LATENCY)
			) u_mux_re(
				.en(sv2v_pd_u_mux_re_en),
				.clk(clk),
				.din({b_re_d, b_im_d}),
				.sel(sel),
				.dout(bwo_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH])
			);
			localparam reg sv2v_pd_u_mux_im_en = 1'b1;
			multiplexer #(
				.NBITS(INPUT_BIT_WIDTH),
				.NINPUTS(2),
				.LATENCY(MUX_LATENCY)
			) u_mux_im(
				.en(sv2v_pd_u_mux_im_en),
				.clk(clk),
				.din({b_im_d, b_re_neg}),
				.sel(sel),
				.dout(bwo_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH])
			);
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(LATENCY)
			) u_a_re(
				.clk(clk),
				.din(ai_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(ao_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH])
			);
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(LATENCY)
			) u_a_im(
				.clk(clk),
				.din(ai_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(ao_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH])
			);
		end
	endgenerate
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(MUX_LATENCY)
	) u_sync_out(
		.clk(clk),
		.din(sync_d),
		.dout(sync_out)
	);
	generate
		if (ASYNC != 0) begin : GEN_DVO
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(MUX_LATENCY)
			) u_dvo(
				.clk(clk),
				.din(dvi_d),
				.dout(dvo)
			);
		end
		else begin : GEN_NO_DVO
			assign dvo = 1'b0;
		end
	endgenerate
endmodule
module biplex_core (
	clk,
	pol1_re,
	pol1_im,
	pol2_re,
	pol2_im,
	sync,
	shift,
	en,
	out1_re,
	out1_im,
	out2_re,
	out2_im,
	of,
	sync_out,
	dvalid
);
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] FFT_SIZE = 3;
	parameter signed [31:0] INPUT_BIT_WIDTH = 18;
	parameter signed [31:0] BIN_PT_IN = 17;
	parameter signed [31:0] COEFF_BIT_WIDTH = 18;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] BRAM_LATENCY = 2;
	parameter signed [31:0] CONV_LATENCY = 1;
	parameter signed [31:0] QUANTIZATION = 1;
	parameter signed [31:0] OVERFLOW = 1;
	parameter signed [31:0] DELAYS_BIT_LIMIT = 8;
	parameter signed [31:0] MAX_FANOUT = 4;
	parameter signed [31:0] BITGROWTH = 1;
	parameter signed [31:0] MAX_BITS = 20;
	parameter signed [31:0] HARDCODE_SHIFTS = 0;
	parameter signed [31:0] SHIFT_SCHEDULE = 3;
	parameter COEFF_DIR = "";
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] ASYNC = 0;
	parameter signed [31:0] FLOATING_POINT = 0;
	parameter signed [31:0] FLOAT_TYPE = 1;
	parameter signed [31:0] EXP_WIDTH = 8;
	parameter signed [31:0] FRAC_WIDTH = 24;
	parameter signed [31:0] ADD_PIPE_LATENCY = 0;
	parameter signed [31:0] MULT_PIPE_LATENCY = 0;
	parameter signed [31:0] COEFFS_BIT_LIMIT = 8;
	parameter signed [31:0] COEFF_SHARING = 1;
	parameter signed [31:0] COEFF_DECIMATION = 1;
	parameter signed [31:0] MULT_SPEC = 2;
	parameter signed [31:0] DSP48_ADDERS = 0;
	function automatic signed [31:0] stage_in_width;
		input reg signed [31:0] s;
		input reg signed [31:0] iw;
		input reg signed [31:0] bitgrowth;
		input reg signed [31:0] max_bits;
		reg [0:1] _sv2v_jump;
		begin
			_sv2v_jump = 2'b00;
			if (bitgrowth == 0) begin
				stage_in_width = iw;
				_sv2v_jump = 2'b11;
			end
			if (_sv2v_jump == 2'b00) begin
				stage_in_width = (((iw + s) - 1) < max_bits ? (iw + s) - 1 : max_bits);
				_sv2v_jump = 2'b11;
			end
		end
	endfunction
	function automatic signed [31:0] stage_grows;
		input reg signed [31:0] s;
		input reg signed [31:0] iw;
		input reg signed [31:0] bitgrowth;
		input reg signed [31:0] max_bits;
		stage_grows = ((bitgrowth != 0) && ((stage_in_width(s, iw, bitgrowth, max_bits) + 1) <= max_bits) ? 1 : 0);
	endfunction
	function automatic signed [31:0] stage_out_width;
		input reg signed [31:0] s;
		input reg signed [31:0] iw;
		input reg signed [31:0] bitgrowth;
		input reg signed [31:0] max_bits;
		stage_out_width = stage_in_width(s, iw, bitgrowth, max_bits) + stage_grows(s, iw, bitgrowth, max_bits);
	endfunction
	parameter signed [31:0] N_BITS_OUT = stage_out_width(FFT_SIZE, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS);
	input wire clk;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] pol1_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] pol1_im;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] pol2_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] pol2_im;
	input wire sync;
	input wire [FFT_SIZE - 1:0] shift;
	input wire en;
	output wire [(N_INPUTS * N_BITS_OUT) - 1:0] out1_re;
	output wire [(N_INPUTS * N_BITS_OUT) - 1:0] out1_im;
	output wire [(N_INPUTS * N_BITS_OUT) - 1:0] out2_re;
	output wire [(N_INPUTS * N_BITS_OUT) - 1:0] out2_im;
	output wire [N_INPUTS - 1:0] of;
	output wire sync_out;
	output wire dvalid;
	function automatic signed [7:0] sv2v_cast_8_signed;
		input reg signed [7:0] inp;
		sv2v_cast_8_signed = inp;
	endfunction
	function automatic [7:0] sv2v_digit;
		input integer d;
		sv2v_digit = 8'd48 + d;
	endfunction
	localparam signed [31:0] WMAX = INPUT_BIT_WIDTH + FFT_SIZE;
	generate
		if (FLOATING_POINT != 0) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/biplex_core.sv:246:30 - biplex_core.genblk1\n msg: ", "biplex_core: FLOATING_POINT is not implemented");
				$finish(1);
			end
		end
		if (FFT_SIZE < 2) begin : genblk2
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/biplex_core.sv:247:30 - biplex_core.genblk2\n msg: ", "biplex_core: FFT_SIZE must be >= 2");
				$finish(1);
			end
		end
	endgenerate
	wire [WMAX - 1:0] d1_re [0:FFT_SIZE + 0][0:N_INPUTS - 1];
	wire [WMAX - 1:0] d1_im [0:FFT_SIZE + 0][0:N_INPUTS - 1];
	wire [WMAX - 1:0] d2_re [0:FFT_SIZE + 0][0:N_INPUTS - 1];
	wire [WMAX - 1:0] d2_im [0:FFT_SIZE + 0][0:N_INPUTS - 1];
	wire [N_INPUTS - 1:0] of_c [0:FFT_SIZE + 0];
	wire sync_c [0:FFT_SIZE + 0];
	genvar _gv_n_11;
	function automatic [WMAX - 1:0] sv2v_cast_28522;
		input reg [WMAX - 1:0] inp;
		sv2v_cast_28522 = inp;
	endfunction
	generate
		for (_gv_n_11 = 0; _gv_n_11 < N_INPUTS; _gv_n_11 = _gv_n_11 + 1) begin : GEN_IN
			localparam n = _gv_n_11;
			assign d1_re[0][n] = sv2v_cast_28522(pol1_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]);
			assign d1_im[0][n] = sv2v_cast_28522(pol1_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]);
			assign d2_re[0][n] = sv2v_cast_28522(pol2_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]);
			assign d2_im[0][n] = sv2v_cast_28522(pol2_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]);
		end
	endgenerate
	assign of_c[0] = 1'sb0;
	assign sync_c[0] = sync;
	genvar _gv_s_2;
	generate
		for (_gv_s_2 = 1; _gv_s_2 <= FFT_SIZE; _gv_s_2 = _gv_s_2 + 1) begin : GEN_STAGE
			localparam s = _gv_s_2;
			localparam signed [31:0] W_IN = stage_in_width(s, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS);
			localparam signed [31:0] GROW = stage_grows(s, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS);
			localparam signed [31:0] W_OUT = W_IN + GROW;
			localparam signed [31:0] BRAM = (((FFT_SIZE - s) > DELAYS_BIT_LIMIT) && ((1 << (FFT_SIZE - s)) > BRAM_LATENCY) ? 1 : 0);
			localparam signed [31:0] DOWN = ((HARDCODE_SHIFTS != 0) && (((SHIFT_SCHEDULE >> (s - 1)) & 1) != 0) ? 1 : 0);
			wire [(N_INPUTS * W_IN) - 1:0] i1_re;
			wire [(N_INPUTS * W_IN) - 1:0] i1_im;
			wire [(N_INPUTS * W_IN) - 1:0] i2_re;
			wire [(N_INPUTS * W_IN) - 1:0] i2_im;
			wire [(N_INPUTS * W_OUT) - 1:0] o1_re;
			wire [(N_INPUTS * W_OUT) - 1:0] o1_im;
			wire [(N_INPUTS * W_OUT) - 1:0] o2_re;
			wire [(N_INPUTS * W_OUT) - 1:0] o2_im;
			wire en_in;
			wire en_out;
			genvar _gv_n_12;
			for (_gv_n_12 = 0; _gv_n_12 < N_INPUTS; _gv_n_12 = _gv_n_12 + 1) begin : GEN_LANE
				localparam n = _gv_n_12;
				assign i1_re[((N_INPUTS - 1) - n) * stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = d1_re[s - 1][n][W_IN - 1:0];
				assign i1_im[((N_INPUTS - 1) - n) * stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = d1_im[s - 1][n][W_IN - 1:0];
				assign i2_re[((N_INPUTS - 1) - n) * stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = d2_re[s - 1][n][W_IN - 1:0];
				assign i2_im[((N_INPUTS - 1) - n) * stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = d2_im[s - 1][n][W_IN - 1:0];
				assign d1_re[s][n] = sv2v_cast_28522(o1_re[((N_INPUTS - 1) - n) * (stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS))+:stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)]);
				assign d1_im[s][n] = sv2v_cast_28522(o1_im[((N_INPUTS - 1) - n) * (stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS))+:stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)]);
				assign d2_re[s][n] = sv2v_cast_28522(o2_re[((N_INPUTS - 1) - n) * (stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS))+:stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)]);
				assign d2_im[s][n] = sv2v_cast_28522(o2_im[((N_INPUTS - 1) - n) * (stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS))+:stage_in_width(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_2, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)]);
			end
			if (s == 1) begin : GEN_EN_FIRST
				assign en_in = en;
			end
			else begin : GEN_EN_NEXT
				assign en_in = GEN_STAGE[s - 1].en_out;
			end
			fft_stage_n #(
				.N_INPUTS(N_INPUTS),
				.FFT_SIZE(FFT_SIZE),
				.FFT_STAGE(s),
				.INPUT_BIT_WIDTH(W_IN),
				.BIN_PT_IN(BIN_PT_IN),
				.COEFF_BIT_WIDTH(COEFF_BIT_WIDTH),
				.BITGROWTH(GROW),
				.DOWNSHIFT(DOWN),
				.HARDCODE_SHIFTS(HARDCODE_SHIFTS),
				.ADD_LATENCY(ADD_LATENCY),
				.MULT_LATENCY(MULT_LATENCY),
				.BRAM_LATENCY(BRAM_LATENCY),
				.CONV_LATENCY(CONV_LATENCY),
				.QUANTIZATION(QUANTIZATION),
				.OVERFLOW(OVERFLOW),
				.DELAYS_BRAM(BRAM),
				.MAX_FANOUT(MAX_FANOUT),
				.INIT_FILE((((s) >= 100) ? {COEFF_DIR, "twiddle_stage", sv2v_digit((s) / 100), sv2v_digit(((s) / 10) % 10), sv2v_digit((s) % 10), ".mem"} : ((s) >= 10) ? {COEFF_DIR, "twiddle_stage", sv2v_digit((s) / 10), sv2v_digit((s) % 10), ".mem"} : {COEFF_DIR, "twiddle_stage", sv2v_digit(s), ".mem"})),
				.ASYNC(ASYNC),
				.PLATFORM(PLATFORM)
			) u_stage(
				.clk(clk),
				.in1_re(i1_re),
				.in1_im(i1_im),
				.in2_re(i2_re),
				.in2_im(i2_im),
				.of_in(of_c[s - 1]),
				.sync(sync_c[s - 1]),
				.shift(shift),
				.en(en_in),
				.out1_re(o1_re),
				.out1_im(o1_im),
				.out2_re(o2_re),
				.out2_im(o2_im),
				.of(of_c[s]),
				.sync_out(sync_c[s]),
				.dvalid(en_out)
			);
		end
	endgenerate
	genvar _gv_n_13;
	generate
		for (_gv_n_13 = 0; _gv_n_13 < N_INPUTS; _gv_n_13 = _gv_n_13 + 1) begin : GEN_OUT
			localparam n = _gv_n_13;
			assign out1_re[((N_INPUTS - 1) - n) * N_BITS_OUT+:N_BITS_OUT] = d1_re[FFT_SIZE][n][N_BITS_OUT - 1:0];
			assign out1_im[((N_INPUTS - 1) - n) * N_BITS_OUT+:N_BITS_OUT] = d1_im[FFT_SIZE][n][N_BITS_OUT - 1:0];
			assign out2_re[((N_INPUTS - 1) - n) * N_BITS_OUT+:N_BITS_OUT] = d2_re[FFT_SIZE][n][N_BITS_OUT - 1:0];
			assign out2_im[((N_INPUTS - 1) - n) * N_BITS_OUT+:N_BITS_OUT] = d2_im[FFT_SIZE][n][N_BITS_OUT - 1:0];
		end
	endgenerate
	assign of = of_c[FFT_SIZE];
	assign sync_out = sync_c[FFT_SIZE];
	assign dvalid = GEN_STAGE[FFT_SIZE].en_out;
endmodule
module butterfly_direct (
	clk,
	a_re,
	a_im,
	b_re,
	b_im,
	sync_in,
	shift,
	en,
	apbw_re,
	apbw_im,
	ambw_re,
	ambw_im,
	of,
	sync_out,
	dvalid
);
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] BIPLEX = 1;
	parameter signed [31:0] FFT_SIZE = 6;
	parameter signed [31:0] N_COEFFS = 32;
	parameter signed [31:0] COEFF_0 = 0;
	parameter signed [31:0] COEFF_1 = 16;
	parameter signed [31:0] STEP_PERIOD = 1;
	parameter INIT_FILE = "";
	parameter signed [31:0] COEFF_BIT_WIDTH = 18;
	parameter signed [31:0] INPUT_BIT_WIDTH = 18;
	parameter signed [31:0] BIN_PT_IN = 17;
	parameter signed [31:0] BITGROWTH = 0;
	parameter signed [31:0] DOWNSHIFT = 0;
	parameter signed [31:0] HARDCODE_SHIFTS = 0;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] BRAM_LATENCY = 1;
	parameter signed [31:0] CONV_LATENCY = 1;
	parameter signed [31:0] QUANTIZATION = 0;
	parameter signed [31:0] OVERFLOW = 0;
	parameter signed [31:0] MAX_FANOUT = 4;
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] ASYNC = 0;
	parameter signed [31:0] FLOATING_POINT = 0;
	parameter signed [31:0] FLOAT_TYPE = 1;
	parameter signed [31:0] EXP_WIDTH = 6;
	parameter signed [31:0] FRAC_WIDTH = 25;
	parameter signed [31:0] ADD_PIPE_LATENCY = 0;
	parameter signed [31:0] MULT_PIPE_LATENCY = 0;
	parameter signed [31:0] COEFFS_BIT_LIMIT = 8;
	parameter signed [31:0] COEFF_SHARING = 1;
	parameter signed [31:0] COEFF_DECIMATION = 1;
	parameter signed [31:0] COEFF_GENERATION = 1;
	parameter signed [31:0] CAL_BITS = 1;
	parameter signed [31:0] N_BITS_ROTATION = 25;
	parameter signed [31:0] USE_HDL = 0;
	parameter signed [31:0] USE_EMBEDDED = 0;
	parameter signed [31:0] DSP48_ADDERS = 0;
	parameter signed [31:0] N_BITS_OUT = (BITGROWTH != 0 ? INPUT_BIT_WIDTH + 1 : INPUT_BIT_WIDTH);
	input wire clk;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] a_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] a_im;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] b_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] b_im;
	input wire sync_in;
	input wire shift;
	input wire en;
	output wire [(N_INPUTS * N_BITS_OUT) - 1:0] apbw_re;
	output wire [(N_INPUTS * N_BITS_OUT) - 1:0] apbw_im;
	output wire [(N_INPUTS * N_BITS_OUT) - 1:0] ambw_re;
	output wire [(N_INPUTS * N_BITS_OUT) - 1:0] ambw_im;
	output wire [N_INPUTS - 1:0] of;
	output wire sync_out;
	output wire dvalid;
	localparam signed [31:0] TW_PASS_THROUGH = 0;
	localparam signed [31:0] TW_COEFF_0 = 1;
	localparam signed [31:0] TW_COEFF_1 = 2;
	localparam signed [31:0] TW_STAGE_2 = 3;
	localparam signed [31:0] TW_GENERAL = 4;
	localparam signed [31:0] TWIDDLE_TYPE = ((N_COEFFS == 1) && (COEFF_0 == 0) ? (BIPLEX != 0 ? TW_PASS_THROUGH : TW_COEFF_0) : ((N_COEFFS == 1) && (COEFF_0 == 1) ? TW_COEFF_1 : ((((N_COEFFS == 2) && (COEFF_0 == 0)) && (COEFF_1 == 1)) && (STEP_PERIOD == (FFT_SIZE - 2)) ? TW_STAGE_2 : TW_GENERAL)));
	localparam signed [31:0] TWIDDLE_LATENCY = (TWIDDLE_TYPE == TW_PASS_THROUGH ? 0 : ((TWIDDLE_TYPE == TW_COEFF_0) || (TWIDDLE_TYPE == TW_COEFF_1) ? ((1 + MULT_LATENCY) + ADD_LATENCY) + CONV_LATENCY : (TWIDDLE_TYPE == TW_STAGE_2 ? ((BRAM_LATENCY + MULT_LATENCY) + ADD_LATENCY) + CONV_LATENCY : (N_COEFFS == 1 ? (MULT_LATENCY + ADD_LATENCY) + CONV_LATENCY : (((BRAM_LATENCY + MULT_LATENCY) + (2 * ADD_LATENCY)) + (2 * CONV_LATENCY)) + 2))));
	localparam signed [31:0] DYNAMIC = ((BITGROWTH == 0) && (HARDCODE_SHIFTS == 0) ? 1 : 0);
	localparam signed [31:0] MUX_LATENCY = DYNAMIC;
	localparam signed [31:0] LATENCY = ((TWIDDLE_LATENCY + ADD_LATENCY) + MUX_LATENCY) + CONV_LATENCY;
	localparam signed [31:0] FAN_RATIO = (((N_INPUTS * 4) + MAX_FANOUT) - 1) / MAX_FANOUT;
	localparam signed [31:0] FAN_LATENCY = ($clog2(FAN_RATIO) > 1 ? $clog2(FAN_RATIO) : 1);
	localparam signed [31:0] IW = INPUT_BIT_WIDTH;
	localparam signed [31:0] BP = BIN_PT_IN;
	localparam signed [31:0] BW_W = (TWIDDLE_TYPE == TW_GENERAL ? IW + 1 : IW);
	localparam signed [31:0] SUM_W = BW_W + 1;
	localparam signed [31:0] CONV_IN_W = (DYNAMIC != 0 ? SUM_W + 1 : SUM_W);
	localparam signed [31:0] CONV_IN_BP = ((DYNAMIC != 0) || (((HARDCODE_SHIFTS != 0) && (DOWNSHIFT != 0)) && (BITGROWTH == 0)) ? BP + 1 : BP);
	generate
		if (FLOATING_POINT != 0) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/butterfly_direct.sv:353:30 - butterfly_direct.genblk1\n msg: ", "butterfly_direct: FLOATING_POINT is not implemented");
				$finish(1);
			end
		end
	endgenerate
	wire [(N_INPUTS * IW) - 1:0] ao_re;
	wire [(N_INPUTS * IW) - 1:0] ao_im;
	wire [(N_INPUTS * BW_W) - 1:0] bwo_re;
	wire [(N_INPUTS * BW_W) - 1:0] bwo_im;
	wire tw_sync;
	wire tw_dv;
	generate
		if (TWIDDLE_TYPE == TW_PASS_THROUGH) begin : GEN_TW_PASS
			twiddle_pass_through #(
				.N_INPUTS(N_INPUTS),
				.INPUT_BIT_WIDTH(IW),
				.ASYNC(ASYNC)
			) u_twiddle(
				.clk(clk),
				.ai_re(a_re),
				.ai_im(a_im),
				.bi_re(b_re),
				.bi_im(b_im),
				.sync_in(sync_in),
				.ao_re(ao_re),
				.ao_im(ao_im),
				.bwo_re(bwo_re),
				.bwo_im(bwo_im),
				.dvi(en),
				.sync_out(tw_sync),
				.dvo(tw_dv)
			);
		end
		else if (TWIDDLE_TYPE == TW_COEFF_0) begin : GEN_TW_COEFF_0
			twiddle_coeff_0 #(
				.N_INPUTS(N_INPUTS),
				.INPUT_BIT_WIDTH(IW),
				.MULT_LATENCY(MULT_LATENCY),
				.ADD_LATENCY(ADD_LATENCY),
				.BRAM_LATENCY(BRAM_LATENCY),
				.CONV_LATENCY(CONV_LATENCY),
				.ASYNC(ASYNC)
			) u_twiddle(
				.clk(clk),
				.ai_re(a_re),
				.ai_im(a_im),
				.bi_re(b_re),
				.bi_im(b_im),
				.sync_in(sync_in),
				.ao_re(ao_re),
				.ao_im(ao_im),
				.bwo_re(bwo_re),
				.bwo_im(bwo_im),
				.en(en),
				.sync_out(tw_sync),
				.dvalid(tw_dv)
			);
		end
		else if (TWIDDLE_TYPE == TW_COEFF_1) begin : GEN_TW_COEFF_1
			twiddle_coeff_1 #(
				.N_INPUTS(N_INPUTS),
				.INPUT_BIT_WIDTH(IW),
				.BIN_PT_IN(BP),
				.MULT_LATENCY(MULT_LATENCY),
				.ADD_LATENCY(ADD_LATENCY),
				.BRAM_LATENCY(BRAM_LATENCY),
				.CONV_LATENCY(CONV_LATENCY),
				.ASYNC(ASYNC)
			) u_twiddle(
				.clk(clk),
				.ai_re(a_re),
				.ai_im(a_im),
				.bi_re(b_re),
				.bi_im(b_im),
				.sync_in(sync_in),
				.ao_re(ao_re),
				.ao_im(ao_im),
				.bwo_re(bwo_re),
				.bwo_im(bwo_im),
				.en(en),
				.sync_out(tw_sync),
				.dvalid(tw_dv)
			);
		end
		else if (TWIDDLE_TYPE == TW_STAGE_2) begin : GEN_TW_STAGE_2
			twiddle_stage_2 #(
				.N_INPUTS(N_INPUTS),
				.FFT_SIZE(FFT_SIZE),
				.INPUT_BIT_WIDTH(IW),
				.BIN_PT_IN(BP),
				.ADD_LATENCY(ADD_LATENCY),
				.MULT_LATENCY(MULT_LATENCY),
				.BRAM_LATENCY(BRAM_LATENCY),
				.CONV_LATENCY(CONV_LATENCY),
				.ASYNC(ASYNC)
			) u_twiddle(
				.clk(clk),
				.ai_re(a_re),
				.ai_im(a_im),
				.bi_re(b_re),
				.bi_im(b_im),
				.sync_in(sync_in),
				.ao_re(ao_re),
				.ao_im(ao_im),
				.bwo_re(bwo_re),
				.bwo_im(bwo_im),
				.dvi(en),
				.sync_out(tw_sync),
				.dvo(tw_dv)
			);
		end
		else begin : GEN_TW_GENERAL
			twiddle_general #(
				.N_INPUTS(N_INPUTS),
				.FFT_SIZE(FFT_SIZE),
				.N_COEFFS(N_COEFFS),
				.STEP_PERIOD(STEP_PERIOD),
				.INPUT_BIT_WIDTH(IW),
				.BIN_PT_IN(BP),
				.COEFF_BIT_WIDTH(COEFF_BIT_WIDTH),
				.MULT_LATENCY(MULT_LATENCY),
				.ADD_LATENCY(ADD_LATENCY),
				.CONV_LATENCY(CONV_LATENCY),
				.BRAM_LATENCY(BRAM_LATENCY),
				.QUANTIZATION(QUANTIZATION),
				.OVERFLOW(OVERFLOW),
				.INIT_FILE(INIT_FILE),
				.PLATFORM(PLATFORM),
				.ASYNC(ASYNC)
			) u_twiddle(
				.clk(clk),
				.ai_re(a_re),
				.ai_im(a_im),
				.bi_re(b_re),
				.bi_im(b_im),
				.sync_in(sync_in),
				.ao_re(ao_re),
				.ao_im(ao_im),
				.bwo_re(bwo_re),
				.bwo_im(bwo_im),
				.en(en),
				.sync_out(tw_sync),
				.dvalid(tw_dv)
			);
		end
	endgenerate
	wire shift_d;
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(FAN_LATENCY)
	) u_shift_dly(
		.clk(clk),
		.din(shift),
		.dout(shift_d)
	);
	genvar _gv_n_14;
	generate
		for (_gv_n_14 = 0; _gv_n_14 < N_INPUTS; _gv_n_14 = _gv_n_14 + 1) begin : GEN_LANE
			localparam n = _gv_n_14;
			wire [(4 * IW) - 1:0] a_c;
			wire [(4 * BW_W) - 1:0] b_c;
			wire [N_BITS_OUT - 1:0] out_c [0:3];
			wire [3:0] of_c;
			assign a_c = {ao_re[((N_INPUTS - 1) - n) * IW+:IW], ao_im[((N_INPUTS - 1) - n) * IW+:IW], ao_re[((N_INPUTS - 1) - n) * IW+:IW], ao_im[((N_INPUTS - 1) - n) * IW+:IW]};
			assign b_c = {bwo_re[((N_INPUTS - 1) - n) * BW_W+:BW_W], bwo_im[((N_INPUTS - 1) - n) * BW_W+:BW_W], bwo_re[((N_INPUTS - 1) - n) * BW_W+:BW_W], bwo_im[((N_INPUTS - 1) - n) * BW_W+:BW_W]};
			genvar _gv_c_1;
			for (_gv_c_1 = 0; _gv_c_1 < 4; _gv_c_1 = _gv_c_1 + 1) begin : GEN_COMP
				localparam c = _gv_c_1;
				wire [SUM_W - 1:0] sum_c;
				wire [CONV_IN_W - 1:0] cin_c;
				localparam signed [31:0] sv2v_pd_u_addsub_MISC_WIDTH = 1;
				localparam reg [sv2v_pd_u_addsub_MISC_WIDTH - 1:0] sv2v_pd_u_addsub_misci = 1'sb0;
				localparam reg sv2v_pd_u_addsub_en = 1'b1;
				adder_subtractor #(
					.N_BITS_A(IW),
					.BIN_PT_A(BP),
					.TYPE_A(1),
					.N_BITS_B(BW_W),
					.BIN_PT_B(BP),
					.TYPE_B(1),
					.N_BITS_OUT(SUM_W),
					.BIN_PT_OUT(BP),
					.TYPE_OUT(1),
					.OPMODE(c / 2),
					.QUANTIZATION(0),
					.OVERFLOW(0),
					.CSP_LATENCY(ADD_LATENCY)
				) u_addsub(
					.misci(sv2v_pd_u_addsub_misci),
					.en(sv2v_pd_u_addsub_en),
					.clk(clk),
					.a(a_c[(3 - c) * IW+:IW]),
					.b(b_c[(3 - c) * BW_W+:BW_W]),
					.dout(sum_c),
					.misco(),
					.dvalid()
				);
				if (DYNAMIC != 0) begin : GEN_DYNAMIC
					wire [CONV_IN_W - 1:0] norm0;
					wire [CONV_IN_W - 1:0] norm1;
					localparam signed [31:0] sv2v_pd_u_norm0_MISC_WIDTH = 1;
					localparam reg [sv2v_pd_u_norm0_MISC_WIDTH - 1:0] sv2v_pd_u_norm0_misci = 1'sb0;
					convert #(
						.N_BITS_IN(SUM_W),
						.BIN_PT_IN(BP),
						.TYPE_IN(1),
						.N_BITS_OUT(CONV_IN_W),
						.BIN_PT_OUT(BP + 1),
						.TYPE_OUT(1),
						.QUANTIZATION(0),
						.OVERFLOW(0),
						.CSP_LATENCY(0)
					) u_norm0(
						.misci(sv2v_pd_u_norm0_misci),
						.clk(clk),
						.din(sum_c),
						.dout(norm0),
						.overflow(),
						.misco()
					);
					localparam signed [31:0] sv2v_pd_u_norm1_MISC_WIDTH = 1;
					localparam reg [sv2v_pd_u_norm1_MISC_WIDTH - 1:0] sv2v_pd_u_norm1_misci = 1'sb0;
					scale #(
						.N_BITS_IN(SUM_W),
						.BIN_PT_IN(BP),
						.TYPE_IN(1),
						.SCALE_FACTOR(-1),
						.N_BITS_OUT(CONV_IN_W),
						.BIN_PT_OUT(BP + 1),
						.TYPE_OUT(1),
						.QUANTIZATION(0),
						.OVERFLOW(0),
						.LATENCY(0)
					) u_norm1(
						.misci(sv2v_pd_u_norm1_misci),
						.clk(clk),
						.din(sum_c),
						.dout(norm1),
						.misco()
					);
					localparam reg sv2v_pd_u_mux_en = 1'b1;
					multiplexer #(
						.NBITS(CONV_IN_W),
						.NINPUTS(2),
						.LATENCY(MUX_LATENCY)
					) u_mux(
						.en(sv2v_pd_u_mux_en),
						.clk(clk),
						.din({norm0, norm1}),
						.sel(shift_d),
						.dout(cin_c)
					);
				end
				else begin : GEN_STATIC
					assign cin_c = sum_c;
				end
				convert_of #(
					.BIT_WIDTH_I(CONV_IN_W),
					.BINARY_POINT_I(CONV_IN_BP),
					.BIT_WIDTH_O(N_BITS_OUT),
					.BINARY_POINT_O(BP),
					.QUANTIZATION(QUANTIZATION),
					.OVERFLOW(OVERFLOW),
					.CSP_LATENCY(CONV_LATENCY)
				) u_convert(
					.clk(clk),
					.din(cin_c),
					.dout(out_c[c]),
					.of(of_c[c])
				);
			end
			assign apbw_re[((N_INPUTS - 1) - n) * N_BITS_OUT+:N_BITS_OUT] = out_c[0];
			assign apbw_im[((N_INPUTS - 1) - n) * N_BITS_OUT+:N_BITS_OUT] = out_c[1];
			assign ambw_re[((N_INPUTS - 1) - n) * N_BITS_OUT+:N_BITS_OUT] = out_c[2];
			assign ambw_im[((N_INPUTS - 1) - n) * N_BITS_OUT+:N_BITS_OUT] = out_c[3];
			localparam reg sv2v_pd_u_of_or_en = 1'b1;
			logical #(
				.NBITS(1),
				.NINPUTS(4),
				.LATENCY(1),
				.FUNC(2)
			) u_of_or(
				.en(sv2v_pd_u_of_or_en),
				.clk(clk),
				.din({of_c[0], of_c[1], of_c[2], of_c[3]}),
				.dout(of[(N_INPUTS - 1) - n])
			);
		end
	endgenerate
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY((ADD_LATENCY + MUX_LATENCY) + CONV_LATENCY)
	) u_sync_dly(
		.clk(clk),
		.din(tw_sync),
		.dout(sync_out)
	);
	wire dv_d;
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY((ADD_LATENCY + MUX_LATENCY) + CONV_LATENCY)
	) u_dvalid_dly(
		.clk(clk),
		.din(tw_dv),
		.dout(dv_d)
	);
	assign dvalid = (ASYNC != 0 ? dv_d : 1'b0);
endmodule
module fft_biplex_real_4x (
	clk,
	sync,
	shift,
	pol_in,
	en,
	sync_out,
	pol_out_re,
	pol_out_im,
	of,
	dvalid
);
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] FFT_SIZE = 2;
	parameter signed [31:0] INPUT_BIT_WIDTH = 18;
	parameter signed [31:0] BIN_PT_IN = 17;
	parameter signed [31:0] COEFF_BIT_WIDTH = 18;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] BRAM_LATENCY = 2;
	parameter signed [31:0] CONV_LATENCY = 1;
	parameter signed [31:0] QUANTIZATION = 1;
	parameter signed [31:0] OVERFLOW = 1;
	parameter signed [31:0] DELAYS_BIT_LIMIT = 8;
	parameter signed [31:0] COEFFS_BIT_LIMIT = 8;
	parameter signed [31:0] MAX_FANOUT = 4;
	parameter signed [31:0] BITGROWTH = 0;
	parameter signed [31:0] MAX_BITS = 19;
	parameter signed [31:0] HARDCODE_SHIFTS = 0;
	parameter signed [31:0] SHIFT_SCHEDULE = 3;
	parameter COEFF_DIR = "";
	parameter MAP_DIR = "";
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] ASYNC = 0;
	parameter signed [31:0] ADD_PIPE_LATENCY = 0;
	parameter signed [31:0] MULT_PIPE_LATENCY = 0;
	parameter signed [31:0] COEFF_SHARING = 1;
	parameter signed [31:0] COEFF_DECIMATION = 1;
	parameter signed [31:0] MULT_SPEC = 2;
	parameter signed [31:0] DSP48_ADDERS = 0;
	parameter signed [31:0] N_BITS_OUT = (BITGROWTH != 0 ? ((INPUT_BIT_WIDTH + FFT_SIZE) < MAX_BITS ? INPUT_BIT_WIDTH + FFT_SIZE : MAX_BITS) : INPUT_BIT_WIDTH);
	input wire clk;
	input wire sync;
	input wire [FFT_SIZE - 1:0] shift;
	input wire [((4 * N_INPUTS) * INPUT_BIT_WIDTH) - 1:0] pol_in;
	input wire en;
	output wire sync_out;
	output wire [((4 * N_INPUTS) * N_BITS_OUT) - 1:0] pol_out_re;
	output wire [((4 * N_INPUTS) * N_BITS_OUT) - 1:0] pol_out_im;
	output wire [N_INPUTS - 1:0] of;
	output wire dvalid;
	localparam signed [31:0] NB = N_INPUTS;
	localparam signed [31:0] IW = INPUT_BIT_WIDTH;
	localparam signed [63:0] HALF = 64'sd1 << (FFT_SIZE - 1);
	function automatic signed [63:0] sv2v_cast_64_signed;
		input reg signed [63:0] inp;
		sv2v_cast_64_signed = inp;
	endfunction
	localparam signed [63:0] BITS_L = (64'sd2 * sv2v_cast_64_signed(IW)) * sv2v_cast_64_signed(NB);
	localparam signed [63:0] STAGES = sv2v_cast_64_signed(FFT_SIZE) - 1;
	localparam signed [63:0] BLAT = sv2v_cast_64_signed(BRAM_LATENCY);
	localparam signed [31:0] BRAM_DELAYS = (((HALF * BITS_L) >= (64'sd1 << DELAYS_BIT_LIMIT)) && (HALF >= (BLAT + 2)) ? 1 : 0);
	localparam signed [31:0] BRAM_MAP = (((HALF * STAGES) >= (64'sd1 << COEFFS_BIT_LIMIT)) && (HALF >= BLAT) ? 1 : 0);
	wire b_dvalid;
	wire [(NB * IW) - 1:0] ev_re;
	wire [(NB * IW) - 1:0] ev_im;
	wire [(NB * IW) - 1:0] od_re;
	wire [(NB * IW) - 1:0] od_im;
	wire [(NB * N_BITS_OUT) - 1:0] b1_re;
	wire [(NB * N_BITS_OUT) - 1:0] b1_im;
	wire [(NB * N_BITS_OUT) - 1:0] b2_re;
	wire [(NB * N_BITS_OUT) - 1:0] b2_im;
	wire [(NB * N_BITS_OUT) - 1:0] p_re [0:3];
	wire [(NB * N_BITS_OUT) - 1:0] p_im [0:3];
	wire b_sync;
	genvar _gv_j_2;
	generate
		for (_gv_j_2 = 0; _gv_j_2 < NB; _gv_j_2 = _gv_j_2 + 1) begin : GEN_IN
			localparam j = _gv_j_2;
			assign ev_re[((NB - 1) - j) * IW+:IW] = pol_in[(((4 * N_INPUTS) - 1) - (4 * j)) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH];
			assign ev_im[((NB - 1) - j) * IW+:IW] = pol_in[(((4 * N_INPUTS) - 1) - ((4 * j) + 1)) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH];
			assign od_re[((NB - 1) - j) * IW+:IW] = pol_in[(((4 * N_INPUTS) - 1) - ((4 * j) + 2)) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH];
			assign od_im[((NB - 1) - j) * IW+:IW] = pol_in[(((4 * N_INPUTS) - 1) - ((4 * j) + 3)) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH];
		end
	endgenerate
	biplex_core #(
		.N_INPUTS(NB),
		.FFT_SIZE(FFT_SIZE),
		.INPUT_BIT_WIDTH(IW),
		.BIN_PT_IN(BIN_PT_IN),
		.COEFF_BIT_WIDTH(COEFF_BIT_WIDTH),
		.ADD_LATENCY(ADD_LATENCY),
		.MULT_LATENCY(MULT_LATENCY),
		.BRAM_LATENCY(BRAM_LATENCY),
		.CONV_LATENCY(CONV_LATENCY),
		.QUANTIZATION(QUANTIZATION),
		.OVERFLOW(OVERFLOW),
		.DELAYS_BIT_LIMIT(DELAYS_BIT_LIMIT),
		.MAX_FANOUT(MAX_FANOUT),
		.BITGROWTH(BITGROWTH),
		.MAX_BITS(MAX_BITS),
		.HARDCODE_SHIFTS(HARDCODE_SHIFTS),
		.SHIFT_SCHEDULE(SHIFT_SCHEDULE),
		.COEFF_DIR(COEFF_DIR),
		.PLATFORM(PLATFORM),
		.COEFFS_BIT_LIMIT(COEFFS_BIT_LIMIT),
		.ASYNC(ASYNC)
	) u_biplex_core(
		.clk(clk),
		.pol1_re(ev_re),
		.pol1_im(ev_im),
		.pol2_re(od_re),
		.pol2_im(od_im),
		.sync(sync),
		.shift(shift),
		.en(en),
		.dvalid(b_dvalid),
		.out1_re(b1_re),
		.out1_im(b1_im),
		.out2_re(b2_re),
		.out2_im(b2_im),
		.of(of),
		.sync_out(b_sync)
	);
	bi_real_unscr_4x #(
		.N_INPUTS(NB),
		.FFT_SIZE(FFT_SIZE),
		.N_BITS(N_BITS_OUT),
		.BIN_PT(BIN_PT_IN),
		.ADD_LATENCY(ADD_LATENCY),
		.CONV_LATENCY(CONV_LATENCY),
		.BRAM_LATENCY(BRAM_LATENCY),
		.BRAM_MAP(BRAM_MAP),
		.BRAM_DELAYS(BRAM_DELAYS),
		.MAP_DIR(MAP_DIR),
		.PLATFORM(PLATFORM),
		.ASYNC(ASYNC)
	) u_bi_real_unscr_4x(
		.clk(clk),
		.sync(b_sync),
		.en(b_dvalid),
		.dvalid(dvalid),
		.even_re(b1_re),
		.even_im(b1_im),
		.odd_re(b2_re),
		.odd_im(b2_im),
		.sync_out(sync_out),
		.pol1_out_re(p_re[0]),
		.pol1_out_im(p_im[0]),
		.pol2_out_re(p_re[1]),
		.pol2_out_im(p_im[1]),
		.pol3_out_re(p_re[2]),
		.pol3_out_im(p_im[2]),
		.pol4_out_re(p_re[3]),
		.pol4_out_im(p_im[3])
	);
	genvar _gv_i_9;
	generate
		for (_gv_i_9 = 0; _gv_i_9 < (4 * NB); _gv_i_9 = _gv_i_9 + 1) begin : GEN_OUT
			localparam i = _gv_i_9;
			assign pol_out_re[(((4 * N_INPUTS) - 1) - i) * N_BITS_OUT+:N_BITS_OUT] = p_re[i % 4][((NB - 1) - (i / 4)) * N_BITS_OUT+:N_BITS_OUT];
			assign pol_out_im[(((4 * N_INPUTS) - 1) - i) * N_BITS_OUT+:N_BITS_OUT] = p_im[i % 4][((NB - 1) - (i / 4)) * N_BITS_OUT+:N_BITS_OUT];
		end
	endgenerate
endmodule
module fft_direct (
	clk,
	sync,
	shift,
	din_re,
	din_im,
	en,
	sync_out,
	dout_re,
	dout_im,
	of,
	dvalid
);
	parameter signed [31:0] N_STREAMS = 1;
	parameter signed [31:0] FFT_SIZE = 2;
	parameter signed [31:0] INPUT_BIT_WIDTH = 18;
	parameter signed [31:0] BIN_PT_IN = 17;
	parameter signed [31:0] COEFF_BIT_WIDTH = 18;
	parameter signed [31:0] MAP_TAIL = 1;
	parameter signed [31:0] LARGER_FFT_SIZE = 12;
	parameter signed [31:0] START_STAGE = 10;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] BRAM_LATENCY = 2;
	parameter signed [31:0] CONV_LATENCY = 1;
	parameter signed [31:0] QUANTIZATION = 1;
	parameter signed [31:0] OVERFLOW = 1;
	parameter signed [31:0] MAX_FANOUT = 4;
	parameter signed [31:0] BITGROWTH = 0;
	parameter signed [31:0] MAX_BITS = 19;
	parameter signed [31:0] HARDCODE_SHIFTS = 1;
	parameter signed [31:0] SHIFT_SCHEDULE = 3;
	parameter COEFF_DIR = "";
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] ASYNC = 0;
	parameter signed [31:0] ADD_PIPE_LATENCY = 0;
	parameter signed [31:0] MULT_PIPE_LATENCY = 0;
	parameter signed [31:0] COEFFS_BIT_LIMIT = 9;
	parameter signed [31:0] COEFF_SHARING = 1;
	parameter signed [31:0] COEFF_DECIMATION = 1;
	parameter signed [31:0] COEFF_GENERATION = 1;
	parameter signed [31:0] CAL_BITS = 1;
	parameter signed [31:0] N_BITS_ROTATION = 25;
	parameter signed [31:0] MULT_SPEC = 2;
	parameter signed [31:0] DSP48_ADDERS = 0;
	function automatic signed [31:0] stage_in_width;
		input reg signed [31:0] s;
		input reg signed [31:0] iw;
		input reg signed [31:0] bitgrowth;
		input reg signed [31:0] max_bits;
		reg [0:1] _sv2v_jump;
		begin
			_sv2v_jump = 2'b00;
			if (bitgrowth == 0) begin
				stage_in_width = iw;
				_sv2v_jump = 2'b11;
			end
			if (_sv2v_jump == 2'b00) begin
				stage_in_width = ((iw + s) < max_bits ? iw + s : max_bits);
				_sv2v_jump = 2'b11;
			end
		end
	endfunction
	function automatic signed [31:0] stage_grows;
		input reg signed [31:0] s;
		input reg signed [31:0] iw;
		input reg signed [31:0] bitgrowth;
		input reg signed [31:0] max_bits;
		stage_grows = ((bitgrowth != 0) && ((stage_in_width(s, iw, bitgrowth, max_bits) + 1) <= max_bits) ? 1 : 0);
	endfunction
	function automatic signed [31:0] out_width;
		input reg signed [31:0] f;
		input reg signed [31:0] iw;
		input reg signed [31:0] bitgrowth;
		input reg signed [31:0] max_bits;
		out_width = stage_in_width(f - 1, iw, bitgrowth, max_bits) + stage_grows(f - 1, iw, bitgrowth, max_bits);
	endfunction
	parameter signed [31:0] N_BITS_OUT = out_width(FFT_SIZE, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS);
	input wire clk;
	input wire sync;
	input wire [FFT_SIZE - 1:0] shift;
	input wire [((N_STREAMS << FFT_SIZE) * INPUT_BIT_WIDTH) - 1:0] din_re;
	input wire [((N_STREAMS << FFT_SIZE) * INPUT_BIT_WIDTH) - 1:0] din_im;
	input wire en;
	output wire sync_out;
	output wire [((N_STREAMS << FFT_SIZE) * N_BITS_OUT) - 1:0] dout_re;
	output wire [((N_STREAMS << FFT_SIZE) * N_BITS_OUT) - 1:0] dout_im;
	output wire [N_STREAMS - 1:0] of;
	output wire dvalid;
	function automatic signed [31:0] bit_rev;
		input reg signed [31:0] v;
		input reg signed [31:0] bits;
		reg signed [31:0] r;
		begin
			r = 0;
			begin : sv2v_autoblock_1
				reg signed [31:0] i;
				for (i = 0; i < bits; i = i + 1)
					r = r | (((v >> i) & 1) << ((bits - 1) - i));
			end
			bit_rev = r;
		end
	endfunction
	function automatic signed [31:0] coeff;
		input reg signed [31:0] s;
		input reg signed [31:0] u;
		input reg signed [31:0] r;
		reg signed [31:0] n;
		reg signed [31:0] sh;
		reg signed [31:0] num;
		reg [0:1] _sv2v_jump;
		begin
			n = u << ((FFT_SIZE - s) - 1);
			_sv2v_jump = 2'b00;
			if (MAP_TAIL == 0) begin
				coeff = n >> (FFT_SIZE - (s + 1));
				_sv2v_jump = 2'b11;
			end
			if (_sv2v_jump == 2'b00) begin
				num = n + (bit_rev(r, LARGER_FFT_SIZE - FFT_SIZE) << (FFT_SIZE - 1));
				sh = LARGER_FFT_SIZE - (START_STAGE + s);
				coeff = (sh >= 0 ? num >> sh : num << -sh);
				_sv2v_jump = 2'b11;
			end
		end
	endfunction
	function automatic signed [7:0] sv2v_cast_8_signed;
		input reg signed [7:0] inp;
		sv2v_cast_8_signed = inp;
	endfunction
	function automatic [7:0] sv2v_digit;
		input integer d;
		sv2v_digit = 8'd48 + d;
	endfunction
	localparam signed [31:0] F = FFT_SIZE;
	localparam signed [31:0] NS = N_STREAMS;
	localparam signed [31:0] HALF = 1 << (F - 1);
	localparam signed [31:0] L0 = NS * HALF;
	localparam signed [31:0] N_COEFFS = (MAP_TAIL != 0 ? 1 << (LARGER_FFT_SIZE - FFT_SIZE) : 1);
	localparam signed [31:0] TW_SIZE = (MAP_TAIL != 0 ? LARGER_FFT_SIZE : FFT_SIZE);
	generate
		if (F < 1) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/fft_direct.sv:321:21 - fft_direct.genblk1\n msg: ", "fft_direct: FFT_SIZE must be >= 1");
				$finish(1);
			end
		end
		if ((MAP_TAIL != 0) && (LARGER_FFT_SIZE < FFT_SIZE)) begin : genblk2
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/fft_direct.sv:323:9 - fft_direct.genblk2\n msg: ", "fft_direct: LARGER_FFT_SIZE must be >= FFT_SIZE");
				$finish(1);
			end
		end
	endgenerate
	localparam signed [31:0] WO = out_width(F, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS);
	wire [L0 - 1:0] bf_of [0:F - 1][0:HALF - 1];
	genvar _gv_s_3;
	function automatic [L0 - 1:0] sv2v_cast_E600B;
		input reg [L0 - 1:0] inp;
		sv2v_cast_E600B = inp;
	endfunction
	function automatic [WO - 1:0] sv2v_cast_B51DF;
		input reg [WO - 1:0] inp;
		sv2v_cast_B51DF = inp;
	endfunction
	generate
		for (_gv_s_3 = 0; _gv_s_3 < F; _gv_s_3 = _gv_s_3 + 1) begin : GEN_STAGE
			localparam s = _gv_s_3;
			localparam signed [31:0] L = NS << ((F - s) - 1);
			localparam signed [31:0] W_IN = stage_in_width(s, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS);
			localparam signed [31:0] GROW = stage_grows(s, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS);
			localparam signed [31:0] W_OUT = W_IN + GROW;
			localparam signed [31:0] DOWN = ((HARDCODE_SHIFTS != 0) && (((SHIFT_SCHEDULE >> s) & 1) != 0) ? 1 : 0);
			wire [WO - 1:0] bf_o1_re [0:HALF - 1][0:L0 - 1];
			wire [WO - 1:0] bf_o1_im [0:HALF - 1][0:L0 - 1];
			wire [WO - 1:0] bf_o2_re [0:HALF - 1][0:L0 - 1];
			wire [WO - 1:0] bf_o2_im [0:HALF - 1][0:L0 - 1];
			wire bf_s_out [0:HALF - 1];
			wire bf_e_out [0:HALF - 1];
			genvar _gv_u_1;
			for (_gv_u_1 = 0; _gv_u_1 < (1 << s); _gv_u_1 = _gv_u_1 + 1) begin : GEN_BF
				localparam u = _gv_u_1;
				localparam signed [31:0] C0 = coeff(s, u, 0);
				localparam signed [31:0] C1 = (N_COEFFS > 1 ? coeff(s, u, 1) : 0);
				wire [(L * W_IN) - 1:0] a_re;
				wire [(L * W_IN) - 1:0] a_im;
				wire [(L * W_IN) - 1:0] b_re;
				wire [(L * W_IN) - 1:0] b_im;
				wire [(L * W_OUT) - 1:0] o1_re;
				wire [(L * W_OUT) - 1:0] o1_im;
				wire [(L * W_OUT) - 1:0] o2_re;
				wire [(L * W_OUT) - 1:0] o2_im;
				wire [L - 1:0] o_of;
				wire s_in;
				wire s_out;
				wire e_in;
				wire e_out;
				genvar _gv_l_1;
				for (_gv_l_1 = 0; _gv_l_1 < L; _gv_l_1 = _gv_l_1 + 1) begin : GEN_LANE
					localparam l = _gv_l_1;
					if (s == 0) begin : GEN_FIRST
						assign a_re[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = din_re[(((N_STREAMS << FFT_SIZE) - 1) - (((l % NS) * (1 << F)) + (l / NS))) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH];
						assign a_im[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = din_im[(((N_STREAMS << FFT_SIZE) - 1) - (((l % NS) * (1 << F)) + (l / NS))) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH];
						assign b_re[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = din_re[(((N_STREAMS << FFT_SIZE) - 1) - ((((l + L0) % NS) * (1 << F)) + ((l + L0) / NS))) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH];
						assign b_im[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = din_im[(((N_STREAMS << FFT_SIZE) - 1) - ((((l + L0) % NS) * (1 << F)) + ((l + L0) / NS))) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH];
					end
					else if ((u % 2) == 0) begin : GEN_FROM_P
						function automatic [W_IN - 1:0] sv2v_cast_D1E4E;
							input reg [W_IN - 1:0] inp;
							sv2v_cast_D1E4E = inp;
						endfunction
						assign a_re[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = sv2v_cast_D1E4E(GEN_STAGE[s - 1].bf_o1_re[u / 2][l]);
						assign a_im[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = sv2v_cast_D1E4E(GEN_STAGE[s - 1].bf_o1_im[u / 2][l]);
						assign b_re[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = sv2v_cast_D1E4E(GEN_STAGE[s - 1].bf_o1_re[u / 2][l + L]);
						assign b_im[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = sv2v_cast_D1E4E(GEN_STAGE[s - 1].bf_o1_im[u / 2][l + L]);
					end
					else begin : GEN_FROM_Q
						function automatic [W_IN - 1:0] sv2v_cast_D1E4E;
							input reg [W_IN - 1:0] inp;
							sv2v_cast_D1E4E = inp;
						endfunction
						assign a_re[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = sv2v_cast_D1E4E(GEN_STAGE[s - 1].bf_o2_re[u / 2][l]);
						assign a_im[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = sv2v_cast_D1E4E(GEN_STAGE[s - 1].bf_o2_im[u / 2][l]);
						assign b_re[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = sv2v_cast_D1E4E(GEN_STAGE[s - 1].bf_o2_re[u / 2][l + L]);
						assign b_im[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)] = sv2v_cast_D1E4E(GEN_STAGE[s - 1].bf_o2_im[u / 2][l + L]);
					end
				end
				if (s == 0) begin : GEN_SYNC_IN
					assign s_in = sync;
					assign e_in = en;
				end
				else begin : GEN_SYNC_CHAIN
					assign s_in = GEN_STAGE[s - 1].bf_s_out[u / 2];
					assign e_in = GEN_STAGE[s - 1].bf_e_out[u / 2];
				end
				assign bf_of[s][u] = sv2v_cast_E600B(o_of);
				butterfly_direct #(
					.N_INPUTS(L),
					.BIPLEX(0),
					.FFT_SIZE(TW_SIZE),
					.N_COEFFS(N_COEFFS),
					.COEFF_0(C0),
					.COEFF_1(C1),
					.STEP_PERIOD(0),
					.INIT_FILE((((s) >= 100) ? ((u) >= 100) ? {COEFF_DIR, "twiddle_direct_s", sv2v_digit((s) / 100), sv2v_digit(((s) / 10) % 10), sv2v_digit((s) % 10), "_", sv2v_digit((u) / 100), sv2v_digit(((u) / 10) % 10), sv2v_digit((u) % 10), ".mem"} : ((u) >= 10) ? {COEFF_DIR, "twiddle_direct_s", sv2v_digit((s) / 100), sv2v_digit(((s) / 10) % 10), sv2v_digit((s) % 10), "_", sv2v_digit((u) / 10), sv2v_digit((u) % 10), ".mem"} : {COEFF_DIR, "twiddle_direct_s", sv2v_digit((s) / 100), sv2v_digit(((s) / 10) % 10), sv2v_digit((s) % 10), "_", sv2v_digit(u), ".mem"} : ((s) >= 10) ? ((u) >= 100) ? {COEFF_DIR, "twiddle_direct_s", sv2v_digit((s) / 10), sv2v_digit((s) % 10), "_", sv2v_digit((u) / 100), sv2v_digit(((u) / 10) % 10), sv2v_digit((u) % 10), ".mem"} : ((u) >= 10) ? {COEFF_DIR, "twiddle_direct_s", sv2v_digit((s) / 10), sv2v_digit((s) % 10), "_", sv2v_digit((u) / 10), sv2v_digit((u) % 10), ".mem"} : {COEFF_DIR, "twiddle_direct_s", sv2v_digit((s) / 10), sv2v_digit((s) % 10), "_", sv2v_digit(u), ".mem"} : ((u) >= 100) ? {COEFF_DIR, "twiddle_direct_s", sv2v_digit(s), "_", sv2v_digit((u) / 100), sv2v_digit(((u) / 10) % 10), sv2v_digit((u) % 10), ".mem"} : ((u) >= 10) ? {COEFF_DIR, "twiddle_direct_s", sv2v_digit(s), "_", sv2v_digit((u) / 10), sv2v_digit((u) % 10), ".mem"} : {COEFF_DIR, "twiddle_direct_s", sv2v_digit(s), "_", sv2v_digit(u), ".mem"})),
					.COEFF_BIT_WIDTH(COEFF_BIT_WIDTH),
					.INPUT_BIT_WIDTH(W_IN),
					.BIN_PT_IN(BIN_PT_IN),
					.BITGROWTH(GROW),
					.DOWNSHIFT(DOWN),
					.HARDCODE_SHIFTS(HARDCODE_SHIFTS),
					.ADD_LATENCY(ADD_LATENCY),
					.MULT_LATENCY(MULT_LATENCY),
					.BRAM_LATENCY(BRAM_LATENCY),
					.CONV_LATENCY(CONV_LATENCY),
					.QUANTIZATION(QUANTIZATION),
					.OVERFLOW(OVERFLOW),
					.MAX_FANOUT(MAX_FANOUT),
					.ASYNC(ASYNC),
					.PLATFORM(PLATFORM)
				) u_butterfly(
					.clk(clk),
					.a_re(a_re),
					.a_im(a_im),
					.b_re(b_re),
					.b_im(b_im),
					.sync_in(s_in),
					.shift(shift[s]),
					.en(e_in),
					.apbw_re(o1_re),
					.apbw_im(o1_im),
					.ambw_re(o2_re),
					.ambw_im(o2_im),
					.of(o_of),
					.sync_out(s_out),
					.dvalid(e_out)
				);
				genvar _gv_l_2;
				for (_gv_l_2 = 0; _gv_l_2 < L; _gv_l_2 = _gv_l_2 + 1) begin : GEN_BF_OUT
					localparam l = _gv_l_2;
					assign bf_o1_re[u][l] = sv2v_cast_B51DF(o1_re[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * (stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS))+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)]);
					assign bf_o1_im[u][l] = sv2v_cast_B51DF(o1_im[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * (stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS))+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)]);
					assign bf_o2_re[u][l] = sv2v_cast_B51DF(o2_re[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * (stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS))+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)]);
					assign bf_o2_im[u][l] = sv2v_cast_B51DF(o2_im[(((NS << ((F - _gv_s_3) - 32'sd1)) - 1) - l) * (stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS))+:stage_in_width(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS) + stage_grows(_gv_s_3, INPUT_BIT_WIDTH, BITGROWTH, MAX_BITS)]);
				end
				assign bf_s_out[u] = s_out;
				assign bf_e_out[u] = e_out;
			end
		end
	endgenerate
	genvar _gv_st_1;
	generate
		for (_gv_st_1 = 0; _gv_st_1 < NS; _gv_st_1 = _gv_st_1 + 1) begin : GEN_OUT_S
			localparam st = _gv_st_1;
			genvar _gv_n_15;
			for (_gv_n_15 = 0; _gv_n_15 < (1 << F); _gv_n_15 = _gv_n_15 + 1) begin : GEN_OUT_N
				localparam n = _gv_n_15;
				localparam signed [31:0] P = bit_rev(n, F);
				if ((P % 2) == 0) begin : GEN_P
					assign dout_re[(((N_STREAMS << FFT_SIZE) - 1) - ((st * (1 << F)) + n)) * N_BITS_OUT+:N_BITS_OUT] = GEN_STAGE[F - 1].bf_o1_re[P / 2][st];
					assign dout_im[(((N_STREAMS << FFT_SIZE) - 1) - ((st * (1 << F)) + n)) * N_BITS_OUT+:N_BITS_OUT] = GEN_STAGE[F - 1].bf_o1_im[P / 2][st];
				end
				else begin : GEN_Q
					assign dout_re[(((N_STREAMS << FFT_SIZE) - 1) - ((st * (1 << F)) + n)) * N_BITS_OUT+:N_BITS_OUT] = GEN_STAGE[F - 1].bf_o2_re[P / 2][st];
					assign dout_im[(((N_STREAMS << FFT_SIZE) - 1) - ((st * (1 << F)) + n)) * N_BITS_OUT+:N_BITS_OUT] = GEN_STAGE[F - 1].bf_o2_im[P / 2][st];
				end
			end
		end
	endgenerate
	assign sync_out = GEN_STAGE[F - 1].bf_s_out[0];
	assign dvalid = GEN_STAGE[F - 1].bf_e_out[0];
	generate
		if (F == 1) begin : GEN_OF_SINGLE
			assign of = bf_of[0][0][NS - 1:0];
		end
		else begin : GEN_OF_TREE
			wire [(F * L0) - 1:0] stage_vec;
			wire [L0 - 1:0] or_vec;
			wire [(HALF * NS) - 1:0] parts;
			wire [NS - 1:0] of_lsb;
			genvar _gv_s_4;
			for (_gv_s_4 = 0; _gv_s_4 < F; _gv_s_4 = _gv_s_4 + 1) begin : GEN_VEC
				localparam s = _gv_s_4;
				localparam signed [31:0] L = NS << ((F - s) - 1);
				genvar _gv_u_2;
				for (_gv_u_2 = 0; _gv_u_2 < (1 << s); _gv_u_2 = _gv_u_2 + 1) begin : GEN_BF
					localparam u = _gv_u_2;
					genvar _gv_l_3;
					for (_gv_l_3 = 0; _gv_l_3 < L; _gv_l_3 = _gv_l_3 + 1) begin : GEN_LANE
						localparam l = _gv_l_3;
						assign stage_vec[(((F - 1) - s) * L0) + ((u * L) + l)] = bf_of[s][u][(L - 1) - l];
					end
				end
			end
			localparam reg sv2v_pd_u_of_or_en = 1'b1;
			logical #(
				.NBITS(L0),
				.NINPUTS(F),
				.LATENCY(2),
				.FUNC(2)
			) u_of_or(
				.en(sv2v_pd_u_of_or_en),
				.clk(clk),
				.din(stage_vec),
				.dout(or_vec)
			);
			genvar _gv_pt_1;
			for (_gv_pt_1 = 0; _gv_pt_1 < HALF; _gv_pt_1 = _gv_pt_1 + 1) begin : GEN_PART
				localparam pt = _gv_pt_1;
				assign parts[((HALF - 1) - pt) * NS+:NS] = or_vec[pt * NS+:NS];
			end
			localparam reg sv2v_pd_u_combine_en = 1'b1;
			logical #(
				.NBITS(NS),
				.NINPUTS(HALF),
				.LATENCY(2),
				.FUNC(2)
			) u_combine(
				.en(sv2v_pd_u_combine_en),
				.clk(clk),
				.din(parts),
				.dout(of_lsb)
			);
			genvar _gv_s_5;
			for (_gv_s_5 = 0; _gv_s_5 < NS; _gv_s_5 = _gv_s_5 + 1) begin : GEN_OF_BIT
				localparam s = _gv_s_5;
				assign of[(NS - 1) - s] = of_lsb[s];
			end
		end
	endgenerate
endmodule
module fft_stage_n (
	clk,
	in1_re,
	in1_im,
	in2_re,
	in2_im,
	of_in,
	sync,
	shift,
	en,
	out1_re,
	out1_im,
	out2_re,
	out2_im,
	of,
	sync_out,
	dvalid
);
	reg _sv2v_0;
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] FFT_SIZE = 5;
	parameter signed [31:0] FFT_STAGE = 5;
	parameter signed [31:0] INPUT_BIT_WIDTH = 18;
	parameter signed [31:0] BIN_PT_IN = 17;
	parameter signed [31:0] COEFF_BIT_WIDTH = 18;
	parameter signed [31:0] BITGROWTH = 0;
	parameter signed [31:0] DOWNSHIFT = 0;
	parameter signed [31:0] HARDCODE_SHIFTS = 0;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] BRAM_LATENCY = 1;
	parameter signed [31:0] CONV_LATENCY = 1;
	parameter signed [31:0] QUANTIZATION = 1;
	parameter signed [31:0] OVERFLOW = 0;
	parameter signed [31:0] DELAYS_BRAM = 1;
	parameter signed [31:0] MAX_FANOUT = 1;
	parameter INIT_FILE = "";
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] ASYNC = 0;
	parameter signed [31:0] FLOATING_POINT = 0;
	parameter signed [31:0] FLOAT_TYPE = 1;
	parameter signed [31:0] EXP_WIDTH = 8;
	parameter signed [31:0] FRAC_WIDTH = 24;
	parameter signed [31:0] ADD_PIPE_LATENCY = 0;
	parameter signed [31:0] MULT_PIPE_LATENCY = 0;
	parameter signed [31:0] COEFFS_BIT_LIMIT = 8;
	parameter signed [31:0] COEFF_SHARING = 1;
	parameter signed [31:0] COEFF_DECIMATION = 1;
	parameter signed [31:0] USE_HDL = 0;
	parameter signed [31:0] USE_EMBEDDED = 0;
	parameter signed [31:0] DSP48_ADDERS = 0;
	parameter signed [31:0] REG_RETIMING = 1;
	parameter signed [31:0] N_BITS_OUT = (BITGROWTH != 0 ? INPUT_BIT_WIDTH + 1 : INPUT_BIT_WIDTH);
	input wire clk;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] in1_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] in1_im;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] in2_re;
	input wire [(N_INPUTS * INPUT_BIT_WIDTH) - 1:0] in2_im;
	input wire [N_INPUTS - 1:0] of_in;
	input wire sync;
	input wire [FFT_SIZE - 1:0] shift;
	input wire en;
	output wire [(N_INPUTS * N_BITS_OUT) - 1:0] out1_re;
	output wire [(N_INPUTS * N_BITS_OUT) - 1:0] out1_im;
	output wire [(N_INPUTS * N_BITS_OUT) - 1:0] out2_re;
	output wire [(N_INPUTS * N_BITS_OUT) - 1:0] out2_im;
	output wire [N_INPUTS - 1:0] of;
	output wire sync_out;
	output wire dvalid;
	function automatic signed [63:0] sv2v_cast_64_signed;
		input reg signed [63:0] inp;
		sv2v_cast_64_signed = inp;
	endfunction
	function automatic signed [31:0] ceil_log_ratio;
		input reg signed [31:0] n;
		input reg signed [31:0] mf;
		reg signed [31:0] k;
		reg signed [63:0] p;
		reg [0:1] _sv2v_jump;
		begin
			k = 0;
			p = 1;
			_sv2v_jump = 2'b00;
			if (mf <= 2) begin
				ceil_log_ratio = $clog2(n);
				_sv2v_jump = 2'b11;
			end
			if (_sv2v_jump == 2'b00) begin
				while (p < sv2v_cast_64_signed(n)) begin
					p = p * sv2v_cast_64_signed(mf);
					k = k + 1;
				end
				ceil_log_ratio = k;
				_sv2v_jump = 2'b11;
			end
		end
	endfunction
	localparam signed [31:0] ND = 1 << (FFT_SIZE - FFT_STAGE);
	localparam signed [31:0] IW = INPUT_BIT_WIDTH;
	localparam signed [31:0] USE_BRAM = ((DELAYS_BRAM != 0) && (ND >= BRAM_LATENCY) ? 1 : 0);
	localparam signed [31:0] MIN_LATENCY = (MAX_FANOUT <= 1 ? 1 : 0);
	localparam signed [31:0] RIV = FFT_SIZE - FFT_STAGE;
	localparam signed [31:0] WORD_SIZE = (RIV >= 14 ? 1 : (RIV >= 13 ? 2 : (RIV >= 12 ? 4 : (RIV >= 11 ? 9 : (RIV >= 10 ? 18 : 36)))));
	localparam signed [31:0] N_BRAMS = ((((N_INPUTS * IW) * 2) + WORD_SIZE) - 1) / WORD_SIZE;
	localparam signed [31:0] FAN_RAW = (USE_BRAM != 0 ? ceil_log_ratio(N_BRAMS, MAX_FANOUT) - 1 : ceil_log_ratio(N_INPUTS, MAX_FANOUT) - 1);
	localparam signed [31:0] FAN_LATENCY = (FAN_RAW > MIN_LATENCY ? FAN_RAW : MIN_LATENCY);
	localparam signed [31:0] P = FAN_LATENCY + (USE_BRAM != 0 ? BRAM_LATENCY : 0);
	localparam signed [31:0] MUX_LATENCY = (((IW * N_INPUTS) * 2) <= 200 ? 1 : 2);
	localparam signed [31:0] CNT_BITS = (FFT_SIZE - FFT_STAGE) + 1;
	localparam signed [31:0] LANES_W = (N_INPUTS * 2) * IW;
	localparam signed [31:0] N_COEFFS = (FFT_STAGE == 1 ? 1 : 1 << (FFT_STAGE - 1));
	localparam signed [31:0] STEP_PERIOD = FFT_SIZE - FFT_STAGE;
	generate
		if (FLOATING_POINT != 0) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/fft_stage_n.sv:298:30 - fft_stage_n.genblk1\n msg: ", "fft_stage_n: FLOATING_POINT is not implemented");
				$finish(1);
			end
		end
		if ((FFT_STAGE < 1) || (FFT_STAGE > FFT_SIZE)) begin : genblk2
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/fft_stage_n.sv:299:48 - fft_stage_n.genblk2\n msg: ", "fft_stage_n: need 1 <= FFT_STAGE <= FFT_SIZE");
				$finish(1);
			end
		end
	endgenerate
	wire [LANES_W - 1:0] in1_w;
	wire [LANES_W - 1:0] in2_w;
	wire [LANES_W - 1:0] x1_w;
	wire [LANES_W - 1:0] x2_w;
	wire [LANES_W - 1:0] mux1_w;
	wire [LANES_W - 1:0] mux0_w;
	wire [LANES_W - 1:0] a_w;
	wire [LANES_W - 1:0] b_w;
	genvar _gv_n_16;
	generate
		for (_gv_n_16 = 0; _gv_n_16 < N_INPUTS; _gv_n_16 = _gv_n_16 + 1) begin : GEN_PACK
			localparam n = _gv_n_16;
			assign in1_w[((2 * n) + 1) * IW+:IW] = in1_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH];
			assign in1_w[(2 * n) * IW+:IW] = in1_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH];
			assign in2_w[((2 * n) + 1) * IW+:IW] = in2_re[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH];
			assign in2_w[(2 * n) * IW+:IW] = in2_im[((N_INPUTS - 1) - n) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH];
		end
	endgenerate
	wire sync_bf;
	wire en_bf;
	wire [CNT_BITS - 1:0] cnt;
	generate
		if (ASYNC == 0) begin : GEN_SYNC
			wire sync_d;
			wire sync_bf_pre;
			pipeline #(
				.BITWIDTH(LANES_W),
				.CSP_LATENCY(P)
			) u_x1(
				.clk(clk),
				.din(in1_w),
				.dout(x1_w)
			);
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(P)
			) u_sync_d(
				.clk(clk),
				.din(sync),
				.dout(sync_d)
			);
			if (USE_BRAM != 0) begin : GEN_BRAM
				localparam reg sv2v_pd_u_x2_en = 1'b1;
				delay_bram #(
					.BITWIDTH(LANES_W),
					.DELAY_LEN(P + ND),
					.PLATFORM(PLATFORM)
				) u_x2(
					.en(sv2v_pd_u_x2_en),
					.clk(clk),
					.din(in2_w),
					.dout(x2_w)
				);
				localparam reg sv2v_pd_u_a_en = 1'b1;
				delay_bram #(
					.BITWIDTH(LANES_W),
					.DELAY_LEN(P + ND),
					.PLATFORM(PLATFORM)
				) u_a(
					.en(sv2v_pd_u_a_en),
					.clk(clk),
					.din(mux1_w),
					.dout(a_w)
				);
			end
			else begin : GEN_REGS
				pipeline #(
					.BITWIDTH(LANES_W),
					.CSP_LATENCY(P + ND)
				) u_x2(
					.clk(clk),
					.din(in2_w),
					.dout(x2_w)
				);
				pipeline #(
					.BITWIDTH(LANES_W),
					.CSP_LATENCY(P + ND)
				) u_a(
					.clk(clk),
					.din(mux1_w),
					.dout(a_w)
				);
			end
			localparam [0:0] sv2v_pd_u_counter_load = 1'b0;
			localparam signed [31:0] sv2v_pd_u_counter_NBITS = CNT_BITS;
			localparam [sv2v_pd_u_counter_NBITS - 1:0] sv2v_pd_u_counter_din = 1'sb0;
			localparam [0:0] sv2v_pd_u_counter_up = 1'b1;
			counter #(
				.COUNTER_TYPE(0),
				.NBITS(CNT_BITS),
				.COUNT_DIR(0),
				.INIT_VAL(0),
				.STEP(1),
				.ENABLE_SYNC_RST(1),
				.ENABLE_ENABLE(0)
			) u_counter(
				.load(sv2v_pd_u_counter_load),
				.din(sv2v_pd_u_counter_din),
				.up(sv2v_pd_u_counter_up),
				.clk(clk),
				.rst(sync_d),
				.enable(1'b1),
				.dout(cnt)
			);
			localparam reg sv2v_pd_u_mux1_en = 1'b1;
			multiplexer #(
				.NBITS(LANES_W),
				.NINPUTS(2),
				.LATENCY(MUX_LATENCY)
			) u_mux1(
				.en(sv2v_pd_u_mux1_en),
				.clk(clk),
				.din({x1_w, x2_w}),
				.sel(cnt[CNT_BITS - 1]),
				.dout(mux1_w)
			);
			localparam reg sv2v_pd_u_mux0_en = 1'b1;
			multiplexer #(
				.NBITS(LANES_W),
				.NINPUTS(2),
				.LATENCY(MUX_LATENCY)
			) u_mux0(
				.en(sv2v_pd_u_mux0_en),
				.clk(clk),
				.din({x2_w, x1_w}),
				.sel(cnt[CNT_BITS - 1]),
				.dout(mux0_w)
			);
			pipeline #(
				.BITWIDTH(LANES_W),
				.CSP_LATENCY(P)
			) u_b(
				.clk(clk),
				.din(mux0_w),
				.dout(b_w)
			);
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(P + MUX_LATENCY)
			) u_sync_pre(
				.clk(clk),
				.din(sync_d),
				.dout(sync_bf_pre)
			);
			sync_delay #(.DELAY_LEN(ND)) u_sync_delay(
				.clk(clk),
				.din(sync_bf_pre),
				.dout(sync_bf)
			);
			assign en_bf = 1'b1;
		end
		else begin : GEN_ASYNC
			wire sync_d;
			wire sync_m;
			wire sync_frame;
			wire en_p;
			wire en_pm;
			pipeline #(
				.BITWIDTH(LANES_W),
				.CSP_LATENCY(P)
			) u_x1(
				.clk(clk),
				.din(in1_w),
				.dout(x1_w)
			);
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(P)
			) u_sync_d(
				.clk(clk),
				.din(sync),
				.dout(sync_d)
			);
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(P)
			) u_en_p(
				.clk(clk),
				.din(en),
				.dout(en_p)
			);
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(MUX_LATENCY)
			) u_en_pm(
				.clk(clk),
				.din(en_p),
				.dout(en_pm)
			);
			localparam [0:0] sv2v_pd_u_counter_load = 1'b0;
			localparam signed [31:0] sv2v_pd_u_counter_NBITS = CNT_BITS;
			localparam [sv2v_pd_u_counter_NBITS - 1:0] sv2v_pd_u_counter_din = 1'sb0;
			localparam [0:0] sv2v_pd_u_counter_up = 1'b1;
			counter #(
				.COUNTER_TYPE(0),
				.NBITS(CNT_BITS),
				.COUNT_DIR(0),
				.INIT_VAL(0),
				.STEP(1),
				.ENABLE_SYNC_RST(1),
				.ENABLE_ENABLE(1)
			) u_counter(
				.load(sv2v_pd_u_counter_load),
				.din(sv2v_pd_u_counter_din),
				.up(sv2v_pd_u_counter_up),
				.clk(clk),
				.rst(sync_d),
				.enable(en_p),
				.dout(cnt)
			);
			localparam reg sv2v_pd_u_mux1_en = 1'b1;
			multiplexer #(
				.NBITS(LANES_W),
				.NINPUTS(2),
				.LATENCY(MUX_LATENCY)
			) u_mux1(
				.en(sv2v_pd_u_mux1_en),
				.clk(clk),
				.din({x1_w, x2_w}),
				.sel(cnt[CNT_BITS - 1]),
				.dout(mux1_w)
			);
			localparam reg sv2v_pd_u_mux0_en = 1'b1;
			multiplexer #(
				.NBITS(LANES_W),
				.NINPUTS(2),
				.LATENCY(MUX_LATENCY)
			) u_mux0(
				.en(sv2v_pd_u_mux0_en),
				.clk(clk),
				.din({x2_w, x1_w}),
				.sel(cnt[CNT_BITS - 1]),
				.dout(mux0_w)
			);
			pipeline #(
				.BITWIDTH(LANES_W),
				.CSP_LATENCY(P)
			) u_b(
				.clk(clk),
				.din(mux0_w),
				.dout(b_w)
			);
			if (USE_BRAM != 0) begin : GEN_BRAM
				wire [(2 * LANES_W) - 1:0] ram_d;
				wire [LANES_W - 1:0] ram_q [0:1];
				wire [0:1] ram_en;
				assign ram_d = {in2_w, mux1_w};
				assign ram_en = {en, en_pm};
				genvar _gv_r_1;
				for (_gv_r_1 = 0; _gv_r_1 < 2; _gv_r_1 = _gv_r_1 + 1) begin : GEN_RAM
					localparam r = _gv_r_1;
					wire [LANES_W - 1:0] d_f;
					wire [LANES_W - 1:0] q1;
					wire we_f;
					wire [RIV - 1:0] addr;
					wire [RIV - 1:0] addr_f;
					localparam [0:0] sv2v_pd_u_addr_load = 1'b0;
					localparam signed [31:0] sv2v_pd_u_addr_NBITS = RIV;
					localparam [sv2v_pd_u_addr_NBITS - 1:0] sv2v_pd_u_addr_din = 1'sb0;
					localparam [0:0] sv2v_pd_u_addr_up = 1'b1;
					counter #(
						.COUNTER_TYPE(0),
						.NBITS(RIV),
						.COUNT_DIR(0),
						.INIT_VAL(0),
						.STEP(1),
						.ENABLE_SYNC_RST(0),
						.ENABLE_ENABLE(1)
					) u_addr(
						.load(sv2v_pd_u_addr_load),
						.din(sv2v_pd_u_addr_din),
						.up(sv2v_pd_u_addr_up),
						.clk(clk),
						.rst(1'b0),
						.enable(ram_en[r]),
						.dout(addr)
					);
					pipeline #(
						.BITWIDTH(RIV),
						.CSP_LATENCY(FAN_LATENCY)
					) u_addr_f(
						.clk(clk),
						.din(addr),
						.dout(addr_f)
					);
					pipeline #(
						.BITWIDTH(LANES_W),
						.CSP_LATENCY(FAN_LATENCY)
					) u_din_f(
						.clk(clk),
						.din(ram_d[(1 - r) * LANES_W+:LANES_W]),
						.dout(d_f)
					);
					pipeline #(
						.BITWIDTH(1),
						.CSP_LATENCY(FAN_LATENCY)
					) u_we_f(
						.clk(clk),
						.din(ram_en[r]),
						.dout(we_f)
					);
					localparam reg sv2v_pd_u_ram_rst = 1'b0;
					localparam reg sv2v_pd_u_ram_en = 1'b1;
					single_port_ram #(
						.DATA_WIDTH(LANES_W),
						.ADDR_WIDTH(RIV),
						.PLATFORM(PLATFORM)
					) u_ram(
						.rst(sv2v_pd_u_ram_rst),
						.en(sv2v_pd_u_ram_en),
						.clk(clk),
						.we(we_f),
						.addr(addr_f),
						.din(d_f),
						.dout(q1)
					);
					pipeline #(
						.BITWIDTH(LANES_W),
						.CSP_LATENCY(BRAM_LATENCY - 1)
					) u_q(
						.clk(clk),
						.din(q1),
						.dout(ram_q[r])
					);
				end
				assign x2_w = ram_q[0];
				assign a_w = ram_q[1];
			end
			else begin : GEN_REGS
				wire [LANES_W - 1:0] in2_p;
				wire [LANES_W - 1:0] mux1_p;
				wire en_f;
				wire en_pmf;
				pipeline #(
					.BITWIDTH(LANES_W),
					.CSP_LATENCY(P)
				) u_din2(
					.clk(clk),
					.din(in2_w),
					.dout(in2_p)
				);
				pipeline #(
					.BITWIDTH(LANES_W),
					.CSP_LATENCY(P)
				) u_dmux1(
					.clk(clk),
					.din(mux1_w),
					.dout(mux1_p)
				);
				pipeline #(
					.BITWIDTH(1),
					.CSP_LATENCY(P)
				) u_den0(
					.clk(clk),
					.din(en),
					.dout(en_f)
				);
				pipeline #(
					.BITWIDTH(1),
					.CSP_LATENCY(P)
				) u_den1(
					.clk(clk),
					.din(en_pm),
					.dout(en_pmf)
				);
				delay_srl #(
					.BITWIDTH(LANES_W),
					.DELAY_LEN(ND),
					.USE_ENABLE(1),
					.USE_RST(0)
				) u_delay0(
					.clk(clk),
					.rst(1'b0),
					.en(en_f),
					.din(in2_p),
					.dout(x2_w)
				);
				delay_srl #(
					.BITWIDTH(LANES_W),
					.DELAY_LEN(ND),
					.USE_ENABLE(1),
					.USE_RST(0)
				) u_delay1(
					.clk(clk),
					.rst(1'b0),
					.en(en_pmf),
					.din(mux1_p),
					.dout(a_w)
				);
			end
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(MUX_LATENCY)
			) u_dsync1(
				.clk(clk),
				.din(sync_d),
				.dout(sync_m)
			);
			localparam signed [31:0] SB = ($clog2(ND + 1) > 2 ? $clog2(ND + 1) : 2);
			wire [SB - 1:0] scnt;
			reg [SB - 1:0] scnt_next;
			always @(*) begin
				if (_sv2v_0)
					;
				if (sync_m) begin : sv2v_autoblock_1
					reg signed [SB - 1:0] sv2v_tmp_cast;
					sv2v_tmp_cast = ND;
					scnt_next = sv2v_tmp_cast;
				end
				else if (en_pm && (scnt != {SB {1'sb0}}))
					scnt_next = scnt - 1'b1;
				else
					scnt_next = scnt;
			end
			register #(
				.BITWIDTH(SB),
				.USE_RST(0),
				.USE_ENABLE(0),
				.INIT_VAL(0)
			) u_scnt(
				.clk(clk),
				.rst(1'b0),
				.en(1'b1),
				.d(scnt_next),
				.q(scnt)
			);
			function automatic signed [SB - 1:0] sv2v_cast_C2F86_signed;
				input reg signed [SB - 1:0] inp;
				sv2v_cast_C2F86_signed = inp;
			endfunction
			assign sync_frame = scnt == sv2v_cast_C2F86_signed(1);
			localparam reg sv2v_pd_u_logical0_en = 1'b1;
			logical #(
				.NBITS(1),
				.NINPUTS(2),
				.LATENCY(P),
				.FUNC(0)
			) u_logical0(
				.en(sv2v_pd_u_logical0_en),
				.clk(clk),
				.din({sync_frame, en_pm}),
				.dout(sync_bf)
			);
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(P)
			) u_delay4(
				.clk(clk),
				.din(en_pm),
				.dout(en_bf)
			);
		end
	endgenerate
	wire [(N_INPUTS * IW) - 1:0] a_re;
	wire [(N_INPUTS * IW) - 1:0] a_im;
	wire [(N_INPUTS * IW) - 1:0] b_re;
	wire [(N_INPUTS * IW) - 1:0] b_im;
	wire [N_INPUTS - 1:0] bf_of;
	genvar _gv_n_17;
	generate
		for (_gv_n_17 = 0; _gv_n_17 < N_INPUTS; _gv_n_17 = _gv_n_17 + 1) begin : GEN_UNPACK
			localparam n = _gv_n_17;
			assign a_re[((N_INPUTS - 1) - n) * IW+:IW] = a_w[((2 * n) + 1) * IW+:IW];
			assign a_im[((N_INPUTS - 1) - n) * IW+:IW] = a_w[(2 * n) * IW+:IW];
			assign b_re[((N_INPUTS - 1) - n) * IW+:IW] = b_w[((2 * n) + 1) * IW+:IW];
			assign b_im[((N_INPUTS - 1) - n) * IW+:IW] = b_w[(2 * n) * IW+:IW];
		end
	endgenerate
	butterfly_direct #(
		.N_INPUTS(N_INPUTS),
		.BIPLEX(1),
		.FFT_SIZE(FFT_SIZE),
		.N_COEFFS(N_COEFFS),
		.COEFF_0(0),
		.COEFF_1(1),
		.STEP_PERIOD(STEP_PERIOD),
		.INIT_FILE(INIT_FILE),
		.COEFF_BIT_WIDTH(COEFF_BIT_WIDTH),
		.INPUT_BIT_WIDTH(IW),
		.BIN_PT_IN(BIN_PT_IN),
		.BITGROWTH(BITGROWTH),
		.DOWNSHIFT(DOWNSHIFT),
		.HARDCODE_SHIFTS(HARDCODE_SHIFTS),
		.ADD_LATENCY(ADD_LATENCY),
		.MULT_LATENCY(MULT_LATENCY),
		.BRAM_LATENCY(BRAM_LATENCY),
		.CONV_LATENCY(CONV_LATENCY),
		.QUANTIZATION(QUANTIZATION),
		.OVERFLOW(OVERFLOW),
		.MAX_FANOUT(MAX_FANOUT),
		.ASYNC(ASYNC),
		.PLATFORM(PLATFORM)
	) u_butterfly(
		.clk(clk),
		.a_re(a_re),
		.a_im(a_im),
		.b_re(b_re),
		.b_im(b_im),
		.sync_in(sync_bf),
		.shift(shift[FFT_STAGE - 1]),
		.en(en_bf),
		.dvalid(dvalid),
		.apbw_re(out1_re),
		.apbw_im(out1_im),
		.ambw_re(out2_re),
		.ambw_im(out2_im),
		.of(bf_of),
		.sync_out(sync_out)
	);
	localparam reg sv2v_pd_u_of_or_en = 1'b1;
	logical #(
		.NBITS(N_INPUTS),
		.NINPUTS(2),
		.LATENCY(1),
		.FUNC(2)
	) u_of_or(
		.en(sv2v_pd_u_of_or_en),
		.clk(clk),
		.din({bf_of, of_in}),
		.dout(of)
	);
	initial _sv2v_0 = 0;
endmodule
module fft_unscrambler (
	clk,
	sync,
	din_re,
	din_im,
	en,
	sync_out,
	dout_re,
	dout_im,
	dvalid
);
	parameter signed [31:0] N_STREAMS = 2;
	parameter signed [31:0] FFT_SIZE = 15;
	parameter signed [31:0] N_INPUTS = 2;
	parameter signed [31:0] N_BITS_IN = 18;
	parameter signed [31:0] BRAM_LATENCY = 2;
	parameter signed [31:0] COEFFS_BIT_LIMIT = 8;
	parameter MAP_INIT_FILE = "";
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] ASYNC = 0;
	input wire clk;
	input wire sync;
	input wire [((N_STREAMS << N_INPUTS) * N_BITS_IN) - 1:0] din_re;
	input wire [((N_STREAMS << N_INPUTS) * N_BITS_IN) - 1:0] din_im;
	input wire en;
	output wire sync_out;
	output wire [((N_STREAMS << N_INPUTS) * N_BITS_IN) - 1:0] dout_re;
	output wire [((N_STREAMS << N_INPUTS) * N_BITS_IN) - 1:0] dout_im;
	output wire dvalid;
	localparam signed [31:0] G = 1 << N_INPUTS;
	localparam signed [31:0] B = N_BITS_IN;
	localparam signed [31:0] WG = (2 * B) * N_STREAMS;
	localparam signed [31:0] M = FFT_SIZE - N_INPUTS;
	localparam signed [31:0] MAP_LEN = 1 << M;
	function automatic signed [31:0] gcd;
		input reg signed [31:0] a;
		input reg signed [31:0] b;
		begin
			while (b != 0) begin : sv2v_autoblock_1
				reg signed [31:0] t;
				t = a % b;
				a = b;
				b = t;
			end
			gcd = a;
		end
	endfunction
	localparam signed [31:0] ORDER = M / gcd(M, N_INPUTS);
	localparam signed [63:0] HALF_L = 64'sd1 << (FFT_SIZE - 1);
	localparam signed [63:0] COEFF_LIM = 64'sd1 << COEFFS_BIT_LIMIT;
	function automatic signed [63:0] sv2v_cast_64_signed;
		input reg signed [63:0] inp;
		sv2v_cast_64_signed = inp;
	endfunction
	localparam signed [63:0] STAGES = sv2v_cast_64_signed(FFT_SIZE) - 1;
	localparam signed [63:0] BRAM_LAT = sv2v_cast_64_signed(BRAM_LATENCY);
	localparam signed [31:0] BRAM_MAP = (((HALF_L * STAGES) >= COEFF_LIM) && (HALF_L >= BRAM_LAT) ? 1 : 0);
	localparam signed [31:0] MAP_LATENCY = (BRAM_MAP == 0 ? 1 : ((FFT_SIZE - 1) > 11 ? 3 : 2));
	localparam signed [31:0] FANOUT_RAW = (M + $clog2((B * N_INPUTS) * 2)) - 13;
	localparam signed [31:0] FANOUT = (FANOUT_RAW > 0 ? FANOUT_RAW : 0);
	generate
		if (((N_INPUTS < 1) || (N_INPUTS >= (FFT_SIZE - 2))) || ((2 * N_INPUTS) > FFT_SIZE)) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/fft_unscrambler.sv:143:9 - fft_unscrambler.genblk1\n msg: ", "fft_unscrambler: requires 1 <= N_INPUTS < FFT_SIZE-2 and 2*N_INPUTS <= FFT_SIZE");
				$finish(1);
			end
		end
	endgenerate
	wire [(G * WG) - 1:0] grp;
	wire [(G * WG) - 1:0] trans;
	wire [(G * WG) - 1:0] reo;
	wire trans_sync;
	wire trans_dvalid;
	wire reo_sync;
	wire reo_valid;
	genvar _gv_g_1;
	generate
		for (_gv_g_1 = 0; _gv_g_1 < G; _gv_g_1 = _gv_g_1 + 1) begin : GEN_GROUP
			localparam g = _gv_g_1;
			genvar _gv_s_6;
			for (_gv_s_6 = 0; _gv_s_6 < N_STREAMS; _gv_s_6 = _gv_s_6 + 1) begin : GEN_STREAM
				localparam s = _gv_s_6;
				assign grp[(((G - 1) - g) * WG) + ((2 * s) * B)+:B] = din_re[(((N_STREAMS << N_INPUTS) - 1) - ((s * G) + g)) * N_BITS_IN+:N_BITS_IN];
				assign grp[(((G - 1) - g) * WG) + (((2 * s) + 1) * B)+:B] = din_im[(((N_STREAMS << N_INPUTS) - 1) - ((s * G) + g)) * N_BITS_IN+:N_BITS_IN];
				assign dout_re[(((N_STREAMS << N_INPUTS) - 1) - ((s * G) + g)) * N_BITS_IN+:N_BITS_IN] = reo[(((G - 1) - g) * WG) + ((2 * s) * B)+:B];
				assign dout_im[(((N_STREAMS << N_INPUTS) - 1) - ((s * G) + g)) * N_BITS_IN+:N_BITS_IN] = reo[(((G - 1) - g) * WG) + (((2 * s) + 1) * B)+:B];
			end
		end
	endgenerate
	square_transposer #(
		.N_INPUTS(N_INPUTS),
		.DATA_WIDTH(WG),
		.ASYNC(ASYNC)
	) u_square_transposer(
		.clk(clk),
		.sync(sync),
		.din(grp),
		.en(en),
		.sync_out(trans_sync),
		.dout(trans),
		.dvalid(trans_dvalid)
	);
	reorder #(
		.N_INPUTS(G),
		.N_BITS(WG),
		.MAP_LEN(MAP_LEN),
		.ORDER(ORDER),
		.MAP_INIT_FILE(MAP_INIT_FILE),
		.MAP_LATENCY(MAP_LATENCY),
		.BRAM_LATENCY(BRAM_LATENCY),
		.FANOUT_LATENCY(FANOUT),
		.BRAM_MAP(BRAM_MAP),
		.PLATFORM(PLATFORM)
	) u_reorder(
		.clk(clk),
		.sync(trans_sync),
		.en((ASYNC != 0 ? trans_dvalid : 1'b1)),
		.din(trans),
		.sync_out(reo_sync),
		.valid(reo_valid),
		.dout(reo)
	);
	assign sync_out = (ASYNC != 0 ? reo_sync & reo_valid : reo_sync);
	assign dvalid = (ASYNC != 0 ? reo_valid : 1'b0);
endmodule
module fft_wideband_real (
	clk,
	sync,
	shift,
	din,
	en,
	sync_out,
	dout_re,
	dout_im,
	of,
	dvalid
);
	parameter signed [31:0] N_STREAMS = 1;
	parameter signed [31:0] FFT_SIZE = 6;
	parameter signed [31:0] N_INPUTS = 2;
	parameter signed [31:0] INPUT_BIT_WIDTH = 18;
	parameter signed [31:0] BIN_PT_IN = 17;
	parameter signed [31:0] COEFF_BIT_WIDTH = 18;
	parameter signed [31:0] UNSCRAMBLE = 1;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] BRAM_LATENCY = 2;
	parameter signed [31:0] CONV_LATENCY = 0;
	parameter signed [31:0] INPUT_LATENCY = 0;
	parameter signed [31:0] BIPLEX_DIRECT_LATENCY = 0;
	parameter signed [31:0] QUANTIZATION = 1;
	parameter signed [31:0] OVERFLOW = 1;
	parameter signed [31:0] DELAYS_BIT_LIMIT = 8;
	parameter signed [31:0] COEFFS_BIT_LIMIT = 8;
	parameter signed [31:0] MAX_FANOUT = 4;
	parameter signed [31:0] BITGROWTH = 0;
	parameter signed [31:0] MAX_BITS = 19;
	parameter signed [31:0] HARDCODE_SHIFTS = 0;
	parameter signed [31:0] SHIFT_SCHEDULE = 31;
	parameter MEM_DIR = "";
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] ASYNC = 0;
	parameter signed [31:0] FLOATING_POINT = 0;
	parameter signed [31:0] FLOAT_TYPE = 1;
	parameter signed [31:0] EXP_WIDTH = 8;
	parameter signed [31:0] FRAC_WIDTH = 24;
	parameter signed [31:0] ADD_PIPE_LATENCY = 0;
	parameter signed [31:0] MULT_PIPE_LATENCY = 0;
	parameter signed [31:0] COEFF_SHARING = 1;
	parameter signed [31:0] COEFF_DECIMATION = 1;
	parameter signed [31:0] COEFF_GENERATION = 1;
	parameter signed [31:0] CAL_BITS = 1;
	parameter signed [31:0] N_BITS_ROTATION = 25;
	parameter signed [31:0] MULT_SPEC = 2;
	parameter signed [31:0] DSP48_ADDERS = 0;
	parameter signed [31:0] N_BITS_OUT = (BITGROWTH != 0 ? ((INPUT_BIT_WIDTH + FFT_SIZE) < MAX_BITS ? INPUT_BIT_WIDTH + FFT_SIZE : MAX_BITS) : INPUT_BIT_WIDTH);
	parameter signed [31:0] OF_WIDTH = (((N_STREAMS << N_INPUTS) / 4) > N_STREAMS ? (N_STREAMS << N_INPUTS) / 4 : N_STREAMS);
	input wire clk;
	input wire sync;
	input wire [FFT_SIZE - 1:0] shift;
	input wire [((N_STREAMS << N_INPUTS) * INPUT_BIT_WIDTH) - 1:0] din;
	input wire en;
	output wire sync_out;
	output wire [((N_STREAMS << (N_INPUTS - 1)) * N_BITS_OUT) - 1:0] dout_re;
	output wire [((N_STREAMS << (N_INPUTS - 1)) * N_BITS_OUT) - 1:0] dout_im;
	output wire [OF_WIDTH - 1:0] of;
	output wire dvalid;
	localparam signed [31:0] F = FFT_SIZE;
	localparam signed [31:0] NI = N_INPUTS;
	localparam signed [31:0] NS = N_STREAMS;
	localparam signed [31:0] FB = F - NI;
	localparam signed [31:0] NB = (NS << NI) / 4;
	localparam signed [31:0] NIN = NS << NI;
	localparam signed [31:0] NOUT = NS << (NI - 1);
	localparam signed [31:0] UNSCR = ((UNSCRAMBLE != 0) && (NI != 1) ? 1 : 0);
	localparam signed [31:0] W_DIR = (BITGROWTH != 0 ? ((INPUT_BIT_WIDTH + FB) < MAX_BITS ? INPUT_BIT_WIDTH + FB : MAX_BITS) : INPUT_BIT_WIDTH);
	generate
		if (FLOATING_POINT != 0) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/fft_wideband_real.sv:292:30 - fft_wideband_real.genblk1\n msg: ", "fft_wideband_real: FLOATING_POINT is not implemented");
				$finish(1);
			end
		end
		if (NI < 1) begin : genblk2
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/fft_wideband_real.sv:293:30 - fft_wideband_real.genblk2\n msg: ", "fft_wideband_real: N_INPUTS must be >= 1");
				$finish(1);
			end
		end
		if ((NIN % 4) != 0) begin : genblk3
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/fft_wideband_real.sv:295:9 - fft_wideband_real.genblk3\n msg: ", "fft_wideband_real: 2^N_INPUTS * N_STREAMS must be a multiple of 4");
				$finish(1);
			end
		end
		if (FB < 2) begin : genblk4
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FFTs/fft_wideband_real.sv:296:30 - fft_wideband_real.genblk4\n msg: ", "fft_wideband_real: FFT_SIZE - N_INPUTS must be >= 2 (biplex_core)");
				$finish(1);
			end
		end
	endgenerate
	wire [(NIN * INPUT_BIT_WIDTH) - 1:0] din_d;
	wire sync_d;
	wire en_d;
	wire bx_dv;
	wire bxd_dv;
	wire fd_dv;
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(INPUT_LATENCY)
	) u_in_del_sync_4x(
		.clk(clk),
		.din(sync),
		.dout(sync_d)
	);
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(INPUT_LATENCY)
	) u_in_del_en_4x(
		.clk(clk),
		.din(en),
		.dout(en_d)
	);
	genvar _gv_k_2;
	generate
		for (_gv_k_2 = 0; _gv_k_2 < NIN; _gv_k_2 = _gv_k_2 + 1) begin : GEN_IN_DEL
			localparam k = _gv_k_2;
			pipeline #(
				.BITWIDTH(INPUT_BIT_WIDTH),
				.CSP_LATENCY(INPUT_LATENCY)
			) u_in_del_4x_pol(
				.clk(clk),
				.din(din[(((N_STREAMS << N_INPUTS) - 1) - k) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH]),
				.dout(din_d[((NIN - 1) - k) * INPUT_BIT_WIDTH+:INPUT_BIT_WIDTH])
			);
		end
	endgenerate
	wire [(NIN * W_DIR) - 1:0] bx_re;
	wire [(NIN * W_DIR) - 1:0] bx_im;
	wire [(NIN * W_DIR) - 1:0] bxd_re;
	wire [(NIN * W_DIR) - 1:0] bxd_im;
	wire [NB - 1:0] bx_of;
	wire bx_sync;
	wire bxd_sync;
	fft_biplex_real_4x #(
		.N_INPUTS(NB),
		.FFT_SIZE(FB),
		.INPUT_BIT_WIDTH(INPUT_BIT_WIDTH),
		.BIN_PT_IN(BIN_PT_IN),
		.COEFF_BIT_WIDTH(COEFF_BIT_WIDTH),
		.ADD_LATENCY(ADD_LATENCY),
		.MULT_LATENCY(MULT_LATENCY),
		.BRAM_LATENCY(BRAM_LATENCY),
		.CONV_LATENCY(CONV_LATENCY),
		.QUANTIZATION(QUANTIZATION),
		.OVERFLOW(OVERFLOW),
		.DELAYS_BIT_LIMIT(DELAYS_BIT_LIMIT),
		.COEFFS_BIT_LIMIT(COEFFS_BIT_LIMIT),
		.MAX_FANOUT(MAX_FANOUT),
		.BITGROWTH(BITGROWTH),
		.MAX_BITS(MAX_BITS),
		.HARDCODE_SHIFTS(HARDCODE_SHIFTS),
		.SHIFT_SCHEDULE(SHIFT_SCHEDULE & ((1 << FB) - 1)),
		.COEFF_DIR(MEM_DIR),
		.MAP_DIR(MEM_DIR),
		.ASYNC(ASYNC),
		.PLATFORM(PLATFORM)
	) u_fft_biplex_real_4x(
		.clk(clk),
		.sync(sync_d),
		.shift(shift[FB - 1:0]),
		.pol_in(din_d),
		.en(en_d),
		.dvalid(bx_dv),
		.sync_out(bx_sync),
		.pol_out_re(bx_re),
		.pol_out_im(bx_im),
		.of(bx_of)
	);
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(BIPLEX_DIRECT_LATENCY)
	) u_del_sync_4x(
		.clk(clk),
		.din(bx_sync),
		.dout(bxd_sync)
	);
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(BIPLEX_DIRECT_LATENCY)
	) u_out_del_en_4x(
		.clk(clk),
		.din(bx_dv),
		.dout(bxd_dv)
	);
	genvar _gv_k_3;
	generate
		for (_gv_k_3 = 0; _gv_k_3 < NIN; _gv_k_3 = _gv_k_3 + 1) begin : GEN_BX_DEL
			localparam k = _gv_k_3;
			pipeline #(
				.BITWIDTH(2 * W_DIR),
				.CSP_LATENCY(BIPLEX_DIRECT_LATENCY)
			) u_del_4x_pol(
				.clk(clk),
				.din({bx_im[((NIN - 1) - k) * W_DIR+:W_DIR], bx_re[((NIN - 1) - k) * W_DIR+:W_DIR]}),
				.dout({bxd_im[((NIN - 1) - k) * W_DIR+:W_DIR], bxd_re[((NIN - 1) - k) * W_DIR+:W_DIR]})
			);
		end
	endgenerate
	wire [(NIN * N_BITS_OUT) - 1:0] fd_re;
	wire [(NIN * N_BITS_OUT) - 1:0] fd_im;
	wire [NS - 1:0] fd_of;
	wire fd_sync;
	fft_direct #(
		.N_STREAMS(NS),
		.FFT_SIZE(NI),
		.INPUT_BIT_WIDTH(W_DIR),
		.BIN_PT_IN(BIN_PT_IN),
		.COEFF_BIT_WIDTH(COEFF_BIT_WIDTH),
		.MAP_TAIL(1),
		.LARGER_FFT_SIZE(F),
		.START_STAGE(FB + 1),
		.ADD_LATENCY(ADD_LATENCY),
		.MULT_LATENCY(MULT_LATENCY),
		.BRAM_LATENCY(BRAM_LATENCY),
		.CONV_LATENCY(CONV_LATENCY),
		.QUANTIZATION(QUANTIZATION),
		.OVERFLOW(OVERFLOW),
		.MAX_FANOUT(MAX_FANOUT),
		.BITGROWTH(BITGROWTH),
		.MAX_BITS(MAX_BITS),
		.HARDCODE_SHIFTS(HARDCODE_SHIFTS),
		.SHIFT_SCHEDULE(SHIFT_SCHEDULE >> FB),
		.COEFFS_BIT_LIMIT(COEFFS_BIT_LIMIT),
		.COEFF_DIR(MEM_DIR),
		.ASYNC(ASYNC),
		.PLATFORM(PLATFORM)
	) u_fft_direct(
		.clk(clk),
		.sync(bxd_sync),
		.shift(shift[F - 1:FB]),
		.din_re(bxd_re),
		.din_im(bxd_im),
		.en(bxd_dv),
		.dvalid(fd_dv),
		.sync_out(fd_sync),
		.dout_re(fd_re),
		.dout_im(fd_im),
		.of(fd_of)
	);
	wire [(NOUT * N_BITS_OUT) - 1:0] kept_re;
	wire [(NOUT * N_BITS_OUT) - 1:0] kept_im;
	genvar _gv_st_2;
	generate
		for (_gv_st_2 = 0; _gv_st_2 < NS; _gv_st_2 = _gv_st_2 + 1) begin : GEN_KEEP_S
			localparam st = _gv_st_2;
			genvar _gv_n_18;
			for (_gv_n_18 = 0; _gv_n_18 < (1 << (NI - 1)); _gv_n_18 = _gv_n_18 + 1) begin : GEN_KEEP_N
				localparam n = _gv_n_18;
				assign kept_re[((NOUT - 1) - ((st * (1 << (NI - 1))) + n)) * N_BITS_OUT+:N_BITS_OUT] = fd_re[((NIN - 1) - ((st * (1 << NI)) + n)) * N_BITS_OUT+:N_BITS_OUT];
				assign kept_im[((NOUT - 1) - ((st * (1 << (NI - 1))) + n)) * N_BITS_OUT+:N_BITS_OUT] = fd_im[((NIN - 1) - ((st * (1 << NI)) + n)) * N_BITS_OUT+:N_BITS_OUT];
			end
		end
		if (UNSCR != 0) begin : GEN_UNSCRAMBLE
			wire [(NOUT * N_BITS_OUT) - 1:0] kd_re;
			wire [(NOUT * N_BITS_OUT) - 1:0] kd_im;
			wire fd_sync_d;
			wire fd_dv_d;
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(BIPLEX_DIRECT_LATENCY)
			) u_fft_direct_sync_delay(
				.clk(clk),
				.din(fd_sync),
				.dout(fd_sync_d)
			);
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(BIPLEX_DIRECT_LATENCY)
			) u_fft_direct_dvalid_delay(
				.clk(clk),
				.din(fd_dv),
				.dout(fd_dv_d)
			);
			genvar _gv_k_4;
			for (_gv_k_4 = 0; _gv_k_4 < NOUT; _gv_k_4 = _gv_k_4 + 1) begin : GEN_DEL_DIRECT
				localparam k = _gv_k_4;
				pipeline #(
					.BITWIDTH(2 * N_BITS_OUT),
					.CSP_LATENCY(BIPLEX_DIRECT_LATENCY)
				) u_del_direct(
					.clk(clk),
					.din({kept_im[((NOUT - 1) - k) * N_BITS_OUT+:N_BITS_OUT], kept_re[((NOUT - 1) - k) * N_BITS_OUT+:N_BITS_OUT]}),
					.dout({kd_im[((NOUT - 1) - k) * N_BITS_OUT+:N_BITS_OUT], kd_re[((NOUT - 1) - k) * N_BITS_OUT+:N_BITS_OUT]})
				);
			end
			fft_unscrambler #(
				.N_STREAMS(NS),
				.FFT_SIZE(F - 1),
				.N_INPUTS(NI - 1),
				.N_BITS_IN(N_BITS_OUT),
				.BRAM_LATENCY(BRAM_LATENCY),
				.COEFFS_BIT_LIMIT(COEFFS_BIT_LIMIT),
				.MAP_INIT_FILE({MEM_DIR, "map_unscrambler.mem"}),
				.ASYNC(ASYNC),
				.PLATFORM(PLATFORM)
			) u_fft_unscrambler(
				.clk(clk),
				.sync(fd_sync_d),
				.din_re(kd_re),
				.din_im(kd_im),
				.en(fd_dv_d),
				.sync_out(sync_out),
				.dout_re(dout_re),
				.dout_im(dout_im),
				.dvalid(dvalid)
			);
		end
		else begin : GEN_DIRECT_OUT
			assign sync_out = fd_sync;
			assign dvalid = fd_dv;
			assign dout_re = kept_re;
			assign dout_im = kept_im;
		end
	endgenerate
	wire [OF_WIDTH - 1:0] of_a;
	wire [OF_WIDTH - 1:0] of_b;
	genvar _gv_b_1;
	generate
		for (_gv_b_1 = 0; _gv_b_1 < OF_WIDTH; _gv_b_1 = _gv_b_1 + 1) begin : GEN_OF
			localparam b = _gv_b_1;
			assign of_a[b] = (b < NS ? fd_of[(b < NS ? b : 0)] : 1'b0);
			assign of_b[b] = (b < NB ? bx_of[(b < NB ? b : 0)] : 1'b0);
		end
	endgenerate
	localparam reg sv2v_pd_u_of_or_en = 1'b1;
	logical #(
		.NBITS(OF_WIDTH),
		.NINPUTS(2),
		.LATENCY(1),
		.FUNC(2)
	) u_of_or(
		.en(sv2v_pd_u_of_or_en),
		.clk(clk),
		.din({of_a, of_b}),
		.dout(of)
	);
endmodule
module bus_create (
	din,
	bus_out
);
	reg _sv2v_0;
	parameter signed [31:0] NBITS = 8;
	parameter signed [31:0] INPUT_NUM = 4;
	input wire [(INPUT_NUM * NBITS) - 1:0] din;
	output reg [(NBITS * INPUT_NUM) - 1:0] bus_out;
	always @(*) begin
		if (_sv2v_0)
			;
		begin : sv2v_autoblock_1
			reg signed [31:0] i;
			for (i = 0; i < INPUT_NUM; i = i + 1)
				bus_out[i * NBITS+:NBITS] = din[((INPUT_NUM - 1) - i) * NBITS+:NBITS];
		end
	end
	initial _sv2v_0 = 0;
endmodule
module bus_expand (
	bus_in,
	bus_out
);
	parameter signed [31:0] OUTPUT_NUM = 4;
	parameter signed [31:0] OUTPUT_WIDTH = 8;
	input wire [(OUTPUT_NUM * OUTPUT_WIDTH) - 1:0] bus_in;
	output wire [(OUTPUT_NUM * OUTPUT_WIDTH) - 1:0] bus_out;
	genvar _gv_i_10;
	generate
		for (_gv_i_10 = 0; _gv_i_10 < OUTPUT_NUM; _gv_i_10 = _gv_i_10 + 1) begin : GEN_EXPAND
			localparam i = _gv_i_10;
			slice #(
				.NBITS(OUTPUT_NUM * OUTPUT_WIDTH),
				.START_BIT(i * OUTPUT_WIDTH),
				.WIDTH(OUTPUT_WIDTH)
			) u_slice(
				.din(bus_in),
				.dout(bus_out[((OUTPUT_NUM - 1) - i) * OUTPUT_WIDTH+:OUTPUT_WIDTH])
			);
		end
	endgenerate
endmodule
module munge (
	din,
	dout
);
	parameter signed [31:0] DIVISIONS = 4;
	parameter DIV_SIZE = 128'h00000020000000000000001000000010;
	parameter ORDER = 128'h00000003000000000000000100000002;
	localparam signed [31:0] DS_LEN = 4;
	localparam signed [31:0] ORDER_LEN = 4;
	function automatic signed [31:0] div_size;
		input reg signed [31:0] k;
		div_size = DIV_SIZE[32 * (3 - k)+:32];
	endfunction
	function automatic signed [31:0] din_width;
		input reg _sv2v_unused;
		reg signed [31:0] w;
		begin
			w = 0;
			begin : sv2v_autoblock_1
				reg signed [31:0] k;
				for (k = 0; k < DIVISIONS; k = k + 1)
					w = w + div_size(k);
			end
			din_width = w;
		end
	endfunction
	localparam signed [31:0] DIN_WIDTH = din_width(0);
	function automatic signed [31:0] order;
		input reg signed [31:0] j;
		order = ORDER[32 * (3 - j)+:32];
	endfunction
	function automatic signed [31:0] dout_width;
		input reg _sv2v_unused;
		reg signed [31:0] w;
		begin
			w = 0;
			begin : sv2v_autoblock_2
				reg signed [31:0] j;
				for (j = 0; j < ORDER_LEN; j = j + 1)
					w = w + div_size(order(j));
			end
			dout_width = w;
		end
	endfunction
	localparam signed [31:0] DOUT_WIDTH = (DIVISIONS == 1 ? DIN_WIDTH : dout_width(0));
	input wire [DIN_WIDTH - 1:0] din;
	output wire [DOUT_WIDTH - 1:0] dout;
	function automatic signed [31:0] din_lsb;
		input reg signed [31:0] k;
		reg signed [31:0] b;
		begin
			b = 0;
			begin : sv2v_autoblock_3
				reg signed [31:0] i;
				for (i = k + 1; i < DIVISIONS; i = i + 1)
					b = b + div_size(i);
			end
			din_lsb = b;
		end
	endfunction
	function automatic signed [31:0] dout_lsb;
		input reg signed [31:0] j;
		reg signed [31:0] b;
		begin
			b = 0;
			begin : sv2v_autoblock_4
				reg signed [31:0] i;
				for (i = j + 1; i < ORDER_LEN; i = i + 1)
					b = b + div_size(order(i));
			end
			dout_lsb = b;
		end
	endfunction
	initial begin
		if (DIVISIONS < 1) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FlowControl/munge.sv:125:9 - munge.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: DIVISIONS = %0d must be at least 1.", DIVISIONS);
			$finish(1);
		end
		if (DS_LEN != DIVISIONS) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FlowControl/munge.sv:129:9 - munge.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: DIV_SIZE has %0d elements; it needs 1 or DIVISIONS = %0d.", DS_LEN, DIVISIONS);
			$finish(1);
		end
		begin : sv2v_autoblock_5
			reg signed [31:0] k;
			for (k = 0; k < DS_LEN; k = k + 1)
				if (div_size(k) < 0) begin
					$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FlowControl/munge.sv:132:13 - munge.<unnamed_block>.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: DIV_SIZE element %0d is negative.", k);
					$finish(1);
				end
		end
		if (DIN_WIDTH < 1) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FlowControl/munge.sv:134:9 - munge.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: the division sizes must not all be 0.");
			$finish(1);
		end
		if (DIVISIONS > 1) begin : sv2v_autoblock_6
			reg signed [31:0] j;
			for (j = 0; j < ORDER_LEN; j = j + 1)
				if ((order(j) < 0) || (order(j) > (DIVISIONS - 1))) begin
					$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FlowControl/munge.sv:138:17 - munge.<unnamed_block>.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: ORDER element %0d = %0d must be in 0..%0d.", j, order(j), DIVISIONS - 1);
					$finish(1);
				end
		end
		if (DOUT_WIDTH < 1) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/FlowControl/munge.sv:140:9 - munge.<unnamed_block>.<unnamed_block>\n msg: ", $time, "Error: ORDER names only divisions of size 0.");
			$finish(1);
		end
	end
	generate
		if (DIVISIONS == 1) begin : GEN_PASS
			assign dout = din;
		end
		else begin : GEN_MUNGE
			genvar _gv_j_3;
			for (_gv_j_3 = 0; _gv_j_3 < ORDER_LEN; _gv_j_3 = _gv_j_3 + 1) begin : GEN_DIV
				localparam j = _gv_j_3;
				if (div_size(order(j)) > 0) begin : GEN_BITS
					assign dout[dout_lsb(j)+:div_size(order(j))] = din[din_lsb(order(j))+:div_size(order(j))];
				end
			end
		end
	endgenerate
endmodule
module adder_tree (
	clk,
	dv_in,
	sync,
	din,
	sync_out,
	dout
);
	parameter signed [31:0] N_INPUTS = 3;
	parameter signed [31:0] DATA_WIDTH = 18;
	parameter signed [31:0] BIN_PT = 0;
	parameter signed [31:0] TYPE = 1;
	parameter signed [31:0] CSP_LATENCY = 1;
	parameter signed [31:0] PRECISION = 0;
	parameter signed [31:0] N_BITS_OUT = 18;
	parameter signed [31:0] BIN_PT_OUT = 0;
	parameter signed [31:0] QUANTIZATION = 0;
	parameter signed [31:0] OVERFLOW = 0;
	parameter signed [31:0] DVALID_EN = 0;
	parameter signed [31:0] FIRST_STAGE_HDL = 0;
	parameter signed [31:0] ADDER_IMP = 0;
	parameter signed [31:0] FLOATING_POINT = 0;
	function automatic signed [31:0] n_stages;
		input reg signed [31:0] n;
		reg signed [31:0] s;
		begin
			s = 0;
			while ((1 << s) < n) s = s + 1;
			n_stages = s;
		end
	endfunction
	function automatic signed [31:0] full_int_bits;
		input reg signed [31:0] s;
		input reg signed [31:0] j;
		reg signed [31:0] lo;
		reg signed [31:0] hi;
		begin
			lo = j << s;
			hi = (j + 1) << s;
			if (hi > N_INPUTS)
				hi = N_INPUTS;
			full_int_bits = (DATA_WIDTH - BIN_PT) + $clog2(hi - lo);
		end
	endfunction
	function automatic signed [31:0] stage_n;
		input reg signed [31:0] s;
		reg signed [31:0] c;
		begin
			c = N_INPUTS;
			begin : sv2v_autoblock_1
				reg signed [31:0] k;
				for (k = 0; k < s; k = k + 1)
					c = (c / 2) + (c % 2);
			end
			stage_n = c;
		end
	endfunction
	function automatic is_leaf;
		input reg signed [31:0] s;
		input reg signed [31:0] j;
		reg signed [31:0] c;
		reg signed [31:0] jj;
		reg [0:1] _sv2v_jump;
		begin
			_sv2v_jump = 2'b00;
			jj = j;
			begin : sv2v_autoblock_2
				reg signed [31:0] k;
				begin : sv2v_autoblock_3
					reg signed [31:0] _sv2v_value_on_break;
					for (k = s; k > 0; k = k - 1)
						if (_sv2v_jump < 2'b10) begin
							_sv2v_jump = 2'b00;
							c = stage_n(k - 1);
							if (jj < (c / 2)) begin
								is_leaf = 0;
								_sv2v_jump = 2'b11;
							end
							if (_sv2v_jump == 2'b00)
								jj = c - 1;
							_sv2v_value_on_break = k;
						end
					if (!(_sv2v_jump < 2'b10))
						k = _sv2v_value_on_break;
					if (_sv2v_jump != 2'b11)
						_sv2v_jump = 2'b00;
				end
			end
			if (_sv2v_jump == 2'b00) begin
				is_leaf = 1;
				_sv2v_jump = 2'b11;
			end
		end
	endfunction
	function automatic signed [31:0] node_width;
		input reg signed [31:0] s;
		input reg signed [31:0] j;
		reg [0:1] _sv2v_jump;
		begin
			_sv2v_jump = 2'b00;
			if (PRECISION == 0) begin
				node_width = full_int_bits(s, j) + BIN_PT;
				_sv2v_jump = 2'b11;
			end
			if (_sv2v_jump == 2'b00) begin
				node_width = (is_leaf(s, j) ? DATA_WIDTH : N_BITS_OUT);
				_sv2v_jump = 2'b11;
			end
		end
	endfunction
	parameter signed [31:0] N_BITS_OUT_EFF = node_width(n_stages(N_INPUTS), 0);
	input wire clk;
	input wire dv_in;
	input wire sync;
	input wire [(N_INPUTS * DATA_WIDTH) - 1:0] din;
	output wire sync_out;
	output wire [N_BITS_OUT_EFF - 1:0] dout;
	function automatic signed [31:0] node_bin_pt;
		input reg signed [31:0] s;
		input reg signed [31:0] j;
		reg [0:1] _sv2v_jump;
		begin
			_sv2v_jump = 2'b00;
			if (PRECISION == 0) begin
				node_bin_pt = BIN_PT;
				_sv2v_jump = 2'b11;
			end
			if (_sv2v_jump == 2'b00) begin
				node_bin_pt = (is_leaf(s, j) ? BIN_PT : BIN_PT_OUT);
				_sv2v_jump = 2'b11;
			end
		end
	endfunction
	function automatic signed [31:0] node_type;
		input reg signed [31:0] s;
		input reg signed [31:0] j;
		reg [0:1] _sv2v_jump;
		begin
			_sv2v_jump = 2'b00;
			if (PRECISION == 0) begin
				node_type = TYPE;
				_sv2v_jump = 2'b11;
			end
			if (_sv2v_jump == 2'b00) begin
				node_type = (is_leaf(s, j) ? TYPE : 1);
				_sv2v_jump = 2'b11;
			end
		end
	endfunction
	localparam signed [31:0] STAGES = n_stages(N_INPUTS);
	localparam signed [31:0] WMAX = (DATA_WIDTH + N_BITS_OUT) + STAGES;
	generate
		if (FLOATING_POINT != 0) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Misc/adder_tree.sv:200:30 - adder_tree.genblk1\n msg: ", "adder_tree: FLOATING_POINT is not implemented");
				$finish(1);
			end
		end
		if (N_INPUTS < 1) begin : genblk2
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Misc/adder_tree.sv:201:30 - adder_tree.genblk2\n msg: ", "adder_tree: N_INPUTS must be >= 1");
				$finish(1);
			end
		end
	endgenerate
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(STAGES * CSP_LATENCY)
	) u_sync_delay(
		.clk(clk),
		.din(sync),
		.dout(sync_out)
	);
	genvar _gv_s_7;
	function automatic [WMAX - 1:0] sv2v_cast_28522;
		input reg [WMAX - 1:0] inp;
		sv2v_cast_28522 = inp;
	endfunction
	function automatic signed [31:0] sv2v_cast_32_signed;
		input reg signed [31:0] inp;
		sv2v_cast_32_signed = inp;
	endfunction
	generate
		for (_gv_s_7 = 0; _gv_s_7 <= STAGES; _gv_s_7 = _gv_s_7 + 1) begin : GEN_STAGE
			localparam s = _gv_s_7;
			localparam signed [31:0] CUR = stage_n(s);
			wire [WMAX - 1:0] node [0:CUR - 1];
			if (s == 0) begin : GEN_INPUTS
				genvar _gv_j_4;
				for (_gv_j_4 = 0; _gv_j_4 < CUR; _gv_j_4 = _gv_j_4 + 1) begin : GEN_IN
					localparam j = _gv_j_4;
					assign node[j] = sv2v_cast_28522(din[((N_INPUTS - 1) - j) * DATA_WIDTH+:DATA_WIDTH]);
				end
			end
			else begin : GEN_REDUCE
				localparam signed [31:0] PREV = stage_n(s - 1);
				localparam signed [31:0] N_ADDS = PREV / 2;
				genvar _gv_j_5;
				for (_gv_j_5 = 0; _gv_j_5 < CUR; _gv_j_5 = _gv_j_5 + 1) begin : GEN_NODE
					localparam j = _gv_j_5;
					localparam signed [31:0] W = node_width(s, j);
					wire [W - 1:0] value;
					assign node[j] = sv2v_cast_28522(value);
					if (j < N_ADDS) begin : GEN_ADD
						localparam signed [31:0] WA = node_width(s - 1, 2 * j);
						localparam signed [31:0] WB = node_width(s - 1, (2 * j) + 1);
						localparam signed [31:0] sv2v_pd_u_addr_MISC_WIDTH = 1;
						localparam reg [sv2v_pd_u_addr_MISC_WIDTH - 1:0] sv2v_pd_u_addr_misci = 1'sb0;
						adder_subtractor #(
							.N_BITS_A(WA),
							.BIN_PT_A(node_bin_pt(s - 1, 2 * j)),
							.TYPE_A(node_type(s - 1, 2 * j)),
							.N_BITS_B(WB),
							.BIN_PT_B(node_bin_pt(s - 1, (2 * j) + 1)),
							.TYPE_B(node_type(s - 1, (2 * j) + 1)),
							.N_BITS_OUT(W),
							.BIN_PT_OUT(node_bin_pt(s, j)),
							.TYPE_OUT(node_type(s, j)),
							.OPMODE(0),
							.QUANTIZATION((PRECISION == 0 ? 0 : QUANTIZATION)),
							.OVERFLOW((PRECISION == 0 ? 0 : OVERFLOW)),
							.CSP_LATENCY(CSP_LATENCY),
							.ASYNC(sv2v_cast_32_signed(DVALID_EN != 0))
						) u_addr(
							.misci(sv2v_pd_u_addr_misci),
							.clk(clk),
							.a(GEN_STAGE[s - 1].node[2 * j][WA - 1:0]),
							.b(GEN_STAGE[s - 1].node[(2 * j) + 1][WB - 1:0]),
							.en(dv_in),
							.dout(value),
							.misco(),
							.dvalid()
						);
					end
					else begin : GEN_DLY
						pipeline #(
							.BITWIDTH(W),
							.CSP_LATENCY(CSP_LATENCY)
						) u_dly(
							.clk(clk),
							.din(GEN_STAGE[s - 1].node[PREV - 1][W - 1:0]),
							.dout(value)
						);
					end
				end
			end
		end
	endgenerate
	assign dout = GEN_STAGE[STAGES].node[0][N_BITS_OUT_EFF - 1:0];
endmodule
module armed_trigger (
	clk,
	arm,
	trig_in,
	trig_out
);
	input wire clk;
	input wire arm;
	input wire trig_in;
	output wire trig_out;
	wire arm_edge;
	wire q_out;
	wire trig_out_w;
	edge_detect #(
		.EDGE(0),
		.POLARITY(0)
	) u_edge_detect(
		.clk(clk),
		.din(arm),
		.dout(arm_edge)
	);
	register #(
		.BITWIDTH(1),
		.USE_RST(1),
		.USE_ENABLE(1),
		.INIT_VAL(1)
	) u_register(
		.clk(clk),
		.rst(arm_edge),
		.en(trig_out_w),
		.d(1'b0),
		.q(q_out)
	);
	wire [1:0] and_din;
	assign and_din[1+:1] = trig_in;
	assign and_din[0+:1] = q_out;
	localparam reg sv2v_pd_u_logical_en = 1'b1;
	logical #(
		.NBITS(1),
		.NINPUTS(2),
		.LATENCY(0),
		.FUNC(0)
	) u_logical(
		.en(sv2v_pd_u_logical_en),
		.clk(clk),
		.din(and_din),
		.dout(trig_out_w)
	);
	assign trig_out = trig_out_w;
endmodule
module bit_reverse (
	din,
	dout
);
	parameter N_BITS = 8;
	input [N_BITS - 1:0] din;
	output wire [N_BITS - 1:0] dout;
	genvar _gv_i_11;
	generate
		for (_gv_i_11 = 0; _gv_i_11 < N_BITS; _gv_i_11 = _gv_i_11 + 1) begin : GEN_REVERSE
			localparam i = _gv_i_11;
			assign dout[i] = din[(N_BITS - 1) - i];
		end
	endgenerate
endmodule
module c_to_ri (
	c,
	re,
	im
);
	parameter N_BITS = 8;
	parameter BIN_PT = 7;
	input [(2 * N_BITS) - 1:0] c;
	output wire [N_BITS - 1:0] re;
	output wire [N_BITS - 1:0] im;
	assign re = c[(2 * N_BITS) - 1:N_BITS];
	assign im = c[N_BITS - 1:0];
endmodule
module convert_of (
	clk,
	din,
	dout,
	of
);
	parameter signed [31:0] BIT_WIDTH_I = 16;
	parameter signed [31:0] BINARY_POINT_I = 8;
	parameter signed [31:0] BIT_WIDTH_O = 8;
	parameter signed [31:0] BINARY_POINT_O = 4;
	parameter signed [31:0] QUANTIZATION = 0;
	parameter signed [31:0] OVERFLOW = 0;
	parameter signed [31:0] CSP_LATENCY = 0;
	input wire clk;
	input wire [BIT_WIDTH_I - 1:0] din;
	output wire [BIT_WIDTH_O - 1:0] dout;
	output wire of;
	localparam signed [31:0] WB_LOST = (BIT_WIDTH_I - BINARY_POINT_I) - (BIT_WIDTH_O - BINARY_POINT_O);
	localparam signed [31:0] N_TOP = ((WB_LOST + 1) > BIT_WIDTH_I ? BIT_WIDTH_I : WB_LOST + 1);
	localparam signed [31:0] sv2v_pd_u_convert_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_convert_MISC_WIDTH - 1:0] sv2v_pd_u_convert_misci = 1'sb0;
	convert #(
		.N_BITS_IN(BIT_WIDTH_I),
		.BIN_PT_IN(BINARY_POINT_I),
		.TYPE_IN(1),
		.N_BITS_OUT(BIT_WIDTH_O),
		.BIN_PT_OUT(BINARY_POINT_O),
		.TYPE_OUT(1),
		.QUANTIZATION(QUANTIZATION),
		.OVERFLOW(OVERFLOW),
		.CSP_LATENCY(CSP_LATENCY)
	) u_convert(
		.misci(sv2v_pd_u_convert_misci),
		.clk(clk),
		.din(din),
		.dout(dout),
		.overflow(),
		.misco()
	);
	wire of_raw;
	generate
		if (WB_LOST <= 0) begin : GEN_NEVER
			assign of_raw = 1'b0;
		end
		else begin : GEN_CHECK
			wire [N_TOP - 1:0] top;
			assign top = din[BIT_WIDTH_I - 1-:N_TOP];
			assign of_raw = !(&top || !(|top));
		end
	endgenerate
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(CSP_LATENCY)
	) u_of_dly(
		.clk(clk),
		.din(of_raw),
		.dout(of)
	);
endmodule
module edge_detect (
	clk,
	din,
	dout
);
	parameter EDGE = 0;
	parameter POLARITY = 0;
	input clk;
	input din;
	output wire dout;
	localparam RISING = 0;
	localparam FALLING = 1;
	localparam BOTH = 2;
	reg din_prev = 1'b0;
	always @(posedge clk) din_prev <= din;
	wire detect;
	assign detect = (EDGE == RISING ? din & ~din_prev : (EDGE == FALLING ? ~din & din_prev : din ^ din_prev));
	assign dout = (POLARITY == 0 ? detect : ~detect);
endmodule
module negedge_delay (
	clk,
	din,
	dout
);
	parameter signed [31:0] PULSE_LEN = 5;
	input wire clk;
	input wire din;
	output wire dout;
	initial if (PULSE_LEN < 3) begin
		$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Misc/negedge_delay.sv:54:13 - negedge_delay.<unnamed_block>.<unnamed_block>\n msg: ", $time, "negedge_delay: minimum PULSE_LEN is 3 (got %0d)", PULSE_LEN);
		$finish(1);
	end
	localparam signed [31:0] NB = $clog2(PULSE_LEN + 1);
	wire ne;
	wire din_d;
	wire run;
	wire [NB - 1:0] cnt;
	wire [NB - 1:0] run_max;
	edge_detect #(
		.EDGE(1),
		.POLARITY(0)
	) u_negedge(
		.clk(clk),
		.din(din),
		.dout(ne)
	);
	localparam [0:0] sv2v_pd_u_cnt_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_cnt_NBITS = NB;
	localparam [sv2v_pd_u_cnt_NBITS - 1:0] sv2v_pd_u_cnt_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_cnt_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(NB),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(1),
		.RST_VAL(0)
	) u_cnt(
		.load(sv2v_pd_u_cnt_load),
		.din(sv2v_pd_u_cnt_din),
		.up(sv2v_pd_u_cnt_up),
		.clk(clk),
		.rst(ne),
		.enable(run),
		.dout(cnt)
	);
	constant #(
		.NBITS(NB),
		.VAL(PULSE_LEN - 2)
	) u_max(.out(run_max));
	localparam reg sv2v_pd_u_le_en = 1'b1;
	relational #(
		.NBITS(NB),
		.COMP(4),
		.LATENCY(0),
		.SIGNED(0)
	) u_le(
		.en(sv2v_pd_u_le_en),
		.clk(clk),
		.a(cnt),
		.b(run_max),
		.out(run)
	);
	localparam [0:0] sv2v_pd_u_dly_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_dly_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(1)
	) u_dly(
		.rst(sv2v_pd_u_dly_rst),
		.en(sv2v_pd_u_dly_en),
		.clk(clk),
		.din(din),
		.dout(din_d)
	);
	wire [2:0] or_din;
	wire [0:0] or_dout;
	assign or_din[2+:1] = din;
	assign or_din[1+:1] = din_d;
	assign or_din[0+:1] = run;
	localparam reg sv2v_pd_u_or_en = 1'b1;
	logical #(
		.NBITS(1),
		.NINPUTS(3),
		.LATENCY(0),
		.FUNC(2)
	) u_or(
		.en(sv2v_pd_u_or_en),
		.clk(clk),
		.din(or_din),
		.dout(or_dout)
	);
	assign dout = or_dout[0];
endmodule
module power (
	clk,
	c,
	dout
);
	parameter signed [31:0] BIT_WIDTH = 18;
	parameter signed [31:0] ADD_LATENCY = 2;
	parameter signed [31:0] MULT_LATENCY = 3;
	input wire clk;
	input wire [(2 * BIT_WIDTH) - 1:0] c;
	output wire [2 * BIT_WIDTH:0] dout;
	localparam signed [31:0] SQ_BITS = 2 * BIT_WIDTH;
	localparam signed [31:0] SQ_BP = 2 * (BIT_WIDTH - 1);
	wire [BIT_WIDTH - 1:0] re;
	wire [BIT_WIDTH - 1:0] im;
	wire [SQ_BITS - 1:0] re_sq;
	wire [SQ_BITS - 1:0] im_sq;
	c_to_ri #(
		.N_BITS(BIT_WIDTH),
		.BIN_PT(BIT_WIDTH - 1)
	) u_c_to_ri(
		.c(c),
		.re(re),
		.im(im)
	);
	localparam signed [31:0] sv2v_pd_u_real_square_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_real_square_MISC_WIDTH - 1:0] sv2v_pd_u_real_square_misci = 1'sb0;
	multiplier #(
		.N_BITS_A(BIT_WIDTH),
		.BIN_PT_A(BIT_WIDTH - 1),
		.TYPE_A(1),
		.N_BITS_B(BIT_WIDTH),
		.BIN_PT_B(BIT_WIDTH - 1),
		.TYPE_B(1),
		.N_BITS_OUT(SQ_BITS),
		.BIN_PT_OUT(SQ_BP),
		.TYPE_OUT(1),
		.QUANTIZATION(0),
		.OVERFLOW(0),
		.MULT_LATENCY(MULT_LATENCY)
	) u_real_square(
		.misci(sv2v_pd_u_real_square_misci),
		.clk(clk),
		.a(re),
		.b(re),
		.dout(re_sq),
		.misco()
	);
	localparam signed [31:0] sv2v_pd_u_imag_square_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_imag_square_MISC_WIDTH - 1:0] sv2v_pd_u_imag_square_misci = 1'sb0;
	multiplier #(
		.N_BITS_A(BIT_WIDTH),
		.BIN_PT_A(BIT_WIDTH - 1),
		.TYPE_A(1),
		.N_BITS_B(BIT_WIDTH),
		.BIN_PT_B(BIT_WIDTH - 1),
		.TYPE_B(1),
		.N_BITS_OUT(SQ_BITS),
		.BIN_PT_OUT(SQ_BP),
		.TYPE_OUT(1),
		.QUANTIZATION(0),
		.OVERFLOW(0),
		.MULT_LATENCY(MULT_LATENCY)
	) u_imag_square(
		.misci(sv2v_pd_u_imag_square_misci),
		.clk(clk),
		.a(im),
		.b(im),
		.dout(im_sq),
		.misco()
	);
	localparam signed [31:0] sv2v_pd_u_power_adder_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_power_adder_MISC_WIDTH - 1:0] sv2v_pd_u_power_adder_misci = 1'sb0;
	localparam reg sv2v_pd_u_power_adder_en = 1'b1;
	adder_subtractor #(
		.N_BITS_A(SQ_BITS),
		.BIN_PT_A(SQ_BP),
		.TYPE_A(1),
		.N_BITS_B(SQ_BITS),
		.BIN_PT_B(SQ_BP),
		.TYPE_B(1),
		.N_BITS_OUT((2 * BIT_WIDTH) + 1),
		.BIN_PT_OUT(2 * BIT_WIDTH),
		.TYPE_OUT(0),
		.OPMODE(0),
		.QUANTIZATION(0),
		.OVERFLOW(0),
		.CSP_LATENCY(ADD_LATENCY)
	) u_power_adder(
		.misci(sv2v_pd_u_power_adder_misci),
		.en(sv2v_pd_u_power_adder_en),
		.clk(clk),
		.a(re_sq),
		.b(im_sq),
		.dout(dout),
		.misco(),
		.dvalid()
	);
endmodule
module pulse_ext (
	clk,
	in,
	out
);
	parameter signed [31:0] PULSE_LEN = 4;
	input wire clk;
	input wire in;
	output wire out;
	localparam signed [31:0] NBITS_CNT = $clog2(PULSE_LEN + 1);
	wire trig;
	wire [NBITS_CNT - 1:0] const_val;
	wire [NBITS_CNT - 1:0] cnt_out;
	edge_detect #(
		.EDGE(0),
		.POLARITY(0)
	) u_edge_detect(
		.clk(clk),
		.din(in),
		.dout(trig)
	);
	constant #(
		.NBITS(NBITS_CNT),
		.VAL(PULSE_LEN)
	) u_constant(.out(const_val));
	localparam [0:0] sv2v_pd_u_counter_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_counter_NBITS = NBITS_CNT;
	localparam [sv2v_pd_u_counter_NBITS - 1:0] sv2v_pd_u_counter_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_counter_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(NBITS_CNT),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(1)
	) u_counter(
		.load(sv2v_pd_u_counter_load),
		.din(sv2v_pd_u_counter_din),
		.up(sv2v_pd_u_counter_up),
		.clk(clk),
		.rst(trig),
		.enable(out),
		.dout(cnt_out)
	);
	localparam reg sv2v_pd_u_relational_en = 1'b1;
	relational #(
		.NBITS(NBITS_CNT),
		.COMP(1),
		.LATENCY(0)
	) u_relational(
		.en(sv2v_pd_u_relational_en),
		.clk(clk),
		.a(cnt_out),
		.b(const_val),
		.out(out)
	);
endmodule
module ri_to_c (
	re,
	im,
	c
);
	parameter NBITS = 8;
	input [NBITS - 1:0] re;
	input [NBITS - 1:0] im;
	output wire [(2 * NBITS) - 1:0] c;
	assign c = {re, im};
endmodule
module sample_and_hold (
	clk,
	sync,
	din,
	dout
);
	parameter signed [31:0] PERIOD = 1024;
	parameter signed [31:0] BITWIDTH = 32;
	input wire clk;
	input wire sync;
	input wire [BITWIDTH - 1:0] din;
	output wire [BITWIDTH - 1:0] dout;
	initial if (PERIOD < 2) begin
		$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Misc/sample_and_hold.sv:55:13 - sample_and_hold.<unnamed_block>.<unnamed_block>\n msg: ", $time, "sample_and_hold: PERIOD must be >= 2 (got %0d)", PERIOD);
		$finish(1);
	end
	localparam signed [31:0] NB = $clog2(PERIOD);
	wire [NB - 1:0] cnt;
	wire [NB - 1:0] last_val;
	wire at_end;
	wire clr;
	wire clr_d;
	localparam [0:0] sv2v_pd_u_cnt_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_cnt_NBITS = NB;
	localparam [sv2v_pd_u_cnt_NBITS - 1:0] sv2v_pd_u_cnt_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_cnt_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(NB),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(0),
		.RST_VAL(0)
	) u_cnt(
		.load(sv2v_pd_u_cnt_load),
		.din(sv2v_pd_u_cnt_din),
		.up(sv2v_pd_u_cnt_up),
		.clk(clk),
		.rst(clr),
		.enable(1'b1),
		.dout(cnt)
	);
	constant #(
		.NBITS(NB),
		.VAL(PERIOD - 1)
	) u_last(.out(last_val));
	localparam reg sv2v_pd_u_ge_en = 1'b1;
	relational #(
		.NBITS(NB),
		.COMP(5),
		.LATENCY(0),
		.SIGNED(0)
	) u_ge(
		.en(sv2v_pd_u_ge_en),
		.clk(clk),
		.a(cnt),
		.b(last_val),
		.out(at_end)
	);
	wire [1:0] or_din;
	wire [0:0] or_dout;
	assign or_din[1+:1] = at_end;
	assign or_din[0+:1] = sync;
	localparam reg sv2v_pd_u_or_en = 1'b1;
	logical #(
		.NBITS(1),
		.NINPUTS(2),
		.LATENCY(0),
		.FUNC(2)
	) u_or(
		.en(sv2v_pd_u_or_en),
		.clk(clk),
		.din(or_din),
		.dout(or_dout)
	);
	assign clr = or_dout[0];
	localparam [0:0] sv2v_pd_u_en_dly_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_en_dly_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(1)
	) u_en_dly(
		.rst(sv2v_pd_u_en_dly_rst),
		.en(sv2v_pd_u_en_dly_en),
		.clk(clk),
		.din(clr),
		.dout(clr_d)
	);
	register #(
		.BITWIDTH(BITWIDTH),
		.USE_RST(0),
		.USE_ENABLE(1),
		.INIT_VAL(0)
	) u_reg(
		.clk(clk),
		.rst(1'b0),
		.en(clr_d),
		.d(din),
		.q(dout)
	);
endmodule
module sync_gen (
	clk,
	sync,
	sync_period_sel,
	sync_period_var,
	sync_out
);
	parameter signed [31:0] SIM_ACC_LEN = 2;
	parameter signed [31:0] FFT_SIZE = 1024;
	parameter signed [31:0] FFT_SIMULT_INPUTS = 4;
	parameter signed [31:0] PFB_FIR_TAPS = 4;
	parameter REORDER_VEC = 64'h0000000200000002;
	parameter signed [31:0] SCALE = 1;
	input wire clk;
	input wire [31:0] sync;
	input wire [31:0] sync_period_sel;
	input wire [31:0] sync_period_var;
	output wire sync_out;
	localparam signed [31:0] REORDER_LEN = 2;
	function automatic signed [63:0] gcd;
		input reg signed [63:0] a;
		input reg signed [63:0] b;
		begin
			while (b != 0) begin : sv2v_autoblock_1
				reg signed [63:0] t;
				t = a % b;
				a = b;
				b = t;
			end
			gcd = a;
		end
	endfunction
	function automatic signed [63:0] sv2v_cast_64_signed;
		input reg signed [63:0] inp;
		sv2v_cast_64_signed = inp;
	endfunction
	function automatic signed [63:0] lcm_reorder;
		input reg _sv2v_unused;
		reg signed [63:0] l;
		begin
			l = 1;
			begin : sv2v_autoblock_2
				reg signed [31:0] i;
				for (i = 0; i < REORDER_LEN; i = i + 1)
					begin : sv2v_autoblock_3
						reg signed [63:0] v;
						v = sv2v_cast_64_signed(REORDER_VEC[32 * (1 - i)+:32]);
						l = (l / gcd(l, v)) * v;
					end
			end
			lcm_reorder = l;
		end
	endfunction
	localparam signed [63:0] PERIOD_NUM = (((sv2v_cast_64_signed(SCALE) * SIM_ACC_LEN) * PFB_FIR_TAPS) * FFT_SIZE) * lcm_reorder(0);
	localparam signed [63:0] PERIOD = PERIOD_NUM / sv2v_cast_64_signed(FFT_SIMULT_INPUTS);
	localparam signed [63:0] CONST_VAL = PERIOD - 2;
	initial begin
		begin : sv2v_autoblock_4
			reg signed [31:0] i;
			for (i = 0; i < REORDER_LEN; i = i + 1)
				if (REORDER_VEC[32 * (1 - i)+:32] < 1) begin
					$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Misc/sync_gen.sv:126:17 - sync_gen.<unnamed_block>.<unnamed_block>.<unnamed_block>\n msg: ", $time, "sync_gen: REORDER_VEC element %0d must be positive", i);
					$finish(1);
				end
		end
		if (PFB_FIR_TAPS < 1) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Misc/sync_gen.sv:128:13 - sync_gen.<unnamed_block>.<unnamed_block>\n msg: ", $time, "sync_gen: PFB_FIR_TAPS = %0d must be >= 1", PFB_FIR_TAPS);
			$finish(1);
		end
		if ((FFT_SIMULT_INPUTS < 1) || ((PERIOD_NUM % sv2v_cast_64_signed(FFT_SIMULT_INPUTS)) != 0)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Misc/sync_gen.sv:130:13 - sync_gen.<unnamed_block>.<unnamed_block>\n msg: ", $time, "sync_gen: the sync period %0d / %0d is not an integer", PERIOD_NUM, FFT_SIMULT_INPUTS);
			$finish(1);
		end
		if ((CONST_VAL < -(64'sd1 <<< 31)) || (CONST_VAL > ((64'sd1 <<< 31) - 1))) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Misc/sync_gen.sv:132:13 - sync_gen.<unnamed_block>.<unnamed_block>\n msg: ", $time, "sync_gen: sync period - 2 = %0d does not fit the Signed 32-bit constant", CONST_VAL);
			$finish(1);
		end
	end
	wire [31:0] period_const;
	wire sync_bit;
	wire sel_bit;
	wire sync_edge;
	wire eq;
	wire restart;
	wire [31:0] count;
	wire [65:0] mux_in;
	wire [32:0] period;
	function automatic signed [31:0] sv2v_cast_32_signed;
		input reg signed [31:0] inp;
		sv2v_cast_32_signed = inp;
	endfunction
	constant #(
		.NBITS(32),
		.VAL(sv2v_cast_32_signed(CONST_VAL))
	) u_sync_period_const(.out(period_const));
	slice #(
		.NBITS(32),
		.START_BIT(0),
		.WIDTH(1)
	) u_sync_bit(
		.din(sync),
		.dout(sync_bit)
	);
	slice #(
		.NBITS(32),
		.START_BIT(0),
		.WIDTH(1)
	) u_sel_bit(
		.din(sync_period_sel),
		.dout(sel_bit)
	);
	edge_detect #(
		.EDGE(0),
		.POLARITY(0)
	) u_posedge3(
		.clk(clk),
		.din(sync_bit),
		.dout(sync_edge)
	);
	assign mux_in = {period_const[31], period_const, 1'b0, sync_period_var};
	localparam reg sv2v_pd_u_mux_en = 1'b1;
	multiplexer #(
		.NBITS(33),
		.NINPUTS(2),
		.LATENCY(0)
	) u_mux(
		.en(sv2v_pd_u_mux_en),
		.clk(clk),
		.din(mux_in),
		.sel(sel_bit),
		.dout(period)
	);
	localparam reg sv2v_pd_u_relational_en = 1'b1;
	relational #(
		.NBITS(33),
		.COMP(0),
		.SIGNED(1),
		.LATENCY(1)
	) u_relational(
		.en(sv2v_pd_u_relational_en),
		.clk(clk),
		.a(period),
		.b({1'b0, count}),
		.out(eq)
	);
	wire [0:1] or_in;
	assign or_in = {eq, sync_edge};
	localparam reg sv2v_pd_u_logical_en = 1'b1;
	logical #(
		.NBITS(1),
		.NINPUTS(2),
		.LATENCY(0),
		.FUNC(2)
	) u_logical(
		.en(sv2v_pd_u_logical_en),
		.clk(clk),
		.din(or_in),
		.dout(restart)
	);
	localparam [0:0] sv2v_pd_u_counter3_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_counter3_NBITS = 32;
	localparam [sv2v_pd_u_counter3_NBITS - 1:0] sv2v_pd_u_counter3_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_counter3_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(32),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(0)
	) u_counter3(
		.load(sv2v_pd_u_counter3_load),
		.din(sv2v_pd_u_counter3_din),
		.up(sv2v_pd_u_counter3_up),
		.clk(clk),
		.rst(restart),
		.enable(1'b1),
		.dout(count)
	);
	edge_detect #(
		.EDGE(0),
		.POLARITY(0)
	) u_posedge1(
		.clk(clk),
		.din(restart),
		.dout(sync_out)
	);
endmodule
module cmult (
	clk,
	a,
	b,
	en,
	ab,
	dvalid
);
	parameter signed [31:0] N_BITS_A = 18;
	parameter signed [31:0] BIN_PT_A = 17;
	parameter signed [31:0] N_BITS_B = 18;
	parameter signed [31:0] BIN_PT_B = 17;
	parameter signed [31:0] N_BITS_AB = 37;
	parameter signed [31:0] BIN_PT_AB = 14;
	parameter signed [31:0] QUANTIZATION = 0;
	parameter signed [31:0] OVERFLOW = 0;
	parameter signed [31:0] FLOATING_POINT = 0;
	parameter FLOAT_TYPE = "single";
	parameter signed [31:0] EXP_WIDTH = 8;
	parameter signed [31:0] FRAC_WIDTH = 24;
	parameter signed [31:0] MULT_LATENCY = 3;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] CONV_LATENCY = 1;
	parameter signed [31:0] IN_LATENCY = 0;
	parameter signed [31:0] PIPELINE_CMULT_EN = 0;
	parameter signed [31:0] PIPELINE_LATENCY = 0;
	parameter signed [31:0] CONJUGATED = 0;
	parameter signed [31:0] ASYNC = 0;
	parameter signed [31:0] PIPELINED_ENABLE = 1;
	parameter signed [31:0] MULTIPLIER_IMPLEMENTATION = 0;
	input wire clk;
	input wire [(2 * N_BITS_A) - 1:0] a;
	input wire [(2 * N_BITS_B) - 1:0] b;
	input wire en;
	output wire [(2 * N_BITS_AB) - 1:0] ab;
	output wire dvalid;
	initial begin
		if ((N_BITS_A < 1) || (N_BITS_B < 1)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Multipliers/cmult.sv:197:13 - cmult.<unnamed_block>.<unnamed_block>\n msg: ", $time, "cmult: n_bits_a/n_bits_b = 0 (empty library block) is not supported");
			$finish(1);
		end
		if (((N_BITS_A < BIN_PT_A) || (N_BITS_B < BIN_PT_B)) || (N_BITS_AB < BIN_PT_AB)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Multipliers/cmult.sv:199:13 - cmult.<unnamed_block>.<unnamed_block>\n msg: ", $time, "cmult: number of bits must be >= binary point (cmult_init.m)");
			$finish(1);
		end
		if (FLOATING_POINT != 0) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Multipliers/cmult.sv:201:13 - cmult.<unnamed_block>.<unnamed_block>\n msg: ", $time, "cmult: FLOATING_POINT = 1 is not implemented");
			$finish(1);
		end
		if ((((QUANTIZATION < 0) || (QUANTIZATION > 2)) || (OVERFLOW < 0)) || (OVERFLOW > 1)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Multipliers/cmult.sv:203:13 - cmult.<unnamed_block>.<unnamed_block>\n msg: ", $time, "cmult: invalid QUANTIZATION = %0d / OVERFLOW = %0d", QUANTIZATION, OVERFLOW);
			$finish(1);
		end
	end
	localparam signed [31:0] NP = N_BITS_A + N_BITS_B;
	localparam signed [31:0] BPP = BIN_PT_A + BIN_PT_B;
	localparam signed [31:0] NS = NP + 1;
	localparam signed [31:0] PIPE_LAT = ((MULTIPLIER_IMPLEMENTATION == 2) && (PIPELINE_CMULT_EN != 0) ? PIPELINE_LATENCY : 0);
	generate
		if ((ASYNC != 0) && (PIPE_LAT != 0)) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Multipliers/cmult.sv:215:9 - cmult.genblk1\n msg: ", "cmult: ASYNC = 1 with the embedded-multiplier pipeline (PIPELINE_CMULT_EN) is not implemented");
				$finish(1);
			end
		end
	endgenerate
	localparam [0:0] ASY = ASYNC != 0;
	localparam [0:0] PEN = ASY && (PIPELINED_ENABLE != 0);
	localparam signed [31:0] IN_LAT = (ASY && !PEN ? 0 : IN_LATENCY);
	localparam signed [31:0] MULT_LAT_HW = (ASY ? 0 : MULT_LATENCY);
	localparam signed [31:0] CONV_LAT_HW = (ASY ? 0 : CONV_LATENCY);
	wire e1;
	wire e2;
	wire e3;
	generate
		if (PEN) begin : GEN_EN_PIPE
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(IN_LATENCY)
			) u_e1(
				.clk(clk),
				.din(en),
				.dout(e1)
			);
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(MULT_LATENCY)
			) u_e2(
				.clk(clk),
				.din(e1),
				.dout(e2)
			);
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(ADD_LATENCY)
			) u_e3(
				.clk(clk),
				.din(e2),
				.dout(e3)
			);
			pipeline #(
				.BITWIDTH(1),
				.CSP_LATENCY(CONV_LATENCY)
			) u_den(
				.clk(clk),
				.din(e3),
				.dout(dvalid)
			);
		end
		else begin : GEN_EN_RAW
			assign e1 = en;
			assign e2 = en;
			assign e3 = en;
			assign dvalid = 1'b0;
		end
	endgenerate
	wire [(2 * N_BITS_A) - 1:0] a_d;
	wire [(2 * N_BITS_B) - 1:0] b_d;
	pipeline #(
		.BITWIDTH(2 * N_BITS_A),
		.CSP_LATENCY(IN_LAT)
	) u_a_dly(
		.clk(clk),
		.din(a),
		.dout(a_d)
	);
	pipeline #(
		.BITWIDTH(2 * N_BITS_B),
		.CSP_LATENCY(IN_LAT)
	) u_b_dly(
		.clk(clk),
		.din(b),
		.dout(b_d)
	);
	wire [N_BITS_A - 1:0] a_re;
	wire [N_BITS_A - 1:0] a_im;
	wire [N_BITS_B - 1:0] b_re;
	wire [N_BITS_B - 1:0] b_im;
	assign {a_re, a_im} = a_d;
	assign {b_re, b_im} = b_d;
	wire [NP - 1:0] rere_m;
	wire [NP - 1:0] imim_m;
	wire [NP - 1:0] imre_m;
	wire [NP - 1:0] reim_m;
	wire [NP - 1:0] rere;
	wire [NP - 1:0] imim;
	wire [NP - 1:0] imre;
	wire [NP - 1:0] reim;
	localparam signed [31:0] sv2v_pd_u_rere_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_rere_MISC_WIDTH - 1:0] sv2v_pd_u_rere_misci = 1'sb0;
	multiplier #(
		.N_BITS_A(N_BITS_A),
		.BIN_PT_A(BIN_PT_A),
		.TYPE_A(1),
		.N_BITS_B(N_BITS_B),
		.BIN_PT_B(BIN_PT_B),
		.TYPE_B(1),
		.N_BITS_OUT(NP),
		.BIN_PT_OUT(BPP),
		.TYPE_OUT(1),
		.QUANTIZATION(0),
		.OVERFLOW(0),
		.MULT_LATENCY(MULT_LAT_HW)
	) u_rere(
		.misci(sv2v_pd_u_rere_misci),
		.clk(clk),
		.a(a_re),
		.b(b_re),
		.dout(rere_m),
		.misco()
	);
	localparam signed [31:0] sv2v_pd_u_imim_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_imim_MISC_WIDTH - 1:0] sv2v_pd_u_imim_misci = 1'sb0;
	multiplier #(
		.N_BITS_A(N_BITS_A),
		.BIN_PT_A(BIN_PT_A),
		.TYPE_A(1),
		.N_BITS_B(N_BITS_B),
		.BIN_PT_B(BIN_PT_B),
		.TYPE_B(1),
		.N_BITS_OUT(NP),
		.BIN_PT_OUT(BPP),
		.TYPE_OUT(1),
		.QUANTIZATION(0),
		.OVERFLOW(0),
		.MULT_LATENCY(MULT_LAT_HW)
	) u_imim(
		.misci(sv2v_pd_u_imim_misci),
		.clk(clk),
		.a(a_im),
		.b(b_im),
		.dout(imim_m),
		.misco()
	);
	localparam signed [31:0] sv2v_pd_u_imre_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_imre_MISC_WIDTH - 1:0] sv2v_pd_u_imre_misci = 1'sb0;
	multiplier #(
		.N_BITS_A(N_BITS_A),
		.BIN_PT_A(BIN_PT_A),
		.TYPE_A(1),
		.N_BITS_B(N_BITS_B),
		.BIN_PT_B(BIN_PT_B),
		.TYPE_B(1),
		.N_BITS_OUT(NP),
		.BIN_PT_OUT(BPP),
		.TYPE_OUT(1),
		.QUANTIZATION(0),
		.OVERFLOW(0),
		.MULT_LATENCY(MULT_LAT_HW)
	) u_imre(
		.misci(sv2v_pd_u_imre_misci),
		.clk(clk),
		.a(a_im),
		.b(b_re),
		.dout(imre_m),
		.misco()
	);
	localparam signed [31:0] sv2v_pd_u_reim_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_reim_MISC_WIDTH - 1:0] sv2v_pd_u_reim_misci = 1'sb0;
	multiplier #(
		.N_BITS_A(N_BITS_A),
		.BIN_PT_A(BIN_PT_A),
		.TYPE_A(1),
		.N_BITS_B(N_BITS_B),
		.BIN_PT_B(BIN_PT_B),
		.TYPE_B(1),
		.N_BITS_OUT(NP),
		.BIN_PT_OUT(BPP),
		.TYPE_OUT(1),
		.QUANTIZATION(0),
		.OVERFLOW(0),
		.MULT_LATENCY(MULT_LAT_HW)
	) u_reim(
		.misci(sv2v_pd_u_reim_misci),
		.clk(clk),
		.a(a_re),
		.b(b_im),
		.dout(reim_m),
		.misco()
	);
	generate
		if (ASY) begin : GEN_MULT_STALL
			localparam [0:0] sv2v_pd_u_mult_chain_rst = 1'b0;
			delay #(
				.LATENCY(MULT_LATENCY),
				.BITWIDTH(4 * NP),
				.USE_ENABLE(1)
			) u_mult_chain(
				.rst(sv2v_pd_u_mult_chain_rst),
				.clk(clk),
				.din({rere_m, imim_m, imre_m, reim_m}),
				.en(e1),
				.dout({rere, imim, imre, reim})
			);
		end
		else begin : GEN_MULT_FREE
			assign {rere, imim, imre, reim} = {rere_m, imim_m, imre_m, reim_m};
		end
	endgenerate
	wire [NP - 1:0] rere_p;
	wire [NP - 1:0] imim_p;
	wire [NP - 1:0] imre_p;
	wire [NP - 1:0] reim_p;
	pipeline #(
		.BITWIDTH(4 * NP),
		.CSP_LATENCY(PIPE_LAT)
	) u_prod_dly(
		.clk(clk),
		.din({rere, imim, imre, reim}),
		.dout({rere_p, imim_p, imre_p, reim_p})
	);
	wire [NS - 1:0] sum_re;
	wire [NS - 1:0] sum_im;
	function automatic signed [31:0] sv2v_cast_32_signed;
		input reg signed [31:0] inp;
		sv2v_cast_32_signed = inp;
	endfunction
	localparam signed [31:0] sv2v_pd_u_addsub_re_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_addsub_re_MISC_WIDTH - 1:0] sv2v_pd_u_addsub_re_misci = 1'sb0;
	adder_subtractor #(
		.N_BITS_A(NP),
		.BIN_PT_A(BPP),
		.TYPE_A(1),
		.N_BITS_B(NP),
		.BIN_PT_B(BPP),
		.TYPE_B(1),
		.N_BITS_OUT(NS),
		.BIN_PT_OUT(BPP),
		.TYPE_OUT(1),
		.OPMODE((CONJUGATED != 0 ? 0 : 1)),
		.QUANTIZATION(0),
		.OVERFLOW(0),
		.CSP_LATENCY(ADD_LATENCY),
		.ASYNC(sv2v_cast_32_signed(ASY))
	) u_addsub_re(
		.misci(sv2v_pd_u_addsub_re_misci),
		.clk(clk),
		.a(rere_p),
		.b(imim_p),
		.en(e2),
		.dout(sum_re),
		.misco(),
		.dvalid()
	);
	localparam signed [31:0] sv2v_pd_u_addsub_im_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_addsub_im_MISC_WIDTH - 1:0] sv2v_pd_u_addsub_im_misci = 1'sb0;
	adder_subtractor #(
		.N_BITS_A(NP),
		.BIN_PT_A(BPP),
		.TYPE_A(1),
		.N_BITS_B(NP),
		.BIN_PT_B(BPP),
		.TYPE_B(1),
		.N_BITS_OUT(NS),
		.BIN_PT_OUT(BPP),
		.TYPE_OUT(1),
		.OPMODE((CONJUGATED != 0 ? 1 : 0)),
		.QUANTIZATION(0),
		.OVERFLOW(0),
		.CSP_LATENCY(ADD_LATENCY),
		.ASYNC(sv2v_cast_32_signed(ASY))
	) u_addsub_im(
		.misci(sv2v_pd_u_addsub_im_misci),
		.clk(clk),
		.a(imre_p),
		.b(reim_p),
		.en(e2),
		.dout(sum_im),
		.misco(),
		.dvalid()
	);
	wire [N_BITS_AB - 1:0] ab_re_c;
	wire [N_BITS_AB - 1:0] ab_im_c;
	wire [N_BITS_AB - 1:0] ab_re;
	wire [N_BITS_AB - 1:0] ab_im;
	localparam signed [31:0] sv2v_pd_u_convert_re_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_convert_re_MISC_WIDTH - 1:0] sv2v_pd_u_convert_re_misci = 1'sb0;
	convert #(
		.N_BITS_IN(NS),
		.BIN_PT_IN(BPP),
		.TYPE_IN(1),
		.N_BITS_OUT(N_BITS_AB),
		.BIN_PT_OUT(BIN_PT_AB),
		.TYPE_OUT(1),
		.QUANTIZATION(QUANTIZATION),
		.OVERFLOW(OVERFLOW),
		.CSP_LATENCY(CONV_LAT_HW)
	) u_convert_re(
		.misci(sv2v_pd_u_convert_re_misci),
		.clk(clk),
		.din(sum_re),
		.dout(ab_re_c),
		.overflow(),
		.misco()
	);
	localparam signed [31:0] sv2v_pd_u_convert_im_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_convert_im_MISC_WIDTH - 1:0] sv2v_pd_u_convert_im_misci = 1'sb0;
	convert #(
		.N_BITS_IN(NS),
		.BIN_PT_IN(BPP),
		.TYPE_IN(1),
		.N_BITS_OUT(N_BITS_AB),
		.BIN_PT_OUT(BIN_PT_AB),
		.TYPE_OUT(1),
		.QUANTIZATION(QUANTIZATION),
		.OVERFLOW(OVERFLOW),
		.CSP_LATENCY(CONV_LAT_HW)
	) u_convert_im(
		.misci(sv2v_pd_u_convert_im_misci),
		.clk(clk),
		.din(sum_im),
		.dout(ab_im_c),
		.overflow(),
		.misco()
	);
	generate
		if (ASY) begin : GEN_CONV_STALL
			localparam [0:0] sv2v_pd_u_conv_chain_rst = 1'b0;
			delay #(
				.LATENCY(CONV_LATENCY),
				.BITWIDTH(2 * N_BITS_AB),
				.USE_ENABLE(1)
			) u_conv_chain(
				.rst(sv2v_pd_u_conv_chain_rst),
				.clk(clk),
				.din({ab_re_c, ab_im_c}),
				.en(e3),
				.dout({ab_re, ab_im})
			);
		end
		else begin : GEN_CONV_FREE
			assign {ab_re, ab_im} = {ab_re_c, ab_im_c};
		end
	endgenerate
	assign ab = {ab_re, ab_im};
endmodule
module complex_multiplier (
	clk,
	a_re,
	a_im,
	b_re,
	b_im,
	a_tvalid,
	b_tvalid,
	dout_re,
	dout_im,
	dout_tvalid
);
	parameter signed [31:0] N_BITS_A = 18;
	parameter signed [31:0] BIN_PT_A = 17;
	parameter signed [31:0] TYPE_A = 1;
	parameter signed [31:0] N_BITS_B = 18;
	parameter signed [31:0] BIN_PT_B = 17;
	parameter signed [31:0] TYPE_B = 1;
	parameter signed [31:0] N_BITS_OUT = 18;
	parameter signed [31:0] BIN_PT_OUT = 17;
	parameter signed [31:0] TYPE_OUT = 1;
	parameter signed [31:0] QUANTIZATION = 2;
	parameter signed [31:0] OVERFLOW = 1;
	parameter signed [31:0] MULT_SPEC = 0;
	parameter signed [31:0] MULT_LATENCY = 3;
	parameter signed [31:0] ADD_LATENCY = 2;
	input wire clk;
	input wire [N_BITS_A - 1:0] a_re;
	input wire [N_BITS_A - 1:0] a_im;
	input wire [N_BITS_B - 1:0] b_re;
	input wire [N_BITS_B - 1:0] b_im;
	input wire a_tvalid;
	input wire b_tvalid;
	output wire [N_BITS_OUT - 1:0] dout_re;
	output wire [N_BITS_OUT - 1:0] dout_im;
	output wire dout_tvalid;
	localparam signed [31:0] LATENCY = (MULT_SPEC == 0 ? MULT_LATENCY + ADD_LATENCY : (2 * ADD_LATENCY) + MULT_LATENCY);
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(LATENCY)
	) u_tvalid(
		.clk(clk),
		.din(a_tvalid & b_tvalid),
		.dout(dout_tvalid)
	);
	generate
		if (MULT_SPEC == 0) begin : GEN_4MULT
			localparam signed [31:0] N_BITS_P = (N_BITS_A + N_BITS_B) + 2;
			localparam signed [31:0] BIN_PT_P = BIN_PT_A + BIN_PT_B;
			wire [N_BITS_P - 1:0] p_rr;
			wire [N_BITS_P - 1:0] p_ii;
			wire [N_BITS_P - 1:0] p_ri;
			wire [N_BITS_P - 1:0] p_ir;
			localparam signed [31:0] sv2v_pd_u_mult_rr_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_mult_rr_MISC_WIDTH - 1:0] sv2v_pd_u_mult_rr_misci = 1'sb0;
			multiplier #(
				.N_BITS_A(N_BITS_A),
				.BIN_PT_A(BIN_PT_A),
				.TYPE_A(TYPE_A),
				.N_BITS_B(N_BITS_B),
				.BIN_PT_B(BIN_PT_B),
				.TYPE_B(TYPE_B),
				.N_BITS_OUT(N_BITS_P),
				.BIN_PT_OUT(BIN_PT_P),
				.TYPE_OUT(1),
				.QUANTIZATION(0),
				.OVERFLOW(0),
				.MULT_LATENCY(MULT_LATENCY)
			) u_mult_rr(
				.misci(sv2v_pd_u_mult_rr_misci),
				.clk(clk),
				.a(a_re),
				.b(b_re),
				.dout(p_rr),
				.misco()
			);
			localparam signed [31:0] sv2v_pd_u_mult_ii_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_mult_ii_MISC_WIDTH - 1:0] sv2v_pd_u_mult_ii_misci = 1'sb0;
			multiplier #(
				.N_BITS_A(N_BITS_A),
				.BIN_PT_A(BIN_PT_A),
				.TYPE_A(TYPE_A),
				.N_BITS_B(N_BITS_B),
				.BIN_PT_B(BIN_PT_B),
				.TYPE_B(TYPE_B),
				.N_BITS_OUT(N_BITS_P),
				.BIN_PT_OUT(BIN_PT_P),
				.TYPE_OUT(1),
				.QUANTIZATION(0),
				.OVERFLOW(0),
				.MULT_LATENCY(MULT_LATENCY)
			) u_mult_ii(
				.misci(sv2v_pd_u_mult_ii_misci),
				.clk(clk),
				.a(a_im),
				.b(b_im),
				.dout(p_ii),
				.misco()
			);
			localparam signed [31:0] sv2v_pd_u_mult_ri_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_mult_ri_MISC_WIDTH - 1:0] sv2v_pd_u_mult_ri_misci = 1'sb0;
			multiplier #(
				.N_BITS_A(N_BITS_A),
				.BIN_PT_A(BIN_PT_A),
				.TYPE_A(TYPE_A),
				.N_BITS_B(N_BITS_B),
				.BIN_PT_B(BIN_PT_B),
				.TYPE_B(TYPE_B),
				.N_BITS_OUT(N_BITS_P),
				.BIN_PT_OUT(BIN_PT_P),
				.TYPE_OUT(1),
				.QUANTIZATION(0),
				.OVERFLOW(0),
				.MULT_LATENCY(MULT_LATENCY)
			) u_mult_ri(
				.misci(sv2v_pd_u_mult_ri_misci),
				.clk(clk),
				.a(a_re),
				.b(b_im),
				.dout(p_ri),
				.misco()
			);
			localparam signed [31:0] sv2v_pd_u_mult_ir_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_mult_ir_MISC_WIDTH - 1:0] sv2v_pd_u_mult_ir_misci = 1'sb0;
			multiplier #(
				.N_BITS_A(N_BITS_A),
				.BIN_PT_A(BIN_PT_A),
				.TYPE_A(TYPE_A),
				.N_BITS_B(N_BITS_B),
				.BIN_PT_B(BIN_PT_B),
				.TYPE_B(TYPE_B),
				.N_BITS_OUT(N_BITS_P),
				.BIN_PT_OUT(BIN_PT_P),
				.TYPE_OUT(1),
				.QUANTIZATION(0),
				.OVERFLOW(0),
				.MULT_LATENCY(MULT_LATENCY)
			) u_mult_ir(
				.misci(sv2v_pd_u_mult_ir_misci),
				.clk(clk),
				.a(a_im),
				.b(b_re),
				.dout(p_ir),
				.misco()
			);
			localparam signed [31:0] sv2v_pd_u_sub_re_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_sub_re_MISC_WIDTH - 1:0] sv2v_pd_u_sub_re_misci = 1'sb0;
			localparam reg sv2v_pd_u_sub_re_en = 1'b1;
			adder_subtractor #(
				.N_BITS_A(N_BITS_P),
				.BIN_PT_A(BIN_PT_P),
				.TYPE_A(1),
				.N_BITS_B(N_BITS_P),
				.BIN_PT_B(BIN_PT_P),
				.TYPE_B(1),
				.N_BITS_OUT(N_BITS_OUT),
				.BIN_PT_OUT(BIN_PT_OUT),
				.TYPE_OUT(TYPE_OUT),
				.OPMODE(1),
				.QUANTIZATION(QUANTIZATION),
				.OVERFLOW(OVERFLOW),
				.CSP_LATENCY(ADD_LATENCY)
			) u_sub_re(
				.misci(sv2v_pd_u_sub_re_misci),
				.en(sv2v_pd_u_sub_re_en),
				.clk(clk),
				.a(p_rr),
				.b(p_ii),
				.dout(dout_re),
				.misco(),
				.dvalid()
			);
			localparam signed [31:0] sv2v_pd_u_add_im_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_add_im_MISC_WIDTH - 1:0] sv2v_pd_u_add_im_misci = 1'sb0;
			localparam reg sv2v_pd_u_add_im_en = 1'b1;
			adder_subtractor #(
				.N_BITS_A(N_BITS_P),
				.BIN_PT_A(BIN_PT_P),
				.TYPE_A(1),
				.N_BITS_B(N_BITS_P),
				.BIN_PT_B(BIN_PT_P),
				.TYPE_B(1),
				.N_BITS_OUT(N_BITS_OUT),
				.BIN_PT_OUT(BIN_PT_OUT),
				.TYPE_OUT(TYPE_OUT),
				.OPMODE(0),
				.QUANTIZATION(QUANTIZATION),
				.OVERFLOW(OVERFLOW),
				.CSP_LATENCY(ADD_LATENCY)
			) u_add_im(
				.misci(sv2v_pd_u_add_im_misci),
				.en(sv2v_pd_u_add_im_en),
				.clk(clk),
				.a(p_ri),
				.b(p_ir),
				.dout(dout_im),
				.misco(),
				.dvalid()
			);
		end
		else begin : GEN_3MULT
			localparam signed [31:0] N_BITS_SA = N_BITS_A + 2;
			localparam signed [31:0] N_BITS_SB = N_BITS_B + 2;
			localparam signed [31:0] N_BITS_K = (N_BITS_A + N_BITS_B) + 4;
			localparam signed [31:0] BIN_PT_K = BIN_PT_A + BIN_PT_B;
			wire [N_BITS_SA - 1:0] s_a;
			wire [N_BITS_SB - 1:0] d_b;
			wire [N_BITS_SB - 1:0] s_b;
			wire [N_BITS_A - 1:0] a_re_d;
			wire [N_BITS_A - 1:0] a_im_d;
			wire [N_BITS_B - 1:0] b_re_d;
			wire [N_BITS_K - 1:0] k1;
			wire [N_BITS_K - 1:0] k2;
			wire [N_BITS_K - 1:0] k3;
			localparam signed [31:0] sv2v_pd_u_pre_sa_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_pre_sa_MISC_WIDTH - 1:0] sv2v_pd_u_pre_sa_misci = 1'sb0;
			localparam reg sv2v_pd_u_pre_sa_en = 1'b1;
			adder_subtractor #(
				.N_BITS_A(N_BITS_A),
				.BIN_PT_A(BIN_PT_A),
				.TYPE_A(TYPE_A),
				.N_BITS_B(N_BITS_A),
				.BIN_PT_B(BIN_PT_A),
				.TYPE_B(TYPE_A),
				.N_BITS_OUT(N_BITS_SA),
				.BIN_PT_OUT(BIN_PT_A),
				.TYPE_OUT(1),
				.OPMODE(0),
				.QUANTIZATION(0),
				.OVERFLOW(0),
				.CSP_LATENCY(ADD_LATENCY)
			) u_pre_sa(
				.misci(sv2v_pd_u_pre_sa_misci),
				.en(sv2v_pd_u_pre_sa_en),
				.clk(clk),
				.a(a_re),
				.b(a_im),
				.dout(s_a),
				.misco(),
				.dvalid()
			);
			localparam signed [31:0] sv2v_pd_u_pre_db_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_pre_db_MISC_WIDTH - 1:0] sv2v_pd_u_pre_db_misci = 1'sb0;
			localparam reg sv2v_pd_u_pre_db_en = 1'b1;
			adder_subtractor #(
				.N_BITS_A(N_BITS_B),
				.BIN_PT_A(BIN_PT_B),
				.TYPE_A(TYPE_B),
				.N_BITS_B(N_BITS_B),
				.BIN_PT_B(BIN_PT_B),
				.TYPE_B(TYPE_B),
				.N_BITS_OUT(N_BITS_SB),
				.BIN_PT_OUT(BIN_PT_B),
				.TYPE_OUT(1),
				.OPMODE(1),
				.QUANTIZATION(0),
				.OVERFLOW(0),
				.CSP_LATENCY(ADD_LATENCY)
			) u_pre_db(
				.misci(sv2v_pd_u_pre_db_misci),
				.en(sv2v_pd_u_pre_db_en),
				.clk(clk),
				.a(b_im),
				.b(b_re),
				.dout(d_b),
				.misco(),
				.dvalid()
			);
			localparam signed [31:0] sv2v_pd_u_pre_sb_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_pre_sb_MISC_WIDTH - 1:0] sv2v_pd_u_pre_sb_misci = 1'sb0;
			localparam reg sv2v_pd_u_pre_sb_en = 1'b1;
			adder_subtractor #(
				.N_BITS_A(N_BITS_B),
				.BIN_PT_A(BIN_PT_B),
				.TYPE_A(TYPE_B),
				.N_BITS_B(N_BITS_B),
				.BIN_PT_B(BIN_PT_B),
				.TYPE_B(TYPE_B),
				.N_BITS_OUT(N_BITS_SB),
				.BIN_PT_OUT(BIN_PT_B),
				.TYPE_OUT(1),
				.OPMODE(0),
				.QUANTIZATION(0),
				.OVERFLOW(0),
				.CSP_LATENCY(ADD_LATENCY)
			) u_pre_sb(
				.misci(sv2v_pd_u_pre_sb_misci),
				.en(sv2v_pd_u_pre_sb_en),
				.clk(clk),
				.a(b_re),
				.b(b_im),
				.dout(s_b),
				.misco(),
				.dvalid()
			);
			if (ADD_LATENCY == 0) begin : GEN_NO_DLY
				assign a_re_d = a_re;
				assign a_im_d = a_im;
				assign b_re_d = b_re;
			end
			else begin : GEN_DLY
				localparam [0:0] sv2v_pd_u_dly_a_re_rst = 1'b0;
				localparam [0:0] sv2v_pd_u_dly_a_re_en = 1'b1;
				delay #(
					.LATENCY(ADD_LATENCY),
					.BITWIDTH(N_BITS_A)
				) u_dly_a_re(
					.rst(sv2v_pd_u_dly_a_re_rst),
					.en(sv2v_pd_u_dly_a_re_en),
					.clk(clk),
					.din(a_re),
					.dout(a_re_d)
				);
				localparam [0:0] sv2v_pd_u_dly_a_im_rst = 1'b0;
				localparam [0:0] sv2v_pd_u_dly_a_im_en = 1'b1;
				delay #(
					.LATENCY(ADD_LATENCY),
					.BITWIDTH(N_BITS_A)
				) u_dly_a_im(
					.rst(sv2v_pd_u_dly_a_im_rst),
					.en(sv2v_pd_u_dly_a_im_en),
					.clk(clk),
					.din(a_im),
					.dout(a_im_d)
				);
				localparam [0:0] sv2v_pd_u_dly_b_re_rst = 1'b0;
				localparam [0:0] sv2v_pd_u_dly_b_re_en = 1'b1;
				delay #(
					.LATENCY(ADD_LATENCY),
					.BITWIDTH(N_BITS_B)
				) u_dly_b_re(
					.rst(sv2v_pd_u_dly_b_re_rst),
					.en(sv2v_pd_u_dly_b_re_en),
					.clk(clk),
					.din(b_re),
					.dout(b_re_d)
				);
			end
			localparam signed [31:0] sv2v_pd_u_mult_k1_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_mult_k1_MISC_WIDTH - 1:0] sv2v_pd_u_mult_k1_misci = 1'sb0;
			multiplier #(
				.N_BITS_A(N_BITS_B),
				.BIN_PT_A(BIN_PT_B),
				.TYPE_A(TYPE_B),
				.N_BITS_B(N_BITS_SA),
				.BIN_PT_B(BIN_PT_A),
				.TYPE_B(1),
				.N_BITS_OUT(N_BITS_K),
				.BIN_PT_OUT(BIN_PT_K),
				.TYPE_OUT(1),
				.QUANTIZATION(0),
				.OVERFLOW(0),
				.MULT_LATENCY(MULT_LATENCY)
			) u_mult_k1(
				.misci(sv2v_pd_u_mult_k1_misci),
				.clk(clk),
				.a(b_re_d),
				.b(s_a),
				.dout(k1),
				.misco()
			);
			localparam signed [31:0] sv2v_pd_u_mult_k2_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_mult_k2_MISC_WIDTH - 1:0] sv2v_pd_u_mult_k2_misci = 1'sb0;
			multiplier #(
				.N_BITS_A(N_BITS_A),
				.BIN_PT_A(BIN_PT_A),
				.TYPE_A(TYPE_A),
				.N_BITS_B(N_BITS_SB),
				.BIN_PT_B(BIN_PT_B),
				.TYPE_B(1),
				.N_BITS_OUT(N_BITS_K),
				.BIN_PT_OUT(BIN_PT_K),
				.TYPE_OUT(1),
				.QUANTIZATION(0),
				.OVERFLOW(0),
				.MULT_LATENCY(MULT_LATENCY)
			) u_mult_k2(
				.misci(sv2v_pd_u_mult_k2_misci),
				.clk(clk),
				.a(a_re_d),
				.b(d_b),
				.dout(k2),
				.misco()
			);
			localparam signed [31:0] sv2v_pd_u_mult_k3_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_mult_k3_MISC_WIDTH - 1:0] sv2v_pd_u_mult_k3_misci = 1'sb0;
			multiplier #(
				.N_BITS_A(N_BITS_A),
				.BIN_PT_A(BIN_PT_A),
				.TYPE_A(TYPE_A),
				.N_BITS_B(N_BITS_SB),
				.BIN_PT_B(BIN_PT_B),
				.TYPE_B(1),
				.N_BITS_OUT(N_BITS_K),
				.BIN_PT_OUT(BIN_PT_K),
				.TYPE_OUT(1),
				.QUANTIZATION(0),
				.OVERFLOW(0),
				.MULT_LATENCY(MULT_LATENCY)
			) u_mult_k3(
				.misci(sv2v_pd_u_mult_k3_misci),
				.clk(clk),
				.a(a_im_d),
				.b(s_b),
				.dout(k3),
				.misco()
			);
			localparam signed [31:0] sv2v_pd_u_sub_re_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_sub_re_MISC_WIDTH - 1:0] sv2v_pd_u_sub_re_misci = 1'sb0;
			localparam reg sv2v_pd_u_sub_re_en = 1'b1;
			adder_subtractor #(
				.N_BITS_A(N_BITS_K),
				.BIN_PT_A(BIN_PT_K),
				.TYPE_A(1),
				.N_BITS_B(N_BITS_K),
				.BIN_PT_B(BIN_PT_K),
				.TYPE_B(1),
				.N_BITS_OUT(N_BITS_OUT),
				.BIN_PT_OUT(BIN_PT_OUT),
				.TYPE_OUT(TYPE_OUT),
				.OPMODE(1),
				.QUANTIZATION(QUANTIZATION),
				.OVERFLOW(OVERFLOW),
				.CSP_LATENCY(ADD_LATENCY)
			) u_sub_re(
				.misci(sv2v_pd_u_sub_re_misci),
				.en(sv2v_pd_u_sub_re_en),
				.clk(clk),
				.a(k1),
				.b(k3),
				.dout(dout_re),
				.misco(),
				.dvalid()
			);
			localparam signed [31:0] sv2v_pd_u_add_im_MISC_WIDTH = 1;
			localparam reg [sv2v_pd_u_add_im_MISC_WIDTH - 1:0] sv2v_pd_u_add_im_misci = 1'sb0;
			localparam reg sv2v_pd_u_add_im_en = 1'b1;
			adder_subtractor #(
				.N_BITS_A(N_BITS_K),
				.BIN_PT_A(BIN_PT_K),
				.TYPE_A(1),
				.N_BITS_B(N_BITS_K),
				.BIN_PT_B(BIN_PT_K),
				.TYPE_B(1),
				.N_BITS_OUT(N_BITS_OUT),
				.BIN_PT_OUT(BIN_PT_OUT),
				.TYPE_OUT(TYPE_OUT),
				.OPMODE(0),
				.QUANTIZATION(QUANTIZATION),
				.OVERFLOW(OVERFLOW),
				.CSP_LATENCY(ADD_LATENCY)
			) u_add_im(
				.misci(sv2v_pd_u_add_im_misci),
				.en(sv2v_pd_u_add_im_en),
				.clk(clk),
				.a(k1),
				.b(k2),
				.dout(dout_im),
				.misco(),
				.dvalid()
			);
		end
	endgenerate
endmodule
module first_tap_real (
	clk,
	din,
	sync,
	coeff,
	dout,
	sync_out,
	coeff_out,
	taps_out
);
	parameter signed [31:0] PFB_SIZE = 6;
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] N_POL_BLOCKS = 1;
	parameter signed [31:0] COEFF_BIT_WIDTH = 8;
	parameter signed [31:0] TOTAL_TAPS = 4;
	parameter signed [31:0] BIT_WIDTH_IN = 8;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] BRAM_LATENCY = 2;
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] USE_HDL = 1;
	parameter signed [31:0] USE_EMBEDDED = 0;
	input wire clk;
	input wire [BIT_WIDTH_IN - 1:0] din;
	input wire sync;
	input wire [(TOTAL_TAPS * COEFF_BIT_WIDTH) - 1:0] coeff;
	output wire [BIT_WIDTH_IN - 1:0] dout;
	output wire sync_out;
	output wire [((TOTAL_TAPS - 1) * COEFF_BIT_WIDTH) - 1:0] coeff_out;
	output wire [(BIT_WIDTH_IN + COEFF_BIT_WIDTH) - 1:0] taps_out;
	generate
		if (TOTAL_TAPS < 2) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/PFBs/first_tap_real.sv:112:25 - first_tap_real.genblk1\n msg: ", "first_tap_real: TOTAL_TAPS must be >= 2");
				$finish(1);
			end
		end
	endgenerate
	tap_real #(
		.MULT_LATENCY(MULT_LATENCY),
		.COEFF_WIDTH(COEFF_BIT_WIDTH),
		.COEFF_FRAC_WIDTH(COEFF_BIT_WIDTH - 1),
		.DELAY((1 << (PFB_SIZE - N_INPUTS)) * N_POL_BLOCKS),
		.DATA_WIDTH(BIT_WIDTH_IN),
		.BRAM_LATENCY(BRAM_LATENCY),
		.N_COEFFS(TOTAL_TAPS),
		.PLATFORM(PLATFORM)
	) u_tap(
		.clk(clk),
		.din(din),
		.sync(sync),
		.coeff(coeff),
		.dout(dout),
		.sync_out(sync_out),
		.coeff_out(coeff_out),
		.taps_out(taps_out)
	);
endmodule
module last_tap_real (
	clk,
	din,
	sync,
	coeff,
	tap_out,
	sync_out
);
	parameter signed [31:0] BIT_WIDTH_IN = 8;
	parameter signed [31:0] COEFF_BIT_WIDTH = 8;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] USE_HDL = 1;
	parameter signed [31:0] USE_EMBEDDED = 0;
	input wire clk;
	input wire [BIT_WIDTH_IN - 1:0] din;
	input wire sync;
	input wire [COEFF_BIT_WIDTH - 1:0] coeff;
	output wire [(BIT_WIDTH_IN + COEFF_BIT_WIDTH) - 1:0] tap_out;
	output wire sync_out;
	localparam signed [31:0] sv2v_pd_u_mult_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_mult_MISC_WIDTH - 1:0] sv2v_pd_u_mult_misci = 1'sb0;
	multiplier #(
		.N_BITS_A(BIT_WIDTH_IN),
		.BIN_PT_A(BIT_WIDTH_IN - 1),
		.TYPE_A(1),
		.N_BITS_B(COEFF_BIT_WIDTH),
		.BIN_PT_B(COEFF_BIT_WIDTH - 1),
		.TYPE_B(1),
		.N_BITS_OUT(BIT_WIDTH_IN + COEFF_BIT_WIDTH),
		.BIN_PT_OUT((BIT_WIDTH_IN + COEFF_BIT_WIDTH) - 2),
		.TYPE_OUT(1),
		.QUANTIZATION(0),
		.OVERFLOW(0),
		.MULT_LATENCY(MULT_LATENCY)
	) u_mult(
		.misci(sv2v_pd_u_mult_misci),
		.clk(clk),
		.a(din),
		.b(coeff),
		.dout(tap_out),
		.misco()
	);
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(MULT_LATENCY)
	) u_delay(
		.clk(clk),
		.din(sync),
		.dout(sync_out)
	);
endmodule
module pfb_coeff_gen (
	clk,
	sync,
	din,
	sync_out,
	dout,
	coeff
);
	parameter signed [31:0] PFB_SIZE = 5;
	parameter signed [31:0] COEFF_BIT_WIDTH = 18;
	parameter signed [31:0] TOTAL_TAPS = 4;
	parameter signed [31:0] COEFF_DIST_MEM = 0;
	parameter WINDOW_TYPE = "hamming";
	parameter signed [31:0] BRAM_LATENCY = 2;
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] NPUT = 0;
	parameter real FWIDTH = 1.0;
	parameter signed [31:0] FAN_LATENCY = 1;
	parameter signed [31:0] DIN_WIDTH = 8;
	parameter COEFF_DIR = "";
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] DEBUG_MODE = 0;
	input wire clk;
	input wire sync;
	input wire [DIN_WIDTH - 1:0] din;
	output wire sync_out;
	output wire [DIN_WIDTH - 1:0] dout;
	output wire [(TOTAL_TAPS * COEFF_BIT_WIDTH) - 1:0] coeff;
	localparam signed [31:0] AW = PFB_SIZE - N_INPUTS;
	localparam signed [31:0] DLY = (BRAM_LATENCY + 1) + FAN_LATENCY;
	function automatic signed [7:0] sv2v_cast_8_signed;
		input reg signed [7:0] inp;
		sv2v_cast_8_signed = inp;
	endfunction
	function automatic [7:0] sv2v_digit;
		input integer d;
		sv2v_digit = 8'd48 + d;
	endfunction
	generate
		if (DEBUG_MODE != 0) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/PFBs/pfb_coeff_gen.sv:140:27 - pfb_coeff_gen.genblk1\n msg: ", "pfb_coeff_gen: DEBUG_MODE is not implemented");
				$finish(1);
			end
		end
		if (AW < 1) begin : genblk2
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/PFBs/pfb_coeff_gen.sv:141:27 - pfb_coeff_gen.genblk2\n msg: ", "pfb_coeff_gen: PFB_SIZE - N_INPUTS must be >= 1");
				$finish(1);
			end
		end
		if (BRAM_LATENCY < 1) begin : genblk3
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/PFBs/pfb_coeff_gen.sv:142:27 - pfb_coeff_gen.genblk3\n msg: ", "pfb_coeff_gen: BRAM_LATENCY must be >= 1");
				$finish(1);
			end
		end
		if ((NPUT < 0) || (NPUT >= (1 << N_INPUTS))) begin : genblk4
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/PFBs/pfb_coeff_gen.sv:144:9 - pfb_coeff_gen.genblk4\n msg: ", "pfb_coeff_gen: NPUT must be in 0 .. 2^N_INPUTS-1");
				$finish(1);
			end
		end
	endgenerate
	pipeline #(
		.BITWIDTH(DIN_WIDTH),
		.CSP_LATENCY(DLY)
	) u_delay1(
		.clk(clk),
		.din(din),
		.dout(dout)
	);
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(DLY)
	) u_delay(
		.clk(clk),
		.din(sync),
		.dout(sync_out)
	);
	wire [AW - 1:0] cnt;
	localparam [0:0] sv2v_pd_u_counter_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_counter_NBITS = AW;
	localparam [sv2v_pd_u_counter_NBITS - 1:0] sv2v_pd_u_counter_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_counter_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(AW),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(0)
	) u_counter(
		.load(sv2v_pd_u_counter_load),
		.din(sv2v_pd_u_counter_din),
		.up(sv2v_pd_u_counter_up),
		.clk(clk),
		.rst(sync),
		.enable(1'b1),
		.dout(cnt)
	);
	genvar _gv_a_1;
	generate
		for (_gv_a_1 = 1; _gv_a_1 <= TOTAL_TAPS; _gv_a_1 = _gv_a_1 + 1) begin : GEN_TAP
			localparam a = _gv_a_1;
			wire [AW - 1:0] addr;
			wire [COEFF_BIT_WIDTH - 1:0] rom_q;
			wire [COEFF_BIT_WIDTH - 1:0] rom_d;
			pipeline #(
				.BITWIDTH(AW),
				.CSP_LATENCY(FAN_LATENCY)
			) u_fan_delay(
				.clk(clk),
				.din(cnt),
				.dout(addr)
			);
			localparam reg sv2v_pd_u_rom_rst = 1'b0;
			localparam reg sv2v_pd_u_rom_en = 1'b1;
			rom #(
				.DATA_WIDTH(COEFF_BIT_WIDTH),
				.ADDR_WIDTH(AW),
				.INIT_FILE((((NPUT) >= 100) ? ((a) >= 100) ? {COEFF_DIR, "pfb_coeff_n", sv2v_digit((NPUT) / 100), sv2v_digit(((NPUT) / 10) % 10), sv2v_digit((NPUT) % 10), "_t", sv2v_digit((a) / 100), sv2v_digit(((a) / 10) % 10), sv2v_digit((a) % 10), ".mem"} : ((a) >= 10) ? {COEFF_DIR, "pfb_coeff_n", sv2v_digit((NPUT) / 100), sv2v_digit(((NPUT) / 10) % 10), sv2v_digit((NPUT) % 10), "_t", sv2v_digit((a) / 10), sv2v_digit((a) % 10), ".mem"} : {COEFF_DIR, "pfb_coeff_n", sv2v_digit((NPUT) / 100), sv2v_digit(((NPUT) / 10) % 10), sv2v_digit((NPUT) % 10), "_t", sv2v_digit(a), ".mem"} : ((NPUT) >= 10) ? ((a) >= 100) ? {COEFF_DIR, "pfb_coeff_n", sv2v_digit((NPUT) / 10), sv2v_digit((NPUT) % 10), "_t", sv2v_digit((a) / 100), sv2v_digit(((a) / 10) % 10), sv2v_digit((a) % 10), ".mem"} : ((a) >= 10) ? {COEFF_DIR, "pfb_coeff_n", sv2v_digit((NPUT) / 10), sv2v_digit((NPUT) % 10), "_t", sv2v_digit((a) / 10), sv2v_digit((a) % 10), ".mem"} : {COEFF_DIR, "pfb_coeff_n", sv2v_digit((NPUT) / 10), sv2v_digit((NPUT) % 10), "_t", sv2v_digit(a), ".mem"} : ((a) >= 100) ? {COEFF_DIR, "pfb_coeff_n", sv2v_digit(NPUT), "_t", sv2v_digit((a) / 100), sv2v_digit(((a) / 10) % 10), sv2v_digit((a) % 10), ".mem"} : ((a) >= 10) ? {COEFF_DIR, "pfb_coeff_n", sv2v_digit(NPUT), "_t", sv2v_digit((a) / 10), sv2v_digit((a) % 10), ".mem"} : {COEFF_DIR, "pfb_coeff_n", sv2v_digit(NPUT), "_t", sv2v_digit(a), ".mem"})),
				.PLATFORM(PLATFORM)
			) u_rom(
				.rst(sv2v_pd_u_rom_rst),
				.en(sv2v_pd_u_rom_en),
				.clk(clk),
				.addr(addr),
				.dout(rom_q)
			);
			pipeline #(
				.BITWIDTH(COEFF_BIT_WIDTH),
				.CSP_LATENCY(BRAM_LATENCY - 1)
			) u_rom_dly(
				.clk(clk),
				.din(rom_q),
				.dout(rom_d)
			);
			pipeline #(
				.BITWIDTH(COEFF_BIT_WIDTH),
				.CSP_LATENCY(1)
			) u_register(
				.clk(clk),
				.din(rom_d),
				.dout(coeff[((TOTAL_TAPS - 1) - (a - 1)) * COEFF_BIT_WIDTH+:COEFF_BIT_WIDTH])
			);
		end
	endgenerate
endmodule
module pfb_fir_real (
	clk,
	sync,
	din,
	sync_out,
	dout
);
	parameter signed [31:0] PFB_SIZE = 5;
	parameter signed [31:0] TOTAL_TAPS = 2;
	parameter WINDOW_TYPE = "hamming";
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] N_POL_BLOCKS = 1;
	parameter signed [31:0] MAKE_BIPLEX = 0;
	parameter signed [31:0] BIT_WIDTH_IN = 8;
	parameter signed [31:0] BIT_WIDTH_OUT = 0;
	parameter signed [31:0] COEFF_BIT_WIDTH = 18;
	parameter signed [31:0] COEFF_DIST_MEM = 0;
	parameter signed [31:0] ADD_LATENCY = 1;
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] BRAM_LATENCY = 2;
	parameter signed [31:0] FAN_LATENCY = 1;
	parameter signed [31:0] CONV_LATENCY = 1;
	parameter signed [31:0] QUANTIZATION = 1;
	parameter real FWIDTH = 1.0;
	parameter signed [31:0] MULT_SPEC = 2;
	parameter signed [31:0] ADDER_FOLDING = 1;
	parameter signed [31:0] ADDER_IMP = 0;
	parameter signed [31:0] COEFFS_SHARE = 0;
	parameter signed [31:0] BIT_GROWTH = 1;
	parameter signed [31:0] ADDER_N_BITS_OUT = (((BIT_GROWTH + 1) + BIT_WIDTH_IN) + COEFF_BIT_WIDTH) - 2;
	parameter signed [31:0] ADDER_BIN_PT_OUT = (BIT_WIDTH_IN + COEFF_BIT_WIDTH) - 2;
	parameter signed [31:0] SCALE_FACTOR = -BIT_GROWTH;
	parameter COEFF_DIR = "";
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] N_BITS_OUT = (BIT_WIDTH_OUT == 0 ? ADDER_N_BITS_OUT : BIT_WIDTH_OUT);
	parameter signed [31:0] POLS = (MAKE_BIPLEX != 0 ? 2 : 1);
	input wire clk;
	input wire sync;
	input wire [((POLS << N_INPUTS) * BIT_WIDTH_IN) - 1:0] din;
	output wire sync_out;
	output wire [((POLS << N_INPUTS) * N_BITS_OUT) - 1:0] dout;
	localparam signed [31:0] NI = 1 << N_INPUTS;
	localparam signed [31:0] T = TOTAL_TAPS;
	localparam signed [31:0] CBW = COEFF_BIT_WIDTH;
	localparam signed [31:0] BW = BIT_WIDTH_IN;
	localparam signed [31:0] PW = BW + CBW;
	localparam signed [31:0] SHARE = ((MAKE_BIPLEX != 0) && (COEFFS_SHARE != 0) ? 1 : 0);
	localparam signed [31:0] CG_DLY = (BRAM_LATENCY + 1) + FAN_LATENCY;
	localparam signed [31:0] OUT_QUANT = (N_BITS_OUT > ADDER_BIN_PT_OUT ? 0 : QUANTIZATION);
	generate
		if (T < 2) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/PFBs/pfb_fir_real.sv:241:16 - pfb_fir_real.genblk1\n msg: ", "pfb_fir_real: TOTAL_TAPS must be >= 2");
				$finish(1);
			end
		end
	endgenerate
	genvar _gv_p_1;
	generate
		for (_gv_p_1 = 0; _gv_p_1 < POLS; _gv_p_1 = _gv_p_1 + 1) begin : GEN_POL
			localparam p = _gv_p_1;
			genvar _gv_n_19;
			for (_gv_n_19 = 0; _gv_n_19 < NI; _gv_n_19 = _gv_n_19 + 1) begin : GEN_IN
				localparam n = _gv_n_19;
				localparam signed [31:0] K = (p * NI) + n;
				wire [BW - 1:0] cg_data;
				wire [(T * CBW) - 1:0] cg_coeff;
				wire cg_sync;
				wire adder_sync;
				if ((p == 1) && (SHARE != 0)) begin : GEN_SHARED
					pipeline #(
						.BITWIDTH(BW),
						.CSP_LATENCY(CG_DLY)
					) u_delay(
						.clk(clk),
						.din(din[(((POLS << N_INPUTS) - 1) - K) * BIT_WIDTH_IN+:BIT_WIDTH_IN]),
						.dout(cg_data)
					);
					assign cg_coeff = GEN_POL[0].GEN_IN[n].cg_coeff;
					assign cg_sync = 1'b0;
				end
				else begin : GEN_COEFFS
					wire [(T * CBW) - 1:0] coeff;
					pfb_coeff_gen #(
						.PFB_SIZE(PFB_SIZE),
						.COEFF_BIT_WIDTH(CBW),
						.TOTAL_TAPS(T),
						.COEFF_DIST_MEM(COEFF_DIST_MEM),
						.WINDOW_TYPE(WINDOW_TYPE),
						.BRAM_LATENCY(BRAM_LATENCY),
						.N_INPUTS(N_INPUTS),
						.NPUT(n),
						.FWIDTH(FWIDTH),
						.FAN_LATENCY(FAN_LATENCY),
						.DIN_WIDTH(BW),
						.COEFF_DIR(COEFF_DIR),
						.PLATFORM(PLATFORM)
					) u_coeffs(
						.clk(clk),
						.sync(sync),
						.din(din[(((POLS << N_INPUTS) - 1) - K) * BIT_WIDTH_IN+:BIT_WIDTH_IN]),
						.sync_out(cg_sync),
						.dout(cg_data),
						.coeff(coeff)
					);
					genvar _gv_a_2;
					for (_gv_a_2 = 0; _gv_a_2 < T; _gv_a_2 = _gv_a_2 + 1) begin : GEN_PACK
						localparam a = _gv_a_2;
						assign cg_coeff[((T - 1) - a) * CBW+:CBW] = coeff[((T - 1) - a) * CBW+:CBW];
					end
				end
				wire [(T * PW) - 1:0] prod;
				wire [BW - 1:0] t_data [0:T - 2];
				wire t_sync [0:T - 2];
				wire [((T - 1) * CBW) - 1:0] c_first;
				first_tap_real #(
					.PFB_SIZE(PFB_SIZE),
					.N_INPUTS(N_INPUTS),
					.N_POL_BLOCKS(N_POL_BLOCKS),
					.COEFF_BIT_WIDTH(CBW),
					.TOTAL_TAPS(T),
					.BIT_WIDTH_IN(BW),
					.MULT_LATENCY(MULT_LATENCY),
					.BRAM_LATENCY(BRAM_LATENCY),
					.PLATFORM(PLATFORM)
				) u_first_tap(
					.clk(clk),
					.din(cg_data),
					.sync(GEN_POL[0].GEN_IN[0].cg_sync),
					.coeff(cg_coeff),
					.dout(t_data[0]),
					.sync_out(t_sync[0]),
					.coeff_out(c_first),
					.taps_out(prod[(T - 1) * PW+:PW])
				);
				genvar _gv_t_1;
				for (_gv_t_1 = 1; _gv_t_1 < (T - 1); _gv_t_1 = _gv_t_1 + 1) begin : GEN_TAP
					localparam t = _gv_t_1;
					localparam signed [31:0] NC = T - t;
					wire [(NC * CBW) - 1:0] c_in;
					wire [((NC - 1) * CBW) - 1:0] c_out;
					if (t == 1) begin : GEN_C_FIRST
						assign c_in = c_first;
					end
					else begin : GEN_C_CHAIN
						assign c_in = GEN_TAP[t - 1].c_out;
					end
					tap_real #(
						.MULT_LATENCY(MULT_LATENCY),
						.COEFF_WIDTH(CBW),
						.COEFF_FRAC_WIDTH(CBW - 1),
						.DELAY((1 << (PFB_SIZE - N_INPUTS)) * N_POL_BLOCKS),
						.DATA_WIDTH(BW),
						.BRAM_LATENCY(BRAM_LATENCY),
						.N_COEFFS(NC),
						.PLATFORM(PLATFORM)
					) u_tap(
						.clk(clk),
						.din(t_data[t - 1]),
						.sync(t_sync[t - 1]),
						.coeff(c_in),
						.dout(t_data[t]),
						.sync_out(t_sync[t]),
						.coeff_out(c_out),
						.taps_out(prod[((T - 1) - t) * PW+:PW])
					);
				end
				wire [CBW - 1:0] c_last;
				if (T == 2) begin : GEN_C_LAST_FIRST
					assign c_last = c_first;
				end
				else begin : GEN_C_LAST_CHAIN
					assign c_last = GEN_TAP[T - 2].c_out;
				end
				last_tap_real #(
					.BIT_WIDTH_IN(BW),
					.COEFF_BIT_WIDTH(CBW),
					.MULT_LATENCY(MULT_LATENCY)
				) u_last_tap(
					.clk(clk),
					.din(t_data[T - 2]),
					.sync(t_sync[T - 2]),
					.coeff(c_last),
					.tap_out(prod[((T - 1) - (T - 1)) * PW+:PW]),
					.sync_out(adder_sync)
				);
				wire [ADDER_N_BITS_OUT - 1:0] sum;
				wire [ADDER_N_BITS_OUT - 1:0] scaled;
				wire sum_sync;
				localparam reg sv2v_pd_u_adder_dv_in = 1'b1;
				adder_tree #(
					.N_INPUTS(T),
					.DATA_WIDTH(PW),
					.BIN_PT(PW - 2),
					.TYPE(1),
					.CSP_LATENCY(ADD_LATENCY),
					.PRECISION(1),
					.N_BITS_OUT(ADDER_N_BITS_OUT),
					.BIN_PT_OUT(ADDER_BIN_PT_OUT),
					.QUANTIZATION(0),
					.OVERFLOW(0),
					.FIRST_STAGE_HDL(ADDER_FOLDING),
					.ADDER_IMP(ADDER_IMP)
				) u_adder(
					.dv_in(sv2v_pd_u_adder_dv_in),
					.clk(clk),
					.sync(adder_sync),
					.din(prod),
					.sync_out(sum_sync),
					.dout(sum)
				);
				localparam signed [31:0] sv2v_pd_u_scale_MISC_WIDTH = 1;
				localparam reg [sv2v_pd_u_scale_MISC_WIDTH - 1:0] sv2v_pd_u_scale_misci = 1'sb0;
				scale #(
					.N_BITS_IN(ADDER_N_BITS_OUT),
					.BIN_PT_IN(ADDER_BIN_PT_OUT),
					.TYPE_IN(1),
					.SCALE_FACTOR(SCALE_FACTOR),
					.N_BITS_OUT(ADDER_N_BITS_OUT),
					.BIN_PT_OUT(ADDER_BIN_PT_OUT - SCALE_FACTOR),
					.TYPE_OUT(1),
					.QUANTIZATION(0),
					.OVERFLOW(0),
					.LATENCY(0)
				) u_scale(
					.misci(sv2v_pd_u_scale_misci),
					.clk(clk),
					.din(sum),
					.dout(scaled),
					.misco()
				);
				localparam signed [31:0] sv2v_pd_u_convert_MISC_WIDTH = 1;
				localparam reg [sv2v_pd_u_convert_MISC_WIDTH - 1:0] sv2v_pd_u_convert_misci = 1'sb0;
				convert #(
					.N_BITS_IN(ADDER_N_BITS_OUT),
					.BIN_PT_IN(ADDER_BIN_PT_OUT - SCALE_FACTOR),
					.TYPE_IN(1),
					.N_BITS_OUT(N_BITS_OUT),
					.BIN_PT_OUT(N_BITS_OUT - 1),
					.TYPE_OUT(1),
					.QUANTIZATION(OUT_QUANT),
					.OVERFLOW(0),
					.CSP_LATENCY(CONV_LATENCY)
				) u_convert(
					.misci(sv2v_pd_u_convert_misci),
					.clk(clk),
					.din(scaled),
					.dout(dout[(((POLS << N_INPUTS) - 1) - K) * N_BITS_OUT+:N_BITS_OUT]),
					.overflow(),
					.misco()
				);
				if ((p == 0) && (n == 0)) begin : GEN_SYNC_OUT
					pipeline #(
						.BITWIDTH(1),
						.CSP_LATENCY(CONV_LATENCY)
					) u_delay1(
						.clk(clk),
						.din(sum_sync),
						.dout(sync_out)
					);
				end
			end
		end
	endgenerate
endmodule
module tap_real (
	clk,
	din,
	sync,
	coeff,
	dout,
	sync_out,
	coeff_out,
	taps_out
);
	parameter signed [31:0] MULT_LATENCY = 2;
	parameter signed [31:0] COEFF_WIDTH = 12;
	parameter signed [31:0] COEFF_FRAC_WIDTH = 11;
	parameter signed [31:0] DELAY = 4;
	parameter signed [31:0] DATA_WIDTH = 8;
	parameter signed [31:0] BRAM_LATENCY = 1;
	parameter signed [31:0] N_COEFFS = 3;
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] USE_HDL = 1;
	parameter signed [31:0] USE_EMBEDDED = 0;
	input wire clk;
	input wire [DATA_WIDTH - 1:0] din;
	input wire sync;
	input wire [(N_COEFFS * COEFF_WIDTH) - 1:0] coeff;
	output wire [DATA_WIDTH - 1:0] dout;
	output wire sync_out;
	output wire [((N_COEFFS - 1) * COEFF_WIDTH) - 1:0] coeff_out;
	output wire [(DATA_WIDTH + COEFF_WIDTH) - 1:0] taps_out;
	generate
		if (N_COEFFS < 2) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/PFBs/tap_real.sv:102:23 - tap_real.genblk1\n msg: ", "tap_real: N_COEFFS must be >= 2 (use last_tap_real for the last tap)");
				$finish(1);
			end
		end
	endgenerate
	localparam reg sv2v_pd_u_delay_bram_en = 1'b1;
	delay_bram #(
		.BITWIDTH(DATA_WIDTH),
		.DELAY_LEN(DELAY),
		.PLATFORM(PLATFORM)
	) u_delay_bram(
		.en(sv2v_pd_u_delay_bram_en),
		.clk(clk),
		.din(din),
		.dout(dout)
	);
	sync_delay #(.DELAY_LEN(DELAY)) u_sync_delay(
		.clk(clk),
		.din(sync),
		.dout(sync_out)
	);
	assign coeff_out = coeff[(N_COEFFS * COEFF_WIDTH) - 1:COEFF_WIDTH];
	localparam signed [31:0] sv2v_pd_u_mult_MISC_WIDTH = 1;
	localparam reg [sv2v_pd_u_mult_MISC_WIDTH - 1:0] sv2v_pd_u_mult_misci = 1'sb0;
	multiplier #(
		.N_BITS_A(DATA_WIDTH),
		.BIN_PT_A(DATA_WIDTH - 1),
		.TYPE_A(1),
		.N_BITS_B(COEFF_WIDTH),
		.BIN_PT_B(COEFF_FRAC_WIDTH),
		.TYPE_B(1),
		.N_BITS_OUT(DATA_WIDTH + COEFF_WIDTH),
		.BIN_PT_OUT((DATA_WIDTH - 1) + COEFF_FRAC_WIDTH),
		.TYPE_OUT(1),
		.QUANTIZATION(0),
		.OVERFLOW(0),
		.MULT_LATENCY(MULT_LATENCY)
	) u_mult(
		.misci(sv2v_pd_u_mult_misci),
		.clk(clk),
		.a(din),
		.b(coeff[COEFF_WIDTH - 1:0]),
		.dout(taps_out),
		.misco()
	);
endmodule
module barrel_switcher (
	clk,
	sel,
	sync_in,
	din,
	en,
	dout,
	sync_out,
	dvalid
);
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] DATA_WIDTH = 8;
	parameter signed [31:0] ASYNC = 0;
	input wire clk;
	input wire [N_INPUTS - 1:0] sel;
	input wire sync_in;
	input wire [((1 << N_INPUTS) * DATA_WIDTH) - 1:0] din;
	input wire en;
	output wire [((1 << N_INPUTS) * DATA_WIDTH) - 1:0] dout;
	output wire sync_out;
	output wire dvalid;
	localparam signed [31:0] N = 1 << N_INPUTS;
	generate
		if (N_INPUTS < 1) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Reorder/barrel_switcher.sv:69:23 - barrel_switcher.genblk1\n msg: ", "barrel_switcher: N_INPUTS must be >= 1");
				$finish(1);
			end
		end
		if (ASYNC != 0) begin : GEN_DVALID
			localparam [0:0] sv2v_pd_u_dvalid_rst = 1'b0;
			localparam [0:0] sv2v_pd_u_dvalid_en = 1'b1;
			delay #(
				.LATENCY(N_INPUTS),
				.BITWIDTH(1)
			) u_dvalid(
				.rst(sv2v_pd_u_dvalid_rst),
				.en(sv2v_pd_u_dvalid_en),
				.clk(clk),
				.din(en),
				.dout(dvalid)
			);
		end
		else begin : GEN_NO_DVALID
			assign dvalid = 1'b0;
		end
	endgenerate
	wire [DATA_WIDTH - 1:0] lanes [0:N_INPUTS + 0][0:N - 1];
	genvar _gv_k_5;
	generate
		for (_gv_k_5 = 0; _gv_k_5 < N; _gv_k_5 = _gv_k_5 + 1) begin : GEN_IN
			localparam k = _gv_k_5;
			assign lanes[0][k] = din[(((1 << N_INPUTS) - 1) - k) * DATA_WIDTH+:DATA_WIDTH];
			assign dout[(((1 << N_INPUTS) - 1) - k) * DATA_WIDTH+:DATA_WIDTH] = lanes[N_INPUTS][k];
		end
	endgenerate
	genvar _gv_j_6;
	generate
		for (_gv_j_6 = 1; _gv_j_6 <= N_INPUTS; _gv_j_6 = _gv_j_6 + 1) begin : GEN_STAGE
			localparam j = _gv_j_6;
			wire [N_INPUTS - 1:0] sel_d;
			pipeline #(
				.BITWIDTH(N_INPUTS),
				.CSP_LATENCY(j - 1)
			) u_sel_dly(
				.clk(clk),
				.din(sel),
				.dout(sel_d)
			);
			genvar _gv_k_6;
			for (_gv_k_6 = 0; _gv_k_6 < N; _gv_k_6 = _gv_k_6 + 1) begin : GEN_LANE
				localparam k = _gv_k_6;
				localparam reg sv2v_pd_u_mux_en = 1'b1;
				multiplexer #(
					.NBITS(DATA_WIDTH),
					.NINPUTS(2),
					.LATENCY(1)
				) u_mux(
					.en(sv2v_pd_u_mux_en),
					.clk(clk),
					.din({lanes[j - 1][k], lanes[j - 1][(k + (N >> j)) % N]}),
					.sel(sel_d[N_INPUTS - j]),
					.dout(lanes[j][k])
				);
			end
		end
	endgenerate
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(N_INPUTS)
	) u_sync_dly(
		.clk(clk),
		.din(sync_in),
		.dout(sync_out)
	);
endmodule
module reorder (
	clk,
	sync,
	en,
	din,
	sync_out,
	valid,
	dout
);
	reg _sv2v_0;
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] N_BITS = 8;
	parameter signed [31:0] MAP_LEN = 8;
	parameter signed [31:0] ORDER = 4;
	parameter MAP_INIT_FILE = "";
	parameter signed [31:0] MAP_LATENCY = 2;
	parameter signed [31:0] BRAM_LATENCY = 1;
	parameter signed [31:0] FANOUT_LATENCY = 0;
	parameter PLATFORM = "GENERIC";
	parameter signed [31:0] DOUBLE_BUFFER = 0;
	parameter signed [31:0] SOFTWARE_CONTROLLED = 0;
	parameter signed [31:0] BRAM_MAP = 1;
	input wire clk;
	input wire sync;
	input wire en;
	input wire [(N_INPUTS * N_BITS) - 1:0] din;
	output wire sync_out;
	output wire valid;
	output wire [(N_INPUTS * N_BITS) - 1:0] dout;
	localparam signed [31:0] MAP_BITS = $clog2(MAP_LEN);
	localparam signed [31:0] REP = $clog2(N_INPUTS);
	localparam signed [31:0] PRE = (ORDER == 2 ? MAP_LATENCY + 1 : MAP_LATENCY + 2);
	localparam signed [31:0] DIN_DLY = PRE + REP;
	localparam signed [31:0] OUT_DLY = BRAM_LATENCY + FANOUT_LATENCY;
	localparam signed [31:0] W = N_INPUTS * N_BITS;
	generate
		if (DOUBLE_BUFFER != 0) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Reorder/reorder.sv:141:35 - reorder.genblk1\n msg: ", "reorder: DOUBLE_BUFFER is not implemented");
				$finish(1);
			end
		end
		if (SOFTWARE_CONTROLLED != 0) begin : genblk2
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Reorder/reorder.sv:142:35 - reorder.genblk2\n msg: ", "reorder: SOFTWARE_CONTROLLED is not implemented");
				$finish(1);
			end
		end
		if ((MAP_LEN < 2) || ((1 << MAP_BITS) != MAP_LEN)) begin : genblk3
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Reorder/reorder.sv:143:52 - reorder.genblk3\n msg: ", "reorder: MAP_LEN must be a power of two >= 2");
				$finish(1);
			end
		end
		if (ORDER < 1) begin : genblk4
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Reorder/reorder.sv:144:35 - reorder.genblk4\n msg: ", "reorder: ORDER must be >= 1");
				$finish(1);
			end
		end
		if (BRAM_LATENCY < 1) begin : genblk5
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Reorder/reorder.sv:145:35 - reorder.genblk5\n msg: ", "reorder: BRAM_LATENCY must be >= 1");
				$finish(1);
			end
		end
	endgenerate
	wire [W - 1:0] din_w;
	wire [W - 1:0] din_d;
	wire [W - 1:0] dout_w;
	genvar _gv_s_8;
	generate
		for (_gv_s_8 = 0; _gv_s_8 < N_INPUTS; _gv_s_8 = _gv_s_8 + 1) begin : GEN_PACK
			localparam s = _gv_s_8;
			assign din_w[s * N_BITS+:N_BITS] = din[((N_INPUTS - 1) - s) * N_BITS+:N_BITS];
			assign dout[((N_INPUTS - 1) - s) * N_BITS+:N_BITS] = dout_w[s * N_BITS+:N_BITS];
		end
	endgenerate
	pipeline #(
		.BITWIDTH(W),
		.CSP_LATENCY(DIN_DLY)
	) u_din_dly(
		.clk(clk),
		.din(din_w),
		.dout(din_d)
	);
	wire sync_pre;
	wire sync_frame;
	wire en_d;
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(DIN_DLY)
	) u_sync_pre(
		.clk(clk),
		.din(sync),
		.dout(sync_pre)
	);
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(DIN_DLY)
	) u_en_d(
		.clk(clk),
		.din(en),
		.dout(en_d)
	);
	localparam signed [31:0] SB = ($clog2(MAP_LEN + 1) > 2 ? $clog2(MAP_LEN + 1) : 2);
	wire [SB - 1:0] scnt;
	reg [SB - 1:0] scnt_next;
	function automatic signed [SB - 1:0] sv2v_cast_C2F86_signed;
		input reg signed [SB - 1:0] inp;
		sv2v_cast_C2F86_signed = inp;
	endfunction
	always @(*) begin
		if (_sv2v_0)
			;
		if (sync_pre)
			scnt_next = sv2v_cast_C2F86_signed(MAP_LEN);
		else if (en_d && (scnt != {SB {1'sb0}}))
			scnt_next = scnt - 1'b1;
		else
			scnt_next = scnt;
	end
	register #(
		.BITWIDTH(SB),
		.USE_RST(0),
		.USE_ENABLE(0),
		.INIT_VAL(0)
	) u_scnt(
		.clk(clk),
		.rst(1'b0),
		.en(1'b1),
		.d(scnt_next),
		.q(scnt)
	);
	assign sync_frame = scnt == sv2v_cast_C2F86_signed(1);
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(OUT_DLY)
	) u_sync_post(
		.clk(clk),
		.din(sync_frame),
		.dout(sync_out)
	);
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(OUT_DLY)
	) u_valid(
		.clk(clk),
		.din(en_d),
		.dout(valid)
	);
	function automatic signed [MAP_BITS - 1:0] sv2v_cast_80B72_signed;
		input reg signed [MAP_BITS - 1:0] inp;
		sv2v_cast_80B72_signed = inp;
	endfunction
	generate
		if (1) begin : GEN_RAM
			wire [MAP_BITS - 1:0] addr_early;
			wire [MAP_BITS - 1:0] addr;
			wire [W - 1:0] ram_q;
			if (ORDER == 1) begin : GEN_ORDER1
				wire [MAP_BITS - 1:0] k;
				localparam [0:0] sv2v_pd_u_counter_load = 1'b0;
				localparam signed [31:0] sv2v_pd_u_counter_NBITS = MAP_BITS;
				localparam [sv2v_pd_u_counter_NBITS - 1:0] sv2v_pd_u_counter_din = 1'sb0;
				localparam [0:0] sv2v_pd_u_counter_up = 1'b1;
				counter #(
					.COUNTER_TYPE(0),
					.NBITS(MAP_BITS),
					.COUNT_DIR(0),
					.INIT_VAL(0),
					.STEP(1),
					.ENABLE_SYNC_RST(0),
					.ENABLE_ENABLE(1)
				) u_counter(
					.load(sv2v_pd_u_counter_load),
					.din(sv2v_pd_u_counter_din),
					.up(sv2v_pd_u_counter_up),
					.clk(clk),
					.rst(1'b0),
					.enable(en),
					.dout(k)
				);
				pipeline #(
					.BITWIDTH(MAP_BITS),
					.CSP_LATENCY(1)
				) u_k_d(
					.clk(clk),
					.din(k),
					.dout(addr_early)
				);
			end
			else if (ORDER == 2) begin : GEN_ORDER2
				wire [MAP_BITS:0] cnt;
				wire [MAP_BITS - 1:0] k_d;
				wire [MAP_BITS - 1:0] map_k;
				wire sel_d;
				localparam [0:0] sv2v_pd_u_counter_load = 1'b0;
				localparam signed [31:0] sv2v_pd_u_counter_NBITS = MAP_BITS + 1;
				localparam [sv2v_pd_u_counter_NBITS - 1:0] sv2v_pd_u_counter_din = 1'sb0;
				localparam [0:0] sv2v_pd_u_counter_up = 1'b1;
				counter #(
					.COUNTER_TYPE(0),
					.NBITS(MAP_BITS + 1),
					.COUNT_DIR(0),
					.INIT_VAL(0),
					.STEP(1),
					.ENABLE_SYNC_RST(1),
					.ENABLE_ENABLE(1)
				) u_counter(
					.load(sv2v_pd_u_counter_load),
					.din(sv2v_pd_u_counter_din),
					.up(sv2v_pd_u_counter_up),
					.clk(clk),
					.rst(sync),
					.enable(en),
					.dout(cnt)
				);
				localparam reg sv2v_pd_u_map_rst = 1'b0;
				localparam reg sv2v_pd_u_map_en = 1'b1;
				rom #(
					.DATA_WIDTH(MAP_BITS),
					.ADDR_WIDTH(MAP_BITS),
					.INIT_FILE(MAP_INIT_FILE),
					.PLATFORM(PLATFORM)
				) u_map(
					.rst(sv2v_pd_u_map_rst),
					.en(sv2v_pd_u_map_en),
					.clk(clk),
					.addr(cnt[MAP_BITS - 1:0]),
					.dout(map_k)
				);
				pipeline #(
					.BITWIDTH(MAP_BITS),
					.CSP_LATENCY(1)
				) u_k_d(
					.clk(clk),
					.din(cnt[MAP_BITS - 1:0]),
					.dout(k_d)
				);
				pipeline #(
					.BITWIDTH(1),
					.CSP_LATENCY(1)
				) u_sel_d(
					.clk(clk),
					.din(cnt[MAP_BITS]),
					.dout(sel_d)
				);
				assign addr_early = (sel_d ? map_k : k_d);
			end
			else begin : GEN_ORDER_N
				wire [MAP_BITS - 1:0] k;
				wire [MAP_BITS - 1:0] k_d;
				wire [MAP_BITS - 1:0] k_dd;
				wire [MAP_BITS - 1:0] p_cur;
				wire [MAP_BITS - 1:0] map_a;
				wire first;
				wire first_next;
				wire first_d;
				wire en_dd;
				localparam [0:0] sv2v_pd_u_counter_load = 1'b0;
				localparam signed [31:0] sv2v_pd_u_counter_NBITS = MAP_BITS;
				localparam [sv2v_pd_u_counter_NBITS - 1:0] sv2v_pd_u_counter_din = 1'sb0;
				localparam [0:0] sv2v_pd_u_counter_up = 1'b1;
				counter #(
					.COUNTER_TYPE(0),
					.NBITS(MAP_BITS),
					.COUNT_DIR(0),
					.INIT_VAL(0),
					.STEP(1),
					.ENABLE_SYNC_RST(1),
					.ENABLE_ENABLE(1)
				) u_counter(
					.load(sv2v_pd_u_counter_load),
					.din(sv2v_pd_u_counter_din),
					.up(sv2v_pd_u_counter_up),
					.clk(clk),
					.rst(sync),
					.enable(en),
					.dout(k)
				);
				assign first_next = (sync ? 1'b1 : (en && (k == sv2v_cast_80B72_signed(MAP_LEN - 1)) ? 1'b0 : first));
				register #(
					.BITWIDTH(1),
					.USE_RST(0),
					.USE_ENABLE(0),
					.INIT_VAL(1)
				) u_first(
					.clk(clk),
					.rst(1'b0),
					.en(1'b1),
					.d(first_next),
					.q(first)
				);
				pipeline #(
					.BITWIDTH(MAP_BITS),
					.CSP_LATENCY(1)
				) u_k_d(
					.clk(clk),
					.din(k),
					.dout(k_d)
				);
				pipeline #(
					.BITWIDTH(MAP_BITS),
					.CSP_LATENCY(1)
				) u_k_dd(
					.clk(clk),
					.din(k_d),
					.dout(k_dd)
				);
				pipeline #(
					.BITWIDTH(1),
					.CSP_LATENCY(1)
				) u_first_d(
					.clk(clk),
					.din(first),
					.dout(first_d)
				);
				pipeline #(
					.BITWIDTH(1),
					.CSP_LATENCY(2)
				) u_en_dd(
					.clk(clk),
					.din(en),
					.dout(en_dd)
				);
				localparam signed [31:0] sv2v_uu_u_current_map_DATA_WIDTH = MAP_BITS;
				localparam [sv2v_uu_u_current_map_DATA_WIDTH - 1:0] sv2v_uu_u_current_map_ext_din_a_0 = 1'sb0;
				localparam reg sv2v_pd_u_current_map_rsta = 1'b0;
				localparam reg sv2v_pd_u_current_map_rstb = 1'b0;
				localparam reg sv2v_pd_u_current_map_ena = 1'b1;
				localparam reg sv2v_pd_u_current_map_enb = 1'b1;
				dual_port_ram #(
					.DATA_WIDTH(MAP_BITS),
					.ADDR_WIDTH(MAP_BITS),
					.PLATFORM(PLATFORM)
				) u_current_map(
					.rsta(sv2v_pd_u_current_map_rsta),
					.rstb(sv2v_pd_u_current_map_rstb),
					.ena(sv2v_pd_u_current_map_ena),
					.enb(sv2v_pd_u_current_map_enb),
					.clk(clk),
					.we_a(1'b0),
					.addr_a(k),
					.din_a(sv2v_uu_u_current_map_ext_din_a_0),
					.dout_a(p_cur),
					.we_b(en_dd),
					.addr_b(k_dd),
					.din_b(map_a),
					.dout_b()
				);
				assign addr_early = (first_d ? k_d : p_cur);
				localparam reg sv2v_pd_u_map_rst = 1'b0;
				localparam reg sv2v_pd_u_map_en = 1'b1;
				rom #(
					.DATA_WIDTH(MAP_BITS),
					.ADDR_WIDTH(MAP_BITS),
					.INIT_FILE(MAP_INIT_FILE),
					.PLATFORM(PLATFORM)
				) u_map(
					.rst(sv2v_pd_u_map_rst),
					.en(sv2v_pd_u_map_en),
					.clk(clk),
					.addr(addr_early),
					.dout(map_a)
				);
			end
			pipeline #(
				.BITWIDTH(MAP_BITS),
				.CSP_LATENCY(DIN_DLY - 1)
			) u_addr_dly(
				.clk(clk),
				.din(addr_early),
				.dout(addr)
			);
			localparam reg sv2v_pd_u_buf_rst = 1'b0;
			localparam reg sv2v_pd_u_buf_en = 1'b1;
			single_port_ram #(
				.DATA_WIDTH(W),
				.ADDR_WIDTH(MAP_BITS),
				.PLATFORM(PLATFORM)
			) u_buf(
				.rst(sv2v_pd_u_buf_rst),
				.en(sv2v_pd_u_buf_en),
				.clk(clk),
				.we(en_d),
				.addr(addr),
				.din(din_d),
				.dout(ram_q)
			);
			pipeline #(
				.BITWIDTH(W),
				.CSP_LATENCY(OUT_DLY - 1)
			) u_out_dly(
				.clk(clk),
				.din(ram_q),
				.dout(dout_w)
			);
		end
	endgenerate
	initial _sv2v_0 = 0;
endmodule
module square_transposer (
	clk,
	sync,
	din,
	en,
	sync_out,
	dout,
	dvalid
);
	parameter signed [31:0] N_INPUTS = 1;
	parameter signed [31:0] DATA_WIDTH = 8;
	parameter signed [31:0] ASYNC = 0;
	input wire clk;
	input wire sync;
	input wire [((1 << N_INPUTS) * DATA_WIDTH) - 1:0] din;
	input wire en;
	output wire sync_out;
	output wire [((1 << N_INPUTS) * DATA_WIDTH) - 1:0] dout;
	output wire dvalid;
	localparam signed [31:0] N = 1 << N_INPUTS;
	generate
		if (N_INPUTS < 1) begin : genblk1
			initial begin
				$display("Fatal [elaboration] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Reorder/square_transposer.sv:81:23 - square_transposer.genblk1\n msg: ", "square_transposer: N_INPUTS must be >= 1");
				$finish(1);
			end
		end
	endgenerate
	wire [N_INPUTS - 1:0] cnt;
	wire [(N * DATA_WIDTH) - 1:0] bs_in;
	wire [(N * DATA_WIDTH) - 1:0] bs_out;
	wire bs_sync;
	wire bs_dvalid;
	wire en_in = (ASYNC != 0 ? en : 1'b1);
	wire en_out = (ASYNC != 0 ? bs_dvalid : 1'b1);
	localparam [0:0] sv2v_pd_u_counter_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_counter_NBITS = N_INPUTS;
	localparam [sv2v_pd_u_counter_NBITS - 1:0] sv2v_pd_u_counter_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_counter_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(N_INPUTS),
		.COUNT_DIR(1),
		.INIT_VAL(0),
		.STEP(1),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE((ASYNC != 0 ? 1 : 0))
	) u_counter(
		.load(sv2v_pd_u_counter_load),
		.din(sv2v_pd_u_counter_din),
		.up(sv2v_pd_u_counter_up),
		.clk(clk),
		.rst(sync),
		.enable(en_in),
		.dout(cnt)
	);
	genvar _gv_q_1;
	generate
		for (_gv_q_1 = 0; _gv_q_1 < N; _gv_q_1 = _gv_q_1 + 1) begin : GEN_LANE
			localparam q = _gv_q_1;
			delay_srl #(
				.BITWIDTH(DATA_WIDTH),
				.DELAY_LEN(q),
				.USE_ENABLE(1),
				.USE_RST(0)
			) u_df(
				.clk(clk),
				.rst(1'b0),
				.en(en_in),
				.din(din[(((1 << N_INPUTS) - 1) - q) * DATA_WIDTH+:DATA_WIDTH]),
				.dout(bs_in[((N - 1) - ((N - q) % N)) * DATA_WIDTH+:DATA_WIDTH])
			);
			delay_srl #(
				.BITWIDTH(DATA_WIDTH),
				.DELAY_LEN((N - 1) - q),
				.USE_ENABLE(1),
				.USE_RST(0)
			) u_db(
				.clk(clk),
				.rst(1'b0),
				.en(en_out),
				.din(bs_out[((N - 1) - q) * DATA_WIDTH+:DATA_WIDTH]),
				.dout(dout[(((1 << N_INPUTS) - 1) - q) * DATA_WIDTH+:DATA_WIDTH])
			);
		end
	endgenerate
	barrel_switcher #(
		.N_INPUTS(N_INPUTS),
		.DATA_WIDTH(DATA_WIDTH),
		.ASYNC(ASYNC)
	) u_barrel_switcher(
		.clk(clk),
		.sel(cnt),
		.sync_in(sync),
		.din(bs_in),
		.en(en),
		.dout(bs_out),
		.sync_out(bs_sync),
		.dvalid(bs_dvalid)
	);
	delay_srl #(
		.BITWIDTH(1),
		.DELAY_LEN(N - 1),
		.USE_ENABLE(1),
		.USE_RST(0)
	) u_dsync(
		.clk(clk),
		.rst(1'b0),
		.en(en_out),
		.din(bs_sync),
		.dout(sync_out)
	);
	assign dvalid = bs_dvalid;
endmodule
module bitfield_snapshot (
	clk,
	din,
	we,
	trig,
	ctrl,
	bram_data_out,
	status,
	bram_addr,
	bram_data_in,
	bram_we,
	arm_out
);
	parameter signed [31:0] IO_WIDTH = 32;
	parameter signed [31:0] SNAP_STORAGE = 0;
	parameter signed [31:0] SNAP_NSAMPLES = 10;
	parameter signed [31:0] SNAP_DATA_WIDTH = 32;
	parameter signed [31:0] SNAP_OFFSET = 0;
	parameter signed [31:0] SNAP_CIRCAP = 0;
	parameter signed [31:0] SNAP_VALUE = 0;
	parameter signed [31:0] SNAP_EXT_ARM = 0;
	parameter signed [31:0] SNAP_EXT_CIRC = 0;
	parameter signed [31:0] SNAP_PROVIDE_OUTPUTS = 0;
	parameter signed [31:0] SNAP_USE_DSP48 = 1;
	parameter signed [31:0] SNAP_DELAY = 2;
	input wire clk;
	input wire [IO_WIDTH - 1:0] din;
	input wire we;
	input wire trig;
	input wire [31:0] ctrl;
	input wire [SNAP_DATA_WIDTH - 1:0] bram_data_out;
	output wire [31:0] status;
	output wire [SNAP_NSAMPLES - 1:0] bram_addr;
	output wire [SNAP_DATA_WIDTH - 1:0] bram_data_in;
	output wire bram_we;
	output wire arm_out;
	initial if (SNAP_DELAY < 0) begin
		$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Scopes/bitfield_snapshot.sv:188:13 - bitfield_snapshot.<unnamed_block>\n msg: ", $time, "bitfield_snapshot: SNAP_DELAY = %0d must not be negative", SNAP_DELAY);
		$finish(1);
	end
	wire [IO_WIDTH - 1:0] din_d;
	wire we_d;
	wire trig_d;
	pipeline #(
		.BITWIDTH(IO_WIDTH),
		.CSP_LATENCY(SNAP_DELAY)
	) u_io_delay(
		.clk(clk),
		.din(din),
		.dout(din_d)
	);
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(SNAP_DELAY)
	) u_we_delay(
		.clk(clk),
		.din(we),
		.dout(we_d)
	);
	pipeline #(
		.BITWIDTH(1),
		.CSP_LATENCY(SNAP_DELAY)
	) u_trig_delay(
		.clk(clk),
		.din(trig),
		.dout(trig_d)
	);
	snapshot #(
		.STORAGE(SNAP_STORAGE),
		.NSAMPLES(SNAP_NSAMPLES),
		.DATA_WIDTH(SNAP_DATA_WIDTH),
		.OFFSET(SNAP_OFFSET),
		.CIRCAP(SNAP_CIRCAP),
		.VALUE(SNAP_VALUE),
		.EXT_ARM(SNAP_EXT_ARM),
		.EXT_CIRC(SNAP_EXT_CIRC),
		.PROVIDE_OUTPUTS(0),
		.USE_DSP48(SNAP_USE_DSP48),
		.IN_WIDTH(IO_WIDTH)
	) u_ss(
		.clk(clk),
		.din(din_d),
		.we(we_d),
		.trig(trig_d),
		.ctrl(ctrl),
		.bram_data_out(bram_data_out),
		.status(status),
		.bram_addr(bram_addr),
		.bram_data_in(bram_data_in),
		.bram_we(bram_we),
		.arm_out(arm_out)
	);
endmodule
module snapshot (
	clk,
	din,
	we,
	trig,
	ctrl,
	bram_data_out,
	status,
	bram_addr,
	bram_data_in,
	bram_we,
	arm_out
);
	parameter signed [31:0] STORAGE = 0;
	parameter signed [31:0] NSAMPLES = 10;
	parameter signed [31:0] DATA_WIDTH = 32;
	parameter signed [31:0] OFFSET = 0;
	parameter signed [31:0] CIRCAP = 0;
	parameter signed [31:0] VALUE = 0;
	parameter signed [31:0] EXT_ARM = 0;
	parameter signed [31:0] EXT_CIRC = 0;
	parameter signed [31:0] PROVIDE_OUTPUTS = 0;
	parameter signed [31:0] USE_DSP48 = 1;
	parameter signed [31:0] IN_WIDTH = DATA_WIDTH;
	input wire clk;
	input wire [IN_WIDTH - 1:0] din;
	input wire we;
	input wire trig;
	input wire [31:0] ctrl;
	input wire [DATA_WIDTH - 1:0] bram_data_out;
	output wire [31:0] status;
	output wire [NSAMPLES - 1:0] bram_addr;
	output wire [DATA_WIDTH - 1:0] bram_data_in;
	output wire bram_we;
	output wire arm_out;
	localparam signed [31:0] INC = DATA_WIDTH / 8;
	localparam signed [31:0] LINC = $clog2(INC);
	localparam signed [31:0] CBITS = (NSAMPLES + LINC) + 1;
	initial begin
		if (STORAGE != 0) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Scopes/snapshot.sv:185:13 - snapshot.<unnamed_block>.<unnamed_block>\n msg: ", $time, "snapshot: DRAM storage is not implemented (STORAGE = %0d)", STORAGE);
			$finish(1);
		end
		if ((((((OFFSET != 0) || (CIRCAP != 0)) || (VALUE != 0)) || (EXT_ARM != 0)) || (EXT_CIRC != 0)) || (PROVIDE_OUTPUTS != 0)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Scopes/snapshot.sv:187:13 - snapshot.<unnamed_block>.<unnamed_block>\n msg: ", $time, "snapshot: offset / circap / value / ext_arm / ext_circ / provide_outputs are not implemented");
			$finish(1);
		end
		if (((((DATA_WIDTH != 8) && (DATA_WIDTH != 16)) && (DATA_WIDTH != 32)) && (DATA_WIDTH != 64)) && (DATA_WIDTH != 128)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Scopes/snapshot.sv:189:13 - snapshot.<unnamed_block>.<unnamed_block>\n msg: ", $time, "snapshot: DATA_WIDTH = %0d must be 8, 16, 32, 64 or 128", DATA_WIDTH);
			$finish(1);
		end
		if ((NSAMPLES < 1) || ((NSAMPLES + LINC) > 30)) begin
			$display("Fatal [%0t] /home/bgodfrey/LBL/EDM/Backplane/Projects/Pixelated_Absorption_Readout/gateware/mlib_devel/scilab_library/hdl_sources/casper_dsp/rtl/Scopes/snapshot.sv:191:13 - snapshot.<unnamed_block>.<unnamed_block>\n msg: ", $time, "snapshot: NSAMPLES = %0d out of range (NSAMPLES + log2(DATA_WIDTH/8) <= 30 for the 32-bit status)", NSAMPLES);
			$finish(1);
		end
	end
	wire [DATA_WIDTH - 1:0] din_c;
	function automatic [DATA_WIDTH - 1:0] sv2v_cast_DD846;
		input reg [DATA_WIDTH - 1:0] inp;
		sv2v_cast_DD846 = inp;
	endfunction
	assign din_c = sv2v_cast_DD846(din);
	assign arm_out = ctrl[0];
	wire [2:0] src_d;
	wire init;
	wire trig_sel;
	wire we_sel;
	wire not_init;
	wire trig_ok;
	wire armed;
	wire go;
	wire [0:1] trig_in;
	wire [0:1] we_in;
	wire [0:1] and_in;
	localparam [0:0] sv2v_pd_u_src_dly_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_src_dly_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(3)
	) u_src_dly(
		.rst(sv2v_pd_u_src_dly_rst),
		.en(sv2v_pd_u_src_dly_en),
		.clk(clk),
		.din(ctrl[2:0]),
		.dout(src_d)
	);
	edge_detect #(
		.EDGE(0),
		.POLARITY(0)
	) u_init(
		.clk(clk),
		.din(src_d[0]),
		.dout(init)
	);
	assign trig_in = {trig, 1'b1};
	assign we_in = {we, 1'b1};
	localparam reg sv2v_pd_u_mux2_en = 1'b1;
	multiplexer #(
		.NBITS(1),
		.NINPUTS(2),
		.LATENCY(0)
	) u_mux2(
		.en(sv2v_pd_u_mux2_en),
		.clk(clk),
		.din(trig_in),
		.sel(src_d[1]),
		.dout(trig_sel)
	);
	localparam reg sv2v_pd_u_mux1_en = 1'b1;
	multiplexer #(
		.NBITS(1),
		.NINPUTS(2),
		.LATENCY(0)
	) u_mux1(
		.en(sv2v_pd_u_mux1_en),
		.clk(clk),
		.din(we_in),
		.sel(src_d[2]),
		.dout(we_sel)
	);
	localparam reg sv2v_pd_u_inv_en = 1'b1;
	inverter #(
		.NBITS(1),
		.LATENCY(0)
	) u_inv(
		.en(sv2v_pd_u_inv_en),
		.clk(clk),
		.din(init),
		.dout(not_init)
	);
	assign and_in = {trig_sel, not_init};
	localparam reg sv2v_pd_u_trig_ok_en = 1'b1;
	logical #(
		.NBITS(1),
		.NINPUTS(2),
		.LATENCY(0),
		.FUNC(0)
	) u_trig_ok(
		.en(sv2v_pd_u_trig_ok_en),
		.clk(clk),
		.din(and_in),
		.dout(trig_ok)
	);
	register #(
		.BITWIDTH(1),
		.USE_RST(1),
		.USE_ENABLE(1),
		.INIT_VAL(0)
	) u_armed(
		.clk(clk),
		.rst(trig_ok),
		.en(init),
		.d(1'b1),
		.q(armed)
	);
	register #(
		.BITWIDTH(1),
		.USE_RST(1),
		.USE_ENABLE(1),
		.INIT_VAL(0)
	) u_go(
		.clk(clk),
		.rst(init),
		.en(armed),
		.d(trig_sel),
		.q(go)
	);
	wire init_d1;
	wire init_d2;
	wire cont_d;
	wire we_go;
	wire wrap_bit;
	wire wrap_edge;
	wire not_wrap;
	wire cont_or;
	wire running;
	wire write;
	wire running_d;
	wire not_running_d;
	wire [CBITS - 1:0] count;
	wire [(NSAMPLES + LINC) - 1:0] byte_cnt_d;
	wire [DATA_WIDTH - 1:0] din_d;
	wire [0:1] wg_in;
	wire [0:1] or_in;
	wire [0:2] wr_in;
	localparam [0:0] sv2v_pd_u_delay4_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_delay4_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(1)
	) u_delay4(
		.rst(sv2v_pd_u_delay4_rst),
		.en(sv2v_pd_u_delay4_en),
		.clk(clk),
		.din(init),
		.dout(init_d1)
	);
	localparam [0:0] sv2v_pd_u_delay_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_delay_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(1)
	) u_delay(
		.rst(sv2v_pd_u_delay_rst),
		.en(sv2v_pd_u_delay_en),
		.clk(clk),
		.din(init_d1),
		.dout(init_d2)
	);
	localparam [0:0] sv2v_pd_u_delay3_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_delay3_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(1)
	) u_delay3(
		.rst(sv2v_pd_u_delay3_rst),
		.en(sv2v_pd_u_delay3_en),
		.clk(clk),
		.din(1'b0),
		.dout(cont_d)
	);
	assign wg_in = {we_sel, go};
	localparam reg sv2v_pd_u_logical1_en = 1'b1;
	logical #(
		.NBITS(1),
		.NINPUTS(2),
		.LATENCY(1),
		.FUNC(0)
	) u_logical1(
		.en(sv2v_pd_u_logical1_en),
		.clk(clk),
		.din(wg_in),
		.dout(we_go)
	);
	localparam [0:0] sv2v_pd_u_add_gen_load = 1'b0;
	localparam signed [31:0] sv2v_pd_u_add_gen_NBITS = CBITS;
	localparam [sv2v_pd_u_add_gen_NBITS - 1:0] sv2v_pd_u_add_gen_din = 1'sb0;
	localparam [0:0] sv2v_pd_u_add_gen_up = 1'b1;
	counter #(
		.COUNTER_TYPE(0),
		.NBITS(CBITS),
		.COUNT_DIR(0),
		.INIT_VAL(0),
		.STEP(INC),
		.ENABLE_SYNC_RST(1),
		.ENABLE_ENABLE(1)
	) u_add_gen(
		.load(sv2v_pd_u_add_gen_load),
		.din(sv2v_pd_u_add_gen_din),
		.up(sv2v_pd_u_add_gen_up),
		.clk(clk),
		.rst(init_d1),
		.enable(write),
		.dout(count)
	);
	slice #(
		.NBITS(CBITS),
		.START_BIT(NSAMPLES + LINC),
		.WIDTH(1)
	) u_slice3(
		.din(count),
		.dout(wrap_bit)
	);
	edge_detect #(
		.EDGE(2),
		.POLARITY(0)
	) u_wrap_edge(
		.clk(clk),
		.din(wrap_bit),
		.dout(wrap_edge)
	);
	localparam reg sv2v_pd_u_inv1_en = 1'b1;
	inverter #(
		.NBITS(1),
		.LATENCY(0)
	) u_inv1(
		.en(sv2v_pd_u_inv1_en),
		.clk(clk),
		.din(wrap_edge),
		.dout(not_wrap)
	);
	assign or_in = {cont_d, not_wrap};
	localparam reg sv2v_pd_u_logical4_en = 1'b1;
	logical #(
		.NBITS(1),
		.NINPUTS(2),
		.LATENCY(0),
		.FUNC(2)
	) u_logical4(
		.en(sv2v_pd_u_logical4_en),
		.clk(clk),
		.din(or_in),
		.dout(cont_or)
	);
	register #(
		.BITWIDTH(1),
		.USE_RST(1),
		.USE_ENABLE(1),
		.INIT_VAL(1)
	) u_running(
		.clk(clk),
		.rst(init_d2),
		.en(wrap_edge),
		.d(cont_d),
		.q(running)
	);
	assign wr_in = {running, cont_or, we_go};
	localparam reg sv2v_pd_u_logical6_en = 1'b1;
	logical #(
		.NBITS(1),
		.NINPUTS(3),
		.LATENCY(0),
		.FUNC(0)
	) u_logical6(
		.en(sv2v_pd_u_logical6_en),
		.clk(clk),
		.din(wr_in),
		.dout(write)
	);
	localparam [0:0] sv2v_pd_u_delay6_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_delay6_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(DATA_WIDTH)
	) u_delay6(
		.rst(sv2v_pd_u_delay6_rst),
		.en(sv2v_pd_u_delay6_en),
		.clk(clk),
		.din(din_c),
		.dout(din_d)
	);
	localparam [0:0] sv2v_pd_u_delay1_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_delay1_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(NSAMPLES + LINC)
	) u_delay1(
		.rst(sv2v_pd_u_delay1_rst),
		.en(sv2v_pd_u_delay1_en),
		.clk(clk),
		.din(count[(NSAMPLES + LINC) - 1:0]),
		.dout(byte_cnt_d)
	);
	localparam [0:0] sv2v_pd_u_shift_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_shift_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(1)
	) u_shift(
		.rst(sv2v_pd_u_shift_rst),
		.en(sv2v_pd_u_shift_en),
		.clk(clk),
		.din(running),
		.dout(running_d)
	);
	localparam reg sv2v_pd_u_inverter_en = 1'b1;
	inverter #(
		.NBITS(1),
		.LATENCY(1)
	) u_inverter(
		.en(sv2v_pd_u_inverter_en),
		.clk(clk),
		.din(running),
		.dout(not_running_d)
	);
	assign status = {running_d, {(30 - NSAMPLES) - LINC {1'b0}}, not_running_d, byte_cnt_d};
	localparam [0:0] sv2v_pd_u_add_del_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_add_del_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(NSAMPLES)
	) u_add_del(
		.rst(sv2v_pd_u_add_del_rst),
		.en(sv2v_pd_u_add_del_en),
		.clk(clk),
		.din(count[LINC+:NSAMPLES]),
		.dout(bram_addr)
	);
	localparam [0:0] sv2v_pd_u_dat_del_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_dat_del_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(DATA_WIDTH)
	) u_dat_del(
		.rst(sv2v_pd_u_dat_del_rst),
		.en(sv2v_pd_u_dat_del_en),
		.clk(clk),
		.din(din_d),
		.dout(bram_data_in)
	);
	localparam [0:0] sv2v_pd_u_we_del_rst = 1'b0;
	localparam [0:0] sv2v_pd_u_we_del_en = 1'b1;
	delay #(
		.LATENCY(1),
		.BITWIDTH(1)
	) u_we_del(
		.rst(sv2v_pd_u_we_del_rst),
		.en(sv2v_pd_u_we_del_en),
		.clk(clk),
		.din(write),
		.dout(bram_we)
	);
endmodule
module simple_adder (
	rst,
	clk,
	a,
	b,
	sum
);
	input wire rst;
	input wire clk;
	input wire [7:0] a;
	input wire [7:0] b;
	output reg [8:0] sum = 0;
	always @(posedge clk)
		if (rst == 1)
			sum <= 0;
		else
			sum <= a + b;
endmodule
