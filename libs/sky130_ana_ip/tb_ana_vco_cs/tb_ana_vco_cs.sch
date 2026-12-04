v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vdd1 value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vdd17 value=1.7 savecurrent=false}
C {devices/vsource.sym} 1200 0 0 0 {name=Vdd19 value=1.9 savecurrent=false}
C {devices/vsource.sym} 1600 0 0 0 {name=Vc10 value=1.0 savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vc0 value=0.6 savecurrent=false}
C {devices/capa.sym} 400 320 0 0 {name=CL0 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 800 320 0 0 {name=x0}
C {devices/vsource.sym} 1200 320 0 0 {name=Vc1 value=0.9 savecurrent=false}
C {devices/capa.sym} 1600 320 0 0 {name=CL1 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 0 640 0 0 {name=x1}
C {devices/vsource.sym} 400 640 0 0 {name=Vc2 value=1.1 savecurrent=false}
C {devices/capa.sym} 800 640 0 0 {name=CL2 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 1200 640 0 0 {name=x2}
C {devices/vsource.sym} 1600 640 0 0 {name=Vc3 value=1.6 savecurrent=false}
C {devices/capa.sym} 0 960 0 0 {name=CL3 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 400 960 0 0 {name=x3}
C {devices/capa.sym} 800 960 0 0 {name=CL4 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 1200 960 0 0 {name=x4}
C {devices/capa.sym} 1600 960 0 0 {name=CL5 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 0 1280 0 0 {name=x5}
C {devices/capa.sym} 400 1280 0 0 {name=CL6 value=20f m=1}
C {sky130_ana_ip/ana_vco_cs/ana_vco_cs.sym} 800 1280 0 0 {name=x6}
C {devices/code_shown.sym} 0 1920 0 0 {name=s1
only_toplevel=false
value=".tran 10p 600n
.ic v(x0.r0)=0 v(x1.r0)=0 v(x2.r0)=0 v(x3.r0)=0 v(x4.r0)=0 v(x5.r0)=0 v(x6.r0)=0
.save all"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VDD1}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VDD17}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=VDD19}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 1600 -30 3 0 {name=l9 lab=VC10}
C {devices/lab_pin.sym} 1600 30 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l11 lab=VC0}
C {devices/lab_pin.sym} 0 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l13 lab=O0}
C {devices/lab_pin.sym} 400 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 800 260 3 0 {name=l15 lab=VDD}
C {devices/lab_pin.sym} 730 320 0 0 {name=l16 lab=VC0}
C {devices/lab_pin.sym} 870 320 0 1 {name=l17 lab=O0}
C {devices/lab_pin.sym} 800 380 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l19 lab=VC1}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 1600 290 3 0 {name=l21 lab=O1}
C {devices/lab_pin.sym} 1600 350 1 0 {name=l22 lab=0}
C {devices/lab_pin.sym} 0 580 3 0 {name=l23 lab=VDD1}
C {devices/lab_pin.sym} -70 640 0 0 {name=l24 lab=VC1}
C {devices/lab_pin.sym} 70 640 0 1 {name=l25 lab=O1}
C {devices/lab_pin.sym} 0 700 1 0 {name=l26 lab=0}
C {devices/lab_pin.sym} 400 610 3 0 {name=l27 lab=VC2}
C {devices/lab_pin.sym} 400 670 1 0 {name=l28 lab=0}
C {devices/lab_pin.sym} 800 610 3 0 {name=l29 lab=O2}
C {devices/lab_pin.sym} 800 670 1 0 {name=l30 lab=0}
C {devices/lab_pin.sym} 1200 580 3 0 {name=l31 lab=VDD}
C {devices/lab_pin.sym} 1130 640 0 0 {name=l32 lab=VC2}
C {devices/lab_pin.sym} 1270 640 0 1 {name=l33 lab=O2}
C {devices/lab_pin.sym} 1200 700 1 0 {name=l34 lab=0}
C {devices/lab_pin.sym} 1600 610 3 0 {name=l35 lab=VC3}
C {devices/lab_pin.sym} 1600 670 1 0 {name=l36 lab=0}
C {devices/lab_pin.sym} 0 930 3 0 {name=l37 lab=O3}
C {devices/lab_pin.sym} 0 990 1 0 {name=l38 lab=0}
C {devices/lab_pin.sym} 400 900 3 0 {name=l39 lab=VDD}
C {devices/lab_pin.sym} 330 960 0 0 {name=l40 lab=VC3}
C {devices/lab_pin.sym} 470 960 0 1 {name=l41 lab=O3}
C {devices/lab_pin.sym} 400 1020 1 0 {name=l42 lab=0}
C {devices/lab_pin.sym} 800 930 3 0 {name=l43 lab=O4}
C {devices/lab_pin.sym} 800 990 1 0 {name=l44 lab=0}
C {devices/lab_pin.sym} 1200 900 3 0 {name=l45 lab=VDD}
C {devices/lab_pin.sym} 1130 960 0 0 {name=l46 lab=VC10}
C {devices/lab_pin.sym} 1270 960 0 1 {name=l47 lab=O4}
C {devices/lab_pin.sym} 1200 1020 1 0 {name=l48 lab=0}
C {devices/lab_pin.sym} 1600 930 3 0 {name=l49 lab=O5}
C {devices/lab_pin.sym} 1600 990 1 0 {name=l50 lab=0}
C {devices/lab_pin.sym} 0 1220 3 0 {name=l51 lab=VDD17}
C {devices/lab_pin.sym} -70 1280 0 0 {name=l52 lab=VC10}
C {devices/lab_pin.sym} 70 1280 0 1 {name=l53 lab=O5}
C {devices/lab_pin.sym} 0 1340 1 0 {name=l54 lab=0}
C {devices/lab_pin.sym} 400 1250 3 0 {name=l55 lab=O6}
C {devices/lab_pin.sym} 400 1310 1 0 {name=l56 lab=0}
C {devices/lab_pin.sym} 800 1220 3 0 {name=l57 lab=VDD19}
C {devices/lab_pin.sym} 730 1280 0 0 {name=l58 lab=VC10}
C {devices/lab_pin.sym} 870 1280 0 1 {name=l59 lab=O6}
C {devices/lab_pin.sym} 800 1340 1 0 {name=l60 lab=0}
