v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -500 -180 -500 -170 {lab=#net1}
N -500 -180 -420 -180 {lab=#net1}
N -420 -190 -420 -180 {lab=#net1}
N -420 -180 -340 -180 {lab=#net1}
N -340 -180 -340 -170 {lab=#net1}
N -340 -110 -340 -70 {lab=#net2}
N -500 -110 -500 -70 {lab=#net3}
N -420 -270 -420 -250 {lab=VDD}
N -480 -220 -460 -220 {lab=Ibias}
N -420 -220 -380 -220 {lab=VDD}
N -380 -140 -340 -140 {lab=VDD}
N -500 -140 -460 -140 {lab=VDD}
N -540 -40 -500 -40 {lab=GND}
N -340 -40 -300 -40 {lab=GND}
N -460 -40 -380 -40 {lab=#net3}
N -500 -90 -420 -90 {lab=#net3}
N -420 -90 -420 -40 {lab=#net3}
N -560 -140 -540 -140 {lab=Vn}
N -300 -140 -280 -140 {lab=Vref}
N -340 -90 -280 -90 {lab=#net2}
N 180 -40 220 -40 {lab=GND}
N -280 -90 -240 -90 {lab=#net2}
N -240 -90 -240 -40 {lab=#net2}
N 180 -180 180 -70 {lab=Vout}
N 180 -270 180 -240 {lab=VDD}
N 180 -210 210 -210 {lab=VDD}
N 210 -210 220 -210 {lab=VDD}
N 120 -210 140 -210 {lab=Ibias}
N -240 -40 -120 -40 {lab=#net2}
N -640 -270 -640 -250 {lab=VDD}
N -680 -220 -640 -220 {lab=VDD}
N -600 -220 -580 -220 {lab=Ibias}
N -580 -220 -580 -170 {lab=Ibias}
N -640 -170 -580 -170 {lab=Ibias}
N -640 -190 -640 -170 {lab=Ibias}
N -580 -220 -480 -220 {lab=Ibias}
N -640 -170 -640 -150 {lab=Ibias}
N 180 -130 220 -130 {lab=Vout}
N -120 -40 140 -40 {lab=#net2}
N -240 -90 -130 -90 {lab=#net2}
N -70 -90 -30 -90 {lab=#net4}
N -120 -160 -90 -160 {lab=RST}
N -50 -130 -50 -90 {lab=#net4}
N -50 -160 -10 -160 {lab=GND}
N 110 -130 180 -130 {lab=Vout}
N 110 -190 110 -130 {lab=Vout}
N -30 -90 30 -90 {lab=#net4}
N 90 -90 180 -90 {lab=Vout}
N 90 -190 110 -190 {lab=Vout}
N -50 -190 30 -190 {lab=ccr}
N -510 -290 -510 -220 {lab=Ibias}
N -510 -290 130 -290 {lab=Ibias}
N 130 -290 130 -210 {lab=Ibias}
N -500 -10 -500 20 {lab=GND}
N -540 -40 -540 -0 {lab=GND}
N -540 -0 -500 -0 {lab=GND}
N -340 -10 -340 20 {lab=GND}
N -300 -40 -300 -0 {lab=GND}
N -340 -0 -300 -0 {lab=GND}
N 180 -10 180 20 {lab=GND}
N 220 -40 220 -0 {lab=GND}
N 180 0 220 0 {lab=GND}
N -100 -130 -100 -110 {lab=GND}
C {gf180mcu_fd_pr/pfet_03v3.sym} -520 -140 0 0 {name=M1
L=.7u
W=63.2u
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
C {gf180mcu_fd_pr/nfet_03v3.sym} -480 -40 0 1 {name=M2
L=1u
W=11.5u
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
C {gf180mcu_fd_pr/pfet_03v3.sym} -320 -140 0 1 {name=M3
L=.7u
W=63.2u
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
C {gf180mcu_fd_pr/pfet_03v3.sym} -440 -220 0 0 {name=M4
L=1u
W=76.4u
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
C {gf180mcu_fd_pr/nfet_03v3.sym} -360 -40 0 0 {name=M5
L=1u
W=11.5u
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
C {lab_wire.sym} -420 -270 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -380 -140 0 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -460 -140 0 1 {name=p3 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -280 -140 0 1 {name=p4 sig_type=std_logic lab=Vref}
C {lab_wire.sym} -560 -140 0 0 {name=p5 sig_type=std_logic lab=Vn}
C {gf180mcu_fd_pr/nfet_03v3.sym} 160 -40 0 0 {name=M6
L=.5u
W=48u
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
C {gf180mcu_fd_pr/pfet_03v3.sym} 160 -210 0 0 {name=M7
L=1u
W=9.55u
nf=1
m=20
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {lab_wire.sym} 180 -270 0 0 {name=p6 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 220 -210 0 1 {name=p7 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -380 -220 0 1 {name=p8 sig_type=std_logic lab=VDD}
C {gf180mcu_fd_pr/pfet_03v3.sym} -620 -220 0 1 {name=M8
L=1u
W=15.28u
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
C {lab_wire.sym} -640 -270 0 1 {name=p11 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -680 -220 0 0 {name=p12 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -640 -150 2 1 {name=p13 sig_type=std_logic lab=Ibias}
C {lab_wire.sym} 220 -130 0 1 {name=p14 sig_type=std_logic lab=Vout}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/cap_mim_2f0fF.sym} 60 -90 1 1 {name=C1
W=11e-6
L=11e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gf180mcu_fd_pr/nfet_03v3.sym} -70 -160 0 0 {name=M9
L=.28u
W=2u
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
C {lab_wire.sym} -120 -160 0 0 {name=p15 sig_type=std_logic lab=RST}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/cap_mim_2f0fF.sym} 60 -190 1 1 {name=C2
W=25e-6
L=25e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {lab_wire.sym} -20 -190 3 1 {name=p9 sig_type=std_logic lab=ccr}
C {lab_wire.sym} -340 20 2 0 {name=p10 sig_type=std_logic lab=GND}
C {lab_wire.sym} -500 20 2 1 {name=p16 sig_type=std_logic lab=GND}
C {lab_wire.sym} 180 20 2 1 {name=p17 sig_type=std_logic lab=GND}
C {ipin.sym} -810 -240 0 0 {name=p18 lab=Vref}
C {ipin.sym} -810 -220 0 0 {name=p19 lab=Vn}
C {ipin.sym} -810 -200 0 0 {name=p20 lab=Ibias}
C {ipin.sym} -810 -180 0 0 {name=p21 lab=RST}
C {iopin.sym} -810 -160 0 0 {name=p22 lab=VDD}
C {iopin.sym} -810 -140 0 0 {name=p23 lab=GND}
C {opin.sym} -830 -120 0 0 {name=p24 lab=Vout}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} -100 -90 1 0 {name=R2
W=1.7e-6
L=3e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {lab_wire.sym} -100 -130 0 0 {name=p25 sig_type=std_logic lab=GND}
C {lab_wire.sym} -10 -160 0 1 {name=p26 sig_type=std_logic lab=GND}
