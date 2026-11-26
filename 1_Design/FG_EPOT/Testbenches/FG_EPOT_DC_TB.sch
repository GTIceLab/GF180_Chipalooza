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
N 440 -50 450 -50 {lab=#net1}
N 370 -50 380 -50 {lab=Vout}
N 30 -30 90 -30 {lab=Vfg}
N 340 -50 370 -50 {lab=Vout}
N 220 -150 220 -120 {lab=VDD}
N 240 -150 240 -120 {lab=Vbias}
N 150 -70 180 -70 {lab=Vref}
N 30 30 30 70 {lab=Vfg}
N 360 -50 360 70 {lab=Vout}
N 30 -30 30 30 {lab=Vfg}
N 60 -70 90 -70 {lab=Vref}
N 150 -30 180 -30 {lab=Vfg}
N 90 -30 150 -30 {lab=Vfg}
N 230 70 360 70 {lab=Vout}
N 30 70 170 70 {lab=Vfg}
N 90 -70 150 -70 {lab=Vref}
N -280 110 -220 110 {lab=Vbias}
C {vsource.sym} -10 240 0 0 {name=VDD value="PWL(0 0 1u 2.5)" savecurrent=false}
C {gnd.sym} -10 270 0 0 {name=l5 lab=0}
C {gnd.sym} 240 270 0 0 {name=l6 lab=0}
C {lab_wire.sym} -10 180 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 240 180 0 0 {name=p14 sig_type=std_logic lab=Vref}
C {gnd.sym} 450 10 0 0 {name=l9 lab=0}
C {devices/code_shown.sym} -890 -270 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {vsource.sym} 110 240 0 0 {name=VINJ value="PWL(0 0 1u 2.5)" savecurrent=false}
C {gnd.sym} 110 270 0 0 {name=l12 lab=0}
C {lab_wire.sym} 110 180 0 0 {name=p22 sig_type=std_logic lab=VINJ}
C {devices/code_shown.sym} -890 -140 0 0 {name=NGSPICE only_toplevel=true
value="
Iinj vfg 0 PWL(0 0 1.5u 0 1.501u 300n 2.5u 300n 2.501u 0)
.control

.option gmin =1e-24

tran 10n 10u
.endc
"}
C {isource.sym} -360 210 0 0 {name=I1 value=30u}
C {gnd.sym} -360 240 0 0 {name=l7 lab=0}
C {lab_wire.sym} -360 60 0 0 {name=p9 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -180 110 0 1 {name=p10 sig_type=std_logic lab=Vbias}
C {vsource.sym} 410 -50 3 0 {name=V3 value=0 savecurrent=false}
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
C {gnd.sym} 220 20 0 0 {name=l1 lab=0}
C {lab_wire.sym} 220 -150 0 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 240 -150 0 1 {name=p3 sig_type=std_logic lab=Vbias}
C {lab_wire.sym} 60 -70 0 0 {name=p4 sig_type=std_logic lab=Vref}
C {lab_wire.sym} 360 -10 2 0 {name=p5 sig_type=std_logic lab=Vout}
C {capa.sym} 200 70 3 0 {name=C2
m=1
value=300f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} 160 -30 1 1 {name=p7 sig_type=std_logic lab=Vfg}
C {vsource.sym} 240 240 0 0 {name=V4 
value= "PWL(0 0 1u .25)"
savecurrent=false}
C {capa.sym} 450 -20 0 0 {name=C4
m=1
value=650f
footprint=1206
device="ceramic capacitor"}
C {ASHES-GF180nm/1_Design/GF180_cells/FG_EPOT/FG_EPOT_Amp_Only.sym} 200 -10 0 0 {name=x1}
