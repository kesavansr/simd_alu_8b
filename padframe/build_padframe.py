"""Build full-chip padframe GDS (top cell: OS0274) and CDL in simd_tapeout/padframe."""
import os
import pya

PF_DIR = os.path.dirname(os.path.abspath(__file__))
DES_DIR = os.path.dirname(PF_DIR)
FRAME_GDS = "/home/kesav/Downloads/VLSI_files/PadFrame_C1D/pad_frame_gds/frame3mmx3mm.gds"
IOPAD_GDS = "/home/kesav/Downloads/VLSI_files/PadFrame_C1D/klayout/gds/io_pad_c1d.gds"
CORE_GDS = os.path.join(DES_DIR, "drc_lvs", "alu.gds")
LOGO_GDS = "/home/kesav/Downloads/VLSI_files/Padframe/OS0274.gds"

OUT_GDS = os.path.join(PF_DIR, "OS0274_alu_03122026_v0.gds")
OUT_CDL = os.path.join(PF_DIR, "OS0274_alu_03122026_v0.cdl")

# Pad slot mapping (PAD1..PAD24 in frame3mmx3mm -> (alu_pin, io_cell, io_pin))
# Unused slots keep their original placeholder (IPAD00/AIPAD00)
PIN_MAP = {
    "PAD24": ("clk",           "IPAD20", "OUT1"),
    "PAD23": ("rst",           "IPAD20", "OUT1"),
    "PAD1":  ("input_data[1]", "IPAD20", "OUT1"),
    "PAD2":  ("out_data[0]",   "OPAD04", "IN1"),
    "PAD3":  ("input_data[3]", "IPAD20", "OUT1"),
    "PAD4":  ("out_data[4]",   "OPAD04", "IN1"),
    "PAD5":  ("out_data[3]",   "OPAD04", "IN1"),
    "PAD6":  ("input_data[6]", "IPAD20", "OUT1"),
    "PAD7":  ("input_data[5]", "IPAD20", "OUT1"),
    "PAD8":  ("input_data[2]", "IPAD20", "OUT1"),
    "PAD22": ("input_data[0]", "IPAD20", "OUT1"),
    "PAD19": ("load_sel[1]",   "IPAD20", "OUT1"),
    "PAD18": ("out_data[2]",   "OPAD04", "IN1"),
    "PAD17": ("input_data[4]", "IPAD20", "OUT1"),
    "PAD16": ("out_data[6]",   "OPAD04", "IN1"),
    "PAD15": ("input_data[7]", "IPAD20", "OUT1"),
    "PAD14": ("load_sel[0]",   "IPAD20", "OUT1"),
    "PAD13": ("out_data[1]",   "OPAD04", "IN1"),
    "PAD21": ("out_data[5]",   "OPAD04", "IN1"),
    "PAD20": ("out_data[7]",   "OPAD04", "IN1"),
}

ly = pya.Layout()
ly.read(FRAME_GDS)
dbu = ly.dbu

def um(v):
    # Snap to 0.005um (5nm) grid required by SCL submission guidelines
    return int(round(v / 0.005)) * 5

top = ly.top_cell()
top.name = "OS0274"

# Load IO pad library cells (IPAD20, OPAD04) into layout
ly_io = pya.Layout()
ly_io.read(IOPAD_GDS)
io_cells = {}
for cname in ("IPAD20", "OPAD04"):
    c_new = ly.create_cell(cname)
    c_new.copy_tree(ly_io.cell(cname))
    io_cells[cname] = c_new

L_M1   = ly.layer(8, 0)
L_VIA  = ly.layer(9, 0)
L_M2   = ly.layer(10, 0)
L_M1_T = ly.layer(8, 7)
L_M2_T = ly.layer(10, 7)

# Locate PAD1..PAD24 label coordinates -> match pad instances and swap IO cells
pad_labels = {}
for s in top.shapes(L_M2_T).each():
    if s.is_text() and s.text.string.startswith("PAD") and not s.text.string.endswith("_OUT"):
        pad_labels[s.text.string] = pya.Point(s.text.x, s.text.y)

pad_insts = {}
for inst in list(top.each_inst()):
    if "logo" in inst.cell.name.lower() or inst.cell.name in ("PVDD01", "PVSS01"):
        continue
    b = inst.bbox()
    for pname, pt in pad_labels.items():
        if b.contains(pt):
            pad_insts[pname] = inst
            break

