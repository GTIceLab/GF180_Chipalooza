v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 220 -50 220 40 {lab=VOUT_VDD}
N 80 70 100 70 {lab=#net1}
N 160 40 160 70 {lab=VOUT_VDD}
N 160 40 220 40 {lab=VOUT_VDD}
N 40 -80 40 40 {lab=#net2}
N 40 -80 100 -80 {lab=#net2}
N 160 -80 180 -80 {lab=#net3}
N 40 -140 70 -140 {lab=VIN_VDD}
N 70 -140 70 -110 {lab=VIN_VDD}
N 40 -110 70 -110 {lab=VIN_VDD}
N 40 -170 40 -140 {lab=VIN_VDD}
N 220 -110 250 -110 {lab=VIN_VDD}
N 250 -110 250 -80 {lab=VIN_VDD}
N 220 -80 250 -80 {lab=VIN_VDD}
N 220 -140 220 -110 {lab=VIN_VDD}
N -30 -110 -0 -110 {lab=#net4}
N 190 70 220 70 {lab=GND}
N 190 70 190 100 {lab=GND}
N 190 100 220 100 {lab=GND}
N 220 100 220 130 {lab=GND}
N 10 70 40 70 {lab=GND}
N 10 70 10 100 {lab=GND}
N 10 100 40 100 {lab=GND}
N 40 100 40 130 {lab=GND}
N 220 0 250 0 {lab=VOUT_VDD}
N 260 70 290 70 {lab=VLEAK}
N -120 -110 -90 -110 {lab=VG_BIAS}
N -120 -0 -90 0 {lab=GND}
N -120 -20 -90 -20 {lab=VIN_VDD}
N -120 -40 -90 -40 {lab=VLEAK}
N -120 -60 -90 -60 {lab=VG_BIAS}
N -120 30 -90 30 {lab=VOUT_VDD}
C {symbols/nfet_03v3.sym} 200 -80 0 0 {name=M1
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
C {symbols/nfet_03v3.sym} 60 70 0 1 {name=M2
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
C {symbols/pfet_03v3.sym} 20 -110 0 0 {name=M3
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
C {symbols/nfet_03v3.sym} 240 70 0 1 {name=M4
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
C {symbols/cap_nmos_03v3.sym} 130 70 1 0 {name=C1
W=1e-6
L=1e-6
model=cap_nmos_03v3
spiceprefix=X
m=1}
C {symbols/cap_nmos_03v3.sym} 130 -80 1 0 {name=C2
W=1e-6
L=1e-6
model=cap_nmos_03v3
spiceprefix=X
m=1}
C {lab_wire.sym} 220 -140 0 0 {name=p1 sig_type=std_logic lab=VIN_VDD}
C {lab_wire.sym} 40 -170 0 0 {name=p2 sig_type=std_logic lab=VIN_VDD}
C {lab_wire.sym} 40 130 2 0 {name=p3 sig_type=std_logic lab=GND}
C {lab_wire.sym} 220 130 2 0 {name=p4 sig_type=std_logic lab=GND}
C {lab_wire.sym} 250 0 2 0 {name=p5 sig_type=std_logic lab=VOUT_VDD}
C {lab_wire.sym} 290 70 2 0 {name=p6 sig_type=std_logic lab=VLEAK}
C {symbols/cap_nmos_03v3.sym} -60 -110 3 0 {name=C3
W=1e-6
L=1e-6
model=cap_nmos_03v3
spiceprefix=X
m=1}
C {lab_wire.sym} -120 -110 0 0 {name=p7 sig_type=std_logic lab=VG_BIAS}
C {ipin.sym} -120 -60 0 0 {name=p8 lab=VG_BIAS}
C {ipin.sym} -120 -40 0 0 {name=p9 lab=VLEAK}
C {iopin.sym} -120 -20 2 0 {name=p10 lab=VIN_VDD}
C {iopin.sym} -120 0 2 0 {name=p11 lab=GND}
C {opin.sym} -90 30 0 0 {name=p12 lab=VOUT_VDD}
C {lab_wire.sym} -90 -60 2 0 {name=p13 sig_type=std_logic lab=VG_BIAS}
C {lab_wire.sym} -90 -40 2 0 {name=p14 sig_type=std_logic lab=VLEAK}
C {lab_wire.sym} -90 -20 2 0 {name=p15 sig_type=std_logic lab=VIN_VDD}
C {lab_wire.sym} -90 0 2 0 {name=p16 sig_type=std_logic lab=GND}
C {lab_wire.sym} -120 30 0 0 {name=p17 sig_type=std_logic lab=VOUT_VDD}
