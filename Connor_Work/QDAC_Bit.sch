v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 180 -20 240 -20 {lab=#net1}
N 210 20 240 20 {lab=VREF}
N 80 -100 80 -70 {lab=VDD}
N 100 -100 100 -70 {lab=VTUN}
N 120 -100 120 -70 {lab=VINJ}
N 100 30 100 60 {lab=VD}
N 120 30 120 60 {lab=GND}
N 0 -20 30 -20 {lab=VREF}
N 310 60 310 90 {lab=GND}
N 350 60 350 90 {lab=ABAR}
N 310 -90 310 -60 {lab=VDD}
N 350 -90 350 -60 {lab=A}
N 420 0 460 0 {lab=#net2}
N 520 0 550 0 {lab=VBIT}
N -70 -210 -40 -210 {lab=VDD}
N -70 -190 -40 -190 {lab=GND}
N -70 -80 -40 -80 {lab=VBIT}
N -70 -170 -40 -170 {lab=VTUN}
N -70 -150 -40 -150 {lab=VINJ}
N -70 -130 -40 -130 {lab=VD}
N -70 -110 -40 -110 {lab=VREF}
N -70 -230 -40 -230 {lab=ABAR}
N -70 -250 -40 -250 {lab=A}
C {Connor_Work/DC_FG_Voltage.sym} 180 10 0 0 {name=x1}
C {Connor_Work/SPDT_Tgate.sym} 270 0 0 1 {name=x2}
C {symbols/cap_nmos_03v3.sym} 490 0 1 0 {name=C1
W=1e-6
L=1e-6
model=cap_nmos_03v3
spiceprefix=X
m=1}
C {lab_wire.sym} 0 -20 0 0 {name=p1 sig_type=std_logic lab=VREF}
C {lab_wire.sym} 100 60 3 0 {name=p4 sig_type=std_logic lab=VD}
C {lab_wire.sym} 120 60 3 0 {name=p5 sig_type=std_logic lab=GND}
C {lab_wire.sym} 80 -100 1 0 {name=p6 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 100 -100 1 0 {name=p7 sig_type=std_logic lab=VTUN}
C {lab_wire.sym} 120 -100 1 0 {name=p8 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 210 20 0 0 {name=p9 sig_type=std_logic lab=VREF}
C {lab_wire.sym} 310 -90 1 0 {name=p10 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 350 -90 1 0 {name=p11 sig_type=std_logic lab=A}
C {lab_wire.sym} 310 90 3 0 {name=p12 sig_type=std_logic lab=GND}
C {lab_wire.sym} 350 90 3 0 {name=p13 sig_type=std_logic lab=ABAR}
C {lab_wire.sym} 550 0 2 0 {name=p14 sig_type=std_logic lab=VBIT}
C {iopin.sym} -70 -210 2 0 {name=p20 lab=VDD}
C {opin.sym} -40 -80 0 0 {name=p22 lab=VBIT}
C {iopin.sym} -70 -190 2 0 {name=p23 lab=GND}
C {iopin.sym} -70 -170 2 0 {name=p2 lab=VTUN}
C {iopin.sym} -70 -150 2 0 {name=p3 lab=VINJ}
C {iopin.sym} -70 -130 2 0 {name=p15 lab=VD}
C {ipin.sym} -70 -110 0 0 {name=p16 lab=VREF}
C {lab_wire.sym} -40 -170 2 0 {name=p17 sig_type=std_logic lab=VTUN}
C {lab_wire.sym} -40 -150 2 0 {name=p18 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -40 -130 2 0 {name=p19 sig_type=std_logic lab=VD}
C {lab_wire.sym} -40 -110 2 0 {name=p21 sig_type=std_logic lab=VREF}
C {lab_wire.sym} -70 -80 0 0 {name=p24 sig_type=std_logic lab=VBIT}
C {lab_wire.sym} -40 -190 2 0 {name=p26 sig_type=std_logic lab=GND}
C {lab_wire.sym} -40 -210 2 0 {name=p27 sig_type=std_logic lab=VDD}
C {iopin.sym} -70 -230 2 0 {name=p25 lab=ABAR}
C {lab_wire.sym} -40 -230 2 0 {name=p28 sig_type=std_logic lab=ABAR}
C {iopin.sym} -70 -250 2 0 {name=p29 lab=A}
C {lab_wire.sym} -40 -250 2 0 {name=p30 sig_type=std_logic lab=A}
