v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -30 -90 -30 -60 {lab=VDD}
N 220 -90 220 -60 {lab=Vref}
N 90 -90 90 -60 {lab=VINJ}
N -380 -130 -380 -90 {lab=Vbias}
N -380 -210 -380 -190 {lab=VINJ}
N -390 -160 -380 -160 {lab=VINJ}
N -390 -190 -390 -160 {lab=VINJ}
N -390 -190 -380 -190 {lab=VINJ}
N -340 -160 -320 -160 {lab=Vbias}
N -380 -110 -320 -110 {lab=Vbias}
N -320 -160 -320 -110 {lab=Vbias}
N -320 -160 -300 -160 {lab=Vbias}
N -240 -160 -200 -160 {lab=Vbias}
N 420 -320 430 -320 {lab=#net1}
N 350 -320 360 -320 {lab=Vout}
N 10 -300 70 -300 {lab=Vfg}
N 320 -320 350 -320 {lab=Vout}
N 200 -420 200 -390 {lab=VDD}
N 220 -420 220 -390 {lab=Vbias}
N 130 -340 160 -340 {lab=Vref}
N 10 -240 10 -200 {lab=Vfg}
N 340 -320 340 -200 {lab=Vout}
N 10 -300 10 -240 {lab=Vfg}
N 40 -340 70 -340 {lab=Vref}
N 130 -300 160 -300 {lab=Vfg}
N 70 -300 130 -300 {lab=Vfg}
N 210 -200 340 -200 {lab=Vout}
N 10 -200 150 -200 {lab=Vfg}
N 70 -340 130 -340 {lab=Vref}
N -300 -160 -240 -160 {lab=Vbias}
C {vsource.sym} -30 -30 0 0 {name=VDD value="PWL(0 0 1u 2.5)" savecurrent=false}
C {gnd.sym} -30 0 0 0 {name=l5 lab=0}
C {gnd.sym} 220 0 0 0 {name=l6 lab=0}
C {lab_wire.sym} -30 -90 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 220 -90 0 0 {name=p14 sig_type=std_logic lab=Vref}
C {gnd.sym} 430 -260 0 0 {name=l9 lab=0}
C {devices/code_shown.sym} -1030 -540 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {vsource.sym} 90 -30 0 0 {name=VINJ value="PWL(0 0 1u 2.5)" savecurrent=false}
C {gnd.sym} 90 0 0 0 {name=l12 lab=0}
C {lab_wire.sym} 90 -90 0 0 {name=p22 sig_type=std_logic lab=VINJ}
C {devices/code_shown.sym} -1030 -410 0 0 {name=NGSPICE only_toplevel=true
value="
.param Iamp=300n
Iinj vfg 0 PWL(0 0 1.5u 0 1.501u \{Iamp\} 2.5u \{Iamp\} 2.501u 0)
.control
  echo T_C  Iamp  Vout  A
  foreach tc -40 27 85
    foreach ia 60n 600n 1290n

      * --- run 1: nominal charge ---
      alterparam Iamp = $ia
      reset
      option temp = $tc
      tran 10n 6u uic
      meas tran vo1 FIND v(vout) AT=5.5u
      meas tran vf1 FIND v(vfg)  AT=5.5u
      set vo1s = $&vo1
      set vf1s = $&vf1

      * --- run 2: 1% more charge ---
      let ia2 = $ia * 1.01
      alterparam Iamp = $&ia2
      reset
      option temp = $tc
      tran 10n 6u uic
      meas tran vo2 FIND v(vout) AT=5.5u
      meas tran vf2 FIND v(vfg)  AT=5.5u

      * --- gain from the two runs ---
      let gain = abs((vo2 - $vo1s) / (vf2 - $vf1s))
      echo $tc  $ia  $vo1s  $&gain
    end
  end
.endc
"}
C {isource.sym} -380 -60 0 0 {name=I1 value=30u}
C {gnd.sym} -380 -30 0 0 {name=l7 lab=0}
C {lab_wire.sym} -380 -210 0 0 {name=p9 sig_type=std_logic lab=VINJ}
C {lab_wire.sym} -200 -160 0 1 {name=p10 sig_type=std_logic lab=Vbias}
C {vsource.sym} 390 -320 3 0 {name=V3 value=0 savecurrent=false}
C {pdks/gf180mcuD/libs.tech/xschem/gf180mcu_fd_pr/pfet_05v0.sym} -360 -160 0 1 {name=M10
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
C {gnd.sym} 200 -250 0 0 {name=l1 lab=0}
C {lab_wire.sym} 200 -420 0 0 {name=p2 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 220 -420 0 1 {name=p3 sig_type=std_logic lab=Vbias}
C {lab_wire.sym} 40 -340 0 0 {name=p4 sig_type=std_logic lab=Vref}
C {lab_wire.sym} 340 -280 2 0 {name=p5 sig_type=std_logic lab=Vout}
C {capa.sym} 180 -200 3 0 {name=C2
m=1
value=600f
footprint=1206
device="ceramic capacitor"}
C {lab_wire.sym} 140 -300 1 1 {name=p7 sig_type=std_logic lab=Vfg}
C {vsource.sym} 220 -30 0 0 {name=V4 
value= "PWL(0 0 1u .25)"
savecurrent=false}
C {capa.sym} 430 -290 0 0 {name=C4
m=1
value=870f
footprint=1206
device="ceramic capacitor"}
C {ASHES-GF180nm/1_Design/GF180_cells/FG_EPOT/FG_EPOT_Amp_Only.sym} 180 -280 0 0 {name=x1}
