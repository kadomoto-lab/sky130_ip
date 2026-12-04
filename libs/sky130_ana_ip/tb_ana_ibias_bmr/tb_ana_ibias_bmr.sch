v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_ibias_bmr/ana_ibias_bmr.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vn0 value=0.9 savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vn1 value=0.9 savecurrent=false}
C {devices/vsource.sym} 400 320 0 0 {name=Vp0 value=0.9 savecurrent=false}
C {devices/vsource.sym} 800 320 0 0 {name=Vp1 value=0.9 savecurrent=false}
C {devices/code_shown.sym} 0 960 0 0 {name=sim
only_toplevel=false
value=".dc Vdd 1.5 2.1 0.01
.meas dc in0 FIND i(vn0) AT=1.8
.meas dc in1 FIND i(vn1) AT=1.8
.meas dc ip0 FIND i(vp0) AT=1.8
.meas dc ip1 FIND i(vp1) AT=1.8
.meas dc in0_lo FIND i(vn0) AT=1.6
.meas dc in0_hi FIND i(vn0) AT=2.0
.meas dc ip0_lo FIND i(vp0) AT=1.6
.meas dc ip0_hi FIND i(vp0) AT=2.0
.meas dc vbn18 FIND v(vbn) AT=1.8
.meas dc vbp18 FIND v(vbp) AT=1.8
.meas dc idd FIND i(vdd) AT=1.8"}
C {devices/lab_pin.sym} 0 -90 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 90 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 80 -50 0 1 {name=l3 lab=vbn}
C {devices/lab_pin.sym} 80 -30 0 1 {name=l4 lab=vbp}
C {devices/lab_pin.sym} 80 -10 0 1 {name=l5 lab=n0}
C {devices/lab_pin.sym} 80 10 0 1 {name=l6 lab=n1}
C {devices/lab_pin.sym} 80 30 0 1 {name=l7 lab=p0}
C {devices/lab_pin.sym} 80 50 0 1 {name=l8 lab=p1}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l9 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l11 lab=n0}
C {devices/lab_pin.sym} 800 30 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l13 lab=n1}
C {devices/lab_pin.sym} 0 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l15 lab=p0}
C {devices/lab_pin.sym} 400 350 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l17 lab=p1}
C {devices/lab_pin.sym} 800 350 1 0 {name=l18 lab=0}
