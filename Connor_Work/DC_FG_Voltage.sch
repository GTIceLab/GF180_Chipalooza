v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -140 -260 -110 -260 {lab=VDD}
N -140 -240 -110 -240 {lab=GND}
N -140 -130 -110 -130 {lab=VOUT}
N 260 -90 260 -60 {lab=VDD}
N 260 60 260 90 {lab=GND}
N 240 70 240 100 {lab=VBIAS}
N 280 -160 390 -160 {lab=VOUT}
N 390 -160 390 0 {lab=VOUT}
N 20 -30 160 -30 {lab=#net1}
N 60 -80 60 -30 {lab=#net1}
N 60 -170 60 -140 {lab=VTUN}
N -20 -90 -20 -60 {lab=VINJ}
N -20 0 -20 30 {lab=VD}
N -50 -30 -20 -30 {lab=VINJ}
N 130 30 160 30 {lab=VREF}
N 120 -160 220 -160 {lab=#net1}
N 120 -160 120 -30 {lab=#net1}
N 360 0 420 0 {lab=VOUT}
N -140 -220 -110 -220 {lab=VTUN}
N -140 -200 -110 -200 {lab=VINJ}
N -140 -180 -110 -180 {lab=VD}
N -140 -160 -110 -160 {lab=VREF}
N -140 -280 -110 -280 {lab=VBIAS}
C {iopin.sym} -140 -260 2 0 {name=p20 lab=VDD}
C {opin.sym} -110 -130 0 0 {name=p22 lab=VOUT}
C {iopin.sym} -140 -240 2 0 {name=p23 lab=GND}
C {Connor_Work/DCFGVolt_Buffer.sym} 260 0 0 0 {name=x1}
C {symbols/cap_nmos_03v3.sym} 250 -160 3 0 {name=C1
W=1e-6
L=1e-6
model=cap_nmos_03v3
spiceprefix=X
m=1}
C {symbols/pfet_03v3.sym} 0 -30 2 0 {name=M1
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
C {symbols/cap_nmos_03v3.sym} 60 -110 0 0 {name=C2
W=1e-6
L=1e-6
model=cap_nmos_03v3
spiceprefix=X
m=1}
C {lab_wire.sym} 60 -170 1 0 {name=p1 sig_type=std_logic lab=VTUN}
C {lab_wire.sym} -20 -90 1 0 {name=p2 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -20 30 3 0 {name=p3 sig_type=std_logic lab=VD}
C {lab_wire.sym} 420 0 2 0 {name=p4 sig_type=std_logic lab=VOUT}
C {lab_wire.sym} 130 30 0 0 {name=p5 sig_type=std_logic lab=VREF}
C {lab_wire.sym} 240 100 3 0 {name=p6 sig_type=std_logic lab=VBIAS}
C {lab_wire.sym} 260 90 3 0 {name=p7 sig_type=std_logic lab=GND}
C {lab_wire.sym} 260 -90 1 0 {name=p8 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -50 -30 0 0 {name=p9 sig_type=std_logic lab=VINJ}
C {iopin.sym} -140 -220 2 0 {name=p10 lab=VTUN}
C {iopin.sym} -140 -200 2 0 {name=p11 lab=VINJ}
C {iopin.sym} -140 -180 2 0 {name=p12 lab=VD}
C {ipin.sym} -140 -160 0 0 {name=p13 lab=VREF}
C {lab_wire.sym} -110 -220 2 0 {name=p14 sig_type=std_logic lab=VTUN}
C {lab_wire.sym} -110 -200 2 0 {name=p15 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -110 -180 2 0 {name=p16 sig_type=std_logic lab=VD}
C {lab_wire.sym} -110 -160 2 0 {name=p19 sig_type=std_logic lab=VREF}
C {lab_wire.sym} -140 -130 0 0 {name=p24 sig_type=std_logic lab=VOUT}
C {lab_wire.sym} -110 -240 2 0 {name=p26 sig_type=std_logic lab=GND}
C {lab_wire.sym} -110 -260 2 0 {name=p27 sig_type=std_logic lab=VDD}
C {iopin.sym} -140 -280 2 0 {name=p17 lab=VBIAS}
C {lab_wire.sym} -110 -280 2 0 {name=p18 sig_type=std_logic lab=VBIAS}
