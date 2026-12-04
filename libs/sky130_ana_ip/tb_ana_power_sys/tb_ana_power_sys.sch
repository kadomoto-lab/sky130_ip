v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vin value="PWL(0 0 50u 0 70u 3.3)" savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd18 value="PWL(0 0 20u 1.8)" savecurrent=false}
C {sky130_ana_ip/ana_bgr/ana_bgr.sym} 800 0 0 0 {name=X1}
C {sky130_ana_ip/ana_ibias_bmr/ana_ibias_bmr.sym} 1200 0 0 0 {name=X2}
C {devices/res.sym} 0 320 0 0 {name=Rn0 value=50k m=1}
C {devices/res.sym} 400 320 0 0 {name=Rn1 value=50k m=1}
C {devices/res.sym} 800 320 0 0 {name=Rp1 value=50k m=1}
C {sky130_ana_ip/ana_ldo/ana_ldo.sym} 1200 320 0 0 {name=X4}
C {devices/capa.sym} 0 640 0 0 {name=CL value=1n m=1}
C {devices/res.sym} 400 640 0 0 {name=RL value=1.8k m=1}
C {sky130_ana_ip/ana_por/ana_por.sym} 800 640 0 0 {name=X3}
C {devices/capa.sym} 1200 640 0 0 {name=CR value=100f m=1}
C {devices/code_shown.sym} 0 1280 0 0 {name=sim only_toplevel=false value=".tran 20n 400u"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=vin}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=vdd18}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -60 3 0 {name=l5 lab=vdd18}
C {devices/lab_pin.sym} 800 60 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 860 0 0 1 {name=l7 lab=vref}
C {devices/lab_pin.sym} 1200 -90 3 0 {name=l8 lab=vdd18}
C {devices/lab_pin.sym} 1200 90 1 0 {name=l9 lab=0}
C {devices/lab_pin.sym} 1280 -50 0 1 {name=l10 lab=vbn}
C {devices/lab_pin.sym} 1280 -30 0 1 {name=l11 lab=vbp}
C {devices/lab_pin.sym} 1280 -10 0 1 {name=l12 lab=n0}
C {devices/lab_pin.sym} 1280 10 0 1 {name=l13 lab=n1}
C {devices/lab_pin.sym} 1280 30 0 1 {name=l14 lab=ibias}
C {devices/lab_pin.sym} 1280 50 0 1 {name=l15 lab=p1}
C {devices/lab_pin.sym} 0 290 3 0 {name=l16 lab=vdd18}
C {devices/lab_pin.sym} 0 350 1 0 {name=l17 lab=n0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l18 lab=vdd18}
C {devices/lab_pin.sym} 400 350 1 0 {name=l19 lab=n1}
C {devices/lab_pin.sym} 800 290 3 0 {name=l20 lab=p1}
C {devices/lab_pin.sym} 800 350 1 0 {name=l21 lab=0}
C {devices/lab_pin.sym} 1200 260 3 0 {name=l22 lab=vin}
C {devices/lab_pin.sym} 1200 380 1 0 {name=l23 lab=0}
C {devices/lab_pin.sym} 1130 310 0 0 {name=l24 lab=vref}
C {devices/lab_pin.sym} 1130 330 0 0 {name=l25 lab=ibias}
C {devices/lab_pin.sym} 1270 310 0 1 {name=l26 lab=vout}
C {devices/lab_pin.sym} 1270 330 0 1 {name=l27 lab=vout}
C {devices/lab_pin.sym} 0 610 3 0 {name=l28 lab=vout}
C {devices/lab_pin.sym} 0 670 1 0 {name=l29 lab=0}
C {devices/lab_pin.sym} 400 610 3 0 {name=l30 lab=vout}
C {devices/lab_pin.sym} 400 670 1 0 {name=l31 lab=0}
C {devices/lab_pin.sym} 800 580 3 0 {name=l32 lab=vout}
C {devices/lab_pin.sym} 800 700 1 0 {name=l33 lab=0}
C {devices/lab_pin.sym} 870 640 0 1 {name=l34 lab=rst_n}
C {devices/lab_pin.sym} 1200 610 3 0 {name=l35 lab=rst_n}
C {devices/lab_pin.sym} 1200 670 1 0 {name=l36 lab=0}
