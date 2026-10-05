v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -600 240 -510 240 {lab=NBIAS}
N -610 240 -600 240 {lab=NBIAS}
N -510 240 -490 240 {lab=NBIAS}
N -510 190 -510 240 {lab=NBIAS}
N -510 180 -450 180 {lab=NBIAS}
N -450 190 -450 210 {lab=NBIAS}
N -510 180 -510 190 {lab=NBIAS}
N -510 180 -450 180 {lab=NBIAS}
N -450 180 -450 190 {lab=NBIAS}
N -650 120 -650 210 {lab=PBIAS}
N -610 90 -490 90 {lab=PBIAS}
N -450 120 -450 180 {lab=NBIAS}
N -590 90 -590 150 {lab=PBIAS}
N -650 150 -590 150 {lab=PBIAS}
N -650 40 -450 40 {lab=VDD}
N -670 90 -650 90 {lab=VDD}
N -670 50 -670 90 {lab=VDD}
N -670 40 -670 50 {lab=VDD}
N -670 40 -650 40 {lab=VDD}
N -450 90 -430 90 {lab=VDD}
N -430 40 -430 90 {lab=VDD}
N -450 40 -430 40 {lab=VDD}
N -650 40 -650 60 {lab=VDD}
N -450 40 -450 60 {lab=VDD}
N -550 10 -550 40 {lab=VDD}
N -450 270 -450 290 {lab=0}
N -450 240 -430 240 {lab=0}
N -430 240 -430 290 {lab=0}
N -450 290 -430 290 {lab=0}
N -670 240 -650 240 {lab=0}
N -450 290 -450 320 {lab=0}
N -650 270 -650 290 {lab=#net1}
N -700 320 -670 320 {lab=VDD}
N -330 10 -330 40 {lab=VDD}
N -330 100 -330 120 {lab=0}
N -650 360 -570 360 {lab=#net2}
N -650 350 -650 360 {lab=#net2}
N 70 120 70 150 {lab=#net3}
N 70 120 270 120 {lab=#net3}
N 270 120 270 150 {lab=#net3}
N 170 90 170 120 {lab=#net3}
N 170 0 170 30 {lab=VDD}
N 0 180 30 180 {lab=V1}
N 310 180 340 180 {lab=V2}
N 380 180 410 180 {lab=VCASN}
N 310 300 410 300 {lab=#net4}
N 450 330 450 360 {lab=0}
N 270 330 270 360 {lab=#net5}
N 70 330 70 360 {lab=#net6}
N -70 330 -70 360 {lab=0}
N -70 -30 -70 270 {lab=#net7}
N 70 210 70 270 {lab=#net8}
N -30 300 30 300 {lab=#net8}
N 0 240 0 300 {lab=#net8}
N 0 240 70 240 {lab=#net8}
N 270 210 270 270 {lab=#net4}
N 270 240 340 240 {lab=#net4}
N 340 240 340 300 {lab=#net4}
N 450 210 450 270 {lab=#net9}
N 450 90 450 150 {lab=VOUT}
N 450 -30 450 30 {lab=#net10}
N -70 -130 -70 -90 {lab=VDD}
N 450 -130 450 -90 {lab=VDD}
N -30 -60 410 -60 {lab=#net7}
N -70 0 0 0 {lab=#net7}
N 0 -60 0 0 {lab=#net7}
N 100 60 130 60 {lab=PBIAS}
N 380 60 410 60 {lab=VCASP}
N 450 120 480 120 {lab=VOUT}
N 70 180 100 180 {lab=VDD}
N 240 180 270 180 {lab=VDD}
N 240 300 270 300 {lab=#net5}
N -100 300 -70 300 {lab=0}
N 450 180 480 180 {lab=0}
N 480 180 480 190 {lab=0}
N 450 60 480 60 {lab=VDD}
N 450 -60 480 -60 {lab=VDD}
N -100 -60 -70 -60 {lab=VDD}
N 170 60 200 60 {lab=VDD}
N -100 330 -70 330 {lab=0}
N -100 300 -100 330 {lab=0}
N 70 300 100 300 {lab=#net6}
N 100 300 100 330 {lab=#net6}
N 70 330 100 330 {lab=#net6}
N 240 300 240 330 {lab=#net5}
N 240 330 270 330 {lab=#net5}
N 450 300 480 300 {lab=0}
N 480 300 480 330 {lab=0}
N 450 330 480 330 {lab=0}
N 650 -10 650 20 {lab=V1}
N 650 80 650 100 {lab=0}
N 730 -10 730 20 {lab=V2}
N 730 80 730 100 {lab=0}
N 810 -10 810 20 {lab=VCASP}
N 810 80 810 100 {lab=0}
N 890 -10 890 20 {lab=VCASN}
N 890 80 890 100 {lab=0}
N 480 120 530 120 {lab=VOUT}
N 530 120 560 120 {lab=VOUT}
N 530 180 530 190 {lab=0}
N 270 420 270 430 {lab=0}
N 70 420 70 430 {lab=0}
C {iopin.sym} -550 10 0 0 {name=p1 lab=VDD}
C {lab_wire.sym} -700 320 0 0 {name=p4 sig_type=std_logic lab=VDD
}
C {iopin.sym} -450 180 0 0 {name=p6 lab=NBIAS
}
C {iopin.sym} -650 150 0 1 {name=p7 lab=PBIAS}
C {gf180mcu_fd_pr/ppolyf_u_1k.sym} -650 320 0 0 {name=R2
W=1e-6
L=100e-6
model=ppolyf_u_1k
spiceprefix=X
m=1}
C {symbols/pfet_03v3.sym} -470 90 0 0 {name=M1
L=0.5u
W=8u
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
C {symbols/pfet_03v3.sym} -630 90 2 0 {name=M2
L=0.5u
W=8u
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
C {symbols/nfet_03v3.sym} -470 240 0 0 {name=M3
L=0.5u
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
C {symbols/nfet_03v3.sym} -630 240 2 0 {name=M4
L=0.5u
W=96u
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
C {vsource.sym} -330 70 0 0 {name=Vdd value=3.3 savecurrent=false}
C {gnd.sym} -330 120 0 0 {name=l1 lab=0}
C {lab_wire.sym} -330 10 0 0 {name=p8 sig_type=std_logic lab=VDD
}
C {vsource.sym} -570 390 0 0 {name=vmeas value=0 savecurrent=false}
C {gnd.sym} -450 320 0 0 {name=l4 lab=0}
C {gnd.sym} -670 240 0 0 {name=l5 lab=0}
C {gnd.sym} -570 420 0 0 {name=l2 lab=0}
C {symbols/pfet_03v3.sym} 50 180 0 0 {name=M5
L=0.28u
W=20u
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
C {symbols/pfet_03v3.sym} 290 180 2 0 {name=M6
L=0.28u
W=20u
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
C {symbols/pfet_03v3.sym} 150 60 0 0 {name=M7
L=0.28u
W=10u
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
C {symbols/pfet_03v3.sym} -50 -60 2 0 {name=M8
L=10u
W=10u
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
C {symbols/pfet_03v3.sym} 430 -60 0 0 {name=M9
L=10u
W=10u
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
C {symbols/nfet_03v3.sym} 430 300 0 0 {name=M10
L=10u
W=10u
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
C {symbols/nfet_03v3.sym} -50 300 2 0 {name=M12
L=10u
W=10u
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
C {symbols/nfet_03v3.sym} 290 300 2 0 {name=M13
L=10u
W=10u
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
C {symbols/nfet_03v3.sym} 430 180 0 0 {name=M14
L=10u
W=10u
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
C {symbols/pfet_03v3.sym} 430 60 0 0 {name=M15
L=10u
W=10u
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
C {symbols/nfet_03v3.sym} 50 300 0 0 {name=M16
L=10u
W=10u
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
C {gnd.sym} -70 360 0 0 {name=l3 lab=0}
C {gnd.sym} 70 430 0 0 {name=l6 lab=0}
C {gnd.sym} 270 430 0 0 {name=l7 lab=0}
C {gnd.sym} 450 360 0 0 {name=l8 lab=0}
C {lab_wire.sym} -70 -130 0 0 {name=p2 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} 450 -130 0 0 {name=p3 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} 170 0 0 0 {name=p5 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} 100 60 0 0 {name=p9 sig_type=std_logic lab=PBIAS
}
C {lab_wire.sym} 240 180 0 0 {name=p10 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} 100 180 2 0 {name=p11 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} 200 60 2 0 {name=p12 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} 480 60 2 0 {name=p13 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} 480 -60 2 0 {name=p14 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} -100 -60 0 0 {name=p15 sig_type=std_logic lab=VDD
}
C {gnd.sym} 480 190 0 0 {name=l9 lab=0}
C {vsource.sym} 650 50 0 0 {name=V1 value=1.649155 savecurrent=false}
C {gnd.sym} 650 100 0 0 {name=l10 lab=0}
C {lab_wire.sym} 650 -10 0 0 {name=p16 sig_type=std_logic lab=V1
}
C {vsource.sym} 730 50 0 0 {name=V2 value="1.649155 AC 1u" savecurrent=false}
C {gnd.sym} 730 100 0 0 {name=l11 lab=0}
C {lab_wire.sym} 730 -10 0 0 {name=p17 sig_type=std_logic lab=V2
}
C {vsource.sym} 810 50 0 0 {name=Vcasp value=0 savecurrent=false}
C {gnd.sym} 810 100 0 0 {name=l12 lab=0}
C {lab_wire.sym} 810 -10 0 0 {name=p18 sig_type=std_logic lab=VCASP
}
C {vsource.sym} 890 50 0 0 {name=Vcasn value=3.3 savecurrent=false}
C {gnd.sym} 890 100 0 0 {name=l13 lab=0}
C {lab_wire.sym} 890 -10 0 0 {name=p19 sig_type=std_logic lab=VCASN
}
C {lab_wire.sym} 380 180 0 0 {name=p20 sig_type=std_logic lab=VCASN
}
C {lab_wire.sym} 340 180 2 0 {name=p21 sig_type=std_logic lab=V2
}
C {lab_wire.sym} 380 60 0 0 {name=p22 sig_type=std_logic lab=VCASP
}
C {lab_wire.sym} 0 180 0 0 {name=p23 sig_type=std_logic lab=V1
}
C {gf180mcu_fd_pr/cap_pmos_03v3.sym} 530 150 0 0 {name=C1
W=25.3e-6
L=10e-6
model=cap_pmos_03v3
spiceprefix=X
m=1}
C {lab_wire.sym} 560 120 2 0 {name=p24 sig_type=std_logic lab=VOUT
}
C {gnd.sym} 530 190 0 0 {name=l14 lab=0}
C {vsource.sym} 70 390 0 0 {name=vmeas1 value=0 savecurrent=false}
C {vsource.sym} 270 390 0 0 {name=vmeas2 value=0 savecurrent=false}
