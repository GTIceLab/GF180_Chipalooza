v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 120 -160 120 -140 {lab=AB[0:11]}
N 100 -160 100 -140 {lab=A[0:11]}
N 80 -160 80 -140 {lab=GND}
N 100 -300 100 -280 {lab=VINJ}
N 80 -300 80 -280 {lab=VTUN}
N 60 -300 60 -280 {lab=VDD}
N 120 -300 120 -280 {lab=VD}
N 0 -220 20 -220 {lab=VREF}
N 120 -40 120 -20 {lab=VBIAS}
N 100 -40 100 -20 {lab=VINJ}
N 60 -40 60 -20 {lab=VDD}
N 80 -40 80 -20 {lab=VTUN}
N -0 40 20 40 {lab=VG}
N 0 60 20 60 {lab=VD}
N 160 50 280 50 {lab=#net1}
N 220 -10 280 -10 {lab=VFG}
N 380 -60 380 -40 {lab=VDD}
N 380 80 380 100 {lab=GND}
N 360 90 360 110 {lab=VBIAS}
N 70 100 70 120 {lab=GND}
N 90 100 90 120 {lab=PROG}
N 110 100 110 120 {lab=RUN}
N 480 20 540 20 {lab=VOUT}
N 400 -220 510 -220 {lab=VOUT}
N -140 -220 -110 -220 {lab=VDD}
N -140 -200 -110 -200 {lab=GND}
N -140 -10 -110 -10 {lab=VOUT}
N -140 -180 -110 -180 {lab=VTUN}
N -140 -160 -110 -160 {lab=VINJ}
N -140 -140 -110 -140 {lab=VD}
N -140 -40 -110 -40 {lab=VREF}
N -140 -240 -110 -240 {lab=VBIAS}
N -140 -280 -110 -280 {lab=A[0:11]}
N -140 -260 -110 -260 {lab=AB[0:11]}
N -140 -60 -110 -60 {lab=VG}
N -140 -120 -110 -120 {lab=PROG}
N -140 -100 -110 -100 {lab=RUN}
N -140 -80 -110 -80 {lab=VFG}
N 170 -220 340 -220 {lab=VFG}
N 220 -220 220 -10 {lab=VFG}
N 510 -220 510 20 {lab=VOUT}
N 600 -280 630 -280 {lab=#net2}
N 690 -280 720 -280 {lab=VFG}
N 560 -340 560 -310 {lab=VDD}
N 530 -280 560 -280 {lab=VDD}
N 530 -310 530 -280 {lab=VDD}
N 530 -310 560 -310 {lab=VDD}
N 560 -250 560 -220 {lab=#net3}
N 560 -160 560 -130 {lab=#net4}
C {Connor_Work/QDAC_Bit.sym} 40 -180 0 0 {name=x[1:12]}
C {lab_wire.sym} 120 -140 3 0 {name=p6 sig_type=std_logic lab=AB[0:11]}
C {lab_wire.sym} 100 -140 3 0 {name=p4 sig_type=std_logic lab=A[0:11]}
C {lab_wire.sym} 80 -140 3 0 {name=p5 sig_type=std_logic lab=GND}
C {lab_wire.sym} 0 -220 0 0 {name=p10 sig_type=std_logic lab=VREF}
C {lab_wire.sym} 100 -300 1 0 {name=p13 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 80 -300 1 0 {name=p14 sig_type=std_logic lab=VTUN}
C {lab_wire.sym} 60 -300 1 0 {name=p15 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 120 -300 1 0 {name=p16 sig_type=std_logic lab=VD}
C {Connor_Work/FG_Voltage_Ref.sym} 40 100 0 0 {name=x13}
C {lab_wire.sym} 120 -40 1 0 {name=p97 sig_type=std_logic lab=VBIAS}
C {lab_wire.sym} 100 -40 1 0 {name=p98 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 80 -40 1 0 {name=p99 sig_type=std_logic lab=VTUN}
C {lab_wire.sym} 60 -40 1 0 {name=p100 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 0 40 0 0 {name=p101 sig_type=std_logic lab=VG}
C {lab_wire.sym} 0 60 0 0 {name=p102 sig_type=std_logic lab=VD}
C {Connor_Work/QDAC_Buffer.sym} 380 20 0 0 {name=x14}
C {symbols/cap_nmos_03v3.sym} 370 -220 3 0 {name=C1
W=1e-6
L=1e-6
model=cap_nmos_03v3
spiceprefix=X
m=1}
C {lab_wire.sym} 70 120 3 0 {name=p103 sig_type=std_logic lab=GND}
C {lab_wire.sym} 90 120 3 0 {name=p104 sig_type=std_logic lab=PROG}
C {lab_wire.sym} 110 120 3 0 {name=p105 sig_type=std_logic lab=RUN}
C {lab_wire.sym} 380 -60 1 0 {name=p106 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 380 100 3 0 {name=p107 sig_type=std_logic lab=GND}
C {lab_wire.sym} 360 110 3 0 {name=p108 sig_type=std_logic lab=VBIAS}
C {lab_wire.sym} 540 20 2 0 {name=p109 sig_type=std_logic lab=VOUT}
C {iopin.sym} -140 -220 2 0 {name=p111 lab=VDD}
C {opin.sym} -110 -10 0 0 {name=p112 lab=VOUT}
C {iopin.sym} -140 -200 2 0 {name=p113 lab=GND}
C {iopin.sym} -140 -180 2 0 {name=p114 lab=VTUN}
C {iopin.sym} -140 -160 2 0 {name=p115 lab=VINJ}
C {iopin.sym} -140 -140 2 0 {name=p116 lab=VD}
C {ipin.sym} -140 -40 0 0 {name=p117 lab=VREF}
C {lab_wire.sym} -110 -180 2 0 {name=p118 sig_type=std_logic lab=VTUN}
C {lab_wire.sym} -110 -160 2 0 {name=p119 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -110 -140 2 0 {name=p120 sig_type=std_logic lab=VD}
C {lab_wire.sym} -110 -40 2 0 {name=p121 sig_type=std_logic lab=VREF}
C {lab_wire.sym} -140 -10 0 0 {name=p122 sig_type=std_logic lab=VOUT}
C {lab_wire.sym} -110 -200 2 0 {name=p123 sig_type=std_logic lab=GND}
C {lab_wire.sym} -110 -220 2 0 {name=p124 sig_type=std_logic lab=VDD}
C {iopin.sym} -140 -240 2 0 {name=p125 lab=VBIAS}
C {lab_wire.sym} -110 -240 2 0 {name=p126 sig_type=std_logic lab=VBIAS}
C {iopin.sym} -140 -280 2 0 {name=p127 lab=A[0:11]}
C {lab_wire.sym} -110 -280 2 0 {name=p128 sig_type=std_logic lab=A[0:11]}
C {iopin.sym} -140 -260 2 0 {name=p129 lab=AB[0:11]}
C {lab_wire.sym} -110 -260 2 0 {name=p130 sig_type=std_logic lab=AB[0:11]}
C {iopin.sym} -140 -60 2 0 {name=p131 lab=VG}
C {lab_wire.sym} -110 -60 2 0 {name=p132 sig_type=std_logic lab=VG}
C {iopin.sym} -140 -120 2 0 {name=p133 lab=PROG}
C {lab_wire.sym} -110 -120 2 0 {name=p134 sig_type=std_logic lab=PROG}
C {iopin.sym} -140 -100 2 0 {name=p135 lab=RUN}
C {lab_wire.sym} -110 -100 2 0 {name=p136 sig_type=std_logic lab=RUN}
C {iopin.sym} -140 -80 2 0 {name=p137 lab=VFG}
C {lab_wire.sym} -110 -80 2 0 {name=p138 sig_type=std_logic lab=VFG}
C {symbols/pfet_03v3.sym} 580 -280 0 1 {name=M1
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
C {res.sym} 660 -280 1 0 {name=R1
value=1k
footprint=1206
device=resistor
m=1}
C {lab_wire.sym} 720 -280 2 0 {name=p1 sig_type=std_logic lab=VFG}
C {lab_wire.sym} 220 -220 0 0 {name=p2 sig_type=std_logic lab=VFG}
C {lab_wire.sym} 560 -340 2 0 {name=p3 sig_type=std_logic lab=VDD}
C {isource.sym} 560 -190 0 0 {name=I0 value=1m}
C {lab_wire.sym} 560 -130 2 0 {name=p7 sig_type=std_logic lab=GND}
