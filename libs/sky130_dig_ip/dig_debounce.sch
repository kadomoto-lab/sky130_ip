v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_debounce: gate-level schematic of its hardened layout (LibreLane final netlist, 41 logical cells; 108 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -360 -200 0 0 0.6 0.6 {}
T {sequential (10)} 0 -60 0 0 0.5 0.5 {}
T {buffers and clock tree (14)} 0 380 0 0 0.5 0.5 {}
T {logic (17)} 0 900 0 0 0.5 0.5 {}
C {devices/ipin.sym} -360 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -360 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -360 80 0 0 {name=p3 lab=tick}
C {devices/ipin.sym} -360 120 0 0 {name=p4 lab=din}
C {devices/opin.sym} 3280 0 0 0 {name=p5 lab=dout}
C {devices/opin.sym} 3280 40 0 0 {name=p6 lab=rise}
C {devices/opin.sym} 3280 80 0 0 {name=p7 lab=fall}
C {devices/iopin.sym} 3280 120 0 0 {name=p8 lab=VPWR}
C {devices/iopin.sym} 3280 160 0 0 {name=p9 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 260 30 0 0 {name=x_34_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 30 0 0 {name=x_35_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1300 30 0 0 {name=x_36_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1820 30 0 0 {name=x_37_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2340 30 0 0 {name=x_38_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2860 30 0 0 {name=x_39_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 260 170 0 0 {name=x_40_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 170 0 0 {name=x_41_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1300 170 0 0 {name=x_42_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1820 170 0 0 {name=x_43_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 210 460 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 730 460 0 0 {name=xoutput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1250 460 0 0 {name=xoutput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1770 460 0 0 {name=xoutput6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 2290 460 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 2810 460 0 0 {name=xclkbuf_1_0__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 210 580 0 0 {name=xclkbuf_1_1__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 580 0 0 {name=xhold7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 580 0 0 {name=xhold8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 580 0 0 {name=xhold9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 580 0 0 {name=xhold10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 580 0 0 {name=xhold11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 700 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 700 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21boi_2.sym} 250 1010 0 0 {name=x_24_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 770 1010 0 0 {name=x_26_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 1290 1030 0 0 {name=x_28_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 1790 1010 0 0 {name=x_27_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 2310 1010 0 0 {name=x_32_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 2830 1010 0 0 {name=x_33_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 230 1230 0 0 {name=x_19_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 750 1230 0 0 {name=x_20_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 1270 1230 0 0 {name=x_21_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 1790 1230 0 0 {name=x_29_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 2310 1250 0 0 {name=x_18_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2810 1210 0 0 {name=x_22_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 230 1430 0 0 {name=x_31_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 750 1450 0 0 {name=x_17_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 1290 1450 0 0 {name=x_25_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 1790 1430 0 0 {name=x_30_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 2310 1430 0 0 {name=x_23_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 170 10 0 0 {name=l1 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 170 30 0 0 {name=l2 lab=net10}
C {devices/lab_pin.sym} 170 50 0 0 {name=l3 lab=net2}
C {devices/lab_pin.sym} 350 10 0 1 {name=l4 lab=net4}
C {devices/lab_pin.sym} 690 10 0 0 {name=l5 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 690 30 0 0 {name=l6 lab=_03_}
C {devices/lab_pin.sym} 690 50 0 0 {name=l7 lab=net2}
C {devices/lab_pin.sym} 870 10 0 1 {name=l8 lab=cnt_0_}
C {devices/lab_pin.sym} 1210 10 0 0 {name=l9 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 1210 30 0 0 {name=l10 lab=_04_}
C {devices/lab_pin.sym} 1210 50 0 0 {name=l11 lab=net2}
C {devices/lab_pin.sym} 1390 10 0 1 {name=l12 lab=cnt_1_}
C {devices/lab_pin.sym} 1730 10 0 0 {name=l13 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 1730 30 0 0 {name=l14 lab=_05_}
C {devices/lab_pin.sym} 1730 50 0 0 {name=l15 lab=net2}
C {devices/lab_pin.sym} 1910 10 0 1 {name=l16 lab=cnt_2_}
C {devices/lab_pin.sym} 2250 10 0 0 {name=l17 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 2250 30 0 0 {name=l18 lab=_06_}
C {devices/lab_pin.sym} 2250 50 0 0 {name=l19 lab=net2}
C {devices/lab_pin.sym} 2430 10 0 1 {name=l20 lab=cnt_3_}
C {devices/lab_pin.sym} 2770 10 0 0 {name=l21 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 2770 30 0 0 {name=l22 lab=_07_}
C {devices/lab_pin.sym} 2770 50 0 0 {name=l23 lab=net2}
C {devices/lab_pin.sym} 2950 10 0 1 {name=l24 lab=cnt_4_}
C {devices/lab_pin.sym} 170 150 0 0 {name=l25 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 170 170 0 0 {name=l26 lab=_01_}
C {devices/lab_pin.sym} 170 190 0 0 {name=l27 lab=net2}
C {devices/lab_pin.sym} 350 150 0 1 {name=l28 lab=net6}
C {devices/lab_pin.sym} 690 150 0 0 {name=l29 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 690 170 0 0 {name=l30 lab=_00_}
C {devices/lab_pin.sym} 690 190 0 0 {name=l31 lab=net2}
C {devices/lab_pin.sym} 870 150 0 1 {name=l32 lab=net5}
C {devices/lab_pin.sym} 1210 150 0 0 {name=l33 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 1210 170 0 0 {name=l34 lab=net1}
C {devices/lab_pin.sym} 1210 190 0 0 {name=l35 lab=net2}
C {devices/lab_pin.sym} 1390 150 0 1 {name=l36 lab=sync_0_}
C {devices/lab_pin.sym} 1730 150 0 0 {name=l37 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 1730 170 0 0 {name=l38 lab=net7}
C {devices/lab_pin.sym} 1730 190 0 0 {name=l39 lab=net2}
C {devices/lab_pin.sym} 1910 150 0 1 {name=l40 lab=sync_1_}
C {devices/lab_pin.sym} 170 460 0 0 {name=l41 lab=rst_n}
C {devices/lab_pin.sym} 250 460 0 1 {name=l42 lab=net2}
C {devices/lab_pin.sym} 690 460 0 0 {name=l43 lab=net4}
C {devices/lab_pin.sym} 770 460 0 1 {name=l44 lab=dout}
C {devices/lab_pin.sym} 1210 460 0 0 {name=l45 lab=net5}
C {devices/lab_pin.sym} 1290 460 0 1 {name=l46 lab=fall}
C {devices/lab_pin.sym} 1730 460 0 0 {name=l47 lab=net6}
C {devices/lab_pin.sym} 1810 460 0 1 {name=l48 lab=rise}
C {devices/lab_pin.sym} 2250 460 0 0 {name=l49 lab=clk}
C {devices/lab_pin.sym} 2330 460 0 1 {name=l50 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2770 460 0 0 {name=l51 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2850 460 0 1 {name=l52 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 170 580 0 0 {name=l53 lab=clknet_0_clk}
C {devices/lab_pin.sym} 250 580 0 1 {name=l54 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 690 580 0 0 {name=l55 lab=sync_0_}
C {devices/lab_pin.sym} 770 580 0 1 {name=l56 lab=net7}
C {devices/lab_pin.sym} 1210 580 0 0 {name=l57 lab=cnt_4_}
C {devices/lab_pin.sym} 1290 580 0 1 {name=l58 lab=net8}
C {devices/lab_pin.sym} 1730 580 0 0 {name=l59 lab=sync_1_}
C {devices/lab_pin.sym} 1810 580 0 1 {name=l60 lab=net9}
C {devices/lab_pin.sym} 2250 580 0 0 {name=l61 lab=_02_}
C {devices/lab_pin.sym} 2330 580 0 1 {name=l62 lab=net10}
C {devices/lab_pin.sym} 2770 580 0 0 {name=l63 lab=cnt_0_}
C {devices/lab_pin.sym} 2850 580 0 1 {name=l64 lab=net11}
C {devices/lab_pin.sym} 170 700 0 0 {name=l65 lab=din}
C {devices/lab_pin.sym} 250 700 0 1 {name=l66 lab=net1}
C {devices/lab_pin.sym} 690 700 0 0 {name=l67 lab=tick}
C {devices/lab_pin.sym} 770 700 0 1 {name=l68 lab=net3}
C {devices/lab_pin.sym} 170 970 0 0 {name=l69 lab=net3}
C {devices/lab_pin.sym} 170 1010 0 0 {name=l70 lab=cnt_0_}
C {devices/lab_pin.sym} 170 1050 0 0 {name=l71 lab=_11_}
C {devices/lab_pin.sym} 330 1010 0 1 {name=l72 lab=_12_}
C {devices/lab_pin.sym} 690 970 0 0 {name=l73 lab=net3}
C {devices/lab_pin.sym} 690 1010 0 0 {name=l74 lab=cnt_0_}
C {devices/lab_pin.sym} 690 1050 0 0 {name=l75 lab=cnt_1_}
C {devices/lab_pin.sym} 850 1010 0 1 {name=l76 lab=_13_}
C {devices/lab_pin.sym} 1210 970 0 0 {name=l77 lab=net3}
C {devices/lab_pin.sym} 1210 1010 0 0 {name=l78 lab=cnt_0_}
C {devices/lab_pin.sym} 1210 1050 0 0 {name=l79 lab=cnt_1_}
C {devices/lab_pin.sym} 1210 1090 0 0 {name=l80 lab=cnt_2_}
C {devices/lab_pin.sym} 1370 1030 0 1 {name=l81 lab=_14_}
C {devices/lab_pin.sym} 1730 970 0 0 {name=l82 lab=_08_}
C {devices/lab_pin.sym} 1730 1010 0 0 {name=l83 lab=_11_}
C {devices/lab_pin.sym} 1730 1050 0 0 {name=l84 lab=_13_}
C {devices/lab_pin.sym} 1850 1010 0 1 {name=l85 lab=_04_}
C {devices/lab_pin.sym} 2250 970 0 0 {name=l86 lab=_11_}
C {devices/lab_pin.sym} 2250 1010 0 0 {name=l87 lab=_15_}
C {devices/lab_pin.sym} 2250 1050 0 0 {name=l88 lab=_16_}
C {devices/lab_pin.sym} 2370 1010 0 1 {name=l89 lab=_06_}
C {devices/lab_pin.sym} 2770 970 0 0 {name=l90 lab=net8}
C {devices/lab_pin.sym} 2770 1010 0 0 {name=l91 lab=_11_}
C {devices/lab_pin.sym} 2770 1050 0 0 {name=l92 lab=_16_}
C {devices/lab_pin.sym} 2890 1010 0 1 {name=l93 lab=_07_}
C {devices/lab_pin.sym} 170 1190 0 0 {name=l94 lab=cnt_4_}
C {devices/lab_pin.sym} 170 1230 0 0 {name=l95 lab=_09_}
C {devices/lab_pin.sym} 170 1270 0 0 {name=l96 lab=cnt_3_}
C {devices/lab_pin.sym} 290 1230 0 1 {name=l97 lab=_10_}
C {devices/lab_pin.sym} 690 1190 0 0 {name=l98 lab=sync_1_}
C {devices/lab_pin.sym} 690 1230 0 0 {name=l99 lab=_10_}
C {devices/lab_pin.sym} 690 1270 0 0 {name=l100 lab=net4}
C {devices/lab_pin.sym} 810 1230 0 1 {name=l101 lab=_00_}
C {devices/lab_pin.sym} 1210 1190 0 0 {name=l102 lab=net4}
C {devices/lab_pin.sym} 1210 1230 0 0 {name=l103 lab=net9}
C {devices/lab_pin.sym} 1210 1270 0 0 {name=l104 lab=_10_}
C {devices/lab_pin.sym} 1330 1230 0 1 {name=l105 lab=_01_}
C {devices/lab_pin.sym} 1730 1190 0 0 {name=l106 lab=_09_}
C {devices/lab_pin.sym} 1730 1230 0 0 {name=l107 lab=_11_}
C {devices/lab_pin.sym} 1730 1270 0 0 {name=l108 lab=_14_}
C {devices/lab_pin.sym} 1850 1230 0 1 {name=l109 lab=_05_}
C {devices/lab_pin.sym} 2250 1190 0 0 {name=l110 lab=net3}
C {devices/lab_pin.sym} 2250 1230 0 0 {name=l111 lab=cnt_0_}
C {devices/lab_pin.sym} 2250 1270 0 0 {name=l112 lab=cnt_1_}
C {devices/lab_pin.sym} 2250 1310 0 0 {name=l113 lab=cnt_2_}
C {devices/lab_pin.sym} 2370 1250 0 1 {name=l114 lab=_09_}
C {devices/lab_pin.sym} 2770 1190 0 0 {name=l115 lab=net4}
C {devices/lab_pin.sym} 2770 1230 0 0 {name=l116 lab=net9}
C {devices/lab_pin.sym} 2770 1270 1 0 {name=l117 lab=_10_}
C {devices/lab_pin.sym} 2850 1210 0 1 {name=l118 lab=_02_}
C {devices/lab_pin.sym} 170 1410 0 0 {name=l119 lab=cnt_3_}
C {devices/lab_pin.sym} 170 1450 0 0 {name=l120 lab=_09_}
C {devices/lab_pin.sym} 290 1430 0 1 {name=l121 lab=_16_}
C {devices/lab_pin.sym} 690 1410 0 0 {name=l122 lab=net3}
C {devices/lab_pin.sym} 690 1450 0 0 {name=l123 lab=cnt_0_}
C {devices/lab_pin.sym} 690 1490 0 0 {name=l124 lab=cnt_1_}
C {devices/lab_pin.sym} 810 1450 0 1 {name=l125 lab=_08_}
C {devices/lab_pin.sym} 1210 1410 0 0 {name=l126 lab=net3}
C {devices/lab_pin.sym} 1210 1450 0 0 {name=l127 lab=net11}
C {devices/lab_pin.sym} 1210 1490 0 0 {name=l128 lab=_12_}
C {devices/lab_pin.sym} 1370 1450 0 1 {name=l129 lab=_03_}
C {devices/lab_pin.sym} 1730 1410 0 0 {name=l130 lab=cnt_3_}
C {devices/lab_pin.sym} 1730 1450 0 0 {name=l131 lab=_09_}
C {devices/lab_pin.sym} 1850 1430 0 1 {name=l132 lab=_15_}
C {devices/lab_pin.sym} 2250 1410 0 0 {name=l133 lab=net4}
C {devices/lab_pin.sym} 2250 1450 0 0 {name=l134 lab=sync_1_}
C {devices/lab_pin.sym} 2370 1430 0 1 {name=l135 lab=_11_}
