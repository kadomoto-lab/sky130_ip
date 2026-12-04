v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vrp value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vin value="PWL(0n 0 100n 0 100.1n 0.1 200n 0.1 200.1n 0.2 300n 0.2 300.1n 0.3 400n 0.3 400.1n 0.4 500n 0.4 500.1n 0.5 600n 0.5 600.1n 0.6 700n 0.6 700.1n 0.7 800n 0.7 800.1n 0.8 900n 0.8 900.1n 0.9 1000n 0.9 1000.1n 1 1100n 1 1100.1n 1.1 1200n 1.1 1200.1n 1.2 1300n 1.2 1300.1n 1.3 1400n 1.3 1400.1n 1.4 1500n 1.4 1500.1n 1.5 1600n 1.5 1600.1n 1.6 1700n 1.6 1700.1n 1.7 1800n 1.7 1800.1n 1.8 1900n 1.8)" savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vs value="PULSE(0 1.8 60n 0.1n 0.1n 39.8n 100n)" savecurrent=false}
C {devices/bsource.sym} 400 320 0 0 {name=Btop VAR=V FUNC=v(VIN)+1m}
C {devices/vsource.sym} 800 320 0 0 {name=Vm value=0 savecurrent=false}
C {sky130_ana_ip/ana_cdac8/ana_cdac8.sym} 0 640 0 0 {name=x1}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value="* VIN per 100 ns slot: 0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1, 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7, 1.8
* gear: with trap integration the current of the source-driven 5 pF rings step by step
.option method=gear
.tran 50p 1900n
.save v(VIN) v(TOP) i(Vm) v(SAMPLE)
.meas tran i0 FIND i(Vm) AT=95n
.meas tran i1 FIND i(Vm) AT=195n
.meas tran i2 FIND i(Vm) AT=295n
.meas tran i3 FIND i(Vm) AT=395n
.meas tran i4 FIND i(Vm) AT=495n
.meas tran i5 FIND i(Vm) AT=595n
.meas tran i6 FIND i(Vm) AT=695n
.meas tran i7 FIND i(Vm) AT=795n
.meas tran i8 FIND i(Vm) AT=895n
.meas tran i9 FIND i(Vm) AT=995n
.meas tran i10 FIND i(Vm) AT=1095n
.meas tran i11 FIND i(Vm) AT=1195n
.meas tran i12 FIND i(Vm) AT=1295n
.meas tran i13 FIND i(Vm) AT=1395n
.meas tran i14 FIND i(Vm) AT=1495n
.meas tran i15 FIND i(Vm) AT=1595n
.meas tran i16 FIND i(Vm) AT=1695n
.meas tran i17 FIND i(Vm) AT=1795n
.meas tran i18 FIND i(Vm) AT=1895n
.meas tran r0 param='1m/i0'
.meas tran r1 param='1m/i1'
.meas tran r2 param='1m/i2'
.meas tran r3 param='1m/i3'
.meas tran r4 param='1m/i4'
.meas tran r5 param='1m/i5'
.meas tran r6 param='1m/i6'
.meas tran r7 param='1m/i7'
.meas tran r8 param='1m/i8'
.meas tran r9 param='1m/i9'
.meas tran r10 param='1m/i10'
.meas tran r11 param='1m/i11'
.meas tran r12 param='1m/i12'
.meas tran r13 param='1m/i13'
.meas tran r14 param='1m/i14'
.meas tran r15 param='1m/i15'
.meas tran r16 param='1m/i16'
.meas tran r17 param='1m/i17'
.meas tran r18 param='1m/i18'"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VREFP}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VIN}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l7 lab=SAMPLE}
C {devices/lab_pin.sym} 0 350 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l9 lab=TOPX}
C {devices/lab_pin.sym} 400 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l11 lab=TOPX}
C {devices/lab_pin.sym} 800 350 1 0 {name=l12 lab=TOP}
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
C {devices/lab_pin.sym} -70 730 1 0 {name=l24 lab=VDD}
C {devices/lab_pin.sym} 70 640 0 1 {name=l25 lab=TOP}
C {devices/lab_pin.sym} -10 770 1 0 {name=l26 lab=0}
C {devices/lab_pin.sym} 10 770 1 0 {name=l27 lab=0}
