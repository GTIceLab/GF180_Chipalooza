v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -120 60 -120 90 {lab=GND}
N 200 60 200 90 {lab=GND}
N -150 30 -120 30 {lab=GND}
N 200 30 230 30 {lab=GND}
N -80 -180 -40 -180 {lab=VFG1}
N 20 -180 60 -180 {lab=VG}
N 120 -180 160 -180 {lab=VFG2}
N -120 -240 -120 -210 {lab=#net1}
N 200 -240 200 -210 {lab=VDD}
N 200 -180 230 -180 {lab=VDD}
N -150 -180 -120 -180 {lab=VDD}
N 230 30 230 60 {lab=GND}
N 200 60 230 60 {lab=GND}
N -150 30 -150 60 {lab=GND}
N -150 60 -120 60 {lab=GND}
N 200 -210 230 -210 {lab=VDD}
N 230 -210 230 -180 {lab=VDD}
N 350 -280 380 -280 {lab=VINJ}
N 380 -340 380 -310 {lab=VINJ}
N 350 -310 350 -280 {lab=VINJ}
N 350 -310 380 -310 {lab=VINJ}
N 380 -250 380 -220 {lab=#net2}
N 380 -160 380 -130 {lab=Vd[0]}
N 350 -20 380 -20 {lab=VINJ}
N 380 -80 380 -50 {lab=VINJ}
N 350 -50 350 -20 {lab=VINJ}
N 350 -50 380 -50 {lab=VINJ}
N 380 10 380 40 {lab=#net3}
N 380 100 380 130 {lab=Vd[1]}
N 200 -150 200 -0 {lab=PBIAS}
N -80 30 160 30 {lab=NBIAS}
N -120 -150 -120 -0 {lab=NBIAS}
N 40 -50 40 30 {lab=NBIAS}
N -120 -50 40 -50 {lab=NBIAS}
N -120 -340 -120 -300 {lab=VDD}
N -150 -270 -140 -270 {lab=VDD}
N -150 -270 -150 -180 {lab=VDD}
N -150 -300 -120 -300 {lab=VDD}
N -150 -300 -150 -270 {lab=VDD}
N 350 70 380 70 {lab=VINJ}
N 350 -20 350 70 {lab=VINJ}
N 350 -190 380 -190 {lab=VINJ}
N 350 -280 350 -190 {lab=VINJ}
N 420 -280 450 -280 {lab=Vsel}
N 420 -20 450 -20 {lab=Vsel}
N 540 -190 570 -190 {lab=VTUN}
N 540 70 570 70 {lab=VTUN}
N 420 -190 480 -190 {lab=VFG1}
N 420 70 480 70 {lab=VFG2}
N 760 -240 760 -220 {lab=VINJ}
N 760 -160 760 -140 {lab=GND}
N 710 -240 730 -240 {lab=PBIAS}
N 710 -240 710 -140 {lab=PBIAS}
N 710 -140 730 -140 {lab=PBIAS}
N 790 -240 810 -240 {lab=VG}
N 810 -240 810 -140 {lab=VG}
N 790 -140 810 -140 {lab=VG}
N 760 -310 760 -280 {lab=PROG}
N 680 -190 710 -190 {lab=PBIAS}
N 810 -190 840 -190 {lab=VG}
N 760 140 760 170 {lab=PROG}
N 710 100 730 100 {lab=VGPROG}
N 710 0 710 100 {lab=VGPROG}
N 710 0 730 0 {lab=VGPROG}
N 790 0 810 0 {lab=VG}
N 810 0 810 100 {lab=VG}
N 790 100 810 100 {lab=VG}
N 760 -100 760 -40 {lab=RUN}
N 810 50 840 50 {lab=VG}
N 680 50 710 50 {lab=VGPROG}
N 840 -190 840 50 {lab=VG}
N 840 -70 870 -70 {lab=VG}
N 760 -0 760 20 {lab=VINJ}
N 760 80 760 100 {lab=GND}
C {lab_wire.sym} -120 -340 1 0 {name=p17 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 200 -240 1 0 {name=p1 sig_type=std_logic lab=VDD}
C {symbols/nfet_05v0.sym} -100 30 0 1 {name=M3
L=4u
W=6u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_05v0
spiceprefix=X
}
C {symbols/nfet_05v0.sym} 180 30 0 0 {name=M4
L=4u
W=6u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_05v0
spiceprefix=X
}
C {symbols/pfet_05v0.sym} 180 -180 0 0 {name=M6
L=4u
W=6u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_05v0
spiceprefix=X
}
C {symbols/pfet_05v0.sym} -100 -180 0 1 {name=M13
L=4u
W=6u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_05v0
spiceprefix=X
}
C {symbols/pfet_05v0.sym} 400 -280 0 1 {name=M7
L=0.55u
W=1.8u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_05v0
spiceprefix=X
}
C {lab_wire.sym} 380 -340 0 0 {name=p40 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 380 -80 0 0 {name=p46 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 130 -180 2 0 {name=p49 sig_type=std_logic lab=VFG2}
C {lab_wire.sym} -50 -180 0 0 {name=p50 sig_type=std_logic lab=VFG1}
C {lab_wire.sym} 680 -190 0 0 {name=p2 sig_type=std_logic lab=PBIAS}
C {lab_wire.sym} -40 -50 0 0 {name=p3 sig_type=std_logic lab=NBIAS}
C {symbols/ppolyf_u_3k.sym} -120 -270 0 0 {name=R3
W=1e-6
L=32e-6
model=ppolyf_u_3k
spiceprefix=X
m=1}
C {lab_wire.sym} -120 90 2 0 {name=p6 sig_type=std_logic lab=GND}
C {lab_wire.sym} 200 90 2 0 {name=p4 sig_type=std_logic lab=GND}
C {lab_wire.sym} 380 -130 2 0 {name=p5 sig_type=std_logic lab=Vd[0]}
C {symbols/pfet_05v0.sym} 400 -190 0 1 {name=M1
L=0.55u
W=1.8u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_05v0
spiceprefix=X
}
C {symbols/pfet_05v0.sym} 400 -20 0 1 {name=M2
L=0.55u
W=1.8u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_05v0
spiceprefix=X
}
C {symbols/pfet_05v0.sym} 400 70 0 1 {name=M5
L=0.55u
W=1.8u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_05v0
spiceprefix=X
}
C {lab_wire.sym} 450 -280 2 0 {name=p8 sig_type=std_logic lab=Vsel}
C {lab_wire.sym} 450 -20 2 0 {name=p9 sig_type=std_logic lab=Vsel}
C {lab_wire.sym} 380 130 2 0 {name=p7 sig_type=std_logic lab=Vd[1]}
C {symbols/cap_pmos_06v0.sym} 510 -190 1 0 {name=C3
W=0.45e-6
L=0.55e-6
model=cap_pmos_06v0
spiceprefix=X
m=1}
C {symbols/cap_pmos_06v0.sym} 510 70 1 0 {name=C4
W=0.45e-6
L=0.55e-6
model=cap_pmos_06v0
spiceprefix=X
m=1}
C {symbols/cap_pmos_06v0_b.sym} -10 -180 1 0 {name=C5
W=7.35e-6
L=1.65e-6
model=cap_pmos_06v0_b
spiceprefix=X
m=1}
C {symbols/cap_pmos_06v0_b.sym} 90 -180 3 0 {name=C6
W=7.35e-6
L=1.65e-6
model=cap_pmos_06v0_b
spiceprefix=X
m=1}
C {lab_wire.sym} 570 -190 2 0 {name=p10 sig_type=std_logic lab=VTUN}
C {lab_wire.sym} 570 70 2 0 {name=p11 sig_type=std_logic lab=VTUN}
C {lab_wire.sym} 440 70 2 0 {name=p12 sig_type=std_logic lab=VFG2}
C {lab_wire.sym} 440 -190 2 0 {name=p13 sig_type=std_logic lab=VFG1}
C {iopin.sym} -240 -340 2 0 {name=p14 lab=VDD}
C {ipin.sym} -240 -220 0 0 {name=p15 lab=PROG}
C {opin.sym} -260 -180 0 0 {name=p16 lab=PBIAS}
C {iopin.sym} -240 -320 2 0 {name=p18 lab=VTUN}
C {iopin.sym} -240 -240 2 0 {name=p19 lab=Vd[0:1]}
C {iopin.sym} -240 -300 2 0 {name=p20 lab=VINJ}
C {iopin.sym} -240 -280 2 0 {name=p21 lab=GND}
C {ipin.sym} -240 -200 0 0 {name=p22 lab=RUN}
C {opin.sym} -260 -160 0 0 {name=p23 lab=NBIAS}
C {symbols/pfet_05v0.sym} 760 -260 1 0 {name=M8
L=0.6u
W=3u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_05v0
spiceprefix=X
}
C {symbols/pfet_05v0.sym} 760 -20 1 0 {name=M9
L=0.6u
W=3u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_05v0
spiceprefix=X
}
C {symbols/nfet_05v0.sym} 760 120 3 0 {name=M10
L=0.6u
W=1.5u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_05v0
spiceprefix=X
}
C {symbols/nfet_05v0.sym} 760 -120 3 0 {name=M11
L=0.6u
W=1.5u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_05v0
spiceprefix=X
}
C {lab_wire.sym} 760 -80 3 0 {name=p25 sig_type=std_logic lab=RUN}
C {lab_wire.sym} 760 170 3 0 {name=p26 sig_type=std_logic lab=PROG}
C {lab_wire.sym} 760 -310 1 0 {name=p27 sig_type=std_logic lab=PROG}
C {lab_wire.sym} 680 50 0 0 {name=p28 sig_type=std_logic lab=VGPROG}
C {lab_wire.sym} 870 -70 2 0 {name=p29 sig_type=std_logic lab=VG}
C {lab_wire.sym} 50 -180 0 0 {name=p30 sig_type=std_logic lab=VG}
C {lab_wire.sym} 200 -80 0 0 {name=p31 sig_type=std_logic lab=PBIAS}
C {lab_wire.sym} 760 -220 2 0 {name=p24 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 760 20 2 0 {name=p32 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 760 -160 0 0 {name=p33 sig_type=std_logic lab=GND}
C {lab_wire.sym} 760 80 0 0 {name=p34 sig_type=std_logic lab=GND}
C {iopin.sym} -240 -260 2 0 {name=p35 lab=Vsel}
