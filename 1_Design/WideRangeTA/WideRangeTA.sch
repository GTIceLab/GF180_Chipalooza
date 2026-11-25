v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 40 -70 40 -60 {lab=#net1}
N 40 -70 140 -70 {lab=#net1}
N 140 -80 140 -70 {lab=#net1}
N 140 -70 230 -70 {lab=#net1}
N 240 -70 240 -60 {lab=#net1}
N 80 -180 100 -180 {lab=Vbias}
N 40 -0 40 60 {lab=#net2}
N 240 0 240 60 {lab=#net3}
N 230 -70 240 -70 {lab=#net1}
N -80 90 0 90 {lab=#net2}
N 40 90 50 90 {lab=GND}
N 50 90 50 120 {lab=GND}
N 40 120 50 120 {lab=GND}
N 230 90 240 90 {lab=GND}
N 230 90 230 120 {lab=GND}
N 230 120 240 120 {lab=GND}
N 400 90 410 90 {lab=GND}
N 410 90 410 120 {lab=GND}
N 400 120 410 120 {lab=GND}
N 280 90 360 90 {lab=#net3}
N 240 40 300 40 {lab=#net3}
N 300 40 300 90 {lab=#net3}
N -20 40 40 40 {lab=#net2}
N -20 40 -20 90 {lab=#net2}
N -120 -220 -120 60 {lab=#net4}
N 400 -220 400 60 {lab=Vout}
N -80 -250 360 -250 {lab=#net4}
N -60 -250 -60 -200 {lab=#net4}
N -120 -200 -60 -200 {lab=#net4}
N -120 -300 -120 -290 {lab=VDD}
N -120 -290 -120 -280 {lab=VDD}
N 400 -300 400 -280 {lab=VDD}
N -130 -250 -120 -250 {lab=VDD}
N -130 -280 -130 -250 {lab=VDD}
N -130 -280 -120 -280 {lab=VDD}
N 140 -180 150 -180 {lab=VDD}
N 150 -210 150 -180 {lab=VDD}
N 140 -220 140 -210 {lab=VDD}
N 140 -210 150 -210 {lab=VDD}
N 140 -230 140 -220 {lab=VDD}
N 220 -30 240 -30 {lab=VDD}
N 40 -30 60 -30 {lab=VDD}
N 400 -250 410 -250 {lab=VDD}
N 410 -280 410 -250 {lab=VDD}
N 400 -280 410 -280 {lab=VDD}
N 360 -30 380 -30 {lab=Vfg1}
N 400 -80 480 -80 {lab=Vout}
N -130 90 -120 90 {lab=GND}
N -130 90 -130 120 {lab=GND}
N -130 120 -120 120 {lab=GND}
N -20 -30 -0 -30 {lab=Vfg2}
N 480 -80 490 -80 {lab=Vout}
N 140 -150 140 -140 {lab=#net1}
N -80 -30 -20 -30 {lab=Vfg2}
N 280 -30 360 -30 {lab=Vfg1}
N -120 120 -120 140 {lab=GND}
N 40 120 40 140 {lab=GND}
N 240 120 240 140 {lab=GND}
N 400 120 400 140 {lab=GND}
N 140 -140 140 -80 {lab=#net1}
N -720 -730 -720 -710 {lab=VINJ}
N -720 -650 -720 -630 {lab=#net5}
N -720 -570 -720 -550 {lab=Vd_P[0]}
N -680 -680 -660 -680 {lab=Vsel}
N -680 -600 -570 -600 {lab=Vbias}
N -740 -680 -720 -680 {lab=VINJ}
N -740 -600 -720 -600 {lab=VINJ}
N -590 -540 -590 -520 {lab=Vg}
N -510 -600 -420 -600 {lab=Vbias}
N -590 -680 -590 -660 {lab=VTUN}
N -570 -600 -510 -600 {lab=Vbias}
N -300 -730 -300 -710 {lab=VINJ}
N -300 -650 -300 -630 {lab=#net6}
N -300 -570 -300 -550 {lab=Vd_P[2]}
N -260 -680 -240 -680 {lab=Vsel}
N -260 -600 -150 -600 {lab=Vfg2}
N -320 -680 -300 -680 {lab=VINJ}
N -320 -600 -300 -600 {lab=VINJ}
N -170 -540 -170 -520 {lab=V2}
N -90 -600 0 -600 {lab=Vfg2}
N -170 -680 -170 -660 {lab=VTUN}
N -150 -600 -90 -600 {lab=Vfg2}
N 140 -730 140 -710 {lab=VINJ}
N 140 -650 140 -630 {lab=#net7}
N 140 -570 140 -550 {lab=Vd_P[1]}
N 180 -680 200 -680 {lab=Vsel}
N 180 -600 290 -600 {lab=Vfg1}
N 120 -680 140 -680 {lab=VINJ}
N 120 -600 140 -600 {lab=VINJ}
N 270 -540 270 -520 {lab=V1}
N 350 -600 440 -600 {lab=Vfg1}
N 270 -680 270 -660 {lab=VTUN}
N 290 -600 350 -600 {lab=Vfg1}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} 20 -30 0 0 {name=M4
L=.6u
W=96u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} 260 -30 0 1 {name=M1
L=.6u
W=96u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} 20 90 0 0 {name=M2
L=3u
W=7.44u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_03v3.sym} -100 -250 0 1 {name=M8
L=1.5u
W=15.23u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_03v3.sym} 380 -250 0 0 {name=M9
L=1.5u
W=15.3u
nf=1
m=2
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {lab_wire.sym} 400 -300 0 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -120 -300 0 0 {name=p3 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 140 -230 0 0 {name=p4 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 220 -30 0 0 {name=p5 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 60 -30 0 1 {name=p6 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 380 -30 3 1 {name=p11 sig_type=std_logic lab=Vfg1}
C {lab_wire.sym} 490 -80 0 0 {name=p16 sig_type=std_logic lab=Vout}
C {lab_wire.sym} 80 -180 0 0 {name=p17 sig_type=std_logic lab=Vbias}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} 120 -180 0 0 {name=M3
L=2u
W=40u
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
C {ipin.sym} -700 -300 0 0 {name=p1 lab=V1}
C {ipin.sym} -700 -240 0 0 {name=p12 lab=Vbias}
C {ipin.sym} -700 -270 0 0 {name=p7 lab=V2}
C {lab_wire.sym} -80 -30 1 0 {name=p8 sig_type=std_logic lab=Vfg2}
C {lab_wire.sym} -120 140 2 1 {name=p13 sig_type=std_logic lab=GND}
C {lab_wire.sym} 40 140 2 1 {name=p14 sig_type=std_logic lab=GND}
C {lab_wire.sym} 240 140 2 1 {name=p15 sig_type=std_logic lab=GND}
C {lab_wire.sym} 400 140 2 1 {name=p18 sig_type=std_logic lab=GND}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} -100 90 0 1 {name=M5
L=3u
W=7.44u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} 260 90 0 1 {name=M6
L=3u
W=7.44u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} 380 90 0 0 {name=M7
L=3u
W=7.44u
nf=1
m=2
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} -700 -600 0 1 {name=M10
L=.55u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} -700 -680 0 1 {name=M11
L=.55u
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
C {lab_wire.sym} -720 -730 0 0 {name=p21 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -660 -680 0 1 {name=p22 sig_type=std_logic lab=Vsel}
C {lab_wire.sym} -720 -550 2 1 {name=p25 sig_type=std_logic lab=Vd_P[0]}
C {lab_wire.sym} -740 -680 0 0 {name=p26 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -740 -600 0 0 {name=p27 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -420 -600 0 1 {name=p28 sig_type=std_logic lab=Vbias}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/cap_nmos_06v0_b.sym} -590 -570 0 0 {name=C1
W=7.35e-6
L=1.65e-6
model=cap_nmos_06v0_b
spiceprefix=X
m=1}
C {lab_wire.sym} -590 -520 2 0 {name=p29 sig_type=std_logic lab=Vg}
C {lab_wire.sym} -590 -680 0 1 {name=p30 sig_type=std_logic lab=VTUN}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/cap_pmos_06v0.sym} -590 -630 0 0 {name=C3
W=.45e-6
L=.55e-6
model=cap_pmos_06v0
spiceprefix=X
m=1}
C {ipin.sym} -850 -370 0 0 {name=p20 lab=Vref}
C {iopin.sym} -870 -220 0 0 {name=p23 lab=VDD}
C {iopin.sym} -870 -190 0 0 {name=p24 lab=GND}
C {ipin.sym} -850 -340 0 0 {name=p31 lab=Vbias}
C {opin.sym} -870 -280 0 0 {name=p32 lab=Vout}
C {iopin.sym} -870 -160 0 0 {name=p33 lab=VINJ}
C {ipin.sym} -850 -310 0 0 {name=p34 lab=Vsel}
C {opin.sym} -870 -250 0 0 {name=p35 lab=Vd_P}
C {ipin.sym} -850 -400 0 0 {name=p36 lab=Vg}
C {iopin.sym} -870 -130 0 0 {name=p38 lab=VTUN}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} -280 -600 0 1 {name=M12
L=.55u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} -280 -680 0 1 {name=M13
L=.55u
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
C {lab_wire.sym} -300 -730 0 0 {name=p9 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -240 -680 0 1 {name=p10 sig_type=std_logic lab=Vsel}
C {lab_wire.sym} -300 -550 2 1 {name=p19 sig_type=std_logic lab=Vd_P[2]}
C {lab_wire.sym} -320 -680 0 0 {name=p37 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -320 -600 0 0 {name=p39 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 0 -600 0 1 {name=p40 sig_type=std_logic lab=Vfg2}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/cap_nmos_06v0_b.sym} -170 -570 0 0 {name=C2
W=7.35e-6
L=1.65e-6
model=cap_nmos_06v0_b
spiceprefix=X
m=1}
C {lab_wire.sym} -170 -520 2 0 {name=p41 sig_type=std_logic lab=V2}
C {lab_wire.sym} -170 -680 0 1 {name=p42 sig_type=std_logic lab=VTUN}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/cap_pmos_06v0.sym} -170 -630 0 0 {name=C4
W=.45e-6
L=.55e-6
model=cap_pmos_06v0
spiceprefix=X
m=1}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} 160 -600 0 1 {name=M14
L=.55u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} 160 -680 0 1 {name=M15
L=.55u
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
C {lab_wire.sym} 140 -730 0 0 {name=p43 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 200 -680 0 1 {name=p44 sig_type=std_logic lab=Vsel}
C {lab_wire.sym} 140 -550 2 1 {name=p45 sig_type=std_logic lab=Vd_P[1]}
C {lab_wire.sym} 120 -680 0 0 {name=p46 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 120 -600 0 0 {name=p47 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 440 -600 0 1 {name=p48 sig_type=std_logic lab=Vfg1}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/cap_nmos_06v0_b.sym} 270 -570 0 0 {name=C5
W=7.35e-6
L=1.65e-6
model=cap_nmos_06v0_b
spiceprefix=X
m=1}
C {lab_wire.sym} 270 -520 2 0 {name=p49 sig_type=std_logic lab=V1}
C {lab_wire.sym} 270 -680 0 1 {name=p50 sig_type=std_logic lab=VTUN}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/cap_pmos_06v0.sym} 270 -630 0 0 {name=C6
W=.45e-6
L=.55e-6
model=cap_pmos_06v0
spiceprefix=X
m=1}
