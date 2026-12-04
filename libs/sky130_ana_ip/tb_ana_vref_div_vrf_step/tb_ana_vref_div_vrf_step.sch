v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vref value="PWL(0 1 5e-06 1 5.01e-06 1.2 2.5e-05 1.2 2.501e-05 1.21)" savecurrent=false}
C {sky130_ana_ip/ana_vref_div/ana_vref_div.sym} 800 0 0 0 {name=xa}
C {devices/capa.sym} 1200 0 0 0 {name=CAa value=10p m=1}
C {devices/capa.sym} 0 320 0 0 {name=CBa value=10p m=1}
C {devices/capa.sym} 400 320 0 0 {name=CCa value=10p m=1}
C {sky130_ana_ip/ana_vref_div/ana_vref_div.sym} 800 320 0 0 {name=xb}
C {devices/capa.sym} 1200 320 0 0 {name=CAb value=0.2p m=1}
C {devices/capa.sym} 0 640 0 0 {name=CBb value=0.2p m=1}
C {devices/capa.sym} 400 640 0 0 {name=CCb value=0.2p m=1}
C {devices/code_shown.sym} 0 1280 0 0 {name=sim
only_toplevel=false
value=".tran 2n 45u
.meas tran tmxA MAX v(xa.top) FROM=5u TO=25u
.meas tran tfinA FIND v(xa.top) AT=24.9u
.meas tran smxA MAX v(xa.top) FROM=25u TO=45u
.meas tran sfinA FIND v(xa.top) AT=44.9u
.meas tran smnA MIN v(xa.top) FROM=25.02u TO=45u
.meas tran bmxA MAX v(BA) FROM=5u TO=25u
.meas tran bfinA FIND v(BA) AT=24.9u
.meas tran tmxB MAX v(xb.top) FROM=5u TO=25u
.meas tran tfinB FIND v(xb.top) AT=24.9u
.meas tran smxB MAX v(xb.top) FROM=25u TO=45u
.meas tran sfinB FIND v(xb.top) AT=44.9u
.meas tran smnB MIN v(xb.top) FROM=25.02u TO=45u
.meas tran bmxB MAX v(BB) FROM=5u TO=25u
.meas tran bfinB FIND v(BB) AT=24.9u"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VREF}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -60 3 0 {name=l5 lab=VDD}
C {devices/lab_pin.sym} 800 60 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 730 0 0 0 {name=l7 lab=VREF}
C {devices/lab_pin.sym} 870 -20 0 1 {name=l8 lab=AA}
C {devices/lab_pin.sym} 870 0 0 1 {name=l9 lab=BA}
C {devices/lab_pin.sym} 870 20 0 1 {name=l10 lab=CA}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l11 lab=AA}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l13 lab=BA}
C {devices/lab_pin.sym} 0 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l15 lab=CA}
C {devices/lab_pin.sym} 400 350 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 800 260 3 0 {name=l17 lab=VDD}
C {devices/lab_pin.sym} 800 380 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 730 320 0 0 {name=l19 lab=VREF}
C {devices/lab_pin.sym} 870 300 0 1 {name=l20 lab=AB}
C {devices/lab_pin.sym} 870 320 0 1 {name=l21 lab=BB}
C {devices/lab_pin.sym} 870 340 0 1 {name=l22 lab=CB}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l23 lab=AB}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l24 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l25 lab=BB}
C {devices/lab_pin.sym} 0 670 1 0 {name=l26 lab=0}
C {devices/lab_pin.sym} 400 610 3 0 {name=l27 lab=CB}
C {devices/lab_pin.sym} 400 670 1 0 {name=l28 lab=0}
