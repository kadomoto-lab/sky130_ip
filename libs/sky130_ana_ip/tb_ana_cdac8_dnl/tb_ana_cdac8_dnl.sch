v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vrp value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vin value=0.9 savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vs value="PWL(0 0 5n 0 5.1n 1.8 20n 1.8 20.1n 0)" savecurrent=false}
C {devices/vsource.sym} 400 320 0 0 {name=Vd7 value="PWL(0 1.8 50n 1.8 50.1n 0 100n 0 100.1n 1.8 150n 1.8 150.1n 0 200n 0 200.1n 1.8)" savecurrent=false}
C {devices/vsource.sym} 800 320 0 0 {name=Vdl value="PWL(0 0 50n 0 50.1n 1.8 100n 1.8 100.1n 0 200n 0 200.1n 1.8)" savecurrent=false}
C {devices/capa.sym} 0 640 0 0 {name=Ccmp value=10f m=1}
C {sky130_ana_ip/ana_cdac8/ana_cdac8.sym} 400 640 0 0 {name=x1}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value=".tran 20p 250n
.save v(TOP) v(DH) v(DL)
.meas tran v7f FIND v(TOP) AT=99n
.meas tran v80 FIND v(TOP) AT=149n
.meas tran v00 FIND v(TOP) AT=199n
.meas tran vff FIND v(TOP) AT=249n
.meas tran lsbavg param='(v00-vff)/255'
.meas tran dnlmc param='(v7f-v80)/lsbavg-1'"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VREFP}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VIN}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=SAMPLE}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=DH}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l11 lab=DL}
C {devices/lab_pin.sym} 800 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l13 lab=TOP}
C {devices/lab_pin.sym} 0 670 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 390 510 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 410 510 3 0 {name=l16 lab=VREFP}
C {devices/lab_pin.sym} 330 550 3 0 {name=l17 lab=VIN}
C {devices/lab_pin.sym} 330 570 0 0 {name=l18 lab=SAMPLE}
C {devices/lab_pin.sym} 330 590 0 0 {name=l19 lab=DL}
C {devices/lab_pin.sym} 330 610 0 0 {name=l20 lab=DL}
C {devices/lab_pin.sym} 330 630 0 0 {name=l21 lab=DL}
C {devices/lab_pin.sym} 330 650 0 0 {name=l22 lab=DL}
C {devices/lab_pin.sym} 330 670 0 0 {name=l23 lab=DL}
C {devices/lab_pin.sym} 330 690 0 0 {name=l24 lab=DL}
C {devices/lab_pin.sym} 330 710 0 0 {name=l25 lab=DL}
C {devices/lab_pin.sym} 330 730 1 0 {name=l26 lab=DH}
C {devices/lab_pin.sym} 470 640 0 1 {name=l27 lab=TOP}
C {devices/lab_pin.sym} 390 770 1 0 {name=l28 lab=0}
C {devices/lab_pin.sym} 410 770 1 0 {name=l29 lab=0}
