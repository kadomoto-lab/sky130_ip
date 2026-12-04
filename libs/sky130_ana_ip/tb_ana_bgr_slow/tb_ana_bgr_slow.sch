v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_bgr/ana_bgr.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value="PWL(0 0 1m 1.8 1.2m 1.8)" savecurrent=false}
C {devices/capa.sym} 0 320 0 0 {name=CL value=1p m=1}
C {devices/code_shown.sym} 0 960 0 0 {name=sim
only_toplevel=false
value=".tran 0.5u 1.2m
.meas tran vddup FIND v(vdd) WHEN v(vref)=1.10 RISE=1
.meas tran vend FIND v(vref) AT=1.15m"}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 60 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 60 0 0 1 {name=l3 lab=vref}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l4 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l5 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l6 lab=vref}
C {devices/lab_pin.sym} 0 350 1 0 {name=l7 lab=0}
