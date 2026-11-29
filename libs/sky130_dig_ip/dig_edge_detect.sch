v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_edge_detect: gate-level schematic of its hardened layout (LibreLane final netlist, 17 logical cells; 66 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -360 -200 0 0 0.6 0.6 {}
T {sequential (4)} 0 -60 0 0 0.5 0.5 {}
T {buffers and clock tree (10)} 0 380 0 0 0.5 0.5 {}
T {logic (3)} 0 1020 0 0 0.5 0.5 {}
C {devices/ipin.sym} -360 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -360 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -360 80 0 0 {name=p3 lab=din}
C {devices/opin.sym} 1720 0 0 0 {name=p4 lab=rise}
C {devices/opin.sym} 1720 40 0 0 {name=p5 lab=fall}
C {devices/opin.sym} 1720 80 0 0 {name=p6 lab=any}
C {devices/iopin.sym} 1720 120 0 0 {name=p7 lab=VPWR}
C {devices/iopin.sym} 1720 160 0 0 {name=p8 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 260 30 0 0 {name=x_6_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 30 0 0 {name=x_7_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1300 30 0 0 {name=x_8_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 260 170 0 0 {name=x_9_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 210 460 0 0 {name=xoutput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 730 460 0 0 {name=xoutput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1250 460 0 0 {name=xoutput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 210 580 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 730 580 0 0 {name=xclkbuf_1_0__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 1250 580 0 0 {name=xclkbuf_1_1__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 700 0 0 {name=xhold6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 700 0 0 {name=xhold7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 700 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 820 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 230 1110 0 0 {name=x_3_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 750 1110 0 0 {name=x_4_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 1270 1110 0 0 {name=x_5_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 170 10 0 0 {name=l1 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 170 30 0 0 {name=l2 lab=_2_}
C {devices/lab_pin.sym} 170 50 0 0 {name=l3 lab=net2}
C {devices/lab_pin.sym} 350 10 0 1 {name=l4 lab=net5}
C {devices/lab_pin.sym} 690 10 0 0 {name=l5 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 690 30 0 0 {name=l6 lab=_1_}
C {devices/lab_pin.sym} 690 50 0 0 {name=l7 lab=net2}
C {devices/lab_pin.sym} 870 10 0 1 {name=l8 lab=net4}
C {devices/lab_pin.sym} 1210 10 0 0 {name=l9 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 1210 30 0 0 {name=l10 lab=_0_}
C {devices/lab_pin.sym} 1210 50 0 0 {name=l11 lab=net2}
C {devices/lab_pin.sym} 1390 10 0 1 {name=l12 lab=net3}
C {devices/lab_pin.sym} 170 150 0 0 {name=l13 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 170 170 0 0 {name=l14 lab=net1}
C {devices/lab_pin.sym} 170 190 0 0 {name=l15 lab=net2}
C {devices/lab_pin.sym} 350 150 0 1 {name=l16 lab=prev}
C {devices/lab_pin.sym} 170 460 0 0 {name=l17 lab=net3}
C {devices/lab_pin.sym} 250 460 0 1 {name=l18 lab=any}
C {devices/lab_pin.sym} 690 460 0 0 {name=l19 lab=net4}
C {devices/lab_pin.sym} 770 460 0 1 {name=l20 lab=fall}
C {devices/lab_pin.sym} 1210 460 0 0 {name=l21 lab=net5}
C {devices/lab_pin.sym} 1290 460 0 1 {name=l22 lab=rise}
C {devices/lab_pin.sym} 170 580 0 0 {name=l23 lab=clk}
C {devices/lab_pin.sym} 250 580 0 1 {name=l24 lab=clknet_0_clk}
C {devices/lab_pin.sym} 690 580 0 0 {name=l25 lab=clknet_0_clk}
C {devices/lab_pin.sym} 770 580 0 1 {name=l26 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 1210 580 0 0 {name=l27 lab=clknet_0_clk}
C {devices/lab_pin.sym} 1290 580 0 1 {name=l28 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 170 700 0 0 {name=l29 lab=prev}
C {devices/lab_pin.sym} 250 700 0 1 {name=l30 lab=net6}
C {devices/lab_pin.sym} 690 700 0 0 {name=l31 lab=prev}
C {devices/lab_pin.sym} 770 700 0 1 {name=l32 lab=net7}
C {devices/lab_pin.sym} 1210 700 0 0 {name=l33 lab=din}
C {devices/lab_pin.sym} 1290 700 0 1 {name=l34 lab=net1}
C {devices/lab_pin.sym} 170 820 0 0 {name=l35 lab=rst_n}
C {devices/lab_pin.sym} 250 820 0 1 {name=l36 lab=net2}
C {devices/lab_pin.sym} 170 1090 0 0 {name=l37 lab=net1}
C {devices/lab_pin.sym} 170 1130 0 0 {name=l38 lab=net6}
C {devices/lab_pin.sym} 290 1110 0 1 {name=l39 lab=_1_}
C {devices/lab_pin.sym} 690 1090 0 0 {name=l40 lab=net7}
C {devices/lab_pin.sym} 690 1130 0 0 {name=l41 lab=net1}
C {devices/lab_pin.sym} 810 1110 0 1 {name=l42 lab=_2_}
C {devices/lab_pin.sym} 1210 1090 0 0 {name=l43 lab=net6}
C {devices/lab_pin.sym} 1210 1130 0 0 {name=l44 lab=net1}
C {devices/lab_pin.sym} 1330 1110 0 1 {name=l45 lab=_0_}
