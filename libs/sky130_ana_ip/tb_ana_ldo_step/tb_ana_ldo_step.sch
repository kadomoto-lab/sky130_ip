v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_ldo/ana_ldo.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vin value=3.3 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vref value=1.15 savecurrent=false}
C {devices/isource.sym} 0 320 0 0 {name=Ib value=5u}
C {devices/capa.sym} 400 320 0 0 {name=CL value=1n m=1}
C {devices/isource.sym} 800 320 0 0 {name=IL value="PWL(0 100u 20u 100u 21u 10m 60u 10m 61u 100u)"}
C {devices/code_shown.sym} 0 960 0 0 {name=sim
only_toplevel=false
value=".nodeset v(vout)=1.8 v(x1.fb)=1.15
.tran 5n 110u
.meas tran vpre FIND v(vout) AT=19u
.meas tran vmin MIN v(vout) FROM=19u TO=59u
.meas tran vmid FIND v(vout) AT=59u
.meas tran vmax MAX v(vout) FROM=59u TO=110u
.meas tran vend FIND v(vout) AT=109u
.meas tran vtop MAX v(vout) FROM=19u TO=110u"}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=vin}
C {devices/lab_pin.sym} 0 60 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} -70 -10 0 0 {name=l3 lab=vref}
C {devices/lab_pin.sym} -70 10 0 0 {name=l4 lab=ibias}
C {devices/lab_pin.sym} 70 -10 0 1 {name=l5 lab=vout}
C {devices/lab_pin.sym} 70 10 0 1 {name=l6 lab=vout}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l7 lab=vin}
C {devices/lab_pin.sym} 400 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l9 lab=vref}
C {devices/lab_pin.sym} 800 30 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l11 lab=vin}
C {devices/lab_pin.sym} 0 350 1 0 {name=l12 lab=ibias}
C {devices/lab_pin.sym} 400 290 3 0 {name=l13 lab=vout}
C {devices/lab_pin.sym} 400 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l15 lab=vout}
C {devices/lab_pin.sym} 800 350 1 0 {name=l16 lab=0}
