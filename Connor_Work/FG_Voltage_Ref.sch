v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 160 20 200 20 {lab=#net1}
N 160 20 160 140 {lab=#net1}
N 160 140 440 140 {lab=#net1}
N 440 -10 440 140 {lab=#net1}
N 280 60 280 90 {lab=VBIAS}
N 300 50 300 80 {lab=GND}
N 100 -40 200 -40 {lab=#net2}
N 100 -40 100 -0 {lab=#net2}
N 100 60 100 120 {lab=#net3}
N 0 190 40 190 {lab=RUN}
N 0 230 40 230 {lab=GND}
N 160 190 190 190 {lab=PROG}
N 160 230 190 230 {lab=VDD}
N 300 -100 300 -70 {lab=VDD}
N 100 -230 100 -40 {lab=#net2}
N 100 -190 200 -190 {lab=#net2}
N 240 -160 240 -130 {lab=VD}
N 100 -320 100 -290 {lab=VDD}
N 240 -250 240 -220 {lab=VINJ}
N 400 -10 470 -10 {lab=#net1}
N 80 300 80 330 {lab=GND}
N 120 300 120 330 {lab=VG}
N -30 -200 -0 -200 {lab=VDD}
N -30 -180 -0 -180 {lab=GND}
N -30 -160 -0 -160 {lab=RUN}
N -30 -140 -0 -140 {lab=PROG}
N -30 -120 -0 -120 {lab=VG}
N -30 -100 -0 -100 {lab=VINJ}
N -30 -80 0 -80 {lab=VTUN}
N -30 -60 -0 -60 {lab=VD}
N -30 -10 0 -10 {lab=VREF}
N 240 -190 270 -190 {lab=VINJ}
N -30 -40 0 -40 {lab=VBIAS}
C {DC_FG_Voltage.sym} 300 -10 0 0 {name=x1}
C {symbols/cap_nmos_03v3.sym} 100 -260 0 0 {name=C1
W=1e-6
L=1e-6
model=cap_nmos_03v3
spiceprefix=X
m=1}
C {symbols/cap_nmos_03v3.sym} 100 30 2 0 {name=C2
W=1e-6
L=1e-6
model=cap_nmos_03v3
spiceprefix=X
m=1}
C {symbols/pfet_03v3.sym} 220 -190 0 0 {name=M1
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
C {SPDT_Tgate.sym} 100 270 1 0 {name=x2}
C {iopin.sym} -30 -200 2 0 {name=p20 lab=VDD}
C {iopin.sym} -30 -180 2 0 {name=p1 lab=GND}
C {iopin.sym} -30 -160 2 0 {name=p2 lab=RUN}
C {iopin.sym} -30 -140 2 0 {name=p3 lab=PROG}
C {opin.sym} 0 -10 0 0 {name=p22 lab=VREF}
C {iopin.sym} -30 -120 2 0 {name=p4 lab=VG}
C {iopin.sym} -30 -100 2 0 {name=p5 lab=VINJ}
C {iopin.sym} -30 -80 2 0 {name=p6 lab=VTUN}
C {iopin.sym} -30 -60 2 0 {name=p7 lab=VD}
C {lab_wire.sym} 0 -200 2 0 {name=p8 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 100 -320 0 0 {name=p9 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 300 -100 0 0 {name=p10 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 190 230 2 0 {name=p11 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 0 230 0 0 {name=p12 sig_type=std_logic lab=GND}
C {lab_wire.sym} 0 -180 2 0 {name=p13 sig_type=std_logic lab=GND}
C {lab_wire.sym} 300 80 3 0 {name=p14 sig_type=std_logic lab=GND}
C {lab_wire.sym} 0 -100 2 0 {name=p15 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 270 -190 2 0 {name=p16 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 240 -250 2 0 {name=p17 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 0 -60 2 0 {name=p18 sig_type=std_logic lab=VD}
C {lab_wire.sym} 240 -130 2 0 {name=p19 sig_type=std_logic lab=VD}
C {lab_wire.sym} 280 90 3 0 {name=p21 sig_type=std_logic lab=VBIAS}
C {iopin.sym} -30 -40 2 0 {name=p23 lab=VBIAS}
C {lab_wire.sym} 0 -40 2 0 {name=p24 sig_type=std_logic lab=VBIAS}
C {lab_wire.sym} 0 -80 2 0 {name=p25 sig_type=std_logic lab=VTUN}
C {lab_wire.sym} 0 -120 2 0 {name=p26 sig_type=std_logic lab=VG}
C {lab_wire.sym} 0 -140 2 0 {name=p27 sig_type=std_logic lab=PROG}
C {lab_wire.sym} 0 -160 2 0 {name=p28 sig_type=std_logic lab=RUN}
C {lab_wire.sym} 0 190 0 0 {name=p29 sig_type=std_logic lab=RUN}
C {lab_wire.sym} 190 190 2 0 {name=p30 sig_type=std_logic lab=PROG}
C {lab_wire.sym} 80 330 3 0 {name=p31 sig_type=std_logic lab=GND}
C {lab_wire.sym} 120 330 3 0 {name=p32 sig_type=std_logic lab=VG}
C {lab_wire.sym} -30 -10 0 0 {name=p33 sig_type=std_logic lab=VREF}
C {lab_wire.sym} 470 -10 2 0 {name=p34 sig_type=std_logic lab=VREF}
