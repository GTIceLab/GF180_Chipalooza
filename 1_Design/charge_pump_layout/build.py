"""
GF180MCU (gf180mcuD, 5LM, MIM-B M4/M5) charge-pump diode + capacitor layout.
Builds VINJ_PUMP (injection) and VTUN_PUMP (tunneling) into one GDS.

Unit MIM: 28 x 28 um (FuseTop/M5 top plate), M4 bottom plate 29.2 x 29.2, ~1.57 pF.
Caps are parallel arrays of units on a 31 um pitch so no metal exceeds 30 um
(no slotting needed) and no MIM plate exceeds MIMTM.8b/11.
"""
import os, sys
os.environ.setdefault("USER", "claude")
sys.path.insert(0, "/home/claude/fdpr/cells/klayout/pymacros")
import pya
from klayout_api_cells.draw_diode import draw_sc_diode, draw_diode_pd2nw
from klayout_api_cells.draw_cap_mim import draw_cap_mim

DBU = 0.005
L = {  # layer, datatype
    "M1": (34, 0), "V1": (35, 0), "M2": (36, 0), "V2": (38, 0), "M3": (42, 0),
    "V3": (40, 0), "M4": (46, 0), "V4": (41, 0), "M5": (81, 0), "FT": (75, 0),
    "M1L": (34, 10), "M2L": (36, 10), "M3L": (42, 10), "M4L": (46, 10), "M5L": (81, 10),
    "PR": (0, 0),
}
VIA = {"V1": ("M1", "M2"), "V2": ("M2", "M3"), "V3": ("M3", "M4"), "V4": ("M4", "M5")}
VS, PAD = 0.26, 0.70          # via size, metal pad size around a via
UNIT, PITCH = 28.0, 31.0      # MIM unit top plate, unit pitch


def u(x):
    return int(round(x / DBU))


PROBES = []


class B:
    def __init__(self, ly, cell):
        self.ly, self.c = ly, cell

    def probe(self, net, layer, x, y):
        PROBES.append((self.c.name, net, layer, x, y))

    def li(self, name):
        return self.ly.layer(*L[name])

    def rect(self, layer, x1, y1, x2, y2):
        x1, x2 = sorted((x1, x2)); y1, y2 = sorted((y1, y2))
        self.c.shapes(self.li(layer)).insert(pya.Box(u(x1), u(y1), u(x2), u(y2)))

    def h(self, layer, y, x1, x2, w):           # horizontal wire, ends extended by w/2
        x1, x2 = sorted((x1, x2))
        self.rect(layer, x1 - w / 2, y - w / 2, x2 + w / 2, y + w / 2)

    def v(self, layer, x, y1, y2, w):
        y1, y2 = sorted((y1, y2))
        self.rect(layer, x - w / 2, y1 - w / 2, x + w / 2, y2 + w / 2)

    def via(self, vname, x, y, n=2):
        """n x 1 via array (horizontal pair) with pads on both metals"""
        lo, hi = VIA[vname]
        pitch = VS + 0.30
        span = (n - 1) * pitch
        for i in range(n):
            cx = x - span / 2 + i * pitch
            self.rect(vname, cx - VS / 2, y - VS / 2, cx + VS / 2, y + VS / 2)
        for m in (lo, hi):
            self.rect(m, x - span / 2 - PAD / 2, y - PAD / 2, x + span / 2 + PAD / 2, y + PAD / 2)

    def stack(self, x, y, frm, to):
        order = ["M1", "M2", "M3", "M4", "M5"]
        a, b = order.index(frm), order.index(to)
        for k in range(min(a, b), max(a, b)):
            self.via("V%d" % (k + 1), x, y)

    def label(self, mlayer, x, y, text):
        self.c.shapes(self.li(mlayer + "L")).insert(pya.Text(text, pya.Trans(u(x), u(y))))

    def place(self, cell, x, y, mirror=False):
        t = pya.Trans(pya.Trans.M90 if mirror else pya.Trans.R0, u(x), u(y))
        self.c.insert(pya.CellInstArray(cell.cell_index(), t))
        return lambda px, py: ((-px if mirror else px) + x, py + y)   # local -> top coords


