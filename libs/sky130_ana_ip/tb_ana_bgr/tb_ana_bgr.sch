v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_bgr/ana_bgr.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/capa.sym} 0 320 0 0 {name=CL value=1p m=1}
C {devices/code_shown.sym} 0 960 0 0 {name=sim
only_toplevel=false
value=".dc temp -40 125 5
.meas dc vref27 FIND v(vref) AT=27
.meas dc vmax MAX v(vref)
.meas dc vmin MIN v(vref)
.meas dc vm40 FIND v(vref) AT=-40
.meas dc v125 FIND v(vref) AT=125
.meas dc vam40 FIND v(x1.va) AT=-40
.meas dc va125 FIND v(x1.va) AT=125"}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 60 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 60 0 0 1 {name=l3 lab=vref}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l4 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l5 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l6 lab=vref}
C {devices/lab_pin.sym} 0 350 1 0 {name=l7 lab=0}
