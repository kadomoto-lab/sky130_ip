v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=VnR value=1.08 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=VpR value="PWL(0 0.98 5e-07 0.98 6.7094e-07 1.18)" savecurrent=false}
C {devices/vsource.sym} 1200 0 0 0 {name=VnF value=0.72 savecurrent=false}
C {devices/vsource.sym} 1600 0 0 0 {name=VpF value="PWL(0 0.82 5e-07 0.82 6.7094e-07 0.62)" savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=VpS value="PWL(0 1.03 5e-07 1.03 5.001e-07 1.09)" savecurrent=false}
C {devices/isource.sym} 400 320 0 0 {name=IbR value=4.3u}
C {sky130_fd_pr/nfet_01v8.sym} 800 320 0 0 {name=MBR nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/capa.sym} 1200 320 0 0 {name=COR value=10f m=1}
C {sky130_ana_ip/ana_rosc_cmp/ana_rosc_cmp.sym} 1600 320 0 0 {name=xR}
C {devices/isource.sym} 0 640 0 0 {name=IbF value=4.3u}
C {sky130_fd_pr/nfet_01v8.sym} 400 640 0 0 {name=MBF nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/capa.sym} 800 640 0 0 {name=COF value=10f m=1}
C {sky130_ana_ip/ana_rosc_cmp/ana_rosc_cmp.sym} 1200 640 0 0 {name=xF}
C {devices/isource.sym} 1600 640 0 0 {name=IbS value=4.3u}
C {sky130_fd_pr/nfet_01v8.sym} 0 960 0 0 {name=MBS nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/capa.sym} 400 960 0 0 {name=COS value=10f m=1}
C {sky130_ana_ip/ana_rosc_cmp/ana_rosc_cmp.sym} 800 960 0 0 {name=xS}
C {devices/code_shown.sym} 0 1600 0 0 {name=sim
only_toplevel=false
value=".tran 10p 1.2u
.meas tran tdr TRIG v(PR) VAL=1.08 RISE=1 TARG v(OR) VAL=0.9 RISE=1
.meas tran tdf TRIG v(PF) VAL=0.72 FALL=1 TARG v(OF) VAL=0.9 FALL=1
.meas tran tds TRIG v(PS) VAL=1.08 RISE=1 TARG v(OS) VAL=0.9 RISE=1"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=NR}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=PR}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=NF}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 1600 -30 3 0 {name=l9 lab=PF}
C {devices/lab_pin.sym} 1600 30 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l11 lab=PS}
C {devices/lab_pin.sym} 0 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l13 lab=VDD}
C {devices/lab_pin.sym} 400 350 1 0 {name=l14 lab=IBR}
C {devices/lab_pin.sym} 820 290 3 0 {name=l15 lab=IBR}
C {devices/lab_pin.sym} 780 320 0 0 {name=l16 lab=IBR}
C {devices/lab_pin.sym} 820 350 1 0 {name=l17 lab=0}
C {devices/lab_pin.sym} 820 320 0 1 {name=l18 lab=0}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l19 lab=OR}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 1600 250 3 0 {name=l21 lab=VDD}
C {devices/lab_pin.sym} 1600 390 1 0 {name=l22 lab=0}
C {devices/lab_pin.sym} 1540 290 0 0 {name=l23 lab=PR}
C {devices/lab_pin.sym} 1540 310 0 0 {name=l24 lab=NR}
C {devices/lab_pin.sym} 1540 330 0 0 {name=l25 lab=IBR}
C {devices/lab_pin.sym} 1540 350 0 0 {name=l26 lab=VDD}
C {devices/lab_pin.sym} 1660 320 0 1 {name=l27 lab=OR}
C {devices/lab_pin.sym} 0 610 3 0 {name=l28 lab=VDD}
C {devices/lab_pin.sym} 0 670 1 0 {name=l29 lab=IBF}
C {devices/lab_pin.sym} 420 610 3 0 {name=l30 lab=IBF}
C {devices/lab_pin.sym} 380 640 0 0 {name=l31 lab=IBF}
C {devices/lab_pin.sym} 420 670 1 0 {name=l32 lab=0}
C {devices/lab_pin.sym} 420 640 0 1 {name=l33 lab=0}
C {devices/lab_pin.sym} 800 610 3 0 {name=l34 lab=OF}
C {devices/lab_pin.sym} 800 670 1 0 {name=l35 lab=0}
C {devices/lab_pin.sym} 1200 570 3 0 {name=l36 lab=VDD}
C {devices/lab_pin.sym} 1200 710 1 0 {name=l37 lab=0}
C {devices/lab_pin.sym} 1140 610 0 0 {name=l38 lab=PF}
C {devices/lab_pin.sym} 1140 630 0 0 {name=l39 lab=NF}
C {devices/lab_pin.sym} 1140 650 0 0 {name=l40 lab=IBF}
C {devices/lab_pin.sym} 1140 670 0 0 {name=l41 lab=VDD}
C {devices/lab_pin.sym} 1260 640 0 1 {name=l42 lab=OF}
C {devices/lab_pin.sym} 1600 610 3 0 {name=l43 lab=VDD}
C {devices/lab_pin.sym} 1600 670 1 0 {name=l44 lab=IBS}
C {devices/lab_pin.sym} 20 930 3 0 {name=l45 lab=IBS}
C {devices/lab_pin.sym} -20 960 0 0 {name=l46 lab=IBS}
C {devices/lab_pin.sym} 20 990 1 0 {name=l47 lab=0}
C {devices/lab_pin.sym} 20 960 0 1 {name=l48 lab=0}
C {devices/lab_pin.sym} 400 930 3 0 {name=l49 lab=OS}
C {devices/lab_pin.sym} 400 990 1 0 {name=l50 lab=0}
C {devices/lab_pin.sym} 800 890 3 0 {name=l51 lab=VDD}
C {devices/lab_pin.sym} 800 1030 1 0 {name=l52 lab=0}
C {devices/lab_pin.sym} 740 930 0 0 {name=l53 lab=PS}
C {devices/lab_pin.sym} 740 950 0 0 {name=l54 lab=NR}
C {devices/lab_pin.sym} 740 970 0 0 {name=l55 lab=IBS}
C {devices/lab_pin.sym} 740 990 0 0 {name=l56 lab=VDD}
C {devices/lab_pin.sym} 860 960 0 1 {name=l57 lab=OS}