def make_lib(ly):
    lib = {}
    lib["mim"] = draw_cap_mim(ly, UNIT, UNIT, "MIM-B", "M5"); lib["mim"].name = "mim_unit_28x28"
    lib["sc10"] = draw_sc_diode(ly, 10, 0.62, 1, True);       lib["sc10"].name = "sc_diode_0p62x10"
    lib["sc2"] = draw_sc_diode(ly, 2, 0.62, 1, True);         lib["sc2"].name = "sc_diode_0p62x2"
    pd = draw_diode_pd2nw(ly, 7.07, 7.07, "5/6V", False, False); pd.name = "pd2nw_7p07"
    # extra M1 landing pad on the 0.36 um cathode strip (for a via1)
    pd.shapes(ly.layer(*L["M1"])).insert(pya.Box(u(-0.15), u(6.5), u(0.51), u(7.6)))
    lib["pd"] = pd
    # remove leftover helper cells the PCells created
    for c in list(ly.each_cell()):
        if c.name.startswith("topvia") or (c.parent_cells() == 0 and c.name.startswith("via")):
            pass
    return lib


def cap_array(b, mim, X0, Y0, cells, m4_strap=True, m5_strap=True):
    """cells: list of (col,row). Places units and joins neighbours (in the list) with
    4 um M5 straps (top plates) and 4 um M4 straps (bottom plates)."""
    s = set(cells)
    for (cx, cy) in cells:
        b.place(mim, X0 + cx * PITCH, Y0 + cy * PITCH)
    for (cx, cy) in cells:
        x, y = X0 + cx * PITCH, Y0 + cy * PITCH
        if (cx + 1, cy) in s:
            if m5_strap: b.rect("M5", x + UNIT, y + UNIT / 2 - 2, x + PITCH, y + UNIT / 2 + 2)
            if m4_strap: b.rect("M4", x + UNIT + 0.6, y + UNIT / 2 - 2, x + PITCH - 0.6, y + UNIT / 2 + 2)
        if (cx, cy + 1) in s:
            if m5_strap: b.rect("M5", x + UNIT / 2 - 2, y + UNIT, x + UNIT / 2 + 2, y + PITCH)
            if m4_strap: b.rect("M4", x + UNIT / 2 - 2, y + UNIT + 0.6, x + UNIT / 2 + 2, y + PITCH - 0.6)


def unit_xy(X0, Y0, cx, cy):
    return X0 + cx * PITCH, Y0 + cy * PITCH


# ---------------------------------------------------------------- diode row helper
def diode_row(b, dcell, xs, yd, Ld):
    """place Schottky PCells at x origins xs, origin y=yd. returns list of (A_tap, K_tap)"""
    taps = []
    for x in xs:
        f = b.place(dcell, x, yd)
        a = f(0.95, Ld - 0.40)      # anode finger top
        k = f(0.95, -0.75)          # below the cathode U bottom bar (bar is only 0.23 um tall)
        p1, p2 = f(0.0, -1.10), f(1.9, -0.30)
        b.rect("M1", p1[0], p1[1], p2[0], p2[1])   # M1 extension of the cathode bar
        b.via("V1", a[0], a[1], n=1)
        b.via("V1", k[0], k[1], n=1)
        taps.append((a, k))
    return taps


