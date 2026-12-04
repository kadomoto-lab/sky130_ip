v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/ipin.sym} -300 30 0 0 {name=p2 lab=VCTRL}
C {devices/opin.sym} -160 60 0 0 {name=p3 lab=OUT}
C {devices/iopin.sym} -160 90 0 0 {name=p4 lab=VSS}
C {sky130_fd_pr/nfet_01v8.sym} 0 0 0 0 {name=MC1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 400 0 0 0 {name=RDEG L=1.5 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/nfet_01v8.sym} 800 0 0 0 {name=MC0 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.65 L=8 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 0 0 0 {name=MC2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.5 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 0 0 0 {name=MC3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.5 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2000 0 0 0 {name=MC4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 320 0 0 {name=MSP0 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.5 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 320 0 0 {name=MP0 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 320 0 0 {name=MN0 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 320 0 0 {name=MSN0 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 320 0 0 {name=MSP1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.5 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 320 0 0 {name=MP1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 640 0 0 {name=MN1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 640 0 0 {name=MSN1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 640 0 0 {name=MSP2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.5 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 640 0 0 {name=MP2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 640 0 0 {name=MN2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 2000 640 0 0 {name=MSN2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 960 0 0 {name=MSP3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.5 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 960 0 0 {name=MP3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 960 0 0 {name=MN3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 960 0 0 {name=MSN3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 960 0 0 {name=MSP4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.5 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 960 0 0 {name=MP4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 1280 0 0 {name=MN4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 1280 0 0 {name=MSN4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 1280 0 0 {name=XB1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.84 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 1280 0 0 {name=XB1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.68 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 1280 0 0 {name=XB2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1.68 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 1280 0 0 {name=XB2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=3.36 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/lab_pin.sym} 20 -30 3 0 {name=l1 lab=vp}
C {devices/lab_pin.sym} -20 0 0 0 {name=l2 lab=VCTRL}
C {devices/lab_pin.sym} 20 30 1 0 {name=l3 lab=sdeg}
C {devices/lab_pin.sym} 20 0 0 1 {name=l4 lab=VSS}
C {devices/lab_pin.sym} 400 30 1 0 {name=l5 lab=VSS}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l6 lab=sdeg}
C {devices/lab_pin.sym} 380 0 0 0 {name=l7 lab=VSS}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l8 lab=vp}
C {devices/lab_pin.sym} 780 0 0 0 {name=l9 lab=VDD}
C {devices/lab_pin.sym} 820 30 1 0 {name=l10 lab=VSS}
C {devices/lab_pin.sym} 820 0 0 1 {name=l11 lab=VSS}
C {devices/lab_pin.sym} 1220 30 1 0 {name=l12 lab=vp}
C {devices/lab_pin.sym} 1180 0 0 0 {name=l13 lab=vp}
C {devices/lab_pin.sym} 1220 -30 3 0 {name=l14 lab=VDD}
C {devices/lab_pin.sym} 1220 0 0 1 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 1620 30 1 0 {name=l16 lab=vn}
C {devices/lab_pin.sym} 1580 0 0 0 {name=l17 lab=vp}
C {devices/lab_pin.sym} 1620 -30 3 0 {name=l18 lab=VDD}
C {devices/lab_pin.sym} 1620 0 0 1 {name=l19 lab=VDD}
C {devices/lab_pin.sym} 2020 -30 3 0 {name=l20 lab=vn}
C {devices/lab_pin.sym} 1980 0 0 0 {name=l21 lab=vn}
C {devices/lab_pin.sym} 2020 30 1 0 {name=l22 lab=VSS}
C {devices/lab_pin.sym} 2020 0 0 1 {name=l23 lab=VSS}
C {devices/lab_pin.sym} 20 350 1 0 {name=l24 lab=sp0}
C {devices/lab_pin.sym} -20 320 0 0 {name=l25 lab=vp}
C {devices/lab_pin.sym} 20 290 3 0 {name=l26 lab=VDD}
C {devices/lab_pin.sym} 20 320 0 1 {name=l27 lab=VDD}
C {devices/lab_pin.sym} 420 350 1 0 {name=l28 lab=r1}
C {devices/lab_pin.sym} 380 320 0 0 {name=l29 lab=r0}
C {devices/lab_pin.sym} 420 290 3 0 {name=l30 lab=sp0}
C {devices/lab_pin.sym} 420 320 0 1 {name=l31 lab=VDD}
C {devices/lab_pin.sym} 820 290 3 0 {name=l32 lab=r1}
C {devices/lab_pin.sym} 780 320 0 0 {name=l33 lab=r0}
C {devices/lab_pin.sym} 820 350 1 0 {name=l34 lab=sn0}
C {devices/lab_pin.sym} 820 320 0 1 {name=l35 lab=VSS}
C {devices/lab_pin.sym} 1220 290 3 0 {name=l36 lab=sn0}
C {devices/lab_pin.sym} 1180 320 0 0 {name=l37 lab=vn}
C {devices/lab_pin.sym} 1220 350 1 0 {name=l38 lab=VSS}
C {devices/lab_pin.sym} 1220 320 0 1 {name=l39 lab=VSS}
C {devices/lab_pin.sym} 1620 350 1 0 {name=l40 lab=sp1}
C {devices/lab_pin.sym} 1580 320 0 0 {name=l41 lab=vp}
C {devices/lab_pin.sym} 1620 290 3 0 {name=l42 lab=VDD}
C {devices/lab_pin.sym} 1620 320 0 1 {name=l43 lab=VDD}
C {devices/lab_pin.sym} 2020 350 1 0 {name=l44 lab=r2}
C {devices/lab_pin.sym} 1980 320 0 0 {name=l45 lab=r1}
C {devices/lab_pin.sym} 2020 290 3 0 {name=l46 lab=sp1}
C {devices/lab_pin.sym} 2020 320 0 1 {name=l47 lab=VDD}
C {devices/lab_pin.sym} 20 610 3 0 {name=l48 lab=r2}
C {devices/lab_pin.sym} -20 640 0 0 {name=l49 lab=r1}
C {devices/lab_pin.sym} 20 670 1 0 {name=l50 lab=sn1}
C {devices/lab_pin.sym} 20 640 0 1 {name=l51 lab=VSS}
C {devices/lab_pin.sym} 420 610 3 0 {name=l52 lab=sn1}
C {devices/lab_pin.sym} 380 640 0 0 {name=l53 lab=vn}
C {devices/lab_pin.sym} 420 670 1 0 {name=l54 lab=VSS}
C {devices/lab_pin.sym} 420 640 0 1 {name=l55 lab=VSS}
C {devices/lab_pin.sym} 820 670 1 0 {name=l56 lab=sp2}
C {devices/lab_pin.sym} 780 640 0 0 {name=l57 lab=vp}
C {devices/lab_pin.sym} 820 610 3 0 {name=l58 lab=VDD}
C {devices/lab_pin.sym} 820 640 0 1 {name=l59 lab=VDD}
C {devices/lab_pin.sym} 1220 670 1 0 {name=l60 lab=r3}
C {devices/lab_pin.sym} 1180 640 0 0 {name=l61 lab=r2}
C {devices/lab_pin.sym} 1220 610 3 0 {name=l62 lab=sp2}
C {devices/lab_pin.sym} 1220 640 0 1 {name=l63 lab=VDD}
C {devices/lab_pin.sym} 1620 610 3 0 {name=l64 lab=r3}
C {devices/lab_pin.sym} 1580 640 0 0 {name=l65 lab=r2}
C {devices/lab_pin.sym} 1620 670 1 0 {name=l66 lab=sn2}
C {devices/lab_pin.sym} 1620 640 0 1 {name=l67 lab=VSS}
C {devices/lab_pin.sym} 2020 610 3 0 {name=l68 lab=sn2}
C {devices/lab_pin.sym} 1980 640 0 0 {name=l69 lab=vn}
C {devices/lab_pin.sym} 2020 670 1 0 {name=l70 lab=VSS}
C {devices/lab_pin.sym} 2020 640 0 1 {name=l71 lab=VSS}
C {devices/lab_pin.sym} 20 990 1 0 {name=l72 lab=sp3}
C {devices/lab_pin.sym} -20 960 0 0 {name=l73 lab=vp}
C {devices/lab_pin.sym} 20 930 3 0 {name=l74 lab=VDD}
C {devices/lab_pin.sym} 20 960 0 1 {name=l75 lab=VDD}
C {devices/lab_pin.sym} 420 990 1 0 {name=l76 lab=r4}
C {devices/lab_pin.sym} 380 960 0 0 {name=l77 lab=r3}
C {devices/lab_pin.sym} 420 930 3 0 {name=l78 lab=sp3}
C {devices/lab_pin.sym} 420 960 0 1 {name=l79 lab=VDD}
C {devices/lab_pin.sym} 820 930 3 0 {name=l80 lab=r4}
C {devices/lab_pin.sym} 780 960 0 0 {name=l81 lab=r3}
C {devices/lab_pin.sym} 820 990 1 0 {name=l82 lab=sn3}
C {devices/lab_pin.sym} 820 960 0 1 {name=l83 lab=VSS}
C {devices/lab_pin.sym} 1220 930 3 0 {name=l84 lab=sn3}
C {devices/lab_pin.sym} 1180 960 0 0 {name=l85 lab=vn}
C {devices/lab_pin.sym} 1220 990 1 0 {name=l86 lab=VSS}
C {devices/lab_pin.sym} 1220 960 0 1 {name=l87 lab=VSS}
C {devices/lab_pin.sym} 1620 990 1 0 {name=l88 lab=sp4}
C {devices/lab_pin.sym} 1580 960 0 0 {name=l89 lab=vp}
C {devices/lab_pin.sym} 1620 930 3 0 {name=l90 lab=VDD}
C {devices/lab_pin.sym} 1620 960 0 1 {name=l91 lab=VDD}
C {devices/lab_pin.sym} 2020 990 1 0 {name=l92 lab=r0}
C {devices/lab_pin.sym} 1980 960 0 0 {name=l93 lab=r4}
C {devices/lab_pin.sym} 2020 930 3 0 {name=l94 lab=sp4}
C {devices/lab_pin.sym} 2020 960 0 1 {name=l95 lab=VDD}
C {devices/lab_pin.sym} 20 1250 3 0 {name=l96 lab=r0}
C {devices/lab_pin.sym} -20 1280 0 0 {name=l97 lab=r4}
C {devices/lab_pin.sym} 20 1310 1 0 {name=l98 lab=sn4}
C {devices/lab_pin.sym} 20 1280 0 1 {name=l99 lab=VSS}
C {devices/lab_pin.sym} 420 1250 3 0 {name=l100 lab=sn4}
C {devices/lab_pin.sym} 380 1280 0 0 {name=l101 lab=vn}
C {devices/lab_pin.sym} 420 1310 1 0 {name=l102 lab=VSS}
C {devices/lab_pin.sym} 420 1280 0 1 {name=l103 lab=VSS}
C {devices/lab_pin.sym} 820 1250 3 0 {name=l104 lab=o1}
C {devices/lab_pin.sym} 780 1280 0 0 {name=l105 lab=r0}
C {devices/lab_pin.sym} 820 1310 1 0 {name=l106 lab=VSS}
C {devices/lab_pin.sym} 820 1280 0 1 {name=l107 lab=VSS}
C {devices/lab_pin.sym} 1220 1310 1 0 {name=l108 lab=o1}
C {devices/lab_pin.sym} 1180 1280 0 0 {name=l109 lab=r0}
C {devices/lab_pin.sym} 1220 1250 3 0 {name=l110 lab=VDD}
C {devices/lab_pin.sym} 1220 1280 0 1 {name=l111 lab=VDD}
C {devices/lab_pin.sym} 1620 1250 3 0 {name=l112 lab=OUT}
C {devices/lab_pin.sym} 1580 1280 0 0 {name=l113 lab=o1}
C {devices/lab_pin.sym} 1620 1310 1 0 {name=l114 lab=VSS}
C {devices/lab_pin.sym} 1620 1280 0 1 {name=l115 lab=VSS}
C {devices/lab_pin.sym} 2020 1310 1 0 {name=l116 lab=OUT}
C {devices/lab_pin.sym} 1980 1280 0 0 {name=l117 lab=o1}
C {devices/lab_pin.sym} 2020 1250 3 0 {name=l118 lab=VDD}
C {devices/lab_pin.sym} 2020 1280 0 1 {name=l119 lab=VDD}
