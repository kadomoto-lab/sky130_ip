v {xschem version=3.4.5 file_version=1.2
}
G {}
C {sky130_ana_ip/ana_ldo/ana_ldo.sym} 0 0 0 0 {name=X1}
C {devices/vsource.sym} 400 0 0 0 {name=Vin value=3.3 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vref value=1.15 savecurrent=false}
C {devices/isource.sym} 1200 0 0 0 {name=Ib value=5u}
C {devices/capa.sym} 0 320 0 0 {name=CL value=1n m=1}
C {devices/res.sym} 400 320 0 0 {name=RESR value=1m m=1}
C {devices/isource.sym} 800 320 0 0 {name=IL value=1m}
C {devices/res.sym} 1200 320 0 0 {name=RLP value=1G m=1}
C {devices/capa.sym} 0 640 0 0 {name=CLP value=1 m=1}
C {devices/vcvs.sym} 400 640 0 0 {name=EB value=1}
C {devices/vsource.sym} 800 640 0 0 {name=Vac value="DC 0 AC 1" savecurrent=false}
C {devices/code_shown.sym} 0 1280 0 0 {name=sim
only_toplevel=false
value=".nodeset v(vout)=1.8 v(x1.fb)=1.15
.ac dec 20 10 1G"}
C {devices/lab_pin.sym} 0 -60 3 0 {name=l1 lab=vin}
C {devices/lab_pin.sym} 0 60 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} -70 -10 0 0 {name=l3 lab=vref}
C {devices/lab_pin.sym} -70 10 0 0 {name=l4 lab=ibias}
C {devices/lab_pin.sym} 70 -10 0 1 {name=l5 lab=vs}
C {devices/lab_pin.sym} 70 10 0 1 {name=l6 lab=vout}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l7 lab=vin}
C {devices/lab_pin.sym} 400 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l9 lab=vref}
C {devices/lab_pin.sym} 800 30 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l11 lab=vin}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l12 lab=ibias}
C {devices/lab_pin.sym} 0 290 3 0 {name=l13 lab=vout}
C {devices/lab_pin.sym} 0 350 1 0 {name=l14 lab=nesr}
C {devices/lab_pin.sym} 400 290 3 0 {name=l15 lab=nesr}
C {devices/lab_pin.sym} 400 350 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l17 lab=vout}
C {devices/lab_pin.sym} 800 350 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l19 lab=vout}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l20 lab=vlp}
C {devices/lab_pin.sym} 0 610 3 0 {name=l21 lab=vlp}
C {devices/lab_pin.sym} 0 670 1 0 {name=l22 lab=0}
C {devices/lab_pin.sym} 400 610 3 0 {name=l23 lab=vs}
C {devices/lab_pin.sym} 400 670 1 0 {name=l24 lab=vac}
C {devices/lab_pin.sym} 360 620 0 0 {name=l25 lab=vlp}
C {devices/lab_pin.sym} 360 660 0 0 {name=l26 lab=0}
C {devices/lab_pin.sym} 800 610 3 0 {name=l27 lab=vac}
C {devices/lab_pin.sym} 800 670 1 0 {name=l28 lab=0}
