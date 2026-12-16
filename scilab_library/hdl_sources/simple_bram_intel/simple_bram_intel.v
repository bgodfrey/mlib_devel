// Write-pointer front end for a processor-readable RAM.
//
// The RAM itself lives in the AXI4-Lite slave the toolflow generates for this block (xml2vhdl, Intel
// template asym_bram_tdp_intel): the processor reads it through the slave, and this module drives the
// slave's other port. Every cycle with wr_en high stores wr_data at an auto-incrementing address
// (circular, 2^ADDR_WIDTH words), so the RAM always holds the most recent 2^ADDR_WIDTH samples.
module simple_bram_intel #(
    parameter DATA_WIDTH = 32,
    parameter ADDR_WIDTH = 10
)(
    input                       wr_clk,
    input                       wr_rst,
    input                       wr_en,
    input  [DATA_WIDTH-1:0]     wr_data,

    output reg [ADDR_WIDTH-1:0] ram_addr,
    output reg [DATA_WIDTH-1:0] ram_data,
    output reg                  ram_we
);

    reg [ADDR_WIDTH-1:0] wr_ptr;

    always @(posedge wr_clk) begin
        if (wr_rst) begin
            wr_ptr   <= {ADDR_WIDTH{1'b0}};
            ram_addr <= {ADDR_WIDTH{1'b0}};
            ram_data <= {DATA_WIDTH{1'b0}};
            ram_we   <= 1'b0;
        end else begin
            ram_we   <= wr_en;
            ram_addr <= wr_ptr;
            ram_data <= wr_data;
            if (wr_en)
                wr_ptr <= wr_ptr + 1'b1;
        end
    end

endmodule
