v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdds value="PWL(0 0 10n 0 1010n 1.8)" savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vddf value="PWL(0 0 10n 0 11n 1.8)" savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vc value=0.9 savecurrent=false}
C {devices/capa.sym} 1200 0 0 0 {name=CLs0 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 0 320 0 0 {name=xs0}
C {devices/capa.sym} 400 320 0 0 {name=CLsm value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 800 320 0 0 {name=xsm}
C {devices/capa.sym} 1200 320 0 0 {name=CLsv value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 0 640 0 0 {name=xsv}
C {devices/capa.sym} 400 640 0 0 {name=CLf0 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 800 640 0 0 {name=xf0}
C {devices/capa.sym} 1200 640 0 0 {name=CLfm value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 0 960 0 0 {name=xfm}
C {devices/capa.sym} 400 960 0 0 {name=CLfv value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 800 960 0 0 {name=xfv}
C {devices/code_shown.sym} 0 1600 0 0 {name=s1 only_toplevel=false value=".tran 20p 2u"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDDS}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VDDF}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VC09}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=Os0}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 0 260 3 0 {name=l9 lab=VDDS}
C {devices/lab_pin.sym} -70 320 0 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 70 320 0 1 {name=l11 lab=Os0}
C {devices/lab_pin.sym} 0 380 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l13 lab=Osm}
C {devices/lab_pin.sym} 400 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 800 260 3 0 {name=l15 lab=VDDS}
C {devices/lab_pin.sym} 730 320 0 0 {name=l16 lab=VC09}
C {devices/lab_pin.sym} 870 320 0 1 {name=l17 lab=Osm}
C {devices/lab_pin.sym} 800 380 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l19 lab=Osv}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 0 580 3 0 {name=l21 lab=VDDS}
C {devices/lab_pin.sym} -70 640 0 0 {name=l22 lab=VDDS}
C {devices/lab_pin.sym} 70 640 0 1 {name=l23 lab=Osv}
C {devices/lab_pin.sym} 0 700 1 0 {name=l24 lab=0}
C {devices/lab_pin.sym} 400 610 3 0 {name=l25 lab=Of0}
C {devices/lab_pin.sym} 400 670 1 0 {name=l26 lab=0}
C {devices/lab_pin.sym} 800 580 3 0 {name=l27 lab=VDDF}
C {devices/lab_pin.sym} 730 640 0 0 {name=l28 lab=0}
C {devices/lab_pin.sym} 870 640 0 1 {name=l29 lab=Of0}
C {devices/lab_pin.sym} 800 700 1 0 {name=l30 lab=0}
C {devices/lab_pin.sym} 1200 610 3 0 {name=l31 lab=Ofm}
C {devices/lab_pin.sym} 1200 670 1 0 {name=l32 lab=0}
C {devices/lab_pin.sym} 0 900 3 0 {name=l33 lab=VDDF}
C {devices/lab_pin.sym} -70 960 0 0 {name=l34 lab=VC09}
C {devices/lab_pin.sym} 70 960 0 1 {name=l35 lab=Ofm}
C {devices/lab_pin.sym} 0 1020 1 0 {name=l36 lab=0}
C {devices/lab_pin.sym} 400 930 3 0 {name=l37 lab=Ofv}
C {devices/lab_pin.sym} 400 990 1 0 {name=l38 lab=0}
C {devices/lab_pin.sym} 800 900 3 0 {name=l39 lab=VDDF}
C {devices/lab_pin.sym} 730 960 0 0 {name=l40 lab=VDDF}
C {devices/lab_pin.sym} 870 960 0 1 {name=l41 lab=Ofv}
C {devices/lab_pin.sym} 800 1020 1 0 {name=l42 lab=0}
