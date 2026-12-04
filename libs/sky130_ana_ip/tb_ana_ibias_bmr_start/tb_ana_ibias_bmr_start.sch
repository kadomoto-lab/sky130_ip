v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_ibias_bmr/ana_ibias_bmr.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd value="PWL(0 0 10u 1.8)" savecurrent=false}
C {devices/res.sym} 800 0 0 0 {name=Rn0 value=50k m=1}
C {devices/vsource.sym} 0 320 0 0 {name=Vmn0 value=0 savecurrent=false}
C {devices/res.sym} 400 320 0 0 {name=Rn1 value=50k m=1}
C {devices/res.sym} 800 320 0 0 {name=Rp0 value=50k m=1}
C {devices/res.sym} 0 640 0 0 {name=Rp1 value=50k m=1}
C {devices/code_shown.sym} 0 1280 0 0 {name=sim
only_toplevel=false
value=".tran 20n 60u
.meas tran vn0_end FIND v(n0) AT=60u
.meas tran vp0_end FIND v(p0) AT=60u
.meas tran tstart_n WHEN i(vmn0)=6u RISE=1
.meas tran tstart_p WHEN v(p0)=0.3 RISE=1"}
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
C {devices/lab_pin.sym} 800 -30 3 0 {name=l11 lab=vdd}
C {devices/lab_pin.sym} 800 30 1 0 {name=l12 lab=n0a}
C {devices/lab_pin.sym} 0 290 3 0 {name=l13 lab=n0a}
C {devices/lab_pin.sym} 0 350 1 0 {name=l14 lab=n0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l15 lab=vdd}
C {devices/lab_pin.sym} 400 350 1 0 {name=l16 lab=n1}
C {devices/lab_pin.sym} 800 290 3 0 {name=l17 lab=p0}
C {devices/lab_pin.sym} 800 350 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l19 lab=p1}
C {devices/lab_pin.sym} 0 670 1 0 {name=l20 lab=0}
