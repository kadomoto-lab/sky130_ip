v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vin value="PWL(0 0 50u 3.3)" savecurrent=false}
C {sky130_ana_ip/ana_bgr/ana_bgr.sym} 400 0 0 0 {name=X1}
C {sky130_ana_ip/ana_ibias_bmr/ana_ibias_bmr.sym} 800 0 0 0 {name=X2}
C {devices/res.sym} 1200 0 0 0 {name=Rn0 value=50k m=1}
C {devices/res.sym} 0 320 0 0 {name=Rn1 value=50k m=1}
C {devices/res.sym} 400 320 0 0 {name=Rp1 value=50k m=1}
C {sky130_ana_ip/ana_ldo/ana_ldo.sym} 800 320 0 0 {name=X4}
C {devices/capa.sym} 1200 320 0 0 {name=CL value=1n m=1}
C {devices/res.sym} 0 640 0 0 {name=RL value=1.8k m=1}
C {sky130_ana_ip/ana_por/ana_por.sym} 400 640 0 0 {name=X3}
C {devices/capa.sym} 800 640 0 0 {name=CR value=100f m=1}
C {devices/code_shown.sym} 0 1280 0 0 {name=sim only_toplevel=false value=".tran 20n 400u"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=vin}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -60 3 0 {name=l3 lab=vout}
C {devices/lab_pin.sym} 400 60 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 460 0 0 1 {name=l5 lab=vref}
C {devices/lab_pin.sym} 800 -90 3 0 {name=l6 lab=vout}
C {devices/lab_pin.sym} 800 90 1 0 {name=l7 lab=0}
C {devices/lab_pin.sym} 880 -50 0 1 {name=l8 lab=vbn}
C {devices/lab_pin.sym} 880 -30 0 1 {name=l9 lab=vbp}
C {devices/lab_pin.sym} 880 -10 0 1 {name=l10 lab=n0}
C {devices/lab_pin.sym} 880 10 0 1 {name=l11 lab=n1}
C {devices/lab_pin.sym} 880 30 0 1 {name=l12 lab=ibias}
C {devices/lab_pin.sym} 880 50 0 1 {name=l13 lab=p1}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l14 lab=vout}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l15 lab=n0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l16 lab=vout}
C {devices/lab_pin.sym} 0 350 1 0 {name=l17 lab=n1}
C {devices/lab_pin.sym} 400 290 3 0 {name=l18 lab=p1}
C {devices/lab_pin.sym} 400 350 1 0 {name=l19 lab=0}
C {devices/lab_pin.sym} 800 260 3 0 {name=l20 lab=vin}
C {devices/lab_pin.sym} 800 380 1 0 {name=l21 lab=0}
C {devices/lab_pin.sym} 730 310 0 0 {name=l22 lab=vref}
C {devices/lab_pin.sym} 730 330 0 0 {name=l23 lab=ibias}
C {devices/lab_pin.sym} 870 310 0 1 {name=l24 lab=vout}
C {devices/lab_pin.sym} 870 330 0 1 {name=l25 lab=vout}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l26 lab=vout}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l27 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l28 lab=vout}
C {devices/lab_pin.sym} 0 670 1 0 {name=l29 lab=0}
C {devices/lab_pin.sym} 400 580 3 0 {name=l30 lab=vout}
C {devices/lab_pin.sym} 400 700 1 0 {name=l31 lab=0}
C {devices/lab_pin.sym} 470 640 0 1 {name=l32 lab=rst_n}
C {devices/lab_pin.sym} 800 610 3 0 {name=l33 lab=rst_n}
C {devices/lab_pin.sym} 800 670 1 0 {name=l34 lab=0}
