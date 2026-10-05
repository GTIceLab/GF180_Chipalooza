v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
C {DC_FG_Voltage.sym} 290 -10 0 0 {name=x1}
C {symbols/cap_nmos_03v3.sym} 30 -190 0 0 {name=C1
W=1e-6
L=1e-6
model=cap_nmos_03v3
spiceprefix=X
m=1}
C {symbols/cap_nmos_03v3.sym} 30 90 2 0 {name=C2
W=1e-6
L=1e-6
model=cap_nmos_03v3
spiceprefix=X
m=1}
C {symbols/pfet_03v3.sym} 310 -200 0 0 {name=M1
L=0.28u
W=0.22u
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
C {SPST_Tgate.sym} 160 240 0 0 {name=x2}
