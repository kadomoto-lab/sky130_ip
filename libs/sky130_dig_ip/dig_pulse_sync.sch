v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_pulse_sync: gate-level schematic of its hardened layout (LibreLane final netlist, 26 logical cells; 44 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -388 -200 0 0 0.6 0.6 {}
T {sequential (6)} 0 -60 0 0 0.5 0.5 {}
T {buffers and clock tree (17)} 0 380 0 0 0.5 0.5 {}
T {logic (3)} 0 1140 0 0 0.5 0.5 {}
C {devices/ipin.sym} -388 0 0 0 {name=p1 lab=src_clk}
C {devices/ipin.sym} -388 40 0 0 {name=p2 lab=src_rst_n}
C {devices/ipin.sym} -388 80 0 0 {name=p3 lab=src_pulse}
C {devices/opin.sym} 2480 0 0 0 {name=p4 lab=src_busy}
C {devices/ipin.sym} -388 120 0 0 {name=p5 lab=dst_clk}
C {devices/ipin.sym} -388 160 0 0 {name=p6 lab=dst_rst_n}
C {devices/opin.sym} 2480 40 0 0 {name=p7 lab=dst_pulse}
C {devices/iopin.sym} 2480 80 0 0 {name=p8 lab=VPWR}
C {devices/iopin.sym} 2480 120 0 0 {name=p9 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 288 30 0 0 {name=x_4_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 868 30 0 0 {name=x_5_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1448 30 0 0 {name=x_6_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2028 30 0 0 {name=x_7_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 288 170 0 0 {name=x_8_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 868 170 0 0 {name=x_9_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 238 460 0 0 {name=xoutput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 818 460 0 0 {name=xoutput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1398 460 0 0 {name=xclkbuf_0_dst_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1978 460 0 0 {name=xclkbuf_0_src_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 238 580 0 0 {name=xclkbuf_1_0__f_dst_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 818 580 0 0 {name=xclkbuf_1_0__f_src_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1398 580 0 0 {name=xclkbuf_1_1__f_dst_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1978 580 0 0 {name=xclkbuf_1_1__f_src_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 238 700 0 0 {name=xclkload0 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 818 700 0 0 {name=xclkload1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1398 700 0 0 {name=xhold6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1978 700 0 0 {name=xhold7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 238 820 0 0 {name=xhold8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 818 820 0 0 {name=xhold9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1398 820 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1978 820 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 238 940 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 258 1230 0 0 {name=x_1_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 838 1230 0 0 {name=x_2_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 1418 1230 0 0 {name=x_3_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 198 10 0 0 {name=l1 lab=clknet_1_0__leaf_src_clk}
C {devices/lab_pin.sym} 198 30 0 0 {name=l2 lab=_0_}
C {devices/lab_pin.sym} 198 50 0 0 {name=l3 lab=net3}
C {devices/lab_pin.sym} 378 10 0 1 {name=l4 lab=src_tgl}
C {devices/lab_pin.sym} 778 10 0 0 {name=l5 lab=clknet_1_1__leaf_src_clk}
C {devices/lab_pin.sym} 778 30 0 0 {name=l6 lab=dst_sr_2_}
C {devices/lab_pin.sym} 778 50 0 0 {name=l7 lab=net3}
C {devices/lab_pin.sym} 958 10 0 1 {name=l8 lab=ack_sr_0_}
C {devices/lab_pin.sym} 1358 10 0 0 {name=l9 lab=clknet_1_0__leaf_src_clk}
C {devices/lab_pin.sym} 1358 30 0 0 {name=l10 lab=net6}
C {devices/lab_pin.sym} 1358 50 0 0 {name=l11 lab=net3}
C {devices/lab_pin.sym} 1538 10 0 1 {name=l12 lab=ack_sr_1_}
C {devices/lab_pin.sym} 1938 10 0 0 {name=l13 lab=clknet_1_0__leaf_dst_clk}
C {devices/lab_pin.sym} 1938 30 0 0 {name=l14 lab=src_tgl}
C {devices/lab_pin.sym} 1938 50 0 0 {name=l15 lab=net1}
C {devices/lab_pin.sym} 2118 10 0 1 {name=l16 lab=dst_sr_0_}
C {devices/lab_pin.sym} 198 150 0 0 {name=l17 lab=clknet_1_0__leaf_dst_clk}
C {devices/lab_pin.sym} 198 170 0 0 {name=l18 lab=net7}
C {devices/lab_pin.sym} 198 190 0 0 {name=l19 lab=net1}
C {devices/lab_pin.sym} 378 150 0 1 {name=l20 lab=dst_sr_1_}
C {devices/lab_pin.sym} 778 150 0 0 {name=l21 lab=clknet_1_1__leaf_dst_clk}
C {devices/lab_pin.sym} 778 170 0 0 {name=l22 lab=net8}
C {devices/lab_pin.sym} 778 190 0 0 {name=l23 lab=net1}
C {devices/lab_pin.sym} 958 150 0 1 {name=l24 lab=dst_sr_2_}
C {devices/lab_pin.sym} 198 460 0 0 {name=l25 lab=net4}
C {devices/lab_pin.sym} 278 460 0 1 {name=l26 lab=dst_pulse}
C {devices/lab_pin.sym} 778 460 0 0 {name=l27 lab=net5}
C {devices/lab_pin.sym} 858 460 0 1 {name=l28 lab=src_busy}
C {devices/lab_pin.sym} 1358 460 0 0 {name=l29 lab=dst_clk}
C {devices/lab_pin.sym} 1438 460 0 1 {name=l30 lab=clknet_0_dst_clk}
C {devices/lab_pin.sym} 1938 460 0 0 {name=l31 lab=src_clk}
C {devices/lab_pin.sym} 2018 460 0 1 {name=l32 lab=clknet_0_src_clk}
C {devices/lab_pin.sym} 198 580 0 0 {name=l33 lab=clknet_0_dst_clk}
C {devices/lab_pin.sym} 278 580 0 1 {name=l34 lab=clknet_1_0__leaf_dst_clk}
C {devices/lab_pin.sym} 778 580 0 0 {name=l35 lab=clknet_0_src_clk}
C {devices/lab_pin.sym} 858 580 0 1 {name=l36 lab=clknet_1_0__leaf_src_clk}
C {devices/lab_pin.sym} 1358 580 0 0 {name=l37 lab=clknet_0_dst_clk}
C {devices/lab_pin.sym} 1438 580 0 1 {name=l38 lab=clknet_1_1__leaf_dst_clk}
C {devices/lab_pin.sym} 1938 580 0 0 {name=l39 lab=clknet_0_src_clk}
C {devices/lab_pin.sym} 2018 580 0 1 {name=l40 lab=clknet_1_1__leaf_src_clk}
C {devices/lab_pin.sym} 198 700 0 0 {name=l41 lab=clknet_1_1__leaf_src_clk}
C {devices/lab_pin.sym} 278 700 0 1 {name=l42 lab=nc_clkload0_X}
C {devices/lab_pin.sym} 778 700 0 0 {name=l43 lab=clknet_1_1__leaf_dst_clk}
C {devices/lab_pin.sym} 858 700 0 1 {name=l44 lab=nc_clkload1_X}
C {devices/lab_pin.sym} 1358 700 0 0 {name=l45 lab=ack_sr_0_}
C {devices/lab_pin.sym} 1438 700 0 1 {name=l46 lab=net6}
C {devices/lab_pin.sym} 1938 700 0 0 {name=l47 lab=dst_sr_0_}
C {devices/lab_pin.sym} 2018 700 0 1 {name=l48 lab=net7}
C {devices/lab_pin.sym} 198 820 0 0 {name=l49 lab=dst_sr_1_}
C {devices/lab_pin.sym} 278 820 0 1 {name=l50 lab=net8}
C {devices/lab_pin.sym} 778 820 0 0 {name=l51 lab=src_tgl}
C {devices/lab_pin.sym} 858 820 0 1 {name=l52 lab=net9}
C {devices/lab_pin.sym} 1358 820 0 0 {name=l53 lab=dst_rst_n}
C {devices/lab_pin.sym} 1438 820 0 1 {name=l54 lab=net1}
C {devices/lab_pin.sym} 1938 820 0 0 {name=l55 lab=src_pulse}
C {devices/lab_pin.sym} 2018 820 0 1 {name=l56 lab=net2}
C {devices/lab_pin.sym} 198 940 0 0 {name=l57 lab=src_rst_n}
C {devices/lab_pin.sym} 278 940 0 1 {name=l58 lab=net3}
C {devices/lab_pin.sym} 198 1210 0 0 {name=l59 lab=dst_sr_1_}
C {devices/lab_pin.sym} 198 1250 0 0 {name=l60 lab=dst_sr_2_}
C {devices/lab_pin.sym} 318 1230 0 1 {name=l61 lab=net4}
C {devices/lab_pin.sym} 778 1210 0 0 {name=l62 lab=ack_sr_1_}
C {devices/lab_pin.sym} 778 1250 0 0 {name=l63 lab=src_tgl}
C {devices/lab_pin.sym} 898 1230 0 1 {name=l64 lab=net5}
C {devices/lab_pin.sym} 1358 1210 0 0 {name=l65 lab=net9}
C {devices/lab_pin.sym} 1358 1250 0 0 {name=l66 lab=net2}
C {devices/lab_pin.sym} 1478 1230 0 1 {name=l67 lab=_0_}
