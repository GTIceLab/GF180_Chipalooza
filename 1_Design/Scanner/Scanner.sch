v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -1510 300 -1480 300 {lab=GND}
N -1360 300 -1330 300 {lab=VDD}
N -1510 270 -1330 270 {lab=Vin[0]}
N -1510 330 -1330 330 {lab=Scan_Out}
N -1570 300 -1550 300 {lab=Q0}
N -1290 300 -1270 300 {lab=Q0N}
N -1420 230 -1420 270 {lab=Vin[0]}
N -1420 330 -1420 370 {lab=Scan_Out}
N -1020 300 -990 300 {lab=GND}
N -870 300 -840 300 {lab=VDD}
N -1020 270 -840 270 {lab=Vin[1]}
N -1020 330 -840 330 {lab=Scan_Out}
N -1080 300 -1060 300 {lab=Q}
N -800 300 -780 300 {lab=Q1N}
N -930 230 -930 270 {lab=Vin[1]}
N -930 330 -930 370 {lab=Scan_Out}
C {code_shown.sym} -1180 70 0 0 {name=DFF_INV
only_toplevel=false 
value="
XDFF0 D RESETN CLK Q0 VDD VDD GND GND gf180mcu_fd_sc_mcu7t5v0__dffrnq_1
XINV0 Q0 Q0N VDD VDD GND GND gf180mcu_fd_sc_mcu7t5v0__inv_1

XDFF1 Q0 RESETN CLK Q VDD VDD GND GND gf180mcu_fd_sc_mcu7t5v0__dffrnq_1
XINV1 Q Q1N VDD VDD GND GND gf180mcu_fd_sc_mcu7t5v0__inv_1

"}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} -1530 300 0 0 {name=M1
L=0.28u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_03v3.sym} -1310 300 0 1 {name=M2
L=0.28u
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
C {lab_pin.sym} -1360 300 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -1480 300 0 1 {name=p2 sig_type=std_logic lab=GND}
C {lab_pin.sym} -1570 300 0 0 {name=p3 sig_type=std_logic lab=Q0}
C {lab_pin.sym} -1270 300 0 1 {name=p4 sig_type=std_logic lab=Q0N}
C {lab_pin.sym} -1420 230 0 0 {name=p5 sig_type=std_logic lab=Vin[0]}
C {lab_pin.sym} -1420 370 0 0 {name=p6 sig_type=std_logic lab=Scan_Out}
C {ipin.sym} -1610 40 0 0 {name=p7 lab=D}
C {ipin.sym} -1610 60 0 0 {name=p8 lab=RESETN}
C {ipin.sym} -1610 80 0 0 {name=p9 lab=CLK}
C {iopin.sym} -1460 40 0 0 {name=p10 lab=VDD}
C {iopin.sym} -1460 60 0 0 {name=p11 lab=GND}
C {ipin.sym} -1610 0 0 0 {name=p12 lab=Vin[0]}
C {opin.sym} -1570 -10 0 0 {name=p13 lab=Scan_Out}
C {opin.sym} -1570 10 0 0 {name=p14 lab=Q}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/nfet_03v3.sym} -1040 300 0 0 {name=M3
L=0.28u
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
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_03v3.sym} -820 300 0 1 {name=M4
L=0.28u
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
C {lab_pin.sym} -870 300 0 0 {name=p15 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -990 300 0 1 {name=p16 sig_type=std_logic lab=GND}
C {lab_pin.sym} -1080 300 0 0 {name=p17 sig_type=std_logic lab=Q}
C {lab_pin.sym} -780 300 0 1 {name=p18 sig_type=std_logic lab=Q1N}
C {lab_pin.sym} -930 230 0 0 {name=p19 sig_type=std_logic lab=Vin[1]}
C {lab_pin.sym} -930 370 0 0 {name=p20 sig_type=std_logic lab=Scan_Out}
C {devices/code_shown.sym} -1180 -70 0 0 {name=MODELS1 only_toplevel=true
format="tcleval( @value )"
value="
.include /home/icelab/pdks/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/spice/gf180mcu_fd_sc_mcu7t5v0.spice"}
C {ipin.sym} -1610 20 0 0 {name=p21 lab=Vin[1]}
