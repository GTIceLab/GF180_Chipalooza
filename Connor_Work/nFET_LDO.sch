v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -0 -40 0 40 {lab=VOUT_VDD}
N -70 70 -40 70 {lab=VLEAK}
N -70 -70 -40 -70 {lab=#net1}
N -0 -130 -0 -100 {lab=VIN_VDD}
N 0 100 -0 130 {lab=GND}
N -0 70 30 70 {lab=GND}
N 30 70 30 100 {lab=GND}
N 0 100 30 100 {lab=GND}
N -0 -70 30 -70 {lab=VIN_VDD}
N 30 -100 30 -70 {lab=VIN_VDD}
N 0 -100 30 -100 {lab=VIN_VDD}
N -0 -0 30 -0 {lab=VOUT_VDD}
N -160 -70 -130 -70 {lab=#net2}
C {symbols/nfet_03v3.sym} -20 -70 0 0 {name=M1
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
C {symbols/nfet_03v3.sym} -20 70 0 0 {name=M2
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
C {ipin.sym} -160 -70 0 0 {name=p1 lab=VG_BIAS}
C {ipin.sym} -70 70 0 0 {name=p2 lab=VLEAK}
C {iopin.sym} 0 -130 3 0 {name=p3 lab=VIN_VDD}
C {iopin.sym} 0 130 1 0 {name=p4 lab=GND}
C {opin.sym} 30 0 0 0 {name=p5 lab=VOUT_VDD}
C {symbols/cap_nmos_03v3.sym} -100 -70 3 0 {name=C2
W=1e-6
L=1e-6
model=cap_nmos_03v3
spiceprefix=X
m=1}
