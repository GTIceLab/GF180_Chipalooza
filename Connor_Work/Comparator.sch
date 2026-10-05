v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 40 30 40 50 {lab=#net1}
N 40 50 160 50 {lab=#net1}
N 160 30 160 50 {lab=#net1}
N 100 50 100 70 {lab=#net1}
N 30 100 60 100 {lab=VBIAS}
N 100 130 100 160 {lab=GND}
N 200 -0 230 -0 {lab=V2}
N 130 0 160 -0 {lab=#net2}
N 40 0 70 -0 {lab=#net3}
N -30 -0 0 0 {lab=V1}
N 320 130 320 160 {lab=GND}
N 480 130 480 160 {lab=GND}
N 100 100 130 100 {lab=GND}
N 290 100 320 100 {lab=GND}
N 320 -0 370 0 {lab=#net4}
N 430 0 480 -0 {lab=#net5}
N 320 -70 320 70 {lab=#net4}
N 480 -70 480 70 {lab=#net5}
N 360 100 380 100 {lab=VOUT1}
N 420 100 440 100 {lab=VOUT2}
N 480 100 510 100 {lab=GND}
N 290 -100 320 -100 {lab=VINJ}
N 480 -100 510 -100 {lab=VINJ}
N 360 -100 440 -100 {lab=VCP}
N 400 -130 400 -100 {lab=VCP}
N 160 -200 160 -30 {lab=#net6}
N 480 -200 480 -130 {lab=#net7}
N 40 -180 40 -30 {lab=#net7}
N 40 -180 480 -180 {lab=#net7}
N 200 -230 240 -230 {lab=#net8}
N 300 -230 340 -230 {lab=VG_BIAS}
N 400 -230 440 -230 {lab=#net9}
N 160 -290 160 -260 {lab=VINJ}
N 480 -290 480 -260 {lab=VINJ}
N 320 -260 320 -230 {lab=VG_BIAS}
N 400 -0 400 20 {lab=GND}
N 380 100 420 50 {lab=VOUT1}
N 380 50 420 100 {lab=VOUT2}
N 480 -230 510 -230 {lab=VINJ}
N 130 -230 160 -230 {lab=VINJ}
N 320 -150 320 -130 {lab=#net6}
N 160 -150 320 -150 {lab=#net6}
N 400 -70 400 -40 {lab=RESET}
N 420 50 510 50 {lab=VOUT1}
N 290 50 380 50 {lab=VOUT2}
N -170 -170 -140 -170 {lab=VDD}
N -170 -150 -140 -150 {lab=GND}
N -170 -130 -140 -130 {lab=VINJ}
N -170 -110 -140 -110 {lab=RESET}
N -170 -90 -140 -90 {lab=VCP}
N -170 -20 -140 -20 {lab=VOUT1}
N -170 -50 -140 -50 {lab=VBIAS}
N -170 0 -140 0 {lab=VOUT2}
N -170 -70 -140 -70 {lab=VG_BIAS}
N -170 -210 -140 -210 {lab=V1}
N -170 -190 -140 -190 {lab=V2}
C {symbols/nfet_03v3.sym} 20 0 0 0 {name=M1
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
model=nfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} 180 0 2 0 {name=M2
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
model=nfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} 340 100 2 0 {name=M3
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
model=nfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} 460 100 0 0 {name=M4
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
model=nfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} 400 -20 1 0 {name=M5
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
model=nfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} 80 100 0 0 {name=M6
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
model=nfet_03v3
spiceprefix=X
}
C {symbols/pfet_03v3.sym} 460 -230 0 0 {name=M7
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
C {symbols/pfet_03v3.sym} 180 -230 2 0 {name=M8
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
C {symbols/pfet_03v3.sym} 340 -100 2 0 {name=M9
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
C {symbols/pfet_03v3.sym} 460 -100 0 0 {name=M10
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
C {symbols/cap_nmos_03v3.sym} 270 -230 3 0 {name=C1
W=1e-6
L=1e-6
model=cap_nmos_03v3
spiceprefix=X
m=1}
C {symbols/cap_nmos_03v3.sym} 370 -230 1 0 {name=C2
W=1e-6
L=1e-6
model=cap_nmos_03v3
spiceprefix=X
m=1}
C {lab_wire.sym} 160 -290 1 0 {name=p17 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 480 -290 1 0 {name=p1 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 320 -260 1 0 {name=p2 sig_type=std_logic lab=VG_BIAS}
C {lab_wire.sym} 130 -230 0 0 {name=p3 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 510 -230 2 0 {name=p4 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 400 -130 1 0 {name=p5 sig_type=std_logic lab=VCP}
C {lab_wire.sym} 400 20 3 0 {name=p6 sig_type=std_logic lab=GND}
C {lab_wire.sym} 290 100 0 0 {name=p7 sig_type=std_logic lab=GND}
C {lab_wire.sym} 290 -100 0 0 {name=p8 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 510 -100 2 0 {name=p9 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 510 100 2 0 {name=p10 sig_type=std_logic lab=GND}
C {lab_wire.sym} 480 160 3 0 {name=p11 sig_type=std_logic lab=GND}
C {lab_wire.sym} 320 160 3 0 {name=p12 sig_type=std_logic lab=GND}
C {lab_wire.sym} 100 160 3 0 {name=p13 sig_type=std_logic lab=GND}
C {lab_wire.sym} 30 100 0 0 {name=p14 sig_type=std_logic lab=VBIAS}
C {lab_wire.sym} -30 0 0 0 {name=p15 sig_type=std_logic lab=V1}
C {lab_wire.sym} 230 0 2 0 {name=p16 sig_type=std_logic lab=V2}
C {lab_wire.sym} 400 -70 2 0 {name=p18 sig_type=std_logic lab=RESET}
C {lab_wire.sym} 130 100 2 0 {name=p19 sig_type=std_logic lab=GND}
C {lab_wire.sym} 290 50 0 0 {name=p20 sig_type=std_logic lab=VOUT2}
C {lab_wire.sym} 510 50 2 0 {name=p21 sig_type=std_logic lab=VOUT1}
C {iopin.sym} -170 -170 2 0 {name=p22 lab=VDD}
C {iopin.sym} -170 -150 2 0 {name=p23 lab=GND}
C {opin.sym} -140 -20 0 0 {name=p26 lab=VOUT1}
C {iopin.sym} -170 -130 2 0 {name=p28 lab=VINJ}
C {iopin.sym} -170 -110 2 0 {name=p29 lab=RESET}
C {iopin.sym} -170 -90 2 0 {name=p30 lab=VCP}
C {lab_wire.sym} -140 -170 2 0 {name=p31 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -140 -150 2 0 {name=p32 sig_type=std_logic lab=GND}
C {lab_wire.sym} -140 -130 2 0 {name=p33 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -140 -90 2 0 {name=p34 sig_type=std_logic lab=VCP}
C {iopin.sym} -170 -50 2 0 {name=p35 lab=VBIAS}
C {lab_wire.sym} -140 -50 2 0 {name=p36 sig_type=std_logic lab=VBIAS}
C {lab_wire.sym} -140 -110 2 0 {name=p37 sig_type=std_logic lab=RESET}
C {lab_wire.sym} -170 -20 0 0 {name=p41 sig_type=std_logic lab=VOUT1}
C {opin.sym} -140 0 0 0 {name=p42 lab=VOUT2}
C {lab_wire.sym} -170 0 0 0 {name=p43 sig_type=std_logic lab=VOUT2}
C {iopin.sym} -170 -70 2 0 {name=p44 lab=VG_BIAS}
C {lab_wire.sym} -140 -70 2 0 {name=p45 sig_type=std_logic lab=VG_BIAS}
C {ipin.sym} -170 -190 0 0 {name=p24 lab=V2}
C {ipin.sym} -170 -210 0 0 {name=p25 lab=V1}
C {lab_wire.sym} -140 -210 2 0 {name=p27 sig_type=std_logic lab=V1}
C {lab_wire.sym} -140 -190 2 0 {name=p38 sig_type=std_logic lab=V2}
