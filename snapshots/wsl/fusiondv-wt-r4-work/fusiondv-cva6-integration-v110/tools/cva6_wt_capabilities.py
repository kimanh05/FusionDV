"""Exploratory mappings from WT sampler predicates to generator capabilities."""
import re

FP_BOUNDARY = re.compile(
    r"cg_(?P<group>[fd])_ext_conv\.cross_conv_opcode_boundary\."
    r"FCVT_(?P<dst>W|WU|L|LU|S|D)_(?P<src>W|WU|L|LU|S|D)_x_"
    r"(?P<edge>zero|min_in_range|max_in_range|just_below_min_or_above_max)"
)
INT = {"W", "WU", "L", "LU"}


def data_candidate(bin_id):
    match = FP_BOUNDARY.fullmatch(bin_id)
    if not match:
        return False
    group, dst, src, edge = match.group("group", "dst", "src", "edge")
    fp = {"f": "S", "d": "D"}[group]
    # Mirror the explicit bnd_mask cases. Int-to-FP never sets bit 3.
    return ((dst in INT and src == fp)
            or (dst == fp and src in INT and edge != "just_below_min_or_above_max"))


def sequence_candidate(bin_id):
    # Cross-format conversion support comes from Cascade's rv32d encoders.
    # The FP boundary overlap is intentional: Cascade already hit related
    # native conversions during WT R2 without operand targeting.
    return (data_candidate(bin_id)
            or re.fullmatch(r"cg_d_ext_conv\.cp_d_conv_opcode\.FCVT_(D_S|S_D)", bin_id) is not None
            or bin_id.startswith(("cg_rv64i_ctrl.", "cg_compressed.cp_instr_len_transition.",
                                  "cg_compressed.cp_halfword_pc.")))
