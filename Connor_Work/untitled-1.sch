v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 620 380 620 410 {lab=V1}
N 620 470 620 490 {lab=0}
N 700 380 700 410 {lab=V2}
N 700 470 700 490 {lab=0}
N 780 380 780 410 {lab=VCASP}
N 780 470 780 490 {lab=0}
N 860 380 860 410 {lab=VCASN}
N 860 470 860 490 {lab=0}
N 1130 510 1130 540 {lab=#net1}
N 1130 510 1330 510 {lab=#net1}
N 1330 510 1330 540 {lab=#net1}
N 1230 480 1230 510 {lab=#net1}
N 1230 390 1230 420 {lab=VDD}
N 1060 570 1090 570 {lab=Vmid}
N 1370 570 1400 570 {lab=V2}
N 1440 570 1470 570 {lab=VCASN}
N 1370 690 1470 690 {lab=#net2}
N 1510 720 1510 750 {lab=0}
N 1330 720 1330 750 {lab=#net3}
N 1130 720 1130 750 {lab=#net4}
N 990 720 990 750 {lab=0}
N 990 360 990 660 {lab=#net5}
N 1130 600 1130 660 {lab=#net6}
N 1030 690 1090 690 {lab=#net6}
N 1060 630 1060 690 {lab=#net6}
N 1060 630 1130 630 {lab=#net6}
N 1330 600 1330 660 {lab=#net2}
N 1330 630 1400 630 {lab=#net2}
N 1400 630 1400 690 {lab=#net2}
N 1510 600 1510 660 {lab=#net7}
N 1510 480 1510 540 {lab=VOUT}
N 1510 360 1510 420 {lab=#net8}
N 990 260 990 300 {lab=VDD}
N 1510 260 1510 300 {lab=VDD}
N 1030 330 1470 330 {lab=#net5}
N 990 390 1060 390 {lab=#net5}
N 1060 330 1060 390 {lab=#net5}
N 1160 450 1190 450 {lab=PBIAS}
N 1440 450 1470 450 {lab=VCASP}
N 1130 570 1160 570 {lab=VDD}
N 1300 570 1330 570 {lab=VDD}
N 1300 690 1330 690 {lab=#net3}
N 960 690 990 690 {lab=0}
N 1510 570 1540 570 {lab=0}
N 1540 570 1540 580 {lab=0}
N 1510 450 1540 450 {lab=VDD}
N 1510 330 1540 330 {lab=VDD}
N 960 330 990 330 {lab=VDD}
N 1230 450 1260 450 {lab=VDD}
N 960 720 990 720 {lab=0}
N 960 690 960 720 {lab=0}
N 1130 690 1160 690 {lab=#net4}
N 1160 690 1160 720 {lab=#net4}
N 1130 720 1160 720 {lab=#net4}
N 1300 690 1300 720 {lab=#net3}
N 1300 720 1330 720 {lab=#net3}
N 1510 690 1540 690 {lab=0}
N 1540 690 1540 720 {lab=0}
N 1510 720 1540 720 {lab=0}
N 2000 570 2000 580 {lab=0}
N 1330 810 1330 820 {lab=0}
N 1130 810 1130 820 {lab=0}
N 1840 600 1840 640 {lab=#net9}
N 1760 650 1800 650 {lab=VOUTQ}
N 1760 690 1800 690 {lab=0}
N 1510 510 2030 510 {lab=VOUT}
N 1900 510 1900 600 {lab=VOUT}
N 1750 600 1780 600 {lab=Vmid}
N 290 430 320 430 {lab=V2}
N 290 410 350 410 {lab=#net10}
N 350 410 350 450 {lab=#net10}
N 290 450 350 450 {lab=#net10}
C {code_shown.sym} -200 -220 0 0 {name=CODE1 only_toplevel=true value="
.control
pre_osdi /home/ece4430/ece4430/proj1/ekv26_mod.osdi

ac dec 10000 1 1e12

alterparam B=1
alterparam W=10
alterparam L=10
reset
ac dec 10000 1 1e12

setplot new
set curplottitle=Loopgain
let frequency = ac1.frequency
let T = (ac1.i(V3) + ac2.i(V4)) / (ac1.i(V4) + ac2.i(V3))
let Tmag = db(T)
let Tphase = 180 * cph(T) / pi
plot Tmag xlog
plot Tphase xlog
plot Tmag Tphase xlog

wrdata /home/ece4430/ece4430/proj2/data/11T_OTA_AC.csv vout
.endc
.include /home/ece4430/ece4430/proj1/ekv_models.spice
.param B=0
.param W=10
.param L=10
.save all
"}
C {vsource.sym} 620 440 0 0 {name=V1 value=1.649155 savecurrent=false}
C {gnd.sym} 620 490 0 0 {name=l10 lab=0}
C {lab_wire.sym} 620 380 0 0 {name=p16 sig_type=std_logic lab=V1
}
C {vsource.sym} 700 440 0 0 {name=V2 value=0.5 savecurrent=false}
C {gnd.sym} 700 490 0 0 {name=l11 lab=0}
C {lab_wire.sym} 700 380 0 0 {name=p17 sig_type=std_logic lab=V2
}
C {vsource.sym} 780 440 0 0 {name=Vcasp value=0 savecurrent=false}
C {gnd.sym} 780 490 0 0 {name=l12 lab=0}
C {lab_wire.sym} 780 380 0 0 {name=p18 sig_type=std_logic lab=VCASP
}
C {vsource.sym} 860 440 0 0 {name=Vcasn value=3.3 savecurrent=false}
C {gnd.sym} 860 490 0 0 {name=l13 lab=0}
C {lab_wire.sym} 860 380 0 0 {name=p19 sig_type=std_logic lab=VCASN
}
C {devices/code_shown.sym} -750 50 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
.lib $::180MCU_MODELS/sm141064.ngspice moscap_typical
* .lib $::180MCU_MODELS/sm141064.ngspice res_statistical
"}
C {symbols/pfet_03v3.sym} 1110 570 0 0 {name=M11
L=0.28u
W=20u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {symbols/pfet_03v3.sym} 1350 570 2 0 {name=M17
L=0.28u
W=20u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {symbols/pfet_03v3.sym} 1210 450 0 0 {name=M18
L=0.28u
W=10u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {symbols/pfet_03v3.sym} 1010 330 2 0 {name=M19
L=10u
W=10u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {symbols/pfet_03v3.sym} 1490 330 0 0 {name=M20
L=10u
W=10u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} 1490 690 0 0 {name=M21
L=10u
W=10u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} 1010 690 2 0 {name=M22
L=10u
W=10u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} 1350 690 2 0 {name=M23
L=10u
W=10u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} 1490 570 0 0 {name=M24
L=10u
W=10u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {symbols/pfet_03v3.sym} 1490 450 0 0 {name=M25
L=10u
W=10u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_03v3
spiceprefix=X
}
C {symbols/nfet_03v3.sym} 1110 690 0 0 {name=M26
L=10u
W=10u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_03v3
spiceprefix=X
}
C {gnd.sym} 990 750 0 0 {name=l15 lab=0}
C {gnd.sym} 1130 820 0 0 {name=l16 lab=0}
C {gnd.sym} 1330 820 0 0 {name=l17 lab=0}
C {gnd.sym} 1510 750 0 0 {name=l18 lab=0}
C {lab_wire.sym} 990 260 0 0 {name=p25 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} 1510 260 0 0 {name=p26 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} 1230 390 0 0 {name=p27 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} 1160 450 0 0 {name=p28 sig_type=std_logic lab=PBIAS
}
C {lab_wire.sym} 1300 570 0 0 {name=p29 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} 1160 570 2 0 {name=p30 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} 1260 450 2 0 {name=p31 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} 1540 450 2 0 {name=p32 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} 1540 330 2 0 {name=p33 sig_type=std_logic lab=VDD
}
C {lab_wire.sym} 960 330 0 0 {name=p34 sig_type=std_logic lab=VDD
}
C {gnd.sym} 1540 580 0 0 {name=l19 lab=0}
C {lab_wire.sym} 1440 570 0 0 {name=p35 sig_type=std_logic lab=VCASN
}
C {lab_wire.sym} 1400 570 2 0 {name=p36 sig_type=std_logic lab=V2
}
C {lab_wire.sym} 1440 450 0 0 {name=p37 sig_type=std_logic lab=VCASP
}
C {lab_wire.sym} 1060 570 0 0 {name=p38 sig_type=std_logic lab=Vmid
}
C {gf180mcu_fd_pr/cap_pmos_03v3.sym} 2000 540 0 0 {name=C2
W=25.3e-6
L=10e-6
model=cap_pmos_03v3
spiceprefix=X
m=1}
C {lab_wire.sym} 2030 510 2 0 {name=p39 sig_type=std_logic lab=VOUT
}
C {gnd.sym} 2000 580 0 0 {name=l20 lab=0}
C {vsource.sym} 1130 780 0 0 {name=vmeas3 value=0 savecurrent=false}
C {vsource.sym} 1330 780 0 0 {name=vmeas4 value=0 savecurrent=false}
C {vsource.sym} 1870 600 1 0 {name=V3 value="0 AC \{B\}" savecurrent=false}
C {vsource.sym} 1810 600 3 0 {name=V4 value="0 AC \{1-B\}" savecurrent=false}
C {vcvs.sym} 1840 670 0 0 {name=E1 value=1}
C {lab_wire.sym} 1750 600 0 0 {name=p40 sig_type=std_logic lab=Vmid
}
C {lab_wire.sym} 1760 650 0 0 {name=p41 sig_type=std_logic lab=VOUTQ
}
C {gnd.sym} 1760 690 0 0 {name=l21 lab=0}
C {gnd.sym} 1840 700 0 0 {name=l22 lab=0}
C {lab_wire.sym} 320 430 2 0 {name=p1 sig_type=std_logic lab=V2
}
