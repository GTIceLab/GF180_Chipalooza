v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 70 30 70 50 {lab=#net1}
N 70 50 250 50 {lab=#net1}
N 250 30 250 50 {lab=#net1}
N 150 50 150 70 {lab=#net1}
N 150 130 150 160 {lab=GND}
N 80 100 110 100 {lab=Vbias}
N 150 100 180 100 {lab=GND}
N 250 -130 250 -30 {lab=#net2}
N 290 -160 410 -160 {lab=#net2}
N 250 -90 330 -90 {lab=#net2}
N 330 -160 330 -90 {lab=#net2}
N 490 0 610 0 {lab=#net3}
N 450 -130 450 -30 {lab=#net3}
N 450 30 450 60 {lab=GND}
N 650 30 650 60 {lab=GND}
N 650 -270 650 -30 {lab=Vout}
N 70 -270 70 -30 {lab=#net4}
N 70 -360 70 -330 {lab=VDD}
N 650 -360 650 -330 {lab=VDD}
N 110 -300 610 -300 {lab=#net4}
N 70 -230 150 -230 {lab=#net4}
N 150 -300 150 -230 {lab=#net4}
N 450 -70 530 -70 {lab=#net3}
N 530 -70 530 0 {lab=#net3}
N 220 0 250 0 {lab=GND}
N 70 0 100 0 {lab=GND}
N 40 -300 70 -300 {lab=VDD}
N 650 -300 680 -300 {lab=VDD}
N 650 0 680 0 {lab=GND}
N 420 0 450 0 {lab=GND}
N 220 -160 250 -160 {lab=VDD}
N 450 -160 480 -160 {lab=VDD}
N 250 -220 250 -190 {lab=VDD}
N 450 -220 450 -190 {lab=VDD}
N 0 0 30 0 {lab=V1}
N 290 0 320 0 {lab=V2}
N 650 -150 680 -150 {lab=Vout}
N -110 -210 -80 -210 {lab=VDD}
N -110 -190 -80 -190 {lab=GND}
N -110 -170 -80 -170 {lab=V1}
N -110 -150 -80 -150 {lab=V2}
N -110 -130 -80 -130 {lab=Vbias}
N -110 -110 -80 -110 {lab=Vout}
C {symbols/pfet_03v3.sym} 270 -160 2 0 {name=M1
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
C {symbols/pfet_03v3.sym} 430 -160 0 0 {name=M2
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
C {symbols/pfet_03v3.sym} 90 -300 2 0 {name=M3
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
C {symbols/pfet_03v3.sym} 630 -300 0 0 {name=M4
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
C {symbols/nfet_03v3.sym} 50 0 0 0 {name=M5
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
C {symbols/nfet_03v3.sym} 270 0 2 0 {name=M6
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
C {symbols/nfet_03v3.sym} 130 100 0 0 {name=M7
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
C {symbols/nfet_03v3.sym} 630 0 0 0 {name=M8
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
C {symbols/nfet_03v3.sym} 470 0 2 0 {name=M9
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
C {lab_wire.sym} 70 -360 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 650 -360 0 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 450 -220 0 0 {name=p3 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 250 -220 0 0 {name=p4 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 150 160 0 0 {name=p5 sig_type=std_logic lab=GND}
C {lab_wire.sym} 450 60 0 0 {name=p6 sig_type=std_logic lab=GND}
C {lab_wire.sym} 650 60 0 0 {name=p7 sig_type=std_logic lab=GND}
C {lab_wire.sym} 420 0 0 0 {name=p8 sig_type=std_logic lab=GND}
C {lab_wire.sym} 680 0 2 0 {name=p9 sig_type=std_logic lab=GND}
C {lab_wire.sym} 220 0 0 0 {name=p10 sig_type=std_logic lab=GND}
C {lab_wire.sym} 100 0 2 0 {name=p11 sig_type=std_logic lab=GND}
C {lab_wire.sym} 40 -300 0 0 {name=p12 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 680 -300 2 0 {name=p13 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 480 -160 2 0 {name=p14 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 220 -160 0 0 {name=p15 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 0 0 0 0 {name=p16 sig_type=std_logic lab=V1}
C {lab_wire.sym} 320 0 2 0 {name=p17 sig_type=std_logic lab=V2}
C {lab_wire.sym} 80 100 0 0 {name=p18 sig_type=std_logic lab=Vbias}
C {lab_wire.sym} 180 100 2 0 {name=p19 sig_type=std_logic lab=GND}
C {iopin.sym} -110 -210 2 0 {name=p20 lab=VDD}
C {ipin.sym} -110 -170 0 0 {name=p21 lab=V1}
C {opin.sym} -80 -110 0 0 {name=p22 lab=Vout}
C {iopin.sym} -110 -190 2 0 {name=p23 lab=GND}
C {lab_wire.sym} 680 -150 2 0 {name=p24 sig_type=std_logic lab=Vout}
C {ipin.sym} -110 -150 0 0 {name=p25 lab=V2}
C {ipin.sym} -110 -130 0 0 {name=p26 lab=Vbias}