# Swap signal pads with IPAD20 / OPAD04 at exact same transform
pad_pin_locs = {}
for pname, (sig, cname, io_pin) in PIN_MAP.items():
    inst = pad_insts[pname]
    inst.cell = io_cells[cname]
    # Find core-side pin metal2 center on (10, 0) using (10, 7) label
    c_io = io_cells[cname]
    pin_pt = None
    for s in c_io.shapes(L_M2_T).each():
        if s.is_text() and s.text.string == io_pin:
            pin_pt = pya.Point(s.text.x, s.text.y)
            break
    r_pin = pya.Region(c_io.begin_shapes_rec(L_M2)).interacting(
        pya.Region(pya.Box(pin_pt.x - 500, pin_pt.y - 500, pin_pt.x + 500, pin_pt.y + 500))
    )
    pb = r_pin.bbox().transformed(inst.trans)
    # Determine inner-edge contact point (at cavity boundary 304.90 or 2695.10)
    cx = um((pb.left + pb.right) * 0.5 * dbu)
    cy = um((pb.bottom + pb.top) * 0.5 * dbu)
    if pb.bottom <= um(306):   # bottom edge
        pt_inner = (cx, um(306.5))
        side = "B"
    elif pb.top >= um(2694):   # top edge
        pt_inner = (cx, um(2693.5))
        side = "T"
    elif pb.left <= um(306):   # left edge
        pt_inner = (um(306.5), cy)
        side = "L"
    else:                      # right edge
        pt_inner = (um(2693.5), cy)
        side = "R"
    pad_pin_locs[sig] = (pname, side, pt_inner, pb)

# Insert alu.gds at (500, 500)
ly_core = pya.Layout()
ly_core.read(CORE_GDS)
c_alu = ly.create_cell("alu")
c_alu.copy_tree(ly_core.cell("alu"))
core_trans = pya.Trans(pya.Point(um(500.0), um(500.0)))
top.insert(pya.CellInstArray(c_alu.cell_index(), core_trans))

# Insert OS0274.gds unmodified at (2200, 340) in open bottom-right channel (clear of pads & alu)
ly_logo = pya.Layout()
ly_logo.read(LOGO_GDS)
c_logo = ly.create_cell("OS0274_mark")
c_logo.copy_tree(ly_logo.cell("OS0274"))
top.insert(pya.CellInstArray(c_logo.cell_index(), pya.Trans(pya.Point(um(2200.0), um(340.0)))))

# Collect alu signal pin positions in top-level coords
alu_pins = {}
for s in c_alu.shapes(L_M1_T).each():
    if s.is_text() and s.text.string not in ("VDD", "VSS"):
        pt = core_trans.trans(s.text.position())
        alu_pins[s.text.string] = (um(pt.x * dbu), um(pt.y * dbu))

# Helper: draw 3.0um wide M2 wire (or M1+via transition) on 0.005um grid
def add_m2_seg(x1, y1, x2, y2, w=3.0):
    hw = um(w / 2.0)
    b = pya.Box(min(x1, x2) - hw, min(y1, y2) - hw, max(x1, x2) + hw, max(y1, y2) + hw)
    top.shapes(L_M2).insert(b)

def add_via_at(x, y):
    vb = pya.Box(x - um(0.75), y - um(0.75), x + um(0.75), y + um(0.75))
    pad = vb.enlarged(um(0.50), um(0.50))
    top.shapes(L_M1).insert(pad)
    top.shapes(L_VIA).insert(vb)
    top.shapes(L_M2).insert(pad)

# Route each signal from alu left-edge M1 pin (x=501.20) -> via at x=492.00 -> M2 bus -> pad M2 pin
# Put vertical M2 tracks in x=[330..480] at 6.0um pitch (2.5um+1.7um=4.2um min)
# Put horizontal M2 tracks in y=[330..480] (bottom) and y=[2520..2670] (top) at 6.0um pitch
# Put right vertical M2 track for PAD8 at x=2520.0
# Strictly monotonic non-crossing channel assignment:
# - clk (1104) -> PAD24 (521), rst (1144) -> PAD23 (777) on vx=470, 462
# - bot_order (1184..1424) -> PAD1..PAD7 on vx=420..372, hy=480..432
# - input_data[2] (1464) -> PAD8 (Right) on vx=356, hy=416
# - input_data[0] (1504) -> PAD22 (1571) straight left!
# - top_order (1544..1784) -> PAD13..PAD19 on vx=420..372, hy=2520..2568
# - out_data[6] (1824) -> PAD21 (2224) on vx=364; out_data[7] (1864) -> PAD20 (2485) on vx=356
bot_order  = ["input_data[1]", "out_data[0]", "input_data[3]", "out_data[4]", "out_data[3]", "input_data[6]", "input_data[5]"]
top_order  = ["load_sel[1]", "out_data[2]", "input_data[4]", "out_data[6]", "input_data[7]", "load_sel[0]", "out_data[1]"]

