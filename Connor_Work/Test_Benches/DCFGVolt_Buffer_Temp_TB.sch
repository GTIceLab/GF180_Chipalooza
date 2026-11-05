v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -330 130 -330 160 {lab=VDD}
N -460 250 -430 250 {lab=V2}
N -230 220 -170 220 {lab=VOUT}
N -460 190 -430 190 {lab=V1}
N -160 30 -160 60 {lab=VBIAS}
N -110 30 -110 60 {lab=VDD}
N -20 30 -20 60 {lab=V1}
N 80 30 80 60 {lab=V2}
N 80 120 80 150 {lab=0}
N -20 120 -20 150 {lab=0}
N -110 120 -110 150 {lab=0}
N -160 120 -160 150 {lab=0}
N -330 280 -330 310 {lab=0}
N -350 290 -350 320 {lab=VBIAS}
C {opin.sym} -170 220 0 0 {name=p22 lab=VOUT}
C {lab_wire.sym} -200 220 2 0 {name=p4 sig_type=std_logic lab=VOUT}
C {lab_wire.sym} -460 250 0 0 {name=p5 sig_type=std_logic lab=V2}
C {lab_wire.sym} -330 130 1 0 {name=p8 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -460 190 0 0 {name=p1 sig_type=std_logic lab=V1}
C {devices/code_shown.sym} -220 -110 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice

.param sw_stat_global=0
.param sw_stat_mismatch=0

.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {vsource.sym} -160 90 0 0 {name=VBIAS value=0.5 savecurrent=false}
C {vsource.sym} -110 90 0 0 {name=VDD value=2.5 savecurrent=false}
C {vsource.sym} -20 90 0 0 {name=V1 value="1.25 AC 1u" savecurrent=false}
C {vsource.sym} 80 90 0 0 {name=V2 value=1.25 savecurrent=false}
C {gnd.sym} -160 150 0 0 {name=l1 lab=0}
C {lab_wire.sym} -160 30 0 0 {name=p9 sig_type=std_logic lab=VBIAS}
C {lab_wire.sym} -110 30 0 0 {name=p10 sig_type=std_logic lab=VDD}
C {lab_wire.sym} -20 30 0 0 {name=p12 sig_type=std_logic lab=V1}
C {lab_wire.sym} 80 30 0 0 {name=p14 sig_type=std_logic lab=V2}
C {gnd.sym} -110 150 0 0 {name=l2 lab=0}
C {gnd.sym} -20 150 0 0 {name=l4 lab=0}
C {gnd.sym} 80 150 0 0 {name=l5 lab=0}
C {capa.sym} -210 250 0 0 {name=C1
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} -210 280 0 0 {name=l6 lab=0}
C {Connor_Work/DCFGVolt_Buffer.sym} -330 220 0 0 {name=x1}
C {code.sym} 160 -120 0 0 {name=Code only_toplevel=false value="
.control
.savecurrents
set wr_vecnames
set wr_singlescale

save all

let temp_c = -40

* Start a fresh output file
shell rm -f /home/ece4430/GF180_SimData/buffer_temp.csv

dowhile temp_c <= 140

    * Set circuit temperature in degrees Celsius
    option temp = $&temp_c

    * Recalculate the circuit at the new temperature
    reset

    * Run AC analysis
    ac dec 500 1e-4 1e4

    * Write results for this temperature
    if temp_c = -40
        wrdata /home/ece4430/GF180_SimData/buffer_temp.csv v(v1) v(v2) v(vout)
    else
        set appendwrite
        wrdata /home/ece4430/GF180_SimData/buffer_temp.csv v(v1) v(v2) v(vout)
        unset appendwrite
    end

    * Increment temperature by 1 degree Celsius
    let temp_c = temp_c + 1

end

.endc
"}
C {lab_wire.sym} -350 320 3 0 {name=p6 sig_type=std_logic lab=VBIAS}
C {gnd.sym} -330 310 0 0 {name=l3 lab=0}
