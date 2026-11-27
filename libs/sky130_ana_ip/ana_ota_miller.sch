v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/ipin.sym} -300 30 0 0 {name=p2 lab=INP}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=INN}
C {devices/ipin.sym} -300 90 0 0 {name=p4 lab=IBIAS}
C {devices/ipin.sym} -300 120 0 0 {name=p5 lab=EN}
C {devices/opin.sym} -160 150 0 0 {name=p6 lab=OUT}
C {devices/iopin.sym} -160 180 0 0 {name=p7 lab=VSS}
C {sky130_fd_pr/nfet_01v8.sym} 0 0 0 0 {name=XI1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 0 0 0 {name=XI1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.0 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 0 0 0 {name=M8 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 0 0 0 {name=M9 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 320 0 0 {name=M10 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 320 0 0 {name=M5 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=16 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 800 320 0 0 {name=M1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=1 model=nfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 1200 320 0 0 {name=M2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=1 model=nfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 0 640 0 0 {name=M3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=18 L=3 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 400 640 0 0 {name=M4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=18 L=3 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 640 0 0 {name=M11 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 1200 640 0 0 {name=M6 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=60 L=1 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 960 0 0 {name=M7 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=64 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_high_po_0p35.sym} 400 960 0 0 {name=RZ L=4 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/cap_mim_m3_1.sym} 800 960 0 0 {name=CC W=28 L=28 MF=1 model=cap_mim_m3_1 spiceprefix=X}
C {devices/lab_pin.sym} 20 -30 3 0 {name=l1 lab=ENB}
C {devices/lab_pin.sym} -20 0 0 0 {name=l2 lab=EN}
C {devices/lab_pin.sym} 20 30 1 0 {name=l3 lab=VSS}
C {devices/lab_pin.sym} 20 0 0 1 {name=l4 lab=VSS}
C {devices/lab_pin.sym} 420 30 1 0 {name=l5 lab=ENB}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=EN}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 420 0 0 1 {name=l8 lab=VDD}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l9 lab=IBIAS}
C {devices/lab_pin.sym} 780 0 0 0 {name=l10 lab=nb}
C {devices/lab_pin.sym} 820 30 1 0 {name=l11 lab=VSS}
C {devices/lab_pin.sym} 820 0 0 1 {name=l12 lab=VSS}
C {devices/lab_pin.sym} 1220 -30 3 0 {name=l13 lab=IBIAS}
C {devices/lab_pin.sym} 1180 0 0 0 {name=l14 lab=EN}
C {devices/lab_pin.sym} 1220 30 1 0 {name=l15 lab=nb}
C {devices/lab_pin.sym} 1220 0 0 1 {name=l16 lab=VSS}
C {devices/lab_pin.sym} 20 290 3 0 {name=l17 lab=nb}
C {devices/lab_pin.sym} -20 320 0 0 {name=l18 lab=ENB}
C {devices/lab_pin.sym} 20 350 1 0 {name=l19 lab=VSS}
C {devices/lab_pin.sym} 20 320 0 1 {name=l20 lab=VSS}
C {devices/lab_pin.sym} 420 290 3 0 {name=l21 lab=tail}
C {devices/lab_pin.sym} 380 320 0 0 {name=l22 lab=nb}
C {devices/lab_pin.sym} 420 350 1 0 {name=l23 lab=VSS}
C {devices/lab_pin.sym} 420 320 0 1 {name=l24 lab=VSS}
C {devices/lab_pin.sym} 820 290 3 0 {name=l25 lab=x}
C {devices/lab_pin.sym} 780 320 0 0 {name=l26 lab=INN}
C {devices/lab_pin.sym} 820 350 1 0 {name=l27 lab=tail}
C {devices/lab_pin.sym} 820 320 0 1 {name=l28 lab=VSS}
C {devices/lab_pin.sym} 1220 290 3 0 {name=l29 lab=o1}
C {devices/lab_pin.sym} 1180 320 0 0 {name=l30 lab=INP}
C {devices/lab_pin.sym} 1220 350 1 0 {name=l31 lab=tail}
C {devices/lab_pin.sym} 1220 320 0 1 {name=l32 lab=VSS}
C {devices/lab_pin.sym} 20 670 1 0 {name=l33 lab=x}
C {devices/lab_pin.sym} -20 640 0 0 {name=l34 lab=x}
C {devices/lab_pin.sym} 20 610 3 0 {name=l35 lab=VDD}
C {devices/lab_pin.sym} 20 640 0 1 {name=l36 lab=VDD}
C {devices/lab_pin.sym} 420 670 1 0 {name=l37 lab=o1}
C {devices/lab_pin.sym} 380 640 0 0 {name=l38 lab=x}
C {devices/lab_pin.sym} 420 610 3 0 {name=l39 lab=VDD}
C {devices/lab_pin.sym} 420 640 0 1 {name=l40 lab=VDD}
C {devices/lab_pin.sym} 820 670 1 0 {name=l41 lab=o1}
C {devices/lab_pin.sym} 780 640 0 0 {name=l42 lab=EN}
C {devices/lab_pin.sym} 820 610 3 0 {name=l43 lab=VDD}
C {devices/lab_pin.sym} 820 640 0 1 {name=l44 lab=VDD}
C {devices/lab_pin.sym} 1220 670 1 0 {name=l45 lab=OUT}
C {devices/lab_pin.sym} 1180 640 0 0 {name=l46 lab=o1}
C {devices/lab_pin.sym} 1220 610 3 0 {name=l47 lab=VDD}
C {devices/lab_pin.sym} 1220 640 0 1 {name=l48 lab=VDD}
C {devices/lab_pin.sym} 20 930 3 0 {name=l49 lab=OUT}
C {devices/lab_pin.sym} -20 960 0 0 {name=l50 lab=nb}
C {devices/lab_pin.sym} 20 990 1 0 {name=l51 lab=VSS}
C {devices/lab_pin.sym} 20 960 0 1 {name=l52 lab=VSS}
C {devices/lab_pin.sym} 400 990 1 0 {name=l53 lab=cz}
C {devices/lab_pin.sym} 400 930 3 0 {name=l54 lab=o1}
C {devices/lab_pin.sym} 380 960 0 0 {name=l55 lab=VSS}
C {devices/lab_pin.sym} 800 930 3 0 {name=l56 lab=cz}
C {devices/lab_pin.sym} 800 990 1 0 {name=l57 lab=OUT}
