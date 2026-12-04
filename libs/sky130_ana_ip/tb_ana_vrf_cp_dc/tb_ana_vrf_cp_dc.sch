v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vout value=0.9 savecurrent=false}
C {devices/isource.sym} 800 0 0 0 {name=Ibu value=10u}
C {devices/vsource.sym} 1200 0 0 0 {name=Vou value=0 savecurrent=false}
C {sky130_ana_ip/ana_cp/ana_cp.sym} 0 320 0 0 {name=xu}
C {devices/isource.sym} 400 320 0 0 {name=Ibd value=10u}
C {devices/vsource.sym} 800 320 0 0 {name=Vod value=0 savecurrent=false}
C {sky130_ana_ip/ana_cp/ana_cp.sym} 1200 320 0 0 {name=xd}
C {devices/isource.sym} 0 640 0 0 {name=Ibb value=10u}
C {devices/vsource.sym} 400 640 0 0 {name=Vob value=0 savecurrent=false}
C {sky130_ana_ip/ana_cp/ana_cp.sym} 800 640 0 0 {name=xb}
C {devices/isource.sym} 1200 640 0 0 {name=Ibo value=10u}
C {devices/vsource.sym} 0 960 0 0 {name=Voo value=0 savecurrent=false}
C {sky130_ana_ip/ana_cp/ana_cp.sym} 400 960 0 0 {name=xo}
C {devices/code_shown.sym} 0 1600 0 0 {name=s1 only_toplevel=false value=".dc Vout 0 1.8 0.01"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=OUTV}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VDD}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=IBu}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=Ou}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=OUTV}
C {devices/lab_pin.sym} 0 260 3 0 {name=l9 lab=VDD}
C {devices/lab_pin.sym} -70 300 0 0 {name=l10 lab=VDD}
C {devices/lab_pin.sym} -70 320 0 0 {name=l11 lab=0}
C {devices/lab_pin.sym} -70 340 0 0 {name=l12 lab=IBu}
C {devices/lab_pin.sym} 70 320 0 1 {name=l13 lab=Ou}
C {devices/lab_pin.sym} 0 380 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 400 350 1 0 {name=l16 lab=IBd}
C {devices/lab_pin.sym} 800 290 3 0 {name=l17 lab=Od}
C {devices/lab_pin.sym} 800 350 1 0 {name=l18 lab=OUTV}
C {devices/lab_pin.sym} 1200 260 3 0 {name=l19 lab=VDD}
C {devices/lab_pin.sym} 1130 300 0 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 1130 320 0 0 {name=l21 lab=VDD}
C {devices/lab_pin.sym} 1130 340 0 0 {name=l22 lab=IBd}
C {devices/lab_pin.sym} 1270 320 0 1 {name=l23 lab=Od}
C {devices/lab_pin.sym} 1200 380 1 0 {name=l24 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l25 lab=VDD}
C {devices/lab_pin.sym} 0 670 1 0 {name=l26 lab=IBb}
C {devices/lab_pin.sym} 400 610 3 0 {name=l27 lab=Ob}
C {devices/lab_pin.sym} 400 670 1 0 {name=l28 lab=OUTV}
C {devices/lab_pin.sym} 800 580 3 0 {name=l29 lab=VDD}
C {devices/lab_pin.sym} 730 620 0 0 {name=l30 lab=VDD}
C {devices/lab_pin.sym} 730 640 0 0 {name=l31 lab=VDD}
C {devices/lab_pin.sym} 730 660 0 0 {name=l32 lab=IBb}
C {devices/lab_pin.sym} 870 640 0 1 {name=l33 lab=Ob}
C {devices/lab_pin.sym} 800 700 1 0 {name=l34 lab=0}
C {devices/lab_pin.sym} 1200 610 3 0 {name=l35 lab=VDD}
C {devices/lab_pin.sym} 1200 670 1 0 {name=l36 lab=IBo}
C {devices/lab_pin.sym} 0 930 3 0 {name=l37 lab=Oo}
C {devices/lab_pin.sym} 0 990 1 0 {name=l38 lab=OUTV}
C {devices/lab_pin.sym} 400 900 3 0 {name=l39 lab=VDD}
C {devices/lab_pin.sym} 330 940 0 0 {name=l40 lab=0}
C {devices/lab_pin.sym} 330 960 0 0 {name=l41 lab=0}
C {devices/lab_pin.sym} 330 980 0 0 {name=l42 lab=IBo}
C {devices/lab_pin.sym} 470 960 0 1 {name=l43 lab=Oo}
C {devices/lab_pin.sym} 400 1020 1 0 {name=l44 lab=0}
