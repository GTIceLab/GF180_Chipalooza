v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -50 -70 -20 -70 {lab=Vref}
N -50 -50 -20 -50 {lab=Vn}
N -50 -30 -20 -30 {lab=Ibias}
N -50 -10 -20 -10 {lab=RST}
N 280 -70 310 -70 {lab=VDD}
N 280 -50 310 -50 {lab=GND}
N 280 -30 310 -30 {lab=Vout}
C {GF180_Chipalooza/1_Design/DAC_OTA/DAC_OTA.sym} 130 -40 0 0 {name=x1}
C {lab_wire.sym} -50 -70 0 0 {name=p1 sig_type=std_logic lab=Vref}
C {lab_wire.sym} -50 -50 0 0 {name=p2 sig_type=std_logic lab=Vn}
C {lab_wire.sym} -50 -30 0 0 {name=p3 sig_type=std_logic lab=Ibias}
C {lab_wire.sym} -50 -10 0 0 {name=p4 sig_type=std_logic lab=RST}
C {lab_wire.sym} 310 -70 0 1 {name=p5 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 310 -50 0 1 {name=p6 sig_type=std_logic lab=GND}
C {lab_wire.sym} 310 -30 0 1 {name=p7 sig_type=std_logic lab=Vout}
C {devices/code_shown.sym} -1010 -400 0 0 {name=MODELS1 only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
*.lib $::180MCU_MODELS/sm141064.ngspice moscap_typical
.lib $::180MCU_MODELS/sm141064.ngspice mimcap_typical
* .lib $::180MCU_MODELS/sm141064.ngspice res_statistical
* .lib /home/icelab/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice moscap_typical


.subckt cap_pmos_06v0_b 1 2 c_length=1e-6 c_width=1e-6 dtemp=0
C1 1 2 \{c_length*c_width*2.19e-3\}
.ends
.subckt cap_nmos_06v0_b 1 2 c_length=1e-6 c_width=1e-6 dtemp=0
C1 1 2 \{c_length*c_width*2.19e-3\}
.ends
.subckt cap_pmos_06v0 1 2 c_length=1e-6 c_width=1e-6 dtemp=0
C1 1 2 \{c_length*c_width*2.19e-3\}
.ends
"}
C {devices/code_shown.sym} 110 320 0 0 {name=NGSPICE only_toplevel=true
value="VDD   VDD  0 2.5
Vref  vref 0 DC 0.25 AC 1
Vbp   vbp  0 0.25
Vrst  rst  0 0
Ibias ibias 0 8u
Rfl   ccr  0 1G

** closed loop: DC through Lfb, AC through the real capacitor network
Lfb   vout vn 1G
XCfb1 vn vout cap_mim_2f0fF c_width=11.54e-6 c_length=8e-6
XCfb2 vn vout cap_mim_2f0fF c_width=11.54e-6 c_length=8e-6
Cdac  vn vbp 2.32p
Cload vout 0 0.1p

.control
  noise v(vout) Vref dec 50 100k 1G
  print onoise_total
  setplot noise1
  plot onoise_spectrum loglog
.endc
"}
