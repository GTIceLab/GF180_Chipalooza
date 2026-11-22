v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -860 -490 -860 -470 {lab=0}
N -860 -570 -860 -550 {lab=CLK}
N -650 -490 -650 -470 {lab=0}
N -650 -570 -650 -550 {lab=VDD}
N -550 -490 -550 -470 {lab=0}
N -550 -570 -550 -550 {lab=CLKB}
N -740 -60 -740 60 {lab=#net1}
N -740 120 -740 140 {lab=0}
N -740 -140 -740 -120 {lab=VDD}
N -800 -90 -780 -90 {lab=CLK}
N -800 -90 -800 90 {lab=CLK}
N -800 90 -780 90 {lab=CLK}
N -820 0 -800 0 {lab=CLK}
N -520 -220 -520 -120 {lab=#net2}
N -520 -60 -520 40 {lab=#net3}
N -520 -300 -520 -280 {lab=VDD}
N -150 -310 -150 -290 {lab=VDD}
N -480 -250 -180 -250 {lab=BOOT}
N -120 -250 -80 -250 {lab=#net4}
N -50 -360 -50 -290 {lab=#net1}
N -640 -360 -50 -360 {lab=#net1}
N -640 -360 -640 70 {lab=#net1}
N -640 70 -560 70 {lab=#net1}
N -740 0 -640 -0 {lab=#net1}
N -520 100 -520 120 {lab=0}
N -740 90 -720 90 {lab=0}
N -720 90 -720 120 {lab=0}
N -740 120 -720 120 {lab=0}
N -520 70 -500 70 {lab=0}
N -500 70 -500 100 {lab=0}
N -520 100 -500 100 {lab=0}
N -740 -120 -720 -120 {lab=VDD}
N -720 -120 -720 -90 {lab=VDD}
N -740 -90 -720 -90 {lab=VDD}
N -540 -250 -520 -250 {lab=#net2}
N -540 -250 -540 -220 {lab=#net2}
N -540 -220 -520 -220 {lab=#net2}
N -440 -130 -420 -130 {lab=CLK}
N -440 -130 -440 -70 {lab=CLK}
N -440 -70 -420 -70 {lab=CLK}
N -460 -100 -440 -100 {lab=CLK}
N -380 -180 -380 -160 {lab=VDD}
N -380 -160 -360 -160 {lab=VDD}
N -360 -160 -360 -130 {lab=VDD}
N -380 -130 -360 -130 {lab=VDD}
N -520 -220 -320 -220 {lab=#net2}
N -290 -180 -290 -100 {lab=#net5}
N -380 -100 -290 -100 {lab=#net5}
N -170 40 -130 40 {lab=VIN}
N -520 40 -230 40 {lab=#net3}
N -380 -40 -380 40 {lab=#net3}
N -290 -40 -290 40 {lab=#net3}
N -250 -70 -100 -70 {lab=BOOT}
N -100 -70 -100 -0 {lab=BOOT}
N -200 -70 -200 -0 {lab=BOOT}
N -150 40 -150 60 {lab=VIN}
N -290 -230 -290 -220 {lab=#net2}
N -320 -230 -290 -230 {lab=#net2}
N -320 -230 -320 -220 {lab=#net2}
N -200 -250 -200 -70 {lab=BOOT}
N -260 -220 -200 -220 {lab=BOOT}
N -70 40 -50 40 {lab=VOUT}
N -30 40 -30 60 {lab=VOUT}
N -50 40 -0 40 {lab=VOUT}
N -30 120 -30 140 {lab=0}
N -200 40 -200 60 {lab=0}
N -100 40 -100 60 {lab=0}
N -330 -70 -330 -50 {lab=0}
N -380 -70 -290 -70 {lab=0}
N -150 -250 -150 -230 {lab=0}
N -50 -250 -50 -230 {lab=0}
N -150 160 -150 180 {lab=0}
N -150 60 -150 100 {lab=VIN}
C {vsource.sym} -650 -520 0 0 {name=V1 value=2.5 savecurrent=false}
C {vsource.sym} -860 -520 0 0 {name=V3 value="0 PULSE(0 2.5 0 1n 1n 100n 1u)" savecurrent=false}
C {gnd.sym} -860 -470 0 0 {name=l8 lab=0}
C {devices/code_shown.sym} -430 -580 0 0 {name=MODELS1 only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice

.param sw_stat_global=1
.param sw_stat_mismatch=1

.param temp=140

.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
.lib $::180MCU_MODELS/sm141064.ngspice moscap_typical
.lib $::180MCU_MODELS/sm141064.ngspice mimcap_typical
"}
C {devices/code_shown.sym} 40 -220 0 0 {name=NGSPICE1 only_toplevel=true
value="
.control
save all
tran 1n 10u
plot vin vout

meas tran v_before FIND v(vout) AT=9.0999u
meas tran v_after FIND v(vout) AT=9.101u

let hold_step = v_after-v_before

print v_before
print v_after
print hold_step

plot v(vout) v(clk) xlimit 9.095u 9.110u

linearize v(vout)
fft v(vout)
display
plot mag(v(vout)) xlimit 0 500k

.endc

.temp 27
"}
C {gnd.sym} -650 -470 0 0 {name=l15 lab=0}
C {lab_wire.sym} -860 -570 0 0 {name=p6 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -650 -570 0 0 {name=p9 sig_type=std_logic lab=VDD}
C {vsource.sym} -550 -520 0 0 {name=V2 value="0 PULSE(0 2.5 100n 1n 1n 900n 1u)" savecurrent=false}
C {gnd.sym} -550 -470 0 0 {name=l6 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {lab_wire.sym} -550 -570 0 0 {name=p3 sig_type=std_logic lab=CLKB
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {symbols/pfet_03v3.sym} -760 -90 0 0 {name=M1
L=0.5u
W=4u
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
C {symbols/nfet_03v3.sym} -760 90 0 0 {name=M2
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
C {lab_wire.sym} -740 -140 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {gnd.sym} -740 140 0 0 {name=l1 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {lab_wire.sym} -820 0 0 0 {name=p2 sig_type=std_logic lab=CLK}
C {symbols/pfet_03v3.sym} -500 -250 2 0 {name=M3
L=0.5u
W=4u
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
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -520 -90 2 0 {name=C1
W=16e-6
L=15e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {symbols/nfet_03v3.sym} -540 70 0 0 {name=M4
L=0.5u
W=4u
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
C {lab_wire.sym} -520 -300 0 0 {name=p4 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} -150 -270 1 0 {name=M5
L=0.5u
W=4u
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
C {symbols/nfet_03v3.sym} -50 -270 1 0 {name=M6
L=0.5u
W=4u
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
C {gnd.sym} -20 -250 3 0 {name=l2 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {lab_wire.sym} -150 -310 0 0 {name=p5 sig_type=std_logic lab=VDD}
C {gnd.sym} -520 120 0 0 {name=l3 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {symbols/pfet_03v3.sym} -400 -130 0 0 {name=M8
L=0.5u
W=4u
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
C {symbols/nfet_03v3.sym} -400 -70 0 0 {name=M9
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
C {lab_wire.sym} -460 -100 0 0 {name=p7 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -380 -180 0 0 {name=p8 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} -290 -200 3 0 {name=M11
L=0.5u
W=4u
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
C {symbols/nfet_03v3.sym} -270 -70 2 0 {name=M12
L=0.5u
W=4u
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
C {symbols/nfet_03v3.sym} -200 20 1 0 {name=M13
L=0.5u
W=4u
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
C {symbols/nfet_03v3.sym} -100 20 1 0 {name=M14
L=0.5u
W=20u
nf=10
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
C {lab_wire.sym} -150 60 3 0 {name=p10 sig_type=std_logic lab=VIN}
C {lab_wire.sym} 0 40 2 0 {name=p11 sig_type=std_logic lab=VOUT}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -30 90 0 0 {name=C2
W=16e-6
L=15e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gnd.sym} -200 60 0 0 {name=l4 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {gnd.sym} -30 140 0 0 {name=l5 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {gnd.sym} -100 60 0 0 {name=l7 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {gnd.sym} -330 -50 0 0 {name=l9 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {gnd.sym} -150 -230 0 0 {name=l10 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {gnd.sym} -50 -230 0 0 {name=l11 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {gnd.sym} -150 180 0 0 {name=l12 lab=0}
C {vsource.sym} -150 130 0 0 {name=V4 value="0 SIN(1.25 1 270k)" savecurrent=false}
C {lab_wire.sym} -100 -20 0 0 {name=p12 sig_type=std_logic lab=BOOT}
