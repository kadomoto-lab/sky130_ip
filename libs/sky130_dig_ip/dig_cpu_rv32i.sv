`timescale 1ns/1ps
// dig_cpu_rv32i: small multi-cycle RV32I core with one unified memory port.
//
// ISA: full RV32I (all integer instructions, byte / half / word loads and
// stores, FENCE / FENCE.I as no-ops), plus a minimal machine mode:
//   CSRRW/S/C(I) on mstatus (MIE bit 3, MPIE bit 7; MPP reads 11), misa (RO),
//   mie (MEIE bit 11), mtvec (direct mode, bits [1:0] ignored), mscratch,
//   mepc, mcause, mtval, mip (MEIP bit 11 = irq, RO), mhartid (RO 0).
//   Other CSR numbers read 0 and ignore writes.
//   ECALL (mcause 11), EBREAK (3), illegal instruction (2, mtval = instr),
//   misaligned load (4) / store (6) / jump or branch target (0) (mtval = addr)
//   trap to mtvec with mepc = the faulting instruction. MRET returns to mepc
//   and restores MIE from MPIE. WFI is a no-op.
//   Interrupt: irq (level, machine external interrupt) is taken between
//   instructions when mstatus.MIE = 1 and mie.MEIE = 1. It is checked in EXEC
//   before the fetched instruction executes, with the CSR state left by the
//   previous instruction (so a csrw/csrc mstatus/mie or an MRET takes effect
//   for the very next instruction): that instruction is discarded, mepc = its
//   address, mcause = 0x8000000B, mtval = 0.
//
// Timing (one state per clk; W = wait cycles of the memory):
//   FETCH (1 + W) -> EXEC (1) [-> MEM (1 + W) -> 1 idle cycle, loads / stores]
//   ALU / branch / jump: 2 + W cycles, load / store: 4 + 2W cycles.
//
// Memory bus (valid / ready):
//   mem_req = 1 with mem_we / mem_addr / mem_wdata / mem_be stable until
//   mem_ready = 1. The transfer completes at the rising edge where
//   mem_req & mem_ready; read data is taken from mem_rdata in that cycle.
//   mem_ready may be high in the same cycle as mem_req (zero wait states) or
//   any number of cycles later. In the cycle after a completed transfer
//   mem_req is low (no back-to-back requests).
//   mem_addr is word aligned (mem_addr[1:0] = 0); mem_be selects the byte
//   lanes (fetch and reads: 1111 for words, the addressed lanes for byte / half
//   loads; stores: the written lanes, with the data replicated on all lanes:
//   sb -> {4{byte}}, sh -> {2{half}}).
module dig_cpu_rv32i #(
  parameter logic [31:0] RESET_ADDR = 32'h0000_0000
) (
  input  logic        clk,
  input  logic        rst_n,
  output logic        mem_req,
  output logic        mem_we,
  output logic [31:0] mem_addr,
  output logic [31:0] mem_wdata,
  output logic [3:0]  mem_be,
  input  logic [31:0] mem_rdata,
  input  logic        mem_ready,
  input  logic        irq
);
  typedef enum logic [1:0] {S_FETCH, S_EXEC, S_MEM} state_t;
  state_t state;
  logic   gap;     // idle bus cycle after a MEM transfer (no back-to-back req)

  logic [31:0] pc, ir;
  logic [31:0] regs [1:31];

  // CSRs
  logic        st_mie, st_mpie, mie_meie;
  logic [31:0] mtvec, mscratch, mepc, mcause, mtval;

  // memory-phase registers
  logic [31:0] maddr_q, mwdata_q;
  logic [3:0]  mbe_q;
  logic        mwe_q;
  logic [1:0]  moff_q;

  // ---------------------------------------------------------------- decode
  logic [6:0]  opcode, f7;
  logic [4:0]  rd, rs1, rs2;
  logic [2:0]  f3;
  logic [31:0] imm_i, imm_s, imm_b, imm_u, imm_j, rv1, rv2;
  assign opcode = ir[6:0];
  assign rd     = ir[11:7];
  assign f3     = ir[14:12];
  assign rs1    = ir[19:15];
  assign rs2    = ir[24:20];
  assign f7     = ir[31:25];
  assign imm_i  = {{20{ir[31]}}, ir[31:20]};
  assign imm_s  = {{20{ir[31]}}, ir[31:25], ir[11:7]};
  assign imm_b  = {{19{ir[31]}}, ir[31], ir[7], ir[30:25], ir[11:8], 1'b0};
  assign imm_u  = {ir[31:12], 12'h000};
  assign imm_j  = {{11{ir[31]}}, ir[31], ir[19:12], ir[20], ir[30:21], 1'b0};
  assign rv1    = (rs1 == 5'd0) ? 32'h0 : regs[rs1];
  assign rv2    = (rs2 == 5'd0) ? 32'h0 : regs[rs2];

  localparam logic [6:0] OP_LUI = 7'b0110111, OP_AUIPC = 7'b0010111, OP_JAL = 7'b1101111,
                         OP_JALR = 7'b1100111, OP_BRANCH = 7'b1100011, OP_LOAD = 7'b0000011,
                         OP_STORE = 7'b0100011, OP_IMM = 7'b0010011, OP_REG = 7'b0110011,
                         OP_FENCE = 7'b0001111, OP_SYSTEM = 7'b1110011;

  // ---------------------------------------------------------------- ALU
  logic [31:0] alu_b, alu_y;
  logic        is_sub_sra;
  logic [4:0]  shamt;
  assign alu_b      = (opcode == OP_REG) ? rv2 : imm_i;
  assign shamt      = alu_b[4:0];
  assign is_sub_sra = f7[5] && ((opcode == OP_REG) || (f3 == 3'b101));
  always_comb begin
    case (f3)
      3'b000:  alu_y = (is_sub_sra && opcode == OP_REG) ? rv1 - alu_b : rv1 + alu_b;
      3'b001:  alu_y = rv1 << shamt;
      3'b010:  alu_y = {31'h0, $signed(rv1) < $signed(alu_b)};
      3'b011:  alu_y = {31'h0, rv1 < alu_b};
      3'b100:  alu_y = rv1 ^ alu_b;
      3'b101:  alu_y = is_sub_sra ? 32'($signed(rv1) >>> shamt) : rv1 >> shamt;
      3'b110:  alu_y = rv1 | alu_b;
      default: alu_y = rv1 & alu_b;
    endcase
  end

  // ---------------------------------------------------------------- branch
  logic br_take;
  always_comb begin
    case (f3)
      3'b000:  br_take = (rv1 == rv2);
      3'b001:  br_take = (rv1 != rv2);
      3'b100:  br_take = ($signed(rv1) < $signed(rv2));
      3'b101:  br_take = ($signed(rv1) >= $signed(rv2));
      3'b110:  br_take = (rv1 < rv2);
      default: br_take = (rv1 >= rv2);
    endcase
  end

  // ---------------------------------------------------------------- CSR read
  logic [11:0] csr_addr;
  logic [31:0] csr_rv, csr_src, csr_new;
  logic        csr_wr;
  assign csr_addr = ir[31:20];
  always_comb begin
    case (csr_addr)
      12'h300: csr_rv = {19'h0, 2'b11, 3'h0, st_mpie, 3'h0, st_mie, 3'h0};
      12'h301: csr_rv = 32'h4000_0100;                 // RV32I
      12'h304: csr_rv = {20'h0, mie_meie, 11'h0};
      12'h305: csr_rv = mtvec;
      12'h340: csr_rv = mscratch;
      12'h341: csr_rv = mepc;
      12'h342: csr_rv = mcause;
      12'h343: csr_rv = mtval;
      12'h344: csr_rv = {20'h0, irq, 11'h0};
      default: csr_rv = 32'h0;
    endcase
  end
  assign csr_src = f3[2] ? {27'h0, rs1} : rv1;
  always_comb begin
    case (f3[1:0])
      2'b01:   csr_new = csr_src;
      2'b10:   csr_new = csr_rv | csr_src;
      default: csr_new = csr_rv & ~csr_src;
    endcase
  end
  assign csr_wr = (f3[1:0] == 2'b01) || (rs1 != 5'd0);

  // ---------------------------------------------------------------- execute
  // Combinational result of the EXEC state.
  logic [31:0] ex_next_pc, ex_wdata, ex_maddr, ex_target, ex_mwdata;
  logic [3:0]  ex_mbe;
  logic        ex_wen, ex_mem, ex_mwe, ex_exc, ex_mret;
  logic [3:0]  ex_cause;
  logic [31:0] ex_tval;
  logic [31:0] pc4;
  assign pc4 = pc + 32'd4;

  always_comb begin
    ex_next_pc = pc4;
    ex_wdata   = alu_y;
    ex_wen     = 1'b0;
    ex_mem     = 1'b0;
    ex_mwe     = 1'b0;
    ex_maddr   = rv1 + imm_i;
    ex_mwdata  = rv2;
    ex_mbe     = 4'hF;
    ex_exc     = 1'b0;
    ex_cause   = 4'd2;
    ex_tval    = ir;
    ex_mret    = 1'b0;
    ex_target  = pc + imm_b;
    case (opcode)
      OP_LUI:   begin ex_wen = 1'b1; ex_wdata = imm_u; end
      OP_AUIPC: begin ex_wen = 1'b1; ex_wdata = pc + imm_u; end
      OP_JAL: begin
        ex_target = pc + imm_j;
        if (ex_target[1]) begin ex_exc = 1'b1; ex_cause = 4'd0; ex_tval = ex_target; end
        else begin ex_wen = 1'b1; ex_wdata = pc4; ex_next_pc = ex_target; end
      end
      OP_JALR: begin
        ex_target = (rv1 + imm_i) & ~32'd1;
        if (f3 != 3'b000) ex_exc = 1'b1;
        else if (ex_target[1]) begin ex_exc = 1'b1; ex_cause = 4'd0; ex_tval = ex_target; end
        else begin ex_wen = 1'b1; ex_wdata = pc4; ex_next_pc = ex_target; end
      end
      OP_BRANCH: begin
        if (f3[2:1] == 2'b01) ex_exc = 1'b1;
        else if (br_take) begin
          if (ex_target[1]) begin ex_exc = 1'b1; ex_cause = 4'd0; ex_tval = ex_target; end
          else ex_next_pc = ex_target;
        end
      end
      OP_LOAD: begin
        case (f3)
          3'b000, 3'b100: ex_mbe = 4'b0001 << ex_maddr[1:0];
          3'b001, 3'b101: ex_mbe = ex_maddr[1] ? 4'b1100 : 4'b0011;
          default:        ex_mbe = 4'b1111;
        endcase
        if (f3 == 3'b011 || f3 == 3'b110 || f3 == 3'b111) ex_exc = 1'b1;
        else if ((f3[1:0] == 2'b01 && ex_maddr[0]) || (f3 == 3'b010 && ex_maddr[1:0] != 2'b00)) begin
          ex_exc = 1'b1; ex_cause = 4'd4; ex_tval = ex_maddr;
        end else ex_mem = 1'b1;
      end
      OP_STORE: begin
        ex_maddr = rv1 + imm_s;
        ex_mwe   = 1'b1;
        case (f3)
          3'b000:  begin ex_mbe = 4'b0001 << ex_maddr[1:0]; ex_mwdata = {4{rv2[7:0]}}; end
          3'b001:  begin ex_mbe = ex_maddr[1] ? 4'b1100 : 4'b0011; ex_mwdata = {2{rv2[15:0]}}; end
          default: begin ex_mbe = 4'b1111; ex_mwdata = rv2; end
        endcase
        if (f3[2] || f3 == 3'b011) ex_exc = 1'b1;
        else if ((f3 == 3'b001 && ex_maddr[0]) || (f3 == 3'b010 && ex_maddr[1:0] != 2'b00)) begin
          ex_exc = 1'b1; ex_cause = 4'd6; ex_tval = ex_maddr;
        end else ex_mem = 1'b1;
      end
      OP_IMM: begin
        if (f3 == 3'b001 && f7 != 7'b0000000) ex_exc = 1'b1;
        else if (f3 == 3'b101 && (f7 & 7'b1011111) != 7'b0000000) ex_exc = 1'b1;
        else ex_wen = 1'b1;
      end
      OP_REG: begin
        if (f7 == 7'b0000000 || (f7 == 7'b0100000 && (f3 == 3'b000 || f3 == 3'b101))) ex_wen = 1'b1;
        else ex_exc = 1'b1;
      end
      OP_FENCE: begin
        if (f3[2:1] != 2'b00) ex_exc = 1'b1;           // FENCE / FENCE.I: no-op
      end
      OP_SYSTEM: begin
        if (f3 == 3'b000) begin
          if (ir[31:7] == 25'h0) begin ex_exc = 1'b1; ex_cause = 4'd11; ex_tval = 32'h0; end        // ECALL
          else if (ir[31:7] == 25'h2000) begin ex_exc = 1'b1; ex_cause = 4'd3; ex_tval = pc; end // EBREAK
          else if (ir[31:7] == 25'h604000) begin ex_mret = 1'b1; ex_next_pc = mepc; end           // MRET
          else if (ir[31:7] == 25'h20A000) begin end                                               // WFI: no-op
          else ex_exc = 1'b1;
        end else if (f3 == 3'b100) begin
          ex_exc = 1'b1;
        end else begin
          ex_wen = 1'b1; ex_wdata = csr_rv;                                                        // CSR ops
        end
      end
      default: ex_exc = 1'b1;
    endcase
  end

  // ---------------------------------------------------------------- load data
  logic [31:0] ld_sh, ld_data;
  assign ld_sh = mem_rdata >> {moff_q, 3'b000};
  always_comb begin
    case (f3)
      3'b000:  ld_data = {{24{ld_sh[7]}}, ld_sh[7:0]};
      3'b001:  ld_data = {{16{ld_sh[15]}}, ld_sh[15:0]};
      3'b100:  ld_data = {24'h0, ld_sh[7:0]};
      3'b101:  ld_data = {16'h0, ld_sh[15:0]};
      default: ld_data = mem_rdata;
    endcase
  end

  // ---------------------------------------------------------------- control
  logic        irq_take;
  logic        rf_we;
  logic [31:0] rf_wdata;
  assign irq_take = irq && st_mie && mie_meie;

  always_comb begin
    rf_we    = 1'b0;
    rf_wdata = ex_wdata;
    if (state == S_EXEC && ex_wen && !ex_exc && !irq_take) rf_we = 1'b1;
    if (state == S_MEM && mem_ready && !mwe_q) begin rf_we = 1'b1; rf_wdata = ld_data; end
  end

  always_ff @(posedge clk) begin
    if (rf_we && rd != 5'd0) regs[rd] <= rf_wdata;
  end

  // Trap entry: returns nothing, used in the sequential block below.
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      state    <= S_FETCH;
      gap      <= 1'b0;
      pc       <= RESET_ADDR;
      ir       <= 32'h0000_0013;
      st_mie   <= 1'b0;
      st_mpie  <= 1'b0;
      mie_meie <= 1'b0;
      mtvec    <= 32'h0;
      mscratch <= 32'h0;
      mepc     <= 32'h0;
      mcause   <= 32'h0;
      mtval    <= 32'h0;
      maddr_q  <= 32'h0;
      mwdata_q <= 32'h0;
      mbe_q    <= 4'h0;
      mwe_q    <= 1'b0;
      moff_q   <= 2'b00;
    end else begin
      gap <= (state == S_MEM) && mem_ready;
      case (state)
        S_FETCH: begin
          if (mem_ready && !gap) begin
            ir    <= mem_rdata;
            state <= S_EXEC;
          end
        end
        S_EXEC: begin
          if (irq_take) begin
            // interrupt before the instruction in ir: discard it
            mepc    <= pc;
            mcause  <= 32'h8000_000B;
            mtval   <= 32'h0;
            st_mpie <= st_mie;
            st_mie  <= 1'b0;
            pc      <= {mtvec[31:2], 2'b00};
            state   <= S_FETCH;
          end else if (ex_exc) begin
            mepc    <= pc;
            mcause  <= {28'h0, ex_cause};
            mtval   <= ex_tval;
            st_mpie <= st_mie;
            st_mie  <= 1'b0;
            pc      <= {mtvec[31:2], 2'b00};
            state   <= S_FETCH;
          end else if (ex_mem) begin
            maddr_q  <= {ex_maddr[31:2], 2'b00};
            moff_q   <= ex_maddr[1:0];
            mwdata_q <= ex_mwdata;
            mbe_q    <= ex_mbe;
            mwe_q    <= ex_mwe;
            state    <= S_MEM;
          end else begin
            // CSR writes
            if (opcode == OP_SYSTEM && f3 != 3'b000 && f3 != 3'b100 && csr_wr) begin
              case (csr_addr)
                12'h300: begin st_mie <= csr_new[3]; st_mpie <= csr_new[7]; end
                12'h304: mie_meie <= csr_new[11];
                12'h305: mtvec    <= csr_new;
                12'h340: mscratch <= csr_new;
                12'h341: mepc     <= {csr_new[31:2], 2'b00};
                12'h342: mcause   <= csr_new;
                12'h343: mtval    <= csr_new;
                default: ;
              endcase
            end
            if (ex_mret) begin
              st_mie  <= st_mpie;
              st_mpie <= 1'b1;
            end
            pc    <= ex_next_pc;
            state <= S_FETCH;
          end
        end
        default: begin  // S_MEM
          if (mem_ready) begin
            pc    <= pc4;
            state <= S_FETCH;
          end
        end
      endcase
    end
  end

  assign mem_req   = ((state == S_FETCH) && !gap) || (state == S_MEM);
  assign mem_we    = (state == S_MEM) && mwe_q;
  assign mem_addr  = (state == S_MEM) ? maddr_q : pc;
  assign mem_wdata = mwdata_q;
  assign mem_be    = (state == S_MEM) ? mbe_q : 4'hF;
endmodule
