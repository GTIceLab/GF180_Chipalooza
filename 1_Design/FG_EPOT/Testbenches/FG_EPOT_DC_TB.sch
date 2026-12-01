v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -10 180 -10 210 {lab=VDD}
N 240 180 240 210 {lab=Vref}
N 110 180 110 210 {lab=VINJ}
N -360 140 -360 180 {lab=Vbias}
N -360 60 -360 80 {lab=VINJ}
N -370 110 -360 110 {lab=VINJ}
N -370 80 -370 110 {lab=VINJ}
N -370 80 -360 80 {lab=VINJ}
N -320 110 -300 110 {lab=Vbias}
N -360 160 -300 160 {lab=Vbias}
N -300 110 -300 160 {lab=Vbias}
N -300 110 -280 110 {lab=Vbias}
N -220 110 -180 110 {lab=Vbias}
N 800 -70 800 -40 {lab=VDD}
N 660 -70 660 -40 {lab=Vbias}
N 530 40 560 40 {lab=Vref}
N 440 40 470 40 {lab=Vref}
N 470 40 530 40 {lab=Vref}
N -280 110 -220 110 {lab=Vbias}
N 840 30 860 30 {lab=Vout}
N 580 -70 580 -40 {lab=VINJ}
N 600 -70 600 -40 {lab=VTUN}
N 620 -70 620 -40 {lab=Vsel}
N 640 -70 640 -40 {lab=Vg}
C {vsource.sym} -10 240 0 0 {name=VDD value="PWL(0 0 1u 2.5)" savecurrent=false}
C {gnd.sym} -10 270 0 0 {name=l5 lab=0}
C {gnd.sym} 240 270 0 0 {name=l6 lab=0}
C {lab_wire.sym} -10 180 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 240 180 0 0 {name=p14 sig_type=std_logic lab=Vref}
C {devices/code_shown.sym} -890 -270 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice moscap_typical
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
.lib $::180MCU_MODELS/sm141064.ngspice mimcap_typical
"}
C {vsource.sym} 110 240 0 0 {name=VINJ value="PWL(0 0 1u 2.5)" savecurrent=false}
C {gnd.sym} 110 270 0 0 {name=l12 lab=0}
C {lab_wire.sym} 110 180 0 0 {name=p22 sig_type=std_logic lab=VINJ}
C {devices/code_shown.sym} -890 -140 0 0 {name=NGSPICE only_toplevel=true
value="
** new pins
Vsel  Vsel 0 PWL(0 0 1u 2.5)
VdP   Vd_P 0 PWL(0 0 1u 2.5)
VTUN  VTUN 0 0
Vg    Vg   0 0

** injection onto the internal floating gate
Iinj x1.vfg 0 PWL(0 0 1.5u 0 1.501u 63.167n 2.5u 63.167n 2.501u 0)

.control
  tran 10n 10u
  plot v(vout) v(x1.vfg) v(vref)
.endc
"}
C {isource.sym} -360 210 0 0 {name=I1 value=30u}
C {gnd.sym} -360 240 0 0 {name=l7 lab=0}
C {lab_wire.sym} -360 60 0 0 {name=p9 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -180 110 0 1 {name=p10 sig_type=std_logic lab=Vbias}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} -340 110 0 1 {name=M10
L=1.5u
W=40u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_05v0
spiceprefix=X
}
C {gnd.sym} 820 120 0 0 {name=l1 lab=0}
C {lab_wire.sym} 800 -70 0 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 660 -70 0 1 {name=p3 sig_type=std_logic lab=Vbias}
C {lab_wire.sym} 440 40 0 0 {name=p4 sig_type=std_logic lab=Vref}
C {lab_wire.sym} 860 30 2 0 {name=p5 sig_type=std_logic lab=Vout}
C {vsource.sym} 240 240 0 0 {name=V4 
value= "PWL(0 0 1u .25)"
savecurrent=false}
C {GF180_Chipalooza/1_Design/FG_EPOT/FG_EPOT.sym} 710 20 0 0 {name=x1}
C {lab_wire.sym} 580 -70 0 0 {name=p6 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} 600 -70 1 0 {name=p7 sig_type=std_logic lab=VTUN}
C {lab_wire.sym} 620 -70 1 0 {name=p8 sig_type=std_logic lab=Vsel}
C {lab_wire.sym} 640 -70 1 0 {name=p11 sig_type=std_logic lab=Vg}
