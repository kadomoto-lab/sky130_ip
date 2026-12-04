v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {sky130_ana_ip/ana_bgr/ana_bgr.sym} 400 0 0 0 {name=X1}
C {devices/capa.sym} 800 0 0 0 {name=CL value=1p m=1}
C {sky130_ana_ip/ana_ibias_bmr/ana_ibias_bmr.sym} 0 320 0 0 {name=X2}
C {devices/res.sym} 400 320 0 0 {name=Rn0 value=50k m=1}
C {devices/vsource.sym} 800 320 0 0 {name=Vmn0 value=0 savecurrent=false}
C {devices/res.sym} 0 640 0 0 {name=Rn1 value=50k m=1}
C {devices/res.sym} 400 640 0 0 {name=Rp0 value=50k m=1}
C {devices/res.sym} 800 640 0 0 {name=Rp1 value=50k m=1}
C {devices/code_shown.sym} 0 1280 0 0 {name=sim
only_toplevel=false
value=".nodeset v(x1.vg)=1.8 v(x1.va)=0 v(x1.vb)=0 v(vref)=0 v(x1.ibn)=0 v(x1.xa.tail)=0
.nodeset v(x2.vbn)=0 v(x2.vbp)=1.8 v(x2.ns)=0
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
C {devices/lab_pin.sym} 400 290 3 0 {name=l16 lab=vdd}
C {devices/lab_pin.sym} 400 350 1 0 {name=l17 lab=n0a}
C {devices/lab_pin.sym} 800 290 3 0 {name=l18 lab=n0a}
C {devices/lab_pin.sym} 800 350 1 0 {name=l19 lab=n0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l20 lab=vdd}
C {devices/lab_pin.sym} 0 670 1 0 {name=l21 lab=n1}
C {devices/lab_pin.sym} 400 610 3 0 {name=l22 lab=p0}
C {devices/lab_pin.sym} 400 670 1 0 {name=l23 lab=0}
C {devices/lab_pin.sym} 800 610 3 0 {name=l24 lab=p1}
C {devices/lab_pin.sym} 800 670 1 0 {name=l25 lab=0}
