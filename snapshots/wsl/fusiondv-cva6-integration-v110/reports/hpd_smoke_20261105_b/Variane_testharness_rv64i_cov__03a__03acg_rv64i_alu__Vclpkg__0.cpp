// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Variane_testharness.h for the primary calling header

#include "Variane_testharness__pch.h"

void Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu__Vclpkg::__VnoInFunc_get_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu__Vclpkg::__VnoInFunc_get_coverage\n"); );
    // Body
    get_coverage__Vfuncrtn = 0.0;
}

void Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu::init(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu::new\n"); );
    // Body
    _ctor_var_reset(vlSymsp);
    this->__PVT____Vcp_cp_opcode.init("cg_rv64i_alu.cp_opcode", 1, 21);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "LUI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 23, 12);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AUIPC", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 23, 34);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ADDI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 24, 12);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SLTI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 24, 34);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SLTIU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 24, 58);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "XORI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 25, 12);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ORI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 25, 34);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ANDI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 25, 58);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SLLI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 26, 12);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SRLI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 26, 34);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SRAI", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 26, 58);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ADD", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 27, 12);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SUB", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 27, 34);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SLL", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 27, 58);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SLT", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 28, 12);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SLTU", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 28, 34);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "XOR", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 28, 58);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SRL", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 29, 12);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SRA", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 29, 34);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "OR", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 29, 58);
    this->__PVT____Vcp_cp_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "AND", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 30, 12);
    this->__PVT____Vcp_cp_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_alu");
    this->__PVT____Vcp_cp_operand_corner.init("cg_rv64i_alu.cp_operand_corner", 1, 5);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "zero", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 33, 12);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "all_ones", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 34, 12);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "min_signed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 35, 12);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "max_signed", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 36, 12);
    this->__PVT____Vcp_cp_operand_corner.addSingleNamer(VlCovBinKind::KIND_NORMAL, "other_legal", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 37, 12);
    this->__PVT____Vcp_cp_operand_corner.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_alu");
    this->__PVT____Vcp_cp_shift_amt.init("cg_rv64i_alu.cp_shift_amt", 1, 4);
    this->__PVT____Vcp_cp_shift_amt.addSingleNamer(VlCovBinKind::KIND_NORMAL, "shamt0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 40, 12);
    this->__PVT____Vcp_cp_shift_amt.addSingleNamer(VlCovBinKind::KIND_NORMAL, "shamt1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 41, 12);
    this->__PVT____Vcp_cp_shift_amt.addSingleNamer(VlCovBinKind::KIND_NORMAL, "shamt_mid", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 42, 12);
    this->__PVT____Vcp_cp_shift_amt.addSingleNamer(VlCovBinKind::KIND_NORMAL, "shamt_max", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 43, 12);
    this->__PVT____Vcp_cp_shift_amt.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_alu");
    this->__PVT____Vcp_cp_w_opcode.init("cg_rv64i_alu.cp_w_opcode", 1, 9);
    this->__PVT____Vcp_cp_w_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ADDIW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 51, 12);
    this->__PVT____Vcp_cp_w_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SLLIW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 51, 36);
    this->__PVT____Vcp_cp_w_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SRLIW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 51, 60);
    this->__PVT____Vcp_cp_w_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SRAIW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 52, 12);
    this->__PVT____Vcp_cp_w_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "ADDW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 52, 36);
    this->__PVT____Vcp_cp_w_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SUBW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 52, 60);
    this->__PVT____Vcp_cp_w_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SLLW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 53, 12);
    this->__PVT____Vcp_cp_w_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SRLW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 53, 36);
    this->__PVT____Vcp_cp_w_opcode.addSingleNamer(VlCovBinKind::KIND_NORMAL, "SRAW", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 53, 60);
    this->__PVT____Vcp_cp_w_opcode.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_alu");
    this->__PVT____Vcp_cp_w_result_bit31.init("cg_rv64i_alu.cp_w_result_bit31", 1, 2);
    this->__PVT____Vcp_cp_w_result_bit31.addSingleNamer(VlCovBinKind::KIND_NORMAL, "bit31_0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 56, 12);
    this->__PVT____Vcp_cp_w_result_bit31.addSingleNamer(VlCovBinKind::KIND_NORMAL, "bit31_1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 57, 12);
    this->__PVT____Vcp_cp_w_result_bit31.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_alu");
    this->__PVT____Vcp_cp_w_shift_amt.init("cg_rv64i_alu.cp_w_shift_amt", 1, 4);
    this->__PVT____Vcp_cp_w_shift_amt.addSingleNamer(VlCovBinKind::KIND_NORMAL, "shamt0", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 60, 12);
    this->__PVT____Vcp_cp_w_shift_amt.addSingleNamer(VlCovBinKind::KIND_NORMAL, "shamt1", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 61, 12);
    this->__PVT____Vcp_cp_w_shift_amt.addSingleNamer(VlCovBinKind::KIND_NORMAL, "shamt_mid", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 62, 12);
    this->__PVT____Vcp_cp_w_shift_amt.addSingleNamer(VlCovBinKind::KIND_NORMAL, "shamt_max", "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 63, 12);
    this->__PVT____Vcp_cp_w_shift_amt.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_alu");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_opcode, &this->__PVT____Vcp_cp_operand_corner}; this->__PVT____Vcx_cross_opcode_operand.init("cg_rv64i_alu.cross_opcode_operand", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 46, 28); }
    this->__PVT____Vcx_cross_opcode_operand.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_alu");
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_w_opcode, &this->__PVT____Vcp_cp_w_result_bit31}; this->__PVT____Vcx_cross_w_opcode_result_sign.init("cg_rv64i_alu.cross_w_opcode_result_sign", 2, __Vcx_cps, "/home/kiman/riscv-tools/cva6-pulp-v1.0.0/src/cov/rv64i_cov.sv", 65, 34); }
    this->__PVT____Vcx_cross_w_opcode_result_sign.registerBins(vlSymsp->_vm_contextp__->coveragep(), "v_covergroup/cg_rv64i_alu");
}

void Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu::__VnoInFunc_sample(Variane_testharness__Syms* __restrict vlSymsp, SData/*8:0*/ mn, CData/*2:0*/ ocls, CData/*0:0*/ ocls_v, IData/*31:0*/ shamt, QData/*63:0*/ res) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu::__VnoInFunc_sample\n"); );
    // Body
    this->__PVT__mn = mn;
    this->__PVT__ocls = ocls;
    this->__PVT__ocls_v = ocls_v;
    this->__PVT__shamt = shamt;
    this->__PVT__res = res;
    SData/*8:0*/ __VcpValue_cp_opcode;
    __VcpValue_cp_opcode = 0;
    __VcpValue_cp_opcode = this->__PVT__mn;
    this->__PVT____Vcp_cp_opcode.clearHitList();
    if ((1U == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(0);
    }
    if ((2U == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(1);
    }
    if ((0x0016U == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(2);
    }
    if ((0x0017U == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(3);
    }
    if ((0x0018U == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(4);
    }
    if ((0x0019U == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(5);
    }
    if ((0x001aU == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(6);
    }
    if ((0x001bU == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(7);
    }
    if ((0x001cU == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(8);
    }
    if ((0x001dU == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(9);
    }
    if ((0x001eU == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(10);
    }
    if ((0x001fU == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(11);
    }
    if ((0x0020U == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(12);
    }
    if ((0x0021U == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(13);
    }
    if ((0x0022U == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(14);
    }
    if ((0x0023U == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(15);
    }
    if ((0x0024U == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(16);
    }
    if ((0x0025U == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(17);
    }
    if ((0x0026U == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(18);
    }
    if ((0x0027U == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(19);
    }
    if ((0x0028U == (IData)(__VcpValue_cp_opcode))) {
        this->__PVT____Vcp_cp_opcode.incrementBin(20);
    }
    CData/*2:0*/ __VcpValue_cp_operand_corner;
    __VcpValue_cp_operand_corner = 0;
    __VcpValue_cp_operand_corner = this->__PVT__ocls;
    CData/*0:0*/ __VcpIff_cp_operand_corner;
    __VcpIff_cp_operand_corner = 0;
    __VcpIff_cp_operand_corner = this->__PVT__ocls_v;
    this->__PVT____Vcp_cp_operand_corner.clearHitList();
    if (((IData)(__VcpIff_cp_operand_corner) & (0U 
                                                == (IData)(__VcpValue_cp_operand_corner)))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_operand_corner) & (2U 
                                                == (IData)(__VcpValue_cp_operand_corner)))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_operand_corner) & (3U 
                                                == (IData)(__VcpValue_cp_operand_corner)))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_operand_corner) & (4U 
                                                == (IData)(__VcpValue_cp_operand_corner)))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(3);
    }
    if (((IData)(__VcpIff_cp_operand_corner) & ((1U 
                                                 == (IData)(__VcpValue_cp_operand_corner)) 
                                                | (5U 
                                                   == (IData)(__VcpValue_cp_operand_corner))))) {
        this->__PVT____Vcp_cp_operand_corner.incrementBin(4);
    }
    IData/*31:0*/ __VcpValue_cp_shift_amt;
    __VcpValue_cp_shift_amt = 0;
    __VcpValue_cp_shift_amt = this->__PVT__shamt;
    CData/*0:0*/ __VcpIff_cp_shift_amt;
    __VcpIff_cp_shift_amt = 0;
    __VcpIff_cp_shift_amt = ((((((0x001cU == (IData)(this->__PVT__mn)) 
                                 | (0x001dU == (IData)(this->__PVT__mn))) 
                                | (0x001eU == (IData)(this->__PVT__mn))) 
                               | (0x0021U == (IData)(this->__PVT__mn))) 
                              | (0x0025U == (IData)(this->__PVT__mn))) 
                             | (0x0026U == (IData)(this->__PVT__mn)));
    if (((IData)(__VcpIff_cp_shift_amt) & (0U == __VcpValue_cp_shift_amt))) {
        this->__PVT____Vcp_cp_shift_amt.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_shift_amt) & (1U == __VcpValue_cp_shift_amt))) {
        this->__PVT____Vcp_cp_shift_amt.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_shift_amt) & ((2U <= __VcpValue_cp_shift_amt) 
                                           & (0x0000003eU 
                                              >= __VcpValue_cp_shift_amt)))) {
        this->__PVT____Vcp_cp_shift_amt.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_shift_amt) & (0x0000003fU 
                                           == __VcpValue_cp_shift_amt))) {
        this->__PVT____Vcp_cp_shift_amt.incrementBin(3);
    }
    SData/*8:0*/ __VcpValue_cp_w_opcode;
    __VcpValue_cp_w_opcode = 0;
    __VcpValue_cp_w_opcode = this->__PVT__mn;
    this->__PVT____Vcp_cp_w_opcode.clearHitList();
    if ((0x0029U == (IData)(__VcpValue_cp_w_opcode))) {
        this->__PVT____Vcp_cp_w_opcode.incrementBin(0);
    }
    if ((0x002aU == (IData)(__VcpValue_cp_w_opcode))) {
        this->__PVT____Vcp_cp_w_opcode.incrementBin(1);
    }
    if ((0x002bU == (IData)(__VcpValue_cp_w_opcode))) {
        this->__PVT____Vcp_cp_w_opcode.incrementBin(2);
    }
    if ((0x002cU == (IData)(__VcpValue_cp_w_opcode))) {
        this->__PVT____Vcp_cp_w_opcode.incrementBin(3);
    }
    if ((0x002dU == (IData)(__VcpValue_cp_w_opcode))) {
        this->__PVT____Vcp_cp_w_opcode.incrementBin(4);
    }
    if ((0x002eU == (IData)(__VcpValue_cp_w_opcode))) {
        this->__PVT____Vcp_cp_w_opcode.incrementBin(5);
    }
    if ((0x002fU == (IData)(__VcpValue_cp_w_opcode))) {
        this->__PVT____Vcp_cp_w_opcode.incrementBin(6);
    }
    if ((0x0030U == (IData)(__VcpValue_cp_w_opcode))) {
        this->__PVT____Vcp_cp_w_opcode.incrementBin(7);
    }
    if ((0x0031U == (IData)(__VcpValue_cp_w_opcode))) {
        this->__PVT____Vcp_cp_w_opcode.incrementBin(8);
    }
    CData/*0:0*/ __VcpValue_cp_w_result_bit31;
    __VcpValue_cp_w_result_bit31 = 0;
    __VcpValue_cp_w_result_bit31 = (1U & (IData)((this->__PVT__res 
                                                  >> 0x1fU)));
    CData/*0:0*/ __VcpIff_cp_w_result_bit31;
    __VcpIff_cp_w_result_bit31 = 0;
    __VcpIff_cp_w_result_bit31 = ((0x0029U <= (IData)(this->__PVT__mn)) 
                                  & (0x0031U >= (IData)(this->__PVT__mn)));
    this->__PVT____Vcp_cp_w_result_bit31.clearHitList();
    if (((IData)(__VcpIff_cp_w_result_bit31) & (~ (IData)(__VcpValue_cp_w_result_bit31)))) {
        this->__PVT____Vcp_cp_w_result_bit31.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_w_result_bit31) & (IData)(__VcpValue_cp_w_result_bit31))) {
        this->__PVT____Vcp_cp_w_result_bit31.incrementBin(1);
    }
    IData/*31:0*/ __VcpValue_cp_w_shift_amt;
    __VcpValue_cp_w_shift_amt = 0;
    __VcpValue_cp_w_shift_amt = this->__PVT__shamt;
    CData/*0:0*/ __VcpIff_cp_w_shift_amt;
    __VcpIff_cp_w_shift_amt = 0;
    __VcpIff_cp_w_shift_amt = ((((((0x002aU == (IData)(this->__PVT__mn)) 
                                   | (0x002bU == (IData)(this->__PVT__mn))) 
                                  | (0x002cU == (IData)(this->__PVT__mn))) 
                                 | (0x002fU == (IData)(this->__PVT__mn))) 
                                | (0x0030U == (IData)(this->__PVT__mn))) 
                               | (0x0031U == (IData)(this->__PVT__mn)));
    if (((IData)(__VcpIff_cp_w_shift_amt) & (0U == __VcpValue_cp_w_shift_amt))) {
        this->__PVT____Vcp_cp_w_shift_amt.incrementBin(0);
    }
    if (((IData)(__VcpIff_cp_w_shift_amt) & (1U == __VcpValue_cp_w_shift_amt))) {
        this->__PVT____Vcp_cp_w_shift_amt.incrementBin(1);
    }
    if (((IData)(__VcpIff_cp_w_shift_amt) & ((2U <= __VcpValue_cp_w_shift_amt) 
                                             & (0x0000001eU 
                                                >= __VcpValue_cp_w_shift_amt)))) {
        this->__PVT____Vcp_cp_w_shift_amt.incrementBin(2);
    }
    if (((IData)(__VcpIff_cp_w_shift_amt) & (0x0000001fU 
                                             == __VcpValue_cp_w_shift_amt))) {
        this->__PVT____Vcp_cp_w_shift_amt.incrementBin(3);
    }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_opcode, &this->__PVT____Vcp_cp_operand_corner}; this->__PVT____Vcx_cross_opcode_operand.sample(__Vcx_cps); }
    { VlCoverpoint* __Vcx_cps[] = {&this->__PVT____Vcp_cp_w_opcode, &this->__PVT____Vcp_cp_w_result_bit31}; this->__PVT____Vcx_cross_w_opcode_result_sign.sample(__Vcx_cps); }
}

void Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu::__VnoInFunc_get_inst_coverage(Variane_testharness__Syms* __restrict vlSymsp, std::string covered_bins, std::string total_bins, double &get_inst_coverage__Vfuncrtn) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu::__VnoInFunc_get_inst_coverage\n"); );
    // Body
    get_inst_coverage__Vfuncrtn = 0.0;
    double __Vcov = 0.0; double __Vtot = 0.0;
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_operand_corner.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_shift_amt.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_w_opcode.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_w_result_bit31.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcp_cp_w_shift_amt.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_opcode_operand.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    { double __Vc = 0.0; double __Vt = 0.0; this->__PVT____Vcx_cross_w_opcode_result_sign.coverageParts(__Vc, __Vt); __Vcov += __Vc; __Vtot += __Vt; }
    get_inst_coverage__Vfuncrtn = (__Vtot != 0.0) ? (100.0 * __Vcov / __Vtot) : 100.0;
}

void Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu::__VnoInFunc_set_inst_name(Variane_testharness__Syms* __restrict vlSymsp, std::string name) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu::__VnoInFunc_set_inst_name\n"); );
}

void Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu::_ctor_var_reset(Variane_testharness__Syms* __restrict vlSymsp) {
    VL_DEBUG_IF(VL_DBG_MSGF("+  Variane_testharness_rv64i_cov__03a__03acg_rv64i_alu::_ctor_var_reset\n"); );
    // Body
    (void)vlSymsp;  // Prevent unused variable warning
    __PVT__mn = VL_SCOPED_RAND_RESET_I(9, 3648820055881781162ULL, 7565872920418908903ull);
    __PVT__ocls = VL_SCOPED_RAND_RESET_I(3, 3648820055881781162ULL, 16575908834384146534ull);
    __PVT__ocls_v = 0;
    __PVT__shamt = 0;
    __PVT__res = VL_SCOPED_RAND_RESET_Q(64, 3648820055881781162ULL, 1588056499098558155ull);
    __PVT__option.__PVT__weight = 0;
    __PVT__option.__PVT__goal = 0;
    __PVT__option.__PVT__at_least = 0;
    __PVT__option.__PVT__auto_bin_max = 0;
    __PVT__option.__PVT__cross_num_print_missing = 0;
    __PVT__option.__PVT__cross_retain_auto_bins = 0;
    __PVT__option.__PVT__detect_overlap = 0;
    __PVT__option.__PVT__per_instance = 0;
    __PVT__option.__PVT__get_inst_coverage = 0;
    __PVT__type_option.__PVT__weight = 0;
    __PVT__type_option.__PVT__goal = 0;
    __PVT__type_option.__PVT__strobe = 0;
    __PVT__type_option.__PVT__merge_instances = 0;
    __PVT__type_option.__PVT__distribute_first = 0;
    __PVT__type_option.__PVT__real_interval = 0;
}
