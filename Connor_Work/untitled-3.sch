v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -100 220 -60 220 {lab=VIN}
N 80 -40 140 -40 {lab=#net1}
N 140 -40 140 60 {lab=#net1}
N 140 -40 200 -40 {lab=#net1}
N 320 220 470 220 {lab=VOUT}
N 390 220 390 240 {lab=VOUT}
N 350 -100 350 -80 {lab=CLK}
N -450 -210 -450 -190 {lab=0}
N 380 -40 380 -20 {lab=0}
N 390 300 390 320 {lab=0}
N -450 -290 -450 -270 {lab=CLK}
N 290 220 290 240 {lab=0}
N 0 280 0 300 {lab=0}
N 50 -60 50 -40 {lab=#net2}
N 0 -60 50 -60 {lab=#net2}
N 350 -40 350 -20 {lab=0}
N -60 220 0 220 {lab=VIN}
N -330 60 -290 60 {lab=#net3}
N 10 0 10 20 {lab=#net1}
N 10 0 140 0 {lab=#net1}
N -410 60 -390 60 {lab=0}
N -360 0 -360 20 {lab=CLK}
N -410 -40 -310 -40 {lab=#net2}
N -490 -80 -490 -40 {lab=VDD}
N -490 -40 -470 -40 {lab=VDD}
N -240 -210 -240 -190 {lab=0}
N -440 -40 -440 -20 {lab=#net2}
N -440 -20 -390 -20 {lab=#net2}
N -390 -40 -390 -20 {lab=#net2}
N -310 -40 -310 -20 {lab=#net2}
N -310 40 -310 60 {lab=#net3}
N -440 -140 -440 -80 {lab=#net1}
N -170 -140 140 -140 {lab=#net1}
N 140 -140 140 -40 {lab=#net1}
N 0 220 260 220 {lab=VIN}
N 200 160 220 160 {lab=VIN}
N 220 160 220 220 {lab=VIN}
N 170 100 170 120 {lab=#net1}
N 170 100 290 100 {lab=#net1}
N 290 100 290 180 {lab=#net1}
N 50 100 170 100 {lab=#net1}
N -120 30 -120 70 {lab=#net1}
N -180 0 -160 0 {lab=CLKB}
N -180 -0 -180 100 {lab=CLKB}
N -180 100 -160 100 {lab=CLKB}
N 280 -40 320 -40 {lab=#net4}
N 250 -100 250 -80 {lab=VDD}
N 200 -40 220 -40 {lab=#net1}
N -240 -290 -240 -270 {lab=VDD}
N -440 -140 -170 -140 {lab=#net1}
N -290 130 10 130 {lab=#net3}
N -290 60 -290 130 {lab=#net3}
N -120 -60 -120 -30 {lab=VDD}
N 10 20 10 70 {lab=#net1}
N -120 50 10 50 {lab=#net1}
N -40 -100 -40 -40 {lab=#net2}
N -310 -100 -40 -100 {lab=#net2}
N -310 -100 -310 -40 {lab=#net2}
N 140 60 140 100 {lab=#net1}
N -40 -40 20 -40 {lab=#net2}
N 0 -60 0 -40 {lab=#net2}
N 10 160 140 160 {lab=#net3}
N 10 130 10 160 {lab=#net3}
N -120 -30 -100 -30 {lab=VDD}
N -100 -30 -100 -0 {lab=VDD}
N -120 0 -100 0 {lab=VDD}
N 250 -40 250 -20 {lab=0}
N -140 -210 -140 -190 {lab=0}
N -140 -290 -140 -270 {lab=CLKB}
C {vsource.sym} -240 -240 0 0 {name=V1 value=2.5 savecurrent=false}
C {symbols/nfet_03v3.sym} 290 200 1 0 {name=M2
L=0.28u
W=100u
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
C {gnd.sym} 380 -20 0 0 {name=l2 lab=0}
C {gnd.sym} 390 320 0 0 {name=l4 lab=0}
C {vsource.sym} -450 -240 0 0 {name=V3 value="0 PULSE(0 2.5 1n 1n 1n 200n 1u)" savecurrent=false}
C {gnd.sym} -450 -190 0 0 {name=l8 lab=0}
C {devices/code_shown.sym} -20 -390 0 0 {name=MODELS1 only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
.lib $::180MCU_MODELS/sm141064.ngspice moscap_typical
.lib $::180MCU_MODELS/sm141064.ngspice mimcap_typical
* .lib $::180MCU_MODELS/sm141064.ngspice res_statistical
"}
C {devices/code_shown.sym} 450 -150 0 0 {name=NGSPICE1 only_toplevel=true
value="
.control
save all
tran 1n 100u
plot vin vout clk
plot vout clk clkb
linearize v(vout)
fft v(vout)
display
plot mag(v(vout)) xlimit 0 500k
.endc
"}
C {gnd.sym} 290 240 0 0 {name=l9 lab=0}
C {lab_wire.sym} 470 220 2 0 {name=p1 sig_type=std_logic lab=VOUT}
C {lab_wire.sym} -100 220 0 0 {name=p2 sig_type=std_logic lab=VIN}
C {gnd.sym} 0 300 0 0 {name=l10 lab=0}
C {symbols/nfet_03v3.sym} 350 -60 1 0 {name=M3
L=0.28u
W=50u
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
C {symbols/pfet_03v3.sym} 50 -20 3 0 {name=M4
L=0.28u
W=15u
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
C {gnd.sym} 350 -20 0 0 {name=l11 lab=0}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} 390 270 0 0 {name=C2
W=25e-6
L=24e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {symbols/nfet_03v3.sym} -360 40 1 0 {name=M5
L=0.28u
W=15u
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
C {symbols/nfet_03v3.sym} 30 100 2 0 {name=M6
L=0.28u
W=25u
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
C {gnd.sym} -410 60 0 0 {name=l12 lab=0}
C {gnd.sym} -360 60 0 0 {name=l13 lab=0}
C {gnd.sym} 10 100 1 0 {name=l14 lab=0}
C {symbols/pfet_03v3.sym} -440 -60 1 0 {name=M7
L=0.28u
W=25u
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
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -310 10 0 0 {name=C1
W=16e-6
L=15e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gnd.sym} -240 -190 0 0 {name=l15 lab=0}
C {lab_wire.sym} -360 0 0 0 {name=p5 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -450 -290 0 0 {name=p6 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 350 -100 0 0 {name=p7 sig_type=std_logic lab=CLK}
C {vsource.sym} 0 250 0 0 {name=V4 value="0 SIN(1.25 1 27k)" savecurrent=false}
C {symbols/nfet_03v3.sym} 170 140 1 0 {name=M1
L=0.28u
W=25u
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
C {gnd.sym} 170 160 0 0 {name=l1 lab=0}
C {symbols/nfet_03v3.sym} -140 100 0 0 {name=M8
L=0.28u
W=5u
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
C {gnd.sym} -120 100 3 0 {name=l3 lab=0}
C {symbols/pfet_03v3.sym} -140 0 0 0 {name=M9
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
C {lab_wire.sym} -180 50 2 0 {name=p4 sig_type=std_logic lab=CLKB}
C {symbols/nfet_03v3.sym} 250 -60 1 0 {name=M10
L=0.28u
W=50u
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
C {lab_wire.sym} 250 -100 0 0 {name=p8 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -240 -290 0 0 {name=p9 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -490 -80 0 0 {name=p10 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -120 -60 0 0 {name=p11 sig_type=std_logic lab=VDD}
C {gnd.sym} 250 -20 0 0 {name=l5 lab=0}
C {vsource.sym} -140 -240 0 0 {name=V2 value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)" savecurrent=false}
C {gnd.sym} -140 -190 0 0 {name=l6 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {lab_wire.sym} -140 -290 0 0 {name=p3 sig_type=std_logic lab=CLKB
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
