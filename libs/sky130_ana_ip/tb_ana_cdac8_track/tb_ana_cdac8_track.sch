v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vrp value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vin value="PWL(0n 0.9 80n 0.9 80.1n 1.15 180n 1.15 180.1n 0.1 280n 0.1 280.1n 1.7 380n 1.7 380.1n 0 480n 0 480.1n 1.8 580n 1.8 580.1n 0.9 680n 0.9 680.1n 1.15 780n 1.15 780.1n 1.25 880n 1.25 880.1n 1.05 980n 1.05 980.1n 0.5 1080n 0.5 1080.1n 1.4 1180n 1.4 1180.1n 0.3 1280n 0.3 1280.1n 1 1380n 1 1380.1n 1.2 1480n 1.2)" savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vs value="PULSE(0 1.8 0.1n 0.1n 0.1n 39.8n 100n)" savecurrent=false}
C {devices/capa.sym} 400 320 0 0 {name=Ccmp value=10f m=1}
C {sky130_ana_ip/ana_cdac8/ana_cdac8.sym} 800 320 0 0 {name=x1}
C {devices/code_shown.sym} 0 960 0 0 {name=s1
only_toplevel=false
value="* slots of 100 ns: sample 0..40 ns, hold 40..100 ns; VIN per slot: 0.9, 1.15, 0.1, 1.7, 0, 1.8, 0.9, 1.15, 1.25, 1.05, 0.5, 1.4, 0.3, 1, 1.2
* et<i>: tracking error at the end of sample phase i; pd<i>: hold pedestal 35 ns after SAMPLE falls
.tran 20p 1500n
.save v(TOP) v(VIN) v(SAMPLE)
.meas tran et1t FIND v(TOP) AT=139.9n
.meas tran et1i FIND v(VIN) AT=139.9n
.meas tran et1 param='et1t-et1i'
.meas tran pd1t FIND v(TOP) AT=175n
.meas tran pd1i FIND v(VIN) AT=175n
.meas tran pd1 param='pd1t-pd1i'
.meas tran et2t FIND v(TOP) AT=239.9n
.meas tran et2i FIND v(VIN) AT=239.9n
.meas tran et2 param='et2t-et2i'
.meas tran pd2t FIND v(TOP) AT=275n
.meas tran pd2i FIND v(VIN) AT=275n
.meas tran pd2 param='pd2t-pd2i'
.meas tran et3t FIND v(TOP) AT=339.9n
.meas tran et3i FIND v(VIN) AT=339.9n
.meas tran et3 param='et3t-et3i'
.meas tran pd3t FIND v(TOP) AT=375n
.meas tran pd3i FIND v(VIN) AT=375n
.meas tran pd3 param='pd3t-pd3i'
.meas tran et4t FIND v(TOP) AT=439.9n
.meas tran et4i FIND v(VIN) AT=439.9n
.meas tran et4 param='et4t-et4i'
.meas tran pd4t FIND v(TOP) AT=475n
.meas tran pd4i FIND v(VIN) AT=475n
.meas tran pd4 param='pd4t-pd4i'
.meas tran et5t FIND v(TOP) AT=539.9n
.meas tran et5i FIND v(VIN) AT=539.9n
.meas tran et5 param='et5t-et5i'
.meas tran pd5t FIND v(TOP) AT=575n
.meas tran pd5i FIND v(VIN) AT=575n
.meas tran pd5 param='pd5t-pd5i'
.meas tran et6t FIND v(TOP) AT=639.9n
.meas tran et6i FIND v(VIN) AT=639.9n
.meas tran et6 param='et6t-et6i'
.meas tran pd6t FIND v(TOP) AT=675n
.meas tran pd6i FIND v(VIN) AT=675n
.meas tran pd6 param='pd6t-pd6i'
.meas tran et7t FIND v(TOP) AT=739.9n
.meas tran et7i FIND v(VIN) AT=739.9n
.meas tran et7 param='et7t-et7i'
.meas tran pd7t FIND v(TOP) AT=775n
.meas tran pd7i FIND v(VIN) AT=775n
.meas tran pd7 param='pd7t-pd7i'
.meas tran et8t FIND v(TOP) AT=839.9n
.meas tran et8i FIND v(VIN) AT=839.9n
.meas tran et8 param='et8t-et8i'
.meas tran pd8t FIND v(TOP) AT=875n
.meas tran pd8i FIND v(VIN) AT=875n
.meas tran pd8 param='pd8t-pd8i'
.meas tran et9t FIND v(TOP) AT=939.9n
.meas tran et9i FIND v(VIN) AT=939.9n
.meas tran et9 param='et9t-et9i'
.meas tran pd9t FIND v(TOP) AT=975n
.meas tran pd9i FIND v(VIN) AT=975n
.meas tran pd9 param='pd9t-pd9i'
.meas tran et10t FIND v(TOP) AT=1039.9n
.meas tran et10i FIND v(VIN) AT=1039.9n
.meas tran et10 param='et10t-et10i'
.meas tran pd10t FIND v(TOP) AT=1075n
.meas tran pd10i FIND v(VIN) AT=1075n
.meas tran pd10 param='pd10t-pd10i'
.meas tran et11t FIND v(TOP) AT=1139.9n
.meas tran et11i FIND v(VIN) AT=1139.9n
.meas tran et11 param='et11t-et11i'
.meas tran pd11t FIND v(TOP) AT=1175n
.meas tran pd11i FIND v(VIN) AT=1175n
.meas tran pd11 param='pd11t-pd11i'
.meas tran et12t FIND v(TOP) AT=1239.9n
.meas tran et12i FIND v(VIN) AT=1239.9n
.meas tran et12 param='et12t-et12i'
.meas tran pd12t FIND v(TOP) AT=1275n
.meas tran pd12i FIND v(VIN) AT=1275n
.meas tran pd12 param='pd12t-pd12i'
.meas tran et13t FIND v(TOP) AT=1339.9n
.meas tran et13i FIND v(VIN) AT=1339.9n
.meas tran et13 param='et13t-et13i'
.meas tran pd13t FIND v(TOP) AT=1375n
.meas tran pd13i FIND v(VIN) AT=1375n
.meas tran pd13 param='pd13t-pd13i'
.meas tran et14t FIND v(TOP) AT=1439.9n
.meas tran et14i FIND v(VIN) AT=1439.9n
.meas tran et14 param='et14t-et14i'
.meas tran pd14t FIND v(TOP) AT=1475n
.meas tran pd14i FIND v(VIN) AT=1475n
.meas tran pd14 param='pd14t-pd14i'"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VREFP}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VIN}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=SAMPLE}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=TOP}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 790 190 3 0 {name=l11 lab=VDD}
C {devices/lab_pin.sym} 810 190 3 0 {name=l12 lab=VREFP}
C {devices/lab_pin.sym} 730 230 3 0 {name=l13 lab=VIN}
C {devices/lab_pin.sym} 730 250 0 0 {name=l14 lab=SAMPLE}
C {devices/lab_pin.sym} 730 270 0 0 {name=l15 lab=0}
C {devices/lab_pin.sym} 730 290 0 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 730 310 0 0 {name=l17 lab=0}
C {devices/lab_pin.sym} 730 330 0 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 730 350 0 0 {name=l19 lab=0}
C {devices/lab_pin.sym} 730 370 0 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 730 390 0 0 {name=l21 lab=0}
C {devices/lab_pin.sym} 730 410 1 0 {name=l22 lab=VDD}
C {devices/lab_pin.sym} 870 320 0 1 {name=l23 lab=TOP}
C {devices/lab_pin.sym} 790 450 1 0 {name=l24 lab=0}
C {devices/lab_pin.sym} 810 450 1 0 {name=l25 lab=0}
