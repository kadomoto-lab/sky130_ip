v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=VnH value=1.08 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=VpH value="PWL(0 1.03 5e-07 1.03 2.05e-05 1.13 4.05e-05 1.03)" savecurrent=false}
C {devices/isource.sym} 1200 0 0 0 {name=IbH value=4.3u}
C {sky130_fd_pr/nfet_01v8.sym} 0 320 0 0 {name=MBH nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/capa.sym} 400 320 0 0 {name=COH value=10f m=1}
C {sky130_ana_ip/ana_rosc_cmp/ana_rosc_cmp.sym} 800 320 0 0 {name=xH}
C {devices/bsource.sym} 1200 320 0 0 {name=BdH VAR=V FUNC=v(PH)-v(NH)}
C {devices/vsource.sym} 0 640 0 0 {name=VnL value=0.72 savecurrent=false}
C {devices/vsource.sym} 400 640 0 0 {name=VpL value="PWL(0 0.67 5e-07 0.67 2.05e-05 0.77 4.05e-05 0.67)" savecurrent=false}
C {devices/isource.sym} 800 640 0 0 {name=IbL value=4.3u}
C {sky130_fd_pr/nfet_01v8.sym} 1200 640 0 0 {name=MBL nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/capa.sym} 0 960 0 0 {name=COL value=10f m=1}
C {sky130_ana_ip/ana_rosc_cmp/ana_rosc_cmp.sym} 400 960 0 0 {name=xL}
C {devices/bsource.sym} 800 960 0 0 {name=BdL VAR=V FUNC=v(PL)-v(NL)}
C {devices/code_shown.sym} 0 1600 0 0 {name=sim
only_toplevel=false
value=".tran 20n 41u
.meas tran vuH FIND v(DH) WHEN v(OH)=0.9 RISE=1
.meas tran vdH FIND v(DH) WHEN v(OH)=0.9 FALL=1 TD=20.5u
.meas tran vuL FIND v(DL) WHEN v(OL)=0.9 RISE=1
.meas tran vdL FIND v(DL) WHEN v(OL)=0.9 FALL=1 TD=20.5u"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=NH}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=PH}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=IBH}
C {devices/lab_pin.sym} 20 290 3 0 {name=l9 lab=IBH}
C {devices/lab_pin.sym} -20 320 0 0 {name=l10 lab=IBH}
C {devices/lab_pin.sym} 20 350 1 0 {name=l11 lab=0}
C {devices/lab_pin.sym} 20 320 0 1 {name=l12 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l13 lab=OH}
C {devices/lab_pin.sym} 400 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 800 250 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 800 390 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 740 290 0 0 {name=l17 lab=PH}
C {devices/lab_pin.sym} 740 310 0 0 {name=l18 lab=NH}
C {devices/lab_pin.sym} 740 330 0 0 {name=l19 lab=IBH}
C {devices/lab_pin.sym} 740 350 0 0 {name=l20 lab=VDD}
C {devices/lab_pin.sym} 860 320 0 1 {name=l21 lab=OH}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l22 lab=DH}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l23 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l24 lab=NL}
C {devices/lab_pin.sym} 0 670 1 0 {name=l25 lab=0}
C {devices/lab_pin.sym} 400 610 3 0 {name=l26 lab=PL}
C {devices/lab_pin.sym} 400 670 1 0 {name=l27 lab=0}
C {devices/lab_pin.sym} 800 610 3 0 {name=l28 lab=VDD}
C {devices/lab_pin.sym} 800 670 1 0 {name=l29 lab=IBL}
C {devices/lab_pin.sym} 1220 610 3 0 {name=l30 lab=IBL}
C {devices/lab_pin.sym} 1180 640 0 0 {name=l31 lab=IBL}
C {devices/lab_pin.sym} 1220 670 1 0 {name=l32 lab=0}
C {devices/lab_pin.sym} 1220 640 0 1 {name=l33 lab=0}
C {devices/lab_pin.sym} 0 930 3 0 {name=l34 lab=OL}
C {devices/lab_pin.sym} 0 990 1 0 {name=l35 lab=0}
C {devices/lab_pin.sym} 400 890 3 0 {name=l36 lab=VDD}
C {devices/lab_pin.sym} 400 1030 1 0 {name=l37 lab=0}
C {devices/lab_pin.sym} 340 930 0 0 {name=l38 lab=PL}
C {devices/lab_pin.sym} 340 950 0 0 {name=l39 lab=NL}
C {devices/lab_pin.sym} 340 970 0 0 {name=l40 lab=IBL}
C {devices/lab_pin.sym} 340 990 0 0 {name=l41 lab=VDD}
C {devices/lab_pin.sym} 460 960 0 1 {name=l42 lab=OL}
C {devices/lab_pin.sym} 800 930 3 0 {name=l43 lab=DL}
C {devices/lab_pin.sym} 800 990 1 0 {name=l44 lab=0}
