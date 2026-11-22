v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 40 -0 40 20 {lab=#net1}
N 40 20 220 20 {lab=#net1}
N 220 0 220 20 {lab=#net1}
N 120 20 120 40 {lab=#net1}
N 120 100 120 130 {lab=GND}
N 50 70 80 70 {lab=Vbias}
N 120 70 150 70 {lab=GND}
N 220 -160 220 -60 {lab=#net2}
N 260 -190 380 -190 {lab=#net2}
N 220 -120 300 -120 {lab=#net2}
N 300 -190 300 -120 {lab=#net2}
N 460 -30 580 -30 {lab=#net3}
N 420 -160 420 -60 {lab=#net3}
N 420 -0 420 30 {lab=GND}
N 620 0 620 30 {lab=GND}
N 620 -300 620 -60 {lab=Vout}
N 40 -300 40 -60 {lab=#net4}
N 40 -390 40 -360 {lab=VDD}
N 620 -390 620 -360 {lab=VDD}
N 80 -330 580 -330 {lab=#net4}
N 40 -260 120 -260 {lab=#net4}
N 120 -330 120 -260 {lab=#net4}
N 420 -100 500 -100 {lab=#net3}
N 500 -100 500 -30 {lab=#net3}
N 190 -30 220 -30 {lab=GND}
N 40 -30 70 -30 {lab=GND}
N 10 -330 40 -330 {lab=VDD}
N 620 -330 650 -330 {lab=VDD}
N 620 -30 650 -30 {lab=GND}
N 390 -30 420 -30 {lab=GND}
N 190 -190 220 -190 {lab=VDD}
N 420 -190 450 -190 {lab=VDD}
N 220 -250 220 -220 {lab=VDD}
N 420 -250 420 -220 {lab=VDD}
N -30 -30 -0 -30 {lab=V1}
N 260 -30 290 -30 {lab=V2}
N 620 -180 650 -180 {lab=Vout}
N -140 -240 -110 -240 {lab=VDD}
N -140 -220 -110 -220 {lab=GND}
N -140 -200 -110 -200 {lab=V1}
N -140 -180 -110 -180 {lab=V2}
N -140 -160 -110 -160 {lab=Vbias}
N -140 -140 -110 -140 {lab=Vout}
N 650 -360 650 -330 {lab=VDD}
N 620 -360 650 -360 {lab=VDD}
N 10 -360 10 -330 {lab=VDD}
N 10 -360 40 -360 {lab=VDD}
N 190 -220 190 -190 {lab=VDD}
N 190 -220 220 -220 {lab=VDD}
N 420 -220 450 -220 {lab=VDD}
N 450 -220 450 -190 {lab=VDD}
N 650 -30 650 -0 {lab=GND}
N 620 0 650 -0 {lab=GND}
N 390 -30 390 -0 {lab=GND}
N 390 -0 420 0 {lab=GND}
N 150 70 150 100 {lab=GND}
N 120 100 150 100 {lab=GND}
C {lab_wire.sym} 40 -390 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 620 -390 0 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 420 -250 0 0 {name=p3 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 220 -250 0 0 {name=p4 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 120 130 0 0 {name=p5 sig_type=std_logic lab=GND}
C {lab_wire.sym} 420 30 0 0 {name=p6 sig_type=std_logic lab=GND}
C {lab_wire.sym} 620 30 0 0 {name=p7 sig_type=std_logic lab=GND}
C {lab_wire.sym} 190 -30 0 0 {name=p10 sig_type=std_logic lab=GND}
C {lab_wire.sym} 70 -30 2 0 {name=p11 sig_type=std_logic lab=GND}
C {lab_wire.sym} -30 -30 0 0 {name=p16 sig_type=std_logic lab=V1}
C {lab_wire.sym} 290 -30 2 0 {name=p17 sig_type=std_logic lab=V2}
C {lab_wire.sym} 50 70 0 0 {name=p18 sig_type=std_logic lab=Vbias}
C {iopin.sym} -140 -240 2 0 {name=p20 lab=VDD}
C {ipin.sym} -140 -200 0 0 {name=p21 lab=V1}
C {opin.sym} -110 -140 0 0 {name=p22 lab=Vout}
C {iopin.sym} -140 -220 2 0 {name=p23 lab=GND}
C {lab_wire.sym} 650 -180 2 0 {name=p24 sig_type=std_logic lab=Vout}
C {ipin.sym} -140 -180 0 0 {name=p25 lab=V2}
C {ipin.sym} -140 -160 0 0 {name=p26 lab=Vbias}
C {symbols/nfet_05v0.sym} 20 -30 0 0 {name=M10
L=1u
W=40u
nf=10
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
C {symbols/nfet_05v0.sym} 240 -30 0 1 {name=M11
L=1u
W=40u
nf=10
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
C {symbols/nfet_05v0.sym} 100 70 0 0 {name=M1
L=2u
W=4u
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
C {symbols/nfet_05v0.sym} 600 -30 0 0 {name=M2
L=8u
W=8u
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
C {symbols/nfet_05v0.sym} 440 -30 0 1 {name=M3
L=8u
W=8u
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
C {symbols/pfet_05v0.sym} 400 -190 0 0 {name=M4
L=2u
W=2u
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
C {symbols/pfet_05v0.sym} 600 -330 0 0 {name=M5
L=8u
W=8u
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
C {symbols/pfet_05v0.sym} 60 -330 0 1 {name=M6
L=8u
W=8u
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
C {symbols/pfet_05v0.sym} 240 -190 0 1 {name=M7
L=2u
W=2u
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
