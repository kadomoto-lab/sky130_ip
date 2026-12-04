v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/isource.sym} 400 0 0 0 {name=Ib value=4.3u}
C {sky130_fd_pr/nfet_01v8.sym} 800 0 0 0 {name=MB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/vsource.sym} 1200 0 0 0 {name=Vnl value=0.6 savecurrent=false}
C {devices/vsource.sym} 1600 0 0 0 {name=Vpl value="PWL(0 0.55 0.5u 0.55 20.5u 0.65 40.5u 0.55)" savecurrent=false}
C {devices/capa.sym} 0 320 0 0 {name=Col value=10f m=1}
C {sky130_ana_ip/ana_rosc_cmp/ana_rosc_cmp.sym} 400 320 0 0 {name=Xl}
C {devices/vsource.sym} 800 320 0 0 {name=Vnm value=0.72 savecurrent=false}
C {devices/vsource.sym} 1200 320 0 0 {name=Vpm value="PWL(0 0.67 0.5u 0.67 20.5u 0.77 40.5u 0.67)" savecurrent=false}
C {devices/capa.sym} 1600 320 0 0 {name=Com value=10f m=1}
C {sky130_ana_ip/ana_rosc_cmp/ana_rosc_cmp.sym} 0 640 0 0 {name=Xm}
C {devices/vsource.sym} 400 640 0 0 {name=Vnh value=1.08 savecurrent=false}
C {devices/vsource.sym} 800 640 0 0 {name=Vph value="PWL(0 1.03 0.5u 1.03 20.5u 1.13 40.5u 1.03)" savecurrent=false}
C {devices/capa.sym} 1200 640 0 0 {name=Coh value=10f m=1}
C {sky130_ana_ip/ana_rosc_cmp/ana_rosc_cmp.sym} 1600 640 0 0 {name=Xh}
C {devices/vsource.sym} 0 960 0 0 {name=Vnu value=1.2 savecurrent=false}
C {devices/vsource.sym} 400 960 0 0 {name=Vpu value="PWL(0 1.15 0.5u 1.15 20.5u 1.25 40.5u 1.15)" savecurrent=false}
C {devices/capa.sym} 800 960 0 0 {name=Cou value=10f m=1}
C {sky130_ana_ip/ana_rosc_cmp/ana_rosc_cmp.sym} 1200 960 0 0 {name=Xu}
C {devices/code_shown.sym} 0 1600 0 0 {name=sim
only_toplevel=false
value=".tran 20n 41u
.meas tran tul WHEN v(ol)=0.9 RISE=1
.meas tran tdl WHEN v(ol)=0.9 FALL=1 TD=20.5u
.meas tran tum WHEN v(om)=0.9 RISE=1
.meas tran tdm WHEN v(om)=0.9 FALL=1 TD=20.5u
.meas tran tuh WHEN v(oh)=0.9 RISE=1
.meas tran tdh WHEN v(oh)=0.9 FALL=1 TD=20.5u
.meas tran tuu WHEN v(ou)=0.9 RISE=1
.meas tran tdu WHEN v(ou)=0.9 FALL=1 TD=20.5u"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=vdd}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=vdd}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=ib}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l5 lab=ib}
C {devices/lab_pin.sym} 780 0 0 0 {name=l6 lab=ib}
C {devices/lab_pin.sym} 820 30 1 0 {name=l7 lab=0}
C {devices/lab_pin.sym} 820 0 0 1 {name=l8 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l9 lab=nl}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 1600 -30 3 0 {name=l11 lab=pl}
C {devices/lab_pin.sym} 1600 30 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l13 lab=ol}
C {devices/lab_pin.sym} 0 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 400 250 3 0 {name=l15 lab=vdd}
C {devices/lab_pin.sym} 400 390 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 340 290 0 0 {name=l17 lab=pl}
C {devices/lab_pin.sym} 340 310 0 0 {name=l18 lab=nl}
C {devices/lab_pin.sym} 340 330 0 0 {name=l19 lab=ib}
C {devices/lab_pin.sym} 340 350 0 0 {name=l20 lab=vdd}
C {devices/lab_pin.sym} 460 320 0 1 {name=l21 lab=ol}
C {devices/lab_pin.sym} 800 290 3 0 {name=l22 lab=nm}
C {devices/lab_pin.sym} 800 350 1 0 {name=l23 lab=0}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l24 lab=pm}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l25 lab=0}
C {devices/lab_pin.sym} 1600 290 3 0 {name=l26 lab=om}
C {devices/lab_pin.sym} 1600 350 1 0 {name=l27 lab=0}
C {devices/lab_pin.sym} 0 570 3 0 {name=l28 lab=vdd}
C {devices/lab_pin.sym} 0 710 1 0 {name=l29 lab=0}
C {devices/lab_pin.sym} -60 610 0 0 {name=l30 lab=pm}
C {devices/lab_pin.sym} -60 630 0 0 {name=l31 lab=nm}
C {devices/lab_pin.sym} -60 650 0 0 {name=l32 lab=ib}
C {devices/lab_pin.sym} -60 670 0 0 {name=l33 lab=vdd}
C {devices/lab_pin.sym} 60 640 0 1 {name=l34 lab=om}
C {devices/lab_pin.sym} 400 610 3 0 {name=l35 lab=nh}
C {devices/lab_pin.sym} 400 670 1 0 {name=l36 lab=0}
C {devices/lab_pin.sym} 800 610 3 0 {name=l37 lab=ph}
C {devices/lab_pin.sym} 800 670 1 0 {name=l38 lab=0}
C {devices/lab_pin.sym} 1200 610 3 0 {name=l39 lab=oh}
C {devices/lab_pin.sym} 1200 670 1 0 {name=l40 lab=0}
C {devices/lab_pin.sym} 1600 570 3 0 {name=l41 lab=vdd}
C {devices/lab_pin.sym} 1600 710 1 0 {name=l42 lab=0}
C {devices/lab_pin.sym} 1540 610 0 0 {name=l43 lab=ph}
C {devices/lab_pin.sym} 1540 630 0 0 {name=l44 lab=nh}
C {devices/lab_pin.sym} 1540 650 0 0 {name=l45 lab=ib}
C {devices/lab_pin.sym} 1540 670 0 0 {name=l46 lab=vdd}
C {devices/lab_pin.sym} 1660 640 0 1 {name=l47 lab=oh}
C {devices/lab_pin.sym} 0 930 3 0 {name=l48 lab=nu}
C {devices/lab_pin.sym} 0 990 1 0 {name=l49 lab=0}
C {devices/lab_pin.sym} 400 930 3 0 {name=l50 lab=pu}
C {devices/lab_pin.sym} 400 990 1 0 {name=l51 lab=0}
C {devices/lab_pin.sym} 800 930 3 0 {name=l52 lab=ou}
C {devices/lab_pin.sym} 800 990 1 0 {name=l53 lab=0}
C {devices/lab_pin.sym} 1200 890 3 0 {name=l54 lab=vdd}
C {devices/lab_pin.sym} 1200 1030 1 0 {name=l55 lab=0}
C {devices/lab_pin.sym} 1140 930 0 0 {name=l56 lab=pu}
C {devices/lab_pin.sym} 1140 950 0 0 {name=l57 lab=nu}
C {devices/lab_pin.sym} 1140 970 0 0 {name=l58 lab=ib}
C {devices/lab_pin.sym} 1140 990 0 0 {name=l59 lab=vdd}
C {devices/lab_pin.sym} 1260 960 0 1 {name=l60 lab=ou}
