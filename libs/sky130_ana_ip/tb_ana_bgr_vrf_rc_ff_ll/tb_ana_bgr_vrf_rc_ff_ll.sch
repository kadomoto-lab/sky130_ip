v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {sky130_ana_ip/ana_bgr/ana_bgr.sym} 400 0 0 0 {name=X1}
C {devices/capa.sym} 800 0 0 0 {name=CL value=1p m=1}
C {sky130_ana_ip/ana_ibias_bmr/ana_ibias_bmr.sym} 0 320 0 0 {name=X2}
C {devices/vsource.sym} 400 320 0 0 {name=Vn0 value=0.9 savecurrent=false}
C {devices/vsource.sym} 800 320 0 0 {name=Vn1 value=0.9 savecurrent=false}
C {devices/vsource.sym} 0 640 0 0 {name=Vp0 value=0.9 savecurrent=false}
C {devices/vsource.sym} 400 640 0 0 {name=Vp1 value=0.9 savecurrent=false}
C {devices/code_shown.sym} 0 1280 0 0 {name=sim
only_toplevel=false
value=".lib /home/kadomoto/.ciel/sky130A/libs.tech/ngspice/sky130.lib.spice ff_ll
.op"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -60 3 0 {name=l3 lab=vdd}
C {devices/lab_pin.sym} 400 60 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 460 0 0 1 {name=l5 lab=vref}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l6 lab=vref}
C {devices/lab_pin.sym} 800 30 1 0 {name=l7 lab=0}
C {devices/lab_pin.sym} 0 230 3 0 {name=l8 lab=vdd}
C {devices/lab_pin.sym} 0 410 1 0 {name=l9 lab=0}
C {devices/lab_pin.sym} 80 270 0 1 {name=l10 lab=vbn}
C {devices/lab_pin.sym} 80 290 0 1 {name=l11 lab=vbp}
C {devices/lab_pin.sym} 80 310 0 1 {name=l12 lab=n0}
C {devices/lab_pin.sym} 80 330 0 1 {name=l13 lab=n1}
C {devices/lab_pin.sym} 80 350 0 1 {name=l14 lab=p0}
C {devices/lab_pin.sym} 80 370 0 1 {name=l15 lab=p1}
C {devices/lab_pin.sym} 400 290 3 0 {name=l16 lab=n0}
C {devices/lab_pin.sym} 400 350 1 0 {name=l17 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l18 lab=n1}
C {devices/lab_pin.sym} 800 350 1 0 {name=l19 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l20 lab=p0}
C {devices/lab_pin.sym} 0 670 1 0 {name=l21 lab=0}
C {devices/lab_pin.sym} 400 610 3 0 {name=l22 lab=p1}
C {devices/lab_pin.sym} 400 670 1 0 {name=l23 lab=0}
