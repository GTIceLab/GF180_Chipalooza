v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -120 60 -120 90 {lab=0}
N 200 60 200 90 {lab=0}
N -150 30 -120 30 {lab=0}
N 200 30 230 30 {lab=0}
N -80 -180 -40 -180 {lab=VFG1}
N 20 -180 60 -180 {lab=PBIAS}
N 120 -180 160 -180 {lab=VFG2}
N -120 -240 -120 -210 {lab=#net1}
N 200 -240 200 -210 {lab=VDD}
N 200 -180 230 -180 {lab=VDD}
N -150 -180 -120 -180 {lab=#net1}
N 230 30 230 60 {lab=0}
N 200 60 230 60 {lab=0}
N -150 30 -150 60 {lab=0}
N -150 60 -120 60 {lab=0}
N -150 -210 -150 -180 {lab=#net1}
N -150 -210 -120 -210 {lab=#net1}
N 200 -210 230 -210 {lab=VDD}
N 230 -210 230 -180 {lab=VDD}
N -180 -410 -180 -380 {lab=VDD}
N -180 -320 -180 -290 {lab=0}
N 380 -200 410 -200 {lab=VDD}
N 410 -260 410 -230 {lab=VDD}
N 380 -230 380 -200 {lab=VDD}
N 380 -230 410 -230 {lab=VDD}
N 450 -200 480 -200 {lab=#net2}
N 410 -170 470 -170 {lab=#net2}
N 470 -200 470 -170 {lab=#net2}
N 410 -170 410 -140 {lab=#net2}
N 410 -80 410 -50 {lab=0}
N 380 60 410 60 {lab=VDD}
N 410 0 410 30 {lab=VDD}
N 380 30 380 60 {lab=VDD}
N 380 30 410 30 {lab=VDD}
N 450 60 480 60 {lab=#net3}
N 410 90 470 90 {lab=#net3}
N 470 60 470 90 {lab=#net3}
N 410 90 410 120 {lab=#net3}
N 410 180 410 210 {lab=0}
N 540 -200 570 -200 {lab=VFG1}
N 540 60 570 60 {lab=VFG2}
N 200 -150 200 -0 {lab=PBIAS}
N -80 30 160 30 {lab=NBIAS}
N -120 -150 -120 -0 {lab=NBIAS}
N 40 -180 40 -100 {lab=PBIAS}
N 40 -100 200 -100 {lab=PBIAS}
N 40 -50 40 30 {lab=NBIAS}
N -120 -50 40 -50 {lab=NBIAS}
N -120 -340 -120 -300 {lab=VDD}
C {lab_wire.sym} -120 -340 1 0 {name=p17 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 200 -240 1 0 {name=p1 sig_type=std_logic lab=VDD}
C {symbols/nfet_05v0.sym} -100 30 0 1 {name=M3
L=5u
W=10u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_05v0
spiceprefix=X
}
C {symbols/nfet_05v0.sym} 180 30 0 0 {name=M4
L=5u
W=10u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_05v0
spiceprefix=X
}
C {symbols/pfet_05v0.sym} 180 -180 0 0 {name=M6
L=5u
W=10u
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
C {symbols/pfet_05v0.sym} -100 -180 0 1 {name=M13
L=5u
W=10u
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
C {vsource.sym} -180 -350 0 0 {name=VDD value=2.5 savecurrent=false}
C {lab_wire.sym} -180 -410 0 0 {name=p19 sig_type=std_logic lab=VDD}
C {gnd.sym} -180 -290 0 0 {name=l5 lab=0}
C {symbols/pfet_05v0.sym} 430 -200 0 1 {name=M7
L=3u
W=6u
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
C {res.sym} 510 -200 3 0 {name=R1
value=10e24
footprint=1206
device=resistor
m=1}
C {lab_wire.sym} 410 -260 0 0 {name=p40 sig_type=std_logic lab=VDD}
C {isource.sym} 410 -110 0 0 {name=I0 value=100n}
C {gnd.sym} 410 -50 0 0 {name=l2 lab=0}
C {symbols/pfet_05v0.sym} 430 60 0 1 {name=M8
L=3u
W=6u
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
C {res.sym} 510 60 3 0 {name=R2
value=10e24
footprint=1206
device=resistor
m=1}
C {lab_wire.sym} 410 0 0 0 {name=p46 sig_type=std_logic lab=VDD}
C {isource.sym} 410 150 0 0 {name=I1 value=100n}
C {gnd.sym} 410 210 0 0 {name=l1 lab=0}
C {lab_wire.sym} 570 -200 2 0 {name=p47 sig_type=std_logic lab=VFG1}
C {lab_wire.sym} 570 60 2 0 {name=p48 sig_type=std_logic lab=VFG2}
C {lab_wire.sym} 130 -180 2 0 {name=p49 sig_type=std_logic lab=VFG2}
C {lab_wire.sym} -50 -180 0 0 {name=p50 sig_type=std_logic lab=VFG1}
C {gnd.sym} 200 90 0 0 {name=l10 lab=0}
C {gnd.sym} -120 90 0 0 {name=l11 lab=0}
C {devices/code_shown.sym} 160 -410 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
.lib $::180MCU_MODELS/sm141064.ngspice moscap_typical
* .lib $::180MCU_MODELS/sm141064.ngspice res_statistical
"}
C {code_shown.sym} -10 -410 0 0 {name=s1 only_toplevel=false value="
.control
run
.endc
.tran 1u 1m
.save all
"}
C {capa.sym} -10 -180 1 1 {name=C1
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 90 -180 1 1 {name=C2
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} 100 -100 2 0 {name=p2 sig_type=std_logic lab=PBIAS}
C {lab_wire.sym} -40 -50 0 0 {name=p3 sig_type=std_logic lab=NBIAS}
C {res.sym} -120 -270 0 0 {name=R3
value=1M
footprint=1206
device=resistor
m=1}
