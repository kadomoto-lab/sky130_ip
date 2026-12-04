`timescale 1ns/1ps
// tb_dig_crc_stress: dig_crc against independent reference models (verifier vrf-cdc).
// Eight parameter sets: the three header presets plus CRC-16/ARC, CRC-16/XMODEM, CRC-32C,
// CRC-8/MAXIM and CRC-5/USB (WIDTH < 8), and two mixed-reflection sets (REFIN != REFOUT,
// CRC-12/UMTS and CRC-16/KERMIT-like). Checks:
//   - the catalogue check value (CRC of "123456789") for every catalogued set
//   - random messages (length 0..40) with random din_valid gaps, compared every cycle with a
//     reference: reflected sets use the right-shifting (LSB-first) table-free algorithm with the
//     reflected polynomial, non-reflected sets the MSB-first byte-XOR algorithm, mixed sets a
//     bit-serial model; the DUT's crc must equal the model of the bytes accepted so far.
//   - init has priority over din_valid; init in the middle of a message restarts it.
module tb_dig_crc_stress;
  localparam int NC = 10;
  // WIDTH, POLY, INIT, REFIN, REFOUT, XOROUT, CHECK (0 = no catalogued check)
  localparam int          CW  [NC] = '{8, 16, 32, 16, 16, 32, 8, 5, 12, 16};
  localparam logic [31:0] CP  [NC] = '{32'h07, 32'h1021, 32'h04C11DB7, 32'h8005, 32'h1021, 32'h1EDC6F41, 32'h31, 32'h05, 32'h80F, 32'h1021};
  localparam logic [31:0] CI  [NC] = '{32'h0, 32'hFFFF, 32'hFFFFFFFF, 32'h0, 32'h0, 32'hFFFFFFFF, 32'h0, 32'h1F, 32'h0, 32'h0};
  localparam bit          CRI [NC] = '{0, 0, 1, 1, 0, 1, 1, 1, 0, 1};
  localparam bit          CRO [NC] = '{0, 0, 1, 1, 0, 1, 1, 1, 1, 0};
  localparam logic [31:0] CX  [NC] = '{32'h0, 32'h0, 32'hFFFFFFFF, 32'h0, 32'h0, 32'hFFFFFFFF, 32'h0, 32'h1F, 32'h0, 32'h0};
  localparam logic [31:0] CK  [NC] = '{32'hF4, 32'h29B1, 32'hCBF43926, 32'hBB3D, 32'h31C3, 32'hE3069283, 32'hA1, 32'h19, 32'hDAF, 32'h0};
  localparam bit          HASK[NC] = '{1, 1, 1, 1, 1, 1, 1, 1, 1, 0};

  logic clk = 0, rst_n = 0;
  always #5 clk = ~clk;
  logic init = 0, din_valid = 0;
  logic [7:0] din = 0;
  int errors = 0;

  function automatic logic [31:0] refl(input logic [31:0] v, input int w);
    logic [31:0] r = 0;
    for (int i = 0; i < w; i++) r[i] = v[w-1-i];
    return r;
  endfunction

  // model state is kept in the algorithm's own form; crc_out converts it
  function automatic logic [31:0] upd(input int k, input logic [31:0] reg_in, input logic [7:0] b);
    logic [31:0] r, mask, top;
    int w;
    w = CW[k];
    mask = (w == 32) ? 32'hFFFFFFFF : ((32'h1 << w) - 1);
    r = reg_in;
    if (CRI[k] && CRO[k]) begin
      // reflected register, right shift
      r = r ^ {24'h0, b};
      for (int i = 0; i < 8; i++) r = r[0] ? ((r >> 1) ^ refl(CP[k], w)) : (r >> 1);
    end else if (!CRI[k] && !CRO[k] && w >= 8) begin
      top = 32'h1 << (w - 1);
      r = r ^ ({24'h0, b} << (w - 8));
      for (int i = 0; i < 8; i++) r = ((r & top) != 0) ? (((r << 1) ^ CP[k]) & mask) : ((r << 1) & mask);
    end else begin
      // bit serial, normal register; data bits in transmit order
      for (int i = 0; i < 8; i++) begin
        logic bit_in;
        logic fbk;
        bit_in = CRI[k] ? b[i] : b[7-i];
        fbk = r[w-1] ^ bit_in;
        r = (r << 1) & mask;
        if (fbk) r = r ^ CP[k];
      end
    end
    return r & mask;
  endfunction
  function automatic logic [31:0] m_init(input int k);
    return (CRI[k] && CRO[k]) ? refl(CI[k], CW[k]) : CI[k];
  endfunction
  function automatic logic [31:0] m_out(input int k, input logic [31:0] r);
    logic [31:0] o;
    if (CRI[k] && CRO[k]) o = r;                       // already reflected
    else if (CRO[k])      o = refl(r, CW[k]);
    else                  o = r;
    return o ^ CX[k];
  endfunction

  logic [31:0] crc_dut [NC];
  logic [31:0] mstate  [NC];
  int nchk = 0;

  for (genvar g = 0; g < NC; g++) begin : g_dut
    logic [CW[g]-1:0] crc;
    dig_crc #(.WIDTH(CW[g]), .POLY(CP[g]), .INIT(CI[g]), .REFIN(CRI[g]), .REFOUT(CRO[g]), .XOROUT(CX[g]))
      dut (.clk, .rst_n, .init, .din_valid, .din, .crc);
    assign crc_dut[g] = 32'(crc);
  end

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      for (int k = 0; k < NC; k++) mstate[k] = m_init(k);
    end else begin
      for (int k = 0; k < NC; k++) begin
        if (crc_dut[k] !== m_out(k, mstate[k])) begin
          $error("set %0d (W%0d P%h): crc %h exp %h", k, CW[k], CP[k], crc_dut[k], m_out(k, mstate[k])); errors++;
        end
        if (init) mstate[k] = m_init(k);
        else if (din_valid) mstate[k] = upd(k, mstate[k], din);
      end
      nchk++;
    end
  end

  task automatic send(input logic [7:0] b);
    @(negedge clk); din = b; din_valid = 1; init = 0;
    @(negedge clk); din_valid = 0; din = 8'($urandom);
  endtask
  task automatic do_init();
    @(negedge clk); init = 1; din_valid = $urandom_range(0, 1); din = 8'($urandom);
    @(negedge clk); init = 0; din_valid = 0;
  endtask

  string chk = "123456789";

  initial begin
    $dumpfile("wave.vcd"); $dumpvars(0, tb_dig_crc_stress);
    #22 rst_n = 1;
    // catalogue check values (model and DUT)
    do_init();
    for (int i = 0; i < 9; i++) send(chk[i]);
    @(negedge clk);
    for (int k = 0; k < NC; k++) if (HASK[k]) begin
      if (crc_dut[k] !== CK[k]) begin $error("set %0d check value %h exp %h", k, crc_dut[k], CK[k]); errors++; end
      if (m_out(k, mstate[k]) !== CK[k]) begin $error("model %0d check value %h exp %h (tb bug)", k, m_out(k, mstate[k]), CK[k]); errors++; end
    end
    // back-to-back check string (din_valid held high), init priority
    @(negedge clk); init = 1; din_valid = 1; din = 8'hA5;
    for (int i = 0; i < 9; i++) begin @(negedge clk); init = 0; din_valid = 1; din = chk[i]; end
    @(negedge clk); din_valid = 0;
    @(negedge clk);
    for (int k = 0; k < NC; k++) if (HASK[k] && crc_dut[k] !== CK[k]) begin
      $error("set %0d back-to-back check value %h exp %h", k, crc_dut[k], CK[k]); errors++;
    end
    // random messages, random gaps, occasional init mid-message
    repeat (400) begin
      int len;
      do_init();
      len = $urandom_range(0, 40);
      for (int i = 0; i < len; i++) begin
        @(negedge clk);
        din = 8'($urandom); din_valid = ($urandom_range(0, 3) != 0); init = ($urandom_range(0, 150) == 0);
      end
      @(negedge clk); din_valid = 0; init = 0;
      @(negedge clk);
    end
    // all-zero and all-one bytes
    do_init(); repeat (64) send(8'h00);
    do_init(); repeat (64) send(8'hFF);
    @(negedge clk);
    if (errors == 0) $display("PASS tb_dig_crc_stress (%0d parameter sets, %0d cycles compared)", NC, nchk);
    else $display("FAIL tb_dig_crc_stress: %0d errors", errors);
    $finish;
  end
endmodule
