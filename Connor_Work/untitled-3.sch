v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 30 -60 70 -60 {lab=X}
N 30 -60 30 60 {lab=X}
N 30 60 80 60 {lab=X}
N 130 -60 170 -60 {lab=A}
N 170 -60 170 60 {lab=A}
N 140 60 170 60 {lab=A}
N 100 -130 100 -100 {lab=A}
N 110 100 110 130 {lab=B}
N 0 0 30 0 {lab=X}
N 170 0 200 0 {lab=A}
N 110 30 110 60 {lab=GND}
N 100 -60 100 -30 {lab=VDD}
C {symbols/pfet_03v3.sym} 100 -80 1 0 {name=M1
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
C {symbols/nfet_03v3.sym} 110 80 3 0 {name=M2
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
model=nfet_03v3
spiceprefix=X
}
C {lab_wire.sym} 100 -130 0 0 {name=p1 sig_type=std_logic lab=A}
C {lab_wire.sym} 110 130 2 0 {name=p2 sig_type=std_logic lab=B}
C {lab_wire.sym} 0 0 0 0 {name=p3 sig_type=std_logic lab=X}
C {lab_wire.sym} 200 0 2 0 {name=p4 sig_type=std_logic lab=Y}
C {lab_wire.sym} 100 -30 2 0 {name=p5 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 110 30 0 0 {name=p6 sig_type=std_logic lab=GND}
