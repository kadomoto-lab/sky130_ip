v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_reset_sync: gate-level schematic of its hardened layout (LibreLane final netlist, 9 logical cells; 93 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -360 -200 0 0 0.6 0.6 {}
T {sequential (2)} 0 -60 0 0 0.5 0.5 {}
T {tie (1)} 0 240 0 0 0.5 0.5 {}
T {buffers and clock tree (6)} 0 540 0 0 0.5 0.5 {}
C {devices/ipin.sym} -360 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -360 40 0 0 {name=p2 lab=rst_n}
C {devices/opin.sym} 1200 0 0 0 {name=p3 lab=rst_n_out}
C {devices/iopin.sym} 1200 40 0 0 {name=p4 lab=VPWR}
C {devices/iopin.sym} 1200 80 0 0 {name=p5 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 260 30 0 0 {name=x_1_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 30 0 0 {name=x_2_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 180 330 0 0 {name=x_1__3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 210 620 0 0 {name=xoutput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 730 620 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 210 740 0 0 {name=xclkbuf_1_0__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 730 740 0 0 {name=xclkbuf_1_1__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 860 0 0 {name=xhold4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 860 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 170 10 0 0 {name=l1 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 170 30 0 0 {name=l2 lab=net}
C {devices/lab_pin.sym} 170 50 0 0 {name=l3 lab=net1}
C {devices/lab_pin.sym} 350 10 0 1 {name=l4 lab=sr_0_}
C {devices/lab_pin.sym} 690 10 0 0 {name=l5 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 690 30 0 0 {name=l6 lab=net3}
C {devices/lab_pin.sym} 690 50 0 0 {name=l7 lab=net1}
C {devices/lab_pin.sym} 870 10 0 1 {name=l8 lab=net2}
C {devices/lab_pin.sym} 240 310 0 1 {name=l9 lab=net}
C {devices/lab_pin.sym} 240 350 0 1 {name=l10 lab=nc__1__3_LO}
C {devices/lab_pin.sym} 170 620 0 0 {name=l11 lab=net2}
C {devices/lab_pin.sym} 250 620 0 1 {name=l12 lab=rst_n_out}
C {devices/lab_pin.sym} 690 620 0 0 {name=l13 lab=clk}
C {devices/lab_pin.sym} 770 620 0 1 {name=l14 lab=clknet_0_clk}
C {devices/lab_pin.sym} 170 740 0 0 {name=l15 lab=clknet_0_clk}
C {devices/lab_pin.sym} 250 740 0 1 {name=l16 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 690 740 0 0 {name=l17 lab=clknet_0_clk}
C {devices/lab_pin.sym} 770 740 0 1 {name=l18 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 170 860 0 0 {name=l19 lab=sr_0_}
C {devices/lab_pin.sym} 250 860 0 1 {name=l20 lab=net3}
C {devices/lab_pin.sym} 690 860 0 0 {name=l21 lab=rst_n}
C {devices/lab_pin.sym} 770 860 0 1 {name=l22 lab=net1}