# ================================================================== VINJ pump
def build_vinj(ly, lib):
    top = ly.create_cell("VINJ_PUMP")
    b = B(ly, top)
    X0, Y0 = 46.0, 0.0
    cout = [(c, r) for r in range(3) for c in range(4)]
    c1, c2 = [(0, 3), (1, 3)], [(2, 3), (3, 3)]
    cap_array(b, lib["mim"], X0, Y0, cout)
    cap_array(b, lib["mim"], X0, Y0, c1)
    cap_array(b, lib["mim"], X0, Y0, c2)

    # channel x positions (left of caps)
    xI2, xI1, xVINJ, xVDD = 33.0, 35.0, 37.0, 40.0
    # ---- diodes D1 D2 D3 (0.62 x 10), rings abutted on 9.14 pitch
    yd = 70.0
    xs = [4.0, 13.14, 22.28]
    (a1, k1), (a2, k2), (a3, k3) = diode_row(b, lib["sc10"], xs, yd, 10)
    # anode tracks (M3, above) : D1.A=VDD, D2.A=i1, D3.A=i2
    # cathode tracks (M3, below): D1.K=i1, D2.K=i2, D3.K=VINJ
    tr = {"a1": (yd + 17.0, xVDD, "M4"), "a2": (yd + 18.5, xI1, "M5"), "a3": (yd + 20.0, xI2, "M5"),
          "k1": (yd - 6.0, xI1, "M5"), "k2": (yd - 7.5, xI2, "M5"), "k3": (yd - 9.0, xVINJ, "M5")}
    for key, tap in (("a1", a1), ("a2", a2), ("a3", a3), ("k1", k1), ("k2", k2), ("k3", k3)):
        ty, cx, lay = tr[key]
        b.v("M2", tap[0], tap[1], ty, 0.6)
        b.via("V2", tap[0], ty)
        b.h("M3", ty, tap[0], cx, 0.6)
        b.stack(cx, ty, "M3", lay)

    # ---- cap feeds
    # VDD: Cout bottom plate (unit 0,0) -> M4 left -> channel vertical M4
    ux, uy = unit_xy(X0, Y0, 0, 0)
    b.h("M4", uy + 14, ux - 0.6, xVDD, 1.0)
    b.v("M4", xVDD, -18.0, yd + 17.0, 1.0)
    # VINJ: Cout top plate (0,1) -> M5 left
    ux, uy = unit_xy(X0, Y0, 0, 1)
    b.h("M5", uy + 14, ux, xVINJ, 1.0)
    b.v("M5", xVINJ, -23.0, yd - 9.0, 1.0)     # spans clamp track (-23) .. D3 cathode track
    # i1: C1 top plate (0,3) -> M5 left
    ux, uy = unit_xy(X0, Y0, 0, 3)
    b.h("M5", uy + 14, ux, xI1, 1.0)
    b.v("M5", xI1, yd - 6.0, uy + 14, 1.0)
    # i2: C2 top plate (2,3) -> up over C1 -> left
    ux, uy = unit_xy(X0, Y0, 2, 3)
    ytop = uy + UNIT + 5.0
    b.v("M5", ux + 14, uy + UNIT, ytop, 2.0)
    b.h("M5", ytop, ux + 14, xI2, 1.0)
    b.v("M5", xI2, yd - 7.5, ytop, 1.0)
    # clocks: bottom plates up to the top edge in M4
    yclk = ytop + 6.0
    ux, uy = unit_xy(X0, Y0, 0, 3)
    b.v("M4", ux + 14, uy + UNIT + 0.6, yclk, 2.0)
    b.label("M4", ux + 14, yclk, "CLKA")
    ux, uy = unit_xy(X0, Y0, 3, 3)
    b.v("M4", ux + 14, uy + UNIT + 0.6, yclk, 2.0)
    b.label("M4", ux + 14, yclk, "CLKB")

    P = b.probe
    P("VDD", "M1", *a1); P("i1", "M1", *k1); P("i1", "M1", *a2); P("i2", "M1", *k2)
    P("i2", "M1", *a3); P("VINJ", "M1", *k3)
    for (cx, cy) in cout:
        x, y = unit_xy(X0, Y0, cx, cy); P("VINJ", "M5", x + 14, y + 14); P("VDD", "M4", x + 7, y + 7)
    for net, cells, clk in (("i1", c1, "CLKA"), ("i2", c2, "CLKB")):
        for (cx, cy) in cells:
            x, y = unit_xy(X0, Y0, cx, cy); P(net, "M5", x + 14, y + 14); P(clk, "M4", x + 7, y + 7)
    # ---- clamp: 4x pd2nw (mirrored so the cathode strip is on the right), y = -20
    yc = -20.0
    taps = []
    for i in range(4):
        x0 = 12.0 * i + 8.51          # mirrored cell: x extents [x0-8.51, x0+0.28]
        f = b.place(lib["pd"], x0, yc, mirror=True)
        A = f(4.375, 3.535)
        K = f(0.18, 7.30)
        b.via("V1", A[0], A[1], n=1)
        b.via("V1", K[0], K[1], n=1)
        taps.append((A, K))
    ylink = yc + 9.6
    for i in range(3):                 # K_i -> A_{i+1}
        K, A = taps[i][1], taps[i + 1][0]
        b.v("M2", K[0], K[1], ylink, 0.6)
        b.h("M2", ylink, K[0], A[0], 0.6)
        b.v("M2", A[0], ylink, A[1], 0.6)
    # VINJ -> A0 ; K3 -> VDD
    A0, K3 = taps[0][0], taps[3][1]
    yv = yc - 3.0
    b.v("M2", A0[0], A0[1], yv, 0.6)
    b.via("V2", A0[0], yv)
    b.h("M3", yv, A0[0], xVINJ, 0.6)
    b.stack(xVINJ, yv, "M3", "M5")
    b.v("M2", K3[0], K3[1], ylink + 2.0, 0.6)
    b.via("V2", K3[0], ylink + 2.0)
    b.h("M3", ylink + 2.0, K3[0], xVDD, 0.6)
    b.stack(xVDD, ylink + 2.0, "M3", "M4")
    P("VINJ", "M1", *taps[0][0]); P("VDD", "M1", *taps[3][1])
    for i in range(3):
        P("k%d" % i, "M1", *taps[i][1]); P("k%d" % i, "M1", *taps[i + 1][0])
    P("VDD", "M4", xVDD, -18.0); P("VINJ", "M5", xVINJ, -18.0)
    # pins
    b.label("M4", xVDD, -18.0, "VDD")
    b.label("M5", xVINJ, -18.0, "VINJ")
    return top


