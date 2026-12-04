v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vup value="PWL(0 0 3e-07 0 3.0005e-07 1.8 3.0205e-07 1.8 3.021e-07 0 5e-07 0 5.0005e-07 1.8 5.0055e-07 1.8 5.006e-07 0 6e-07 0 6.0005e-07 1.8 6.0055e-07 1.8 6.006e-07 0 7e-07 0 7.0005e-07 1.8 7.0055e-07 1.8 7.006e-07 0 8e-07 0 8.0005e-07 1.8 8.0055e-07 1.8 8.006e-07 0 9e-07 0 9.0005e-07 1.8 9.0055e-07 1.8 9.006e-07 0 1e-06 0 1.00005e-06 1.8 1.00055e-06 1.8 1.0006e-06 0 1.1e-06 0 1.10005e-06 1.8 1.10055e-06 1.8 1.1006e-06 0 1.2e-06 0 1.20005e-06 1.8 1.20055e-06 1.8 1.2006e-06 0 1.3e-06 0 1.30005e-06 1.8 1.30055e-06 1.8 1.3006e-06 0 1.4e-06 0 1.40005e-06 1.8 1.40055e-06 1.8 1.4006e-06 0)" savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vdn value="PWL(0 0 4e-07 0 4.0005e-07 1.8 4.0205e-07 1.8 4.021e-07 0 5e-07 0 5.0005e-07 1.8 5.0055e-07 1.8 5.006e-07 0 6e-07 0 6.0005e-07 1.8 6.0055e-07 1.8 6.006e-07 0 7e-07 0 7.0005e-07 1.8 7.0055e-07 1.8 7.006e-07 0 8e-07 0 8.0005e-07 1.8 8.0055e-07 1.8 8.006e-07 0 9e-07 0 9.0005e-07 1.8 9.0055e-07 1.8 9.006e-07 0 1e-06 0 1.00005e-06 1.8 1.00055e-06 1.8 1.0006e-06 0 1.1e-06 0 1.10005e-06 1.8 1.10055e-06 1.8 1.1006e-06 0 1.2e-06 0 1.20005e-06 1.8 1.20055e-06 1.8 1.2006e-06 0 1.3e-06 0 1.30005e-06 1.8 1.30055e-06 1.8 1.3006e-06 0 1.4e-06 0 1.40005e-06 1.8 1.40055e-06 1.8 1.4006e-06 0)" savecurrent=false}
C {devices/isource.sym} 1200 0 0 0 {name=Ib0 value=10u}
C {devices/capa.sym} 1600 0 0 0 {name=C0 value=10p m=1}
C {sky130_ana_ip/ana_cp/ana_cp.sym} 0 320 0 0 {name=x0}
C {devices/isource.sym} 400 320 0 0 {name=Ib1 value=10u}
C {devices/capa.sym} 800 320 0 0 {name=C1 value=10p m=1}
C {sky130_ana_ip/ana_cp/ana_cp.sym} 1200 320 0 0 {name=x1}
C {devices/isource.sym} 1600 320 0 0 {name=Ib2 value=10u}
C {devices/capa.sym} 0 640 0 0 {name=C2 value=10p m=1}
C {sky130_ana_ip/ana_cp/ana_cp.sym} 400 640 0 0 {name=x2}
C {devices/isource.sym} 800 640 0 0 {name=Ib3 value=10u}
C {devices/capa.sym} 1200 640 0 0 {name=C3 value=10p m=1}
C {sky130_ana_ip/ana_cp/ana_cp.sym} 1600 640 0 0 {name=x3}
C {devices/isource.sym} 0 960 0 0 {name=Ib4 value=10u}
C {devices/capa.sym} 400 960 0 0 {name=C4 value=10p m=1}
C {sky130_ana_ip/ana_cp/ana_cp.sym} 800 960 0 0 {name=x4}
C {devices/code_shown.sym} 0 1600 0 0 {name=s1
only_toplevel=false
value=".tran 20p 1.5u
.ic v(O0)=0.2 v(O1)=0.5 v(O2)=0.9 v(O3)=1.3 v(O4)=1.6"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=UP}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=DN}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=IB0}
C {devices/lab_pin.sym} 1600 -30 3 0 {name=l9 lab=O0}
C {devices/lab_pin.sym} 1600 30 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 0 260 3 0 {name=l11 lab=VDD}
C {devices/lab_pin.sym} -70 300 0 0 {name=l12 lab=UP}
C {devices/lab_pin.sym} -70 320 0 0 {name=l13 lab=DN}
C {devices/lab_pin.sym} -70 340 0 0 {name=l14 lab=IB0}
C {devices/lab_pin.sym} 70 320 0 1 {name=l15 lab=O0}
C {devices/lab_pin.sym} 0 380 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l17 lab=VDD}
C {devices/lab_pin.sym} 400 350 1 0 {name=l18 lab=IB1}
C {devices/lab_pin.sym} 800 290 3 0 {name=l19 lab=O1}
C {devices/lab_pin.sym} 800 350 1 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 1200 260 3 0 {name=l21 lab=VDD}
C {devices/lab_pin.sym} 1130 300 0 0 {name=l22 lab=UP}
C {devices/lab_pin.sym} 1130 320 0 0 {name=l23 lab=DN}
C {devices/lab_pin.sym} 1130 340 0 0 {name=l24 lab=IB1}
C {devices/lab_pin.sym} 1270 320 0 1 {name=l25 lab=O1}
C {devices/lab_pin.sym} 1200 380 1 0 {name=l26 lab=0}
C {devices/lab_pin.sym} 1600 290 3 0 {name=l27 lab=VDD}
C {devices/lab_pin.sym} 1600 350 1 0 {name=l28 lab=IB2}
C {devices/lab_pin.sym} 0 610 3 0 {name=l29 lab=O2}
C {devices/lab_pin.sym} 0 670 1 0 {name=l30 lab=0}
C {devices/lab_pin.sym} 400 580 3 0 {name=l31 lab=VDD}
C {devices/lab_pin.sym} 330 620 0 0 {name=l32 lab=UP}
C {devices/lab_pin.sym} 330 640 0 0 {name=l33 lab=DN}
C {devices/lab_pin.sym} 330 660 0 0 {name=l34 lab=IB2}
C {devices/lab_pin.sym} 470 640 0 1 {name=l35 lab=O2}
C {devices/lab_pin.sym} 400 700 1 0 {name=l36 lab=0}
C {devices/lab_pin.sym} 800 610 3 0 {name=l37 lab=VDD}
C {devices/lab_pin.sym} 800 670 1 0 {name=l38 lab=IB3}
C {devices/lab_pin.sym} 1200 610 3 0 {name=l39 lab=O3}
C {devices/lab_pin.sym} 1200 670 1 0 {name=l40 lab=0}
C {devices/lab_pin.sym} 1600 580 3 0 {name=l41 lab=VDD}
C {devices/lab_pin.sym} 1530 620 0 0 {name=l42 lab=UP}
C {devices/lab_pin.sym} 1530 640 0 0 {name=l43 lab=DN}
C {devices/lab_pin.sym} 1530 660 0 0 {name=l44 lab=IB3}
C {devices/lab_pin.sym} 1670 640 0 1 {name=l45 lab=O3}
C {devices/lab_pin.sym} 1600 700 1 0 {name=l46 lab=0}
C {devices/lab_pin.sym} 0 930 3 0 {name=l47 lab=VDD}
C {devices/lab_pin.sym} 0 990 1 0 {name=l48 lab=IB4}
C {devices/lab_pin.sym} 400 930 3 0 {name=l49 lab=O4}
C {devices/lab_pin.sym} 400 990 1 0 {name=l50 lab=0}
C {devices/lab_pin.sym} 800 900 3 0 {name=l51 lab=VDD}
C {devices/lab_pin.sym} 730 940 0 0 {name=l52 lab=UP}
C {devices/lab_pin.sym} 730 960 0 0 {name=l53 lab=DN}
C {devices/lab_pin.sym} 730 980 0 0 {name=l54 lab=IB4}
C {devices/lab_pin.sym} 870 960 0 1 {name=l55 lab=O4}
C {devices/lab_pin.sym} 800 1020 1 0 {name=l56 lab=0}
