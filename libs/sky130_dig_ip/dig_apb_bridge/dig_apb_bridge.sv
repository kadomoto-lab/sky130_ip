`timescale 1ns/1ps
// dig_apb_bridge: valid/ready memory bus slave -> APB3 master with an address
// decoder for up to NSLV (<= 8) APB slaves in 4 KiB windows.
//
// Memory bus (same format as dig_cpu_rv32i):
//   The master raises req with we / addr / wdata / be stable and holds them
//   until ready = 1. ready is a one-cycle pulse; the transfer completes at the
//   rising edge where req & ready, read data is valid on rdata in that cycle.
//   The master must drop req (or present the next request) after that edge.
// Decoding: slave i is selected when addr[31:15] == BASE[31:15] and
//   addr[14:12] == i (i < NSLV): slave i occupies BASE + i * 0x1000.
//   paddr = addr[11:0] (word aligned: paddr[1:0] = 0). Any other address
//   completes after one cycle with rdata = 0 and err = 1 (no APB cycle).
// APB: SETUP (psel, penable = 0) then ACCESS (penable = 1) until pready of
//   the selected slave; prdata / pslverr come from the selected slave.
//   err = pslverr for that transfer, sampled in the last ACCESS cycle (err
//   is only ever high together with ready). A transfer takes >= 3 clk cycles
//   (request seen, SETUP, ACCESS). APB3 has no byte strobes: pstrb carries be
//   (APB4-style, optional) and pwdata the bus wdata; slaves without pstrb see
//   a full-word write, so use 32-bit accesses for APB3 peripherals.
module dig_apb_bridge #(
  parameter int          NSLV = 8,
  parameter logic [31:0] BASE = 32'h4000_0000
) (
  input  logic                 clk,
  input  logic                 rst_n,
  // memory bus slave
  input  logic                 req,
  input  logic                 we,
  input  logic [31:0]          addr,
  input  logic [31:0]          wdata,
  input  logic [3:0]           be,
  output logic [31:0]          rdata,
  output logic                 ready,
  output logic                 err,
  // APB3 master
  output logic [NSLV-1:0]      psel,
  output logic                 penable,
  output logic                 pwrite,
  output logic [11:0]          paddr,
  output logic [31:0]          pwdata,
  output logic [3:0]           pstrb,
  input  logic [NSLV*32-1:0]   prdata,
  input  logic [NSLV-1:0]      pready,
  input  logic [NSLV-1:0]      pslverr
);
  typedef enum logic [1:0] {S_IDLE, S_SETUP, S_ACCESS, S_ERR} state_t;
  state_t     state;
  logic [2:0] idx;
  logic       hit;
  logic       unused;
  assign unused = ^{addr[1:0]};

  assign hit = (addr[31:15] == BASE[31:15]) && (32'(addr[14:12]) < 32'(NSLV));

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      state  <= S_IDLE;
      idx    <= '0;
      pwrite <= 1'b0;
      paddr  <= '0;
      pwdata <= '0;
      pstrb  <= '0;
    end else begin
      case (state)
        S_IDLE: if (req) begin
          idx    <= addr[14:12];
          pwrite <= we;
          paddr  <= {addr[11:2], 2'b00};
          pwdata <= wdata;
          pstrb  <= we ? be : 4'h0;
          state  <= hit ? S_SETUP : S_ERR;
        end
        S_SETUP:  state <= S_ACCESS;
        S_ACCESS: if (pready[idx]) state <= S_IDLE;
        default:  state <= S_IDLE;    // S_ERR: error response given this cycle
      endcase
    end
  end

  always_comb begin
    psel = '0;
    if (state == S_SETUP || state == S_ACCESS) psel[idx] = 1'b1;
  end
  assign penable = (state == S_ACCESS);
  assign ready   = (state == S_ERR) || ((state == S_ACCESS) && pready[idx]);
  assign rdata   = (state == S_ACCESS) ? prdata[32*idx +: 32] : 32'h0;
  assign err     = (state == S_ERR) || ((state == S_ACCESS) && pready[idx] && pslverr[idx]);
endmodule
