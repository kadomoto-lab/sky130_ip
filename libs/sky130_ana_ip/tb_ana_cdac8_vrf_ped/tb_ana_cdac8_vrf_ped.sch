v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vrp value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vin value="PWL(0n 0.1 100n 0.1 101n 0.2 200n 0.2 201n 0.3 300n 0.3 301n 0.4 400n 0.4 401n 0.5 500n 0.5 501n 0.6 600n 0.6 601n 0.7 700n 0.7 701n 0.8 800n 0.8 801n 0.9 900n 0.9 901n 1 1000n 1 1001n 1.1 1100n 1.1 1101n 1.2 1200n 1.2 1201n 1.3 1300n 1.3 1301n 1.4 1400n 1.4 1401n 1.5 1500n 1.5 1501n 1.6 1600n 1.6 1601n 1.7 1700n 1.7)" savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vsmp value="PULSE(1.8 0 39.9n 0.1n 0.1n 59.8n 100n)" savecurrent=false}
C {devices/vsource.sym} 400 320 0 0 {name=Vd7 value=1.8 savecurrent=false}
C {devices/capa.sym} 800 320 0 0 {name=Ccmp value=10f m=1}
C {sky130_ana_ip/ana_cdac8/ana_cdac8.sym} 0 640 0 0 {name=xdac}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value="* VIN per 100 ns slot: 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1, 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7
.tran 20p 1700n
.save v(VIN) v(TOP) v(SAMPLE)
.meas tran vt0 FIND v(TOP) AT=90n
.meas tran vi0 FIND v(VIN) AT=90n
.meas tran ped0 param='vt0-vi0'
.meas tran vt1 FIND v(TOP) AT=190n
.meas tran vi1 FIND v(VIN) AT=190n
.meas tran ped1 param='vt1-vi1'
.meas tran vt2 FIND v(TOP) AT=290n
.meas tran vi2 FIND v(VIN) AT=290n
.meas tran ped2 param='vt2-vi2'
.meas tran vt3 FIND v(TOP) AT=390n
.meas tran vi3 FIND v(VIN) AT=390n
.meas tran ped3 param='vt3-vi3'
.meas tran vt4 FIND v(TOP) AT=490n
.meas tran vi4 FIND v(VIN) AT=490n
.meas tran ped4 param='vt4-vi4'
.meas tran vt5 FIND v(TOP) AT=590n
.meas tran vi5 FIND v(VIN) AT=590n
.meas tran ped5 param='vt5-vi5'
.meas tran vt6 FIND v(TOP) AT=690n
.meas tran vi6 FIND v(VIN) AT=690n
.meas tran ped6 param='vt6-vi6'
.meas tran vt7 FIND v(TOP) AT=790n
.meas tran vi7 FIND v(VIN) AT=790n
.meas tran ped7 param='vt7-vi7'
.meas tran vt8 FIND v(TOP) AT=890n
.meas tran vi8 FIND v(VIN) AT=890n
.meas tran ped8 param='vt8-vi8'
.meas tran vt9 FIND v(TOP) AT=990n
.meas tran vi9 FIND v(VIN) AT=990n
.meas tran ped9 param='vt9-vi9'
.meas tran vt10 FIND v(TOP) AT=1090n
.meas tran vi10 FIND v(VIN) AT=1090n
.meas tran ped10 param='vt10-vi10'
.meas tran vt11 FIND v(TOP) AT=1190n
.meas tran vi11 FIND v(VIN) AT=1190n
.meas tran ped11 param='vt11-vi11'
.meas tran vt12 FIND v(TOP) AT=1290n
.meas tran vi12 FIND v(VIN) AT=1290n
.meas tran ped12 param='vt12-vi12'
.meas tran vt13 FIND v(TOP) AT=1390n
.meas tran vi13 FIND v(VIN) AT=1390n
.meas tran ped13 param='vt13-vi13'
.meas tran vt14 FIND v(TOP) AT=1490n
.meas tran vi14 FIND v(VIN) AT=1490n
.meas tran ped14 param='vt14-vi14'
.meas tran vt15 FIND v(TOP) AT=1590n
.meas tran vi15 FIND v(VIN) AT=1590n
.meas tran ped15 param='vt15-vi15'
.meas tran vt16 FIND v(TOP) AT=1690n
.meas tran vi16 FIND v(VIN) AT=1690n
.meas tran ped16 param='vt16-vi16'"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VREFP}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VIN}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=SAMPLE}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=D7}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l11 lab=TOP}
C {devices/lab_pin.sym} 800 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} -10 510 3 0 {name=l13 lab=VDD}
C {devices/lab_pin.sym} 10 510 3 0 {name=l14 lab=VREFP}
C {devices/lab_pin.sym} -70 550 3 0 {name=l15 lab=VIN}
C {devices/lab_pin.sym} -70 570 0 0 {name=l16 lab=SAMPLE}
C {devices/lab_pin.sym} -70 590 0 0 {name=l17 lab=0}
C {devices/lab_pin.sym} -70 610 0 0 {name=l18 lab=0}
C {devices/lab_pin.sym} -70 630 0 0 {name=l19 lab=0}
C {devices/lab_pin.sym} -70 650 0 0 {name=l20 lab=0}
C {devices/lab_pin.sym} -70 670 0 0 {name=l21 lab=0}
C {devices/lab_pin.sym} -70 690 0 0 {name=l22 lab=0}
C {devices/lab_pin.sym} -70 710 0 0 {name=l23 lab=0}
C {devices/lab_pin.sym} -70 730 1 0 {name=l24 lab=D7}
C {devices/lab_pin.sym} 70 640 0 1 {name=l25 lab=TOP}
C {devices/lab_pin.sym} -10 770 1 0 {name=l26 lab=0}
C {devices/lab_pin.sym} 10 770 1 0 {name=l27 lab=0}
