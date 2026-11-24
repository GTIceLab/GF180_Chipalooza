v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -450 -350 -450 -330 {lab=0}
N -450 -430 -450 -410 {lab=CLK}
N -240 -350 -240 -330 {lab=0}
N -240 -430 -240 -410 {lab=VDD}
N -140 -350 -140 -330 {lab=0}
N -140 -430 -140 -410 {lab=CLKB}
N -330 80 -330 200 {lab=#net1}
N -330 260 -330 280 {lab=0}
N -330 0 -330 20 {lab=VDD}
N -390 50 -370 50 {lab=CLK}
N -390 50 -390 230 {lab=CLK}
N -390 230 -370 230 {lab=CLK}
N -410 140 -390 140 {lab=CLK}
N -110 -80 -110 20 {lab=#net2}
N -110 80 -110 180 {lab=#net3}
N -110 -160 -110 -140 {lab=VDD}
N 260 -170 260 -150 {lab=VDD}
N -70 -110 230 -110 {lab=BOOT}
N 290 -110 330 -110 {lab=#net4}
N 360 -220 360 -150 {lab=#net1}
N -230 -220 360 -220 {lab=#net1}
N -230 -220 -230 210 {lab=#net1}
N -230 210 -150 210 {lab=#net1}
N -330 140 -230 140 {lab=#net1}
N -110 240 -110 260 {lab=0}
N -330 230 -310 230 {lab=0}
N -310 230 -310 260 {lab=0}
N -330 260 -310 260 {lab=0}
N -110 210 -90 210 {lab=0}
N -90 210 -90 240 {lab=0}
N -110 240 -90 240 {lab=0}
N -330 20 -310 20 {lab=VDD}
N -310 20 -310 50 {lab=VDD}
N -330 50 -310 50 {lab=VDD}
N -130 -110 -110 -110 {lab=#net2}
N -130 -110 -130 -80 {lab=#net2}
N -130 -80 -110 -80 {lab=#net2}
N -30 10 -10 10 {lab=CLK}
N -30 10 -30 70 {lab=CLK}
N -30 70 -10 70 {lab=CLK}
N -50 40 -30 40 {lab=CLK}
N 30 -40 30 -20 {lab=VDD}
N 30 -20 50 -20 {lab=VDD}
N 50 -20 50 10 {lab=VDD}
N 30 10 50 10 {lab=VDD}
N -110 -80 90 -80 {lab=#net2}
N 120 -40 120 40 {lab=#net5}
N 30 40 120 40 {lab=#net5}
N 240 180 280 180 {lab=VIN}
N -110 180 180 180 {lab=#net3}
N 30 100 30 180 {lab=#net3}
N 120 100 120 180 {lab=#net3}
N 160 70 310 70 {lab=BOOT}
N 390 70 390 140 {lab=BOOT}
N 210 70 210 140 {lab=BOOT}
N 260 180 260 200 {lab=VIN}
N 120 -90 120 -80 {lab=#net2}
N 90 -90 120 -90 {lab=#net2}
N 90 -90 90 -80 {lab=#net2}
N 210 -110 210 70 {lab=BOOT}
N 150 -80 210 -80 {lab=BOOT}
N 500 180 520 180 {lab=VOUT}
N 540 180 540 200 {lab=VOUT}
N 520 180 570 180 {lab=VOUT}
N 540 260 540 280 {lab=0}
N 210 180 210 200 {lab=0}
N 470 180 470 200 {lab=0}
N 80 70 80 90 {lab=0}
N 30 70 120 70 {lab=0}
N 260 -110 260 -90 {lab=0}
N 360 -110 360 -90 {lab=0}
N 260 300 260 320 {lab=0}
N 260 200 260 240 {lab=VIN}
N 390 180 390 200 {lab=0}
N 310 180 310 200 {lab=0}
N 420 180 440 180 {lab=VOUT}
N 340 180 360 180 {lab=VIN}
N 310 70 390 70 {lab=BOOT}
N 310 120 310 140 {lab=CLKB}
N 470 120 470 140 {lab=CLKB}
N 280 160 280 180 {lab=VIN}
N 280 160 340 160 {lab=VIN}
N 340 160 340 180 {lab=VIN}
N 440 160 440 180 {lab=VOUT}
N 440 160 500 160 {lab=VOUT}
N 500 160 500 180 {lab=VOUT}
C {vsource.sym} -240 -380 0 0 {name=V3 value=2.5 savecurrent=false}
C {vsource.sym} -450 -380 0 0 {name=V5 value="0 PULSE(0 2.5 0 10p 10p 100n 1u)" savecurrent=false}
C {gnd.sym} -450 -330 0 0 {name=l8 lab=0}
C {devices/code_shown.sym} 170 -440 0 0 {name=MODELS1 only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice

.param sw_stat_global=1
.param sw_stat_mismatch=1

.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
.lib $::180MCU_MODELS/sm141064.ngspice moscap_typical
.lib $::180MCU_MODELS/sm141064.ngspice mimcap_typical
"}
C {devices/code_shown.sym} 710 -430 0 0 {name=NGSPICE1 only_toplevel=true
value="
.control
save all
tran 1n 10u
plot vin vout

meas tran v_before FIND v(vout) AT=8.0999u
meas tran v_after FIND v(vout) AT=8.101u

let hold_step = v_after-v_before

print v_before
print v_after
print hold_step

plot v(vout) v(clk) xlimit 8.095u 8.110u

wrdata /home/ece4430/GF180_SimData/sample_and_hold.csv v(vin) v(vout)

linearize v(vout)
fft v(vout)
display
plot mag(v(vout)) xlimit 0 500k

.endc

.temp 27
"}
C {gnd.sym} -240 -330 0 0 {name=l15 lab=0}
C {lab_wire.sym} -450 -430 0 0 {name=p6 sig_type=std_logic lab=CLK}
C {lab_wire.sym} -240 -430 0 0 {name=p9 sig_type=std_logic lab=VDD}
C {vsource.sym} -140 -380 0 0 {name=V6 value="0 PULSE(0 2.5 100n 10p 10p 900n 1u)" savecurrent=false}
C {gnd.sym} -140 -330 0 0 {name=l3 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {lab_wire.sym} -140 -430 0 0 {name=p5 sig_type=std_logic lab=CLKB
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {symbols/pfet_03v3.sym} -350 50 0 0 {name=M4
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
model=pfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} -350 230 0 0 {name=M5
L=0.5u
W=1u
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
C {lab_wire.sym} -330 0 0 0 {name=p7 sig_type=std_logic lab=VDD}
C {gnd.sym} -330 280 0 0 {name=l4 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {lab_wire.sym} -410 140 0 0 {name=p8 sig_type=std_logic lab=CLK}
C {symbols/pfet_03v3.sym} -90 -110 2 0 {name=M6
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
model=pfet_03v3
spiceprefix=X
}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} -110 50 2 0 {name=C1
W=10e-6
L=10e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {symbols/nfet_03v3.sym} -130 210 0 0 {name=M7
L=0.5u
W=1u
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
C {lab_wire.sym} -110 -160 0 0 {name=p10 sig_type=std_logic lab=VDD}
C {symbols/nfet_03v3.sym} 260 -130 1 0 {name=M8
L=0.5u
W=1u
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
C {symbols/nfet_03v3.sym} 360 -130 1 0 {name=M9
L=0.5u
W=1u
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
C {gnd.sym} 390 -110 3 0 {name=l9 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {lab_wire.sym} 260 -170 0 0 {name=p11 sig_type=std_logic lab=VDD}
C {gnd.sym} -110 260 0 0 {name=l10 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {symbols/pfet_03v3.sym} 10 10 0 0 {name=M10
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
model=pfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} 10 70 0 0 {name=M11
L=0.5u
W=1u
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
C {lab_wire.sym} -50 40 0 0 {name=p12 sig_type=std_logic lab=CLK}
C {lab_wire.sym} 30 -40 0 0 {name=p13 sig_type=std_logic lab=VDD}
C {symbols/pfet_03v3.sym} 120 -60 3 0 {name=M12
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
model=pfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} 140 70 2 0 {name=M13
L=0.5u
W=1u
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
C {symbols/nfet_03v3.sym} 210 160 1 0 {name=M14
L=0.5u
W=1u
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
C {symbols/nfet_03v3.sym} 470 160 1 0 {name=M15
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
C {lab_wire.sym} 260 200 3 0 {name=p14 sig_type=std_logic lab=VIN}
C {lab_wire.sym} 570 180 2 0 {name=p15 sig_type=std_logic lab=VOUT}
C {gf180mcu_fd_pr/cap_mim_2f0fF.sym} 540 230 0 0 {name=C3
W=50e-6
L=48e-6
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {gnd.sym} 210 200 0 0 {name=l11 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {gnd.sym} 540 280 0 0 {name=l12 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {gnd.sym} 470 200 0 0 {name=l13 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {gnd.sym} 80 90 0 0 {name=l14 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {gnd.sym} 260 -90 0 0 {name=l16 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {gnd.sym} 360 -90 0 0 {name=l17 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {gnd.sym} 260 320 0 0 {name=l18 lab=0}
C {vsource.sym} 260 270 0 0 {name=V7 value="0 SIN(1.25 1 270k)" savecurrent=false}
C {lab_wire.sym} 390 120 0 0 {name=p16 sig_type=std_logic lab=BOOT}
C {symbols/nfet_03v3.sym} 390 160 1 0 {name=M1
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
C {gnd.sym} 390 200 0 0 {name=l1 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {symbols/nfet_03v3.sym} 310 160 1 0 {name=M2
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
C {gnd.sym} 310 200 0 0 {name=l2 lab=0
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {lab_wire.sym} 310 120 0 0 {name=p1 sig_type=std_logic lab=CLKB
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
C {lab_wire.sym} 470 120 0 0 {name=p2 sig_type=std_logic lab=CLKB
value="0 PULSE(0 2.5 201n 1n 1n 800n 1u)"}
