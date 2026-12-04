v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_sync2: gate-level schematic of its hardened layout (LibreLane final netlist, 9 logical cells; 32 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -360 -200 0 0 0.6 0.6 {}
T {sequential (2)} 0 -60 0 0 0.5 0.5 {}
T {buffers and clock tree (7)} 0 240 0 0 0.5 0.5 {}
C {devices/ipin.sym} -360 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -360 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -360 80 0 0 {name=p3 lab=d}
C {devices/opin.sym} 1200 0 0 0 {name=p4 lab=q}
C {devices/iopin.sym} 1200 40 0 0 {name=p5 lab=VPWR}
C {devices/iopin.sym} 1200 80 0 0 {name=p6 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 260 30 0 0 {name=x_0_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 30 0 0 {name=x_1_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 210 320 0 0 {name=xoutput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 730 320 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 210 440 0 0 {name=xclkbuf_1_0__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 730 440 0 0 {name=xclkbuf_1_1__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 560 0 0 {name=xhold4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 560 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 680 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 170 10 0 0 {name=l1 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 170 30 0 0 {name=l2 lab=net4}
C {devices/lab_pin.sym} 170 50 0 0 {name=l3 lab=net2}
C {devices/lab_pin.sym} 350 10 0 1 {name=l4 lab=net3}
C {devices/lab_pin.sym} 690 10 0 0 {name=l5 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 690 30 0 0 {name=l6 lab=net1}
C {devices/lab_pin.sym} 690 50 0 0 {name=l7 lab=net2}
C {devices/lab_pin.sym} 870 10 0 1 {name=l8 lab=meta}
C {devices/lab_pin.sym} 170 320 0 0 {name=l9 lab=net3}
C {devices/lab_pin.sym} 250 320 0 1 {name=l10 lab=q}
C {devices/lab_pin.sym} 690 320 0 0 {name=l11 lab=clk}
C {devices/lab_pin.sym} 770 320 0 1 {name=l12 lab=clknet_0_clk}
C {devices/lab_pin.sym} 170 440 0 0 {name=l13 lab=clknet_0_clk}
C {devices/lab_pin.sym} 250 440 0 1 {name=l14 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 690 440 0 0 {name=l15 lab=clknet_0_clk}
C {devices/lab_pin.sym} 770 440 0 1 {name=l16 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 170 560 0 0 {name=l17 lab=meta}
C {devices/lab_pin.sym} 250 560 0 1 {name=l18 lab=net4}
C {devices/lab_pin.sym} 690 560 0 0 {name=l19 lab=d}
C {devices/lab_pin.sym} 770 560 0 1 {name=l20 lab=net1}
C {devices/lab_pin.sym} 170 680 0 0 {name=l21 lab=rst_n}
C {devices/lab_pin.sym} 250 680 0 1 {name=l22 lab=net2}
