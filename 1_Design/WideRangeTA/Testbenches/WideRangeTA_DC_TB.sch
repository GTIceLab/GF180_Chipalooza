v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -10 180 -10 210 {lab=VDD}
N 240 180 240 210 {lab=V1}
N 110 180 110 210 {lab=VINJ}
N -360 140 -360 180 {lab=#net1}
N -360 60 -360 80 {lab=VINJ}
N -370 110 -360 110 {lab=VINJ}
N -370 80 -370 110 {lab=VINJ}
N -370 80 -360 80 {lab=VINJ}
N -320 110 -300 110 {lab=#net1}
N -360 160 -300 160 {lab=#net1}
N -300 110 -300 160 {lab=#net1}
N -300 110 -280 110 {lab=#net1}
N -220 110 -180 110 {lab=Vbias}
N 440 -50 450 -50 {lab=#net2}
N 370 -50 380 -50 {lab=Vout}
N 30 -30 90 -30 {lab=Vout}
N 340 -50 370 -50 {lab=Vout}
N 220 -150 220 -120 {lab=VDD}
N 240 -150 240 -120 {lab=Vbias}
N 150 -70 180 -70 {lab=Vfg1}
N 30 30 30 70 {lab=Vout}
N 30 70 360 70 {lab=Vout}
N 360 -50 360 70 {lab=Vout}
N 30 -30 30 30 {lab=Vout}
N 60 -70 90 -70 {lab=V1}
N 150 -30 180 -30 {lab=Vfg2}
N -90 -120 -70 -120 {lab=Vfg1}
N -90 -60 -70 -60 {lab=Vfg2}
N -210 -60 -150 -60 {lab=#net3}
N -340 -120 -150 -120 {lab=#net4}
C {vsource.sym} -10 240 0 0 {name=VDD value=2.5 savecurrent=false}
C {vsource.sym} 240 240 0 0 {name=V1 
value= "PWL(0 1.25 1m 1.25 3m 0 1.003 2.5)"
savecurrent=false}
C {gnd.sym} -10 270 0 0 {name=l5 lab=0}
C {gnd.sym} 240 270 0 0 {name=l6 lab=0}
C {lab_wire.sym} -10 180 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 240 180 0 0 {name=p14 sig_type=std_logic lab=V1}
C {gnd.sym} 450 10 0 0 {name=l9 lab=0}
C {devices/code_shown.sym} -890 -270 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {vsource.sym} 110 240 0 0 {name=VINJ value=2.5 savecurrent=false}
C {gnd.sym} 110 270 0 0 {name=l12 lab=0}
C {lab_wire.sym} 110 180 0 0 {name=p22 sig_type=std_logic lab=VINJ}
C {devices/code_shown.sym} -890 -140 0 0 {name=NGSPICE only_toplevel=true
value="
.control
.option gmin =1e-24
dc v4 .590 .610 10u
meas dc vtrim when v(vout)=1.25
print vtrim
alter v4 dc = $&vtrim
op
tran 1m 1.003
.endc
"}
C {isource.sym} -360 210 0 0 {name=I1 value=10n}
C {gnd.sym} -360 240 0 0 {name=l7 lab=0}
C {lab_wire.sym} -360 60 0 0 {name=p9 sig_type=std_logic lab=VINJ}
C {res.sym} -250 110 3 0 {name=R1
value=1e24
footprint=1206
device=resistor
m=1}
C {lab_wire.sym} -180 110 0 1 {name=p10 sig_type=std_logic lab=Vbias}
C {vsource.sym} 410 -50 3 0 {name=V3 value=0 savecurrent=false}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} -340 110 0 1 {name=M10
L=2u
W=30u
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
C {ASHES-GF180nm/1_Design/GF180_cells/WideRangeTA/WideRangeTA.sym} 200 -10 0 0 {name=x1}
C {gnd.sym} 220 20 0 0 {name=l1 lab=0}
C {lab_wire.sym} 220 -150 0 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 240 -150 0 1 {name=p3 sig_type=std_logic lab=Vbias}
C {lab_wire.sym} 60 -70 0 0 {name=p4 sig_type=std_logic lab=V1}
C {lab_wire.sym} 360 -10 2 0 {name=p5 sig_type=std_logic lab=Vout}
C {capa.sym} 120 -70 3 0 {name=C1
m=1
value=7.1f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 120 -30 3 0 {name=C2
m=1
value=7.1f
footprint=1206
device="ceramic capacitor"}
C {res.sym} -120 -120 3 0 {name=R2
value=1e24
footprint=1206
device=resistor
m=1}
C {res.sym} -120 -60 3 0 {name=R3
value=1e24
footprint=1206
device=resistor
m=1}
C {lab_wire.sym} 160 -70 1 0 {name=p6 sig_type=std_logic lab=Vfg1}
C {lab_wire.sym} 160 -30 1 1 {name=p7 sig_type=std_logic lab=Vfg2}
C {lab_wire.sym} -70 -60 1 1 {name=p8 sig_type=std_logic lab=Vfg2}
C {lab_wire.sym} -70 -120 1 0 {name=p11 sig_type=std_logic lab=Vfg1}
C {vsource.sym} -340 -90 0 0 {name=V2 
value= .6
savecurrent=false}
C {vsource.sym} -210 -30 0 0 {name=V4 
value= .60024
savecurrent=false}
C {gnd.sym} -210 0 0 0 {name=l2 lab=0}
C {gnd.sym} -340 -60 0 0 {name=l3 lab=0}
C {capa.sym} 450 -20 0 0 {name=C4
m=1
value=1.6p
footprint=1206
device="ceramic capacitor"}