# ================================================================== VTUN pump
def build_vtun(ly, lib):
    top = ly.create_cell("VTUN_PUMP")
    b = B(ly, top)
    X0, Y0 = 56.0, 0.0
    c4a = [(c, 0) for c in range(4)]           # top t3, bottom tm
    c4b = [(c, 1) for c in range(4)]           # top tm, bottom CLKA
    c1, c2 = [(0, 2), (1, 2)], [(2, 2), (3, 2)]
    cap_array(b, lib["mim"], X0, Y0, c4a)
    cap_array(b, lib["mim"], X0, Y0, c4b)
    cap_array(b, lib["mim"], X0, Y0, c1)
    cap_array(b, lib["mim"], X0, Y0, c2)
    # CLKA bottom plates: C4b (row1) joined to C1 (row2) in M4, columns 0 and 1
    for col in (0, 1):
        x, y = unit_xy(X0, Y0, col, 1)
        b.rect("M4", x + UNIT / 2 - 2, y + UNIT + 0.6, x + UNIT / 2 + 2, y + PITCH - 0.6)

    # tm: C4a bottom plate (col3,row0) -> M4 right -> via4 -> M5 up -> C4b top plate (col3,row1)
    x, y = unit_xy(X0, Y0, 3, 0)
    xr = x + UNIT + 4.0
    b.h("M4", y + 14, x + UNIT + 0.6, xr, 1.0)
    b.via("V4", xr, y + 14)
    x1, y1 = unit_xy(X0, Y0, 3, 1)
    b.v("M5", xr, y + 14, y1 + 14, 1.0)
    b.h("M5", y1 + 14, x1 + UNIT, xr, 1.0)

    xT2, xT1, xT3 = 45.0, 47.0, 49.0
    yd = 40.0
    xs = [4.0 + 9.14 * i for i in range(4)]
    taps = diode_row(b, lib["sc2"], xs, yd, 2)
    (a1, k1), (a2, k2), (a3, k3), (a4, k4) = taps
    # anodes: D1=VDD(pin, left), D2=t1, D3=t2, D4=t3 ; cathodes: D1=t1, D2=t2, D3=t3, D4=VTUN(pin)
    ya = {"a2": yd + 9.0, "a3": yd + 10.5, "a4": yd + 12.0}
    yk = {"k1": yd - 6.0, "k2": yd - 7.5, "k3": yd - 9.0}
    for key, tap, cx in (("a2", a2, xT1), ("a3", a3, xT2), ("a4", a4, xT3)):
        ty = ya[key]
        b.v("M2", tap[0], tap[1], ty, 0.6); b.via("V2", tap[0], ty)
        b.h("M3", ty, tap[0], cx, 0.6); b.stack(cx, ty, "M3", "M5")
    for key, tap, cx in (("k1", k1, xT1), ("k2", k2, xT2), ("k3", k3, xT3)):
        ty = yk[key]
        b.v("M2", tap[0], tap[1], ty, 0.6); b.via("V2", tap[0], ty)
        b.h("M3", ty, tap[0], cx, 0.6); b.stack(cx, ty, "M3", "M5")
    P = b.probe
    P("VDD", "M1", *a1); P("t1", "M1", *k1); P("t1", "M1", *a2); P("t2", "M1", *k2)
    P("t2", "M1", *a3); P("t3", "M1", *k3); P("t3", "M1", *a4); P("VTUN", "M1", *k4)
    for net, cells, bot in (("t3", c4a, "tm"), ("tm", c4b, "CLKA"), ("t1", c1, "CLKA"), ("t2", c2, "CLKB")):
        for (cx, cy) in cells:
            x, y = unit_xy(X0, Y0, cx, cy); P(net, "M5", x + 14, y + 14); P(bot, "M4", x + 7, y + 7)
    # VDD pin: D1 anode up and left in M3
    yv = yd + 13.5
    b.v("M2", a1[0], a1[1], yv, 0.6); b.via("V2", a1[0], yv)
    b.h("M3", yv, a1[0], -2.0, 0.6); b.label("M3", -2.0, yv, "VDD")
    # VTUN pin: D4 cathode down in M2
    yt = yd - 14.0
    b.v("M2", k4[0], k4[1], yt, 0.6); b.label("M2", k4[0], yt, "VTUN")

    # cap feeds to channel (order left->right: t2, t1, t3)
    x, y = unit_xy(X0, Y0, 0, 0)                       # t3: C4a top plate
    b.h("M5", y + 14, x, xT3, 1.0); b.v("M5", xT3, y + 14, ya["a4"], 1.0)
    x, y = unit_xy(X0, Y0, 0, 2)                       # t1: C1 top plate
    b.h("M5", y + 14, x, xT1, 1.0); b.v("M5", xT1, yk["k1"], y + 14, 1.0)
    x, y = unit_xy(X0, Y0, 2, 2)                       # t2: C2 top plate, over C1
    ytop = y + UNIT + 5.0
    b.v("M5", x + 14, y + UNIT, ytop, 2.0)
    b.h("M5", ytop, x + 14, xT2, 1.0); b.v("M5", xT2, yk["k2"], ytop, 1.0)
    # clocks up to top edge in M4
    yclk = ytop + 6.0
    x, y = unit_xy(X0, Y0, 0, 2)
    b.v("M4", x + 14, y + UNIT + 0.6, yclk, 2.0); b.label("M4", x + 14, yclk, "CLKA")
    x, y = unit_xy(X0, Y0, 3, 2)
    b.v("M4", x + 14, y + UNIT + 0.6, yclk, 2.0); b.label("M4", x + 14, yclk, "CLKB")
    return top


def main():
    for name, fn in (("VINJ_PUMP", build_vinj), ("VTUN_PUMP", build_vtun)):
        ly = pya.Layout(); ly.dbu = DBU
        lib = make_lib(ly)
        c = fn(ly, lib)
        for t in list(ly.each_cell()):            # drop unused PCell leftovers
            if t.is_top() and t.name != name:
                ly.delete_cell_rec(t.cell_index())
        ly.write(name + ".gds")
        import json
        json.dump([p for p in PROBES if p[0] == name], open(name + "_probes.json", "w"))
        bb = c.dbbox()
        print(f"{name}: {bb.width():.1f} x {bb.height():.1f} um, cells: {[x.name for x in ly.each_cell()]}")


if __name__ == "__main__":
    main()
