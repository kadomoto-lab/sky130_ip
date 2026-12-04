v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_clk_div: gate-level schematic of its hardened layout (LibreLane final netlist, 250 logical cells; 349 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -360 -200 0 0 0.6 0.6 {}
T {sequential (34)} 0 -60 0 0 0.5 0.5 {}
T {buffers and clock tree (48)} 0 520 0 0 0.5 0.5 {}
T {logic (168)} 0 1160 0 0 0.5 0.5 {}
C {devices/ipin.sym} -360 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -360 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -360 80 0 0 {name=p3 lab=en}
C {devices/ipin.sym} -360 120 0 0 {name=p4 lab=div[15]}
C {devices/ipin.sym} -360 160 0 0 {name=p5 lab=div[14]}
C {devices/ipin.sym} -360 200 0 0 {name=p6 lab=div[13]}
C {devices/ipin.sym} -360 240 0 0 {name=p7 lab=div[12]}
C {devices/ipin.sym} -360 280 0 0 {name=p8 lab=div[11]}
C {devices/ipin.sym} -360 320 0 0 {name=p9 lab=div[10]}
C {devices/ipin.sym} -360 360 0 0 {name=p10 lab=div[9]}
C {devices/ipin.sym} -360 400 0 0 {name=p11 lab=div[8]}
C {devices/ipin.sym} -360 440 0 0 {name=p12 lab=div[7]}
C {devices/ipin.sym} -360 480 0 0 {name=p13 lab=div[6]}
C {devices/ipin.sym} -360 520 0 0 {name=p14 lab=div[5]}
C {devices/ipin.sym} -360 560 0 0 {name=p15 lab=div[4]}
C {devices/ipin.sym} -360 600 0 0 {name=p16 lab=div[3]}
C {devices/ipin.sym} -360 640 0 0 {name=p17 lab=div[2]}
C {devices/ipin.sym} -360 680 0 0 {name=p18 lab=div[1]}
C {devices/ipin.sym} -360 720 0 0 {name=p19 lab=div[0]}
C {devices/opin.sym} 7960 0 0 0 {name=p20 lab=clk_out}
C {devices/opin.sym} 7960 40 0 0 {name=p21 lab=tick}
C {devices/iopin.sym} 7960 80 0 0 {name=p22 lab=VPWR}
C {devices/iopin.sym} 7960 120 0 0 {name=p23 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 260 30 0 0 {name=x_336_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 30 0 0 {name=x_337_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1300 30 0 0 {name=x_339_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1820 30 0 0 {name=x_340_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2340 30 0 0 {name=x_341_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2860 30 0 0 {name=x_342_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3380 30 0 0 {name=x_343_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3900 30 0 0 {name=x_344_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4420 30 0 0 {name=x_345_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4940 30 0 0 {name=x_346_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5460 30 0 0 {name=x_347_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5980 30 0 0 {name=x_348_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6500 30 0 0 {name=x_349_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7020 30 0 0 {name=x_350_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7540 30 0 0 {name=x_351_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 260 170 0 0 {name=x_352_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 170 0 0 {name=x_353_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1300 170 0 0 {name=x_354_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1820 170 0 0 {name=x_355_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2340 170 0 0 {name=x_356_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2860 170 0 0 {name=x_357_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3380 170 0 0 {name=x_358_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3900 170 0 0 {name=x_359_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4420 170 0 0 {name=x_360_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4940 170 0 0 {name=x_361_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5460 170 0 0 {name=x_362_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5980 170 0 0 {name=x_363_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6500 170 0 0 {name=x_364_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7020 170 0 0 {name=x_365_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7540 170 0 0 {name=x_366_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 260 310 0 0 {name=x_367_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 310 0 0 {name=x_368_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1300 310 0 0 {name=x_369_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 1820 310 0 0 {name=x_338_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 210 600 0 0 {name=xload_slew28 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 730 600 0 0 {name=xload_slew31 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1250 600 0 0 {name=xfanout23 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1770 600 0 0 {name=xfanout25 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2290 600 0 0 {name=xoutput19 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2810 600 0 0 {name=xoutput20 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 3330 600 0 0 {name=xclkload0 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 3850 600 0 0 {name=xclkload1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4370 600 0 0 {name=xclkload2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 4890 600 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 5410 600 0 0 {name=xclkbuf_2_0__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 5930 600 0 0 {name=xclkbuf_2_1__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 6450 600 0 0 {name=xclkbuf_2_2__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 6970 600 0 0 {name=xclkbuf_2_3__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 600 0 0 {name=xfanout21 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 720 0 0 {name=xfanout22 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 720 0 0 {name=xfanout24 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 720 0 0 {name=xfanout26 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 720 0 0 {name=xfanout27 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 720 0 0 {name=xfanout29 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 720 0 0 {name=xfanout30 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 720 0 0 {name=xfanout32 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 720 0 0 {name=xhold33 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 720 0 0 {name=xhold34 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 720 0 0 {name=xhold35 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 720 0 0 {name=xhold36 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 720 0 0 {name=xhold37 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 720 0 0 {name=xhold38 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 720 0 0 {name=xhold39 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 720 0 0 {name=xhold40 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 840 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 840 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 840 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 840 0 0 {name=xinput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 840 0 0 {name=xinput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 840 0 0 {name=xinput6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 840 0 0 {name=xinput7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 840 0 0 {name=xinput8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 840 0 0 {name=xinput9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 840 0 0 {name=xinput10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 840 0 0 {name=xinput11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 840 0 0 {name=xinput12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 840 0 0 {name=xinput13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 840 0 0 {name=xinput14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 840 0 0 {name=xinput15 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 960 0 0 {name=xinput16 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 960 0 0 {name=xinput17 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 960 0 0 {name=xinput18 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 250 1290 0 0 {name=x_208_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 770 1290 0 0 {name=x_212_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21bo_2.sym} 1290 1270 0 0 {name=x_200_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21bo_2.sym} 1810 1270 0 0 {name=x_203_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 2330 1270 0 0 {name=x_218_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 2850 1270 0 0 {name=x_242_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 3370 1270 0 0 {name=x_246_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 3890 1270 0 0 {name=x_250_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 4410 1270 0 0 {name=x_268_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 4930 1270 0 0 {name=x_277_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 5450 1270 0 0 {name=x_196_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 5970 1270 0 0 {name=x_224_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 6490 1270 0 0 {name=x_236_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 7010 1290 0 0 {name=x_297_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 7530 1290 0 0 {name=x_320_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 250 1550 0 0 {name=x_311_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 770 1570 0 0 {name=x_243_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 1290 1550 0 0 {name=x_238_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 1810 1570 0 0 {name=x_296_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 2330 1570 0 0 {name=x_298_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 2850 1570 0 0 {name=x_299_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 3370 1570 0 0 {name=x_300_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221oi_2.sym} 3890 1570 0 0 {name=x_305_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2111o_2.sym} 4410 1570 0 0 {name=x_239_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 4910 1510 0 0 {name=x_186_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5430 1510 0 0 {name=x_282_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 5950 1530 0 0 {name=x_197_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 6470 1530 0 0 {name=x_223_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 6990 1530 0 0 {name=x_237_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 7510 1530 0 0 {name=x_248_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 230 1790 0 0 {name=x_249_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 750 1790 0 0 {name=x_257_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 1270 1790 0 0 {name=x_266_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 1790 1790 0 0 {name=x_267_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 2310 1790 0 0 {name=x_275_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 2830 1790 0 0 {name=x_276_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 3350 1790 0 0 {name=x_285_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 3870 1790 0 0 {name=x_251_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 4390 1790 0 0 {name=x_254_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 4910 1790 0 0 {name=x_260_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 5430 1790 0 0 {name=x_263_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 5950 1790 0 0 {name=x_269_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 6470 1790 0 0 {name=x_272_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 6990 1790 0 0 {name=x_278_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 7510 1790 0 0 {name=x_281_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 230 2050 0 0 {name=x_284_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 750 2050 0 0 {name=x_287_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 1270 2070 0 0 {name=x_252_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 1790 2070 0 0 {name=x_261_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 2310 2070 0 0 {name=x_270_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 2830 2070 0 0 {name=x_280_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3330 2020 0 0 {name=x_168_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3850 2020 0 0 {name=x_169_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4370 2020 0 0 {name=x_170_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4890 2020 0 0 {name=x_171_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5410 2020 0 0 {name=x_172_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5930 2020 0 0 {name=x_173_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6450 2020 0 0 {name=x_174_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6970 2020 0 0 {name=x_175_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7490 2020 0 0 {name=x_176_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 210 2280 0 0 {name=x_177_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 730 2280 0 0 {name=x_178_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1250 2280 0 0 {name=x_179_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1770 2280 0 0 {name=x_313_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2290 2290 0 0 {name=x_228_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2810 2290 0 0 {name=x_322_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3330 2290 0 0 {name=x_323_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3850 2290 0 0 {name=x_324_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4370 2290 0 0 {name=x_325_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4890 2290 0 0 {name=x_326_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5410 2290 0 0 {name=x_327_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5930 2290 0 0 {name=x_328_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6450 2290 0 0 {name=x_329_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6970 2290 0 0 {name=x_330_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7490 2290 0 0 {name=x_331_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 210 2550 0 0 {name=x_332_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 730 2550 0 0 {name=x_333_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1250 2550 0 0 {name=x_334_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1770 2550 0 0 {name=x_335_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 2310 2550 0 0 {name=x_210_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 2830 2550 0 0 {name=x_247_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 3350 2550 0 0 {name=x_255_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 3870 2550 0 0 {name=x_259_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 4390 2550 0 0 {name=x_264_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 4910 2550 0 0 {name=x_273_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5430 2550 0 0 {name=x_288_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5950 2550 0 0 {name=x_303_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 6470 2550 0 0 {name=x_226_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 6990 2550 0 0 {name=x_227_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 7510 2550 0 0 {name=x_290_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 230 2810 0 0 {name=x_291_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 750 2810 0 0 {name=x_312_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 1270 2830 0 0 {name=x_241_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand4_2.sym} 1790 2850 0 0 {name=x_221_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2310 2810 0 0 {name=x_190_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2830 2810 0 0 {name=x_191_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3350 2810 0 0 {name=x_231_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3870 2810 0 0 {name=x_258_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4390 2810 0 0 {name=x_294_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4910 2810 0 0 {name=x_295_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3_2.sym} 5430 2830 0 0 {name=x_185_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 5970 2850 0 0 {name=x_321_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 6490 2830 0 0 {name=x_319_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 7010 2830 0 0 {name=x_195_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 7530 2830 0 0 {name=x_215_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 250 3090 0 0 {name=x_217_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 770 3090 0 0 {name=x_222_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 1290 3090 0 0 {name=x_234_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 1810 3110 0 0 {name=x_302_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o31ai_2.sym} 2330 3110 0 0 {name=x_209_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o31ai_2.sym} 2850 3110 0 0 {name=x_235_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o31ai_2.sym} 3370 3110 0 0 {name=x_240_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o41a_2.sym} 3890 3130 0 0 {name=x_214_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o41a_2.sym} 4410 3130 0 0 {name=x_245_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 4930 3110 0 0 {name=x_289_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 5450 3130 0 0 {name=x_306_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 5970 3130 0 0 {name=x_308_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 6490 3130 0 0 {name=x_309_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2111ai_2.sym} 7010 3130 0 0 {name=x_307_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 7510 3070 0 0 {name=x_181_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 230 3330 0 0 {name=x_253_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 750 3330 0 0 {name=x_256_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 1270 3330 0 0 {name=x_262_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 1790 3330 0 0 {name=x_265_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 2310 3330 0 0 {name=x_271_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 2830 3330 0 0 {name=x_274_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 3350 3330 0 0 {name=x_279_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 3870 3330 0 0 {name=x_283_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4390 3330 0 0 {name=x_286_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4910 3330 0 0 {name=x_304_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 5430 3350 0 0 {name=x_187_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 5950 3350 0 0 {name=x_194_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 6470 3350 0 0 {name=x_199_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 6990 3350 0 0 {name=x_216_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 7510 3350 0 0 {name=x_229_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 230 3610 0 0 {name=x_233_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 750 3610 0 0 {name=x_317_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 1270 3610 0 0 {name=x_318_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 1790 3610 0 0 {name=x_198_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 2310 3630 0 0 {name=x_180_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 2830 3630 0 0 {name=x_182_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 3350 3630 0 0 {name=x_183_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 3870 3630 0 0 {name=x_184_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 4390 3630 0 0 {name=x_188_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 4910 3630 0 0 {name=x_189_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 5430 3630 0 0 {name=x_192_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 5950 3630 0 0 {name=x_193_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 6470 3630 0 0 {name=x_213_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 6990 3630 0 0 {name=x_244_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 7510 3630 0 0 {name=x_301_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 230 3890 0 0 {name=x_314_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 750 3890 0 0 {name=x_315_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 1270 3890 0 0 {name=x_316_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 1790 3890 0 0 {name=x_202_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 2310 3890 0 0 {name=x_205_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 2830 3890 0 0 {name=x_310_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 3350 3850 0 0 {name=x_204_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 3870 3850 0 0 {name=x_211_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 4390 3850 0 0 {name=x_219_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 4910 3850 0 0 {name=x_220_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 5430 3850 0 0 {name=x_232_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 5950 3850 0 0 {name=x_201_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 6470 3850 0 0 {name=x_206_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 6990 3850 0 0 {name=x_207_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 7510 3850 0 0 {name=x_225_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 230 4110 0 0 {name=x_230_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 750 4110 0 0 {name=x_292_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 1270 4110 0 0 {name=x_293_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 170 10 0 0 {name=l1 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 170 30 0 0 {name=l2 lab=_017_}
C {devices/lab_pin.sym} 170 50 0 0 {name=l3 lab=net31}
C {devices/lab_pin.sym} 350 10 0 1 {name=l4 lab=net19}
C {devices/lab_pin.sym} 690 10 0 0 {name=l5 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 690 30 0 0 {name=l6 lab=_018_}
C {devices/lab_pin.sym} 690 50 0 0 {name=l7 lab=net27}
C {devices/lab_pin.sym} 870 10 0 1 {name=l8 lab=div_q_0_}
C {devices/lab_pin.sym} 1210 10 0 0 {name=l9 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 1210 30 0 0 {name=l10 lab=_020_}
C {devices/lab_pin.sym} 1210 50 0 0 {name=l11 lab=net28}
C {devices/lab_pin.sym} 1390 10 0 1 {name=l12 lab=div_q_2_}
C {devices/lab_pin.sym} 1730 10 0 0 {name=l13 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 1730 30 0 0 {name=l14 lab=_021_}
C {devices/lab_pin.sym} 1730 50 0 0 {name=l15 lab=net28}
C {devices/lab_pin.sym} 1910 10 0 1 {name=l16 lab=div_q_3_}
C {devices/lab_pin.sym} 2250 10 0 0 {name=l17 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 2250 30 0 0 {name=l18 lab=_022_}
C {devices/lab_pin.sym} 2250 50 0 0 {name=l19 lab=net28}
C {devices/lab_pin.sym} 2430 10 0 1 {name=l20 lab=div_q_4_}
C {devices/lab_pin.sym} 2770 10 0 0 {name=l21 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 2770 30 0 0 {name=l22 lab=_023_}
C {devices/lab_pin.sym} 2770 50 0 0 {name=l23 lab=net28}
C {devices/lab_pin.sym} 2950 10 0 1 {name=l24 lab=div_q_5_}
C {devices/lab_pin.sym} 3290 10 0 0 {name=l25 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 3290 30 0 0 {name=l26 lab=_024_}
C {devices/lab_pin.sym} 3290 50 0 0 {name=l27 lab=net28}
C {devices/lab_pin.sym} 3470 10 0 1 {name=l28 lab=div_q_6_}
C {devices/lab_pin.sym} 3810 10 0 0 {name=l29 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 3810 30 0 0 {name=l30 lab=_025_}
C {devices/lab_pin.sym} 3810 50 0 0 {name=l31 lab=net28}
C {devices/lab_pin.sym} 3990 10 0 1 {name=l32 lab=div_q_7_}
C {devices/lab_pin.sym} 4330 10 0 0 {name=l33 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 4330 30 0 0 {name=l34 lab=_026_}
C {devices/lab_pin.sym} 4330 50 0 0 {name=l35 lab=net28}
C {devices/lab_pin.sym} 4510 10 0 1 {name=l36 lab=div_q_8_}
C {devices/lab_pin.sym} 4850 10 0 0 {name=l37 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 4850 30 0 0 {name=l38 lab=_027_}
C {devices/lab_pin.sym} 4850 50 0 0 {name=l39 lab=net28}
C {devices/lab_pin.sym} 5030 10 0 1 {name=l40 lab=div_q_9_}
C {devices/lab_pin.sym} 5370 10 0 0 {name=l41 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 5370 30 0 0 {name=l42 lab=_028_}
C {devices/lab_pin.sym} 5370 50 0 0 {name=l43 lab=net29}
C {devices/lab_pin.sym} 5550 10 0 1 {name=l44 lab=div_q_10_}
C {devices/lab_pin.sym} 5890 10 0 0 {name=l45 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 5890 30 0 0 {name=l46 lab=_029_}
C {devices/lab_pin.sym} 5890 50 0 0 {name=l47 lab=net29}
C {devices/lab_pin.sym} 6070 10 0 1 {name=l48 lab=div_q_11_}
C {devices/lab_pin.sym} 6410 10 0 0 {name=l49 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 6410 30 0 0 {name=l50 lab=_030_}
C {devices/lab_pin.sym} 6410 50 0 0 {name=l51 lab=net29}
C {devices/lab_pin.sym} 6590 10 0 1 {name=l52 lab=div_q_12_}
C {devices/lab_pin.sym} 6930 10 0 0 {name=l53 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 6930 30 0 0 {name=l54 lab=_031_}
C {devices/lab_pin.sym} 6930 50 0 0 {name=l55 lab=net29}
C {devices/lab_pin.sym} 7110 10 0 1 {name=l56 lab=div_q_13_}
C {devices/lab_pin.sym} 7450 10 0 0 {name=l57 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 7450 30 0 0 {name=l58 lab=_032_}
C {devices/lab_pin.sym} 7450 50 0 0 {name=l59 lab=net29}
C {devices/lab_pin.sym} 7630 10 0 1 {name=l60 lab=div_q_14_}
C {devices/lab_pin.sym} 170 150 0 0 {name=l61 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 170 170 0 0 {name=l62 lab=_033_}
C {devices/lab_pin.sym} 170 190 0 0 {name=l63 lab=net29}
C {devices/lab_pin.sym} 350 150 0 1 {name=l64 lab=div_q_15_}
C {devices/lab_pin.sym} 690 150 0 0 {name=l65 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 690 170 0 0 {name=l66 lab=_000_}
C {devices/lab_pin.sym} 690 190 0 0 {name=l67 lab=net31}
C {devices/lab_pin.sym} 870 150 0 1 {name=l68 lab=net20}
C {devices/lab_pin.sym} 1210 150 0 0 {name=l69 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 1210 170 0 0 {name=l70 lab=_001_}
C {devices/lab_pin.sym} 1210 190 0 0 {name=l71 lab=net30}
C {devices/lab_pin.sym} 1390 150 0 1 {name=l72 lab=cnt_0_}
C {devices/lab_pin.sym} 1730 150 0 0 {name=l73 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 1730 170 0 0 {name=l74 lab=_008_}
C {devices/lab_pin.sym} 1730 190 0 0 {name=l75 lab=net30}
C {devices/lab_pin.sym} 1910 150 0 1 {name=l76 lab=cnt_1_}
C {devices/lab_pin.sym} 2250 150 0 0 {name=l77 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 2250 170 0 0 {name=l78 lab=_009_}
C {devices/lab_pin.sym} 2250 190 0 0 {name=l79 lab=net30}
C {devices/lab_pin.sym} 2430 150 0 1 {name=l80 lab=cnt_2_}
C {devices/lab_pin.sym} 2770 150 0 0 {name=l81 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 2770 170 0 0 {name=l82 lab=_010_}
C {devices/lab_pin.sym} 2770 190 0 0 {name=l83 lab=net31}
C {devices/lab_pin.sym} 2950 150 0 1 {name=l84 lab=cnt_3_}
C {devices/lab_pin.sym} 3290 150 0 0 {name=l85 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 3290 170 0 0 {name=l86 lab=_011_}
C {devices/lab_pin.sym} 3290 190 0 0 {name=l87 lab=net31}
C {devices/lab_pin.sym} 3470 150 0 1 {name=l88 lab=cnt_4_}
C {devices/lab_pin.sym} 3810 150 0 0 {name=l89 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 3810 170 0 0 {name=l90 lab=_012_}
C {devices/lab_pin.sym} 3810 190 0 0 {name=l91 lab=net31}
C {devices/lab_pin.sym} 3990 150 0 1 {name=l92 lab=cnt_5_}
C {devices/lab_pin.sym} 4330 150 0 0 {name=l93 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 4330 170 0 0 {name=l94 lab=_013_}
C {devices/lab_pin.sym} 4330 190 0 0 {name=l95 lab=net31}
C {devices/lab_pin.sym} 4510 150 0 1 {name=l96 lab=cnt_6_}
C {devices/lab_pin.sym} 4850 150 0 0 {name=l97 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 4850 170 0 0 {name=l98 lab=_014_}
C {devices/lab_pin.sym} 4850 190 0 0 {name=l99 lab=net31}
C {devices/lab_pin.sym} 5030 150 0 1 {name=l100 lab=cnt_7_}
C {devices/lab_pin.sym} 5370 150 0 0 {name=l101 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 5370 170 0 0 {name=l102 lab=_015_}
C {devices/lab_pin.sym} 5370 190 0 0 {name=l103 lab=net32}
C {devices/lab_pin.sym} 5550 150 0 1 {name=l104 lab=cnt_8_}
C {devices/lab_pin.sym} 5890 150 0 0 {name=l105 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 5890 170 0 0 {name=l106 lab=_016_}
C {devices/lab_pin.sym} 5890 190 0 0 {name=l107 lab=net32}
C {devices/lab_pin.sym} 6070 150 0 1 {name=l108 lab=cnt_9_}
C {devices/lab_pin.sym} 6410 150 0 0 {name=l109 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 6410 170 0 0 {name=l110 lab=_002_}
C {devices/lab_pin.sym} 6410 190 0 0 {name=l111 lab=net32}
C {devices/lab_pin.sym} 6590 150 0 1 {name=l112 lab=cnt_10_}
C {devices/lab_pin.sym} 6930 150 0 0 {name=l113 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 6930 170 0 0 {name=l114 lab=_003_}
C {devices/lab_pin.sym} 6930 190 0 0 {name=l115 lab=net32}
C {devices/lab_pin.sym} 7110 150 0 1 {name=l116 lab=cnt_11_}
C {devices/lab_pin.sym} 7450 150 0 0 {name=l117 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 7450 170 0 0 {name=l118 lab=_004_}
C {devices/lab_pin.sym} 7450 190 0 0 {name=l119 lab=net32}
C {devices/lab_pin.sym} 7630 150 0 1 {name=l120 lab=cnt_12_}
C {devices/lab_pin.sym} 170 290 0 0 {name=l121 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 170 310 0 0 {name=l122 lab=_005_}
C {devices/lab_pin.sym} 170 330 0 0 {name=l123 lab=net32}
C {devices/lab_pin.sym} 350 290 0 1 {name=l124 lab=cnt_13_}
C {devices/lab_pin.sym} 690 290 0 0 {name=l125 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 690 310 0 0 {name=l126 lab=_006_}
C {devices/lab_pin.sym} 690 330 0 0 {name=l127 lab=net32}
C {devices/lab_pin.sym} 870 290 0 1 {name=l128 lab=cnt_14_}
C {devices/lab_pin.sym} 1210 290 0 0 {name=l129 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 1210 310 0 0 {name=l130 lab=_007_}
C {devices/lab_pin.sym} 1210 330 0 0 {name=l131 lab=net32}
C {devices/lab_pin.sym} 1390 290 0 1 {name=l132 lab=cnt_15_}
C {devices/lab_pin.sym} 1730 290 0 0 {name=l133 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 1730 310 0 0 {name=l134 lab=_019_}
C {devices/lab_pin.sym} 1730 330 0 0 {name=l135 lab=net28}
C {devices/lab_pin.sym} 1910 290 0 1 {name=l136 lab=div_q_1_}
C {devices/lab_pin.sym} 170 600 0 0 {name=l137 lab=net27}
C {devices/lab_pin.sym} 250 600 0 1 {name=l138 lab=net28}
C {devices/lab_pin.sym} 690 600 0 0 {name=l139 lab=net30}
C {devices/lab_pin.sym} 770 600 0 1 {name=l140 lab=net31}
C {devices/lab_pin.sym} 1210 600 0 0 {name=l141 lab=_145_}
C {devices/lab_pin.sym} 1290 600 0 1 {name=l142 lab=net23}
C {devices/lab_pin.sym} 1730 600 0 0 {name=l143 lab=_038_}
C {devices/lab_pin.sym} 1810 600 0 1 {name=l144 lab=net25}
C {devices/lab_pin.sym} 2250 600 0 0 {name=l145 lab=net19}
C {devices/lab_pin.sym} 2330 600 0 1 {name=l146 lab=clk_out}
C {devices/lab_pin.sym} 2770 600 0 0 {name=l147 lab=net20}
C {devices/lab_pin.sym} 2850 600 0 1 {name=l148 lab=tick}
C {devices/lab_pin.sym} 3290 600 0 0 {name=l149 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 3370 600 0 1 {name=l150 lab=nc_clkload0_X}
C {devices/lab_pin.sym} 3810 600 0 0 {name=l151 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 3890 600 0 1 {name=l152 lab=nc_clkload1_X}
C {devices/lab_pin.sym} 4330 600 0 0 {name=l153 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 4410 600 0 1 {name=l154 lab=nc_clkload2_X}
C {devices/lab_pin.sym} 4850 600 0 0 {name=l155 lab=clk}
C {devices/lab_pin.sym} 4930 600 0 1 {name=l156 lab=clknet_0_clk}
C {devices/lab_pin.sym} 5370 600 0 0 {name=l157 lab=clknet_0_clk}
C {devices/lab_pin.sym} 5450 600 0 1 {name=l158 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 5890 600 0 0 {name=l159 lab=clknet_0_clk}
C {devices/lab_pin.sym} 5970 600 0 1 {name=l160 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 6410 600 0 0 {name=l161 lab=clknet_0_clk}
C {devices/lab_pin.sym} 6490 600 0 1 {name=l162 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 6930 600 0 0 {name=l163 lab=clknet_0_clk}
C {devices/lab_pin.sym} 7010 600 0 1 {name=l164 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 7450 600 0 0 {name=l165 lab=_095_}
C {devices/lab_pin.sym} 7530 600 0 1 {name=l166 lab=net21}
C {devices/lab_pin.sym} 170 720 0 0 {name=l167 lab=_095_}
C {devices/lab_pin.sym} 250 720 0 1 {name=l168 lab=net22}
C {devices/lab_pin.sym} 690 720 0 0 {name=l169 lab=_145_}
C {devices/lab_pin.sym} 770 720 0 1 {name=l170 lab=net24}
C {devices/lab_pin.sym} 1210 720 0 0 {name=l171 lab=_038_}
C {devices/lab_pin.sym} 1290 720 0 1 {name=l172 lab=net26}
C {devices/lab_pin.sym} 1730 720 0 0 {name=l173 lab=net18}
C {devices/lab_pin.sym} 1810 720 0 1 {name=l174 lab=net27}
C {devices/lab_pin.sym} 2250 720 0 0 {name=l175 lab=net18}
C {devices/lab_pin.sym} 2330 720 0 1 {name=l176 lab=net29}
C {devices/lab_pin.sym} 2770 720 0 0 {name=l177 lab=net18}
C {devices/lab_pin.sym} 2850 720 0 1 {name=l178 lab=net30}
C {devices/lab_pin.sym} 3290 720 0 0 {name=l179 lab=net18}
C {devices/lab_pin.sym} 3370 720 0 1 {name=l180 lab=net32}
C {devices/lab_pin.sym} 3810 720 0 0 {name=l181 lab=net19}
C {devices/lab_pin.sym} 3890 720 0 1 {name=l182 lab=net33}
C {devices/lab_pin.sym} 4330 720 0 0 {name=l183 lab=div_q_7_}
C {devices/lab_pin.sym} 4410 720 0 1 {name=l184 lab=net34}
C {devices/lab_pin.sym} 4850 720 0 0 {name=l185 lab=div_q_10_}
C {devices/lab_pin.sym} 4930 720 0 1 {name=l186 lab=net35}
C {devices/lab_pin.sym} 5370 720 0 0 {name=l187 lab=div_q_12_}
C {devices/lab_pin.sym} 5450 720 0 1 {name=l188 lab=net36}
C {devices/lab_pin.sym} 5890 720 0 0 {name=l189 lab=div_q_11_}
C {devices/lab_pin.sym} 5970 720 0 1 {name=l190 lab=net37}
C {devices/lab_pin.sym} 6410 720 0 0 {name=l191 lab=div_q_3_}
C {devices/lab_pin.sym} 6490 720 0 1 {name=l192 lab=net38}
C {devices/lab_pin.sym} 6930 720 0 0 {name=l193 lab=div_q_15_}
C {devices/lab_pin.sym} 7010 720 0 1 {name=l194 lab=net39}
C {devices/lab_pin.sym} 7450 720 0 0 {name=l195 lab=div_q_14_}
C {devices/lab_pin.sym} 7530 720 0 1 {name=l196 lab=net40}
C {devices/lab_pin.sym} 170 840 0 0 {name=l197 lab=div[0]}
C {devices/lab_pin.sym} 250 840 0 1 {name=l198 lab=net1}
C {devices/lab_pin.sym} 690 840 0 0 {name=l199 lab=div[10]}
C {devices/lab_pin.sym} 770 840 0 1 {name=l200 lab=net2}
C {devices/lab_pin.sym} 1210 840 0 0 {name=l201 lab=div[11]}
C {devices/lab_pin.sym} 1290 840 0 1 {name=l202 lab=net3}
C {devices/lab_pin.sym} 1730 840 0 0 {name=l203 lab=div[12]}
C {devices/lab_pin.sym} 1810 840 0 1 {name=l204 lab=net4}
C {devices/lab_pin.sym} 2250 840 0 0 {name=l205 lab=div[13]}
C {devices/lab_pin.sym} 2330 840 0 1 {name=l206 lab=net5}
C {devices/lab_pin.sym} 2770 840 0 0 {name=l207 lab=div[14]}
C {devices/lab_pin.sym} 2850 840 0 1 {name=l208 lab=net6}
C {devices/lab_pin.sym} 3290 840 0 0 {name=l209 lab=div[15]}
C {devices/lab_pin.sym} 3370 840 0 1 {name=l210 lab=net7}
C {devices/lab_pin.sym} 3810 840 0 0 {name=l211 lab=div[1]}
C {devices/lab_pin.sym} 3890 840 0 1 {name=l212 lab=net8}
C {devices/lab_pin.sym} 4330 840 0 0 {name=l213 lab=div[2]}
C {devices/lab_pin.sym} 4410 840 0 1 {name=l214 lab=net9}
C {devices/lab_pin.sym} 4850 840 0 0 {name=l215 lab=div[3]}
C {devices/lab_pin.sym} 4930 840 0 1 {name=l216 lab=net10}
C {devices/lab_pin.sym} 5370 840 0 0 {name=l217 lab=div[4]}
C {devices/lab_pin.sym} 5450 840 0 1 {name=l218 lab=net11}
C {devices/lab_pin.sym} 5890 840 0 0 {name=l219 lab=div[5]}
C {devices/lab_pin.sym} 5970 840 0 1 {name=l220 lab=net12}
C {devices/lab_pin.sym} 6410 840 0 0 {name=l221 lab=div[6]}
C {devices/lab_pin.sym} 6490 840 0 1 {name=l222 lab=net13}
C {devices/lab_pin.sym} 6930 840 0 0 {name=l223 lab=div[7]}
C {devices/lab_pin.sym} 7010 840 0 1 {name=l224 lab=net14}
C {devices/lab_pin.sym} 7450 840 0 0 {name=l225 lab=div[8]}
C {devices/lab_pin.sym} 7530 840 0 1 {name=l226 lab=net15}
C {devices/lab_pin.sym} 170 960 0 0 {name=l227 lab=div[9]}
C {devices/lab_pin.sym} 250 960 0 1 {name=l228 lab=net16}
C {devices/lab_pin.sym} 690 960 0 0 {name=l229 lab=en}
C {devices/lab_pin.sym} 770 960 0 1 {name=l230 lab=net17}
C {devices/lab_pin.sym} 1210 960 0 0 {name=l231 lab=rst_n}
C {devices/lab_pin.sym} 1290 960 0 1 {name=l232 lab=net18}
C {devices/lab_pin.sym} 170 1230 0 0 {name=l233 lab=_044_}
C {devices/lab_pin.sym} 170 1270 0 0 {name=l234 lab=_057_}
C {devices/lab_pin.sym} 170 1310 0 0 {name=l235 lab=_056_}
C {devices/lab_pin.sym} 170 1350 0 0 {name=l236 lab=cnt_13_}
C {devices/lab_pin.sym} 330 1290 0 1 {name=l237 lab=_058_}
C {devices/lab_pin.sym} 690 1230 0 0 {name=l238 lab=cnt_13_}
C {devices/lab_pin.sym} 690 1270 0 0 {name=l239 lab=_056_}
C {devices/lab_pin.sym} 690 1310 0 0 {name=l240 lab=_057_}
C {devices/lab_pin.sym} 690 1350 0 0 {name=l241 lab=_044_}
C {devices/lab_pin.sym} 850 1290 0 1 {name=l242 lab=_062_}
C {devices/lab_pin.sym} 1210 1230 0 0 {name=l243 lab=div_q_9_}
C {devices/lab_pin.sym} 1210 1270 0 0 {name=l244 lab=_049_}
C {devices/lab_pin.sym} 1210 1310 0 0 {name=l245 lab=_048_}
C {devices/lab_pin.sym} 1370 1270 0 1 {name=l246 lab=_050_}
C {devices/lab_pin.sym} 1730 1230 0 0 {name=l247 lab=div_q_10_}
C {devices/lab_pin.sym} 1730 1270 0 0 {name=l248 lab=_048_}
C {devices/lab_pin.sym} 1730 1310 0 0 {name=l249 lab=_052_}
C {devices/lab_pin.sym} 1890 1270 0 1 {name=l250 lab=_053_}
C {devices/lab_pin.sym} 2250 1230 0 0 {name=l251 lab=_049_}
C {devices/lab_pin.sym} 2250 1270 0 0 {name=l252 lab=_067_}
C {devices/lab_pin.sym} 2250 1310 0 0 {name=l253 lab=cnt_8_}
C {devices/lab_pin.sym} 2410 1270 0 1 {name=l254 lab=_068_}
C {devices/lab_pin.sym} 2770 1230 0 0 {name=l255 lab=_063_}
C {devices/lab_pin.sym} 2770 1270 0 0 {name=l256 lab=_090_}
C {devices/lab_pin.sym} 2770 1310 0 0 {name=l257 lab=_158_}
C {devices/lab_pin.sym} 2930 1270 0 1 {name=l258 lab=_092_}
C {devices/lab_pin.sym} 3290 1230 0 0 {name=l259 lab=_153_}
C {devices/lab_pin.sym} 3290 1270 0 0 {name=l260 lab=net21}
C {devices/lab_pin.sym} 3290 1310 0 0 {name=l261 lab=_000_}
C {devices/lab_pin.sym} 3450 1270 0 1 {name=l262 lab=_001_}
C {devices/lab_pin.sym} 3810 1230 0 0 {name=l263 lab=cnt_1_}
C {devices/lab_pin.sym} 3810 1270 0 0 {name=l264 lab=cnt_0_}
C {devices/lab_pin.sym} 3810 1310 0 0 {name=l265 lab=cnt_2_}
C {devices/lab_pin.sym} 3970 1270 0 1 {name=l266 lab=_098_}
C {devices/lab_pin.sym} 4330 1230 0 0 {name=l267 lab=cnt_7_}
C {devices/lab_pin.sym} 4330 1270 0 0 {name=l268 lab=_105_}
C {devices/lab_pin.sym} 4330 1310 0 0 {name=l269 lab=cnt_8_}
C {devices/lab_pin.sym} 4490 1270 0 1 {name=l270 lab=_110_}
C {devices/lab_pin.sym} 4850 1230 0 0 {name=l271 lab=cnt_10_}
C {devices/lab_pin.sym} 4850 1270 0 0 {name=l272 lab=_111_}
C {devices/lab_pin.sym} 4850 1310 0 0 {name=l273 lab=cnt_11_}
C {devices/lab_pin.sym} 5010 1270 0 1 {name=l274 lab=_116_}
C {devices/lab_pin.sym} 5370 1230 0 0 {name=l275 lab=_044_}
C {devices/lab_pin.sym} 5370 1270 0 0 {name=l276 lab=_045_}
C {devices/lab_pin.sym} 5370 1310 0 0 {name=l277 lab=cnt_14_}
C {devices/lab_pin.sym} 5530 1270 0 1 {name=l278 lab=_046_}
C {devices/lab_pin.sym} 5890 1230 0 0 {name=l279 lab=_037_}
C {devices/lab_pin.sym} 5890 1270 0 0 {name=l280 lab=_072_}
C {devices/lab_pin.sym} 5890 1310 0 0 {name=l281 lab=cnt_2_}
C {devices/lab_pin.sym} 6050 1270 0 1 {name=l282 lab=_074_}
C {devices/lab_pin.sym} 6410 1230 0 0 {name=l283 lab=net25}
C {devices/lab_pin.sym} 6410 1270 0 0 {name=l284 lab=_085_}
C {devices/lab_pin.sym} 6410 1310 0 0 {name=l285 lab=cnt_3_}
C {devices/lab_pin.sym} 6570 1270 0 1 {name=l286 lab=_086_}
C {devices/lab_pin.sym} 6930 1230 0 0 {name=l287 lab=_154_}
C {devices/lab_pin.sym} 6930 1270 0 0 {name=l288 lab=div_q_4_}
C {devices/lab_pin.sym} 6930 1310 0 0 {name=l289 lab=div_q_7_}
C {devices/lab_pin.sym} 6930 1350 0 0 {name=l290 lab=_158_}
C {devices/lab_pin.sym} 7090 1290 0 1 {name=l291 lab=_131_}
C {devices/lab_pin.sym} 7450 1230 0 0 {name=l292 lab=div_q_0_}
C {devices/lab_pin.sym} 7450 1270 0 0 {name=l293 lab=_146_}
C {devices/lab_pin.sym} 7450 1310 0 0 {name=l294 lab=_152_}
C {devices/lab_pin.sym} 7450 1350 0 0 {name=l295 lab=net1}
C {devices/lab_pin.sym} 7610 1290 0 1 {name=l296 lab=_018_}
C {devices/lab_pin.sym} 170 1490 0 0 {name=l297 lab=net17}
C {devices/lab_pin.sym} 170 1530 0 0 {name=l298 lab=net33}
C {devices/lab_pin.sym} 170 1570 0 0 {name=l299 lab=_144_}
C {devices/lab_pin.sym} 170 1610 0 0 {name=l300 lab=_000_}
C {devices/lab_pin.sym} 330 1550 0 1 {name=l301 lab=_017_}
C {devices/lab_pin.sym} 690 1490 0 0 {name=l302 lab=cnt_8_}
C {devices/lab_pin.sym} 690 1530 0 0 {name=l303 lab=_049_}
C {devices/lab_pin.sym} 690 1570 0 0 {name=l304 lab=_067_}
C {devices/lab_pin.sym} 690 1610 0 0 {name=l305 lab=_091_}
C {devices/lab_pin.sym} 690 1650 0 0 {name=l306 lab=_092_}
C {devices/lab_pin.sym} 850 1570 0 1 {name=l307 lab=_093_}
C {devices/lab_pin.sym} 1210 1490 0 0 {name=l308 lab=cnt_4_}
C {devices/lab_pin.sym} 1210 1530 0 0 {name=l309 lab=_080_}
C {devices/lab_pin.sym} 1210 1570 0 0 {name=l310 lab=_086_}
C {devices/lab_pin.sym} 1210 1610 0 0 {name=l311 lab=_087_}
C {devices/lab_pin.sym} 1370 1550 0 1 {name=l312 lab=_088_}
C {devices/lab_pin.sym} 1730 1490 0 0 {name=l313 lab=cnt_1_}
C {devices/lab_pin.sym} 1730 1530 0 0 {name=l314 lab=_161_}
C {devices/lab_pin.sym} 1730 1570 0 0 {name=l315 lab=div_q_13_}
C {devices/lab_pin.sym} 1730 1610 0 0 {name=l316 lab=_160_}
C {devices/lab_pin.sym} 1730 1650 0 0 {name=l317 lab=_127_}
C {devices/lab_pin.sym} 1890 1570 0 1 {name=l318 lab=_130_}
C {devices/lab_pin.sym} 2250 1490 0 0 {name=l319 lab=cnt_10_}
C {devices/lab_pin.sym} 2250 1530 0 0 {name=l320 lab=_162_}
C {devices/lab_pin.sym} 2250 1570 0 0 {name=l321 lab=_163_}
C {devices/lab_pin.sym} 2250 1610 0 0 {name=l322 lab=cnt_14_}
C {devices/lab_pin.sym} 2250 1650 0 0 {name=l323 lab=_131_}
C {devices/lab_pin.sym} 2410 1570 0 1 {name=l324 lab=_132_}
C {devices/lab_pin.sym} 2770 1490 0 0 {name=l325 lab=_156_}
C {devices/lab_pin.sym} 2770 1530 0 0 {name=l326 lab=div_q_5_}
C {devices/lab_pin.sym} 2770 1570 0 0 {name=l327 lab=div_q_14_}
C {devices/lab_pin.sym} 2770 1610 0 0 {name=l328 lab=_159_}
C {devices/lab_pin.sym} 2770 1650 0 0 {name=l329 lab=_126_}
C {devices/lab_pin.sym} 2930 1570 0 1 {name=l330 lab=_133_}
C {devices/lab_pin.sym} 3290 1490 0 0 {name=l331 lab=_153_}
C {devices/lab_pin.sym} 3290 1530 0 0 {name=l332 lab=div_q_1_}
C {devices/lab_pin.sym} 3290 1570 0 0 {name=l333 lab=div_q_8_}
C {devices/lab_pin.sym} 3290 1610 0 0 {name=l334 lab=_157_}
C {devices/lab_pin.sym} 3290 1650 0 0 {name=l335 lab=_129_}
C {devices/lab_pin.sym} 3450 1570 0 1 {name=l336 lab=_134_}
C {devices/lab_pin.sym} 3810 1490 0 0 {name=l337 lab=_155_}
C {devices/lab_pin.sym} 3810 1530 0 0 {name=l338 lab=div_q_6_}
C {devices/lab_pin.sym} 3810 1570 0 0 {name=l339 lab=_137_}
C {devices/lab_pin.sym} 3810 1610 0 0 {name=l340 lab=_138_}
C {devices/lab_pin.sym} 3810 1650 0 0 {name=l341 lab=cnt_15_}
C {devices/lab_pin.sym} 3970 1570 0 1 {name=l342 lab=_139_}
C {devices/lab_pin.sym} 4330 1490 0 0 {name=l343 lab=_083_}
C {devices/lab_pin.sym} 4330 1530 0 0 {name=l344 lab=_084_}
C {devices/lab_pin.sym} 4330 1570 0 0 {name=l345 lab=_088_}
C {devices/lab_pin.sym} 4330 1610 0 0 {name=l346 lab=_081_}
C {devices/lab_pin.sym} 4330 1650 0 0 {name=l347 lab=_079_}
C {devices/lab_pin.sym} 4490 1570 0 1 {name=l348 lab=_089_}
C {devices/lab_pin.sym} 4850 1490 0 0 {name=l349 lab=net17}
C {devices/lab_pin.sym} 4850 1530 0 0 {name=l350 lab=_036_}
C {devices/lab_pin.sym} 4970 1510 0 1 {name=l351 lab=_000_}
C {devices/lab_pin.sym} 5370 1490 0 0 {name=l352 lab=cnt_13_}
C {devices/lab_pin.sym} 5370 1530 0 0 {name=l353 lab=_118_}
C {devices/lab_pin.sym} 5490 1510 0 1 {name=l354 lab=_119_}
C {devices/lab_pin.sym} 5890 1490 0 0 {name=l355 lab=cnt_14_}
C {devices/lab_pin.sym} 5890 1530 0 0 {name=l356 lab=_044_}
C {devices/lab_pin.sym} 5890 1570 0 0 {name=l357 lab=_045_}
C {devices/lab_pin.sym} 6010 1530 0 1 {name=l358 lab=_047_}
C {devices/lab_pin.sym} 6410 1490 0 0 {name=l359 lab=cnt_2_}
C {devices/lab_pin.sym} 6410 1530 0 0 {name=l360 lab=_037_}
C {devices/lab_pin.sym} 6410 1570 0 0 {name=l361 lab=_072_}
C {devices/lab_pin.sym} 6530 1530 0 1 {name=l362 lab=_073_}
C {devices/lab_pin.sym} 6930 1490 0 0 {name=l363 lab=cnt_3_}
C {devices/lab_pin.sym} 6930 1530 0 0 {name=l364 lab=net25}
C {devices/lab_pin.sym} 6930 1570 0 0 {name=l365 lab=_085_}
C {devices/lab_pin.sym} 7050 1530 0 1 {name=l366 lab=_087_}
C {devices/lab_pin.sym} 7450 1490 0 0 {name=l367 lab=_166_}
C {devices/lab_pin.sym} 7450 1530 0 0 {name=l368 lab=net21}
C {devices/lab_pin.sym} 7450 1570 0 0 {name=l369 lab=_096_}
C {devices/lab_pin.sym} 7570 1530 0 1 {name=l370 lab=_008_}
C {devices/lab_pin.sym} 170 1750 0 0 {name=l371 lab=cnt_1_}
C {devices/lab_pin.sym} 170 1790 0 0 {name=l372 lab=cnt_0_}
C {devices/lab_pin.sym} 170 1830 0 0 {name=l373 lab=cnt_2_}
C {devices/lab_pin.sym} 290 1790 0 1 {name=l374 lab=_097_}
C {devices/lab_pin.sym} 690 1750 0 0 {name=l375 lab=net21}
C {devices/lab_pin.sym} 690 1790 0 0 {name=l376 lab=_101_}
C {devices/lab_pin.sym} 690 1830 0 0 {name=l377 lab=_102_}
C {devices/lab_pin.sym} 810 1790 0 1 {name=l378 lab=_011_}
C {devices/lab_pin.sym} 1210 1750 0 0 {name=l379 lab=net21}
C {devices/lab_pin.sym} 1210 1790 0 0 {name=l380 lab=_107_}
C {devices/lab_pin.sym} 1210 1830 0 0 {name=l381 lab=_108_}
C {devices/lab_pin.sym} 1330 1790 0 1 {name=l382 lab=_014_}
C {devices/lab_pin.sym} 1730 1750 0 0 {name=l383 lab=cnt_7_}
C {devices/lab_pin.sym} 1730 1790 0 0 {name=l384 lab=cnt_8_}
C {devices/lab_pin.sym} 1730 1830 0 0 {name=l385 lab=_105_}
C {devices/lab_pin.sym} 1850 1790 0 1 {name=l386 lab=_109_}
C {devices/lab_pin.sym} 2250 1750 0 0 {name=l387 lab=net22}
C {devices/lab_pin.sym} 2250 1790 0 0 {name=l388 lab=_113_}
C {devices/lab_pin.sym} 2250 1830 0 0 {name=l389 lab=_114_}
C {devices/lab_pin.sym} 2370 1790 0 1 {name=l390 lab=_002_}
C {devices/lab_pin.sym} 2770 1750 0 0 {name=l391 lab=cnt_11_}
C {devices/lab_pin.sym} 2770 1790 0 0 {name=l392 lab=cnt_10_}
C {devices/lab_pin.sym} 2770 1830 0 0 {name=l393 lab=_111_}
C {devices/lab_pin.sym} 2890 1790 0 1 {name=l394 lab=_115_}
C {devices/lab_pin.sym} 3290 1750 0 0 {name=l395 lab=cnt_13_}
C {devices/lab_pin.sym} 3290 1790 0 0 {name=l396 lab=cnt_14_}
C {devices/lab_pin.sym} 3290 1830 0 0 {name=l397 lab=_118_}
C {devices/lab_pin.sym} 3410 1790 0 1 {name=l398 lab=_121_}
C {devices/lab_pin.sym} 3810 1750 0 0 {name=l399 lab=_097_}
C {devices/lab_pin.sym} 3810 1790 0 0 {name=l400 lab=_098_}
C {devices/lab_pin.sym} 3810 1830 0 0 {name=l401 lab=net21}
C {devices/lab_pin.sym} 3930 1790 0 1 {name=l402 lab=_009_}
C {devices/lab_pin.sym} 4330 1750 0 0 {name=l403 lab=_099_}
C {devices/lab_pin.sym} 4330 1790 0 0 {name=l404 lab=_100_}
C {devices/lab_pin.sym} 4330 1830 0 0 {name=l405 lab=net21}
C {devices/lab_pin.sym} 4450 1790 0 1 {name=l406 lab=_010_}
C {devices/lab_pin.sym} 4850 1750 0 0 {name=l407 lab=_103_}
C {devices/lab_pin.sym} 4850 1790 0 0 {name=l408 lab=_104_}
C {devices/lab_pin.sym} 4850 1830 0 0 {name=l409 lab=net21}
C {devices/lab_pin.sym} 4970 1790 0 1 {name=l410 lab=_012_}
C {devices/lab_pin.sym} 5370 1750 0 0 {name=l411 lab=_105_}
C {devices/lab_pin.sym} 5370 1790 0 0 {name=l412 lab=_106_}
C {devices/lab_pin.sym} 5370 1830 0 0 {name=l413 lab=net21}
C {devices/lab_pin.sym} 5490 1790 0 1 {name=l414 lab=_013_}
C {devices/lab_pin.sym} 5890 1750 0 0 {name=l415 lab=_109_}
C {devices/lab_pin.sym} 5890 1790 0 0 {name=l416 lab=_110_}
C {devices/lab_pin.sym} 5890 1830 0 0 {name=l417 lab=net21}
C {devices/lab_pin.sym} 6010 1790 0 1 {name=l418 lab=_015_}
C {devices/lab_pin.sym} 6410 1750 0 0 {name=l419 lab=_111_}
C {devices/lab_pin.sym} 6410 1790 0 0 {name=l420 lab=_112_}
C {devices/lab_pin.sym} 6410 1830 0 0 {name=l421 lab=net21}
C {devices/lab_pin.sym} 6530 1790 0 1 {name=l422 lab=_016_}
C {devices/lab_pin.sym} 6930 1750 0 0 {name=l423 lab=_115_}
C {devices/lab_pin.sym} 6930 1790 0 0 {name=l424 lab=_116_}
C {devices/lab_pin.sym} 6930 1830 0 0 {name=l425 lab=net22}
C {devices/lab_pin.sym} 7050 1790 0 1 {name=l426 lab=_003_}
C {devices/lab_pin.sym} 7450 1750 0 0 {name=l427 lab=_118_}
C {devices/lab_pin.sym} 7450 1790 0 0 {name=l428 lab=net22}
C {devices/lab_pin.sym} 7450 1830 0 0 {name=l429 lab=_117_}
C {devices/lab_pin.sym} 7570 1790 0 1 {name=l430 lab=_004_}
C {devices/lab_pin.sym} 170 2010 0 0 {name=l431 lab=_119_}
C {devices/lab_pin.sym} 170 2050 0 0 {name=l432 lab=_120_}
C {devices/lab_pin.sym} 170 2090 0 0 {name=l433 lab=net22}
C {devices/lab_pin.sym} 290 2050 0 1 {name=l434 lab=_005_}
C {devices/lab_pin.sym} 690 2010 0 0 {name=l435 lab=_121_}
C {devices/lab_pin.sym} 690 2050 0 0 {name=l436 lab=_122_}
C {devices/lab_pin.sym} 690 2090 0 0 {name=l437 lab=net22}
C {devices/lab_pin.sym} 810 2050 0 1 {name=l438 lab=_006_}
C {devices/lab_pin.sym} 1210 2010 0 0 {name=l439 lab=cnt_1_}
C {devices/lab_pin.sym} 1210 2050 0 0 {name=l440 lab=cnt_0_}
C {devices/lab_pin.sym} 1210 2090 0 0 {name=l441 lab=cnt_3_}
C {devices/lab_pin.sym} 1210 2130 0 0 {name=l442 lab=cnt_2_}
C {devices/lab_pin.sym} 1330 2070 0 1 {name=l443 lab=_099_}
C {devices/lab_pin.sym} 1730 2010 0 0 {name=l444 lab=cnt_5_}
C {devices/lab_pin.sym} 1730 2050 0 0 {name=l445 lab=cnt_4_}
C {devices/lab_pin.sym} 1730 2090 0 0 {name=l446 lab=cnt_6_}
C {devices/lab_pin.sym} 1730 2130 0 0 {name=l447 lab=_099_}
C {devices/lab_pin.sym} 1850 2070 0 1 {name=l448 lab=_105_}
C {devices/lab_pin.sym} 2250 2010 0 0 {name=l449 lab=cnt_7_}
C {devices/lab_pin.sym} 2250 2050 0 0 {name=l450 lab=cnt_9_}
C {devices/lab_pin.sym} 2250 2090 0 0 {name=l451 lab=cnt_8_}
C {devices/lab_pin.sym} 2250 2130 0 0 {name=l452 lab=_105_}
C {devices/lab_pin.sym} 2370 2070 0 1 {name=l453 lab=_111_}
C {devices/lab_pin.sym} 2770 2010 0 0 {name=l454 lab=cnt_11_}
C {devices/lab_pin.sym} 2770 2050 0 0 {name=l455 lab=cnt_10_}
C {devices/lab_pin.sym} 2770 2090 0 0 {name=l456 lab=cnt_12_}
C {devices/lab_pin.sym} 2770 2130 0 0 {name=l457 lab=_111_}
C {devices/lab_pin.sym} 2890 2070 0 1 {name=l458 lab=_118_}
C {devices/lab_pin.sym} 3290 2020 0 0 {name=l459 lab=cnt_0_}
C {devices/lab_pin.sym} 3370 2020 0 1 {name=l460 lab=_153_}
C {devices/lab_pin.sym} 3810 2020 0 0 {name=l461 lab=cnt_3_}
C {devices/lab_pin.sym} 3890 2020 0 1 {name=l462 lab=_154_}
C {devices/lab_pin.sym} 4330 2020 0 0 {name=l463 lab=cnt_5_}
C {devices/lab_pin.sym} 4410 2020 0 1 {name=l464 lab=_155_}
C {devices/lab_pin.sym} 4850 2020 0 0 {name=l465 lab=cnt_4_}
C {devices/lab_pin.sym} 4930 2020 0 1 {name=l466 lab=_156_}
C {devices/lab_pin.sym} 5370 2020 0 0 {name=l467 lab=cnt_7_}
C {devices/lab_pin.sym} 5450 2020 0 1 {name=l468 lab=_157_}
C {devices/lab_pin.sym} 5890 2020 0 0 {name=l469 lab=cnt_6_}
C {devices/lab_pin.sym} 5970 2020 0 1 {name=l470 lab=_158_}
C {devices/lab_pin.sym} 6410 2020 0 0 {name=l471 lab=cnt_13_}
C {devices/lab_pin.sym} 6490 2020 0 1 {name=l472 lab=_159_}
C {devices/lab_pin.sym} 6930 2020 0 0 {name=l473 lab=cnt_12_}
C {devices/lab_pin.sym} 7010 2020 0 1 {name=l474 lab=_160_}
C {devices/lab_pin.sym} 7450 2020 0 0 {name=l475 lab=div_q_2_}
C {devices/lab_pin.sym} 7530 2020 0 1 {name=l476 lab=_161_}
C {devices/lab_pin.sym} 170 2280 0 0 {name=l477 lab=div_q_11_}
C {devices/lab_pin.sym} 250 2280 0 1 {name=l478 lab=_162_}
C {devices/lab_pin.sym} 690 2280 0 0 {name=l479 lab=div_q_15_}
C {devices/lab_pin.sym} 770 2280 0 1 {name=l480 lab=_163_}
C {devices/lab_pin.sym} 1210 2280 0 0 {name=l481 lab=net8}
C {devices/lab_pin.sym} 1290 2280 0 1 {name=l482 lab=_164_}
C {devices/lab_pin.sym} 1730 2280 0 0 {name=l483 lab=net23}
C {devices/lab_pin.sym} 1810 2280 0 1 {name=l484 lab=_146_}
C {devices/lab_pin.sym} 2250 2270 0 0 {name=l485 lab=_076_}
C {devices/lab_pin.sym} 2250 2310 0 0 {name=l486 lab=_077_}
C {devices/lab_pin.sym} 2250 2350 1 0 {name=l487 lab=_075_}
C {devices/lab_pin.sym} 2330 2290 0 1 {name=l488 lab=_078_}
C {devices/lab_pin.sym} 2770 2270 0 0 {name=l489 lab=div_q_2_}
C {devices/lab_pin.sym} 2770 2310 0 0 {name=l490 lab=net9}
C {devices/lab_pin.sym} 2770 2350 1 0 {name=l491 lab=net23}
C {devices/lab_pin.sym} 2850 2290 0 1 {name=l492 lab=_020_}
C {devices/lab_pin.sym} 3290 2270 0 0 {name=l493 lab=net38}
C {devices/lab_pin.sym} 3290 2310 0 0 {name=l494 lab=net10}
C {devices/lab_pin.sym} 3290 2350 1 0 {name=l495 lab=net23}
C {devices/lab_pin.sym} 3370 2290 0 1 {name=l496 lab=_021_}
C {devices/lab_pin.sym} 3810 2270 0 0 {name=l497 lab=div_q_4_}
C {devices/lab_pin.sym} 3810 2310 0 0 {name=l498 lab=net11}
C {devices/lab_pin.sym} 3810 2350 1 0 {name=l499 lab=net23}
C {devices/lab_pin.sym} 3890 2290 0 1 {name=l500 lab=_022_}
C {devices/lab_pin.sym} 4330 2270 0 0 {name=l501 lab=div_q_5_}
C {devices/lab_pin.sym} 4330 2310 0 0 {name=l502 lab=net12}
C {devices/lab_pin.sym} 4330 2350 1 0 {name=l503 lab=net23}
C {devices/lab_pin.sym} 4410 2290 0 1 {name=l504 lab=_023_}
C {devices/lab_pin.sym} 4850 2270 0 0 {name=l505 lab=div_q_6_}
C {devices/lab_pin.sym} 4850 2310 0 0 {name=l506 lab=net13}
C {devices/lab_pin.sym} 4850 2350 1 0 {name=l507 lab=net23}
C {devices/lab_pin.sym} 4930 2290 0 1 {name=l508 lab=_024_}
C {devices/lab_pin.sym} 5370 2270 0 0 {name=l509 lab=net34}
C {devices/lab_pin.sym} 5370 2310 0 0 {name=l510 lab=net14}
C {devices/lab_pin.sym} 5370 2350 1 0 {name=l511 lab=net23}
C {devices/lab_pin.sym} 5450 2290 0 1 {name=l512 lab=_025_}
C {devices/lab_pin.sym} 5890 2270 0 0 {name=l513 lab=div_q_8_}
C {devices/lab_pin.sym} 5890 2310 0 0 {name=l514 lab=net15}
C {devices/lab_pin.sym} 5890 2350 1 0 {name=l515 lab=net23}
C {devices/lab_pin.sym} 5970 2290 0 1 {name=l516 lab=_026_}
C {devices/lab_pin.sym} 6410 2270 0 0 {name=l517 lab=div_q_9_}
C {devices/lab_pin.sym} 6410 2310 0 0 {name=l518 lab=net16}
C {devices/lab_pin.sym} 6410 2350 1 0 {name=l519 lab=net24}
C {devices/lab_pin.sym} 6490 2290 0 1 {name=l520 lab=_027_}
C {devices/lab_pin.sym} 6930 2270 0 0 {name=l521 lab=net35}
C {devices/lab_pin.sym} 6930 2310 0 0 {name=l522 lab=net2}
C {devices/lab_pin.sym} 6930 2350 1 0 {name=l523 lab=net24}
C {devices/lab_pin.sym} 7010 2290 0 1 {name=l524 lab=_028_}
C {devices/lab_pin.sym} 7450 2270 0 0 {name=l525 lab=net37}
C {devices/lab_pin.sym} 7450 2310 0 0 {name=l526 lab=net3}
C {devices/lab_pin.sym} 7450 2350 1 0 {name=l527 lab=net24}
C {devices/lab_pin.sym} 7530 2290 0 1 {name=l528 lab=_029_}
C {devices/lab_pin.sym} 170 2530 0 0 {name=l529 lab=net36}
C {devices/lab_pin.sym} 170 2570 0 0 {name=l530 lab=net4}
C {devices/lab_pin.sym} 170 2610 1 0 {name=l531 lab=net24}
C {devices/lab_pin.sym} 250 2550 0 1 {name=l532 lab=_030_}
C {devices/lab_pin.sym} 690 2530 0 0 {name=l533 lab=div_q_13_}
C {devices/lab_pin.sym} 690 2570 0 0 {name=l534 lab=net5}
C {devices/lab_pin.sym} 690 2610 1 0 {name=l535 lab=net24}
C {devices/lab_pin.sym} 770 2550 0 1 {name=l536 lab=_031_}
C {devices/lab_pin.sym} 1210 2530 0 0 {name=l537 lab=net40}
C {devices/lab_pin.sym} 1210 2570 0 0 {name=l538 lab=net6}
C {devices/lab_pin.sym} 1210 2610 1 0 {name=l539 lab=net24}
C {devices/lab_pin.sym} 1290 2550 0 1 {name=l540 lab=_032_}
C {devices/lab_pin.sym} 1730 2530 0 0 {name=l541 lab=net39}
C {devices/lab_pin.sym} 1730 2570 0 0 {name=l542 lab=net7}
C {devices/lab_pin.sym} 1730 2610 1 0 {name=l543 lab=net24}
C {devices/lab_pin.sym} 1810 2550 0 1 {name=l544 lab=_033_}
C {devices/lab_pin.sym} 2250 2530 0 0 {name=l545 lab=_043_}
C {devices/lab_pin.sym} 2250 2570 0 0 {name=l546 lab=_059_}
C {devices/lab_pin.sym} 2370 2550 0 1 {name=l547 lab=_060_}
C {devices/lab_pin.sym} 2770 2530 0 0 {name=l548 lab=cnt_1_}
C {devices/lab_pin.sym} 2770 2570 0 0 {name=l549 lab=cnt_0_}
C {devices/lab_pin.sym} 2890 2550 0 1 {name=l550 lab=_096_}
C {devices/lab_pin.sym} 3290 2530 0 0 {name=l551 lab=cnt_4_}
C {devices/lab_pin.sym} 3290 2570 0 0 {name=l552 lab=_099_}
C {devices/lab_pin.sym} 3410 2550 0 1 {name=l553 lab=_101_}
C {devices/lab_pin.sym} 3810 2530 0 0 {name=l554 lab=_155_}
C {devices/lab_pin.sym} 3810 2570 0 0 {name=l555 lab=_101_}
C {devices/lab_pin.sym} 3930 2550 0 1 {name=l556 lab=_104_}
C {devices/lab_pin.sym} 4330 2530 0 0 {name=l557 lab=cnt_7_}
C {devices/lab_pin.sym} 4330 2570 0 0 {name=l558 lab=_105_}
C {devices/lab_pin.sym} 4450 2550 0 1 {name=l559 lab=_107_}
C {devices/lab_pin.sym} 4850 2530 0 0 {name=l560 lab=cnt_10_}
C {devices/lab_pin.sym} 4850 2570 0 0 {name=l561 lab=_111_}
C {devices/lab_pin.sym} 4970 2550 0 1 {name=l562 lab=_113_}
C {devices/lab_pin.sym} 5370 2530 0 0 {name=l563 lab=cnt_15_}
C {devices/lab_pin.sym} 5370 2570 0 0 {name=l564 lab=_121_}
C {devices/lab_pin.sym} 5490 2550 0 1 {name=l565 lab=_123_}
C {devices/lab_pin.sym} 5890 2530 0 0 {name=l566 lab=cnt_11_}
C {devices/lab_pin.sym} 5890 2570 0 0 {name=l567 lab=div_q_12_}
C {devices/lab_pin.sym} 6010 2550 0 1 {name=l568 lab=_137_}
C {devices/lab_pin.sym} 6410 2530 0 0 {name=l569 lab=cnt_0_}
C {devices/lab_pin.sym} 6410 2570 0 0 {name=l570 lab=div_q_0_}
C {devices/lab_pin.sym} 6530 2550 0 1 {name=l571 lab=_076_}
C {devices/lab_pin.sym} 6930 2530 0 0 {name=l572 lab=div_q_0_}
C {devices/lab_pin.sym} 6930 2570 0 0 {name=l573 lab=cnt_0_}
C {devices/lab_pin.sym} 7050 2550 0 1 {name=l574 lab=_077_}
C {devices/lab_pin.sym} 7450 2530 0 0 {name=l575 lab=cnt_9_}
C {devices/lab_pin.sym} 7450 2570 0 0 {name=l576 lab=div_q_10_}
C {devices/lab_pin.sym} 7570 2550 0 1 {name=l577 lab=_124_}
C {devices/lab_pin.sym} 170 2790 0 0 {name=l578 lab=div_q_10_}
C {devices/lab_pin.sym} 170 2830 0 0 {name=l579 lab=cnt_9_}
C {devices/lab_pin.sym} 290 2810 0 1 {name=l580 lab=_125_}
C {devices/lab_pin.sym} 690 2790 0 0 {name=l581 lab=_036_}
C {devices/lab_pin.sym} 690 2830 0 0 {name=l582 lab=net17}
C {devices/lab_pin.sym} 810 2810 0 1 {name=l583 lab=_145_}
C {devices/lab_pin.sym} 1210 2790 0 0 {name=l584 lab=_158_}
C {devices/lab_pin.sym} 1210 2830 0 0 {name=l585 lab=_063_}
C {devices/lab_pin.sym} 1210 2870 0 0 {name=l586 lab=_090_}
C {devices/lab_pin.sym} 1330 2830 0 1 {name=l587 lab=_091_}
C {devices/lab_pin.sym} 1730 2790 0 0 {name=l588 lab=_065_}
C {devices/lab_pin.sym} 1730 2830 0 0 {name=l589 lab=_066_}
C {devices/lab_pin.sym} 1730 2870 0 0 {name=l590 lab=_068_}
C {devices/lab_pin.sym} 1730 2910 0 0 {name=l591 lab=_070_}
C {devices/lab_pin.sym} 1850 2850 0 1 {name=l592 lab=_071_}
C {devices/lab_pin.sym} 2250 2790 0 0 {name=l593 lab=net25}
C {devices/lab_pin.sym} 2250 2830 0 0 {name=l594 lab=_039_}
C {devices/lab_pin.sym} 2370 2810 0 1 {name=l595 lab=_040_}
C {devices/lab_pin.sym} 2770 2790 0 0 {name=l596 lab=div_q_8_}
C {devices/lab_pin.sym} 2770 2830 0 0 {name=l597 lab=div_q_9_}
C {devices/lab_pin.sym} 2890 2810 0 1 {name=l598 lab=_041_}
C {devices/lab_pin.sym} 3290 2790 0 0 {name=l599 lab=cnt_4_}
C {devices/lab_pin.sym} 3290 2830 0 0 {name=l600 lab=_080_}
C {devices/lab_pin.sym} 3410 2810 0 1 {name=l601 lab=_081_}
C {devices/lab_pin.sym} 3810 2790 0 0 {name=l602 lab=_155_}
C {devices/lab_pin.sym} 3810 2830 0 0 {name=l603 lab=_101_}
C {devices/lab_pin.sym} 3930 2810 0 1 {name=l604 lab=_103_}
C {devices/lab_pin.sym} 4330 2790 0 0 {name=l605 lab=_159_}
C {devices/lab_pin.sym} 4330 2830 0 0 {name=l606 lab=div_q_14_}
C {devices/lab_pin.sym} 4450 2810 0 1 {name=l607 lab=_128_}
C {devices/lab_pin.sym} 4850 2790 0 0 {name=l608 lab=_158_}
C {devices/lab_pin.sym} 4850 2830 0 0 {name=l609 lab=div_q_7_}
C {devices/lab_pin.sym} 4970 2810 0 1 {name=l610 lab=_129_}
C {devices/lab_pin.sym} 5370 2790 0 0 {name=l611 lab=_167_}
C {devices/lab_pin.sym} 5370 2830 0 0 {name=l612 lab=_034_}
C {devices/lab_pin.sym} 5370 2870 0 0 {name=l613 lab=_035_}
C {devices/lab_pin.sym} 5490 2830 0 1 {name=l614 lab=_036_}
C {devices/lab_pin.sym} 5890 2790 0 0 {name=l615 lab=_152_}
C {devices/lab_pin.sym} 5890 2830 0 0 {name=l616 lab=_164_}
C {devices/lab_pin.sym} 5890 2870 0 0 {name=l617 lab=div_q_1_}
C {devices/lab_pin.sym} 5890 2910 0 0 {name=l618 lab=net23}
C {devices/lab_pin.sym} 6050 2850 0 1 {name=l619 lab=_019_}
C {devices/lab_pin.sym} 6410 2790 0 0 {name=l620 lab=_149_}
C {devices/lab_pin.sym} 6410 2830 0 0 {name=l621 lab=_151_}
C {devices/lab_pin.sym} 6410 2870 0 0 {name=l622 lab=net23}
C {devices/lab_pin.sym} 6570 2830 0 1 {name=l623 lab=_152_}
C {devices/lab_pin.sym} 6930 2790 0 0 {name=l624 lab=div_q_13_}
C {devices/lab_pin.sym} 6930 2830 0 0 {name=l625 lab=_043_}
C {devices/lab_pin.sym} 6930 2870 0 0 {name=l626 lab=div_q_14_}
C {devices/lab_pin.sym} 7090 2830 0 1 {name=l627 lab=_045_}
C {devices/lab_pin.sym} 7450 2790 0 0 {name=l628 lab=_040_}
C {devices/lab_pin.sym} 7450 2830 0 0 {name=l629 lab=_064_}
C {devices/lab_pin.sym} 7450 2870 0 0 {name=l630 lab=_157_}
C {devices/lab_pin.sym} 7610 2830 0 1 {name=l631 lab=_065_}
C {devices/lab_pin.sym} 170 3050 0 0 {name=l632 lab=net26}
C {devices/lab_pin.sym} 170 3090 0 0 {name=l633 lab=_039_}
C {devices/lab_pin.sym} 170 3130 0 0 {name=l634 lab=div_q_8_}
C {devices/lab_pin.sym} 330 3090 0 1 {name=l635 lab=_067_}
C {devices/lab_pin.sym} 690 3050 0 0 {name=l636 lab=div_q_1_}
C {devices/lab_pin.sym} 690 3090 0 0 {name=l637 lab=div_q_0_}
C {devices/lab_pin.sym} 690 3130 0 0 {name=l638 lab=div_q_2_}
C {devices/lab_pin.sym} 850 3090 0 1 {name=l639 lab=_072_}
C {devices/lab_pin.sym} 1210 3050 0 0 {name=l640 lab=div_q_4_}
C {devices/lab_pin.sym} 1210 3090 0 0 {name=l641 lab=net25}
C {devices/lab_pin.sym} 1210 3130 0 0 {name=l642 lab=_082_}
C {devices/lab_pin.sym} 1370 3090 0 1 {name=l643 lab=_084_}
C {devices/lab_pin.sym} 1730 3050 0 0 {name=l644 lab=_153_}
C {devices/lab_pin.sym} 1730 3090 0 0 {name=l645 lab=div_q_1_}
C {devices/lab_pin.sym} 1730 3130 0 0 {name=l646 lab=_163_}
C {devices/lab_pin.sym} 1730 3170 0 0 {name=l647 lab=cnt_14_}
C {devices/lab_pin.sym} 1890 3110 0 1 {name=l648 lab=_136_}
C {devices/lab_pin.sym} 2250 3050 0 0 {name=l649 lab=net26}
C {devices/lab_pin.sym} 2250 3090 0 0 {name=l650 lab=_039_}
C {devices/lab_pin.sym} 2250 3130 0 0 {name=l651 lab=_042_}
C {devices/lab_pin.sym} 2250 3170 0 0 {name=l652 lab=div_q_12_}
C {devices/lab_pin.sym} 2410 3110 0 1 {name=l653 lab=_059_}
C {devices/lab_pin.sym} 2770 3050 0 0 {name=l654 lab=div_q_1_}
C {devices/lab_pin.sym} 2770 3090 0 0 {name=l655 lab=div_q_2_}
C {devices/lab_pin.sym} 2770 3130 0 0 {name=l656 lab=div_q_0_}
C {devices/lab_pin.sym} 2770 3170 0 0 {name=l657 lab=div_q_3_}
C {devices/lab_pin.sym} 2930 3110 0 1 {name=l658 lab=_085_}
C {devices/lab_pin.sym} 3290 3050 0 0 {name=l659 lab=div_q_4_}
C {devices/lab_pin.sym} 3290 3090 0 0 {name=l660 lab=div_q_5_}
C {devices/lab_pin.sym} 3290 3130 0 0 {name=l661 lab=net26}
C {devices/lab_pin.sym} 3290 3170 0 0 {name=l662 lab=div_q_6_}
C {devices/lab_pin.sym} 3450 3110 0 1 {name=l663 lab=_090_}
C {devices/lab_pin.sym} 3810 3050 0 0 {name=l664 lab=div_q_4_}
C {devices/lab_pin.sym} 3810 3090 0 0 {name=l665 lab=div_q_5_}
C {devices/lab_pin.sym} 3810 3130 0 0 {name=l666 lab=div_q_6_}
C {devices/lab_pin.sym} 3810 3170 0 0 {name=l667 lab=net26}
C {devices/lab_pin.sym} 3810 3210 0 0 {name=l668 lab=div_q_7_}
C {devices/lab_pin.sym} 3970 3130 0 1 {name=l669 lab=_064_}
C {devices/lab_pin.sym} 4330 3050 0 0 {name=l670 lab=_055_}
C {devices/lab_pin.sym} 4330 3090 0 0 {name=l671 lab=_058_}
C {devices/lab_pin.sym} 4330 3130 0 0 {name=l672 lab=_061_}
C {devices/lab_pin.sym} 4330 3170 0 0 {name=l673 lab=_094_}
C {devices/lab_pin.sym} 4330 3210 0 0 {name=l674 lab=net17}
C {devices/lab_pin.sym} 4490 3130 0 1 {name=l675 lab=_095_}
C {devices/lab_pin.sym} 4850 3050 0 0 {name=l676 lab=cnt_15_}
C {devices/lab_pin.sym} 4850 3090 0 0 {name=l677 lab=_121_}
C {devices/lab_pin.sym} 4850 3130 0 0 {name=l678 lab=_123_}
C {devices/lab_pin.sym} 4850 3170 0 0 {name=l679 lab=net22}
C {devices/lab_pin.sym} 5010 3110 0 1 {name=l680 lab=_007_}
C {devices/lab_pin.sym} 5370 3050 0 0 {name=l681 lab=_155_}
C {devices/lab_pin.sym} 5370 3090 0 0 {name=l682 lab=div_q_6_}
C {devices/lab_pin.sym} 5370 3130 0 0 {name=l683 lab=div_q_8_}
C {devices/lab_pin.sym} 5370 3170 0 0 {name=l684 lab=_157_}
C {devices/lab_pin.sym} 5370 3210 0 0 {name=l685 lab=_125_}
C {devices/lab_pin.sym} 5530 3130 0 1 {name=l686 lab=_140_}
C {devices/lab_pin.sym} 5890 3050 0 0 {name=l687 lab=_154_}
C {devices/lab_pin.sym} 5890 3090 0 0 {name=l688 lab=div_q_4_}
C {devices/lab_pin.sym} 5890 3130 0 0 {name=l689 lab=div_q_13_}
C {devices/lab_pin.sym} 5890 3170 0 0 {name=l690 lab=_160_}
C {devices/lab_pin.sym} 5890 3210 0 0 {name=l691 lab=_124_}
C {devices/lab_pin.sym} 6050 3130 0 1 {name=l692 lab=_142_}
C {devices/lab_pin.sym} 6410 3050 0 0 {name=l693 lab=_156_}
C {devices/lab_pin.sym} 6410 3090 0 0 {name=l694 lab=div_q_5_}
C {devices/lab_pin.sym} 6410 3130 0 0 {name=l695 lab=_162_}
C {devices/lab_pin.sym} 6410 3170 0 0 {name=l696 lab=cnt_10_}
C {devices/lab_pin.sym} 6410 3210 0 0 {name=l697 lab=_142_}
C {devices/lab_pin.sym} 6570 3130 0 1 {name=l698 lab=_143_}
C {devices/lab_pin.sym} 6930 3050 0 0 {name=l699 lab=cnt_1_}
C {devices/lab_pin.sym} 6930 3090 0 0 {name=l700 lab=_161_}
C {devices/lab_pin.sym} 6930 3130 0 0 {name=l701 lab=_136_}
C {devices/lab_pin.sym} 6930 3170 0 0 {name=l702 lab=_139_}
C {devices/lab_pin.sym} 6930 3210 0 0 {name=l703 lab=_140_}
C {devices/lab_pin.sym} 7090 3130 0 1 {name=l704 lab=_141_}
C {devices/lab_pin.sym} 7450 3050 0 0 {name=l705 lab=cnt_1_}
C {devices/lab_pin.sym} 7450 3090 0 0 {name=l706 lab=cnt_0_}
C {devices/lab_pin.sym} 7570 3070 0 1 {name=l707 lab=_166_}
C {devices/lab_pin.sym} 170 3310 0 0 {name=l708 lab=cnt_3_}
C {devices/lab_pin.sym} 170 3350 0 0 {name=l709 lab=_097_}
C {devices/lab_pin.sym} 290 3330 0 1 {name=l710 lab=_100_}
C {devices/lab_pin.sym} 690 3310 0 0 {name=l711 lab=cnt_4_}
C {devices/lab_pin.sym} 690 3350 0 0 {name=l712 lab=_099_}
C {devices/lab_pin.sym} 810 3330 0 1 {name=l713 lab=_102_}
C {devices/lab_pin.sym} 1210 3310 0 0 {name=l714 lab=cnt_6_}
C {devices/lab_pin.sym} 1210 3350 0 0 {name=l715 lab=_103_}
C {devices/lab_pin.sym} 1330 3330 0 1 {name=l716 lab=_106_}
C {devices/lab_pin.sym} 1730 3310 0 0 {name=l717 lab=cnt_7_}
C {devices/lab_pin.sym} 1730 3350 0 0 {name=l718 lab=_105_}
C {devices/lab_pin.sym} 1850 3330 0 1 {name=l719 lab=_108_}
C {devices/lab_pin.sym} 2250 3310 0 0 {name=l720 lab=cnt_9_}
C {devices/lab_pin.sym} 2250 3350 0 0 {name=l721 lab=_109_}
C {devices/lab_pin.sym} 2370 3330 0 1 {name=l722 lab=_112_}
C {devices/lab_pin.sym} 2770 3310 0 0 {name=l723 lab=cnt_10_}
C {devices/lab_pin.sym} 2770 3350 0 0 {name=l724 lab=_111_}
C {devices/lab_pin.sym} 2890 3330 0 1 {name=l725 lab=_114_}
C {devices/lab_pin.sym} 3290 3310 0 0 {name=l726 lab=cnt_12_}
C {devices/lab_pin.sym} 3290 3350 0 0 {name=l727 lab=_115_}
C {devices/lab_pin.sym} 3410 3330 0 1 {name=l728 lab=_117_}
C {devices/lab_pin.sym} 3810 3310 0 0 {name=l729 lab=cnt_13_}
C {devices/lab_pin.sym} 3810 3350 0 0 {name=l730 lab=_118_}
C {devices/lab_pin.sym} 3930 3330 0 1 {name=l731 lab=_120_}
C {devices/lab_pin.sym} 4330 3310 0 0 {name=l732 lab=cnt_14_}
C {devices/lab_pin.sym} 4330 3350 0 0 {name=l733 lab=_119_}
C {devices/lab_pin.sym} 4450 3330 0 1 {name=l734 lab=_122_}
C {devices/lab_pin.sym} 4850 3310 0 0 {name=l735 lab=cnt_11_}
C {devices/lab_pin.sym} 4850 3350 0 0 {name=l736 lab=div_q_12_}
C {devices/lab_pin.sym} 4970 3330 0 1 {name=l737 lab=_138_}
C {devices/lab_pin.sym} 5370 3310 0 0 {name=l738 lab=div_q_1_}
C {devices/lab_pin.sym} 5370 3350 0 0 {name=l739 lab=div_q_2_}
C {devices/lab_pin.sym} 5370 3390 0 0 {name=l740 lab=div_q_0_}
C {devices/lab_pin.sym} 5490 3350 0 1 {name=l741 lab=_037_}
C {devices/lab_pin.sym} 5890 3310 0 0 {name=l742 lab=div_q_13_}
C {devices/lab_pin.sym} 5890 3350 0 0 {name=l743 lab=div_q_14_}
C {devices/lab_pin.sym} 5890 3390 0 0 {name=l744 lab=_043_}
C {devices/lab_pin.sym} 6010 3350 0 1 {name=l745 lab=_044_}
C {devices/lab_pin.sym} 6410 3310 0 0 {name=l746 lab=div_q_8_}
C {devices/lab_pin.sym} 6410 3350 0 0 {name=l747 lab=net25}
C {devices/lab_pin.sym} 6410 3390 0 0 {name=l748 lab=_039_}
C {devices/lab_pin.sym} 6530 3350 0 1 {name=l749 lab=_049_}
C {devices/lab_pin.sym} 6930 3310 0 0 {name=l750 lab=_157_}
C {devices/lab_pin.sym} 6930 3350 0 0 {name=l751 lab=_040_}
C {devices/lab_pin.sym} 6930 3390 0 0 {name=l752 lab=_064_}
C {devices/lab_pin.sym} 7050 3350 0 1 {name=l753 lab=_066_}
C {devices/lab_pin.sym} 7450 3310 0 0 {name=l754 lab=_073_}
C {devices/lab_pin.sym} 7450 3350 0 0 {name=l755 lab=_074_}
C {devices/lab_pin.sym} 7450 3390 0 0 {name=l756 lab=_078_}
C {devices/lab_pin.sym} 7570 3350 0 1 {name=l757 lab=_079_}
C {devices/lab_pin.sym} 170 3570 0 0 {name=l758 lab=div_q_4_}
C {devices/lab_pin.sym} 170 3610 0 0 {name=l759 lab=net25}
C {devices/lab_pin.sym} 170 3650 0 0 {name=l760 lab=_082_}
C {devices/lab_pin.sym} 290 3610 0 1 {name=l761 lab=_083_}
C {devices/lab_pin.sym} 690 3570 0 0 {name=l762 lab=net8}
C {devices/lab_pin.sym} 690 3610 0 0 {name=l763 lab=net9}
C {devices/lab_pin.sym} 690 3650 0 0 {name=l764 lab=net7}
C {devices/lab_pin.sym} 810 3610 0 1 {name=l765 lab=_150_}
C {devices/lab_pin.sym} 1210 3570 0 0 {name=l766 lab=_147_}
C {devices/lab_pin.sym} 1210 3610 0 0 {name=l767 lab=_148_}
C {devices/lab_pin.sym} 1210 3650 0 0 {name=l768 lab=_150_}
C {devices/lab_pin.sym} 1330 3610 0 1 {name=l769 lab=_151_}
C {devices/lab_pin.sym} 1730 3570 0 0 {name=l770 lab=net25}
C {devices/lab_pin.sym} 1730 3610 0 0 {name=l771 lab=_039_}
C {devices/lab_pin.sym} 1730 3650 0 0 {name=l772 lab=_041_}
C {devices/lab_pin.sym} 1850 3610 0 1 {name=l773 lab=_048_}
C {devices/lab_pin.sym} 2250 3570 0 0 {name=l774 lab=cnt_5_}
C {devices/lab_pin.sym} 2250 3610 0 0 {name=l775 lab=cnt_4_}
C {devices/lab_pin.sym} 2250 3650 0 0 {name=l776 lab=cnt_7_}
C {devices/lab_pin.sym} 2250 3690 0 0 {name=l777 lab=cnt_6_}
C {devices/lab_pin.sym} 2370 3630 0 1 {name=l778 lab=_165_}
C {devices/lab_pin.sym} 2770 3570 0 0 {name=l779 lab=cnt_3_}
C {devices/lab_pin.sym} 2770 3610 0 0 {name=l780 lab=cnt_2_}
C {devices/lab_pin.sym} 2770 3650 0 0 {name=l781 lab=_165_}
C {devices/lab_pin.sym} 2770 3690 0 0 {name=l782 lab=_166_}
C {devices/lab_pin.sym} 2890 3630 0 1 {name=l783 lab=_167_}
C {devices/lab_pin.sym} 3290 3570 0 0 {name=l784 lab=cnt_9_}
C {devices/lab_pin.sym} 3290 3610 0 0 {name=l785 lab=cnt_8_}
C {devices/lab_pin.sym} 3290 3650 0 0 {name=l786 lab=cnt_11_}
C {devices/lab_pin.sym} 3290 3690 0 0 {name=l787 lab=cnt_10_}
C {devices/lab_pin.sym} 3410 3630 0 1 {name=l788 lab=_034_}
C {devices/lab_pin.sym} 3810 3570 0 0 {name=l789 lab=cnt_13_}
C {devices/lab_pin.sym} 3810 3610 0 0 {name=l790 lab=cnt_12_}
C {devices/lab_pin.sym} 3810 3650 0 0 {name=l791 lab=cnt_15_}
C {devices/lab_pin.sym} 3810 3690 0 0 {name=l792 lab=cnt_14_}
C {devices/lab_pin.sym} 3930 3630 0 1 {name=l793 lab=_035_}
C {devices/lab_pin.sym} 4330 3570 0 0 {name=l794 lab=div_q_1_}
C {devices/lab_pin.sym} 4330 3610 0 0 {name=l795 lab=div_q_2_}
C {devices/lab_pin.sym} 4330 3650 0 0 {name=l796 lab=div_q_3_}
C {devices/lab_pin.sym} 4330 3690 0 0 {name=l797 lab=div_q_0_}
C {devices/lab_pin.sym} 4450 3630 0 1 {name=l798 lab=_038_}
C {devices/lab_pin.sym} 4850 3570 0 0 {name=l799 lab=div_q_4_}
C {devices/lab_pin.sym} 4850 3610 0 0 {name=l800 lab=div_q_5_}
C {devices/lab_pin.sym} 4850 3650 0 0 {name=l801 lab=div_q_6_}
C {devices/lab_pin.sym} 4850 3690 0 0 {name=l802 lab=div_q_7_}
C {devices/lab_pin.sym} 4970 3630 0 1 {name=l803 lab=_039_}
C {devices/lab_pin.sym} 5370 3570 0 0 {name=l804 lab=div_q_8_}
C {devices/lab_pin.sym} 5370 3610 0 0 {name=l805 lab=div_q_9_}
C {devices/lab_pin.sym} 5370 3650 0 0 {name=l806 lab=div_q_10_}
C {devices/lab_pin.sym} 5370 3690 0 0 {name=l807 lab=div_q_11_}
C {devices/lab_pin.sym} 5490 3630 0 1 {name=l808 lab=_042_}
C {devices/lab_pin.sym} 5890 3570 0 0 {name=l809 lab=div_q_12_}
C {devices/lab_pin.sym} 5890 3610 0 0 {name=l810 lab=net25}
C {devices/lab_pin.sym} 5890 3650 0 0 {name=l811 lab=_039_}
C {devices/lab_pin.sym} 5890 3690 0 0 {name=l812 lab=_042_}
C {devices/lab_pin.sym} 6010 3630 0 1 {name=l813 lab=_043_}
C {devices/lab_pin.sym} 6410 3570 0 0 {name=l814 lab=div_q_4_}
C {devices/lab_pin.sym} 6410 3610 0 0 {name=l815 lab=div_q_5_}
C {devices/lab_pin.sym} 6410 3650 0 0 {name=l816 lab=div_q_6_}
C {devices/lab_pin.sym} 6410 3690 0 0 {name=l817 lab=net26}
C {devices/lab_pin.sym} 6530 3630 0 1 {name=l818 lab=_063_}
C {devices/lab_pin.sym} 6930 3570 0 0 {name=l819 lab=_062_}
C {devices/lab_pin.sym} 6930 3610 0 0 {name=l820 lab=_071_}
C {devices/lab_pin.sym} 6930 3650 0 0 {name=l821 lab=_089_}
C {devices/lab_pin.sym} 6930 3690 0 0 {name=l822 lab=_093_}
C {devices/lab_pin.sym} 7050 3630 0 1 {name=l823 lab=_094_}
C {devices/lab_pin.sym} 7450 3570 0 0 {name=l824 lab=_130_}
C {devices/lab_pin.sym} 7450 3610 0 0 {name=l825 lab=_132_}
C {devices/lab_pin.sym} 7450 3650 0 0 {name=l826 lab=_133_}
C {devices/lab_pin.sym} 7450 3690 0 0 {name=l827 lab=_134_}
C {devices/lab_pin.sym} 7570 3630 0 1 {name=l828 lab=_135_}
C {devices/lab_pin.sym} 170 3830 0 0 {name=l829 lab=net16}
C {devices/lab_pin.sym} 170 3870 0 0 {name=l830 lab=net2}
C {devices/lab_pin.sym} 170 3910 0 0 {name=l831 lab=net14}
C {devices/lab_pin.sym} 170 3950 0 0 {name=l832 lab=net15}
C {devices/lab_pin.sym} 290 3890 0 1 {name=l833 lab=_147_}
C {devices/lab_pin.sym} 690 3830 0 0 {name=l834 lab=net5}
C {devices/lab_pin.sym} 690 3870 0 0 {name=l835 lab=net6}
C {devices/lab_pin.sym} 690 3910 0 0 {name=l836 lab=net3}
C {devices/lab_pin.sym} 690 3950 0 0 {name=l837 lab=net4}
C {devices/lab_pin.sym} 810 3890 0 1 {name=l838 lab=_148_}
C {devices/lab_pin.sym} 1210 3830 0 0 {name=l839 lab=net12}
C {devices/lab_pin.sym} 1210 3870 0 0 {name=l840 lab=net13}
C {devices/lab_pin.sym} 1210 3910 0 0 {name=l841 lab=net10}
C {devices/lab_pin.sym} 1210 3950 0 0 {name=l842 lab=net11}
C {devices/lab_pin.sym} 1330 3890 0 1 {name=l843 lab=_149_}
C {devices/lab_pin.sym} 1730 3830 0 0 {name=l844 lab=div_q_10_}
C {devices/lab_pin.sym} 1730 3870 0 0 {name=l845 lab=net25}
C {devices/lab_pin.sym} 1730 3910 0 0 {name=l846 lab=_039_}
C {devices/lab_pin.sym} 1730 3950 0 0 {name=l847 lab=_041_}
C {devices/lab_pin.sym} 1850 3890 0 1 {name=l848 lab=_052_}
C {devices/lab_pin.sym} 2250 3830 0 0 {name=l849 lab=_046_}
C {devices/lab_pin.sym} 2250 3870 0 0 {name=l850 lab=_047_}
C {devices/lab_pin.sym} 2250 3910 0 0 {name=l851 lab=_051_}
C {devices/lab_pin.sym} 2250 3950 0 0 {name=l852 lab=_054_}
C {devices/lab_pin.sym} 2370 3890 0 1 {name=l853 lab=_055_}
C {devices/lab_pin.sym} 2770 3830 0 0 {name=l854 lab=_128_}
C {devices/lab_pin.sym} 2770 3870 0 0 {name=l855 lab=_135_}
C {devices/lab_pin.sym} 2770 3910 0 0 {name=l856 lab=_141_}
C {devices/lab_pin.sym} 2770 3950 0 0 {name=l857 lab=_143_}
C {devices/lab_pin.sym} 2890 3890 0 1 {name=l858 lab=_144_}
C {devices/lab_pin.sym} 3290 3830 0 0 {name=l859 lab=cnt_10_}
C {devices/lab_pin.sym} 3290 3870 0 0 {name=l860 lab=_053_}
C {devices/lab_pin.sym} 3410 3850 0 1 {name=l861 lab=_054_}
C {devices/lab_pin.sym} 3810 3830 0 0 {name=l862 lab=_160_}
C {devices/lab_pin.sym} 3810 3870 0 0 {name=l863 lab=_060_}
C {devices/lab_pin.sym} 3930 3850 0 1 {name=l864 lab=_061_}
C {devices/lab_pin.sym} 4330 3830 0 0 {name=l865 lab=cnt_11_}
C {devices/lab_pin.sym} 4330 3870 0 0 {name=l866 lab=div_q_11_}
C {devices/lab_pin.sym} 4450 3850 0 1 {name=l867 lab=_069_}
C {devices/lab_pin.sym} 4850 3830 0 0 {name=l868 lab=_052_}
C {devices/lab_pin.sym} 4850 3870 0 0 {name=l869 lab=_069_}
C {devices/lab_pin.sym} 4970 3850 0 1 {name=l870 lab=_070_}
C {devices/lab_pin.sym} 5370 3830 0 0 {name=l871 lab=cnt_5_}
C {devices/lab_pin.sym} 5370 3870 0 0 {name=l872 lab=div_q_5_}
C {devices/lab_pin.sym} 5490 3850 0 1 {name=l873 lab=_082_}
C {devices/lab_pin.sym} 5890 3830 0 0 {name=l874 lab=cnt_9_}
C {devices/lab_pin.sym} 5890 3870 0 0 {name=l875 lab=_050_}
C {devices/lab_pin.sym} 6010 3850 0 1 {name=l876 lab=_051_}
C {devices/lab_pin.sym} 6410 3830 0 0 {name=l877 lab=div_q_13_}
C {devices/lab_pin.sym} 6410 3870 0 0 {name=l878 lab=_043_}
C {devices/lab_pin.sym} 6530 3850 0 1 {name=l879 lab=_056_}
C {devices/lab_pin.sym} 6930 3830 0 0 {name=l880 lab=cnt_15_}
C {devices/lab_pin.sym} 6930 3870 0 0 {name=l881 lab=div_q_15_}
C {devices/lab_pin.sym} 7050 3850 0 1 {name=l882 lab=_057_}
C {devices/lab_pin.sym} 7450 3830 0 0 {name=l883 lab=cnt_1_}
C {devices/lab_pin.sym} 7450 3870 0 0 {name=l884 lab=div_q_1_}
C {devices/lab_pin.sym} 7570 3850 0 1 {name=l885 lab=_075_}
C {devices/lab_pin.sym} 170 4090 0 0 {name=l886 lab=div_q_4_}
C {devices/lab_pin.sym} 170 4130 0 0 {name=l887 lab=net25}
C {devices/lab_pin.sym} 290 4110 0 1 {name=l888 lab=_080_}
C {devices/lab_pin.sym} 690 4090 0 0 {name=l889 lab=cnt_2_}
C {devices/lab_pin.sym} 690 4130 0 0 {name=l890 lab=div_q_3_}
C {devices/lab_pin.sym} 810 4110 0 1 {name=l891 lab=_126_}
C {devices/lab_pin.sym} 1210 4090 0 0 {name=l892 lab=cnt_8_}
C {devices/lab_pin.sym} 1210 4130 0 0 {name=l893 lab=div_q_9_}
C {devices/lab_pin.sym} 1330 4110 0 1 {name=l894 lab=_127_}
