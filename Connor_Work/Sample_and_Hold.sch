v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 0 -100 60 -100 {lab=#net1}
N 0 40 150 40 {lab=VIN}
N -100 40 -60 40 {lab=VIN}
N 120 -100 180 -100 {lab=#net2}
N 180 -100 180 -0 {lab=#net2}
N 180 -100 240 -100 {lab=#net2}
N 210 40 360 40 {lab=VOUT}
N 280 40 280 60 {lab=VOUT}
N 90 -160 90 -140 {lab=CLK}
N 270 -160 270 -140 {lab=CLK}
N -140 -270 -140 -250 {lab=0}
N 300 -100 300 -80 {lab=0}
N 280 120 280 140 {lab=0}
N -140 -350 -140 -330 {lab=CLK}
N 180 40 180 60 {lab=0}
N -100 100 -100 120 {lab=0}
N 90 -100 90 -80 {lab=#net1}
N 40 -80 90 -80 {lab=#net1}
N 40 -100 40 -80 {lab=#net1}
N 270 -100 270 -80 {lab=0}
N -60 40 -0 40 {lab=VIN}
N -20 -0 20 -0 {lab=#net3}
N 50 -60 50 -40 {lab=#net2}
N 50 -60 180 -60 {lab=#net2}
N -100 -0 -80 -0 {lab=0}
N -50 -60 -50 -40 {lab=CLK}
N -100 -100 -0 -100 {lab=#net1}
N -180 -180 -180 -100 {lab=#net4}
N -180 -100 -160 -100 {lab=#net4}
N -180 -260 -180 -240 {lab=0}
N -130 -100 -130 -80 {lab=#net1}
N -130 -80 -80 -80 {lab=#net1}
N -80 -100 -80 -80 {lab=#net1}
N 0 -100 0 -80 {lab=#net1}
N 0 -20 0 -0 {lab=#net3}
N -130 -200 -130 -140 {lab=#net2}
N -130 -200 180 -200 {lab=#net2}
N 180 -200 180 -100 {lab=#net2}
C {vsource.sym} -180 -210 2 0 {name=V1 value=2.5 savecurrent=false}
C {symbols/nfet_03v3.sym} 180 20 1 0 {name=M1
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
model=nfet_03v3
spiceprefix=X
}
C {gnd.sym} 300 -80 0 0 {name=l1 lab=0}
C {gnd.sym} 280 140 0 0 {name=l2 lab=0}
C {vsource.sym} -140 -300 0 0 {name=V2 value="0 PULSE(0 2.5 1n 1n 1n 800n 1u)" savecurrent=false}
C {gnd.sym} -140 -250 0 0 {name=l5 lab=0}
C {devices/code_shown.sym} 20 -450 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
.lib $::180MCU_MODELS/sm141064.ngspice moscap_typical
.lib $::180MCU_MODELS/sm141064.ngspice mimcap_typical
* .lib $::180MCU_MODELS/sm141064.ngspice res_statistical
"}
C {devices/code_shown.sym} 380 -210 0 0 {name=NGSPICE only_toplevel=true
value="
.control
save all
tran 1n 100u
plot vin vout clk
plot vout clk
linearize v(vout)
fft v(vout)
display
plot mag(v(vout)) xlimit 0 500k
.endc
"}
C {gnd.sym} 180 60 0 0 {name=l6 lab=0}
C {lab_wire.sym} 360 40 2 0 {name=p17 sig_type=std_logic lab=VOUT}
C {lab_wire.sym} -80 40 0 0 {name=p1 sig_type=std_logic lab=VIN}
C {gnd.sym} -100 120 0 0 {name=l7 lab=0}
C {symbols/nfet_03v3.sym} 270 -120 1 0 {name=M2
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
model=nfet_03v3
spiceprefix=X
}
C {symbols/pfet_03v3.sym} 90 -120 1 0 {name=M3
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
C {gnd.sym} 270 -80 0 0 {name=l3 lab=0}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} 280 90 0 0 {name=C2
W=32e-6
L=31e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {symbols/nfet_03v3.sym} -50 -20 1 0 {name=M4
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
model=nfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} 50 -20 1 0 {name=M5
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
model=nfet_03v3
spiceprefix=X
}
C {gnd.sym} -100 0 0 0 {name=l4 lab=0}
C {gnd.sym} -50 0 0 0 {name=l8 lab=0}
C {gnd.sym} 50 0 0 0 {name=l9 lab=0}
C {symbols/pfet_03v3.sym} -130 -120 1 0 {name=M6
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
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} 0 -50 0 0 {name=C1
W=16e-6
L=15e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gnd.sym} -180 -260 2 0 {name=l10 lab=0}
C {lab_wire.sym} 90 -160 0 0 {name=p2 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -50 -60 0 0 {name=p3 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -140 -350 0 0 {name=p4 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 270 -160 0 0 {name=p5 sig_type=std_logic lab=CLK}
C {vsource.sym} -100 70 0 0 {name=V4 value="0 SIN(1.25 1 7k)" savecurrent=false}
