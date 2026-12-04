v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vrp value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vin value=0.9 savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vsmp value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 320 0 0 {name=Vd7 value=1.8 savecurrent=false}
C {devices/bsource.sym} 800 320 0 0 {name=Btop VAR=V FUNC=v(VIN)+1m}
C {devices/vsource.sym} 0 640 0 0 {name=Vm value=0 savecurrent=false}
C {sky130_ana_ip/ana_cdac8/ana_cdac8.sym} 400 640 0 0 {name=xdac}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value="* sample-switch Ron = 1 mV / i(Vm) at VIN = 0 .. 1.8 V (step 0.1 V)
.dc Vin 0 1.8 0.05
.meas dc i0 FIND i(Vm) AT=0
.meas dc i1 FIND i(Vm) AT=0.1
.meas dc i2 FIND i(Vm) AT=0.2
.meas dc i3 FIND i(Vm) AT=0.3
.meas dc i4 FIND i(Vm) AT=0.4
.meas dc i5 FIND i(Vm) AT=0.5
.meas dc i6 FIND i(Vm) AT=0.6
.meas dc i7 FIND i(Vm) AT=0.7
.meas dc i8 FIND i(Vm) AT=0.8
.meas dc i9 FIND i(Vm) AT=0.9
.meas dc i10 FIND i(Vm) AT=1
.meas dc i11 FIND i(Vm) AT=1.1
.meas dc i12 FIND i(Vm) AT=1.2
.meas dc i13 FIND i(Vm) AT=1.3
.meas dc i14 FIND i(Vm) AT=1.4
.meas dc i15 FIND i(Vm) AT=1.5
.meas dc i16 FIND i(Vm) AT=1.6
.meas dc i17 FIND i(Vm) AT=1.7
.meas dc i18 FIND i(Vm) AT=1.8
.meas dc r0 param='1m/i0'
.meas dc r1 param='1m/i1'
.meas dc r2 param='1m/i2'
.meas dc r3 param='1m/i3'
.meas dc r4 param='1m/i4'
.meas dc r5 param='1m/i5'
.meas dc r6 param='1m/i6'
.meas dc r7 param='1m/i7'
.meas dc r8 param='1m/i8'
.meas dc r9 param='1m/i9'
.meas dc r10 param='1m/i10'
.meas dc r11 param='1m/i11'
.meas dc r12 param='1m/i12'
.meas dc r13 param='1m/i13'
.meas dc r14 param='1m/i14'
.meas dc r15 param='1m/i15'
.meas dc r16 param='1m/i16'
.meas dc r17 param='1m/i17'
.meas dc r18 param='1m/i18'"}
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
C {devices/lab_pin.sym} 800 290 3 0 {name=l11 lab=TOPX}
C {devices/lab_pin.sym} 800 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l13 lab=TOPX}
C {devices/lab_pin.sym} 0 670 1 0 {name=l14 lab=TOP}
C {devices/lab_pin.sym} 390 510 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 410 510 3 0 {name=l16 lab=VREFP}
C {devices/lab_pin.sym} 330 550 3 0 {name=l17 lab=VIN}
C {devices/lab_pin.sym} 330 570 0 0 {name=l18 lab=SAMPLE}
C {devices/lab_pin.sym} 330 590 0 0 {name=l19 lab=0}
C {devices/lab_pin.sym} 330 610 0 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 330 630 0 0 {name=l21 lab=0}
C {devices/lab_pin.sym} 330 650 0 0 {name=l22 lab=0}
C {devices/lab_pin.sym} 330 670 0 0 {name=l23 lab=0}
C {devices/lab_pin.sym} 330 690 0 0 {name=l24 lab=0}
C {devices/lab_pin.sym} 330 710 0 0 {name=l25 lab=0}
C {devices/lab_pin.sym} 330 730 1 0 {name=l26 lab=D7}
C {devices/lab_pin.sym} 470 640 0 1 {name=l27 lab=TOP}
C {devices/lab_pin.sym} 390 770 1 0 {name=l28 lab=0}
C {devices/lab_pin.sym} 410 770 1 0 {name=l29 lab=0}
