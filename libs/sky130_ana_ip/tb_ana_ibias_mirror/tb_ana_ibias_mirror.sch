v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_ibias_mirror/ana_ibias_mirror.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/isource.sym} 800 0 0 0 {name=Iref value=10u}
C {devices/vsource.sym} 0 320 0 0 {name=Vn0 value=0.9 savecurrent=false}
C {devices/vsource.sym} 400 320 0 0 {name=Vn1 value=0.9 savecurrent=false}
C {devices/vsource.sym} 800 320 0 0 {name=Vp0 value=0.9 savecurrent=false}
C {devices/vsource.sym} 0 640 0 0 {name=Vp1 value=0.9 savecurrent=false}
C {devices/code_shown.sym} 0 1280 0 0 {name=sim
only_toplevel=false
value=".dc Vn0 0 1.8 0.01
.meas dc i0 FIND i(vn0) AT=0.9
.meas dc i1 FIND i(vn1) AT=0.9
.meas dc ip0 FIND i(vp0) AT=0.9
.meas dc ip1 FIND i(vp1) AT=0.9
.meas dc ilo FIND i(vn0) AT=0.4
.meas dc ihi FIND i(vn0) AT=1.8
.meas dc ia FIND i(vn0) AT=0.6
.meas dc ib FIND i(vn0) AT=1.4
.meas dc idd FIND i(vdd) AT=0.9"}
C {devices/lab_pin.sym} 0 -70 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 70 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} -80 0 0 0 {name=l3 lab=iref}
C {devices/lab_pin.sym} 80 -30 0 1 {name=l4 lab=n0}
C {devices/lab_pin.sym} 80 -10 0 1 {name=l5 lab=n1}
C {devices/lab_pin.sym} 80 10 0 1 {name=l6 lab=p0}
C {devices/lab_pin.sym} 80 30 0 1 {name=l7 lab=p1}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l8 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l9 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l10 lab=vdd}
C {devices/lab_pin.sym} 800 30 1 0 {name=l11 lab=iref}
C {devices/lab_pin.sym} 0 290 3 0 {name=l12 lab=n0}
C {devices/lab_pin.sym} 0 350 1 0 {name=l13 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l14 lab=n1}
C {devices/lab_pin.sym} 400 350 1 0 {name=l15 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l16 lab=p0}
C {devices/lab_pin.sym} 800 350 1 0 {name=l17 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l18 lab=p1}
C {devices/lab_pin.sym} 0 670 1 0 {name=l19 lab=0}
