v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/isource.sym} 400 0 0 0 {name=Ib value=4.3u}
C {sky130_fd_pr/nfet_01v8.sym} 800 0 0 0 {name=MB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/vsource.sym} 1200 0 0 0 {name=Vnr value=1.08 savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vpr value="PWL(0 0.98 0.5u 0.98 6.7094e-07 1.18)" savecurrent=false}
C {devices/capa.sym} 400 320 0 0 {name=Cor value=10f m=1}
C {sky130_ana_ip/ana_rosc_cmp/ana_rosc_cmp.sym} 800 320 0 0 {name=Xr}
C {devices/vsource.sym} 1200 320 0 0 {name=Vnf value=0.72 savecurrent=false}
C {devices/vsource.sym} 0 640 0 0 {name=Vpf value="PWL(0 0.82 0.5u 0.82 6.7094e-07 0.62)" savecurrent=false}
C {devices/capa.sym} 400 640 0 0 {name=Cof value=10f m=1}
C {sky130_ana_ip/ana_rosc_cmp/ana_rosc_cmp.sym} 800 640 0 0 {name=Xf}
C {devices/code_shown.sym} 0 1280 0 0 {name=sim
only_toplevel=false
value=".tran 10p 1.2u
.meas tran tdr TRIG v(pr) VAL=1.08 RISE=1 TARG v(or) VAL=0.9 RISE=1
.meas tran tdf TRIG v(pf) VAL=0.72 FALL=1 TARG v(of) VAL=0.9 FALL=1"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=ib}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l5 lab=ib}
C {devices/lab_pin.sym} 780 0 0 0 {name=l6 lab=ib}
C {devices/lab_pin.sym} 820 30 1 0 {name=l7 lab=0}
C {devices/lab_pin.sym} 820 0 0 1 {name=l8 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l9 lab=nr}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l11 lab=pr}
C {devices/lab_pin.sym} 0 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l13 lab=or}
C {devices/lab_pin.sym} 400 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 800 250 3 0 {name=l15 lab=vdd}
C {devices/lab_pin.sym} 800 390 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 740 290 0 0 {name=l17 lab=pr}
C {devices/lab_pin.sym} 740 310 0 0 {name=l18 lab=nr}
C {devices/lab_pin.sym} 740 330 0 0 {name=l19 lab=ib}
C {devices/lab_pin.sym} 740 350 0 0 {name=l20 lab=vdd}
C {devices/lab_pin.sym} 860 320 0 1 {name=l21 lab=or}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l22 lab=nf}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l23 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l24 lab=pf}
C {devices/lab_pin.sym} 0 670 1 0 {name=l25 lab=0}
C {devices/lab_pin.sym} 400 610 3 0 {name=l26 lab=of}
C {devices/lab_pin.sym} 400 670 1 0 {name=l27 lab=0}
C {devices/lab_pin.sym} 800 570 3 0 {name=l28 lab=vdd}
C {devices/lab_pin.sym} 800 710 1 0 {name=l29 lab=0}
C {devices/lab_pin.sym} 740 610 0 0 {name=l30 lab=pf}
C {devices/lab_pin.sym} 740 630 0 0 {name=l31 lab=nf}
C {devices/lab_pin.sym} 740 650 0 0 {name=l32 lab=ib}
C {devices/lab_pin.sym} 740 670 0 0 {name=l33 lab=vdd}
C {devices/lab_pin.sym} 860 640 0 1 {name=l34 lab=of}
