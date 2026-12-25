v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/iopin.sym} -160 0 0 0 {name=p1 lab=VDD}
C {devices/iopin.sym} -160 30 0 0 {name=p2 lab=VSS}
C {devices/ipin.sym} -300 60 0 0 {name=p3 lab=EN}
C {devices/opin.sym} -160 90 0 0 {name=p4 lab=CLK}
C {sky130_fd_pr/nfet_01v8.sym} 0 0 0 0 {name=XEN nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.5 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 0 0 0 {name=XEP nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 0 0 0 {name=MSL nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 0 0 0 {name=MSB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 1600 0 0 0 {name=RL0 L=60 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 2000 0 0 0 {name=RL1 L=60 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 0 320 0 0 {name=RL2 L=60 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 400 320 0 0 {name=RL3 L=60 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 800 320 0 0 {name=RL4 L=60 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/cap_mim_m3_1.sym} 1200 320 0 0 {name=CFH model=cap_mim_m3_1 W=24.5 L=24.5 MF=1 spiceprefix=X}
C {sky130_fd_pr/cap_mim_m3_1.sym} 1600 320 0 0 {name=CFL model=cap_mim_m3_1 W=24.5 L=24.5 MF=1 spiceprefix=X}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 2000 320 0 0 {name=RBI L=42 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/nfet_01v8.sym} 0 640 0 0 {name=MNB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=1 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_ana_ip/ana_rosc_cmp/ana_rosc_cmp.sym} 400 640 0 0 {name=XC}
C {sky130_fd_pr/nfet_01v8.sym} 800 640 0 0 {name=XNNA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.5 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 640 0 0 {name=XNNB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.5 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 640 0 0 {name=XNPA nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 2000 640 0 0 {name=XNPB nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 960 0 0 {name=XCBN nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=0.5 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 960 0 0 {name=XCBP nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 800 960 0 0 {name=MTH1 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=nfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 1200 960 0 0 {name=MTH1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.35 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8_lvt.sym} 1600 960 0 0 {name=MTH2 nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=nfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8_lvt.sym} 2000 960 0 0 {name=MTH2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.35 model=pfet_01v8_lvt as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 0 1280 0 0 {name=XD1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 400 1280 0 0 {name=XD1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 800 1280 0 0 {name=XD2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1200 1280 0 0 {name=XD2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 1600 1280 0 0 {name=RTX L=147.5 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/res_high_po_0p35.sym} 2000 1280 0 0 {name=RTH L=367 model=res_high_po_0p35 spiceprefix=X mult=1}
C {sky130_fd_pr/cap_mim_m3_1.sym} 0 1600 0 0 {name=CT model=cap_mim_m3_1 W=31.6 L=31.6 MF=1 spiceprefix=X}
C {sky130_fd_pr/nfet_01v8.sym} 400 1600 0 0 {name=XO1N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=1 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 800 1600 0 0 {name=XO1P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/nfet_01v8.sym} 1200 1600 0 0 {name=XO2N nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=2 L=0.15 model=nfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/pfet_01v8.sym} 1600 1600 0 0 {name=XO2P nf=1 ad="'int((nf+1)/2) * W/nf * 0.29'" pd="'2*int((nf+1)/2) * (W/nf + 0.29)'" ps="'2*int((nf+2)/2) * (W/nf + 0.29)'" nrd="'0.29 / W'" nrs="'0.29 / W'" sa=0 sb=0 sd=0 mult=1 spiceprefix=X W=4 L=0.15 model=pfet_01v8 as="'int((nf+2)/2) * W/nf * 0.29'"}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 2000 1600 0 0 {name=RDUM L=30 model=res_xhigh_po_0p35 spiceprefix=X mult=1}
C {devices/lab_pin.sym} 20 -30 3 0 {name=l1 lab=enb}
C {devices/lab_pin.sym} -20 0 0 0 {name=l2 lab=EN}
C {devices/lab_pin.sym} 20 30 1 0 {name=l3 lab=VSS}
C {devices/lab_pin.sym} 20 0 0 1 {name=l4 lab=VSS}
C {devices/lab_pin.sym} 420 30 1 0 {name=l5 lab=enb}
C {devices/lab_pin.sym} 380 0 0 0 {name=l6 lab=EN}
C {devices/lab_pin.sym} 420 -30 3 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 420 0 0 1 {name=l8 lab=VDD}
C {devices/lab_pin.sym} 820 30 1 0 {name=l9 lab=lt}
C {devices/lab_pin.sym} 780 0 0 0 {name=l10 lab=enb}
C {devices/lab_pin.sym} 820 -30 3 0 {name=l11 lab=VDD}
C {devices/lab_pin.sym} 820 0 0 1 {name=l12 lab=VDD}
C {devices/lab_pin.sym} 1220 30 1 0 {name=l13 lab=bt}
C {devices/lab_pin.sym} 1180 0 0 0 {name=l14 lab=enb}
C {devices/lab_pin.sym} 1220 -30 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 1220 0 0 1 {name=l16 lab=VDD}
C {devices/lab_pin.sym} 1600 30 1 0 {name=l17 lab=l4}
C {devices/lab_pin.sym} 1600 -30 3 0 {name=l18 lab=lt}
C {devices/lab_pin.sym} 1580 0 0 0 {name=l19 lab=VSS}
C {devices/lab_pin.sym} 2000 30 1 0 {name=l20 lab=vh}
C {devices/lab_pin.sym} 2000 -30 3 0 {name=l21 lab=l4}
C {devices/lab_pin.sym} 1980 0 0 0 {name=l22 lab=VSS}
C {devices/lab_pin.sym} 0 350 1 0 {name=l23 lab=vl}
C {devices/lab_pin.sym} 0 290 3 0 {name=l24 lab=vh}
C {devices/lab_pin.sym} -20 320 0 0 {name=l25 lab=VSS}
C {devices/lab_pin.sym} 400 350 1 0 {name=l26 lab=l1}
C {devices/lab_pin.sym} 400 290 3 0 {name=l27 lab=vl}
C {devices/lab_pin.sym} 380 320 0 0 {name=l28 lab=VSS}
C {devices/lab_pin.sym} 800 350 1 0 {name=l29 lab=VSS}
C {devices/lab_pin.sym} 800 290 3 0 {name=l30 lab=l1}
C {devices/lab_pin.sym} 780 320 0 0 {name=l31 lab=VSS}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l32 lab=vh}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l33 lab=VSS}
C {devices/lab_pin.sym} 1600 290 3 0 {name=l34 lab=vl}
C {devices/lab_pin.sym} 1600 350 1 0 {name=l35 lab=VSS}
C {devices/lab_pin.sym} 2000 350 1 0 {name=l36 lab=ibn}
C {devices/lab_pin.sym} 2000 290 3 0 {name=l37 lab=bt}
C {devices/lab_pin.sym} 1980 320 0 0 {name=l38 lab=VSS}
C {devices/lab_pin.sym} 20 610 3 0 {name=l39 lab=ibn}
C {devices/lab_pin.sym} -20 640 0 0 {name=l40 lab=ibn}
C {devices/lab_pin.sym} 20 670 1 0 {name=l41 lab=VSS}
C {devices/lab_pin.sym} 20 640 0 1 {name=l42 lab=VSS}
C {devices/lab_pin.sym} 400 570 3 0 {name=l43 lab=VDD}
C {devices/lab_pin.sym} 400 710 1 0 {name=l44 lab=VSS}
C {devices/lab_pin.sym} 340 610 0 0 {name=l45 lab=vc}
C {devices/lab_pin.sym} 340 630 0 0 {name=l46 lab=vth}
C {devices/lab_pin.sym} 340 650 0 0 {name=l47 lab=ibn}
C {devices/lab_pin.sym} 340 670 0 0 {name=l48 lab=EN}
C {devices/lab_pin.sym} 460 640 0 1 {name=l49 lab=cmp}
C {devices/lab_pin.sym} 820 610 3 0 {name=l50 lab=chg}
C {devices/lab_pin.sym} 780 640 0 0 {name=l51 lab=cmp}
C {devices/lab_pin.sym} 820 670 1 0 {name=l52 lab=VSS}
C {devices/lab_pin.sym} 820 640 0 1 {name=l53 lab=VSS}
C {devices/lab_pin.sym} 1220 610 3 0 {name=l54 lab=chg}
C {devices/lab_pin.sym} 1180 640 0 0 {name=l55 lab=enb}
C {devices/lab_pin.sym} 1220 670 1 0 {name=l56 lab=VSS}
C {devices/lab_pin.sym} 1220 640 0 1 {name=l57 lab=VSS}
C {devices/lab_pin.sym} 1620 670 1 0 {name=l58 lab=xn_m}
C {devices/lab_pin.sym} 1580 640 0 0 {name=l59 lab=cmp}
C {devices/lab_pin.sym} 1620 610 3 0 {name=l60 lab=VDD}
C {devices/lab_pin.sym} 1620 640 0 1 {name=l61 lab=VDD}
C {devices/lab_pin.sym} 2020 670 1 0 {name=l62 lab=chg}
C {devices/lab_pin.sym} 1980 640 0 0 {name=l63 lab=enb}
C {devices/lab_pin.sym} 2020 610 3 0 {name=l64 lab=xn_m}
C {devices/lab_pin.sym} 2020 640 0 1 {name=l65 lab=VDD}
C {devices/lab_pin.sym} 20 930 3 0 {name=l66 lab=chgb}
C {devices/lab_pin.sym} -20 960 0 0 {name=l67 lab=chg}
C {devices/lab_pin.sym} 20 990 1 0 {name=l68 lab=VSS}
C {devices/lab_pin.sym} 20 960 0 1 {name=l69 lab=VSS}
C {devices/lab_pin.sym} 420 990 1 0 {name=l70 lab=chgb}
C {devices/lab_pin.sym} 380 960 0 0 {name=l71 lab=chg}
C {devices/lab_pin.sym} 420 930 3 0 {name=l72 lab=VDD}
C {devices/lab_pin.sym} 420 960 0 1 {name=l73 lab=VDD}
C {devices/lab_pin.sym} 820 930 3 0 {name=l74 lab=vth}
C {devices/lab_pin.sym} 780 960 0 0 {name=l75 lab=chg}
C {devices/lab_pin.sym} 820 990 1 0 {name=l76 lab=vh}
C {devices/lab_pin.sym} 820 960 0 1 {name=l77 lab=VSS}
C {devices/lab_pin.sym} 1220 990 1 0 {name=l78 lab=vth}
C {devices/lab_pin.sym} 1180 960 0 0 {name=l79 lab=chgb}
C {devices/lab_pin.sym} 1220 930 3 0 {name=l80 lab=vh}
C {devices/lab_pin.sym} 1220 960 0 1 {name=l81 lab=VDD}
C {devices/lab_pin.sym} 1620 930 3 0 {name=l82 lab=vth}
C {devices/lab_pin.sym} 1580 960 0 0 {name=l83 lab=chgb}
C {devices/lab_pin.sym} 1620 990 1 0 {name=l84 lab=vl}
C {devices/lab_pin.sym} 1620 960 0 1 {name=l85 lab=VSS}
C {devices/lab_pin.sym} 2020 990 1 0 {name=l86 lab=vth}
C {devices/lab_pin.sym} 1980 960 0 0 {name=l87 lab=chg}
C {devices/lab_pin.sym} 2020 930 3 0 {name=l88 lab=vl}
C {devices/lab_pin.sym} 2020 960 0 1 {name=l89 lab=VDD}
C {devices/lab_pin.sym} 20 1250 3 0 {name=l90 lab=drvb}
C {devices/lab_pin.sym} -20 1280 0 0 {name=l91 lab=chg}
C {devices/lab_pin.sym} 20 1310 1 0 {name=l92 lab=VSS}
C {devices/lab_pin.sym} 20 1280 0 1 {name=l93 lab=VSS}
C {devices/lab_pin.sym} 420 1310 1 0 {name=l94 lab=drvb}
C {devices/lab_pin.sym} 380 1280 0 0 {name=l95 lab=chg}
C {devices/lab_pin.sym} 420 1250 3 0 {name=l96 lab=VDD}
C {devices/lab_pin.sym} 420 1280 0 1 {name=l97 lab=VDD}
C {devices/lab_pin.sym} 820 1250 3 0 {name=l98 lab=rm}
C {devices/lab_pin.sym} 780 1280 0 0 {name=l99 lab=drvb}
C {devices/lab_pin.sym} 820 1310 1 0 {name=l100 lab=VSS}
C {devices/lab_pin.sym} 820 1280 0 1 {name=l101 lab=VSS}
C {devices/lab_pin.sym} 1220 1310 1 0 {name=l102 lab=rm}
C {devices/lab_pin.sym} 1180 1280 0 0 {name=l103 lab=drvb}
C {devices/lab_pin.sym} 1220 1250 3 0 {name=l104 lab=VDD}
C {devices/lab_pin.sym} 1220 1280 0 1 {name=l105 lab=VDD}
C {devices/lab_pin.sym} 1600 1310 1 0 {name=l106 lab=vc}
C {devices/lab_pin.sym} 1600 1250 3 0 {name=l107 lab=rm}
C {devices/lab_pin.sym} 1580 1280 0 0 {name=l108 lab=VSS}
C {devices/lab_pin.sym} 2000 1310 1 0 {name=l109 lab=vc}
C {devices/lab_pin.sym} 2000 1250 3 0 {name=l110 lab=rm}
C {devices/lab_pin.sym} 1980 1280 0 0 {name=l111 lab=VSS}
C {devices/lab_pin.sym} 0 1570 3 0 {name=l112 lab=vc}
C {devices/lab_pin.sym} 0 1630 1 0 {name=l113 lab=VSS}
C {devices/lab_pin.sym} 420 1570 3 0 {name=l114 lab=ob}
C {devices/lab_pin.sym} 380 1600 0 0 {name=l115 lab=chg}
C {devices/lab_pin.sym} 420 1630 1 0 {name=l116 lab=VSS}
C {devices/lab_pin.sym} 420 1600 0 1 {name=l117 lab=VSS}
C {devices/lab_pin.sym} 820 1630 1 0 {name=l118 lab=ob}
C {devices/lab_pin.sym} 780 1600 0 0 {name=l119 lab=chg}
C {devices/lab_pin.sym} 820 1570 3 0 {name=l120 lab=VDD}
C {devices/lab_pin.sym} 820 1600 0 1 {name=l121 lab=VDD}
C {devices/lab_pin.sym} 1220 1570 3 0 {name=l122 lab=CLK}
C {devices/lab_pin.sym} 1180 1600 0 0 {name=l123 lab=ob}
C {devices/lab_pin.sym} 1220 1630 1 0 {name=l124 lab=VSS}
C {devices/lab_pin.sym} 1220 1600 0 1 {name=l125 lab=VSS}
C {devices/lab_pin.sym} 1620 1630 1 0 {name=l126 lab=CLK}
C {devices/lab_pin.sym} 1580 1600 0 0 {name=l127 lab=ob}
C {devices/lab_pin.sym} 1620 1570 3 0 {name=l128 lab=VDD}
C {devices/lab_pin.sym} 1620 1600 0 1 {name=l129 lab=VDD}
C {devices/lab_pin.sym} 2000 1630 1 0 {name=l130 lab=VSS}
C {devices/lab_pin.sym} 2000 1570 3 0 {name=l131 lab=VSS}
C {devices/lab_pin.sym} 1980 1600 0 0 {name=l132 lab=VSS}
