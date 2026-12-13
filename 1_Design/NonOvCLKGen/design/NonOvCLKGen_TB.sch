v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -560 -710 -510 -710 {lab=CLK_IN}
N -560 -720 -560 -710 {lab=CLK_IN}
N -310 -770 -310 -740 {lab=GND}
N -410 -770 -410 -740 {lab=VDD}
N -210 -690 -170 -690 {lab=PHI1}
N -210 -650 -170 -650 {lab=PHI2}
C {code_shown.sym} -50 -530 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value=
".include ~/pdks/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/spice/gf180mcu_fd_sc_mcu7t5v0.spice
.include $::180MCU_MODELS/design.ngspice
.lib /home/icelab/pdks/gf180mcuD/libs.tech/ngspice/sm141064.ngspice typical
.lib $::180MCU_MODELS/smbb000149.ngspice typical"}
C {devices/code_shown.sym} -50 -430 0 0 {name=NGSPICE only_toplevel=true
value="
V1 CLK_IN 0 PULSE(0 2.5 2ns 0.5ns 0.5ns 24.5ns 50ns)
VD VDD 0 2.5
C1 PHI1 0 6p
C2 PHI2 0 6p
.control
save all
tran .1ns 80ns
write test_buf.raw
.endc
"}
C {GF180_Chipalooza/1_Design/NonOvCLKGen/design/NonOvCLKGen.sym} -360 -680 0 0 {name=x1}
C {lab_pin.sym} -560 -720 0 0 {name=p1 sig_type=std_logic lab=CLK_IN}
C {lab_pin.sym} -310 -770 0 0 {name=p2 sig_type=std_logic lab=GND}
C {lab_pin.sym} -410 -770 0 0 {name=p3 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -170 -690 2 0 {name=p4 sig_type=std_logic lab=PHI1}
C {lab_pin.sym} -170 -650 2 0 {name=p5 sig_type=std_logic lab=PHI2}
