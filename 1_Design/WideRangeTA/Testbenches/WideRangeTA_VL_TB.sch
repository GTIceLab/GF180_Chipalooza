v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -10 170 -10 200 {lab=VDD}
N 240 170 240 200 {lab=V1}
N 110 170 110 200 {lab=VINJ}
N -360 130 -360 170 {lab=Vbias}
N -360 50 -360 70 {lab=VINJ}
N -370 100 -360 100 {lab=VINJ}
N -370 70 -370 100 {lab=VINJ}
N -370 70 -360 70 {lab=VINJ}
N -320 100 -300 100 {lab=Vbias}
N -360 150 -300 150 {lab=Vbias}
N -300 100 -300 150 {lab=Vbias}
N -300 100 -280 100 {lab=Vbias}
N -220 100 -180 100 {lab=Vbias}
N 440 -60 450 -60 {lab=0}
N 370 -60 380 -60 {lab=Vout}
N 340 -60 370 -60 {lab=Vout}
N 220 -160 220 -130 {lab=VDD}
N 240 -160 240 -130 {lab=Vbias}
N 150 -80 180 -80 {lab=Vfg1}
N 60 -80 90 -80 {lab=V1}
N 150 -40 180 -40 {lab=Vfg2}
N -90 -130 -70 -130 {lab=Vfg1}
N -90 -70 -70 -70 {lab=Vfg2}
N -210 -70 -150 -70 {lab=#net1}
N -340 -130 -150 -130 {lab=#net2}
N 60 -40 90 -40 {lab=V2}
N 450 -60 450 -0 {lab=0}
N 360 -60 360 -20 {lab=Vout}
N 460 170 460 200 {lab=V2}
N -280 100 -220 100 {lab=Vbias}
C {vsource.sym} -10 230 0 0 {name=VDD value=2.5 savecurrent=false}
C {vsource.sym} 240 230 0 0 {name=V1 
value= "PWL(0 1.25 10m 0 1 2.5)"
savecurrent=false}
C {gnd.sym} -10 260 0 0 {name=l5 lab=0}
C {gnd.sym} 240 260 0 0 {name=l6 lab=0}
C {lab_wire.sym} -10 170 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 240 170 0 0 {name=p14 sig_type=std_logic lab=V1}
C {gnd.sym} 450 0 0 0 {name=l9 lab=0}
C {devices/code_shown.sym} -890 -280 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {vsource.sym} 110 230 0 0 {name=VINJ value=2.5 savecurrent=false}
C {gnd.sym} 110 260 0 0 {name=l12 lab=0}
C {lab_wire.sym} 110 170 0 0 {name=p22 sig_type=std_logic lab=VINJ}
C {devices/code_shown.sym} -890 -150 0 0 {name=NGSPICE only_toplevel=true
value="
.control
.option gmin =1e-24
tran 1m 1
.endc
"}
C {isource.sym} -360 200 0 0 {name=I1 value=10u}
C {gnd.sym} -360 230 0 0 {name=l7 lab=0}
C {lab_wire.sym} -360 50 0 0 {name=p9 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -180 100 0 1 {name=p10 sig_type=std_logic lab=Vbias}
C {vsource.sym} 410 -60 3 0 {name=V3 value=1.25 savecurrent=false}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} -340 100 0 1 {name=M10
L=2u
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
C {ASHES-GF180nm/1_Design/GF180_cells/WideRangeTA/WideRangeTA.sym} 200 -20 0 0 {name=x1}
C {gnd.sym} 220 10 0 0 {name=l1 lab=0}
C {lab_wire.sym} 220 -160 0 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 240 -160 0 1 {name=p3 sig_type=std_logic lab=Vbias}
C {lab_wire.sym} 60 -80 0 0 {name=p4 sig_type=std_logic lab=V1}
C {lab_wire.sym} 360 -20 2 0 {name=p5 sig_type=std_logic lab=Vout}
C {capa.sym} 120 -80 3 0 {name=C1
m=1
value=7.1f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 120 -40 3 0 {name=C2
m=1
value=7.1f
footprint=1206
device="ceramic capacitor"}
C {res.sym} -120 -130 3 0 {name=R2
value=1e24
footprint=1206
device=resistor
m=1}
C {res.sym} -120 -70 3 0 {name=R3
value=1e24
footprint=1206
device=resistor
m=1}
C {lab_wire.sym} 160 -80 1 0 {name=p6 sig_type=std_logic lab=Vfg1}
C {lab_wire.sym} 160 -40 1 1 {name=p7 sig_type=std_logic lab=Vfg2}
C {lab_wire.sym} -70 -70 1 1 {name=p8 sig_type=std_logic lab=Vfg2}
C {lab_wire.sym} -70 -130 1 0 {name=p11 sig_type=std_logic lab=Vfg1}
C {vsource.sym} -340 -100 0 0 {name=V2 
value= .6
savecurrent=false}
C {vsource.sym} -210 -40 0 0 {name=V4 
value= .60024
savecurrent=false}
C {gnd.sym} -210 -10 0 0 {name=l2 lab=0}
C {gnd.sym} -340 -70 0 0 {name=l3 lab=0}
C {lab_wire.sym} 60 -40 0 0 {name=p12 sig_type=std_logic lab=V2}
C {vsource.sym} 460 230 0 0 {name=V5 
value= 1.25
savecurrent=false}
C {gnd.sym} 460 260 0 0 {name=l4 lab=0}
C {lab_wire.sym} 460 170 0 0 {name=p13 sig_type=std_logic lab=V2}
