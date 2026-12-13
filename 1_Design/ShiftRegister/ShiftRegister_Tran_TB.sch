v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 790 -460 790 -430 {lab=VDD}
N 810 -460 810 -430 {lab=GND}
N 580 -400 610 -400 {lab=Scan_D}
N 580 -380 610 -380 {lab=RESETN}
N 580 -360 610 -360 {lab=CLK}
N 910 -400 960 -400 {lab=Q[0]}
N 910 -350 960 -350 {lab=Q[1]}
C {devices/code_shown.sym} -160 -840 0 0 {name=MODELS1 only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
.include /home/icelab/pdks/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/spice/gf180mcu_fd_sc_mcu7t5v0.spice"}
C {devices/code_shown.sym} -90 -210 0 0 {name=NGSPICE only_toplevel=true
value="VDD    VDD    0 2.5
VRST   RESETN 0 PWL(0 0 0.2u 0 0.201u 2.5)
VCLK   CLK    0 PULSE(0 2.5 0.5u 1n 1n 0.5u 1u)
VSD    SCAN_D 0 PWL(0 0 0.25u 0 0.251u 2.5 1.25u 2.5 1.251u 0)
Cload0 Q[0] 0 10f
Cload1 Q[1] 0 10f
.control
  tran 1n 22u
  plot v(CLK)+3 Q[0] Q[1] SCAN_D

.endc
"}
C {GF180_Chipalooza/1_Design/ShiftRegister/ShiftRegister.sym} 760 -370 0 0 {name=x1}
C {lab_pin.sym} 580 -400 0 0 {name=p1 sig_type=std_logic lab=Scan_D}
C {lab_pin.sym} 580 -380 0 0 {name=p2 sig_type=std_logic lab=RESETN}
C {lab_pin.sym} 580 -360 0 0 {name=p3 sig_type=std_logic lab=CLK}
C {lab_pin.sym} 790 -460 1 0 {name=p4 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 810 -460 1 0 {name=p5 sig_type=std_logic lab=GND}
C {lab_pin.sym} 960 -400 2 0 {name=p6 sig_type=std_logic lab=Q[0]}
C {lab_pin.sym} 960 -350 2 0 {name=p7 sig_type=std_logic lab=Q[1]}
