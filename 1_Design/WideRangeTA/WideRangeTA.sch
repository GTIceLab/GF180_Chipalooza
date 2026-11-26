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
N 360 -30 380 -30 {lab=V1}
N 400 -80 480 -80 {lab=Vout}
N -130 90 -120 90 {lab=GND}
N -130 90 -130 120 {lab=GND}
N -130 120 -120 120 {lab=GND}
N -20 -30 -0 -30 {lab=V2}
N 480 -80 490 -80 {lab=Vout}
N 140 -150 140 -140 {lab=#net1}
N -80 -30 -20 -30 {lab=V2}
N 280 -30 360 -30 {lab=V1}
N -120 120 -120 140 {lab=GND}
N 40 120 40 140 {lab=GND}
N 240 120 240 140 {lab=GND}
N 400 120 400 140 {lab=GND}
N 140 -140 140 -80 {lab=#net1}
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
C {lab_wire.sym} 380 -30 3 1 {name=p11 sig_type=std_logic lab=V1}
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
C {ipin.sym} -370 -240 0 0 {name=p1 lab=V1}
C {iopin.sym} -390 -150 0 0 {name=p9 lab=VDD}
C {iopin.sym} -390 -120 0 0 {name=p10 lab=GND}
C {ipin.sym} -370 -180 0 0 {name=p12 lab=Vbias}
C {ipin.sym} -370 -210 0 0 {name=p7 lab=V2}
C {lab_wire.sym} -80 -30 1 0 {name=p8 sig_type=std_logic lab=V2}
C {lab_wire.sym} -120 140 2 1 {name=p13 sig_type=std_logic lab=GND}
C {lab_wire.sym} 40 140 2 1 {name=p14 sig_type=std_logic lab=GND}
C {lab_wire.sym} 240 140 2 1 {name=p15 sig_type=std_logic lab=GND}
C {lab_wire.sym} 400 140 2 1 {name=p18 sig_type=std_logic lab=GND}
C {opin.sym} -390 -90 0 0 {name=p19 lab=Vout}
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
