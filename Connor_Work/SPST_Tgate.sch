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
N 130 -60 170 -60 {lab=Y}
N 170 -60 170 60 {lab=Y}
N 140 60 170 60 {lab=Y}
N 100 -130 100 -100 {lab=V1}
N 110 100 110 130 {lab=B}
N 0 0 30 0 {lab=X}
N 170 0 200 0 {lab=Y}
N 100 -60 100 -50 {lab=VDD}
N 90 -50 100 -50 {lab=VDD}
N 90 -50 90 -30 {lab=VDD}
N 110 50 110 60 {lab=GND}
N 110 50 120 50 {lab=GND}
N 120 30 120 50 {lab=GND}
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
C {iopin.sym} 90 -30 1 0 {name=p20 lab=VDD}
C {ipin.sym} 100 -130 1 0 {name=p21 lab=A}
C {opin.sym} 200 0 0 0 {name=p22 lab=Y}
C {iopin.sym} 120 30 3 0 {name=p23 lab=GND}
C {ipin.sym} 110 130 3 0 {name=p25 lab=B}
C {ipin.sym} 0 0 0 0 {name=p26 lab=X}
