v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vr100 value="PULSE(0 1.8 5e-09 50p 50p 5e-09 1e-08)" savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vr80 value="PULSE(0 1.8 5e-09 50p 50p 6.25e-09 1.25e-08)" savecurrent=false}
C {devices/vsource.sym} 1200 0 0 0 {name=Vf1 value="PULSE(0 1.8 6e-09 50p 50p 5e-09 1e-08)" savecurrent=false}
C {devices/vsource.sym} 1600 0 0 0 {name=Vf5 value="PULSE(0 1.8 1e-08 50p 50p 5e-09 1e-08)" savecurrent=false}
C {devices/vsource.sym} 2000 0 0 0 {name=Vf9 value="PULSE(0 1.8 1.4e-08 50p 50p 5e-09 1e-08)" savecurrent=false}
C {devices/vsource.sym} 2400 0 0 0 {name=Vf95 value="PULSE(0 1.8 1.45e-08 50p 50p 5e-09 1e-08)" savecurrent=false}
C {devices/vsource.sym} 0 320 0 0 {name=Vf98 value="PULSE(0 1.8 1.48e-08 50p 50p 5e-09 1e-08)" savecurrent=false}
C {devices/capa.sym} 400 320 0 0 {name=CUsim value=20f m=1}
C {devices/capa.sym} 800 320 0 0 {name=CDsim value=20f m=1}
C {sky130_ana_ip/ana_pfd/ana_pfd.sym} 1200 320 0 0 {name=xsim}
C {devices/capa.sym} 1600 320 0 0 {name=CUfup value=20f m=1}
C {devices/capa.sym} 2000 320 0 0 {name=CDfup value=20f m=1}
C {sky130_ana_ip/ana_pfd/ana_pfd.sym} 2400 320 0 0 {name=xfup}
C {devices/capa.sym} 0 640 0 0 {name=CUfdn value=20f m=1}
C {devices/capa.sym} 400 640 0 0 {name=CDfdn value=20f m=1}
C {sky130_ana_ip/ana_pfd/ana_pfd.sym} 800 640 0 0 {name=xfdn}
C {devices/capa.sym} 1200 640 0 0 {name=CUnfb value=20f m=1}
C {devices/capa.sym} 1600 640 0 0 {name=CDnfb value=20f m=1}
C {sky130_ana_ip/ana_pfd/ana_pfd.sym} 2000 640 0 0 {name=xnfb}
C {devices/capa.sym} 2400 640 0 0 {name=CUnrf value=20f m=1}
C {devices/capa.sym} 0 960 0 0 {name=CDnrf value=20f m=1}
C {sky130_ana_ip/ana_pfd/ana_pfd.sym} 400 960 0 0 {name=xnrf}
C {devices/capa.sym} 800 960 0 0 {name=CUd1 value=20f m=1}
C {devices/capa.sym} 1200 960 0 0 {name=CDd1 value=20f m=1}
C {sky130_ana_ip/ana_pfd/ana_pfd.sym} 1600 960 0 0 {name=xd1}
C {devices/capa.sym} 2000 960 0 0 {name=CUd5 value=20f m=1}
C {devices/capa.sym} 2400 960 0 0 {name=CDd5 value=20f m=1}
C {sky130_ana_ip/ana_pfd/ana_pfd.sym} 0 1280 0 0 {name=xd5}
C {devices/capa.sym} 400 1280 0 0 {name=CUd9 value=20f m=1}
C {devices/capa.sym} 800 1280 0 0 {name=CDd9 value=20f m=1}
C {sky130_ana_ip/ana_pfd/ana_pfd.sym} 1200 1280 0 0 {name=xd9}
C {devices/capa.sym} 1600 1280 0 0 {name=CUd95 value=20f m=1}
C {devices/capa.sym} 2000 1280 0 0 {name=CDd95 value=20f m=1}
C {sky130_ana_ip/ana_pfd/ana_pfd.sym} 2400 1280 0 0 {name=xd95}
C {devices/capa.sym} 0 1600 0 0 {name=CUd98 value=20f m=1}
C {devices/capa.sym} 400 1600 0 0 {name=CDd98 value=20f m=1}
C {sky130_ana_ip/ana_pfd/ana_pfd.sym} 800 1600 0 0 {name=xd98}
C {devices/code_shown.sym} 0 2240 0 0 {name=s1 only_toplevel=false value=".tran 5p 300n"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=R100}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=R80}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=F1}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 1600 -30 3 0 {name=l9 lab=F5}
C {devices/lab_pin.sym} 1600 30 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 2000 -30 3 0 {name=l11 lab=F9}
C {devices/lab_pin.sym} 2000 30 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 2400 -30 3 0 {name=l13 lab=F95}
C {devices/lab_pin.sym} 2400 30 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l15 lab=F98}
C {devices/lab_pin.sym} 0 350 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l17 lab=Usim}
C {devices/lab_pin.sym} 400 350 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l19 lab=Dsim}
C {devices/lab_pin.sym} 800 350 1 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 1200 260 3 0 {name=l21 lab=VDD}
C {devices/lab_pin.sym} 1140 310 0 0 {name=l22 lab=R100}
C {devices/lab_pin.sym} 1140 330 0 0 {name=l23 lab=R100}
C {devices/lab_pin.sym} 1260 310 0 1 {name=l24 lab=Usim}
C {devices/lab_pin.sym} 1260 330 0 1 {name=l25 lab=Dsim}
C {devices/lab_pin.sym} 1200 380 1 0 {name=l26 lab=0}
C {devices/lab_pin.sym} 1600 290 3 0 {name=l27 lab=Ufup}
C {devices/lab_pin.sym} 1600 350 1 0 {name=l28 lab=0}
C {devices/lab_pin.sym} 2000 290 3 0 {name=l29 lab=Dfup}
C {devices/lab_pin.sym} 2000 350 1 0 {name=l30 lab=0}
C {devices/lab_pin.sym} 2400 260 3 0 {name=l31 lab=VDD}
C {devices/lab_pin.sym} 2340 310 0 0 {name=l32 lab=R100}
C {devices/lab_pin.sym} 2340 330 0 0 {name=l33 lab=R80}
C {devices/lab_pin.sym} 2460 310 0 1 {name=l34 lab=Ufup}
C {devices/lab_pin.sym} 2460 330 0 1 {name=l35 lab=Dfup}
C {devices/lab_pin.sym} 2400 380 1 0 {name=l36 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l37 lab=Ufdn}
C {devices/lab_pin.sym} 0 670 1 0 {name=l38 lab=0}
C {devices/lab_pin.sym} 400 610 3 0 {name=l39 lab=Dfdn}
C {devices/lab_pin.sym} 400 670 1 0 {name=l40 lab=0}
C {devices/lab_pin.sym} 800 580 3 0 {name=l41 lab=VDD}
C {devices/lab_pin.sym} 740 630 0 0 {name=l42 lab=R80}
C {devices/lab_pin.sym} 740 650 0 0 {name=l43 lab=R100}
C {devices/lab_pin.sym} 860 630 0 1 {name=l44 lab=Ufdn}
C {devices/lab_pin.sym} 860 650 0 1 {name=l45 lab=Dfdn}
C {devices/lab_pin.sym} 800 700 1 0 {name=l46 lab=0}
C {devices/lab_pin.sym} 1200 610 3 0 {name=l47 lab=Unfb}
C {devices/lab_pin.sym} 1200 670 1 0 {name=l48 lab=0}
C {devices/lab_pin.sym} 1600 610 3 0 {name=l49 lab=Dnfb}
C {devices/lab_pin.sym} 1600 670 1 0 {name=l50 lab=0}
C {devices/lab_pin.sym} 2000 580 3 0 {name=l51 lab=VDD}
C {devices/lab_pin.sym} 1940 630 0 0 {name=l52 lab=R100}
C {devices/lab_pin.sym} 1940 650 0 0 {name=l53 lab=0}
C {devices/lab_pin.sym} 2060 630 0 1 {name=l54 lab=Unfb}
C {devices/lab_pin.sym} 2060 650 0 1 {name=l55 lab=Dnfb}
C {devices/lab_pin.sym} 2000 700 1 0 {name=l56 lab=0}
C {devices/lab_pin.sym} 2400 610 3 0 {name=l57 lab=Unrf}
C {devices/lab_pin.sym} 2400 670 1 0 {name=l58 lab=0}
C {devices/lab_pin.sym} 0 930 3 0 {name=l59 lab=Dnrf}
C {devices/lab_pin.sym} 0 990 1 0 {name=l60 lab=0}
C {devices/lab_pin.sym} 400 900 3 0 {name=l61 lab=VDD}
C {devices/lab_pin.sym} 340 950 0 0 {name=l62 lab=0}
C {devices/lab_pin.sym} 340 970 0 0 {name=l63 lab=R100}
C {devices/lab_pin.sym} 460 950 0 1 {name=l64 lab=Unrf}
C {devices/lab_pin.sym} 460 970 0 1 {name=l65 lab=Dnrf}
C {devices/lab_pin.sym} 400 1020 1 0 {name=l66 lab=0}
C {devices/lab_pin.sym} 800 930 3 0 {name=l67 lab=Ud1}
C {devices/lab_pin.sym} 800 990 1 0 {name=l68 lab=0}
C {devices/lab_pin.sym} 1200 930 3 0 {name=l69 lab=Dd1}
C {devices/lab_pin.sym} 1200 990 1 0 {name=l70 lab=0}
C {devices/lab_pin.sym} 1600 900 3 0 {name=l71 lab=VDD}
C {devices/lab_pin.sym} 1540 950 0 0 {name=l72 lab=R100}
C {devices/lab_pin.sym} 1540 970 0 0 {name=l73 lab=F1}
C {devices/lab_pin.sym} 1660 950 0 1 {name=l74 lab=Ud1}
C {devices/lab_pin.sym} 1660 970 0 1 {name=l75 lab=Dd1}
C {devices/lab_pin.sym} 1600 1020 1 0 {name=l76 lab=0}
C {devices/lab_pin.sym} 2000 930 3 0 {name=l77 lab=Ud5}
C {devices/lab_pin.sym} 2000 990 1 0 {name=l78 lab=0}
C {devices/lab_pin.sym} 2400 930 3 0 {name=l79 lab=Dd5}
C {devices/lab_pin.sym} 2400 990 1 0 {name=l80 lab=0}
C {devices/lab_pin.sym} 0 1220 3 0 {name=l81 lab=VDD}
C {devices/lab_pin.sym} -60 1270 0 0 {name=l82 lab=R100}
C {devices/lab_pin.sym} -60 1290 0 0 {name=l83 lab=F5}
C {devices/lab_pin.sym} 60 1270 0 1 {name=l84 lab=Ud5}
C {devices/lab_pin.sym} 60 1290 0 1 {name=l85 lab=Dd5}
C {devices/lab_pin.sym} 0 1340 1 0 {name=l86 lab=0}
C {devices/lab_pin.sym} 400 1250 3 0 {name=l87 lab=Ud9}
C {devices/lab_pin.sym} 400 1310 1 0 {name=l88 lab=0}
C {devices/lab_pin.sym} 800 1250 3 0 {name=l89 lab=Dd9}
C {devices/lab_pin.sym} 800 1310 1 0 {name=l90 lab=0}
C {devices/lab_pin.sym} 1200 1220 3 0 {name=l91 lab=VDD}
C {devices/lab_pin.sym} 1140 1270 0 0 {name=l92 lab=R100}
C {devices/lab_pin.sym} 1140 1290 0 0 {name=l93 lab=F9}
C {devices/lab_pin.sym} 1260 1270 0 1 {name=l94 lab=Ud9}
C {devices/lab_pin.sym} 1260 1290 0 1 {name=l95 lab=Dd9}
C {devices/lab_pin.sym} 1200 1340 1 0 {name=l96 lab=0}
C {devices/lab_pin.sym} 1600 1250 3 0 {name=l97 lab=Ud95}
C {devices/lab_pin.sym} 1600 1310 1 0 {name=l98 lab=0}
C {devices/lab_pin.sym} 2000 1250 3 0 {name=l99 lab=Dd95}
C {devices/lab_pin.sym} 2000 1310 1 0 {name=l100 lab=0}
C {devices/lab_pin.sym} 2400 1220 3 0 {name=l101 lab=VDD}
C {devices/lab_pin.sym} 2340 1270 0 0 {name=l102 lab=R100}
C {devices/lab_pin.sym} 2340 1290 0 0 {name=l103 lab=F95}
C {devices/lab_pin.sym} 2460 1270 0 1 {name=l104 lab=Ud95}
C {devices/lab_pin.sym} 2460 1290 0 1 {name=l105 lab=Dd95}
C {devices/lab_pin.sym} 2400 1340 1 0 {name=l106 lab=0}
C {devices/lab_pin.sym} 0 1570 3 0 {name=l107 lab=Ud98}
C {devices/lab_pin.sym} 0 1630 1 0 {name=l108 lab=0}
C {devices/lab_pin.sym} 400 1570 3 0 {name=l109 lab=Dd98}
C {devices/lab_pin.sym} 400 1630 1 0 {name=l110 lab=0}
C {devices/lab_pin.sym} 800 1540 3 0 {name=l111 lab=VDD}
C {devices/lab_pin.sym} 740 1590 0 0 {name=l112 lab=R100}
C {devices/lab_pin.sym} 740 1610 0 0 {name=l113 lab=F98}
C {devices/lab_pin.sym} 860 1590 0 1 {name=l114 lab=Ud98}
C {devices/lab_pin.sym} 860 1610 0 1 {name=l115 lab=Dd98}
C {devices/lab_pin.sym} 800 1660 1 0 {name=l116 lab=0}
