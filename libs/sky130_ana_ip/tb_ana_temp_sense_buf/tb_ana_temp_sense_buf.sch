v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_temp_sense/ana_temp_sense.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/capa.sym} 0 320 0 0 {name=CL value=10p m=1}
C {devices/isource.sym} 400 320 0 0 {name=Iload value="PWL(0 0 20u 0 20.01u 1u 40u 1u 40.01u 0)"}
C {devices/code_shown.sym} 0 960 0 0 {name=sim
only_toplevel=false
value=".tran 10n 60u
.meas tran v0 FIND v(vp) AT=19.9u
.meas tran vmn MIN v(vp) FROM=20u TO=40u
.meas tran v1 FIND v(vp) AT=39.9u
.meas tran ovh MAX v(vp) FROM=20.2u TO=40u
.meas tran vmx MAX v(vp) FROM=40u TO=60u
.meas tran v2 FIND v(vp) AT=59.9u"}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 60 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 70 0 0 1 {name=l3 lab=vp}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l4 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l5 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l6 lab=vp}
C {devices/lab_pin.sym} 0 350 1 0 {name=l7 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l8 lab=vp}
C {devices/lab_pin.sym} 400 350 1 0 {name=l9 lab=0}
