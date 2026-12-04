v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_vref_div/ana_vref_div.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vref value="PWL(0 1.0 10u 1.0 10.01u 1.2)" savecurrent=false}
C {devices/capa.sym} 0 320 0 0 {name=Co75 value=0.2p m=1}
C {devices/capa.sym} 400 320 0 0 {name=Co50 value=0.2p m=1}
C {devices/capa.sym} 800 320 0 0 {name=Co25 value=0.2p m=1}
C {devices/code_shown.sym} 0 960 0 0 {name=sim
only_toplevel=false
value=".tran 2n 40u
.meas tran ovs MAX v(o50) FROM=10u TO=40u
.meas tran vfin FIND v(o50) AT=39u
.meas tran tmx MAX v(x1.top) FROM=10u TO=40u
.meas tran tfin FIND v(x1.top) AT=39u"}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 60 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} -70 0 0 0 {name=l3 lab=vref}
C {devices/lab_pin.sym} 70 -20 0 1 {name=l4 lab=o75}
C {devices/lab_pin.sym} 70 0 0 1 {name=l5 lab=o50}
C {devices/lab_pin.sym} 70 20 0 1 {name=l6 lab=o25}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l7 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l9 lab=vref}
C {devices/lab_pin.sym} 800 30 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l11 lab=o75}
C {devices/lab_pin.sym} 0 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l13 lab=o50}
C {devices/lab_pin.sym} 400 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l15 lab=o25}
C {devices/lab_pin.sym} 800 350 1 0 {name=l16 lab=0}
