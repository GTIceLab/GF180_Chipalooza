v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 520 -360 520 -350 {lab=#net1}
N 520 -360 620 -360 {lab=#net1}
N 620 -370 620 -360 {lab=#net1}
N 620 -360 710 -360 {lab=#net1}
N 720 -360 720 -350 {lab=#net1}
N 560 -470 580 -470 {lab=Vbias}
N 520 -290 520 -230 {lab=#net2}
N 720 -290 720 -230 {lab=#net3}
N 710 -360 720 -360 {lab=#net1}
N 400 -200 480 -200 {lab=#net2}
N 520 -200 530 -200 {lab=GND}
N 530 -200 530 -170 {lab=GND}
N 520 -170 530 -170 {lab=GND}
N 710 -200 720 -200 {lab=GND}
N 710 -200 710 -170 {lab=GND}
N 710 -170 720 -170 {lab=GND}
N 880 -200 890 -200 {lab=GND}
N 890 -200 890 -170 {lab=GND}
N 880 -170 890 -170 {lab=GND}
N 760 -200 840 -200 {lab=#net3}
N 720 -250 780 -250 {lab=#net3}
N 780 -250 780 -200 {lab=#net3}
N 460 -250 520 -250 {lab=#net2}
N 460 -250 460 -200 {lab=#net2}
N 360 -510 360 -230 {lab=#net4}
N 880 -510 880 -230 {lab=Vout}
N 400 -540 840 -540 {lab=#net4}
N 420 -540 420 -490 {lab=#net4}
N 360 -490 420 -490 {lab=#net4}
N 360 -590 360 -580 {lab=VDD}
N 360 -580 360 -570 {lab=VDD}
N 880 -590 880 -570 {lab=VDD}
N 350 -540 360 -540 {lab=VDD}
N 350 -570 350 -540 {lab=VDD}
N 350 -570 360 -570 {lab=VDD}
N 620 -470 630 -470 {lab=VDD}
N 630 -500 630 -470 {lab=VDD}
N 620 -510 620 -500 {lab=VDD}
N 620 -500 630 -500 {lab=VDD}
N 620 -520 620 -510 {lab=VDD}
N 700 -320 720 -320 {lab=VDD}
N 520 -320 540 -320 {lab=VDD}
N 880 -540 890 -540 {lab=VDD}
N 890 -570 890 -540 {lab=VDD}
N 880 -570 890 -570 {lab=VDD}
N 840 -320 860 -320 {lab=Vref}
N 880 -370 960 -370 {lab=Vout}
N 350 -200 360 -200 {lab=GND}
N 350 -200 350 -170 {lab=GND}
N 350 -170 360 -170 {lab=GND}
N 460 -320 480 -320 {lab=Vfg}
N 960 -370 970 -370 {lab=Vout}
N 620 -440 620 -430 {lab=#net1}
N 400 -320 460 -320 {lab=Vfg}
N 760 -320 840 -320 {lab=Vref}
N 360 -170 360 -150 {lab=GND}
N 520 -170 520 -150 {lab=GND}
N 720 -170 720 -150 {lab=GND}
N 880 -170 880 -150 {lab=GND}
N 620 -430 620 -370 {lab=#net1}
N 80 -500 80 -480 {lab=VINJ}
N 80 -420 80 -400 {lab=#net5}
N 80 -340 80 -320 {lab=Vd_P}
N 120 -450 140 -450 {lab=Vsel}
N 120 -370 230 -370 {lab=Vfg}
N 60 -450 80 -450 {lab=VINJ}
N 60 -370 80 -370 {lab=VINJ}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} 500 -320 0 0 {name=M4
L=.6u
W=53.72u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} 740 -320 0 1 {name=M5
L=.6u
W=53.72u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} 500 -200 0 0 {name=M6
L=1.5u
W=33.6u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_03v3.sym} 380 -540 0 1 {name=M8
L=.9u
W=100u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_03v3.sym} 860 -540 0 0 {name=M9
L=.9u
W=100u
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
C {lab_wire.sym} 880 -590 0 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 360 -590 0 0 {name=p3 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 620 -520 0 0 {name=p4 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 700 -320 0 0 {name=p5 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 540 -320 0 1 {name=p6 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 860 -320 3 1 {name=p11 sig_type=std_logic lab=Vref}
C {lab_wire.sym} 970 -370 0 0 {name=p16 sig_type=std_logic lab=Vout}
C {lab_wire.sym} 560 -470 0 0 {name=p17 sig_type=std_logic lab=Vbias}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} 600 -470 0 0 {name=M7
L=1.5u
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
C {ipin.sym} -150 -530 0 0 {name=p1 lab=Vref}
C {iopin.sym} -170 -380 0 0 {name=p9 lab=VDD}
C {iopin.sym} -170 -350 0 0 {name=p10 lab=GND}
C {ipin.sym} -150 -500 0 0 {name=p12 lab=Vbias}
C {lab_wire.sym} 400 -320 1 0 {name=p8 sig_type=std_logic lab=Vfg}
C {lab_wire.sym} 360 -150 2 1 {name=p13 sig_type=std_logic lab=GND}
C {lab_wire.sym} 520 -150 2 1 {name=p14 sig_type=std_logic lab=GND}
C {lab_wire.sym} 720 -150 2 1 {name=p15 sig_type=std_logic lab=GND}
C {lab_wire.sym} 880 -150 2 1 {name=p18 sig_type=std_logic lab=GND}
C {opin.sym} -170 -440 0 0 {name=p19 lab=Vout}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} 740 -200 0 1 {name=M1
L=1.5u
W=33.6u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} 860 -200 0 0 {name=M2
L=1.5u
W=33.6u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} 380 -200 0 1 {name=M3
L=1.5u
W=33.6u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} 100 -370 0 1 {name=M10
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} 100 -450 0 1 {name=M11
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
C {iopin.sym} -170 -320 0 0 {name=p20 lab=VINJ}
C {lab_wire.sym} 80 -500 0 0 {name=p21 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 140 -450 0 1 {name=p22 sig_type=std_logic lab=Vsel}
C {ipin.sym} -150 -470 0 0 {name=p23 lab=Vsel}
C {opin.sym} -170 -410 0 0 {name=p24 lab=Vd_P}
C {lab_wire.sym} 80 -320 2 1 {name=p25 sig_type=std_logic lab=Vd_P}
C {lab_wire.sym} 60 -450 0 0 {name=p26 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 60 -370 0 0 {name=p27 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 230 -370 1 0 {name=p28 sig_type=std_logic lab=Vfg}
