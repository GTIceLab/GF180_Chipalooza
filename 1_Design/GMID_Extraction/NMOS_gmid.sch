v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -450 -210 -380 -210 {lab=#net1}
N -340 -280 -340 -240 {lab=#net1}
N -340 -180 -340 -140 {lab=#net2}
N -270 -200 -210 -200 {lab=#net3}
N -270 -210 -270 -200 {lab=#net3}
N -340 -210 -270 -210 {lab=#net3}
N -210 -200 -210 -190 {lab=#net3}
N -340 -340 -340 -280 {lab=#net1}
N -410 -280 -340 -280 {lab=#net1}
N -410 -280 -410 -210 {lab=#net1}
C {vsource.sym} -450 -180 0 0 {name=Vg value=3 savecurrent=false}
C {vsource.sym} -210 -160 0 0 {name=Vb value=0 savecurrent=false}
C {vsource.sym} -340 -110 0 0 {name=Vd value=0 savecurrent=false}
C {gnd.sym} -210 -130 0 0 {name=l2 lab=0}
C {gnd.sym} -450 -150 0 0 {name=l3 lab=0}
C {gnd.sym} -340 -80 0 0 {name=l4 lab=0}
C {devices/code_shown.sym} 280 -40 0 0 {name=NGSPICE only_toplevel=true
value="
.param W=10u
.param L=.5u
.save @m.xm1.m0[gm]
.save @m.xm1.m0[id]
.save @m.xm1.m0[gds]
.save @m.xm1.m0[cgg]
.control


foreach Lval .8u 1u 1.2u 1.3u 1.4u 1.5u
	alterparam L = $Lval
	reset
	dc vg 0.01 2.5 .01
	let gmid=@m.xm1.m0[gm]/@m.xm1.m0[id]
	let idw=@m.xm1.m0[id]/10u
	let gmgds=@m.xm1.m0[gm]/@m.xm1.m0[gds]
	let cgg=@m.xm1.m0[cgg]
	let ft=@m.xm1.m0[gm]/(2*pi*cgg)
end

set wr_singlescale
set wr_vecnames
option numdgt=7
wrdata NMOS_03v3_gmid.csv dc1.gmid dc1.idw dc1.gmgds dc2.gmid dc2.idw dc2.gmgds dc3.gmid dc3.idw dc3.gmgds dc4.gmid dc4.idw dc4.gmgds dc5.gmid dc5.idw dc5.gmgds dc6.gmid dc6.idw dc6.gmgds

plot dc1.ft vs dc1.gmid dc2.ft vs dc2.gmid dc3.ft vs dc3.gmid dc4.ft vs dc4.gmid dc5.ft vs dc5.gmid dc6.ft vs dc6.gmid
plot dc1.gmid dc2.gmid dc3.gmid dc4.gmid dc5.gmid dc6.gmid
plot dc1.gmid vs dc1.idw dc2.gmid vs dc2.idw dc3.gmid vs dc3.idw dc4.gmid vs dc4.idw dc5.gmid vs dc5.idw dc6.gmid vs dc6.idw xlog xlabel 'Id/W (A/m)' ylabel 'gm/Id (1/V)'
plot dc1.gmgds vs dc1.gmid dc2.gmgds vs dc2.gmid dc3.gmgds vs dc3.gmid dc4.gmgds vs dc4.gmid dc5.gmgds vs dc5.gmid dc6.gmgds vs dc6.gmid xlabel 'gm/Id' ylabel 'gm/gds'
write NMOS_gmid.raw
.endc
"}
C {devices/code_shown.sym} -390 60 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
"}
C {gf180mcu_fd_pr/nfet_03v3.sym} -360 -210 0 0 {name=M1
L=\{L\}
W=\{W\}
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
