v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 240 300 240 330 {lab=VDD}
N 490 300 490 330 {lab=V1}
N 360 300 360 330 {lab=VINJ}
N -110 260 -110 300 {lab=#net1}
N -110 180 -110 200 {lab=VINJ}
N -120 230 -110 230 {lab=VINJ}
N -120 200 -120 230 {lab=VINJ}
N -120 200 -110 200 {lab=VINJ}
N -70 230 -50 230 {lab=#net1}
N -110 280 -50 280 {lab=#net1}
N -50 230 -50 280 {lab=#net1}
N -50 230 -30 230 {lab=#net1}
N 30 230 70 230 {lab=Vbias}
N 690 70 700 70 {lab=#net2}
N 620 70 630 70 {lab=Vout}
N 280 90 340 90 {lab=V2}
N 590 70 620 70 {lab=Vout}
N 470 -30 470 0 {lab=VDD}
N 490 -30 490 -0 {lab=Vbias}
N 400 50 430 50 {lab=Vfg1}
N 610 70 610 190 {lab=Vout}
N 570 300 570 330 {lab=V2}
N 280 50 340 50 {lab=V1}
N 400 90 430 90 {lab=Vfg2}
N 160 0 180 0 {lab=Vfg1}
N 160 60 180 60 {lab=Vfg2}
N 40 60 100 60 {lab=#net3}
N -90 0 100 0 {lab=#net4}
C {vsource.sym} 240 360 0 0 {name=VDD value=2.5 savecurrent=false}
C {vsource.sym} 490 360 0 0 {name=V1 
value= "dc 1.25 ac 1"
savecurrent=false}
C {gnd.sym} 240 390 0 0 {name=l5 lab=0}
C {gnd.sym} 490 390 0 0 {name=l6 lab=0}
C {lab_wire.sym} 240 300 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 490 300 0 0 {name=p14 sig_type=std_logic lab=V1}
C {capa.sym} 700 100 0 1 {name=C5
m=1
value=1.6p
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 700 130 0 0 {name=l9 lab=0}
C {devices/code_shown.sym} -640 -150 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {vsource.sym} 360 360 0 0 {name=VINJ value=2.5 savecurrent=false}
C {gnd.sym} 360 390 0 0 {name=l12 lab=0}
C {lab_wire.sym} 360 300 0 0 {name=p22 sig_type=std_logic lab=VINJ}
C {devices/code_shown.sym} -640 -20 0 0 {name=NGSPICE only_toplevel=true
value="
.control
.option gmin =1e-24
.savecurrents
set units=degrees
op
ac dec 20 .1 1G
meas ac gain_dc find vdb(vout) at=.1
meas ac fu when vdb(vout)=0 fall=1
meas ac ph_fu find vp(vout) when vdb(vout)=0
plot vdb(vout)
plot vp(vout)
.endc
"}
C {isource.sym} -110 330 0 0 {name=I1 value=10n}
C {gnd.sym} -110 360 0 0 {name=l7 lab=0}
C {lab_wire.sym} -110 180 0 0 {name=p9 sig_type=std_logic lab=VINJ}
C {res.sym} 0 230 3 0 {name=R1
value=1e24
footprint=1206
device=resistor
m=1}
C {lab_wire.sym} 70 230 0 1 {name=p10 sig_type=std_logic lab=Vbias}
C {vsource.sym} 660 70 3 0 {name=V3 value=0 savecurrent=false}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} -90 230 0 1 {name=M10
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
C {ASHES-GF180nm/1_Design/GF180_cells/WideRangeTA/WideRangeTA.sym} 450 110 0 0 {name=x1}
C {gnd.sym} 470 140 0 0 {name=l1 lab=0}
C {lab_wire.sym} 470 -30 0 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 490 -30 0 1 {name=p3 sig_type=std_logic lab=Vbias}
C {lab_wire.sym} 280 50 0 0 {name=p4 sig_type=std_logic lab=V1}
C {lab_wire.sym} 610 110 2 0 {name=p5 sig_type=std_logic lab=Vout}
C {vsource.sym} 570 360 0 0 {name=V2 
value= "dc 1.25 ac 0"
savecurrent=false}
C {gnd.sym} 570 390 0 0 {name=l2 lab=0}
C {lab_wire.sym} 570 300 0 0 {name=p6 sig_type=std_logic lab=V2}
C {lab_wire.sym} 280 90 0 0 {name=p7 sig_type=std_logic lab=V2}
C {capa.sym} 370 50 1 1 {name=C1
m=1
value=7.1f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 370 90 1 1 {name=C2
m=1
value=7.1f
footprint=1206
device="ceramic capacitor"}
C {res.sym} 130 0 3 0 {name=R2
value=1e24
footprint=1206
device=resistor
m=1}
C {res.sym} 130 60 3 0 {name=R3
value=1e24
footprint=1206
device=resistor
m=1}
C {lab_wire.sym} 410 50 1 0 {name=p8 sig_type=std_logic lab=Vfg1}
C {lab_wire.sym} 410 90 1 1 {name=p11 sig_type=std_logic lab=Vfg2}
C {lab_wire.sym} 180 60 1 1 {name=p12 sig_type=std_logic lab=Vfg2}
C {lab_wire.sym} 180 0 1 0 {name=p13 sig_type=std_logic lab=Vfg1}
C {vsource.sym} -90 30 0 0 {name=V4 
value= .6
savecurrent=false}
C {vsource.sym} 40 90 0 0 {name=V5 
value= .6002395
savecurrent=false}
C {gnd.sym} 40 120 0 0 {name=l3 lab=0}
C {gnd.sym} -90 60 0 0 {name=l4 lab=0}
