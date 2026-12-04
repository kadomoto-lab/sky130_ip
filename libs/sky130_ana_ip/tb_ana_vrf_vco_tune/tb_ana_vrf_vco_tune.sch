v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vc0 value=0 savecurrent=false}
C {devices/capa.sym} 800 0 0 0 {name=CL0 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 1200 0 0 0 {name=x0}
C {devices/vsource.sym} 1600 0 0 0 {name=Vc1 value=0.3 savecurrent=false}
C {devices/capa.sym} 2000 0 0 0 {name=CL1 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 2400 0 0 0 {name=x1}
C {devices/vsource.sym} 0 320 0 0 {name=Vc2 value=0.6 savecurrent=false}
C {devices/capa.sym} 400 320 0 0 {name=CL2 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 800 320 0 0 {name=x2}
C {devices/vsource.sym} 1200 320 0 0 {name=Vc3 value=0.8 savecurrent=false}
C {devices/capa.sym} 1600 320 0 0 {name=CL3 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 2000 320 0 0 {name=x3}
C {devices/vsource.sym} 2400 320 0 0 {name=Vc4 value=0.9 savecurrent=false}
C {devices/capa.sym} 0 640 0 0 {name=CL4 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 400 640 0 0 {name=x4}
C {devices/vsource.sym} 800 640 0 0 {name=Vc5 value=1.0 savecurrent=false}
C {devices/capa.sym} 1200 640 0 0 {name=CL5 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 1600 640 0 0 {name=x5}
C {devices/vsource.sym} 2000 640 0 0 {name=Vc6 value=1.1 savecurrent=false}
C {devices/capa.sym} 2400 640 0 0 {name=CL6 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 0 960 0 0 {name=x6}
C {devices/vsource.sym} 400 960 0 0 {name=Vc7 value=1.2 savecurrent=false}
C {devices/capa.sym} 800 960 0 0 {name=CL7 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 1200 960 0 0 {name=x7}
C {devices/vsource.sym} 1600 960 0 0 {name=Vc8 value=1.4 savecurrent=false}
C {devices/capa.sym} 2000 960 0 0 {name=CL8 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 2400 960 0 0 {name=x8}
C {devices/vsource.sym} 0 1280 0 0 {name=Vc9 value=1.6 savecurrent=false}
C {devices/capa.sym} 400 1280 0 0 {name=CL9 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 800 1280 0 0 {name=x9}
C {devices/vsource.sym} 1200 1280 0 0 {name=Vc10 value=1.8 savecurrent=false}
C {devices/capa.sym} 1600 1280 0 0 {name=CL10 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 2000 1280 0 0 {name=x10}
C {devices/vsource.sym} 2400 1280 0 0 {name=Vcs value=1.0 savecurrent=false}
C {devices/vsource.sym} 0 1600 0 0 {name=Vddlo value=1.7 savecurrent=false}
C {devices/capa.sym} 400 1600 0 0 {name=CLlo value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 800 1600 0 0 {name=xlo}
C {devices/vsource.sym} 1200 1600 0 0 {name=Vddhi value=1.9 savecurrent=false}
C {devices/capa.sym} 1600 1600 0 0 {name=CLhi value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 2000 1600 0 0 {name=xhi}
C {devices/code_shown.sym} 0 2240 0 0 {name=s1
only_toplevel=false
value=".tran 10p 800n
.ic v(x0.r0)=0 v(x1.r0)=0 v(x2.r0)=0 v(x3.r0)=0 v(x4.r0)=0 v(x5.r0)=0 v(x6.r0)=0 v(x7.r0)=0 v(x8.r0)=0 v(x9.r0)=0 v(x10.r0)=0 v(xlo.r0)=0 v(xhi.r0)=0"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VC0}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=O0}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -60 3 0 {name=l7 lab=VDD}
C {devices/lab_pin.sym} 1130 0 0 0 {name=l8 lab=VC0}
C {devices/lab_pin.sym} 1270 0 0 1 {name=l9 lab=O0}
C {devices/lab_pin.sym} 1200 60 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 1600 -30 3 0 {name=l11 lab=VC1}
C {devices/lab_pin.sym} 1600 30 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 2000 -30 3 0 {name=l13 lab=O1}
C {devices/lab_pin.sym} 2000 30 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 2400 -60 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 2330 0 0 0 {name=l16 lab=VC1}
C {devices/lab_pin.sym} 2470 0 0 1 {name=l17 lab=O1}
C {devices/lab_pin.sym} 2400 60 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l19 lab=VC2}
C {devices/lab_pin.sym} 0 350 1 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l21 lab=O2}
C {devices/lab_pin.sym} 400 350 1 0 {name=l22 lab=0}
C {devices/lab_pin.sym} 800 260 3 0 {name=l23 lab=VDD}
C {devices/lab_pin.sym} 730 320 0 0 {name=l24 lab=VC2}
C {devices/lab_pin.sym} 870 320 0 1 {name=l25 lab=O2}
C {devices/lab_pin.sym} 800 380 1 0 {name=l26 lab=0}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l27 lab=VC3}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l28 lab=0}
C {devices/lab_pin.sym} 1600 290 3 0 {name=l29 lab=O3}
C {devices/lab_pin.sym} 1600 350 1 0 {name=l30 lab=0}
C {devices/lab_pin.sym} 2000 260 3 0 {name=l31 lab=VDD}
C {devices/lab_pin.sym} 1930 320 0 0 {name=l32 lab=VC3}
C {devices/lab_pin.sym} 2070 320 0 1 {name=l33 lab=O3}
C {devices/lab_pin.sym} 2000 380 1 0 {name=l34 lab=0}
C {devices/lab_pin.sym} 2400 290 3 0 {name=l35 lab=VC4}
C {devices/lab_pin.sym} 2400 350 1 0 {name=l36 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l37 lab=O4}
C {devices/lab_pin.sym} 0 670 1 0 {name=l38 lab=0}
C {devices/lab_pin.sym} 400 580 3 0 {name=l39 lab=VDD}
C {devices/lab_pin.sym} 330 640 0 0 {name=l40 lab=VC4}
C {devices/lab_pin.sym} 470 640 0 1 {name=l41 lab=O4}
C {devices/lab_pin.sym} 400 700 1 0 {name=l42 lab=0}
C {devices/lab_pin.sym} 800 610 3 0 {name=l43 lab=VC5}
C {devices/lab_pin.sym} 800 670 1 0 {name=l44 lab=0}
C {devices/lab_pin.sym} 1200 610 3 0 {name=l45 lab=O5}
C {devices/lab_pin.sym} 1200 670 1 0 {name=l46 lab=0}
C {devices/lab_pin.sym} 1600 580 3 0 {name=l47 lab=VDD}
C {devices/lab_pin.sym} 1530 640 0 0 {name=l48 lab=VC5}
C {devices/lab_pin.sym} 1670 640 0 1 {name=l49 lab=O5}
C {devices/lab_pin.sym} 1600 700 1 0 {name=l50 lab=0}
C {devices/lab_pin.sym} 2000 610 3 0 {name=l51 lab=VC6}
C {devices/lab_pin.sym} 2000 670 1 0 {name=l52 lab=0}
C {devices/lab_pin.sym} 2400 610 3 0 {name=l53 lab=O6}
C {devices/lab_pin.sym} 2400 670 1 0 {name=l54 lab=0}
C {devices/lab_pin.sym} 0 900 3 0 {name=l55 lab=VDD}
C {devices/lab_pin.sym} -70 960 0 0 {name=l56 lab=VC6}
C {devices/lab_pin.sym} 70 960 0 1 {name=l57 lab=O6}
C {devices/lab_pin.sym} 0 1020 1 0 {name=l58 lab=0}
C {devices/lab_pin.sym} 400 930 3 0 {name=l59 lab=VC7}
C {devices/lab_pin.sym} 400 990 1 0 {name=l60 lab=0}
C {devices/lab_pin.sym} 800 930 3 0 {name=l61 lab=O7}
C {devices/lab_pin.sym} 800 990 1 0 {name=l62 lab=0}
C {devices/lab_pin.sym} 1200 900 3 0 {name=l63 lab=VDD}
C {devices/lab_pin.sym} 1130 960 0 0 {name=l64 lab=VC7}
C {devices/lab_pin.sym} 1270 960 0 1 {name=l65 lab=O7}
C {devices/lab_pin.sym} 1200 1020 1 0 {name=l66 lab=0}
C {devices/lab_pin.sym} 1600 930 3 0 {name=l67 lab=VC8}
C {devices/lab_pin.sym} 1600 990 1 0 {name=l68 lab=0}
C {devices/lab_pin.sym} 2000 930 3 0 {name=l69 lab=O8}
C {devices/lab_pin.sym} 2000 990 1 0 {name=l70 lab=0}
C {devices/lab_pin.sym} 2400 900 3 0 {name=l71 lab=VDD}
C {devices/lab_pin.sym} 2330 960 0 0 {name=l72 lab=VC8}
C {devices/lab_pin.sym} 2470 960 0 1 {name=l73 lab=O8}
C {devices/lab_pin.sym} 2400 1020 1 0 {name=l74 lab=0}
C {devices/lab_pin.sym} 0 1250 3 0 {name=l75 lab=VC9}
C {devices/lab_pin.sym} 0 1310 1 0 {name=l76 lab=0}
C {devices/lab_pin.sym} 400 1250 3 0 {name=l77 lab=O9}
C {devices/lab_pin.sym} 400 1310 1 0 {name=l78 lab=0}
C {devices/lab_pin.sym} 800 1220 3 0 {name=l79 lab=VDD}
C {devices/lab_pin.sym} 730 1280 0 0 {name=l80 lab=VC9}
C {devices/lab_pin.sym} 870 1280 0 1 {name=l81 lab=O9}
C {devices/lab_pin.sym} 800 1340 1 0 {name=l82 lab=0}
C {devices/lab_pin.sym} 1200 1250 3 0 {name=l83 lab=VC10}
C {devices/lab_pin.sym} 1200 1310 1 0 {name=l84 lab=0}
C {devices/lab_pin.sym} 1600 1250 3 0 {name=l85 lab=O10}
C {devices/lab_pin.sym} 1600 1310 1 0 {name=l86 lab=0}
C {devices/lab_pin.sym} 2000 1220 3 0 {name=l87 lab=VDD}
C {devices/lab_pin.sym} 1930 1280 0 0 {name=l88 lab=VC10}
C {devices/lab_pin.sym} 2070 1280 0 1 {name=l89 lab=O10}
C {devices/lab_pin.sym} 2000 1340 1 0 {name=l90 lab=0}
C {devices/lab_pin.sym} 2400 1250 3 0 {name=l91 lab=VCS}
C {devices/lab_pin.sym} 2400 1310 1 0 {name=l92 lab=0}
C {devices/lab_pin.sym} 0 1570 3 0 {name=l93 lab=VDDlo}
C {devices/lab_pin.sym} 0 1630 1 0 {name=l94 lab=0}
C {devices/lab_pin.sym} 400 1570 3 0 {name=l95 lab=Olo}
C {devices/lab_pin.sym} 400 1630 1 0 {name=l96 lab=0}
C {devices/lab_pin.sym} 800 1540 3 0 {name=l97 lab=VDDlo}
C {devices/lab_pin.sym} 730 1600 0 0 {name=l98 lab=VCS}
C {devices/lab_pin.sym} 870 1600 0 1 {name=l99 lab=Olo}
C {devices/lab_pin.sym} 800 1660 1 0 {name=l100 lab=0}
C {devices/lab_pin.sym} 1200 1570 3 0 {name=l101 lab=VDDhi}
C {devices/lab_pin.sym} 1200 1630 1 0 {name=l102 lab=0}
C {devices/lab_pin.sym} 1600 1570 3 0 {name=l103 lab=Ohi}
C {devices/lab_pin.sym} 1600 1630 1 0 {name=l104 lab=0}
C {devices/lab_pin.sym} 2000 1540 3 0 {name=l105 lab=VDDhi}
C {devices/lab_pin.sym} 1930 1600 0 0 {name=l106 lab=VCS}
C {devices/lab_pin.sym} 2070 1600 0 1 {name=l107 lab=Ohi}
C {devices/lab_pin.sym} 2000 1660 1 0 {name=l108 lab=0}
