v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VIN}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VSS}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=VREF}
C {devices/ipin.sym} -300 90 0 0 {name=p4 lab=IBIAS}
C {devices/ipin.sym} -300 120 0 0 {name=p5 lab=VSENSE}
C {devices/opin.sym} -160 150 0 0 {name=p6 lab=VOUT}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 0 0 0 {name=MNB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=2 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 400 0 0 0 {name=MN1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=2 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 800 0 0 0 {name=MPB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=2 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 1200 0 0 0 {name=RPU L=345 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1600 0 0 0 {name=MNOK nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=2 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2000 0 0 0 {name=MPI nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=1 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2400 0 0 0 {name=MNI nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=1 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 0 320 0 0 {name=MPU nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.5 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 400 320 0 0 {name=MPE nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=1 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 800 320 0 0 {name=MPT nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=2 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1200 320 0 0 {name=M1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=2 spiceprefix=X W=16 L=4 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1600 320 0 0 {name=M2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=2 spiceprefix=X W=16 L=4 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2000 320 0 0 {name=M2S nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=2 spiceprefix=X W=16 L=4 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2400 320 0 0 {name=M3C nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=2 spiceprefix=X W=4 L=3 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 640 0 0 {name=M4C nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=2 spiceprefix=X W=4 L=3 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 400 640 0 0 {name=M3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=4 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 800 640 0 0 {name=M4 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=4 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1200 640 0 0 {name=MPSS nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=2 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/cap_mim_m3_1.sym} 1600 640 0 0 {name=CSS model=cap_mim_m3_1 W=70 L=70 MF=1 spiceprefix=X}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2000 640 0 0 {name=MNSR nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=1 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2400 640 0 0 {name=MFB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=12 spiceprefix=X W=8 L=2 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 0 960 0 0 {name=MF nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=12 spiceprefix=X W=20 L=0.5 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 400 960 0 0 {name=MP nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=300 spiceprefix=X W=20 L=0.5 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 800 960 0 0 {name=MPS nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.5 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1200 960 0 0 {name=MNR nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=2 spiceprefix=X W=4 L=2 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1600 960 0 0 {name=MNL nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=1 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2000 960 0 0 {name=MPL1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=1 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2400 960 0 0 {name=MPL2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=2 spiceprefix=X W=1 L=1 model=pfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 1280 0 0 {name=MBL nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=32 spiceprefix=X W=4 L=2 model=nfet_g5v0d10v5 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_high_po_0p35.sym} 400 1280 0 0 {name=RBL L=500 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/cap_mim_m3_1.sym} 800 1280 0 0 {name=CBL model=cap_mim_m3_1 W=40 L=40 MF=1 spiceprefix=X}
C {sky130_fd_pr/res_high_po_0p35.sym} 1200 1280 0 0 {name=RD0 L=41 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_high_po_0p35.sym} 1600 1280 0 0 {name=RD1 L=41 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_high_po_0p35.sym} 2000 1280 0 0 {name=RD2 L=41 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_high_po_0p35.sym} 2400 1280 0 0 {name=RD3 L=41 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_high_po_0p35.sym} 0 1600 0 0 {name=RD4 L=41 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_high_po_0p35.sym} 400 1600 0 0 {name=RD5 L=41 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_high_po_0p35.sym} 800 1600 0 0 {name=RD6 L=41 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_high_po_0p35.sym} 1200 1600 0 0 {name=RD7 L=41 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_high_po_0p35.sym} 1600 1600 0 0 {name=RD8 L=41 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_high_po_0p35.sym} 2000 1600 0 0 {name=RD9 L=41 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_high_po_0p35.sym} 2400 1600 0 0 {name=RD10 L=41 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 0 1920 0 0 {name=RZ L=3 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/cap_mim_m3_1.sym} 400 1920 0 0 {name=CC model=cap_mim_m3_1 W=62 L=62 MF=1 spiceprefix=X}
C {devices/lab_pin.sym} 20 -30 3 0 {name=l1 lab=IBIAS}
C {devices/lab_pin.sym} -20 0 0 0 {name=l2 lab=IBIAS}
C {devices/lab_pin.sym} 20 30 1 0 {name=l3 lab=VSS}
C {devices/lab_pin.sym} 20 0 0 1 {name=l4 lab=VSS}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l5 lab=pb}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=IBIAS}
C {devices/lab_pin.sym} 420 30 1 0 {name=l7 lab=VSS}
C {devices/lab_pin.sym} 420 0 0 1 {name=l8 lab=VSS}
C {devices/lab_pin.sym} 820 30 1 0 {name=l9 lab=pb}
C {devices/lab_pin.sym} 780 0 0 0 {name=l10 lab=pb}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l11 lab=VIN}
C {devices/lab_pin.sym} 820 0 0 1 {name=l12 lab=VIN}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l13 lab=nok}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l14 lab=VIN}
C {devices/lab_pin.sym} 1180 0 0 0 {name=l15 lab=VSS}
C {devices/lab_pin.sym} 1620 -30 3 0 {name=l16 lab=nok}
C {devices/lab_pin.sym} 1580 0 0 0 {name=l17 lab=IBIAS}
C {devices/lab_pin.sym} 1620 30 1 0 {name=l18 lab=VSS}
C {devices/lab_pin.sym} 1620 0 0 1 {name=l19 lab=VSS}
C {devices/lab_pin.sym} 2020 30 1 0 {name=l20 lab=en}
C {devices/lab_pin.sym} 1980 0 0 0 {name=l21 lab=nok}
C {devices/lab_pin.sym} 2020 -30 3 0 {name=l22 lab=VIN}
C {devices/lab_pin.sym} 2020 0 0 1 {name=l23 lab=VIN}
C {devices/lab_pin.sym} 2420 -30 3 0 {name=l24 lab=en}
C {devices/lab_pin.sym} 2380 0 0 0 {name=l25 lab=nok}
C {devices/lab_pin.sym} 2420 30 1 0 {name=l26 lab=VSS}
C {devices/lab_pin.sym} 2420 0 0 1 {name=l27 lab=VSS}
C {devices/lab_pin.sym} 20 350 1 0 {name=l28 lab=pg}
C {devices/lab_pin.sym} -20 320 0 0 {name=l29 lab=en}
C {devices/lab_pin.sym} 20 290 3 0 {name=l30 lab=VIN}
C {devices/lab_pin.sym} 20 320 0 1 {name=l31 lab=VIN}
C {devices/lab_pin.sym} 420 350 1 0 {name=l32 lab=ea}
C {devices/lab_pin.sym} 380 320 0 0 {name=l33 lab=en}
C {devices/lab_pin.sym} 420 290 3 0 {name=l34 lab=VIN}
C {devices/lab_pin.sym} 420 320 0 1 {name=l35 lab=VIN}
C {devices/lab_pin.sym} 820 350 1 0 {name=l36 lab=tail}
C {devices/lab_pin.sym} 780 320 0 0 {name=l37 lab=pb}
C {devices/lab_pin.sym} 820 290 3 0 {name=l38 lab=VIN}
C {devices/lab_pin.sym} 820 320 0 1 {name=l39 lab=VIN}
C {devices/lab_pin.sym} 1220 350 1 0 {name=l40 lab=d1}
C {devices/lab_pin.sym} 1180 320 0 0 {name=l41 lab=fb}
C {devices/lab_pin.sym} 1220 290 3 0 {name=l42 lab=tail}
C {devices/lab_pin.sym} 1220 320 0 1 {name=l43 lab=VIN}
C {devices/lab_pin.sym} 1620 350 1 0 {name=l44 lab=ea}
C {devices/lab_pin.sym} 1580 320 0 0 {name=l45 lab=VREF}
C {devices/lab_pin.sym} 1620 290 3 0 {name=l46 lab=tail}
C {devices/lab_pin.sym} 1620 320 0 1 {name=l47 lab=VIN}
C {devices/lab_pin.sym} 2020 350 1 0 {name=l48 lab=ea}
C {devices/lab_pin.sym} 1980 320 0 0 {name=l49 lab=ss}
C {devices/lab_pin.sym} 2020 290 3 0 {name=l50 lab=tail}
C {devices/lab_pin.sym} 2020 320 0 1 {name=l51 lab=VIN}
C {devices/lab_pin.sym} 2420 290 3 0 {name=l52 lab=d1}
C {devices/lab_pin.sym} 2380 320 0 0 {name=l53 lab=VREF}
C {devices/lab_pin.sym} 2420 350 1 0 {name=l54 lab=x3}
C {devices/lab_pin.sym} 2420 320 0 1 {name=l55 lab=VSS}
C {devices/lab_pin.sym} 20 610 3 0 {name=l56 lab=ea}
C {devices/lab_pin.sym} -20 640 0 0 {name=l57 lab=VREF}
C {devices/lab_pin.sym} 20 670 1 0 {name=l58 lab=x4}
C {devices/lab_pin.sym} 20 640 0 1 {name=l59 lab=VSS}
C {devices/lab_pin.sym} 420 610 3 0 {name=l60 lab=x3}
C {devices/lab_pin.sym} 380 640 0 0 {name=l61 lab=d1}
C {devices/lab_pin.sym} 420 670 1 0 {name=l62 lab=VSS}
C {devices/lab_pin.sym} 420 640 0 1 {name=l63 lab=VSS}
C {devices/lab_pin.sym} 820 610 3 0 {name=l64 lab=x4}
C {devices/lab_pin.sym} 780 640 0 0 {name=l65 lab=d1}
C {devices/lab_pin.sym} 820 670 1 0 {name=l66 lab=VSS}
C {devices/lab_pin.sym} 820 640 0 1 {name=l67 lab=VSS}
C {devices/lab_pin.sym} 1220 670 1 0 {name=l68 lab=ss}
C {devices/lab_pin.sym} 1180 640 0 0 {name=l69 lab=pb}
C {devices/lab_pin.sym} 1220 610 3 0 {name=l70 lab=VIN}
C {devices/lab_pin.sym} 1220 640 0 1 {name=l71 lab=VIN}
C {devices/lab_pin.sym} 1600 610 3 0 {name=l72 lab=ss}
C {devices/lab_pin.sym} 1600 670 1 0 {name=l73 lab=VSS}
C {devices/lab_pin.sym} 2020 610 3 0 {name=l74 lab=ss}
C {devices/lab_pin.sym} 1980 640 0 0 {name=l75 lab=nok}
C {devices/lab_pin.sym} 2020 670 1 0 {name=l76 lab=VSS}
C {devices/lab_pin.sym} 2020 640 0 1 {name=l77 lab=VSS}
C {devices/lab_pin.sym} 2420 670 1 0 {name=l78 lab=pg}
C {devices/lab_pin.sym} 2380 640 0 0 {name=l79 lab=pb}
C {devices/lab_pin.sym} 2420 610 3 0 {name=l80 lab=VIN}
C {devices/lab_pin.sym} 2420 640 0 1 {name=l81 lab=VIN}
C {devices/lab_pin.sym} 20 990 1 0 {name=l82 lab=VSS}
C {devices/lab_pin.sym} -20 960 0 0 {name=l83 lab=ea}
C {devices/lab_pin.sym} 20 930 3 0 {name=l84 lab=pg}
C {devices/lab_pin.sym} 20 960 0 1 {name=l85 lab=VIN}
C {devices/lab_pin.sym} 420 990 1 0 {name=l86 lab=VOUT}
C {devices/lab_pin.sym} 380 960 0 0 {name=l87 lab=pg}
C {devices/lab_pin.sym} 420 930 3 0 {name=l88 lab=VIN}
C {devices/lab_pin.sym} 420 960 0 1 {name=l89 lab=VIN}
C {devices/lab_pin.sym} 820 990 1 0 {name=l90 lab=xs}
C {devices/lab_pin.sym} 780 960 0 0 {name=l91 lab=pg}
C {devices/lab_pin.sym} 820 930 3 0 {name=l92 lab=VIN}
C {devices/lab_pin.sym} 820 960 0 1 {name=l93 lab=VIN}
C {devices/lab_pin.sym} 1220 930 3 0 {name=l94 lab=xs}
C {devices/lab_pin.sym} 1180 960 0 0 {name=l95 lab=IBIAS}
C {devices/lab_pin.sym} 1220 990 1 0 {name=l96 lab=VSS}
C {devices/lab_pin.sym} 1220 960 0 1 {name=l97 lab=VSS}
C {devices/lab_pin.sym} 1620 930 3 0 {name=l98 lab=lim}
C {devices/lab_pin.sym} 1580 960 0 0 {name=l99 lab=xs}
C {devices/lab_pin.sym} 1620 990 1 0 {name=l100 lab=VSS}
C {devices/lab_pin.sym} 1620 960 0 1 {name=l101 lab=VSS}
C {devices/lab_pin.sym} 2020 990 1 0 {name=l102 lab=lim}
C {devices/lab_pin.sym} 1980 960 0 0 {name=l103 lab=lim}
C {devices/lab_pin.sym} 2020 930 3 0 {name=l104 lab=VIN}
C {devices/lab_pin.sym} 2020 960 0 1 {name=l105 lab=VIN}
C {devices/lab_pin.sym} 2420 990 1 0 {name=l106 lab=ea}
C {devices/lab_pin.sym} 2380 960 0 0 {name=l107 lab=lim}
C {devices/lab_pin.sym} 2420 930 3 0 {name=l108 lab=VIN}
C {devices/lab_pin.sym} 2420 960 0 1 {name=l109 lab=VIN}
C {devices/lab_pin.sym} 20 1250 3 0 {name=l110 lab=VOUT}
C {devices/lab_pin.sym} -20 1280 0 0 {name=l111 lab=gbl}
C {devices/lab_pin.sym} 20 1310 1 0 {name=l112 lab=VSS}
C {devices/lab_pin.sym} 20 1280 0 1 {name=l113 lab=VSS}
C {devices/lab_pin.sym} 400 1310 1 0 {name=l114 lab=gbl}
C {devices/lab_pin.sym} 400 1250 3 0 {name=l115 lab=IBIAS}
C {devices/lab_pin.sym} 380 1280 0 0 {name=l116 lab=VSS}
C {devices/lab_pin.sym} 800 1250 3 0 {name=l117 lab=VOUT}
C {devices/lab_pin.sym} 800 1310 1 0 {name=l118 lab=gbl}
C {devices/lab_pin.sym} 1200 1310 1 0 {name=l119 lab=rt1}
C {devices/lab_pin.sym} 1200 1250 3 0 {name=l120 lab=VSENSE}
C {devices/lab_pin.sym} 1180 1280 0 0 {name=l121 lab=VSS}
C {devices/lab_pin.sym} 1600 1310 1 0 {name=l122 lab=rt2}
C {devices/lab_pin.sym} 1600 1250 3 0 {name=l123 lab=rt1}
C {devices/lab_pin.sym} 1580 1280 0 0 {name=l124 lab=VSS}
C {devices/lab_pin.sym} 2000 1310 1 0 {name=l125 lab=rt3}
C {devices/lab_pin.sym} 2000 1250 3 0 {name=l126 lab=rt2}
C {devices/lab_pin.sym} 1980 1280 0 0 {name=l127 lab=VSS}
C {devices/lab_pin.sym} 2400 1310 1 0 {name=l128 lab=fb}
C {devices/lab_pin.sym} 2400 1250 3 0 {name=l129 lab=rt3}
C {devices/lab_pin.sym} 2380 1280 0 0 {name=l130 lab=VSS}
C {devices/lab_pin.sym} 0 1630 1 0 {name=l131 lab=rb1}
C {devices/lab_pin.sym} 0 1570 3 0 {name=l132 lab=fb}
C {devices/lab_pin.sym} -20 1600 0 0 {name=l133 lab=VSS}
C {devices/lab_pin.sym} 400 1630 1 0 {name=l134 lab=rb2}
C {devices/lab_pin.sym} 400 1570 3 0 {name=l135 lab=rb1}
C {devices/lab_pin.sym} 380 1600 0 0 {name=l136 lab=VSS}
C {devices/lab_pin.sym} 800 1630 1 0 {name=l137 lab=rb3}
C {devices/lab_pin.sym} 800 1570 3 0 {name=l138 lab=rb2}
C {devices/lab_pin.sym} 780 1600 0 0 {name=l139 lab=VSS}
C {devices/lab_pin.sym} 1200 1630 1 0 {name=l140 lab=rb4}
C {devices/lab_pin.sym} 1200 1570 3 0 {name=l141 lab=rb3}
C {devices/lab_pin.sym} 1180 1600 0 0 {name=l142 lab=VSS}
C {devices/lab_pin.sym} 1600 1630 1 0 {name=l143 lab=rb5}
C {devices/lab_pin.sym} 1600 1570 3 0 {name=l144 lab=rb4}
C {devices/lab_pin.sym} 1580 1600 0 0 {name=l145 lab=VSS}
C {devices/lab_pin.sym} 2000 1630 1 0 {name=l146 lab=rb6}
C {devices/lab_pin.sym} 2000 1570 3 0 {name=l147 lab=rb5}
C {devices/lab_pin.sym} 1980 1600 0 0 {name=l148 lab=VSS}
C {devices/lab_pin.sym} 2400 1630 1 0 {name=l149 lab=VSS}
C {devices/lab_pin.sym} 2400 1570 3 0 {name=l150 lab=rb6}
C {devices/lab_pin.sym} 2380 1600 0 0 {name=l151 lab=VSS}
C {devices/lab_pin.sym} 0 1950 1 0 {name=l152 lab=cz}
C {devices/lab_pin.sym} 0 1890 3 0 {name=l153 lab=VOUT}
C {devices/lab_pin.sym} -20 1920 0 0 {name=l154 lab=VSS}
C {devices/lab_pin.sym} 400 1890 3 0 {name=l155 lab=cz}
C {devices/lab_pin.sym} 400 1950 1 0 {name=l156 lab=ea}
