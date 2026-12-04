v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VSS}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=VREF}
C {devices/opin.sym} -160 90 0 0 {name=p4 lab=OUT75}
C {devices/opin.sym} -160 120 0 0 {name=p5 lab=OUT50}
C {devices/opin.sym} -160 150 0 0 {name=p6 lab=OUT25}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 0 0 0 0 {name=RB L=50 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/nfet_01v8.sym} 400 0 0 0 {name=MNB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=8 L=2 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_ana_ip/ana_bgr_amp/ana_bgr_amp.sym} 800 0 0 0 {name=XA}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 1200 0 0 0 {name=M6 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=2 spiceprefix=X W=8 L=1 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 320 0 0 {name=M7 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=2 spiceprefix=X W=8 L=2 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 400 320 0 0 {name=RZ L=6 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/cap_mim_m3_1.sym} 800 320 0 0 {name=CC model=cap_mim_m3_1 W=32 L=32 MF=1 spiceprefix=X}
C {sky130_fd_pr/res_xhigh_po_5p73.sym} 1200 320 0 0 {name=R4 L=330 model=res_xhigh_po_5p73 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_5p73.sym} 0 640 0 0 {name=R3 L=330 model=res_xhigh_po_5p73 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_5p73.sym} 400 640 0 0 {name=R2 L=330 model=res_xhigh_po_5p73 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_5p73.sym} 800 640 0 0 {name=R1 L=330 model=res_xhigh_po_5p73 spiceprefix=X mult=1}
C {devices/lab_pin.sym} 0 30 1 0 {name=l1 lab=ibn}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l2 lab=VDD}
C {devices/lab_pin.sym} -20 0 0 0 {name=l3 lab=VSS}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l4 lab=ibn}
C {devices/lab_pin.sym} 380 0 0 0 {name=l5 lab=ibn}
C {devices/lab_pin.sym} 420 30 1 0 {name=l6 lab=VSS}
C {devices/lab_pin.sym} 420 0 0 1 {name=l7 lab=VSS}
C {devices/lab_pin.sym} 800 -60 3 0 {name=l8 lab=VDD}
C {devices/lab_pin.sym} 800 60 1 0 {name=l9 lab=VSS}
C {devices/lab_pin.sym} 740 -20 0 0 {name=l10 lab=top}
C {devices/lab_pin.sym} 740 0 0 0 {name=l11 lab=VREF}
C {devices/lab_pin.sym} 740 20 0 0 {name=l12 lab=ibn}
C {devices/lab_pin.sym} 860 0 0 1 {name=l13 lab=o1}
C {devices/lab_pin.sym} 1220 30 1 0 {name=l14 lab=top}
C {devices/lab_pin.sym} 1180 0 0 0 {name=l15 lab=o1}
C {devices/lab_pin.sym} 1220 -30 3 0 {name=l16 lab=VDD}
C {devices/lab_pin.sym} 1220 0 0 1 {name=l17 lab=VDD}
C {devices/lab_pin.sym} 20 290 3 0 {name=l18 lab=top}
C {devices/lab_pin.sym} -20 320 0 0 {name=l19 lab=ibn}
C {devices/lab_pin.sym} 20 350 1 0 {name=l20 lab=VSS}
C {devices/lab_pin.sym} 20 320 0 1 {name=l21 lab=VSS}
C {devices/lab_pin.sym} 400 350 1 0 {name=l22 lab=cz}
C {devices/lab_pin.sym} 400 290 3 0 {name=l23 lab=top}
C {devices/lab_pin.sym} 380 320 0 0 {name=l24 lab=VSS}
C {devices/lab_pin.sym} 800 290 3 0 {name=l25 lab=cz}
C {devices/lab_pin.sym} 800 350 1 0 {name=l26 lab=o1}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l27 lab=OUT75}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l28 lab=top}
C {devices/lab_pin.sym} 1180 320 0 0 {name=l29 lab=VSS}
C {devices/lab_pin.sym} 0 670 1 0 {name=l30 lab=OUT50}
C {devices/lab_pin.sym} 0 610 3 0 {name=l31 lab=OUT75}
C {devices/lab_pin.sym} -20 640 0 0 {name=l32 lab=VSS}
C {devices/lab_pin.sym} 400 670 1 0 {name=l33 lab=OUT25}
C {devices/lab_pin.sym} 400 610 3 0 {name=l34 lab=OUT50}
C {devices/lab_pin.sym} 380 640 0 0 {name=l35 lab=VSS}
C {devices/lab_pin.sym} 800 670 1 0 {name=l36 lab=VSS}
C {devices/lab_pin.sym} 800 610 3 0 {name=l37 lab=OUT25}
C {devices/lab_pin.sym} 780 640 0 0 {name=l38 lab=VSS}
