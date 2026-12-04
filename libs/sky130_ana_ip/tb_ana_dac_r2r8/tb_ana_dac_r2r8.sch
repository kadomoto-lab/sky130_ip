v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vrp value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vcode value=0 savecurrent=false}
C {devices/bsource.sym} 1200 0 0 0 {name=Bd0 VAR=V FUNC=1.8*(floor((v(CODE)+0.25)/1)-2*floor((v(CODE)+0.25)/2))}
C {devices/bsource.sym} 0 320 0 0 {name=Bd1 VAR=V FUNC=1.8*(floor((v(CODE)+0.25)/2)-2*floor((v(CODE)+0.25)/4))}
C {devices/bsource.sym} 400 320 0 0 {name=Bd2 VAR=V FUNC=1.8*(floor((v(CODE)+0.25)/4)-2*floor((v(CODE)+0.25)/8))}
C {devices/bsource.sym} 800 320 0 0 {name=Bd3 VAR=V FUNC=1.8*(floor((v(CODE)+0.25)/8)-2*floor((v(CODE)+0.25)/16))}
C {devices/bsource.sym} 1200 320 0 0 {name=Bd4 VAR=V FUNC=1.8*(floor((v(CODE)+0.25)/16)-2*floor((v(CODE)+0.25)/32))}
C {devices/bsource.sym} 0 640 0 0 {name=Bd5 VAR=V FUNC=1.8*(floor((v(CODE)+0.25)/32)-2*floor((v(CODE)+0.25)/64))}
C {devices/bsource.sym} 400 640 0 0 {name=Bd6 VAR=V FUNC=1.8*(floor((v(CODE)+0.25)/64)-2*floor((v(CODE)+0.25)/128))}
C {devices/bsource.sym} 800 640 0 0 {name=Bd7 VAR=V FUNC=1.8*(floor((v(CODE)+0.25)/128)-2*floor((v(CODE)+0.25)/256))}
C {sky130_ana_ip/ana_dac_r2r8/ana_dac_r2r8.sym} 1200 640 0 0 {name=x1}
C {devices/code_shown.sym} 0 1280 0 0 {name=s1
only_toplevel=false
value=".control
dc Vcode 0 255 1
let vo = v(OUT)
let lsb = (vo[255] - vo[0]) / 255
let ideal = vo[0] + lsb * v(CODE)
let einl = abs((vo - ideal) / lsb)
let step = vo[1,255] - vo[0,254]
let ednl = abs(step / lsb - 1)
let inl = vecmax(einl)
let dnl = vecmax(ednl)
let fserr = (vo[255] - 1.8 * 255 / 256) / (1.8 / 256)
echo Measurements for DC Analysis
print inl dnl fserr
.endc"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VREFP}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=CODE}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=D0}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l9 lab=D1}
C {devices/lab_pin.sym} 0 350 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l11 lab=D2}
C {devices/lab_pin.sym} 400 350 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l13 lab=D3}
C {devices/lab_pin.sym} 800 350 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l15 lab=D4}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l17 lab=D5}
C {devices/lab_pin.sym} 0 670 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 400 610 3 0 {name=l19 lab=D6}
C {devices/lab_pin.sym} 400 670 1 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 800 610 3 0 {name=l21 lab=D7}
C {devices/lab_pin.sym} 800 670 1 0 {name=l22 lab=0}
C {devices/lab_pin.sym} 1190 530 3 0 {name=l23 lab=VDD}
C {devices/lab_pin.sym} 1210 530 3 0 {name=l24 lab=VREFP}
C {devices/lab_pin.sym} 1140 570 3 0 {name=l25 lab=D0}
C {devices/lab_pin.sym} 1140 590 0 0 {name=l26 lab=D1}
C {devices/lab_pin.sym} 1140 610 0 0 {name=l27 lab=D2}
C {devices/lab_pin.sym} 1140 630 0 0 {name=l28 lab=D3}
C {devices/lab_pin.sym} 1140 650 0 0 {name=l29 lab=D4}
C {devices/lab_pin.sym} 1140 670 0 0 {name=l30 lab=D5}
C {devices/lab_pin.sym} 1140 690 0 0 {name=l31 lab=D6}
C {devices/lab_pin.sym} 1140 710 1 0 {name=l32 lab=D7}
C {devices/lab_pin.sym} 1260 640 0 1 {name=l33 lab=OUT}
C {devices/lab_pin.sym} 1190 750 1 0 {name=l34 lab=0}
C {devices/lab_pin.sym} 1210 750 1 0 {name=l35 lab=0}
