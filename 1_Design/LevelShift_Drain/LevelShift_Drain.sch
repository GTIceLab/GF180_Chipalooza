v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -250 -190 -250 -180 {lab=VOUT[0:3]}
N -450 -290 -350 -290 {lab=VINJ}
N -450 -290 -450 -250 {lab=VINJ}
N -350 -290 -250 -290 {lab=VINJ}
N -250 -290 -250 -250 {lab=VINJ}
N -410 -220 -380 -220 {lab=VOUT[0:3]}
N -380 -220 -300 -140 {lab=VOUT[0:3]}
N -300 -140 -250 -140 {lab=VOUT[0:3]}
N -320 -220 -290 -220 {lab=VOUTN[0:3]}
N -390 -140 -320 -220 {lab=VOUTN[0:3]}
N -450 -140 -390 -140 {lab=VOUTN[0:3]}
N -450 -190 -450 -140 {lab=VOUTN[0:3]}
N -250 -180 -250 -140 {lab=VOUT[0:3]}
N -450 -140 -450 -80 {lab=VOUTN[0:3]}
N -250 -140 -250 -80 {lab=VOUT[0:3]}
N -450 -20 -450 10 {lab=GND}
N -450 10 -350 10 {lab=GND}
N -350 10 -250 10 {lab=GND}
N -250 -20 -250 10 {lab=GND}
N -350 -310 -350 -290 {lab=VINJ}
N -490 -50 -490 110 {lab=VIN[0:3]}
N -210 -50 -210 110 {lab=Vinbar[0:3]}
N -540 -140 -520 -140 {lab=VOUTN[0:3]}
N -520 -140 -450 -140 {lab=VOUTN[0:3]}
N -250 -140 -170 -140 {lab=VOUT[0:3]}
N -170 -140 -150 -140 {lab=VOUT[0:3]}
N -450 -50 -420 -50 {lab=GND}
N -420 -50 -420 -10 {lab=GND}
N -450 -10 -420 -10 {lab=GND}
N -280 -50 -250 -50 {lab=GND}
N -280 -50 -280 -10 {lab=GND}
N -280 -10 -250 -10 {lab=GND}
N -470 -220 -450 -220 {lab=VINJ}
N -470 -270 -470 -220 {lab=VINJ}
N -470 -270 -450 -270 {lab=VINJ}
N -250 -220 -230 -220 {lab=VINJ}
N -230 -270 -230 -220 {lab=VINJ}
N -250 -270 -230 -270 {lab=VINJ}
N -350 10 -350 60 {lab=GND}
N -530 -50 -490 -50 {lab=VIN[0:3]}
C {lab_pin.sym} -350 -310 0 0 {name=p5 sig_type=std_logic lab=VINJ
}
C {lab_pin.sym} -525 -50 0 0 {name=p3 sig_type=std_logic lab=VIN[0:3]
}
C {lab_wire.sym} -210 10 2 0 {name=p8 sig_type=std_logic lab=Vinbar[0:3]}
C {symbols/pfet_05v0.sym} -430 -220 2 0 {name=M3[0:3]
L=1u
W=1.50u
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
C {symbols/pfet_05v0.sym} -270 -220 0 0 {name=M4[0:3]
L=1u
W=1.50u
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
C {symbols/nfet_05v0.sym} -470 -50 0 0 {name=M1[0:3]
L=1u
W=2u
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
C {symbols/nfet_05v0.sym} -230 -50 2 0 {name=M2[0:3]
L=1u
W=2u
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
C {code_shown.sym} -80 -310 0 0 {name=CLK_INV
only_toplevel=false 
value="
.include /home/icelab/pdks/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/spice/gf180mcu_fd_sc_mcu7t5v0.spice
XINV_BAR0 VIN[0] Vinbar[0] VDD VDD GND GND gf180mcu_fd_sc_mcu7t5v0__clkinv_1
XINV_BAR1 VIN[1] Vinbar[1] VDD VDD GND GND gf180mcu_fd_sc_mcu7t5v0__clkinv_1
XINV_BAR2 VIN[2] Vinbar[2] VDD VDD GND GND gf180mcu_fd_sc_mcu7t5v0__clkinv_1
XINV_BAR3 VIN[3] Vinbar[3] VDD VDD GND GND gf180mcu_fd_sc_mcu7t5v0__clkinv_1
"}
C {lab_wire.sym} -350 60 2 0 {name=p4 sig_type=std_logic lab=GND}
C {iopin.sym} -960 -190 2 0 {name=p18 lab=GND}
C {iopin.sym} -960 -160 2 0 {name=p6 lab=VINJ}
C {iopin.sym} -960 -130 2 0 {name=p7 lab=VIN[0:3]}
C {iopin.sym} -960 -70 2 0 {name=p10 lab=VOUT[0:3]}
C {iopin.sym} -960 -40 2 0 {name=p11 lab=VOUTN[0:3]}
C {lab_pin.sym} -535 -140 0 0 {name=p12 sig_type=std_logic lab=VOUTN[0:3]
}
C {lab_pin.sym} -155 -140 2 0 {name=p2 sig_type=std_logic lab=VOUT[0:3]
}
C {iopin.sym} -960 -10 2 0 {name=p1 lab=VDD}
