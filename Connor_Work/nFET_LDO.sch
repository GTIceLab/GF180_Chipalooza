v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -0 -40 0 40 {lab=VOUT_VDD}
N -70 70 -40 70 {lab=VLEAK}
N -70 -70 -40 -70 {lab=VFG}
N -0 -130 -0 -100 {lab=VIN_VDD}
N 0 100 -0 130 {lab=GND}
N -0 70 30 70 {lab=GND}
N 30 70 30 100 {lab=GND}
N 0 100 30 100 {lab=GND}
N -0 -70 30 -70 {lab=VIN_VDD}
N 30 -100 30 -70 {lab=VIN_VDD}
N 0 -100 30 -100 {lab=VIN_VDD}
N -0 -0 30 -0 {lab=VOUT_VDD}
N -160 -70 -130 -70 {lab=VG_BIAS}
N 280 -60 310 -60 {lab=#net1}
N 370 -60 400 -60 {lab=VFG}
N 240 -120 240 -90 {lab=VDD}
N 210 -60 240 -60 {lab=VDD}
N 210 -90 210 -60 {lab=VDD}
N 210 -90 240 -90 {lab=VDD}
N 240 -30 240 0 {lab=#net2}
N 240 60 240 90 {lab=GND}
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
C {symbols/pfet_03v3.sym} 260 -60 0 1 {name=M3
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
C {res.sym} 340 -60 1 0 {name=R1
value=1k
footprint=1206
device=resistor
m=1}
C {lab_wire.sym} 400 -60 2 0 {name=p6 sig_type=std_logic lab=VFG}
C {lab_wire.sym} 240 -120 2 0 {name=p7 sig_type=std_logic lab=VDD}
C {isource.sym} 240 30 0 0 {name=I0 value=1m}
C {lab_wire.sym} 240 90 2 0 {name=p8 sig_type=std_logic lab=GND}
C {lab_wire.sym} -50 -70 0 0 {name=p9 sig_type=std_logic lab=VFG}
