v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 250 -40 300 -40 {lab=#net1}
N 150 -100 150 -70 {lab=#net2}
N 90 -100 90 -70 {lab=vref}
N 0 -0 60 -0 {lab=vin}
N -50 0 -0 0 {lab=vin}
N -20 -100 90 -100 {lab=vref}
N 240 -150 290 -150 {lab=#net2}
N 150 -150 240 -150 {lab=#net2}
N 150 -150 150 -100 {lab=#net2}
N 250 20 260 20 {lab=vout}
C {GF180_Chipalooza/1_Design/DAC_Switch/DAC_Switch.sym} 190 50 0 0 {name=x1}
C {vsource.sym} -50 30 0 0 {name=V1 value=1.25 savecurrent=false}
C {gnd.sym} -50 60 0 0 {name=l1 lab=0}
C {vsource.sym} -20 -70 0 0 {name=V2 value=.25 savecurrent=false}
C {gnd.sym} -20 -40 0 0 {name=l2 lab=0
value=.25}
C {vsource.sym} 300 -10 0 0 {name=V3 value="PWL(0 0 5u 2.5)" savecurrent=false}
C {gnd.sym} 300 20 0 0 {name=l3 lab=0
value=2.5}
C {vsource.sym} 290 -120 0 0 {name=V4 value=2.5 savecurrent=false}
C {gnd.sym} 290 -90 0 0 {name=l4 lab=0
value=2.5}
C {gnd.sym} 170 90 0 0 {name=l5 lab=0
value=2.5}
C {lab_wire.sym} 260 20 0 1 {name=p1 sig_type=std_logic lab=vout}
C {devices/code_shown.sym} -630 -10 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice moscap_typical
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
.lib $::180MCU_MODELS/sm141064.ngspice mimcap_typical
"}
C {devices/code_shown.sym} -630 120 0 0 {name=NGSPICE only_toplevel=true
value="
.control
  tran 100n 10u
  plot v(vout) v(vin) v(vref)
.endc
"}
C {lab_wire.sym} 0 0 0 1 {name=p2 sig_type=std_logic lab=vin}
C {lab_wire.sym} 20 -100 0 1 {name=p3 sig_type=std_logic lab=vref}
