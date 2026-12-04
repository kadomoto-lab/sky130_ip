v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_vref_div/ana_vref_div.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vref value=1.2 savecurrent=false}
C {devices/isource.sym} 400 320 0 0 {name=Iout value=0}
C {devices/code_shown.sym} 0 960 0 0 {name=sim
only_toplevel=false
value=".dc Iout -1u 1u 0.1u
.meas dc vlo FIND v(o50) AT=-1u
.meas dc vhi FIND v(o50) AT=1u"}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 60 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} -70 0 0 0 {name=l3 lab=vref}
C {devices/lab_pin.sym} 70 -20 0 1 {name=l4 lab=o75}
C {devices/lab_pin.sym} 70 0 0 1 {name=l5 lab=o50}
C {devices/lab_pin.sym} 70 20 0 1 {name=l6 lab=o25}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l7 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l9 lab=vref}
C {devices/lab_pin.sym} 0 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l11 lab=0}
C {devices/lab_pin.sym} 400 350 1 0 {name=l12 lab=o50}
