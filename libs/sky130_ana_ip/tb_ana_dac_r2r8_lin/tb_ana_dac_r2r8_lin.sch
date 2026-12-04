v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vrp value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vd0 value="PULSE(0 1.8 1e-06 1n 1n 9.99e-07 2e-06)" savecurrent=false}
C {devices/vsource.sym} 1200 0 0 0 {name=Vd1 value="PULSE(0 1.8 2e-06 1n 1n 1.999e-06 4e-06)" savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vd2 value="PULSE(0 1.8 4e-06 1n 1n 3.999e-06 8e-06)" savecurrent=false}
C {devices/vsource.sym} 400 320 0 0 {name=Vd3 value="PULSE(0 1.8 8e-06 1n 1n 7.999e-06 1.6e-05)" savecurrent=false}
C {devices/vsource.sym} 800 320 0 0 {name=Vd4 value="PULSE(0 1.8 1.6e-05 1n 1n 1.5999e-05 3.2e-05)" savecurrent=false}
C {devices/vsource.sym} 1200 320 0 0 {name=Vd5 value="PULSE(0 1.8 3.2e-05 1n 1n 3.1999e-05 6.4e-05)" savecurrent=false}
C {devices/vsource.sym} 0 640 0 0 {name=Vd6 value="PULSE(0 1.8 6.4e-05 1n 1n 6.3999e-05 0.000128)" savecurrent=false}
C {devices/vsource.sym} 400 640 0 0 {name=Vd7 value="PULSE(0 1.8 0.000128 1n 1n 0.000127999 0.000256)" savecurrent=false}
C {sky130_ana_ip/ana_dac_r2r8/ana_dac_r2r8.sym} 800 640 0 0 {name=x1}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value="* sample v(OUT) at n*1u + 0.9u (n = 0..255) and compute INL / DNL offline
.tran 10n 256u
.save v(OUT) v(D0) v(D7)"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VREFP}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=D0}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=D1}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l9 lab=D2}
C {devices/lab_pin.sym} 0 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l11 lab=D3}
C {devices/lab_pin.sym} 400 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l13 lab=D4}
C {devices/lab_pin.sym} 800 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l15 lab=D5}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l17 lab=D6}
C {devices/lab_pin.sym} 0 670 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 400 610 3 0 {name=l19 lab=D7}
C {devices/lab_pin.sym} 400 670 1 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 790 530 3 0 {name=l21 lab=VDD}
C {devices/lab_pin.sym} 810 530 3 0 {name=l22 lab=VREFP}
C {devices/lab_pin.sym} 740 570 3 0 {name=l23 lab=D0}
C {devices/lab_pin.sym} 740 590 0 0 {name=l24 lab=D1}
C {devices/lab_pin.sym} 740 610 0 0 {name=l25 lab=D2}
C {devices/lab_pin.sym} 740 630 0 0 {name=l26 lab=D3}
C {devices/lab_pin.sym} 740 650 0 0 {name=l27 lab=D4}
C {devices/lab_pin.sym} 740 670 0 0 {name=l28 lab=D5}
C {devices/lab_pin.sym} 740 690 0 0 {name=l29 lab=D6}
C {devices/lab_pin.sym} 740 710 1 0 {name=l30 lab=D7}
C {devices/lab_pin.sym} 860 640 0 1 {name=l31 lab=OUT}
C {devices/lab_pin.sym} 790 750 1 0 {name=l32 lab=0}
C {devices/lab_pin.sym} 810 750 1 0 {name=l33 lab=0}
