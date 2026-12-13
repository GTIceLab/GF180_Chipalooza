v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 140 -90 140 -80 {lab=#net1}
N 140 -90 220 -90 {lab=#net1}
N 220 -100 220 -90 {lab=#net1}
N 220 -90 300 -90 {lab=#net1}
N 300 -90 300 -80 {lab=#net1}
N 300 -20 300 20 {lab=#net2}
N 140 -20 140 20 {lab=#net3}
N 220 -180 220 -160 {lab=VDD}
N 160 -130 180 -130 {lab=Ibias}
N 220 -130 260 -130 {lab=VDD}
N 260 -50 300 -50 {lab=VDD}
N 140 -50 180 -50 {lab=VDD}
N 100 50 140 50 {lab=0}
N 300 50 340 50 {lab=0}
N 180 50 260 50 {lab=#net3}
N 140 -0 220 0 {lab=#net3}
N 220 0 220 50 {lab=#net3}
N 80 -50 100 -50 {lab=vn}
N 340 -50 360 -50 {lab=Vref}
N 300 -0 360 0 {lab=#net2}
N 820 50 860 50 {lab=0}
N 360 -0 400 -0 {lab=#net2}
N 400 -0 400 50 {lab=#net2}
N 820 -90 820 20 {lab=Vout}
N 820 -180 820 -150 {lab=VDD}
N 820 -120 850 -120 {lab=VDD}
N 850 -120 860 -120 {lab=VDD}
N 760 -120 780 -120 {lab=Ibias}
N 400 50 520 50 {lab=#net2}
N 0 -180 0 -160 {lab=VDD}
N -40 -130 0 -130 {lab=VDD}
N 40 -130 60 -130 {lab=Ibias}
N 60 -130 60 -80 {lab=Ibias}
N 0 -80 60 -80 {lab=Ibias}
N 0 -100 0 -80 {lab=Ibias}
N 60 -130 160 -130 {lab=Ibias}
N 0 -80 -0 -60 {lab=Ibias}
N 820 -40 860 -40 {lab=Vout}
N 520 50 780 50 {lab=#net2}
N 400 0 510 -0 {lab=#net2}
N 570 0 610 0 {lab=#net4}
N 520 -70 550 -70 {lab=RST}
N 590 -40 590 -0 {lab=#net4}
N 590 -70 630 -70 {lab=0}
N 750 -40 820 -40 {lab=Vout}
N 750 -100 750 -40 {lab=Vout}
N 610 -0 670 -0 {lab=#net4}
N 730 -0 820 -0 {lab=Vout}
N 730 -100 750 -100 {lab=Vout}
N 590 -100 670 -100 {lab=ccr}
N 130 -200 130 -130 {lab=Ibias}
N 130 -200 770 -200 {lab=Ibias}
N 770 -200 770 -120 {lab=Ibias}
C {gf180mcu_fd_pr/pfet_03v3.sym} 120 -50 0 0 {name=M1
L=.7u
W=63.2u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {gf180mcu_fd_pr/nfet_03v3.sym} 160 50 0 1 {name=M2
L=1u
W=11.5u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {gf180mcu_fd_pr/pfet_03v3.sym} 320 -50 0 1 {name=M3
L=.7u
W=63.2u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {gf180mcu_fd_pr/pfet_03v3.sym} 200 -130 0 0 {name=M4
L=1u
W=76.4u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {gf180mcu_fd_pr/nfet_03v3.sym} 280 50 0 0 {name=M5
L=1u
W=11.5u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {gnd.sym} 140 80 0 0 {name=l4 lab=0
value=1.25}
C {gnd.sym} 300 80 0 0 {name=l1 lab=0
value=1.25}
C {gnd.sym} 340 50 0 0 {name=l2 lab=0
value=1.25}
C {gnd.sym} 100 50 0 0 {name=l3 lab=0
value=1.25}
C {lab_wire.sym} 220 -180 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 260 -50 0 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 180 -50 0 1 {name=p3 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 360 -50 0 1 {name=p4 sig_type=std_logic lab=Vref}
C {lab_wire.sym} 80 -50 0 0 {name=p5 sig_type=std_logic lab=vn}
C {gf180mcu_fd_pr/nfet_03v3.sym} 800 50 0 0 {name=M6
L=.5u
W=48u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {gnd.sym} 820 80 0 0 {name=l5 lab=0
value=1.25}
C {gnd.sym} 860 50 0 0 {name=l6 lab=0
value=1.25}
C {gf180mcu_fd_pr/pfet_03v3.sym} 800 -120 0 0 {name=M7
L=1u
W=9.55u
nf=1
m=20
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {lab_wire.sym} 820 -180 0 0 {name=p6 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 860 -120 0 1 {name=p7 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 260 -130 0 1 {name=p8 sig_type=std_logic lab=VDD}
C {gf180mcu_fd_pr/pfet_03v3.sym} 20 -130 0 1 {name=M8
L=1u
W=19.1u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {lab_wire.sym} 0 -180 0 1 {name=p11 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -40 -130 0 0 {name=p12 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 0 -60 2 1 {name=p13 sig_type=std_logic lab=Ibias}
C {lab_wire.sym} 860 -40 0 1 {name=p14 sig_type=std_logic lab=Vout}
C {res.sym} 540 0 1 0 {name=R1
value=1.2k
footprint=1206
device=resistor
m=1}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/cap_mim_2f0fF.sym} 700 0 3 0 {name=C1
W=11e-6
L=11e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/nfet_03v3.sym} 570 -70 0 0 {name=M9
L=.28u
W=2u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {lab_wire.sym} 520 -70 0 0 {name=p15 sig_type=std_logic lab=RST}
C {gnd.sym} 630 -70 0 0 {name=l7 lab=0
value=1.25}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/cap_mim_2f0fF.sym} 700 -100 3 0 {name=C2
W=25e-6
L=25e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {devices/code_shown.sym} -160 190 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice moscap_typical
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
.lib $::180MCU_MODELS/sm141064.ngspice mimcap_typical
"}
C {devices/code_shown.sym} 500 200 0 0 {name=NGSPICE only_toplevel=true
value="** ================= supplies and bias =================
VDD   VDD  0 2.5
Vref  vref 0 0.25
Vrst  rst  0 0
Ibias ibias 0 8u

Rfl   ccr  0 1G

** ================= loop break =================
Vsh  vout vfb DC 0
Lfb  vfb  vn 1G
Lx   vx   vn 1G
Ct   vn   vac 1
Vac  vac  0 DC 0 AC 1

** ================= reset network: switch shorts Cfb, vx carries the whole array =================
#Rsw   vout vx 200
XCfb1 vx vout cap_mim_2f0fF c_width=11.54e-6 c_length=8e-6
XCfb2 vx vout cap_mim_2f0fF c_width=11.54e-6 c_length=8e-6
Cdac  vx vref 2.32p
Cinr  vx 0    0.15p
Cload vout 0  0.1p
Rscan vout vpad 5k        ; scanner T-gate on-resistance
Cpad  vpad 0    20p       ; pad + package + probe

.control
  op
  print v(vout) v(vn) v(vx)
  ac dec 50 1 10G
  let T   = -v(vx)/v(vn)
  let Tdb = db(T)
  let phT = cph(T)*180/pi
  meas ac fc   WHEN Tdb=0 FALL=1
  meas ac ph_c FIND phT WHEN Tdb=0 FALL=1
  let pm = 180 + ph_c
  echo CONV fc_Hz=$&fc PM_deg=$&pm
  plot Tdb
  plot phT
.endc
"}
C {lab_wire.sym} 620 -100 3 1 {name=p9 sig_type=std_logic lab=ccr}
