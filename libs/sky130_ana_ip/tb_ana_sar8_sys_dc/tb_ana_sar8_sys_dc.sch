v {xschem version=3.4.5 file_version=1.2
}
G {}
C {devices/vsource.sym} 0 0 0 0 {name=Vdd value=1.8 savecurrent=false}
C {devices/vsource.sym} 400 0 0 0 {name=Vrp value=1.8 savecurrent=false}
C {devices/vsource.sym} 800 0 0 0 {name=Vcm value=0.9 savecurrent=false}
C {devices/vsource.sym} 1200 0 0 0 {name=Vin value="PWL(0n 0.0175781 200n 0.0175781 201n 0.123047 400n 0.123047 401n 0.453516 600n 0.453516 601n 0.706641 800n 0.706641 801n 0.889453 1000n 0.889453 1001n 0.896484 1200n 0.896484 1201n 0.903516 1400n 0.903516 1401n 0.910547 1600n 0.910547 1601n 1.0582 1800n 1.0582 1801n 1.35352 2000n 1.35352 2001n 1.56445 2200n 1.56445 2201n 1.69102 2400n 1.69102 2401n 1.78242 2600n 1.78242 2601n 0.9003 2800n 0.9003)" savecurrent=false}
C {devices/vsource.sym} 1600 0 0 0 {name=Vsmp value="PULSE(1.8 0 39.903n 0.1n 0.1n 159.8n 200n)" savecurrent=false}
C {devices/vsource.sym} 2000 0 0 0 {name=Vclk value="PULSE(0 1.8 10n 0.1n 0.1n 9.8n 20n)" savecurrent=false}
C {devices/vsource.sym} 2400 0 0 0 {name=Vtr0 value="PULSE(0 1.8 180.013n 0.1n 0.1n 19.8n 200n)" savecurrent=false}
C {devices/vsource.sym} 2800 0 0 0 {name=Vlat0 value="PULSE(0 1.8 196n 0.1n 0.1n 2.8n 200n)" savecurrent=false}
C {devices/bsource.sym} 0 320 0 0 {name=Bh0 VAR=I FUNC=10m*(v(B0)-v(OUTP))*v(LAT0)/1.8}
C {devices/capa.sym} 400 320 0 0 {name=Ch0 value=1p m=1}
C {devices/bsource.sym} 800 320 0 0 {name=Bd0 VAR=V FUNC=v(TR0)}
C {devices/vsource.sym} 1200 320 0 0 {name=Vtr1 value="PULSE(0 1.8 160.015n 0.1n 0.1n 19.8n 200n)" savecurrent=false}
C {devices/vsource.sym} 1600 320 0 0 {name=Vaf1 value="PULSE(0 1.8 179.908n 0.1n 0.1n 19.9n 200n)" savecurrent=false}
C {devices/vsource.sym} 2000 320 0 0 {name=Vlat1 value="PULSE(0 1.8 176n 0.1n 0.1n 2.8n 200n)" savecurrent=false}
C {devices/bsource.sym} 2400 320 0 0 {name=Bh1 VAR=I FUNC=10m*(v(B1)-v(OUTP))*v(LAT1)/1.8}
C {devices/capa.sym} 2800 320 0 0 {name=Ch1 value=1p m=1}
C {devices/bsource.sym} 0 640 0 0 {name=Bd1 VAR=V FUNC=v(TR1)+v(AF1)*v(B1)/1.8}
C {devices/vsource.sym} 400 640 0 0 {name=Vtr2 value="PULSE(0 1.8 140.017n 0.1n 0.1n 19.8n 200n)" savecurrent=false}
C {devices/vsource.sym} 800 640 0 0 {name=Vaf2 value="PULSE(0 1.8 159.91n 0.1n 0.1n 39.9n 200n)" savecurrent=false}
C {devices/vsource.sym} 1200 640 0 0 {name=Vlat2 value="PULSE(0 1.8 156n 0.1n 0.1n 2.8n 200n)" savecurrent=false}
C {devices/bsource.sym} 1600 640 0 0 {name=Bh2 VAR=I FUNC=10m*(v(B2)-v(OUTP))*v(LAT2)/1.8}
C {devices/capa.sym} 2000 640 0 0 {name=Ch2 value=1p m=1}
C {devices/bsource.sym} 2400 640 0 0 {name=Bd2 VAR=V FUNC=v(TR2)+v(AF2)*v(B2)/1.8}
C {devices/vsource.sym} 2800 640 0 0 {name=Vtr3 value="PULSE(0 1.8 120.019n 0.1n 0.1n 19.8n 200n)" savecurrent=false}
C {devices/vsource.sym} 0 960 0 0 {name=Vaf3 value="PULSE(0 1.8 139.912n 0.1n 0.1n 59.9n 200n)" savecurrent=false}
C {devices/vsource.sym} 400 960 0 0 {name=Vlat3 value="PULSE(0 1.8 136n 0.1n 0.1n 2.8n 200n)" savecurrent=false}
C {devices/bsource.sym} 800 960 0 0 {name=Bh3 VAR=I FUNC=10m*(v(B3)-v(OUTP))*v(LAT3)/1.8}
C {devices/capa.sym} 1200 960 0 0 {name=Ch3 value=1p m=1}
C {devices/bsource.sym} 1600 960 0 0 {name=Bd3 VAR=V FUNC=v(TR3)+v(AF3)*v(B3)/1.8}
C {devices/vsource.sym} 2000 960 0 0 {name=Vtr4 value="PULSE(0 1.8 100.021n 0.1n 0.1n 19.8n 200n)" savecurrent=false}
C {devices/vsource.sym} 2400 960 0 0 {name=Vaf4 value="PULSE(0 1.8 119.914n 0.1n 0.1n 79.9n 200n)" savecurrent=false}
C {devices/vsource.sym} 2800 960 0 0 {name=Vlat4 value="PULSE(0 1.8 116n 0.1n 0.1n 2.8n 200n)" savecurrent=false}
C {devices/bsource.sym} 0 1280 0 0 {name=Bh4 VAR=I FUNC=10m*(v(B4)-v(OUTP))*v(LAT4)/1.8}
C {devices/capa.sym} 400 1280 0 0 {name=Ch4 value=1p m=1}
C {devices/bsource.sym} 800 1280 0 0 {name=Bd4 VAR=V FUNC=v(TR4)+v(AF4)*v(B4)/1.8}
C {devices/vsource.sym} 1200 1280 0 0 {name=Vtr5 value="PULSE(0 1.8 80.023n 0.1n 0.1n 19.8n 200n)" savecurrent=false}
C {devices/vsource.sym} 1600 1280 0 0 {name=Vaf5 value="PULSE(0 1.8 99.916n 0.1n 0.1n 99.9n 200n)" savecurrent=false}
C {devices/vsource.sym} 2000 1280 0 0 {name=Vlat5 value="PULSE(0 1.8 96n 0.1n 0.1n 2.8n 200n)" savecurrent=false}
C {devices/bsource.sym} 2400 1280 0 0 {name=Bh5 VAR=I FUNC=10m*(v(B5)-v(OUTP))*v(LAT5)/1.8}
C {devices/capa.sym} 2800 1280 0 0 {name=Ch5 value=1p m=1}
C {devices/bsource.sym} 0 1600 0 0 {name=Bd5 VAR=V FUNC=v(TR5)+v(AF5)*v(B5)/1.8}
C {devices/vsource.sym} 400 1600 0 0 {name=Vtr6 value="PULSE(0 1.8 60.025n 0.1n 0.1n 19.8n 200n)" savecurrent=false}
C {devices/vsource.sym} 800 1600 0 0 {name=Vaf6 value="PULSE(0 1.8 79.918n 0.1n 0.1n 119.9n 200n)" savecurrent=false}
C {devices/vsource.sym} 1200 1600 0 0 {name=Vlat6 value="PULSE(0 1.8 76n 0.1n 0.1n 2.8n 200n)" savecurrent=false}
C {devices/bsource.sym} 1600 1600 0 0 {name=Bh6 VAR=I FUNC=10m*(v(B6)-v(OUTP))*v(LAT6)/1.8}
C {devices/capa.sym} 2000 1600 0 0 {name=Ch6 value=1p m=1}
C {devices/bsource.sym} 2400 1600 0 0 {name=Bd6 VAR=V FUNC=v(TR6)+v(AF6)*v(B6)/1.8}
C {devices/vsource.sym} 2800 1600 0 0 {name=Vtr7 value="PULSE(1.8 0 59.905n 0.1n 0.1n 139.8n 200n)" savecurrent=false}
C {devices/vsource.sym} 0 1920 0 0 {name=Vaf7 value="PULSE(0 1.8 59.898n 0.1n 0.1n 139.9n 200n)" savecurrent=false}
C {devices/vsource.sym} 400 1920 0 0 {name=Vlat7 value="PULSE(0 1.8 56n 0.1n 0.1n 2.8n 200n)" savecurrent=false}
C {devices/bsource.sym} 800 1920 0 0 {name=Bh7 VAR=I FUNC=10m*(v(B7)-v(OUTP))*v(LAT7)/1.8}
C {devices/capa.sym} 1200 1920 0 0 {name=Ch7 value=1p m=1}
C {devices/bsource.sym} 1600 1920 0 0 {name=Bd7 VAR=V FUNC=v(TR7)+v(AF7)*v(B7)/1.8}
C {devices/bsource.sym} 2000 1920 0 0 {name=Bcode VAR=V FUNC=1*u(v(B0)-0.9)+2*u(v(B1)-0.9)+4*u(v(B2)-0.9)+8*u(v(B3)-0.9)+16*u(v(B4)-0.9)+32*u(v(B5)-0.9)+64*u(v(B6)-0.9)+128*u(v(B7)-0.9)}
C {sky130_ana_ip/ana_cdac8/ana_cdac8.sym} 2400 1920 0 0 {name=xdac}
C {sky130_ana_ip/ana_comp_strongarm/ana_comp_strongarm.sym} 2800 1920 0 0 {name=xcmp}
C {devices/capa.sym} 0 2240 0 0 {name=Cop value=10f m=1}
C {devices/capa.sym} 400 2240 0 0 {name=Con value=10f m=1}
C {devices/code_shown.sym} 0 2880 0 0 {name=s1
only_toplevel=false
value="* DC inputs (one per conversion): 0.017578, 0.12305, 0.45352, 0.70664, 0.88945, 0.89648, 0.90352, 0.91055, 1.0582, 1.3535, 1.5645, 1.691, 1.7824, 0.9003
* ideal codes (floor(VIN / LSB)): 2, 17, 64, 100, 126, 127, 128, 129, 150, 192, 222, 240, 253, 128
.tran 0.2n 3050n
.save v(VIN) v(TOP) v(OUTP) v(CODEOUT) v(B0) v(B1) v(B2) v(B3) v(B4) v(B5) v(B6) v(B7)
.meas tran c0 FIND v(CODEOUT) AT=220n
.meas tran c1 FIND v(CODEOUT) AT=420n
.meas tran c2 FIND v(CODEOUT) AT=620n
.meas tran c3 FIND v(CODEOUT) AT=820n
.meas tran c4 FIND v(CODEOUT) AT=1020n
.meas tran c5 FIND v(CODEOUT) AT=1220n
.meas tran c6 FIND v(CODEOUT) AT=1420n
.meas tran c7 FIND v(CODEOUT) AT=1620n
.meas tran c8 FIND v(CODEOUT) AT=1820n
.meas tran c9 FIND v(CODEOUT) AT=2020n
.meas tran c10 FIND v(CODEOUT) AT=2220n
.meas tran c11 FIND v(CODEOUT) AT=2420n
.meas tran c12 FIND v(CODEOUT) AT=2620n
.meas tran c13 FIND v(CODEOUT) AT=2820n"}
C {devices/lab_pin.sym} 0 -30 3 0 {name=l1 lab=VDD}
C {devices/lab_pin.sym} 0 30 1 0 {name=l2 lab=0}
C {devices/lab_pin.sym} 400 -30 3 0 {name=l3 lab=VREFP}
C {devices/lab_pin.sym} 400 30 1 0 {name=l4 lab=0}
C {devices/lab_pin.sym} 800 -30 3 0 {name=l5 lab=VCMP}
C {devices/lab_pin.sym} 800 30 1 0 {name=l6 lab=0}
C {devices/lab_pin.sym} 1200 -30 3 0 {name=l7 lab=VIN}
C {devices/lab_pin.sym} 1200 30 1 0 {name=l8 lab=0}
C {devices/lab_pin.sym} 1600 -30 3 0 {name=l9 lab=SAMPLE}
C {devices/lab_pin.sym} 1600 30 1 0 {name=l10 lab=0}
C {devices/lab_pin.sym} 2000 -30 3 0 {name=l11 lab=CLK}
C {devices/lab_pin.sym} 2000 30 1 0 {name=l12 lab=0}
C {devices/lab_pin.sym} 2400 -30 3 0 {name=l13 lab=TR0}
C {devices/lab_pin.sym} 2400 30 1 0 {name=l14 lab=0}
C {devices/lab_pin.sym} 2800 -30 3 0 {name=l15 lab=LAT0}
C {devices/lab_pin.sym} 2800 30 1 0 {name=l16 lab=0}
C {devices/lab_pin.sym} 0 290 3 0 {name=l17 lab=B0}
C {devices/lab_pin.sym} 0 350 1 0 {name=l18 lab=0}
C {devices/lab_pin.sym} 400 290 3 0 {name=l19 lab=B0}
C {devices/lab_pin.sym} 400 350 1 0 {name=l20 lab=0}
C {devices/lab_pin.sym} 800 290 3 0 {name=l21 lab=D0}
C {devices/lab_pin.sym} 800 350 1 0 {name=l22 lab=0}
C {devices/lab_pin.sym} 1200 290 3 0 {name=l23 lab=TR1}
C {devices/lab_pin.sym} 1200 350 1 0 {name=l24 lab=0}
C {devices/lab_pin.sym} 1600 290 3 0 {name=l25 lab=AF1}
C {devices/lab_pin.sym} 1600 350 1 0 {name=l26 lab=0}
C {devices/lab_pin.sym} 2000 290 3 0 {name=l27 lab=LAT1}
C {devices/lab_pin.sym} 2000 350 1 0 {name=l28 lab=0}
C {devices/lab_pin.sym} 2400 290 3 0 {name=l29 lab=B1}
C {devices/lab_pin.sym} 2400 350 1 0 {name=l30 lab=0}
C {devices/lab_pin.sym} 2800 290 3 0 {name=l31 lab=B1}
C {devices/lab_pin.sym} 2800 350 1 0 {name=l32 lab=0}
C {devices/lab_pin.sym} 0 610 3 0 {name=l33 lab=D1}
C {devices/lab_pin.sym} 0 670 1 0 {name=l34 lab=0}
C {devices/lab_pin.sym} 400 610 3 0 {name=l35 lab=TR2}
C {devices/lab_pin.sym} 400 670 1 0 {name=l36 lab=0}
C {devices/lab_pin.sym} 800 610 3 0 {name=l37 lab=AF2}
C {devices/lab_pin.sym} 800 670 1 0 {name=l38 lab=0}
C {devices/lab_pin.sym} 1200 610 3 0 {name=l39 lab=LAT2}
C {devices/lab_pin.sym} 1200 670 1 0 {name=l40 lab=0}
C {devices/lab_pin.sym} 1600 610 3 0 {name=l41 lab=B2}
C {devices/lab_pin.sym} 1600 670 1 0 {name=l42 lab=0}
C {devices/lab_pin.sym} 2000 610 3 0 {name=l43 lab=B2}
C {devices/lab_pin.sym} 2000 670 1 0 {name=l44 lab=0}
C {devices/lab_pin.sym} 2400 610 3 0 {name=l45 lab=D2}
C {devices/lab_pin.sym} 2400 670 1 0 {name=l46 lab=0}
C {devices/lab_pin.sym} 2800 610 3 0 {name=l47 lab=TR3}
C {devices/lab_pin.sym} 2800 670 1 0 {name=l48 lab=0}
C {devices/lab_pin.sym} 0 930 3 0 {name=l49 lab=AF3}
C {devices/lab_pin.sym} 0 990 1 0 {name=l50 lab=0}
C {devices/lab_pin.sym} 400 930 3 0 {name=l51 lab=LAT3}
C {devices/lab_pin.sym} 400 990 1 0 {name=l52 lab=0}
C {devices/lab_pin.sym} 800 930 3 0 {name=l53 lab=B3}
C {devices/lab_pin.sym} 800 990 1 0 {name=l54 lab=0}
C {devices/lab_pin.sym} 1200 930 3 0 {name=l55 lab=B3}
C {devices/lab_pin.sym} 1200 990 1 0 {name=l56 lab=0}
C {devices/lab_pin.sym} 1600 930 3 0 {name=l57 lab=D3}
C {devices/lab_pin.sym} 1600 990 1 0 {name=l58 lab=0}
C {devices/lab_pin.sym} 2000 930 3 0 {name=l59 lab=TR4}
C {devices/lab_pin.sym} 2000 990 1 0 {name=l60 lab=0}
C {devices/lab_pin.sym} 2400 930 3 0 {name=l61 lab=AF4}
C {devices/lab_pin.sym} 2400 990 1 0 {name=l62 lab=0}
C {devices/lab_pin.sym} 2800 930 3 0 {name=l63 lab=LAT4}
C {devices/lab_pin.sym} 2800 990 1 0 {name=l64 lab=0}
C {devices/lab_pin.sym} 0 1250 3 0 {name=l65 lab=B4}
C {devices/lab_pin.sym} 0 1310 1 0 {name=l66 lab=0}
C {devices/lab_pin.sym} 400 1250 3 0 {name=l67 lab=B4}
C {devices/lab_pin.sym} 400 1310 1 0 {name=l68 lab=0}
C {devices/lab_pin.sym} 800 1250 3 0 {name=l69 lab=D4}
C {devices/lab_pin.sym} 800 1310 1 0 {name=l70 lab=0}
C {devices/lab_pin.sym} 1200 1250 3 0 {name=l71 lab=TR5}
C {devices/lab_pin.sym} 1200 1310 1 0 {name=l72 lab=0}
C {devices/lab_pin.sym} 1600 1250 3 0 {name=l73 lab=AF5}
C {devices/lab_pin.sym} 1600 1310 1 0 {name=l74 lab=0}
C {devices/lab_pin.sym} 2000 1250 3 0 {name=l75 lab=LAT5}
C {devices/lab_pin.sym} 2000 1310 1 0 {name=l76 lab=0}
C {devices/lab_pin.sym} 2400 1250 3 0 {name=l77 lab=B5}
C {devices/lab_pin.sym} 2400 1310 1 0 {name=l78 lab=0}
C {devices/lab_pin.sym} 2800 1250 3 0 {name=l79 lab=B5}
C {devices/lab_pin.sym} 2800 1310 1 0 {name=l80 lab=0}
C {devices/lab_pin.sym} 0 1570 3 0 {name=l81 lab=D5}
C {devices/lab_pin.sym} 0 1630 1 0 {name=l82 lab=0}
C {devices/lab_pin.sym} 400 1570 3 0 {name=l83 lab=TR6}
C {devices/lab_pin.sym} 400 1630 1 0 {name=l84 lab=0}
C {devices/lab_pin.sym} 800 1570 3 0 {name=l85 lab=AF6}
C {devices/lab_pin.sym} 800 1630 1 0 {name=l86 lab=0}
C {devices/lab_pin.sym} 1200 1570 3 0 {name=l87 lab=LAT6}
C {devices/lab_pin.sym} 1200 1630 1 0 {name=l88 lab=0}
C {devices/lab_pin.sym} 1600 1570 3 0 {name=l89 lab=B6}
C {devices/lab_pin.sym} 1600 1630 1 0 {name=l90 lab=0}
C {devices/lab_pin.sym} 2000 1570 3 0 {name=l91 lab=B6}
C {devices/lab_pin.sym} 2000 1630 1 0 {name=l92 lab=0}
C {devices/lab_pin.sym} 2400 1570 3 0 {name=l93 lab=D6}
C {devices/lab_pin.sym} 2400 1630 1 0 {name=l94 lab=0}
C {devices/lab_pin.sym} 2800 1570 3 0 {name=l95 lab=TR7}
C {devices/lab_pin.sym} 2800 1630 1 0 {name=l96 lab=0}
C {devices/lab_pin.sym} 0 1890 3 0 {name=l97 lab=AF7}
C {devices/lab_pin.sym} 0 1950 1 0 {name=l98 lab=0}
C {devices/lab_pin.sym} 400 1890 3 0 {name=l99 lab=LAT7}
C {devices/lab_pin.sym} 400 1950 1 0 {name=l100 lab=0}
C {devices/lab_pin.sym} 800 1890 3 0 {name=l101 lab=B7}
C {devices/lab_pin.sym} 800 1950 1 0 {name=l102 lab=0}
C {devices/lab_pin.sym} 1200 1890 3 0 {name=l103 lab=B7}
C {devices/lab_pin.sym} 1200 1950 1 0 {name=l104 lab=0}
C {devices/lab_pin.sym} 1600 1890 3 0 {name=l105 lab=D7}
C {devices/lab_pin.sym} 1600 1950 1 0 {name=l106 lab=0}
C {devices/lab_pin.sym} 2000 1890 3 0 {name=l107 lab=CODEOUT}
C {devices/lab_pin.sym} 2000 1950 1 0 {name=l108 lab=0}
C {devices/lab_pin.sym} 2390 1790 3 0 {name=l109 lab=VDD}
C {devices/lab_pin.sym} 2410 1790 3 0 {name=l110 lab=VREFP}
C {devices/lab_pin.sym} 2330 1830 3 0 {name=l111 lab=VIN}
C {devices/lab_pin.sym} 2330 1850 0 0 {name=l112 lab=SAMPLE}
C {devices/lab_pin.sym} 2330 1870 0 0 {name=l113 lab=D0}
C {devices/lab_pin.sym} 2330 1890 0 0 {name=l114 lab=D1}
C {devices/lab_pin.sym} 2330 1910 0 0 {name=l115 lab=D2}
C {devices/lab_pin.sym} 2330 1930 0 0 {name=l116 lab=D3}
C {devices/lab_pin.sym} 2330 1950 0 0 {name=l117 lab=D4}
C {devices/lab_pin.sym} 2330 1970 0 0 {name=l118 lab=D5}
C {devices/lab_pin.sym} 2330 1990 0 0 {name=l119 lab=D6}
C {devices/lab_pin.sym} 2330 2010 1 0 {name=l120 lab=D7}
C {devices/lab_pin.sym} 2470 1920 0 1 {name=l121 lab=TOP}
C {devices/lab_pin.sym} 2390 2050 1 0 {name=l122 lab=0}
C {devices/lab_pin.sym} 2410 2050 1 0 {name=l123 lab=0}
C {devices/lab_pin.sym} 2800 1860 3 0 {name=l124 lab=VDD}
C {devices/lab_pin.sym} 2740 1900 0 0 {name=l125 lab=CLK}
C {devices/lab_pin.sym} 2740 1920 0 0 {name=l126 lab=TOP}
C {devices/lab_pin.sym} 2740 1940 0 0 {name=l127 lab=VCMP}
C {devices/lab_pin.sym} 2860 1910 0 1 {name=l128 lab=OUTP}
C {devices/lab_pin.sym} 2860 1930 0 1 {name=l129 lab=OUTN}
C {devices/lab_pin.sym} 2800 1980 1 0 {name=l130 lab=0}
C {devices/lab_pin.sym} 0 2210 3 0 {name=l131 lab=OUTP}
C {devices/lab_pin.sym} 0 2270 1 0 {name=l132 lab=0}
C {devices/lab_pin.sym} 400 2210 3 0 {name=l133 lab=OUTN}
C {devices/lab_pin.sym} 400 2270 1 0 {name=l134 lab=0}
