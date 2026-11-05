v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 240 -60 240 -30 {lab=0}
N 240 90 240 120 {lab=VDD}
N 220 -70 220 -40 {lab=VBIAS}
N 260 -130 370 -130 {lab=VOUT}
N 370 -130 370 30 {lab=VOUT}
N 110 60 140 60 {lab=VREF}
N 100 -130 200 -130 {lab=#net1}
N 100 -130 100 0 {lab=#net1}
N 340 30 400 30 {lab=VOUT}
N -90 0 -60 0 {lab=VDD}
N -60 -60 -60 -30 {lab=VDD}
N -90 -30 -90 0 {lab=VDD}
N -90 -30 -60 -30 {lab=VDD}
N -20 0 10 0 {lab=#net2}
N -60 30 0 30 {lab=#net2}
N 0 0 0 30 {lab=#net2}
N -60 30 -60 60 {lab=#net2}
N -60 120 -60 150 {lab=0}
N 420 -190 420 -160 {lab=VBIAS}
N 480 -190 480 -160 {lab=VDD}
N 540 -190 540 -160 {lab=VREF}
N 600 -190 600 -160 {lab=VINJ}
N 600 -100 600 -70 {lab=0}
N 540 -100 540 -70 {lab=0}
N 480 -100 480 -70 {lab=0}
N 420 -100 420 -70 {lab=0}
N 70 0 140 0 {lab=#net1}
N 70 -40 70 -0 {lab=#net1}
N 20 -100 70 -100 {lab=0}
N 240 -60 250 -60 {lab=0}
C {Connor_Work/DCFGVolt_Buffer.sym} 240 30 2 1 {name=x1}
C {lab_wire.sym} 400 30 2 0 {name=p4 sig_type=std_logic lab=VOUT}
C {lab_wire.sym} 110 60 0 0 {name=p5 sig_type=std_logic lab=VREF}
C {lab_wire.sym} 220 -70 1 0 {name=p6 sig_type=std_logic lab=VBIAS}
C {lab_wire.sym} 240 120 3 0 {name=p8 sig_type=std_logic lab=VDD}
C {symbols/pfet_05v0.sym} -40 0 0 1 {name=M2
L=0.50u
W=0.30u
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
C {res.sym} 40 0 3 0 {name=R1
value=10e23
footprint=1206
device=resistor
m=1}
C {lab_wire.sym} -60 -60 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {isource.sym} -60 90 0 0 {name=I0 value=1.87u}
C {gnd.sym} 250 -60 0 0 {name=l1 lab=0}
C {gnd.sym} -60 150 0 0 {name=l2 lab=0}
C {devices/code_shown.sym} -10 -350 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
.lib $::180MCU_MODELS/sm141064.ngspice moscap_typical
* .lib $::180MCU_MODELS/sm141064.ngspice res_statistical
"}
C {vsource.sym} 420 -130 0 0 {name=VBIAS value=0.5 savecurrent=false}
C {vsource.sym} 480 -130 0 0 {name=VDD value=2.5 savecurrent=false}
C {vsource.sym} 540 -130 0 0 {name=VREF value=1.25 savecurrent=false}
C {vsource.sym} 600 -130 0 0 {name=VINJ value=5 savecurrent=false}
C {gnd.sym} 420 -70 0 0 {name=l3 lab=0}
C {lab_wire.sym} 420 -190 0 0 {name=p7 sig_type=std_logic lab=VBIAS}
C {lab_wire.sym} 480 -190 0 0 {name=p21 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 540 -190 0 0 {name=p29 sig_type=std_logic lab=VREF}
C {lab_wire.sym} 600 -190 0 0 {name=p30 sig_type=std_logic lab=VINJ}
C {gnd.sym} 480 -70 0 0 {name=l4 lab=0}
C {gnd.sym} 540 -70 0 0 {name=l5 lab=0}
C {gnd.sym} 600 -70 0 0 {name=l6 lab=0}
C {code_shown.sym} -180 -350 0 0 {name=s1 only_toplevel=false value="
.control
.savecurrents
set gmin = 0
save all
tran 1m 1s
write DC_FG_Volt.raw
plot vout
.endc
"}
C {capa.sym} 230 -130 1 1 {name=C1
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 70 -70 2 0 {name=C2
m=1
value=10f
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 20 -100 0 0 {name=l7 lab=0}
