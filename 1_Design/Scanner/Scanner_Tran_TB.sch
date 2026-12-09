v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 630 460 650 460 {lab=RESETN}
N 630 480 650 480 {lab=CLK}
N 1070 460 1090 460 {lab=RESETN}
N 1070 480 1090 480 {lab=CLK}
N 710 370 710 400 {lab=VDD}
N 740 370 740 400 {lab=GND}
N 800 370 800 400 {lab=Vin1}
N 940 370 940 400 {lab=Vin2}
N 1240 370 1240 400 {lab=Vin3}
N 1380 370 1380 400 {lab=Vin4}
N 630 440 650 440 {lab=SCAN_D}
N 980 440 1090 440 {lab=#net1}
N 1420 440 1470 440 {lab=Q}
N 800 560 800 590 {lab=Scan_Out}
N 800 590 800 600 {lab=Scan_Out}
N 800 600 1240 600 {lab=Scan_Out}
N 1240 560 1240 600 {lab=Scan_Out}
N 1150 370 1150 400 {lab=VDD}
N 1180 370 1180 400 {lab=GND}
C {devices/code_shown.sym} -160 -120 0 0 {name=MODELS1 only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
.include /home/icelab/pdks/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/spice/gf180mcu_fd_sc_mcu7t5v0.spice"}
C {lab_pin.sym} 630 460 0 0 {name=p1 sig_type=std_logic lab=RESETN}
C {lab_pin.sym} 630 480 0 0 {name=p2 sig_type=std_logic lab=CLK}
C {lab_pin.sym} 1070 460 0 0 {name=p3 sig_type=std_logic lab=RESETN}
C {lab_pin.sym} 1070 480 0 0 {name=p4 sig_type=std_logic lab=CLK}
C {lab_pin.sym} 710 370 1 0 {name=p5 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 740 370 1 0 {name=p6 sig_type=std_logic lab=GND}
C {lab_pin.sym} 800 370 1 0 {name=p7 sig_type=std_logic lab=Vin1}
C {lab_pin.sym} 940 370 1 0 {name=p10 sig_type=std_logic lab=Vin2}
C {lab_pin.sym} 1240 370 1 0 {name=p17 sig_type=std_logic lab=Vin3}
C {lab_pin.sym} 1030 600 3 0 {name=p20 sig_type=std_logic lab=Scan_Out}
C {lab_pin.sym} 630 440 0 0 {name=p22 sig_type=std_logic lab=SCAN_D}
C {devices/code_shown.sym} -90 510 0 0 {name=NGSPICE only_toplevel=true
value="
VDD    VDD    0 2.5
** reset low for the first 0.2 us, then released
VRST   RESETN 0 PWL(0 0 0.2u 0 0.201u 2.5)
** rising edges at 0.5u, 1.5u, 2.5u, ...
VCLK   CLK    0 PULSE(0 2.5 0.5u 1n 1n 0.5u 1u)
** a single '1', present only for the first rising edge
VSD    SCAN_D 0 PWL(0 0 0.25u 0 0.251u 2.5 1.25u 2.5 1.251u 0)
** a different DC level on each channel so you can tell them apart
V1 vin1 0 0.5
V2 vin2 0 1.0
V3 vin3 0 1.5
V4 vin4 0 2.0
** pad + bondwire capacitance on the analog output
Cpad Scan_Out 0 2p

.control
  tran 1n 6u
  plot v(Scan_Out) v(CLK)+3

.endc
"}
C {lab_pin.sym} 1380 370 1 0 {name=p26 sig_type=std_logic lab=Vin4}
C {GF180_Chipalooza/1_Design/Scanner/Scanner.sym} 780 440 0 0 {name=x1}
C {GF180_Chipalooza/1_Design/Scanner/Scanner.sym} 1220 440 0 0 {name=x2}
C {lab_pin.sym} 1470 440 1 0 {name=p11 sig_type=std_logic lab=Q}
C {lab_pin.sym} 1150 370 1 0 {name=p8 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1180 370 1 0 {name=p9 sig_type=std_logic lab=GND}
