v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vrp value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vhi value="PWL(0 0 1u 0 1.0001u 1.8 3u 1.8 3.0001u 0)" savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vlo value="PWL(0 1.8 1u 1.8 1.0001u 0 3u 0 3.0001u 1.8)" savecurrent=false}
C {devices/capa.sym} 400 320 0 0 {name=CL value=100f m=1}
C {sky130_ana_ip/ana_dac_r2r8/ana_dac_r2r8.sym} 800 320 0 0 {name=x1}
C {devices/code_shown.sym} 0 960 0 0 {name=s1
only_toplevel=false
value=".tran 0.1n 5u
.save v(OUT) v(DH) v(DL)
.meas tran v7f FIND v(OUT) AT=0.99u
.meas tran v80 FIND v(OUT) AT=2.99u
.meas tran vmaxu MAX v(OUT) FROM=1u TO=1.2u
.meas tran vminu MIN v(OUT) FROM=1u TO=1.2u
.meas tran vmaxd MAX v(OUT) FROM=3u TO=3.2u
.meas tran vmind MIN v(OUT) FROM=3u TO=3.2u"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VREFP}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=DH}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=DL}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=OUT}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 790 210 3 0 {name=l11 lab=VDD}
C {devices/lab_pin.sym} 810 210 3 0 {name=l12 lab=VREFP}
C {devices/lab_pin.sym} 740 250 3 0 {name=l13 lab=DL}
C {devices/lab_pin.sym} 740 270 0 0 {name=l14 lab=DL}
C {devices/lab_pin.sym} 740 290 0 0 {name=l15 lab=DL}
C {devices/lab_pin.sym} 740 310 0 0 {name=l16 lab=DL}
C {devices/lab_pin.sym} 740 330 0 0 {name=l17 lab=DL}
C {devices/lab_pin.sym} 740 350 0 0 {name=l18 lab=DL}
C {devices/lab_pin.sym} 740 370 0 0 {name=l19 lab=DL}
C {devices/lab_pin.sym} 740 390 1 0 {name=l20 lab=DH}
C {devices/lab_pin.sym} 860 320 0 1 {name=l21 lab=OUT}
C {devices/lab_pin.sym} 790 430 1 0 {name=l22 lab=0}
C {devices/lab_pin.sym} 810 430 1 0 {name=l23 lab=0}
