v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 230 -100 230 -70 {lab=PROG}
N 250 -100 250 -70 {lab=RUN}
N 270 -100 270 -70 {lab=VINJ}
N 290 -100 290 -70 {lab=GND}
N 310 -0 340 -0 {lab=Vd_R[0:3]}
N 310 40 340 40 {lab=Vd_P[0:3]}
N 20 -40 50 -40 {lab=SEL[0:3]}
N 20 -20 50 -20 {lab=SELN[0:3]}
N 20 -0 50 -0 {lab=Drainline_Direct}
N 20 30 50 30 {lab=Drainline_Indirect}
C {GF180_Chipalooza/1_Design/SWC_Drain/SWC_Drain.sym} 180 10 0 0 {name=x1}
C {devices/code_shown.sym} 30 160 0 0 {name=NGSPICE only_toplevel=true
value=".param VINJ=5.0

VVINJ VINJ 0 \{VINJ\}

* 0-10us RUN mode, then PROG mode from 10us on
VRUN  RUN  0 PWL(0 \{VINJ\} 10u \{VINJ\} 10.05u 0)
VPROG PROG 0 PWL(0 0 10u 0 10.05u \{VINJ\})

* walk the select: SEL0 10-20us, SEL1 20-30us, SEL2 30-40us, SEL3 40-50us
VSEL0  SEL[0]  0 PWL(0 0 10.1u 0 10.15u \{VINJ\} 20u \{VINJ\} 20.05u 0)
VSEL1  SEL[1]  0 PWL(0 0 20.1u 0 20.15u \{VINJ\} 30u \{VINJ\} 30.05u 0)
VSEL2  SEL[2]  0 PWL(0 0 30.1u 0 30.15u \{VINJ\} 40u \{VINJ\} 40.05u 0)
VSEL3  SEL[3]  0 PWL(0 0 40.1u 0 40.15u \{VINJ\} 50u \{VINJ\} 50.05u 0)
VSELN0 SELN[0] 0 PWL(0 \{VINJ\} 10.1u \{VINJ\} 10.15u 0 20u 0 20.05u \{VINJ\})
VSELN1 SELN[1] 0 PWL(0 \{VINJ\} 20.1u \{VINJ\} 20.15u 0 30u 0 30.05u \{VINJ\})
VSELN2 SELN[2] 0 PWL(0 \{VINJ\} 30.1u \{VINJ\} 30.15u 0 40u 0 40.05u \{VINJ\})
VSELN3 SELN[3] 0 PWL(0 \{VINJ\} 40.1u \{VINJ\} 40.15u 0 50u 0 50.05u \{VINJ\})

* direct side: a distinct voltage on each Vd_R, weak load on Drainline_Direct
VR0 Vd_R[0] 0 1.0
VR1 Vd_R[1] 0 2.0
VR2 Vd_R[2] 0 3.0
VR3 Vd_R[3] 0 4.0
RDD Drainline_Direct 0 10Meg

* indirect side: Drainline_Indirect at 1V, weak loads on each Vd_P
VDIND Drainline_Indirect 0 1.0
RP0 Vd_P[0] 0 10Meg
RP1 Vd_P[1] 0 10Meg
RP2 Vd_P[2] 0 10Meg
RP3 Vd_P[3] 0 10Meg
VA0 Vd_P[0] p0 0
VA1 Vd_P[1] p1 0
VA2 Vd_P[2] p2 0
VA3 Vd_P[3] p3 0

.control
  tran 10n 50u
  plot v(Drainline_Direct)
  plot v(p0) v(p1) v(p2) v(p3)
.endc
"}
C {devices/code_shown.sym} -840 150 0 0 {name=MODELS1 only_toplevel=true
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
"}
C {lab_wire.sym} 230 -100 1 0 {name=p1 sig_type=std_logic lab=PROG}
C {lab_wire.sym} 250 -100 1 0 {name=p2 sig_type=std_logic lab=RUN}
C {lab_wire.sym} 270 -100 1 0 {name=p3 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 290 -100 1 0 {name=p4 sig_type=std_logic lab=GND}
C {lab_wire.sym} 340 0 0 1 {name=p5 sig_type=std_logic lab=Vd_R[0:3]}
C {lab_wire.sym} 340 40 0 1 {name=p6 sig_type=std_logic lab=Vd_P[0:3]}
C {lab_wire.sym} 20 -40 0 0 {name=p7 sig_type=std_logic lab=SEL[0:3]}
C {lab_wire.sym} 20 -20 0 0 {name=p8 sig_type=std_logic lab=SELN[0:3]}
C {lab_wire.sym} 20 0 0 0 {name=p9 sig_type=std_logic lab=Drainline_Direct}
C {lab_wire.sym} 20 30 0 0 {name=p10 sig_type=std_logic lab=Drainline_Indirect}
