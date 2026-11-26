v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 370 520 370 550 {lab=VDD}
N 620 520 620 550 {lab=V1}
N 490 520 490 550 {lab=VINJ}
N 20 480 20 520 {lab=#net1}
N 20 400 20 420 {lab=VINJ}
N 10 450 20 450 {lab=VINJ}
N 10 420 10 450 {lab=VINJ}
N 10 420 20 420 {lab=VINJ}
N 60 450 80 450 {lab=#net1}
N 20 500 80 500 {lab=#net1}
N 80 450 80 500 {lab=#net1}
N 80 450 100 450 {lab=#net1}
N 160 450 200 450 {lab=Vbias}
N 820 290 830 290 {lab=#net2}
N 750 290 760 290 {lab=Vout}
N 410 310 470 310 {lab=Vout}
N 720 290 750 290 {lab=Vout}
N 600 190 600 220 {lab=VDD}
N 620 190 620 220 {lab=Vbias}
N 530 270 560 270 {lab=Vfg1}
N 410 370 410 410 {lab=Vout}
N 410 410 740 410 {lab=Vout}
N 740 290 740 410 {lab=Vout}
N 410 310 410 370 {lab=Vout}
N 410 270 470 270 {lab=V1}
N 530 310 560 310 {lab=Vfg2}
N 290 220 310 220 {lab=Vfg1}
N 290 280 310 280 {lab=Vfg2}
N 170 280 230 280 {lab=#net3}
N 40 220 230 220 {lab=#net4}
C {vsource.sym} 370 580 0 0 {name=VDD value=2.5 savecurrent=false}
C {vsource.sym} 620 580 0 0 {name=V1 
value= "dc 1.25 ac 1"
savecurrent=false}
C {gnd.sym} 370 610 0 0 {name=l5 lab=0}
C {gnd.sym} 620 610 0 0 {name=l6 lab=0}
C {lab_wire.sym} 370 520 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 620 520 0 0 {name=p14 sig_type=std_logic lab=V1}
C {capa.sym} 830 320 0 1 {name=C5
m=1
value=1.6p
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 830 350 0 0 {name=l9 lab=0}
C {devices/code_shown.sym} -510 70 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {vsource.sym} 490 580 0 0 {name=VINJ value=2.5 savecurrent=false}
C {gnd.sym} 490 610 0 0 {name=l12 lab=0}
C {lab_wire.sym} 490 520 0 0 {name=p22 sig_type=std_logic lab=VINJ}
C {devices/code_shown.sym} -510 200 0 0 {name=NGSPICE only_toplevel=true
value="
.control
.option gmin = 1e-24
dc v4 0.595 .605 1u
meas dc vtrim when v(vout)=1.25
print vtrim
alter v4 dc = $vtrim
op
print v(vout) v(vfg1) v(vfg2)
noise v(vout) v1 dec 20 1 1G
setplot noise2
print onoise_total
setplot noise1
plot onoise_spectrum loglog
.endc
"}
C {isource.sym} 20 550 0 0 {name=I1 value=10n}
C {gnd.sym} 20 580 0 0 {name=l7 lab=0}
C {lab_wire.sym} 20 400 0 0 {name=p9 sig_type=std_logic lab=VINJ}
C {res.sym} 130 450 3 0 {name=R1
value=1e24
footprint=1206
device=resistor
m=1}
C {lab_wire.sym} 200 450 0 1 {name=p10 sig_type=std_logic lab=Vbias}
C {vsource.sym} 790 290 3 0 {name=V3 value=0 savecurrent=false}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} 40 450 0 1 {name=M10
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
C {ASHES-GF180nm/1_Design/GF180_cells/WideRangeTA/WideRangeTA.sym} 580 330 0 0 {name=x1}
C {gnd.sym} 600 360 0 0 {name=l1 lab=0}
C {lab_wire.sym} 600 190 0 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 620 190 0 1 {name=p3 sig_type=std_logic lab=Vbias}
C {lab_wire.sym} 410 270 0 0 {name=p4 sig_type=std_logic lab=V1}
C {lab_wire.sym} 740 330 2 0 {name=p5 sig_type=std_logic lab=Vout}
C {capa.sym} 500 270 1 1 {name=C1
m=1
value=7.1f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 500 310 1 1 {name=C2
m=1
value=7.1f
footprint=1206
device="ceramic capacitor"}
C {res.sym} 260 220 3 0 {name=R2
value=1e24
footprint=1206
device=resistor
m=1}
C {res.sym} 260 280 3 0 {name=R3
value=1e24
footprint=1206
device=resistor
m=1}
C {lab_wire.sym} 540 270 1 0 {name=p6 sig_type=std_logic lab=Vfg1}
C {lab_wire.sym} 540 310 1 1 {name=p7 sig_type=std_logic lab=Vfg2}
C {lab_wire.sym} 310 280 1 1 {name=p8 sig_type=std_logic lab=Vfg2}
C {lab_wire.sym} 310 220 1 0 {name=p11 sig_type=std_logic lab=Vfg1}
C {vsource.sym} 40 250 0 0 {name=V2 
value= .6
savecurrent=false}
C {vsource.sym} 170 310 0 0 {name=V4 
value= .60024
savecurrent=false}
C {gnd.sym} 170 340 0 0 {name=l2 lab=0}
C {gnd.sym} 40 280 0 0 {name=l3 lab=0}
