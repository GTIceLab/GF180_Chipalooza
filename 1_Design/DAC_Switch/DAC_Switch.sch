v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 170 -200 180 -200 {lab=#net1}
N 180 -200 180 -40 {lab=#net1}
N 170 -40 180 -40 {lab=#net1}
N 180 80 180 240 {lab=#net1}
N 170 240 180 240 {lab=#net1}
N 170 80 180 80 {lab=#net1}
N 180 -120 210 -120 {lab=#net1}
N 180 160 210 160 {lab=#net1}
N 100 80 110 80 {lab=Vref}
N 100 80 100 240 {lab=Vref}
N 100 240 110 240 {lab=Vref}
N 100 -200 110 -200 {lab=Vin}
N 100 -200 100 -40 {lab=Vin}
N 100 -40 110 -40 {lab=Vin}
N 60 -120 100 -120 {lab=Vin}
N 60 160 100 160 {lab=Vref}
N 210 -120 210 160 {lab=#net1}
N 210 20 240 20 {lab=#net1}
N 140 -260 140 -240 {lab=SEL_N}
N 100 40 140 40 {lab=SEL}
N 100 -0 140 -0 {lab=SEL}
N 110 280 140 280 {lab=SEL_N}
N 100 -260 140 -260 {lab=SEL_N}
N -160 10 -160 30 {lab=SEL_N}
N -210 -20 -200 -20 {lab=SEL}
N -210 -20 -210 60 {lab=SEL}
N -210 60 -200 60 {lab=SEL}
N -220 20 -210 20 {lab=SEL}
N -160 20 -120 20 {lab=SEL_N}
N -160 -70 -160 -50 {lab=VDD}
N -160 -20 -150 -20 {lab=VDD}
N -150 -60 -150 -20 {lab=VDD}
N -160 -60 -150 -60 {lab=VDD}
N -160 90 -160 110 {lab=GND}
N -160 60 -150 60 {lab=GND}
N -150 60 -150 100 {lab=GND}
N -160 100 -150 100 {lab=GND}
N -240 20 -220 20 {lab=SEL}
N 140 -80 140 -40 {lab=VDD}
N 140 -200 140 -160 {lab=GND}
N 140 80 140 120 {lab=GND}
N 140 200 140 240 {lab=VDD}
N 300 20 320 20 {lab=DAC_SUM}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} 140 60 1 0 {name=M1
L=0.28u
W=5u
nf=2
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_03v3.sym} 140 260 1 1 {name=M2
L=0.28u
W=14u
nf=4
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} 140 -220 1 0 {name=M3
L=0.28u
W=5u
nf=2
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_03v3.sym} 140 -20 1 1 {name=M4
L=0.28u
W=14u
nf=4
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
C {ipin.sym} -330 -140 0 0 {name=p1 lab=Vin}
C {ipin.sym} -330 -120 0 0 {name=p2 lab=Vref}
C {ipin.sym} -330 -100 0 0 {name=p3 lab=SEL}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} -180 60 0 0 {name=M5
L=0.28u
W=1.2u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_03v3.sym} -180 -20 0 0 {name=M6
L=0.28u
W=2.4u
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
C {iopin.sym} -350 -80 0 0 {name=p4 lab=VDD}
C {iopin.sym} -350 -60 0 0 {name=p5 lab=GND}
C {lab_wire.sym} -160 -70 0 0 {name=p6 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -160 110 2 1 {name=p7 sig_type=std_logic lab=GND}
C {lab_wire.sym} 140 -80 1 0 {name=p8 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 140 -160 1 1 {name=p9 sig_type=std_logic lab=GND}
C {lab_wire.sym} 140 200 1 0 {name=p10 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 140 120 1 1 {name=p11 sig_type=std_logic lab=GND}
C {lab_wire.sym} -240 20 0 0 {name=p12 sig_type=std_logic lab=SEL}
C {lab_wire.sym} -120 20 0 1 {name=p13 sig_type=std_logic lab=SEL_N}
C {lab_wire.sym} 60 -120 0 0 {name=p14 sig_type=std_logic lab=Vin}
C {lab_wire.sym} 60 160 0 0 {name=p15 sig_type=std_logic lab=Vref}
C {lab_wire.sym} 100 40 0 0 {name=p16 sig_type=std_logic lab=SEL}
C {lab_wire.sym} 110 280 0 0 {name=p17 sig_type=std_logic lab=SEL_N}
C {lab_wire.sym} 100 0 0 0 {name=p18 sig_type=std_logic lab=SEL}
C {lab_wire.sym} 100 -260 0 0 {name=p19 sig_type=std_logic lab=SEL_N}
C {opin.sym} -340 -160 0 0 {name=p20 lab=DAC_SUM}
C {lab_wire.sym} 320 20 0 1 {name=p21 sig_type=std_logic lab=DAC_SUM}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/cap_mim_2f0fF.sym} 270 20 1 1 {name=C1
W=11.54e-6
L=8e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
