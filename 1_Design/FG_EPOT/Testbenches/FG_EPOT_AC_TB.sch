v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Cf loading on output approx (1-beta)*Cf = 60f. 
External load cap is 650f, switch Cp approx 20f,and dac cap 200f.
load goes between 730f and 930f. PM 55 for 730f 59 for 930f} 360 140 0 0 0.4 0.4 {}
N -160 350 -160 380 {lab=VDD}
N 90 350 90 380 {lab=Vref}
N -40 350 -40 380 {lab=VINJ}
N -510 310 -510 350 {lab=Vbias}
N -510 230 -510 250 {lab=VINJ}
N -520 280 -510 280 {lab=VINJ}
N -520 250 -520 280 {lab=VINJ}
N -520 250 -510 250 {lab=VINJ}
N -470 280 -450 280 {lab=Vbias}
N -510 330 -450 330 {lab=Vbias}
N -450 280 -450 330 {lab=Vbias}
N -450 280 -430 280 {lab=Vbias}
N -370 280 -330 280 {lab=Vbias}
N 290 120 300 120 {lab=#net1}
N 220 120 230 120 {lab=Vout}
N -120 140 -60 140 {lab=Vfg}
N 190 120 220 120 {lab=Vout}
N 70 20 70 50 {lab=VDD}
N 90 20 90 50 {lab=Vbias}
N 0 100 30 100 {lab=Vref}
N 210 120 210 240 {lab=Vout}
N -90 100 -60 100 {lab=Vref}
N 0 140 30 140 {lab=Vfg}
N -60 140 0 140 {lab=Vfg}
N -60 100 0 100 {lab=Vref}
N -430 280 -370 280 {lab=Vbias}
C {devices/code_shown.sym} -640 -150 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice ff
"}
C {devices/code_shown.sym} -1170 -40 0 0 {name=NGSPICE only_toplevel=true
value="
.param Vref_val=0.25 Vt=1.13

** DC loop through a huge inductor (open at AC), with a level shift
** so that vfg ~ Vref while vout ~ Vt
Vshift vout vx DC \{Vt-Vref_val\}
Lbig   vx   vfg 1G

** AC drive onto the FG input through a huge cap (short at AC)
Vac  vin 0 DC 0 AC 1
Cbig vin vfg 1

.option gmin=1e-24
.savecurrents

.control
  option temp=-40
  set units=degrees
  op
  print v(vout) v(vfg)
  ac dec 20 1 1G
  meas ac gain_dc FIND vdb(vout) AT=1
  meas ac fu WHEN vdb(vout)=0 FALL=1
  meas ac ph0 FIND vp(vout) AT=1
  meas ac ph_fu FIND vp(vout) WHEN vdb(vout)=0 FALL=1
  let pm = 180 - abs(ph0 - ph_fu)
  echo DC_gain_dB fu_Hz PM_deg
  echo $&gain_dc $&fu $&pm
  plot vdb(vout)
  plot vp(vout)
.endc
"}
C {vsource.sym} -160 410 0 0 {name=VDD value=2.5 savecurrent=false}
C {gnd.sym} -160 440 0 0 {name=l5 lab=0}
C {gnd.sym} 90 440 0 0 {name=l6 lab=0}
C {lab_wire.sym} -160 350 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 90 350 0 0 {name=p14 sig_type=std_logic lab=Vref}
C {gnd.sym} 300 180 0 0 {name=l9 lab=0}
C {vsource.sym} -40 410 0 0 {name=VINJ value=2.5 savecurrent=false}
C {gnd.sym} -40 440 0 0 {name=l12 lab=0}
C {lab_wire.sym} -40 350 0 0 {name=p22 sig_type=std_logic lab=VINJ}
C {isource.sym} -510 380 0 0 {name=I1 value=30u}
C {gnd.sym} -510 410 0 0 {name=l7 lab=0}
C {lab_wire.sym} -510 230 0 0 {name=p9 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -330 280 0 1 {name=p10 sig_type=std_logic lab=Vbias}
C {vsource.sym} 260 120 3 0 {name=V3 value=0 savecurrent=false}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} -490 280 0 1 {name=M10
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
C {gnd.sym} 70 190 0 0 {name=l1 lab=0}
C {lab_wire.sym} 70 20 0 0 {name=p4 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 90 20 0 1 {name=p5 sig_type=std_logic lab=Vbias}
C {lab_wire.sym} -90 100 0 0 {name=p6 sig_type=std_logic lab=Vref}
C {lab_wire.sym} 210 160 2 0 {name=p7 sig_type=std_logic lab=Vout}
C {lab_wire.sym} 10 140 1 1 {name=p8 sig_type=std_logic lab=Vfg}
C {vsource.sym} 90 410 0 0 {name=V4 
value= \{Vref_val\}
savecurrent=false}
C {capa.sym} 300 150 0 0 {name=C4
m=1
value=730f
footprint=1206
device="ceramic capacitor"}
C {ASHES-GF180nm/1_Design/GF180_cells/FG_EPOT/FG_EPOT_Amp_Only.sym} 50 160 0 0 {name=x1}
