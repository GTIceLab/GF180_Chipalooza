v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
C {code_shown.sym} 20 -50 0 0 {name=MUX
only_toplevel=false 
value="
.include /home/icelab/pdks/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/spice/gf180mcu_fd_sc_mcu7t5v0.spice
XMUX I0 I1 S Z VDD VDD GND GND gf180mcu_fd_sc_mcu7t5v0__mux2_1
"}
C {code_shown.sym} 20 70 0 0 {name=NGSPICE
only_toplevel=false 
value="
Vin1 I0 0 2.5
Vin2 I1 0 0
Vsel S 0 PWL(0 0 1u 0 1.1u 2.5)
Vpwr VDD 0 2.5
Cgate Z 0 10f

.control
tran 1n 2u
plot I0 I1 S Z
.endc
"}
C {devices/code_shown.sym} -920 -110 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
*.lib $::180MCU_MODELS/sm141064.ngspice moscap_typical
.lib $::180MCU_MODELS/sm141064.ngspice mimcap_typical
"}
