v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_sar_ctrl: gate-level schematic of its hardened layout (LibreLane final netlist, 184 logical cells; 957 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -360 -200 0 0 0.6 0.6 {}
T {sequential (29)} 0 -60 0 0 0.5 0.5 {}
T {buffers and clock tree (89)} 0 520 0 0 0.5 0.5 {}
T {logic (66)} 0 1520 0 0 0.5 0.5 {}
C {devices/ipin.sym} -360 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -360 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -360 80 0 0 {name=p3 lab=start}
C {devices/ipin.sym} -360 120 0 0 {name=p4 lab=cmp}
C {devices/opin.sym} 6920 0 0 0 {name=p5 lab=sample}
C {devices/opin.sym} 6920 40 0 0 {name=p6 lab=dac[7]}
C {devices/opin.sym} 6920 80 0 0 {name=p7 lab=dac[6]}
C {devices/opin.sym} 6920 120 0 0 {name=p8 lab=dac[5]}
C {devices/opin.sym} 6920 160 0 0 {name=p9 lab=dac[4]}
C {devices/opin.sym} 6920 200 0 0 {name=p10 lab=dac[3]}
C {devices/opin.sym} 6920 240 0 0 {name=p11 lab=dac[2]}
C {devices/opin.sym} 6920 280 0 0 {name=p12 lab=dac[1]}
C {devices/opin.sym} 6920 320 0 0 {name=p13 lab=dac[0]}
C {devices/opin.sym} 6920 360 0 0 {name=p14 lab=dout[7]}
C {devices/opin.sym} 6920 400 0 0 {name=p15 lab=dout[6]}
C {devices/opin.sym} 6920 440 0 0 {name=p16 lab=dout[5]}
C {devices/opin.sym} 6920 480 0 0 {name=p17 lab=dout[4]}
C {devices/opin.sym} 6920 520 0 0 {name=p18 lab=dout[3]}
C {devices/opin.sym} 6920 560 0 0 {name=p19 lab=dout[2]}
C {devices/opin.sym} 6920 600 0 0 {name=p20 lab=dout[1]}
C {devices/opin.sym} 6920 640 0 0 {name=p21 lab=dout[0]}
C {devices/opin.sym} 6920 680 0 0 {name=p22 lab=done}
C {devices/opin.sym} 6920 720 0 0 {name=p23 lab=busy}
C {devices/iopin.sym} 6920 760 0 0 {name=p24 lab=VPWR}
C {devices/iopin.sym} 6920 800 0 0 {name=p25 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 260 30 0 0 {name=x_131_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 30 0 0 {name=x_132_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1300 30 0 0 {name=x_133_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1820 30 0 0 {name=x_134_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2340 30 0 0 {name=x_135_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2860 30 0 0 {name=x_136_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3380 30 0 0 {name=x_137_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3900 30 0 0 {name=x_138_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4420 30 0 0 {name=x_139_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4940 30 0 0 {name=x_140_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5460 30 0 0 {name=x_141_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5980 30 0 0 {name=x_142_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6500 30 0 0 {name=x_143_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 260 170 0 0 {name=x_144_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 170 0 0 {name=x_145_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1300 170 0 0 {name=x_146_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1820 170 0 0 {name=x_147_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2340 170 0 0 {name=x_148_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2860 170 0 0 {name=x_149_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3380 170 0 0 {name=x_150_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3900 170 0 0 {name=x_151_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4420 170 0 0 {name=x_152_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4940 170 0 0 {name=x_153_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5460 170 0 0 {name=x_154_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5980 170 0 0 {name=x_155_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6500 170 0 0 {name=x_156_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 260 310 0 0 {name=x_157_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 310 0 0 {name=x_158_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1300 310 0 0 {name=x_159_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 210 600 0 0 {name=xoutput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 730 600 0 0 {name=xoutput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 1250 600 0 0 {name=xoutput6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 1770 600 0 0 {name=xoutput7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 2290 600 0 0 {name=xoutput8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 2810 600 0 0 {name=xoutput9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 3330 600 0 0 {name=xoutput10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 3850 600 0 0 {name=xoutput11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 4370 600 0 0 {name=xoutput12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 4890 600 0 0 {name=xoutput13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 5410 600 0 0 {name=xoutput14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 5930 600 0 0 {name=xoutput15 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 6450 600 0 0 {name=xoutput16 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 210 720 0 0 {name=xoutput17 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 730 720 0 0 {name=xoutput18 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 1250 720 0 0 {name=xoutput19 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 1770 720 0 0 {name=xoutput20 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 2290 720 0 0 {name=xoutput21 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 2810 720 0 0 {name=xoutput22 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 3330 720 0 0 {name=xload_slew50 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3850 720 0 0 {name=xload_slew47 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4370 720 0 0 {name=xclkload0 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4890 720 0 0 {name=xclkload1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5410 720 0 0 {name=xclkload2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5930 720 0 0 {name=xwire24 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 6450 720 0 0 {name=xwire27 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 210 840 0 0 {name=xwire28 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 730 840 0 0 {name=xwire29 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1250 840 0 0 {name=xwire30 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1770 840 0 0 {name=xwire31 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 2290 840 0 0 {name=xwire32 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 2810 840 0 0 {name=xwire33 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 3330 840 0 0 {name=xwire34 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 3850 840 0 0 {name=xwire35 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4370 840 0 0 {name=xwire36 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4890 840 0 0 {name=xwire37 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5410 840 0 0 {name=xwire38 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5930 840 0 0 {name=xwire39 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 6450 840 0 0 {name=xwire40 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 210 960 0 0 {name=xwire41 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 730 960 0 0 {name=xwire42 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1250 960 0 0 {name=xwire43 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1770 960 0 0 {name=xwire44 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 2290 960 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 2810 960 0 0 {name=xclkbuf_2_0__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 3330 960 0 0 {name=xclkbuf_2_1__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 3850 960 0 0 {name=xclkbuf_2_2__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 4370 960 0 0 {name=xclkbuf_2_3__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 4890 960 0 0 {name=xfanout23 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 5410 960 0 0 {name=xfanout25 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 5930 960 0 0 {name=xfanout26 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 6450 960 0 0 {name=xfanout45 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 210 1080 0 0 {name=xfanout46 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 730 1080 0 0 {name=xfanout48 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 1250 1080 0 0 {name=xfanout49 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 1770 1080 0 0 {name=xfanout51 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 2290 1080 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 2810 1080 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 3330 1080 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1080 0 0 {name=xhold52 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1080 0 0 {name=xhold53 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 1080 0 0 {name=xhold54 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 1080 0 0 {name=xhold55 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 1080 0 0 {name=xhold56 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 1080 0 0 {name=xhold57 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 1200 0 0 {name=xhold58 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 1200 0 0 {name=xhold59 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 1200 0 0 {name=xhold60 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 1200 0 0 {name=xhold61 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 1200 0 0 {name=xhold62 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 1200 0 0 {name=xhold63 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 1200 0 0 {name=xhold64 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1200 0 0 {name=xhold65 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1200 0 0 {name=xhold66 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 1200 0 0 {name=xhold67 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 1200 0 0 {name=xhold68 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 1200 0 0 {name=xhold69 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 1200 0 0 {name=xhold70 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 1320 0 0 {name=xhold71 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 1320 0 0 {name=xhold72 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 1320 0 0 {name=xhold73 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 1320 0 0 {name=xhold74 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 1320 0 0 {name=xhold75 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 1320 0 0 {name=xhold76 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 1320 0 0 {name=xhold77 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1320 0 0 {name=xhold78 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1320 0 0 {name=xhold79 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 1320 0 0 {name=xhold80 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 1320 0 0 {name=xhold81 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 250 1650 0 0 {name=x_102_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 770 1650 0 0 {name=x_129_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 1290 1650 0 0 {name=x_130_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21boi_2.sym} 1810 1630 0 0 {name=x_075_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21boi_2.sym} 2330 1630 0 0 {name=x_077_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 2850 1630 0 0 {name=x_100_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 3370 1650 0 0 {name=x_109_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 3890 1650 0 0 {name=x_110_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 4410 1650 0 0 {name=x_111_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 4930 1650 0 0 {name=x_112_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 5450 1650 0 0 {name=x_113_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 5970 1650 0 0 {name=x_114_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 6490 1650 0 0 {name=x_115_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 250 1910 0 0 {name=x_116_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 770 1910 0 0 {name=x_117_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 1290 1910 0 0 {name=x_118_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 1810 1910 0 0 {name=x_119_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2330 1910 0 0 {name=x_120_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2850 1910 0 0 {name=x_122_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 3370 1910 0 0 {name=x_084_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 3890 1910 0 0 {name=x_087_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 4410 1910 0 0 {name=x_090_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 4930 1910 0 0 {name=x_093_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 5450 1910 0 0 {name=x_096_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 5970 1910 0 0 {name=x_099_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 6490 1930 0 0 {name=x_108_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 250 2190 0 0 {name=x_123_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 770 2190 0 0 {name=x_124_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 1290 2190 0 0 {name=x_125_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 1810 2190 0 0 {name=x_126_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 2330 2190 0 0 {name=x_127_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 2850 2190 0 0 {name=x_128_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 3350 2130 0 0 {name=x_080_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 3870 2130 0 0 {name=x_083_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 4390 2130 0 0 {name=x_086_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 4910 2130 0 0 {name=x_089_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5430 2130 0 0 {name=x_092_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5950 2130 0 0 {name=x_095_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 6470 2130 0 0 {name=x_098_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 230 2390 0 0 {name=x_071_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 730 2380 0 0 {name=x_065_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1250 2380 0 0 {name=x_066_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1770 2380 0 0 {name=x_067_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2290 2380 0 0 {name=x_070_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2810 2380 0 0 {name=x_078_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3330 2390 0 0 {name=x_081_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3850 2390 0 0 {name=x_101_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 4390 2390 0 0 {name=x_069_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 4910 2390 0 0 {name=x_103_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5430 2390 0 0 {name=x_104_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 5950 2390 0 0 {name=x_072_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 6470 2390 0 0 {name=x_073_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 230 2650 0 0 {name=x_082_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 750 2650 0 0 {name=x_085_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 1270 2650 0 0 {name=x_088_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 1790 2650 0 0 {name=x_091_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 2310 2650 0 0 {name=x_094_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 2830 2650 0 0 {name=x_097_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 3370 2690 0 0 {name=x_121_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 3890 2670 0 0 {name=x_076_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 4410 2690 0 0 {name=x_079_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221ai_2.sym} 4930 2710 0 0 {name=x_074_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5430 2650 0 0 {name=x_068_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5950 2650 0 0 {name=x_105_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 6470 2650 0 0 {name=x_106_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 230 2910 0 0 {name=x_107_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 170 10 0 0 {name=l1 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 170 30 0 0 {name=l2 lab=_001_}
C {devices/lab_pin.sym} 170 50 0 0 {name=l3 lab=net49}
C {devices/lab_pin.sym} 350 10 0 1 {name=l4 lab=scnt}
C {devices/lab_pin.sym} 690 10 0 0 {name=l5 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 690 30 0 0 {name=l6 lab=_002_}
C {devices/lab_pin.sym} 690 50 0 0 {name=l7 lab=net47}
C {devices/lab_pin.sym} 870 10 0 1 {name=l8 lab=net14}
C {devices/lab_pin.sym} 1210 10 0 0 {name=l9 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 1210 30 0 0 {name=l10 lab=_003_}
C {devices/lab_pin.sym} 1210 50 0 0 {name=l11 lab=net47}
C {devices/lab_pin.sym} 1390 10 0 1 {name=l12 lab=net15}
C {devices/lab_pin.sym} 1730 10 0 0 {name=l13 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 1730 30 0 0 {name=l14 lab=_004_}
C {devices/lab_pin.sym} 1730 50 0 0 {name=l15 lab=net48}
C {devices/lab_pin.sym} 1910 10 0 1 {name=l16 lab=net16}
C {devices/lab_pin.sym} 2250 10 0 0 {name=l17 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 2250 30 0 0 {name=l18 lab=_005_}
C {devices/lab_pin.sym} 2250 50 0 0 {name=l19 lab=net48}
C {devices/lab_pin.sym} 2430 10 0 1 {name=l20 lab=net17}
C {devices/lab_pin.sym} 2770 10 0 0 {name=l21 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 2770 30 0 0 {name=l22 lab=net61}
C {devices/lab_pin.sym} 2770 50 0 0 {name=l23 lab=net50}
C {devices/lab_pin.sym} 2950 10 0 1 {name=l24 lab=net18}
C {devices/lab_pin.sym} 3290 10 0 0 {name=l25 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 3290 30 0 0 {name=l26 lab=net77}
C {devices/lab_pin.sym} 3290 50 0 0 {name=l27 lab=net50}
C {devices/lab_pin.sym} 3470 10 0 1 {name=l28 lab=net19}
C {devices/lab_pin.sym} 3810 10 0 0 {name=l29 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 3810 30 0 0 {name=l30 lab=_008_}
C {devices/lab_pin.sym} 3810 50 0 0 {name=l31 lab=net50}
C {devices/lab_pin.sym} 3990 10 0 1 {name=l32 lab=net20}
C {devices/lab_pin.sym} 4330 10 0 0 {name=l33 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 4330 30 0 0 {name=l34 lab=_009_}
C {devices/lab_pin.sym} 4330 50 0 0 {name=l35 lab=net50}
C {devices/lab_pin.sym} 4510 10 0 1 {name=l36 lab=net21}
C {devices/lab_pin.sym} 4850 10 0 0 {name=l37 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 4850 30 0 0 {name=l38 lab=_010_}
C {devices/lab_pin.sym} 4850 50 0 0 {name=l39 lab=net49}
C {devices/lab_pin.sym} 5030 10 0 1 {name=l40 lab=state_0_}
C {devices/lab_pin.sym} 5370 10 0 0 {name=l41 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 5370 30 0 0 {name=l42 lab=_011_}
C {devices/lab_pin.sym} 5370 50 0 0 {name=l43 lab=net46}
C {devices/lab_pin.sym} 5550 10 0 1 {name=l44 lab=state_1_}
C {devices/lab_pin.sym} 5890 10 0 0 {name=l45 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 5890 30 0 0 {name=l46 lab=_012_}
C {devices/lab_pin.sym} 5890 50 0 0 {name=l47 lab=net46}
C {devices/lab_pin.sym} 6070 10 0 1 {name=l48 lab=net5}
C {devices/lab_pin.sym} 6410 10 0 0 {name=l49 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 6410 30 0 0 {name=l50 lab=_013_}
C {devices/lab_pin.sym} 6410 50 0 0 {name=l51 lab=net48}
C {devices/lab_pin.sym} 6590 10 0 1 {name=l52 lab=net6}
C {devices/lab_pin.sym} 170 150 0 0 {name=l53 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 170 170 0 0 {name=l54 lab=_014_}
C {devices/lab_pin.sym} 170 190 0 0 {name=l55 lab=net48}
C {devices/lab_pin.sym} 350 150 0 1 {name=l56 lab=net7}
C {devices/lab_pin.sym} 690 150 0 0 {name=l57 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 690 170 0 0 {name=l58 lab=_015_}
C {devices/lab_pin.sym} 690 190 0 0 {name=l59 lab=net48}
C {devices/lab_pin.sym} 870 150 0 1 {name=l60 lab=net8}
C {devices/lab_pin.sym} 1210 150 0 0 {name=l61 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 1210 170 0 0 {name=l62 lab=_016_}
C {devices/lab_pin.sym} 1210 190 0 0 {name=l63 lab=net48}
C {devices/lab_pin.sym} 1390 150 0 1 {name=l64 lab=net9}
C {devices/lab_pin.sym} 1730 150 0 0 {name=l65 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 1730 170 0 0 {name=l66 lab=_017_}
C {devices/lab_pin.sym} 1730 190 0 0 {name=l67 lab=net50}
C {devices/lab_pin.sym} 1910 150 0 1 {name=l68 lab=net10}
C {devices/lab_pin.sym} 2250 150 0 0 {name=l69 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 2250 170 0 0 {name=l70 lab=_018_}
C {devices/lab_pin.sym} 2250 190 0 0 {name=l71 lab=net51}
C {devices/lab_pin.sym} 2430 150 0 1 {name=l72 lab=net11}
C {devices/lab_pin.sym} 2770 150 0 0 {name=l73 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 2770 170 0 0 {name=l74 lab=_019_}
C {devices/lab_pin.sym} 2770 190 0 0 {name=l75 lab=net51}
C {devices/lab_pin.sym} 2950 150 0 1 {name=l76 lab=net12}
C {devices/lab_pin.sym} 3290 150 0 0 {name=l77 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 3290 170 0 0 {name=l78 lab=_020_}
C {devices/lab_pin.sym} 3290 190 0 0 {name=l79 lab=net46}
C {devices/lab_pin.sym} 3470 150 0 1 {name=l80 lab=mask_0_}
C {devices/lab_pin.sym} 3810 150 0 0 {name=l81 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 3810 170 0 0 {name=l82 lab=net59}
C {devices/lab_pin.sym} 3810 190 0 0 {name=l83 lab=net46}
C {devices/lab_pin.sym} 3990 150 0 1 {name=l84 lab=mask_1_}
C {devices/lab_pin.sym} 4330 150 0 0 {name=l85 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 4330 170 0 0 {name=l86 lab=net67}
C {devices/lab_pin.sym} 4330 190 0 0 {name=l87 lab=net47}
C {devices/lab_pin.sym} 4510 150 0 1 {name=l88 lab=mask_2_}
C {devices/lab_pin.sym} 4850 150 0 0 {name=l89 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 4850 170 0 0 {name=l90 lab=net72}
C {devices/lab_pin.sym} 4850 190 0 0 {name=l91 lab=net47}
C {devices/lab_pin.sym} 5030 150 0 1 {name=l92 lab=mask_3_}
C {devices/lab_pin.sym} 5370 150 0 0 {name=l93 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 5370 170 0 0 {name=l94 lab=_024_}
C {devices/lab_pin.sym} 5370 190 0 0 {name=l95 lab=net47}
C {devices/lab_pin.sym} 5550 150 0 1 {name=l96 lab=mask_4_}
C {devices/lab_pin.sym} 5890 150 0 0 {name=l97 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 5890 170 0 0 {name=l98 lab=net63}
C {devices/lab_pin.sym} 5890 190 0 0 {name=l99 lab=net50}
C {devices/lab_pin.sym} 6070 150 0 1 {name=l100 lab=mask_5_}
C {devices/lab_pin.sym} 6410 150 0 0 {name=l101 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 6410 170 0 0 {name=l102 lab=net57}
C {devices/lab_pin.sym} 6410 190 0 0 {name=l103 lab=net50}
C {devices/lab_pin.sym} 6590 150 0 1 {name=l104 lab=mask_6_}
C {devices/lab_pin.sym} 170 290 0 0 {name=l105 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 170 310 0 0 {name=l106 lab=_027_}
C {devices/lab_pin.sym} 170 330 0 0 {name=l107 lab=net49}
C {devices/lab_pin.sym} 350 290 0 1 {name=l108 lab=mask_7_}
C {devices/lab_pin.sym} 690 290 0 0 {name=l109 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 690 310 0 0 {name=l110 lab=_028_}
C {devices/lab_pin.sym} 690 330 0 0 {name=l111 lab=net46}
C {devices/lab_pin.sym} 870 290 0 1 {name=l112 lab=net22}
C {devices/lab_pin.sym} 1210 290 0 0 {name=l113 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 1210 310 0 0 {name=l114 lab=_000_}
C {devices/lab_pin.sym} 1210 330 0 0 {name=l115 lab=net51}
C {devices/lab_pin.sym} 1390 290 0 1 {name=l116 lab=net13}
C {devices/lab_pin.sym} 170 600 0 0 {name=l117 lab=net4}
C {devices/lab_pin.sym} 250 600 0 1 {name=l118 lab=net24}
C {devices/lab_pin.sym} 690 600 0 0 {name=l119 lab=net5}
C {devices/lab_pin.sym} 770 600 0 1 {name=l120 lab=net31}
C {devices/lab_pin.sym} 1210 600 0 0 {name=l121 lab=net6}
C {devices/lab_pin.sym} 1290 600 0 1 {name=l122 lab=net30}
C {devices/lab_pin.sym} 1730 600 0 0 {name=l123 lab=net7}
C {devices/lab_pin.sym} 1810 600 0 1 {name=l124 lab=net29}
C {devices/lab_pin.sym} 2250 600 0 0 {name=l125 lab=net8}
C {devices/lab_pin.sym} 2330 600 0 1 {name=l126 lab=net28}
C {devices/lab_pin.sym} 2770 600 0 0 {name=l127 lab=net9}
C {devices/lab_pin.sym} 2850 600 0 1 {name=l128 lab=net27}
C {devices/lab_pin.sym} 3290 600 0 0 {name=l129 lab=net10}
C {devices/lab_pin.sym} 3370 600 0 1 {name=l130 lab=net44}
C {devices/lab_pin.sym} 3810 600 0 0 {name=l131 lab=net11}
C {devices/lab_pin.sym} 3890 600 0 1 {name=l132 lab=net43}
C {devices/lab_pin.sym} 4330 600 0 0 {name=l133 lab=net12}
C {devices/lab_pin.sym} 4410 600 0 1 {name=l134 lab=net42}
C {devices/lab_pin.sym} 4850 600 0 0 {name=l135 lab=net13}
C {devices/lab_pin.sym} 4930 600 0 1 {name=l136 lab=net41}
C {devices/lab_pin.sym} 5370 600 0 0 {name=l137 lab=net14}
C {devices/lab_pin.sym} 5450 600 0 1 {name=l138 lab=net40}
C {devices/lab_pin.sym} 5890 600 0 0 {name=l139 lab=net15}
C {devices/lab_pin.sym} 5970 600 0 1 {name=l140 lab=net39}
C {devices/lab_pin.sym} 6410 600 0 0 {name=l141 lab=net16}
C {devices/lab_pin.sym} 6490 600 0 1 {name=l142 lab=net38}
C {devices/lab_pin.sym} 170 720 0 0 {name=l143 lab=net17}
C {devices/lab_pin.sym} 250 720 0 1 {name=l144 lab=net37}
C {devices/lab_pin.sym} 690 720 0 0 {name=l145 lab=net18}
C {devices/lab_pin.sym} 770 720 0 1 {name=l146 lab=net36}
C {devices/lab_pin.sym} 1210 720 0 0 {name=l147 lab=net19}
C {devices/lab_pin.sym} 1290 720 0 1 {name=l148 lab=net35}
C {devices/lab_pin.sym} 1730 720 0 0 {name=l149 lab=net20}
C {devices/lab_pin.sym} 1810 720 0 1 {name=l150 lab=net34}
C {devices/lab_pin.sym} 2250 720 0 0 {name=l151 lab=net21}
C {devices/lab_pin.sym} 2330 720 0 1 {name=l152 lab=net33}
C {devices/lab_pin.sym} 2770 720 0 0 {name=l153 lab=net22}
C {devices/lab_pin.sym} 2850 720 0 1 {name=l154 lab=net32}
C {devices/lab_pin.sym} 3290 720 0 0 {name=l155 lab=net49}
C {devices/lab_pin.sym} 3370 720 0 1 {name=l156 lab=net50}
C {devices/lab_pin.sym} 3810 720 0 0 {name=l157 lab=net46}
C {devices/lab_pin.sym} 3890 720 0 1 {name=l158 lab=net47}
C {devices/lab_pin.sym} 4330 720 0 0 {name=l159 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 4410 720 0 1 {name=l160 lab=nc_clkload0_X}
C {devices/lab_pin.sym} 4850 720 0 0 {name=l161 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 4930 720 0 1 {name=l162 lab=nc_clkload1_X}
C {devices/lab_pin.sym} 5370 720 0 0 {name=l163 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 5450 720 0 1 {name=l164 lab=nc_clkload2_X}
C {devices/lab_pin.sym} 5890 720 0 0 {name=l165 lab=net24}
C {devices/lab_pin.sym} 5970 720 0 1 {name=l166 lab=busy}
C {devices/lab_pin.sym} 6410 720 0 0 {name=l167 lab=net27}
C {devices/lab_pin.sym} 6490 720 0 1 {name=l168 lab=dac[4]}
C {devices/lab_pin.sym} 170 840 0 0 {name=l169 lab=net28}
C {devices/lab_pin.sym} 250 840 0 1 {name=l170 lab=dac[3]}
C {devices/lab_pin.sym} 690 840 0 0 {name=l171 lab=net29}
C {devices/lab_pin.sym} 770 840 0 1 {name=l172 lab=dac[2]}
C {devices/lab_pin.sym} 1210 840 0 0 {name=l173 lab=net30}
C {devices/lab_pin.sym} 1290 840 0 1 {name=l174 lab=dac[1]}
C {devices/lab_pin.sym} 1730 840 0 0 {name=l175 lab=net31}
C {devices/lab_pin.sym} 1810 840 0 1 {name=l176 lab=dac[0]}
C {devices/lab_pin.sym} 2250 840 0 0 {name=l177 lab=net32}
C {devices/lab_pin.sym} 2330 840 0 1 {name=l178 lab=sample}
C {devices/lab_pin.sym} 2770 840 0 0 {name=l179 lab=net33}
C {devices/lab_pin.sym} 2850 840 0 1 {name=l180 lab=dout[7]}
C {devices/lab_pin.sym} 3290 840 0 0 {name=l181 lab=net34}
C {devices/lab_pin.sym} 3370 840 0 1 {name=l182 lab=dout[6]}
C {devices/lab_pin.sym} 3810 840 0 0 {name=l183 lab=net35}
C {devices/lab_pin.sym} 3890 840 0 1 {name=l184 lab=dout[5]}
C {devices/lab_pin.sym} 4330 840 0 0 {name=l185 lab=net36}
C {devices/lab_pin.sym} 4410 840 0 1 {name=l186 lab=dout[4]}
C {devices/lab_pin.sym} 4850 840 0 0 {name=l187 lab=net37}
C {devices/lab_pin.sym} 4930 840 0 1 {name=l188 lab=dout[3]}
C {devices/lab_pin.sym} 5370 840 0 0 {name=l189 lab=net38}
C {devices/lab_pin.sym} 5450 840 0 1 {name=l190 lab=dout[2]}
C {devices/lab_pin.sym} 5890 840 0 0 {name=l191 lab=net39}
C {devices/lab_pin.sym} 5970 840 0 1 {name=l192 lab=dout[1]}
C {devices/lab_pin.sym} 6410 840 0 0 {name=l193 lab=net40}
C {devices/lab_pin.sym} 6490 840 0 1 {name=l194 lab=dout[0]}
C {devices/lab_pin.sym} 170 960 0 0 {name=l195 lab=net41}
C {devices/lab_pin.sym} 250 960 0 1 {name=l196 lab=done}
C {devices/lab_pin.sym} 690 960 0 0 {name=l197 lab=net42}
C {devices/lab_pin.sym} 770 960 0 1 {name=l198 lab=dac[7]}
C {devices/lab_pin.sym} 1210 960 0 0 {name=l199 lab=net43}
C {devices/lab_pin.sym} 1290 960 0 1 {name=l200 lab=dac[6]}
C {devices/lab_pin.sym} 1730 960 0 0 {name=l201 lab=net44}
C {devices/lab_pin.sym} 1810 960 0 1 {name=l202 lab=dac[5]}
C {devices/lab_pin.sym} 2250 960 0 0 {name=l203 lab=clk}
C {devices/lab_pin.sym} 2330 960 0 1 {name=l204 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2770 960 0 0 {name=l205 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2850 960 0 1 {name=l206 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 3290 960 0 0 {name=l207 lab=clknet_0_clk}
C {devices/lab_pin.sym} 3370 960 0 1 {name=l208 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 3810 960 0 0 {name=l209 lab=clknet_0_clk}
C {devices/lab_pin.sym} 3890 960 0 1 {name=l210 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 4330 960 0 0 {name=l211 lab=clknet_0_clk}
C {devices/lab_pin.sym} 4410 960 0 1 {name=l212 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 4850 960 0 0 {name=l213 lab=_047_}
C {devices/lab_pin.sym} 4930 960 0 1 {name=l214 lab=net23}
C {devices/lab_pin.sym} 5370 960 0 0 {name=l215 lab=_048_}
C {devices/lab_pin.sym} 5450 960 0 1 {name=l216 lab=net25}
C {devices/lab_pin.sym} 5890 960 0 0 {name=l217 lab=_038_}
C {devices/lab_pin.sym} 5970 960 0 1 {name=l218 lab=net26}
C {devices/lab_pin.sym} 6410 960 0 0 {name=l219 lab=state_1_}
C {devices/lab_pin.sym} 6490 960 0 1 {name=l220 lab=net45}
C {devices/lab_pin.sym} 170 1080 0 0 {name=l221 lab=net51}
C {devices/lab_pin.sym} 250 1080 0 1 {name=l222 lab=net46}
C {devices/lab_pin.sym} 690 1080 0 0 {name=l223 lab=net51}
C {devices/lab_pin.sym} 770 1080 0 1 {name=l224 lab=net48}
C {devices/lab_pin.sym} 1210 1080 0 0 {name=l225 lab=net51}
C {devices/lab_pin.sym} 1290 1080 0 1 {name=l226 lab=net49}
C {devices/lab_pin.sym} 1730 1080 0 0 {name=l227 lab=net2}
C {devices/lab_pin.sym} 1810 1080 0 1 {name=l228 lab=net51}
C {devices/lab_pin.sym} 2250 1080 0 0 {name=l229 lab=cmp}
C {devices/lab_pin.sym} 2330 1080 0 1 {name=l230 lab=net1}
C {devices/lab_pin.sym} 2770 1080 0 0 {name=l231 lab=rst_n}
C {devices/lab_pin.sym} 2850 1080 0 1 {name=l232 lab=net2}
C {devices/lab_pin.sym} 3290 1080 0 0 {name=l233 lab=start}
C {devices/lab_pin.sym} 3370 1080 0 1 {name=l234 lab=net3}
C {devices/lab_pin.sym} 3810 1080 0 0 {name=l235 lab=net21}
C {devices/lab_pin.sym} 3890 1080 0 1 {name=l236 lab=net52}
C {devices/lab_pin.sym} 4330 1080 0 0 {name=l237 lab=net14}
C {devices/lab_pin.sym} 4410 1080 0 1 {name=l238 lab=net53}
C {devices/lab_pin.sym} 4850 1080 0 0 {name=l239 lab=net5}
C {devices/lab_pin.sym} 4930 1080 0 1 {name=l240 lab=net54}
C {devices/lab_pin.sym} 5370 1080 0 0 {name=l241 lab=scnt}
C {devices/lab_pin.sym} 5450 1080 0 1 {name=l242 lab=net55}
C {devices/lab_pin.sym} 5890 1080 0 0 {name=l243 lab=state_1_}
C {devices/lab_pin.sym} 5970 1080 0 1 {name=l244 lab=net56}
C {devices/lab_pin.sym} 6410 1080 0 0 {name=l245 lab=_026_}
C {devices/lab_pin.sym} 6490 1080 0 1 {name=l246 lab=net57}
C {devices/lab_pin.sym} 170 1200 0 0 {name=l247 lab=mask_1_}
C {devices/lab_pin.sym} 250 1200 0 1 {name=l248 lab=net58}
C {devices/lab_pin.sym} 690 1200 0 0 {name=l249 lab=_021_}
C {devices/lab_pin.sym} 770 1200 0 1 {name=l250 lab=net59}
C {devices/lab_pin.sym} 1210 1200 0 0 {name=l251 lab=net9}
C {devices/lab_pin.sym} 1290 1200 0 1 {name=l252 lab=net60}
C {devices/lab_pin.sym} 1730 1200 0 0 {name=l253 lab=_006_}
C {devices/lab_pin.sym} 1810 1200 0 1 {name=l254 lab=net61}
C {devices/lab_pin.sym} 2250 1200 0 0 {name=l255 lab=mask_5_}
C {devices/lab_pin.sym} 2330 1200 0 1 {name=l256 lab=net62}
C {devices/lab_pin.sym} 2770 1200 0 0 {name=l257 lab=_025_}
C {devices/lab_pin.sym} 2850 1200 0 1 {name=l258 lab=net63}
C {devices/lab_pin.sym} 3290 1200 0 0 {name=l259 lab=net22}
C {devices/lab_pin.sym} 3370 1200 0 1 {name=l260 lab=net64}
C {devices/lab_pin.sym} 3810 1200 0 0 {name=l261 lab=net6}
C {devices/lab_pin.sym} 3890 1200 0 1 {name=l262 lab=net65}
C {devices/lab_pin.sym} 4330 1200 0 0 {name=l263 lab=mask_2_}
C {devices/lab_pin.sym} 4410 1200 0 1 {name=l264 lab=net66}
C {devices/lab_pin.sym} 4850 1200 0 0 {name=l265 lab=_022_}
C {devices/lab_pin.sym} 4930 1200 0 1 {name=l266 lab=net67}
C {devices/lab_pin.sym} 5370 1200 0 0 {name=l267 lab=net7}
C {devices/lab_pin.sym} 5450 1200 0 1 {name=l268 lab=net68}
C {devices/lab_pin.sym} 5890 1200 0 0 {name=l269 lab=state_0_}
C {devices/lab_pin.sym} 5970 1200 0 1 {name=l270 lab=net69}
C {devices/lab_pin.sym} 6410 1200 0 0 {name=l271 lab=net8}
C {devices/lab_pin.sym} 6490 1200 0 1 {name=l272 lab=net70}
C {devices/lab_pin.sym} 170 1320 0 0 {name=l273 lab=mask_3_}
C {devices/lab_pin.sym} 250 1320 0 1 {name=l274 lab=net71}
C {devices/lab_pin.sym} 690 1320 0 0 {name=l275 lab=_023_}
C {devices/lab_pin.sym} 770 1320 0 1 {name=l276 lab=net72}
C {devices/lab_pin.sym} 1210 1320 0 0 {name=l277 lab=mask_4_}
C {devices/lab_pin.sym} 1290 1320 0 1 {name=l278 lab=net73}
C {devices/lab_pin.sym} 1730 1320 0 0 {name=l279 lab=net11}
C {devices/lab_pin.sym} 1810 1320 0 1 {name=l280 lab=net74}
C {devices/lab_pin.sym} 2250 1320 0 0 {name=l281 lab=net16}
C {devices/lab_pin.sym} 2330 1320 0 1 {name=l282 lab=net75}
C {devices/lab_pin.sym} 2770 1320 0 0 {name=l283 lab=net10}
C {devices/lab_pin.sym} 2850 1320 0 1 {name=l284 lab=net76}
C {devices/lab_pin.sym} 3290 1320 0 0 {name=l285 lab=_007_}
C {devices/lab_pin.sym} 3370 1320 0 1 {name=l286 lab=net77}
C {devices/lab_pin.sym} 3810 1320 0 0 {name=l287 lab=net17}
C {devices/lab_pin.sym} 3890 1320 0 1 {name=l288 lab=net78}
C {devices/lab_pin.sym} 4330 1320 0 0 {name=l289 lab=net20}
C {devices/lab_pin.sym} 4410 1320 0 1 {name=l290 lab=net79}
C {devices/lab_pin.sym} 4850 1320 0 0 {name=l291 lab=mask_7_}
C {devices/lab_pin.sym} 4930 1320 0 1 {name=l292 lab=net80}
C {devices/lab_pin.sym} 5370 1320 0 0 {name=l293 lab=mask_0_}
C {devices/lab_pin.sym} 5450 1320 0 1 {name=l294 lab=net81}
C {devices/lab_pin.sym} 170 1590 0 0 {name=l295 lab=net25}
C {devices/lab_pin.sym} 170 1630 0 0 {name=l296 lab=net23}
C {devices/lab_pin.sym} 170 1670 0 0 {name=l297 lab=_045_}
C {devices/lab_pin.sym} 170 1710 0 0 {name=l298 lab=net69}
C {devices/lab_pin.sym} 330 1650 0 1 {name=l299 lab=_010_}
C {devices/lab_pin.sym} 690 1590 0 0 {name=l300 lab=net25}
C {devices/lab_pin.sym} 690 1630 0 0 {name=l301 lab=net23}
C {devices/lab_pin.sym} 690 1670 0 0 {name=l302 lab=_044_}
C {devices/lab_pin.sym} 690 1710 0 0 {name=l303 lab=net80}
C {devices/lab_pin.sym} 850 1650 0 1 {name=l304 lab=_027_}
C {devices/lab_pin.sym} 1210 1590 0 0 {name=l305 lab=net23}
C {devices/lab_pin.sym} 1210 1630 0 0 {name=l306 lab=net25}
C {devices/lab_pin.sym} 1210 1670 0 0 {name=l307 lab=_064_}
C {devices/lab_pin.sym} 1210 1710 0 0 {name=l308 lab=net64}
C {devices/lab_pin.sym} 1370 1650 0 1 {name=l309 lab=_028_}
C {devices/lab_pin.sym} 1730 1590 0 0 {name=l310 lab=net3}
C {devices/lab_pin.sym} 1730 1630 0 0 {name=l311 lab=_043_}
C {devices/lab_pin.sym} 1730 1670 0 0 {name=l312 lab=_044_}
C {devices/lab_pin.sym} 1890 1630 0 1 {name=l313 lab=_046_}
C {devices/lab_pin.sym} 2250 1590 0 0 {name=l314 lab=mask_0_}
C {devices/lab_pin.sym} 2250 1630 0 0 {name=l315 lab=net3}
C {devices/lab_pin.sym} 2250 1670 0 0 {name=l316 lab=net45}
C {devices/lab_pin.sym} 2410 1630 0 1 {name=l317 lab=_048_}
C {devices/lab_pin.sym} 2770 1590 0 0 {name=l318 lab=_039_}
C {devices/lab_pin.sym} 2770 1630 0 0 {name=l319 lab=mask_7_}
C {devices/lab_pin.sym} 2770 1670 0 0 {name=l320 lab=_040_}
C {devices/lab_pin.sym} 2930 1630 0 1 {name=l321 lab=_063_}
C {devices/lab_pin.sym} 3290 1590 0 0 {name=l322 lab=net26}
C {devices/lab_pin.sym} 3290 1630 0 0 {name=l323 lab=mask_2_}
C {devices/lab_pin.sym} 3290 1670 0 0 {name=l324 lab=_051_}
C {devices/lab_pin.sym} 3290 1710 0 0 {name=l325 lab=net6}
C {devices/lab_pin.sym} 3450 1650 0 1 {name=l326 lab=_032_}
C {devices/lab_pin.sym} 3810 1590 0 0 {name=l327 lab=net65}
C {devices/lab_pin.sym} 3810 1630 0 0 {name=l328 lab=net23}
C {devices/lab_pin.sym} 3810 1670 0 0 {name=l329 lab=net25}
C {devices/lab_pin.sym} 3810 1710 0 0 {name=l330 lab=_032_}
C {devices/lab_pin.sym} 3970 1650 0 1 {name=l331 lab=_013_}
C {devices/lab_pin.sym} 4330 1590 0 0 {name=l332 lab=net26}
C {devices/lab_pin.sym} 4330 1630 0 0 {name=l333 lab=mask_3_}
C {devices/lab_pin.sym} 4330 1670 0 0 {name=l334 lab=_053_}
C {devices/lab_pin.sym} 4330 1710 0 0 {name=l335 lab=net7}
C {devices/lab_pin.sym} 4490 1650 0 1 {name=l336 lab=_033_}
C {devices/lab_pin.sym} 4850 1590 0 0 {name=l337 lab=net68}
C {devices/lab_pin.sym} 4850 1630 0 0 {name=l338 lab=net23}
C {devices/lab_pin.sym} 4850 1670 0 0 {name=l339 lab=net25}
C {devices/lab_pin.sym} 4850 1710 0 0 {name=l340 lab=_033_}
C {devices/lab_pin.sym} 5010 1650 0 1 {name=l341 lab=_014_}
C {devices/lab_pin.sym} 5370 1590 0 0 {name=l342 lab=net26}
C {devices/lab_pin.sym} 5370 1630 0 0 {name=l343 lab=mask_4_}
C {devices/lab_pin.sym} 5370 1670 0 0 {name=l344 lab=_055_}
C {devices/lab_pin.sym} 5370 1710 0 0 {name=l345 lab=net8}
C {devices/lab_pin.sym} 5530 1650 0 1 {name=l346 lab=_034_}
C {devices/lab_pin.sym} 5890 1590 0 0 {name=l347 lab=net70}
C {devices/lab_pin.sym} 5890 1630 0 0 {name=l348 lab=net23}
C {devices/lab_pin.sym} 5890 1670 0 0 {name=l349 lab=net25}
C {devices/lab_pin.sym} 5890 1710 0 0 {name=l350 lab=_034_}
C {devices/lab_pin.sym} 6050 1650 0 1 {name=l351 lab=_015_}
C {devices/lab_pin.sym} 6410 1590 0 0 {name=l352 lab=net26}
C {devices/lab_pin.sym} 6410 1630 0 0 {name=l353 lab=mask_5_}
C {devices/lab_pin.sym} 6410 1670 0 0 {name=l354 lab=_057_}
C {devices/lab_pin.sym} 6410 1710 0 0 {name=l355 lab=net9}
C {devices/lab_pin.sym} 6570 1650 0 1 {name=l356 lab=_035_}
C {devices/lab_pin.sym} 170 1850 0 0 {name=l357 lab=net60}
C {devices/lab_pin.sym} 170 1890 0 0 {name=l358 lab=net23}
C {devices/lab_pin.sym} 170 1930 0 0 {name=l359 lab=_048_}
C {devices/lab_pin.sym} 170 1970 0 0 {name=l360 lab=_035_}
C {devices/lab_pin.sym} 330 1910 0 1 {name=l361 lab=_016_}
C {devices/lab_pin.sym} 690 1850 0 0 {name=l362 lab=net26}
C {devices/lab_pin.sym} 690 1890 0 0 {name=l363 lab=mask_6_}
C {devices/lab_pin.sym} 690 1930 0 0 {name=l364 lab=_059_}
C {devices/lab_pin.sym} 690 1970 0 0 {name=l365 lab=net10}
C {devices/lab_pin.sym} 850 1910 0 1 {name=l366 lab=_036_}
C {devices/lab_pin.sym} 1210 1850 0 0 {name=l367 lab=net76}
C {devices/lab_pin.sym} 1210 1890 0 0 {name=l368 lab=_047_}
C {devices/lab_pin.sym} 1210 1930 0 0 {name=l369 lab=_048_}
C {devices/lab_pin.sym} 1210 1970 0 0 {name=l370 lab=_036_}
C {devices/lab_pin.sym} 1370 1910 0 1 {name=l371 lab=_017_}
C {devices/lab_pin.sym} 1730 1850 0 0 {name=l372 lab=net26}
C {devices/lab_pin.sym} 1730 1890 0 0 {name=l373 lab=mask_7_}
C {devices/lab_pin.sym} 1730 1930 0 0 {name=l374 lab=_061_}
C {devices/lab_pin.sym} 1730 1970 0 0 {name=l375 lab=net11}
C {devices/lab_pin.sym} 1890 1910 0 1 {name=l376 lab=_037_}
C {devices/lab_pin.sym} 2250 1850 0 0 {name=l377 lab=net74}
C {devices/lab_pin.sym} 2250 1890 0 0 {name=l378 lab=_047_}
C {devices/lab_pin.sym} 2250 1930 0 0 {name=l379 lab=_048_}
C {devices/lab_pin.sym} 2250 1970 0 0 {name=l380 lab=_037_}
C {devices/lab_pin.sym} 2410 1910 0 1 {name=l381 lab=_018_}
C {devices/lab_pin.sym} 2770 1850 0 0 {name=l382 lab=net81}
C {devices/lab_pin.sym} 2770 1890 0 0 {name=l383 lab=net23}
C {devices/lab_pin.sym} 2770 1930 0 0 {name=l384 lab=net25}
C {devices/lab_pin.sym} 2770 1970 0 0 {name=l385 lab=_031_}
C {devices/lab_pin.sym} 2930 1910 0 1 {name=l386 lab=_020_}
C {devices/lab_pin.sym} 3290 1850 0 0 {name=l387 lab=net65}
C {devices/lab_pin.sym} 3290 1890 0 0 {name=l388 lab=_000_}
C {devices/lab_pin.sym} 3290 1930 0 0 {name=l389 lab=_051_}
C {devices/lab_pin.sym} 3290 1970 0 0 {name=l390 lab=_052_}
C {devices/lab_pin.sym} 3450 1910 0 1 {name=l391 lab=_003_}
C {devices/lab_pin.sym} 3810 1850 0 0 {name=l392 lab=net68}
C {devices/lab_pin.sym} 3810 1890 0 0 {name=l393 lab=_000_}
C {devices/lab_pin.sym} 3810 1930 0 0 {name=l394 lab=_053_}
C {devices/lab_pin.sym} 3810 1970 0 0 {name=l395 lab=_054_}
C {devices/lab_pin.sym} 3970 1910 0 1 {name=l396 lab=_004_}
C {devices/lab_pin.sym} 4330 1850 0 0 {name=l397 lab=net70}
C {devices/lab_pin.sym} 4330 1890 0 0 {name=l398 lab=_000_}
C {devices/lab_pin.sym} 4330 1930 0 0 {name=l399 lab=_055_}
C {devices/lab_pin.sym} 4330 1970 0 0 {name=l400 lab=_056_}
C {devices/lab_pin.sym} 4490 1910 0 1 {name=l401 lab=_005_}
C {devices/lab_pin.sym} 4850 1850 0 0 {name=l402 lab=net60}
C {devices/lab_pin.sym} 4850 1890 0 0 {name=l403 lab=_000_}
C {devices/lab_pin.sym} 4850 1930 0 0 {name=l404 lab=_057_}
C {devices/lab_pin.sym} 4850 1970 0 0 {name=l405 lab=_058_}
C {devices/lab_pin.sym} 5010 1910 0 1 {name=l406 lab=_006_}
C {devices/lab_pin.sym} 5370 1850 0 0 {name=l407 lab=net76}
C {devices/lab_pin.sym} 5370 1890 0 0 {name=l408 lab=_000_}
C {devices/lab_pin.sym} 5370 1930 0 0 {name=l409 lab=_059_}
C {devices/lab_pin.sym} 5370 1970 0 0 {name=l410 lab=_060_}
C {devices/lab_pin.sym} 5530 1910 0 1 {name=l411 lab=_007_}
C {devices/lab_pin.sym} 5890 1850 0 0 {name=l412 lab=net74}
C {devices/lab_pin.sym} 5890 1890 0 0 {name=l413 lab=_000_}
C {devices/lab_pin.sym} 5890 1930 0 0 {name=l414 lab=_061_}
C {devices/lab_pin.sym} 5890 1970 0 0 {name=l415 lab=_062_}
C {devices/lab_pin.sym} 6050 1910 0 1 {name=l416 lab=_008_}
C {devices/lab_pin.sym} 6410 1850 0 0 {name=l417 lab=net25}
C {devices/lab_pin.sym} 6410 1890 0 0 {name=l418 lab=_029_}
C {devices/lab_pin.sym} 6410 1930 0 0 {name=l419 lab=_030_}
C {devices/lab_pin.sym} 6410 1970 0 0 {name=l420 lab=net23}
C {devices/lab_pin.sym} 6410 2010 0 0 {name=l421 lab=net54}
C {devices/lab_pin.sym} 6570 1930 0 1 {name=l422 lab=_012_}
C {devices/lab_pin.sym} 170 2110 0 0 {name=l423 lab=net26}
C {devices/lab_pin.sym} 170 2150 0 0 {name=l424 lab=mask_2_}
C {devices/lab_pin.sym} 170 2190 0 0 {name=l425 lab=net45}
C {devices/lab_pin.sym} 170 2230 0 0 {name=l426 lab=_046_}
C {devices/lab_pin.sym} 170 2270 0 0 {name=l427 lab=net58}
C {devices/lab_pin.sym} 330 2190 0 1 {name=l428 lab=_021_}
C {devices/lab_pin.sym} 690 2110 0 0 {name=l429 lab=net26}
C {devices/lab_pin.sym} 690 2150 0 0 {name=l430 lab=mask_3_}
C {devices/lab_pin.sym} 690 2190 0 0 {name=l431 lab=net45}
C {devices/lab_pin.sym} 690 2230 0 0 {name=l432 lab=_046_}
C {devices/lab_pin.sym} 690 2270 0 0 {name=l433 lab=net66}
C {devices/lab_pin.sym} 850 2190 0 1 {name=l434 lab=_022_}
C {devices/lab_pin.sym} 1210 2110 0 0 {name=l435 lab=net26}
C {devices/lab_pin.sym} 1210 2150 0 0 {name=l436 lab=mask_4_}
C {devices/lab_pin.sym} 1210 2190 0 0 {name=l437 lab=net45}
C {devices/lab_pin.sym} 1210 2230 0 0 {name=l438 lab=_046_}
C {devices/lab_pin.sym} 1210 2270 0 0 {name=l439 lab=net71}
C {devices/lab_pin.sym} 1370 2190 0 1 {name=l440 lab=_023_}
C {devices/lab_pin.sym} 1730 2110 0 0 {name=l441 lab=_038_}
C {devices/lab_pin.sym} 1730 2150 0 0 {name=l442 lab=net62}
C {devices/lab_pin.sym} 1730 2190 0 0 {name=l443 lab=net45}
C {devices/lab_pin.sym} 1730 2230 0 0 {name=l444 lab=_046_}
C {devices/lab_pin.sym} 1730 2270 0 0 {name=l445 lab=net73}
C {devices/lab_pin.sym} 1890 2190 0 1 {name=l446 lab=_024_}
C {devices/lab_pin.sym} 2250 2110 0 0 {name=l447 lab=_038_}
C {devices/lab_pin.sym} 2250 2150 0 0 {name=l448 lab=mask_6_}
C {devices/lab_pin.sym} 2250 2190 0 0 {name=l449 lab=net56}
C {devices/lab_pin.sym} 2250 2230 0 0 {name=l450 lab=_046_}
C {devices/lab_pin.sym} 2250 2270 0 0 {name=l451 lab=net62}
C {devices/lab_pin.sym} 2410 2190 0 1 {name=l452 lab=_025_}
C {devices/lab_pin.sym} 2770 2110 0 0 {name=l453 lab=_038_}
C {devices/lab_pin.sym} 2770 2150 0 0 {name=l454 lab=net56}
C {devices/lab_pin.sym} 2770 2190 0 0 {name=l455 lab=mask_7_}
C {devices/lab_pin.sym} 2770 2230 0 0 {name=l456 lab=_046_}
C {devices/lab_pin.sym} 2770 2270 0 0 {name=l457 lab=mask_6_}
C {devices/lab_pin.sym} 2930 2190 0 1 {name=l458 lab=_026_}
C {devices/lab_pin.sym} 3290 2110 0 0 {name=l459 lab=net5}
C {devices/lab_pin.sym} 3290 2150 0 0 {name=l460 lab=net1}
C {devices/lab_pin.sym} 3410 2130 0 1 {name=l461 lab=_050_}
C {devices/lab_pin.sym} 3810 2110 0 0 {name=l462 lab=net15}
C {devices/lab_pin.sym} 3810 2150 0 0 {name=l463 lab=_041_}
C {devices/lab_pin.sym} 3930 2130 0 1 {name=l464 lab=_052_}
C {devices/lab_pin.sym} 4330 2110 0 0 {name=l465 lab=net75}
C {devices/lab_pin.sym} 4330 2150 0 0 {name=l466 lab=_041_}
C {devices/lab_pin.sym} 4450 2130 0 1 {name=l467 lab=_054_}
C {devices/lab_pin.sym} 4850 2110 0 0 {name=l468 lab=net78}
C {devices/lab_pin.sym} 4850 2150 0 0 {name=l469 lab=_041_}
C {devices/lab_pin.sym} 4970 2130 0 1 {name=l470 lab=_056_}
C {devices/lab_pin.sym} 5370 2110 0 0 {name=l471 lab=net18}
C {devices/lab_pin.sym} 5370 2150 0 0 {name=l472 lab=_041_}
C {devices/lab_pin.sym} 5490 2130 0 1 {name=l473 lab=_058_}
C {devices/lab_pin.sym} 5890 2110 0 0 {name=l474 lab=net19}
C {devices/lab_pin.sym} 5890 2150 0 0 {name=l475 lab=_041_}
C {devices/lab_pin.sym} 6010 2130 0 1 {name=l476 lab=_060_}
C {devices/lab_pin.sym} 6410 2110 0 0 {name=l477 lab=net79}
C {devices/lab_pin.sym} 6410 2150 0 0 {name=l478 lab=_041_}
C {devices/lab_pin.sym} 6530 2130 0 1 {name=l479 lab=_062_}
C {devices/lab_pin.sym} 170 2370 0 0 {name=l480 lab=net45}
C {devices/lab_pin.sym} 170 2410 0 0 {name=l481 lab=state_0_}
C {devices/lab_pin.sym} 290 2390 0 1 {name=l482 lab=_042_}
C {devices/lab_pin.sym} 690 2380 0 0 {name=l483 lab=mask_0_}
C {devices/lab_pin.sym} 770 2380 0 1 {name=l484 lab=_038_}
C {devices/lab_pin.sym} 1210 2380 0 0 {name=l485 lab=net1}
C {devices/lab_pin.sym} 1290 2380 0 1 {name=l486 lab=_039_}
C {devices/lab_pin.sym} 1730 2380 0 0 {name=l487 lab=net12}
C {devices/lab_pin.sym} 1810 2380 0 1 {name=l488 lab=_040_}
C {devices/lab_pin.sym} 2250 2380 0 0 {name=l489 lab=_041_}
C {devices/lab_pin.sym} 2330 2380 0 1 {name=l490 lab=_000_}
C {devices/lab_pin.sym} 2770 2380 0 0 {name=l491 lab=net25}
C {devices/lab_pin.sym} 2850 2380 0 1 {name=l492 lab=_049_}
C {devices/lab_pin.sym} 3290 2370 0 0 {name=l493 lab=_050_}
C {devices/lab_pin.sym} 3290 2410 0 0 {name=l494 lab=net53}
C {devices/lab_pin.sym} 3290 2450 1 0 {name=l495 lab=_041_}
C {devices/lab_pin.sym} 3370 2390 0 1 {name=l496 lab=_002_}
C {devices/lab_pin.sym} 3810 2370 0 0 {name=l497 lab=net52}
C {devices/lab_pin.sym} 3810 2410 0 0 {name=l498 lab=_063_}
C {devices/lab_pin.sym} 3810 2450 1 0 {name=l499 lab=_000_}
C {devices/lab_pin.sym} 3890 2390 0 1 {name=l500 lab=_009_}
C {devices/lab_pin.sym} 4330 2370 0 0 {name=l501 lab=mask_0_}
C {devices/lab_pin.sym} 4330 2410 0 0 {name=l502 lab=net45}
C {devices/lab_pin.sym} 4450 2390 0 1 {name=l503 lab=_041_}
C {devices/lab_pin.sym} 4850 2370 0 0 {name=l504 lab=net55}
C {devices/lab_pin.sym} 4850 2410 0 0 {name=l505 lab=_042_}
C {devices/lab_pin.sym} 4970 2390 0 1 {name=l506 lab=_064_}
C {devices/lab_pin.sym} 5370 2370 0 0 {name=l507 lab=_044_}
C {devices/lab_pin.sym} 5370 2410 0 0 {name=l508 lab=_064_}
C {devices/lab_pin.sym} 5490 2390 0 1 {name=l509 lab=_011_}
C {devices/lab_pin.sym} 5890 2370 0 0 {name=l510 lab=net45}
C {devices/lab_pin.sym} 5890 2410 0 0 {name=l511 lab=state_0_}
C {devices/lab_pin.sym} 6010 2390 0 1 {name=l512 lab=_043_}
C {devices/lab_pin.sym} 6410 2370 0 0 {name=l513 lab=mask_0_}
C {devices/lab_pin.sym} 6410 2410 0 0 {name=l514 lab=net45}
C {devices/lab_pin.sym} 6530 2390 0 1 {name=l515 lab=_044_}
C {devices/lab_pin.sym} 170 2630 0 0 {name=l516 lab=net1}
C {devices/lab_pin.sym} 170 2670 0 0 {name=l517 lab=mask_1_}
C {devices/lab_pin.sym} 290 2650 0 1 {name=l518 lab=_051_}
C {devices/lab_pin.sym} 690 2630 0 0 {name=l519 lab=net1}
C {devices/lab_pin.sym} 690 2670 0 0 {name=l520 lab=mask_2_}
C {devices/lab_pin.sym} 810 2650 0 1 {name=l521 lab=_053_}
C {devices/lab_pin.sym} 1210 2630 0 0 {name=l522 lab=net1}
C {devices/lab_pin.sym} 1210 2670 0 0 {name=l523 lab=mask_3_}
C {devices/lab_pin.sym} 1330 2650 0 1 {name=l524 lab=_055_}
C {devices/lab_pin.sym} 1730 2630 0 0 {name=l525 lab=net1}
C {devices/lab_pin.sym} 1730 2670 0 0 {name=l526 lab=mask_4_}
C {devices/lab_pin.sym} 1850 2650 0 1 {name=l527 lab=_057_}
C {devices/lab_pin.sym} 2250 2630 0 0 {name=l528 lab=net1}
C {devices/lab_pin.sym} 2250 2670 0 0 {name=l529 lab=mask_5_}
C {devices/lab_pin.sym} 2370 2650 0 1 {name=l530 lab=_059_}
C {devices/lab_pin.sym} 2770 2630 0 0 {name=l531 lab=net1}
C {devices/lab_pin.sym} 2770 2670 0 0 {name=l532 lab=mask_6_}
C {devices/lab_pin.sym} 2890 2650 0 1 {name=l533 lab=_061_}
C {devices/lab_pin.sym} 3290 2630 0 0 {name=l534 lab=_040_}
C {devices/lab_pin.sym} 3290 2670 0 0 {name=l535 lab=_047_}
C {devices/lab_pin.sym} 3290 2710 0 0 {name=l536 lab=_049_}
C {devices/lab_pin.sym} 3290 2750 0 0 {name=l537 lab=_063_}
C {devices/lab_pin.sym} 3450 2690 0 1 {name=l538 lab=_019_}
C {devices/lab_pin.sym} 3810 2630 0 0 {name=l539 lab=net3}
C {devices/lab_pin.sym} 3810 2670 0 0 {name=l540 lab=net4}
C {devices/lab_pin.sym} 3810 2710 0 0 {name=l541 lab=_043_}
C {devices/lab_pin.sym} 3970 2670 0 1 {name=l542 lab=_047_}
C {devices/lab_pin.sym} 4330 2630 0 0 {name=l543 lab=net55}
C {devices/lab_pin.sym} 4330 2670 0 0 {name=l544 lab=_042_}
C {devices/lab_pin.sym} 4330 2710 0 0 {name=l545 lab=net23}
C {devices/lab_pin.sym} 4330 2750 0 0 {name=l546 lab=net25}
C {devices/lab_pin.sym} 4490 2690 0 1 {name=l547 lab=_001_}
C {devices/lab_pin.sym} 4850 2630 0 0 {name=l548 lab=net3}
C {devices/lab_pin.sym} 4850 2670 0 0 {name=l549 lab=net4}
C {devices/lab_pin.sym} 4850 2710 0 0 {name=l550 lab=_043_}
C {devices/lab_pin.sym} 4850 2750 0 0 {name=l551 lab=scnt}
C {devices/lab_pin.sym} 4850 2790 0 0 {name=l552 lab=_044_}
C {devices/lab_pin.sym} 5010 2710 0 1 {name=l553 lab=_045_}
C {devices/lab_pin.sym} 5370 2630 0 0 {name=l554 lab=state_0_}
C {devices/lab_pin.sym} 5370 2670 0 0 {name=l555 lab=net45}
C {devices/lab_pin.sym} 5490 2650 0 1 {name=l556 lab=net4}
C {devices/lab_pin.sym} 5890 2630 0 0 {name=l557 lab=net26}
C {devices/lab_pin.sym} 5890 2670 0 0 {name=l558 lab=_050_}
C {devices/lab_pin.sym} 6010 2650 0 1 {name=l559 lab=_029_}
C {devices/lab_pin.sym} 6410 2630 0 0 {name=l560 lab=net5}
C {devices/lab_pin.sym} 6410 2670 0 0 {name=l561 lab=mask_1_}
C {devices/lab_pin.sym} 6530 2650 0 1 {name=l562 lab=_030_}
C {devices/lab_pin.sym} 170 2890 0 0 {name=l563 lab=mask_0_}
C {devices/lab_pin.sym} 170 2930 0 0 {name=l564 lab=net58}
C {devices/lab_pin.sym} 290 2910 0 1 {name=l565 lab=_031_}