# 1. Connect alu M1 pins out to M2
left_pads_sigs = {"clk": 340.0, "rst": 332.0, "input_data[0]": 340.0, "out_data[5]": 332.0, "out_data[7]": 340.0}
bot_vx = {sig: 372.0 + idx * 8.0 for idx, sig in enumerate(bot_order)}
for sig, (ax, ay) in alu_pins.items():
    if sig in left_pads_sigs:
        lx = left_pads_sigs[sig]
        top.shapes(L_M1).insert(pya.Box(um(lx - 1.25), ay - um(1.25), um(502.50), ay + um(1.25)))
        add_via_at(um(lx), ay)
        _, _, (px, py), _ = pad_pin_locs[sig]
        add_m2_seg(um(lx), ay, um(lx), py)
        add_m2_seg(um(lx), py, um(300.0), py)
    elif sig in bot_vx:
        vx = bot_vx[sig]
        top.shapes(L_M1).insert(pya.Box(um(vx - 1.25), ay - um(1.25), um(502.50), ay + um(1.25)))
        add_via_at(um(vx), ay)
    else:
        top.shapes(L_M1).insert(pya.Box(um(490.75), ay - um(1.25), um(502.50), ay + um(1.25)))
        add_via_at(um(492.0), ay)

# Route Bottom pads (vx 372->420, hy 432->480, px increasing PAD1->PAD7 — M1 already brought to vx)
for idx, sig in enumerate(bot_order):
    _, _, (px, py), _ = pad_pin_locs[sig]
    ax, ay = alu_pins[sig]
    vx = um(372.0 + idx * 8.0)
    hy = um(432.0 + idx * 8.0)
    add_m2_seg(vx, ay, vx, hy)
    add_m2_seg(vx, hy, px, hy)
    add_m2_seg(px, hy, px, um(300.0))

# Route Right pad (input_data[2] -> bottom channel on M1 under bot_order drops -> right channel -> PAD8)
_, _, (px, py), _ = pad_pin_locs["input_data[2]"]
ax, ay = alu_pins["input_data[2]"]
vx, hy, rx = um(356.0), um(416.0), um(2678.0)
add_m2_seg(um(492.0), ay, vx, ay)
add_m2_seg(vx, ay, vx, hy)
add_via_at(vx, hy)
top.shapes(L_M1).insert(pya.Box(vx - um(1.25), hy - um(1.25), rx + um(1.25), hy + um(1.25)))
add_via_at(rx, hy)
add_m2_seg(rx, hy, rx, py)
add_m2_seg(rx, py, um(2700.0), py)

# Route Top pads (increasing ay 1544->1784, vx 372->420, hy 2568->2520, px increasing PAD19->PAD13)
for idx, sig in enumerate(top_order):
    _, _, (px, py), _ = pad_pin_locs[sig]
    ax, ay = alu_pins[sig]
    vx = um(372.0 + idx * 8.0)
    hy = um(2568.0 - idx * 8.0)
    add_m2_seg(um(492.0), ay, vx, ay)
    add_m2_seg(vx, ay, vx, hy)
    add_m2_seg(vx, hy, px, hy)
    add_m2_seg(px, hy, px, um(2700.0))

r_sig_m2 = pya.Region(top.shapes(L_M2)).merged()
print("Top-level signal M2 polygons (expect 21: 19 single-M2 + 2 for input_data[2] M1 bridge):", r_sig_m2.count())
assert r_sig_m2.count() == 21, f"Expected 21 isolated signal M2 polygons, got {r_sig_m2.count()}"

# Power connections:
# 1. Left PVDD01 (y=1050..1201.2): VDD is on L8 at x=57.75..304.90 -> M1 strap at y=1055..1070 to alu VDD M2 ring (x=568.5)
top.shapes(L_M1).insert(pya.Box(um(250.0), um(1055.0), um(575.0), um(1070.0)))
for vy in (um(1060.0), um(1065.0)):
    add_via_at(um(568.5), vy)  # lands on alu VDD M2 ring (x=568.5)

# 2. Left PVSS01 (y=1750..1901.2): VSS is on L10 (x=0..304.90) while L8 x=214.20..304.90 is VDD!
#    So cross x=290..322 on L10 (M2), drop via at x=320 (past 304.90), run L8 (M1) x=318..575 at y=1891..1900 (clear of alu M1 <=1885.25), then via at x=562.5
top.shapes(L_M2).insert(pya.Box(um(290.0), um(1891.0), um(322.0), um(1900.0)))
for vy in (um(1893.5), um(1897.5)):
    add_via_at(um(320.0), vy)
top.shapes(L_M1).insert(pya.Box(um(318.0), um(1891.0), um(575.0), um(1900.0)))
for vy in (um(1893.5), um(1897.5)):
    add_via_at(um(562.5), vy)  # lands on alu VSS M2 ring (x=562.5)

ly.write(OUT_GDS)
print("Wrote", OUT_GDS)
