v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -100 160 -100 180 {lab=#net1}
N -100 180 80 180 {lab=#net1}
N 80 160 80 180 {lab=#net1}
N -20 180 -20 200 {lab=#net1}
N -20 260 -20 290 {lab=GND}
N -90 230 -60 230 {lab=Vbias}
N -20 230 10 230 {lab=GND}
N 80 0 80 100 {lab=#net2}
N 120 -30 240 -30 {lab=#net2}
N 80 40 160 40 {lab=#net2}
N 160 -30 160 40 {lab=#net2}
N 320 130 440 130 {lab=#net3}
N 280 0 280 100 {lab=#net3}
N 280 160 280 190 {lab=GND}
N 480 160 480 190 {lab=GND}
N 480 -140 480 100 {lab=Vout}
N -100 -140 -100 100 {lab=#net4}
N -100 -230 -100 -200 {lab=VDD}
N 480 -230 480 -200 {lab=VDD}
N -60 -170 440 -170 {lab=#net4}
N -100 -100 -20 -100 {lab=#net4}
N -20 -170 -20 -100 {lab=#net4}
N 280 60 360 60 {lab=#net3}
N 360 60 360 130 {lab=#net3}
N 50 130 80 130 {lab=GND}
N -100 130 -70 130 {lab=GND}
N -130 -170 -100 -170 {lab=VDD}
N 480 -170 510 -170 {lab=VDD}
N 480 130 510 130 {lab=GND}
N 250 130 280 130 {lab=GND}
N 50 -30 80 -30 {lab=VDD}
N 280 -30 310 -30 {lab=VDD}
N 80 -90 80 -60 {lab=VDD}
N 280 -90 280 -60 {lab=VDD}
N -170 130 -140 130 {lab=V1}
N 120 130 150 130 {lab=V2}
N 480 -20 510 -20 {lab=Vout}
N -280 -80 -250 -80 {lab=VDD}
N -280 -60 -250 -60 {lab=GND}
N -280 -40 -250 -40 {lab=V1}
N -280 -20 -250 -20 {lab=V2}
N -280 0 -250 0 {lab=Vbias}
N -280 20 -250 20 {lab=Vout}
N 510 -200 510 -170 {lab=VDD}
N 480 -200 510 -200 {lab=VDD}
N -130 -200 -130 -170 {lab=VDD}
N -130 -200 -100 -200 {lab=VDD}
N 50 -60 50 -30 {lab=VDD}
N 50 -60 80 -60 {lab=VDD}
N 280 -60 310 -60 {lab=VDD}
N 310 -60 310 -30 {lab=VDD}
N 510 130 510 160 {lab=GND}
N 480 160 510 160 {lab=GND}
N 250 130 250 160 {lab=GND}
N 250 160 280 160 {lab=GND}
N 10 230 10 260 {lab=GND}
N -20 260 10 260 {lab=GND}
C {lab_wire.sym} -100 -230 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 480 -230 0 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 280 -90 0 0 {name=p3 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 80 -90 0 0 {name=p4 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -20 290 0 0 {name=p5 sig_type=std_logic lab=GND}
C {lab_wire.sym} 280 190 0 0 {name=p6 sig_type=std_logic lab=GND}
C {lab_wire.sym} 480 190 0 0 {name=p7 sig_type=std_logic lab=GND}
C {lab_wire.sym} 50 130 0 0 {name=p10 sig_type=std_logic lab=GND}
C {lab_wire.sym} -70 130 2 0 {name=p11 sig_type=std_logic lab=GND}
C {lab_wire.sym} -170 130 0 0 {name=p16 sig_type=std_logic lab=V1}
C {lab_wire.sym} 150 130 2 0 {name=p17 sig_type=std_logic lab=V2}
C {lab_wire.sym} -90 230 0 0 {name=p18 sig_type=std_logic lab=Vbias}
C {iopin.sym} -280 -80 2 0 {name=p20 lab=VDD}
C {ipin.sym} -280 -40 0 0 {name=p21 lab=V1}
C {opin.sym} -250 20 0 0 {name=p22 lab=Vout}
C {iopin.sym} -280 -60 2 0 {name=p23 lab=GND}
C {lab_wire.sym} 510 -20 2 0 {name=p24 sig_type=std_logic lab=Vout}
C {ipin.sym} -280 -20 0 0 {name=p25 lab=V2}
C {ipin.sym} -280 0 0 0 {name=p26 lab=Vbias}
C {symbols/nfet_06v0_dss.sym} 460 130 0 0 {name=M8
L=0.70u
W=0.30u
nf=1
m=1
d_sab=3.78u
s_sab=0.28u
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_06v0_dss
spiceprefix=X
}
C {symbols/nfet_06v0_dss.sym} 300 130 0 1 {name=M2
L=0.70u
W=0.30u
nf=1
m=1
d_sab=3.78u
s_sab=0.28u
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_06v0_dss
spiceprefix=X
}
C {symbols/nfet_06v0_dss.sym} 100 130 0 1 {name=M1
L=0.70u
W=0.30u
nf=1
m=1
d_sab=3.78u
s_sab=0.28u
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_06v0_dss
spiceprefix=X
}
C {symbols/nfet_06v0_dss.sym} -120 130 0 0 {name=M3
L=0.70u
W=0.30u
nf=1
m=1
d_sab=3.78u
s_sab=0.28u
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_06v0_dss
spiceprefix=X
}
C {symbols/nfet_06v0_dss.sym} -40 230 0 0 {name=M5
L=0.70u
W=0.30u
nf=1
m=1
d_sab=3.78u
s_sab=0.28u
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_06v0_dss
spiceprefix=X
}
C {symbols/pfet_06v0_dss.sym} 460 -170 0 0 {name=M9
L=0.50u
W=0.30u
nf=1
m=1
d_sab=2.78u
s_sab=0.28u
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_06v0_dss
spiceprefix=X
}
C {symbols/pfet_06v0_dss.sym} 260 -30 0 0 {name=M4
L=0.50u
W=0.30u
nf=1
m=1
d_sab=2.78u
s_sab=0.28u
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_06v0_dss
spiceprefix=X
}
C {symbols/pfet_06v0_dss.sym} -80 -170 0 1 {name=M6
L=0.50u
W=0.30u
nf=1
m=1
d_sab=2.78u
s_sab=0.28u
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_06v0_dss
spiceprefix=X
}
C {symbols/pfet_06v0_dss.sym} 100 -30 0 1 {name=M7
L=0.50u
W=0.30u
nf=1
m=1
d_sab=2.78u
s_sab=0.28u
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_06v0_dss
spiceprefix=X
}
