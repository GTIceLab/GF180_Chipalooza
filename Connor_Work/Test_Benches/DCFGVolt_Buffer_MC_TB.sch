v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 130 -90 130 -60 {lab=VDD}
N 130 60 130 90 {lab=0}
N 110 70 110 100 {lab=VBIAS}
N 0 30 30 30 {lab=V2}
N 230 0 290 0 {lab=VOUT}
N 0 -30 30 -30 {lab=V1}
N 300 -190 300 -160 {lab=VBIAS}
N 350 -190 350 -160 {lab=VDD}
N 440 -190 440 -160 {lab=V1}
N 540 -190 540 -160 {lab=V2}
N 540 -100 540 -70 {lab=0}
N 440 -100 440 -70 {lab=0}
N 350 -100 350 -70 {lab=0}
N 300 -100 300 -70 {lab=0}
C {opin.sym} 290 0 0 0 {name=p22 lab=VOUT}
C {lab_wire.sym} 260 0 2 0 {name=p4 sig_type=std_logic lab=VOUT}
C {lab_wire.sym} 0 30 0 0 {name=p5 sig_type=std_logic lab=V2}
C {lab_wire.sym} 110 100 3 0 {name=p6 sig_type=std_logic lab=VBIAS}
C {lab_wire.sym} 130 -90 1 0 {name=p8 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 0 -30 0 0 {name=p1 sig_type=std_logic lab=V1}
C {devices/code_shown.sym} 240 -330 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice

.param sw_stat_global=1
.param sw_stat_mismatch=1

.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {vsource.sym} 300 -130 0 0 {name=VBIAS value=0.5 savecurrent=false}
C {vsource.sym} 350 -130 0 0 {name=VDD value=2.5 savecurrent=false}
C {vsource.sym} 440 -130 0 0 {name=V1 value="1.25 AC 1u" savecurrent=false}
C {vsource.sym} 540 -130 0 0 {name=V2 value=1.25 savecurrent=false}
C {gnd.sym} 300 -70 0 0 {name=l1 lab=0}
C {lab_wire.sym} 300 -190 0 0 {name=p9 sig_type=std_logic lab=VBIAS}
C {lab_wire.sym} 350 -190 0 0 {name=p10 sig_type=std_logic lab=VDD}
C {lab_wire.sym} 440 -190 0 0 {name=p12 sig_type=std_logic lab=V1}
C {lab_wire.sym} 540 -190 0 0 {name=p14 sig_type=std_logic lab=V2}
C {gnd.sym} 350 -70 0 0 {name=l2 lab=0}
C {gnd.sym} 130 90 0 0 {name=l3 lab=0}
C {gnd.sym} 440 -70 0 0 {name=l4 lab=0}
C {gnd.sym} 540 -70 0 0 {name=l5 lab=0}
C {capa.sym} 250 30 0 0 {name=C1
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 250 60 0 0 {name=l6 lab=0}
C {Connor_Work/DCFGVolt_Buffer.sym} 130 0 0 0 {name=x1}
C {code.sym} 620 -340 0 0 {name=Code only_toplevel=false value="
.control
.savecurrents
set wr_vecnames
set wr_singlescale

save all

let mc_runs = 5000
let run = 1

* Start a fresh output file
shell rm -f /home/ece4430/GF180_SimData/buffer.csv

dowhile run <= mc_runs
    ac dec 100 1e-4 1e4

    * Write the current run's AC data
    if run = 1
        wrdata /home/ece4430/GF180_SimData/buffer.csv v(v1) v(v2) v(vout)
    else
        set appendwrite
        wrdata /home/ece4430/GF180_SimData/buffer.csv v(v1) v(v2) v(vout)
        unset appendwrite
    end

    reset
    let run = run + 1
end

.endc
"}
