v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VSS}
C {devices/opin.sym} -160 60 0 0 {name=p3 lab=RST_N}
C {sky130_fd_pr/res_high_po_0p35.sym} 0 0 0 0 {name=RT1 L=70 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_high_po_0p35.sym} 400 0 0 0 {name=RT2 L=390 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 800 0 0 0 {name=RB L=60 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/pfet_01v8.sym} 1200 0 0 0 {name=MH nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.5 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 1600 0 0 0 {name=RPU L=400 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/nfet_01v8.sym} 0 320 0 0 {name=MD nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 320 0 0 {name=MPC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.5 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 800 320 0 0 {name=RD L=350 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/nfet_01v8.sym} 1200 320 0 0 {name=MDC nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.5 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/cap_mim_m3_1.sym} 1600 320 0 0 {name=CD model=cap_mim_m3_1 W=50 L=50 MF=1 spiceprefix=X}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 0 640 0 0 {name=MPD nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.42 L=1 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 400 640 0 0 {name=MSN1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.5 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 640 0 0 {name=MSN2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.5 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 640 0 0 {name=MSN3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.5 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 1600 640 0 0 {name=MSP1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.5 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 0 960 0 0 {name=MSP2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.5 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 400 960 0 0 {name=MSP3 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.5 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 960 0 0 {name=XON nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 960 0 0 {name=XOP nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1600 960 0 0 {name=XHN nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.5 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 0 1280 0 0 {name=XHP nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {devices/lab_pin.sym} 0 30 1 0 {name=l1 lab=nt}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l2 lab=VDD}
C {devices/lab_pin.sym} -20 0 0 0 {name=l3 lab=VSS}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=nd}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l5 lab=nt}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=VSS}
C {devices/lab_pin.sym} 800 30 1 0 {name=l7 lab=VSS}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l8 lab=nd}
C {devices/lab_pin.sym} 780 0 0 0 {name=l9 lab=VSS}
C {devices/lab_pin.sym} 1220 30 1 0 {name=l10 lab=nt}
C {devices/lab_pin.sym} 1180 0 0 0 {name=l11 lab=rstb}
C {devices/lab_pin.sym} 1220 -30 3 0 {name=l12 lab=VDD}
C {devices/lab_pin.sym} 1220 0 0 1 {name=l13 lab=VDD}
C {devices/lab_pin.sym} 1600 30 1 0 {name=l14 lab=det}
C {devices/lab_pin.sym} 1600 -30 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 1580 0 0 0 {name=l16 lab=VSS}
C {devices/lab_pin.sym} 20 290 3 0 {name=l17 lab=det}
C {devices/lab_pin.sym} -20 320 0 0 {name=l18 lab=nd}
C {devices/lab_pin.sym} 20 350 1 0 {name=l19 lab=VSS}
C {devices/lab_pin.sym} 20 320 0 1 {name=l20 lab=VSS}
C {devices/lab_pin.sym} 420 350 1 0 {name=l21 lab=rc}
C {devices/lab_pin.sym} 380 320 0 0 {name=l22 lab=det}
C {devices/lab_pin.sym} 420 290 3 0 {name=l23 lab=VDD}
C {devices/lab_pin.sym} 420 320 0 1 {name=l24 lab=VDD}
C {devices/lab_pin.sym} 800 350 1 0 {name=l25 lab=vc}
C {devices/lab_pin.sym} 800 290 3 0 {name=l26 lab=rc}
C {devices/lab_pin.sym} 780 320 0 0 {name=l27 lab=VSS}
C {devices/lab_pin.sym} 1220 290 3 0 {name=l28 lab=vc}
C {devices/lab_pin.sym} 1180 320 0 0 {name=l29 lab=det}
C {devices/lab_pin.sym} 1220 350 1 0 {name=l30 lab=VSS}
C {devices/lab_pin.sym} 1220 320 0 1 {name=l31 lab=VSS}
C {devices/lab_pin.sym} 1600 290 3 0 {name=l32 lab=vc}
C {devices/lab_pin.sym} 1600 350 1 0 {name=l33 lab=VSS}
C {devices/lab_pin.sym} 20 670 1 0 {name=l34 lab=VDD}
C {devices/lab_pin.sym} -20 640 0 0 {name=l35 lab=VDD}
C {devices/lab_pin.sym} 20 610 3 0 {name=l36 lab=vc}
C {devices/lab_pin.sym} 20 640 0 1 {name=l37 lab=VDD}
C {devices/lab_pin.sym} 420 610 3 0 {name=l38 lab=sx}
C {devices/lab_pin.sym} 380 640 0 0 {name=l39 lab=vc}
C {devices/lab_pin.sym} 420 670 1 0 {name=l40 lab=VSS}
C {devices/lab_pin.sym} 420 640 0 1 {name=l41 lab=VSS}
C {devices/lab_pin.sym} 820 610 3 0 {name=l42 lab=sch}
C {devices/lab_pin.sym} 780 640 0 0 {name=l43 lab=vc}
C {devices/lab_pin.sym} 820 670 1 0 {name=l44 lab=sx}
C {devices/lab_pin.sym} 820 640 0 1 {name=l45 lab=VSS}
C {devices/lab_pin.sym} 1220 610 3 0 {name=l46 lab=VDD}
C {devices/lab_pin.sym} 1180 640 0 0 {name=l47 lab=sch}
C {devices/lab_pin.sym} 1220 670 1 0 {name=l48 lab=sx}
C {devices/lab_pin.sym} 1220 640 0 1 {name=l49 lab=VSS}
C {devices/lab_pin.sym} 1620 670 1 0 {name=l50 lab=sy}
C {devices/lab_pin.sym} 1580 640 0 0 {name=l51 lab=vc}
C {devices/lab_pin.sym} 1620 610 3 0 {name=l52 lab=VDD}
C {devices/lab_pin.sym} 1620 640 0 1 {name=l53 lab=VDD}
C {devices/lab_pin.sym} 20 990 1 0 {name=l54 lab=sch}
C {devices/lab_pin.sym} -20 960 0 0 {name=l55 lab=vc}
C {devices/lab_pin.sym} 20 930 3 0 {name=l56 lab=sy}
C {devices/lab_pin.sym} 20 960 0 1 {name=l57 lab=VDD}
C {devices/lab_pin.sym} 420 990 1 0 {name=l58 lab=VSS}
C {devices/lab_pin.sym} 380 960 0 0 {name=l59 lab=sch}
C {devices/lab_pin.sym} 420 930 3 0 {name=l60 lab=sy}
C {devices/lab_pin.sym} 420 960 0 1 {name=l61 lab=VDD}
C {devices/lab_pin.sym} 820 930 3 0 {name=l62 lab=RST_N}
C {devices/lab_pin.sym} 780 960 0 0 {name=l63 lab=sch}
C {devices/lab_pin.sym} 820 990 1 0 {name=l64 lab=VSS}
C {devices/lab_pin.sym} 820 960 0 1 {name=l65 lab=VSS}
C {devices/lab_pin.sym} 1220 990 1 0 {name=l66 lab=RST_N}
C {devices/lab_pin.sym} 1180 960 0 0 {name=l67 lab=sch}
C {devices/lab_pin.sym} 1220 930 3 0 {name=l68 lab=VDD}
C {devices/lab_pin.sym} 1220 960 0 1 {name=l69 lab=VDD}
C {devices/lab_pin.sym} 1620 930 3 0 {name=l70 lab=rstb}
C {devices/lab_pin.sym} 1580 960 0 0 {name=l71 lab=RST_N}
C {devices/lab_pin.sym} 1620 990 1 0 {name=l72 lab=VSS}
C {devices/lab_pin.sym} 1620 960 0 1 {name=l73 lab=VSS}
C {devices/lab_pin.sym} 20 1310 1 0 {name=l74 lab=rstb}
C {devices/lab_pin.sym} -20 1280 0 0 {name=l75 lab=RST_N}
C {devices/lab_pin.sym} 20 1250 3 0 {name=l76 lab=VDD}
C {devices/lab_pin.sym} 20 1280 0 1 {name=l77 lab=VDD}
