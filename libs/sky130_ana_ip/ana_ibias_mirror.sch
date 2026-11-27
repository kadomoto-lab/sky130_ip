v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VSS}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=IREF}
C {devices/opin.sym} -160 90 0 0 {name=p4 lab=IOUT_N0}
C {devices/opin.sym} -160 120 0 0 {name=p5 lab=IOUT_N1}
C {devices/opin.sym} -160 150 0 0 {name=p6 lab=IOUT_P0}
C {devices/opin.sym} -160 180 0 0 {name=p7 lab=IOUT_P1}
C {sky130_fd_pr/nfet_01v8.sym} 0 0 0 0 {name=MN0 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=2 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 0 0 0 {name=MNC0 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.5 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 0 0 0 {name=MN1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=2 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 0 0 0 {name=MNC1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.5 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 0 0 0 {name=MN2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=2 spiceprefix=X W=8 L=2 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 320 0 0 {name=MNC2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=2 spiceprefix=X W=8 L=0.5 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 320 0 0 {name=MN3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=2 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 320 0 0 {name=MNC3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.5 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 1200 320 0 0 {name=MP0 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=24 L=3 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 1600 320 0 0 {name=MPC0 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=16 L=1.5 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 0 640 0 0 {name=MP1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=24 L=3 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 400 640 0 0 {name=MPC1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=16 L=1.5 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 800 640 0 0 {name=MP2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=2 spiceprefix=X W=24 L=3 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 1200 640 0 0 {name=MPC2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=2 spiceprefix=X W=16 L=1.5 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 1600 640 0 0 {name=MP4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=12.0 L=3 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 0 960 0 0 {name=MPC4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8.0 L=1.5 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 960 0 0 {name=MNB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.35 L=4 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 960 0 0 {name=MN5 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4.0 L=2 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 960 0 0 {name=MNC5 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4.0 L=0.5 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 1600 960 0 0 {name=MPB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.5 L=3 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/lab_pin.sym} 20 -30 3 0 {name=l1 lab=xn0}
C {devices/lab_pin.sym} -20 0 0 0 {name=l2 lab=IREF}
C {devices/lab_pin.sym} 20 30 1 0 {name=l3 lab=VSS}
C {devices/lab_pin.sym} 20 0 0 1 {name=l4 lab=VSS}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l5 lab=IREF}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=vcn}
C {devices/lab_pin.sym} 420 30 1 0 {name=l7 lab=xn0}
C {devices/lab_pin.sym} 420 0 0 1 {name=l8 lab=VSS}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l9 lab=xn1}
C {devices/lab_pin.sym} 780 0 0 0 {name=l10 lab=IREF}
C {devices/lab_pin.sym} 820 30 1 0 {name=l11 lab=VSS}
C {devices/lab_pin.sym} 820 0 0 1 {name=l12 lab=VSS}
C {devices/lab_pin.sym} 1220 -30 3 0 {name=l13 lab=IOUT_N0}
C {devices/lab_pin.sym} 1180 0 0 0 {name=l14 lab=vcn}
C {devices/lab_pin.sym} 1220 30 1 0 {name=l15 lab=xn1}
C {devices/lab_pin.sym} 1220 0 0 1 {name=l16 lab=VSS}
C {devices/lab_pin.sym} 1620 -30 3 0 {name=l17 lab=xn2}
C {devices/lab_pin.sym} 1580 0 0 0 {name=l18 lab=IREF}
C {devices/lab_pin.sym} 1620 30 1 0 {name=l19 lab=VSS}
C {devices/lab_pin.sym} 1620 0 0 1 {name=l20 lab=VSS}
C {devices/lab_pin.sym} 20 290 3 0 {name=l21 lab=IOUT_N1}
C {devices/lab_pin.sym} -20 320 0 0 {name=l22 lab=vcn}
C {devices/lab_pin.sym} 20 350 1 0 {name=l23 lab=xn2}
C {devices/lab_pin.sym} 20 320 0 1 {name=l24 lab=VSS}
C {devices/lab_pin.sym} 420 290 3 0 {name=l25 lab=xn3}
C {devices/lab_pin.sym} 380 320 0 0 {name=l26 lab=IREF}
C {devices/lab_pin.sym} 420 350 1 0 {name=l27 lab=VSS}
C {devices/lab_pin.sym} 420 320 0 1 {name=l28 lab=VSS}
C {devices/lab_pin.sym} 820 290 3 0 {name=l29 lab=vbp}
C {devices/lab_pin.sym} 780 320 0 0 {name=l30 lab=vcn}
C {devices/lab_pin.sym} 820 350 1 0 {name=l31 lab=xn3}
C {devices/lab_pin.sym} 820 320 0 1 {name=l32 lab=VSS}
C {devices/lab_pin.sym} 1220 350 1 0 {name=l33 lab=xp0}
C {devices/lab_pin.sym} 1180 320 0 0 {name=l34 lab=vbp}
C {devices/lab_pin.sym} 1220 290 3 0 {name=l35 lab=VDD}
C {devices/lab_pin.sym} 1220 320 0 1 {name=l36 lab=VDD}
C {devices/lab_pin.sym} 1620 350 1 0 {name=l37 lab=vbp}
C {devices/lab_pin.sym} 1580 320 0 0 {name=l38 lab=vcp}
C {devices/lab_pin.sym} 1620 290 3 0 {name=l39 lab=xp0}
C {devices/lab_pin.sym} 1620 320 0 1 {name=l40 lab=VDD}
C {devices/lab_pin.sym} 20 670 1 0 {name=l41 lab=xp1}
C {devices/lab_pin.sym} -20 640 0 0 {name=l42 lab=vbp}
C {devices/lab_pin.sym} 20 610 3 0 {name=l43 lab=VDD}
C {devices/lab_pin.sym} 20 640 0 1 {name=l44 lab=VDD}
C {devices/lab_pin.sym} 420 670 1 0 {name=l45 lab=IOUT_P0}
C {devices/lab_pin.sym} 380 640 0 0 {name=l46 lab=vcp}
C {devices/lab_pin.sym} 420 610 3 0 {name=l47 lab=xp1}
C {devices/lab_pin.sym} 420 640 0 1 {name=l48 lab=VDD}
C {devices/lab_pin.sym} 820 670 1 0 {name=l49 lab=xp2}
C {devices/lab_pin.sym} 780 640 0 0 {name=l50 lab=vbp}
C {devices/lab_pin.sym} 820 610 3 0 {name=l51 lab=VDD}
C {devices/lab_pin.sym} 820 640 0 1 {name=l52 lab=VDD}
C {devices/lab_pin.sym} 1220 670 1 0 {name=l53 lab=IOUT_P1}
C {devices/lab_pin.sym} 1180 640 0 0 {name=l54 lab=vcp}
C {devices/lab_pin.sym} 1220 610 3 0 {name=l55 lab=xp2}
C {devices/lab_pin.sym} 1220 640 0 1 {name=l56 lab=VDD}
C {devices/lab_pin.sym} 1620 670 1 0 {name=l57 lab=xp4}
C {devices/lab_pin.sym} 1580 640 0 0 {name=l58 lab=vbp}
C {devices/lab_pin.sym} 1620 610 3 0 {name=l59 lab=VDD}
C {devices/lab_pin.sym} 1620 640 0 1 {name=l60 lab=VDD}
C {devices/lab_pin.sym} 20 990 1 0 {name=l61 lab=vcn}
C {devices/lab_pin.sym} -20 960 0 0 {name=l62 lab=vcp}
C {devices/lab_pin.sym} 20 930 3 0 {name=l63 lab=xp4}
C {devices/lab_pin.sym} 20 960 0 1 {name=l64 lab=VDD}
C {devices/lab_pin.sym} 420 930 3 0 {name=l65 lab=vcn}
C {devices/lab_pin.sym} 380 960 0 0 {name=l66 lab=vcn}
C {devices/lab_pin.sym} 420 990 1 0 {name=l67 lab=VSS}
C {devices/lab_pin.sym} 420 960 0 1 {name=l68 lab=VSS}
C {devices/lab_pin.sym} 820 930 3 0 {name=l69 lab=xn5}
C {devices/lab_pin.sym} 780 960 0 0 {name=l70 lab=IREF}
C {devices/lab_pin.sym} 820 990 1 0 {name=l71 lab=VSS}
C {devices/lab_pin.sym} 820 960 0 1 {name=l72 lab=VSS}
C {devices/lab_pin.sym} 1220 930 3 0 {name=l73 lab=vcp}
C {devices/lab_pin.sym} 1180 960 0 0 {name=l74 lab=vcn}
C {devices/lab_pin.sym} 1220 990 1 0 {name=l75 lab=xn5}
C {devices/lab_pin.sym} 1220 960 0 1 {name=l76 lab=VSS}
C {devices/lab_pin.sym} 1620 990 1 0 {name=l77 lab=vcp}
C {devices/lab_pin.sym} 1580 960 0 0 {name=l78 lab=vcp}
C {devices/lab_pin.sym} 1620 930 3 0 {name=l79 lab=VDD}
C {devices/lab_pin.sym} 1620 960 0 1 {name=l80 lab=VDD}
