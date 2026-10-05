v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 90 -50 90 50 {lab=X}
N 90 -160 90 -130 {lab=A}
N 120 -170 120 -140 {lab=#net1}
N 120 -40 120 -10 {lab=#net2}
N 120 10 120 40 {lab=#net3}
N 120 140 120 170 {lab=#net4}
N 90 130 90 160 {lab=#net5}
N 0 90 30 90 {lab=X}
N 0 -90 30 -90 {lab=X}
N 150 -90 180 -90 {lab=Y}
N 150 90 180 90 {lab=Z}
N 0 -90 -0 90 {lab=X}
N -30 -0 -0 -0 {lab=X}
C {SPST_Tgate.sym} 90 -90 0 0 {name=x1}
C {SPST_Tgate.sym} 90 90 0 0 {name=x2}
C {ipin.sym} -30 0 0 0 {name=p26 lab=X}
C {opin.sym} 180 -90 0 0 {name=p22 lab=Y}
C {opin.sym} 180 90 0 0 {name=p1 lab=Z}
C {ipin.sym} 90 0 0 0 {name=p2 lab=B}
C {ipin.sym} 90 -160 1 0 {name=p3 lab=A}
C {iopin.sym} 120 -170 3 0 {name=p20 lab=GND}
C {iopin.sym} 120 170 1 0 {name=p4 lab=VDD}
C {lab_wire.sym} 90 160 3 0 {name=p5 sig_type=std_logic lab=A}
C {lab_wire.sym} 120 -10 1 0 {name=p6 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 120 10 3 0 {name=p7 sig_type=std_logic lab=GND}
