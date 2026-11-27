v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VSS}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=EN}
C {devices/opin.sym} -160 90 0 0 {name=p4 lab=OUT}
C {sky130_fd_pr/nfet_01v8.sym} 0 0 0 0 {name=XG1NA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.48 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 0 0 0 {name=XG1NB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.48 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 0 0 0 {name=XG1PA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.48 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 0 0 0 {name=XG1PB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.48 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 0 0 0 {name=XI2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.48 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 320 0 0 {name=XI2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.48 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 320 0 0 {name=XI3N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.48 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 320 0 0 {name=XI3P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.48 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 320 0 0 {name=XI4N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.48 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 320 0 0 {name=XI4P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.48 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 640 0 0 {name=XI5N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.48 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 640 0 0 {name=XI5P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.48 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 640 0 0 {name=XI6N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.48 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 640 0 0 {name=XI6P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.48 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 640 0 0 {name=XI7N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.48 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 960 0 0 {name=XI7P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.48 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 960 0 0 {name=XB1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 960 0 0 {name=XB1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 960 0 0 {name=XB2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 960 0 0 {name=XB2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 1280 0 0 {name=XB3N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 1280 0 0 {name=XB3P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/lab_pin.sym} 20 -30 3 0 {name=l1 lab=n1}
C {devices/lab_pin.sym} -20 0 0 0 {name=l2 lab=EN}
C {devices/lab_pin.sym} 20 30 1 0 {name=l3 lab=xg1_m}
C {devices/lab_pin.sym} 20 0 0 1 {name=l4 lab=VSS}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l5 lab=xg1_m}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=n7}
C {devices/lab_pin.sym} 420 30 1 0 {name=l7 lab=VSS}
C {devices/lab_pin.sym} 420 0 0 1 {name=l8 lab=VSS}
C {devices/lab_pin.sym} 820 30 1 0 {name=l9 lab=n1}
C {devices/lab_pin.sym} 780 0 0 0 {name=l10 lab=EN}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l11 lab=VDD}
C {devices/lab_pin.sym} 820 0 0 1 {name=l12 lab=VDD}
C {devices/lab_pin.sym} 1220 30 1 0 {name=l13 lab=n1}
C {devices/lab_pin.sym} 1180 0 0 0 {name=l14 lab=n7}
C {devices/lab_pin.sym} 1220 -30 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 1220 0 0 1 {name=l16 lab=VDD}
C {devices/lab_pin.sym} 1620 -30 3 0 {name=l17 lab=n2}
C {devices/lab_pin.sym} 1580 0 0 0 {name=l18 lab=n1}
C {devices/lab_pin.sym} 1620 30 1 0 {name=l19 lab=VSS}
C {devices/lab_pin.sym} 1620 0 0 1 {name=l20 lab=VSS}
C {devices/lab_pin.sym} 20 350 1 0 {name=l21 lab=n2}
C {devices/lab_pin.sym} -20 320 0 0 {name=l22 lab=n1}
C {devices/lab_pin.sym} 20 290 3 0 {name=l23 lab=VDD}
C {devices/lab_pin.sym} 20 320 0 1 {name=l24 lab=VDD}
C {devices/lab_pin.sym} 420 290 3 0 {name=l25 lab=n3}
C {devices/lab_pin.sym} 380 320 0 0 {name=l26 lab=n2}
C {devices/lab_pin.sym} 420 350 1 0 {name=l27 lab=VSS}
C {devices/lab_pin.sym} 420 320 0 1 {name=l28 lab=VSS}
C {devices/lab_pin.sym} 820 350 1 0 {name=l29 lab=n3}
C {devices/lab_pin.sym} 780 320 0 0 {name=l30 lab=n2}
C {devices/lab_pin.sym} 820 290 3 0 {name=l31 lab=VDD}
C {devices/lab_pin.sym} 820 320 0 1 {name=l32 lab=VDD}
C {devices/lab_pin.sym} 1220 290 3 0 {name=l33 lab=n4}
C {devices/lab_pin.sym} 1180 320 0 0 {name=l34 lab=n3}
C {devices/lab_pin.sym} 1220 350 1 0 {name=l35 lab=VSS}
C {devices/lab_pin.sym} 1220 320 0 1 {name=l36 lab=VSS}
C {devices/lab_pin.sym} 1620 350 1 0 {name=l37 lab=n4}
C {devices/lab_pin.sym} 1580 320 0 0 {name=l38 lab=n3}
C {devices/lab_pin.sym} 1620 290 3 0 {name=l39 lab=VDD}
C {devices/lab_pin.sym} 1620 320 0 1 {name=l40 lab=VDD}
C {devices/lab_pin.sym} 20 610 3 0 {name=l41 lab=n5}
C {devices/lab_pin.sym} -20 640 0 0 {name=l42 lab=n4}
C {devices/lab_pin.sym} 20 670 1 0 {name=l43 lab=VSS}
C {devices/lab_pin.sym} 20 640 0 1 {name=l44 lab=VSS}
C {devices/lab_pin.sym} 420 670 1 0 {name=l45 lab=n5}
C {devices/lab_pin.sym} 380 640 0 0 {name=l46 lab=n4}
C {devices/lab_pin.sym} 420 610 3 0 {name=l47 lab=VDD}
C {devices/lab_pin.sym} 420 640 0 1 {name=l48 lab=VDD}
C {devices/lab_pin.sym} 820 610 3 0 {name=l49 lab=n6}
C {devices/lab_pin.sym} 780 640 0 0 {name=l50 lab=n5}
C {devices/lab_pin.sym} 820 670 1 0 {name=l51 lab=VSS}
C {devices/lab_pin.sym} 820 640 0 1 {name=l52 lab=VSS}
C {devices/lab_pin.sym} 1220 670 1 0 {name=l53 lab=n6}
C {devices/lab_pin.sym} 1180 640 0 0 {name=l54 lab=n5}
C {devices/lab_pin.sym} 1220 610 3 0 {name=l55 lab=VDD}
C {devices/lab_pin.sym} 1220 640 0 1 {name=l56 lab=VDD}
C {devices/lab_pin.sym} 1620 610 3 0 {name=l57 lab=n7}
C {devices/lab_pin.sym} 1580 640 0 0 {name=l58 lab=n6}
C {devices/lab_pin.sym} 1620 670 1 0 {name=l59 lab=VSS}
C {devices/lab_pin.sym} 1620 640 0 1 {name=l60 lab=VSS}
C {devices/lab_pin.sym} 20 990 1 0 {name=l61 lab=n7}
C {devices/lab_pin.sym} -20 960 0 0 {name=l62 lab=n6}
C {devices/lab_pin.sym} 20 930 3 0 {name=l63 lab=VDD}
C {devices/lab_pin.sym} 20 960 0 1 {name=l64 lab=VDD}
C {devices/lab_pin.sym} 420 930 3 0 {name=l65 lab=b1}
C {devices/lab_pin.sym} 380 960 0 0 {name=l66 lab=n7}
C {devices/lab_pin.sym} 420 990 1 0 {name=l67 lab=VSS}
C {devices/lab_pin.sym} 420 960 0 1 {name=l68 lab=VSS}
C {devices/lab_pin.sym} 820 990 1 0 {name=l69 lab=b1}
C {devices/lab_pin.sym} 780 960 0 0 {name=l70 lab=n7}
C {devices/lab_pin.sym} 820 930 3 0 {name=l71 lab=VDD}
C {devices/lab_pin.sym} 820 960 0 1 {name=l72 lab=VDD}
C {devices/lab_pin.sym} 1220 930 3 0 {name=l73 lab=b2}
C {devices/lab_pin.sym} 1180 960 0 0 {name=l74 lab=b1}
C {devices/lab_pin.sym} 1220 990 1 0 {name=l75 lab=VSS}
C {devices/lab_pin.sym} 1220 960 0 1 {name=l76 lab=VSS}
C {devices/lab_pin.sym} 1620 990 1 0 {name=l77 lab=b2}
C {devices/lab_pin.sym} 1580 960 0 0 {name=l78 lab=b1}
C {devices/lab_pin.sym} 1620 930 3 0 {name=l79 lab=VDD}
C {devices/lab_pin.sym} 1620 960 0 1 {name=l80 lab=VDD}
C {devices/lab_pin.sym} 20 1250 3 0 {name=l81 lab=OUT}
C {devices/lab_pin.sym} -20 1280 0 0 {name=l82 lab=b2}
C {devices/lab_pin.sym} 20 1310 1 0 {name=l83 lab=VSS}
C {devices/lab_pin.sym} 20 1280 0 1 {name=l84 lab=VSS}
C {devices/lab_pin.sym} 420 1310 1 0 {name=l85 lab=OUT}
C {devices/lab_pin.sym} 380 1280 0 0 {name=l86 lab=b2}
C {devices/lab_pin.sym} 420 1250 3 0 {name=l87 lab=VDD}
C {devices/lab_pin.sym} 420 1280 0 1 {name=l88 lab=VDD}
