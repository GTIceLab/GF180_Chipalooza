v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 630 460 650 460 {lab=RESETN}
N 630 480 650 480 {lab=CLK}
N 710 370 710 400 {lab=VDD}
N 740 370 740 400 {lab=GND}
N 800 370 800 400 {lab=Vin0,Vin1,Vin2,Vin3,Vin4,Vin5,Vin6,Vin7,Vin8,Vin9,Vin10,Vin11,Vin12,Vin13,Vin14,Vin15,Vin16,Vin17,Vin18,Vin19}
N 630 440 650 440 {lab=SCAN_D[0:9]}
N 800 560 800 590 {lab=Scan_Out}
N 800 590 800 600 {lab=Scan_Out}
N 800 600 1240 600 {lab=Scan_Out}
N 1240 560 1240 600 {lab=Scan_Out}
N 840 440 880 440 {lab=SCAN_D[1:10]}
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
C {lab_pin.sym} 710 370 1 0 {name=p5 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 740 370 1 0 {name=p6 sig_type=std_logic lab=GND}
C {lab_pin.sym} 800 370 1 0 {name=p7 sig_type=std_logic lab=Vin0,Vin1,Vin2,Vin3,Vin4,Vin5,Vin6,Vin7,Vin8,Vin9,Vin10,Vin11,Vin12,Vin13,Vin14,Vin15,Vin16,Vin17,Vin18,Vin19}
C {lab_pin.sym} 1030 600 3 0 {name=p20 sig_type=std_logic lab=Scan_Out}
C {lab_pin.sym} 630 440 0 0 {name=p22 sig_type=std_logic lab=SCAN_D[0:9]}
C {devices/code_shown.sym} -90 510 0 0 {name=NGSPICE only_toplevel=true
value="VDD    VDD    0 2.5
VRST   RESETN 0 PWL(0 0 0.2u 0 0.201u 2.5)
VCLK   CLK    0 PULSE(0 2.5 0.5u 1n 1n 0.5u 1u)
VSD    SCAN_D[0] 0 PWL(0 0 0.25u 0 0.251u 2.5 1.25u 2.5 1.251u 0)
V0  vin0  0 0.1
V1  vin1  0 0.2
V2  vin2  0 0.3
V3  vin3  0 0.4
V4  vin4  0 0.5
V5  vin5  0 0.6
V6  vin6  0 0.7
V7  vin7  0 0.8
V8  vin8  0 0.9
V9  vin9  0 1.0
V10 vin10 0 1.1
V11 vin11 0 1.2
V12 vin12 0 1.3
V13 vin13 0 1.4
V14 vin14 0 1.5
V15 vin15 0 1.6
V16 vin16 0 1.7
V17 vin17 0 1.8
V18 vin18 0 1.9
V19 vin19 0 2.0
Cpad Scan_Out 0 2p
Eqo qout 0 SCAN_D[10] 0 1
.control
  tran 1n 22u
  plot v(Scan_Out) v(CLK)+3
  plot v(qout)
.endc
"}
C {GF180_Chipalooza/1_Design/Scanner/Scanner.sym} 780 440 0 0 {name=x1[0:9]}
C {lab_pin.sym} 880 440 2 0 {name=p3 sig_type=std_logic lab=SCAN_D[1:10]}
