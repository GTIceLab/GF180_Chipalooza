v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 70 -70 70 -50 {lab=GND}
N 30 30 50 30 {lab=VIN[0:3]}
N 110 -70 110 -50 {lab=VDD}
N 160 -70 160 -50 {lab=VINJ}
N 270 -40 290 -40 {lab=VOUT[0:3]}
N 270 -20 290 -20 {lab=VOUTN[0:3]}
C {GF180_Chipalooza/1_Design/LevelShift_Drain/LevelShift_Drain.sym} 140 10 0 0 {name=x1}
C {lab_wire.sym} 70 -70 0 0 {name=p1 sig_type=std_logic lab=GND}
C {lab_wire.sym} 110 -70 0 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 160 -70 0 0 {name=p3 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 30 30 0 0 {name=p4 sig_type=std_logic lab=VIN[0:3]}
C {lab_wire.sym} 290 -40 0 1 {name=p5 sig_type=std_logic lab=VOUT[0:3]}
C {lab_wire.sym} 290 -20 0 1 {name=p6 sig_type=std_logic lab=VOUTN[0:3]}
C {devices/code_shown.sym} 230 210 0 0 {name=NGSPICE only_toplevel=true
value=".param VDD=2.5 VINJ=5.0

VVDD  VDD  0 \{VDD\}
VVINJ VINJ 0 \{VINJ\}

* binary count on the inputs: VIN0 = 2us period ... VIN3 = 16us period
VS0 i0 0 PULSE(0 \{VDD\} 1u   1n 1n 1u  2u)
VS1 i1 0 PULSE(0 \{VDD\} 2u   1n 1n 2u  4u)
VS2 i2 0 PULSE(0 \{VDD\} 4u   1n 1n 4u  8u)
VS3 i3 0 PULSE(0 \{VDD\} 8u   1n 1n 8u  16u)
VJ0 VIN[0] i0 0
VJ1 VIN[1] i1 0
VJ2 VIN[2] i2 0
VJ3 VIN[3] i3 0

* output aliases + light load, roughly the drain switch gates
VO0  VOUT[0]  o0  0
VO1  VOUT[1]  o1  0
VO2  VOUT[2]  o2  0
VO3  VOUT[3]  o3  0
VN0  VOUTN[0] on0 0
VN1  VOUTN[1] on1 0
VN2  VOUTN[2] on2 0
VN3  VOUTN[3] on3 0
CO0  o0  0 20f
CO1  o1  0 20f
CO2  o2  0 20f
CO3  o3  0 20f
CN0  on0 0 20f
CN1  on1 0 20f
CN2  on2 0 20f
CN3  on3 0 20f

.control
  tran 1n 17u
  plot v(i0) v(i1) v(i2) v(i3)
  plot v(o0) v(o1) v(o2) v(o3)
  plot v(on0) v(on1) v(on2) v(on3)
  plot v(i0) v(o0) v(on0)
.endc
"}
C {devices/code_shown.sym} -880 200 0 0 {name=MODELS1 only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice sf
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
.include /home/icelab/pdks/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/spice/gf180mcu_fd_sc_mcu7t5v0.spice"}
