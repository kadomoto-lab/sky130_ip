v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_crc: gate-level schematic of its hardened layout (LibreLane final netlist, 315 logical cells; 184 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -360 -200 0 0 0.6 0.6 {}
T {sequential (32)} 0 -60 0 0 0.5 0.5 {}
T {buffers and clock tree (105)} 0 380 0 0 0.5 0.5 {}
T {logic (178)} 0 1380 0 0 0.5 0.5 {}
C {devices/ipin.sym} -360 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -360 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -360 80 0 0 {name=p3 lab=init}
C {devices/ipin.sym} -360 120 0 0 {name=p4 lab=din_valid}
C {devices/ipin.sym} -360 160 0 0 {name=p5 lab=din[7]}
C {devices/ipin.sym} -360 200 0 0 {name=p6 lab=din[6]}
C {devices/ipin.sym} -360 240 0 0 {name=p7 lab=din[5]}
C {devices/ipin.sym} -360 280 0 0 {name=p8 lab=din[4]}
C {devices/ipin.sym} -360 320 0 0 {name=p9 lab=din[3]}
C {devices/ipin.sym} -360 360 0 0 {name=p10 lab=din[2]}
C {devices/ipin.sym} -360 400 0 0 {name=p11 lab=din[1]}
C {devices/ipin.sym} -360 440 0 0 {name=p12 lab=din[0]}
C {devices/opin.sym} 8480 0 0 0 {name=p13 lab=crc[31]}
C {devices/opin.sym} 8480 40 0 0 {name=p14 lab=crc[30]}
C {devices/opin.sym} 8480 80 0 0 {name=p15 lab=crc[29]}
C {devices/opin.sym} 8480 120 0 0 {name=p16 lab=crc[28]}
C {devices/opin.sym} 8480 160 0 0 {name=p17 lab=crc[27]}
C {devices/opin.sym} 8480 200 0 0 {name=p18 lab=crc[26]}
C {devices/opin.sym} 8480 240 0 0 {name=p19 lab=crc[25]}
C {devices/opin.sym} 8480 280 0 0 {name=p20 lab=crc[24]}
C {devices/opin.sym} 8480 320 0 0 {name=p21 lab=crc[23]}
C {devices/opin.sym} 8480 360 0 0 {name=p22 lab=crc[22]}
C {devices/opin.sym} 8480 400 0 0 {name=p23 lab=crc[21]}
C {devices/opin.sym} 8480 440 0 0 {name=p24 lab=crc[20]}
C {devices/opin.sym} 8480 480 0 0 {name=p25 lab=crc[19]}
C {devices/opin.sym} 8480 520 0 0 {name=p26 lab=crc[18]}
C {devices/opin.sym} 8480 560 0 0 {name=p27 lab=crc[17]}
C {devices/opin.sym} 8480 600 0 0 {name=p28 lab=crc[16]}
C {devices/opin.sym} 8480 640 0 0 {name=p29 lab=crc[15]}
C {devices/opin.sym} 8480 680 0 0 {name=p30 lab=crc[14]}
C {devices/opin.sym} 8480 720 0 0 {name=p31 lab=crc[13]}
C {devices/opin.sym} 8480 760 0 0 {name=p32 lab=crc[12]}
C {devices/opin.sym} 8480 800 0 0 {name=p33 lab=crc[11]}
C {devices/opin.sym} 8480 840 0 0 {name=p34 lab=crc[10]}
C {devices/opin.sym} 8480 880 0 0 {name=p35 lab=crc[9]}
C {devices/opin.sym} 8480 920 0 0 {name=p36 lab=crc[8]}
C {devices/opin.sym} 8480 960 0 0 {name=p37 lab=crc[7]}
C {devices/opin.sym} 8480 1000 0 0 {name=p38 lab=crc[6]}
C {devices/opin.sym} 8480 1040 0 0 {name=p39 lab=crc[5]}
C {devices/opin.sym} 8480 1080 0 0 {name=p40 lab=crc[4]}
C {devices/opin.sym} 8480 1120 0 0 {name=p41 lab=crc[3]}
C {devices/opin.sym} 8480 1160 0 0 {name=p42 lab=crc[2]}
C {devices/opin.sym} 8480 1200 0 0 {name=p43 lab=crc[1]}
C {devices/opin.sym} 8480 1240 0 0 {name=p44 lab=crc[0]}
C {devices/iopin.sym} 8480 1280 0 0 {name=p45 lab=VPWR}
C {devices/iopin.sym} 8480 1320 0 0 {name=p46 lab=VGND}
C {sky130_stdcells/dfstp_2.sym} 260 30 0 0 {name=x_324_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 780 30 0 0 {name=x_325_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 1300 30 0 0 {name=x_326_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 1820 30 0 0 {name=x_327_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 2340 30 0 0 {name=x_328_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 2860 30 0 0 {name=x_329_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 3380 30 0 0 {name=x_330_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 3900 30 0 0 {name=x_331_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 4420 30 0 0 {name=x_332_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 4940 30 0 0 {name=x_333_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 5460 30 0 0 {name=x_334_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 5980 30 0 0 {name=x_335_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 6500 30 0 0 {name=x_336_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 7020 30 0 0 {name=x_337_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 7540 30 0 0 {name=x_338_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 8060 30 0 0 {name=x_339_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 260 170 0 0 {name=x_340_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 780 170 0 0 {name=x_341_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 1300 170 0 0 {name=x_342_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 1820 170 0 0 {name=x_343_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 2340 170 0 0 {name=x_344_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 2860 170 0 0 {name=x_345_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 3380 170 0 0 {name=x_346_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 3900 170 0 0 {name=x_347_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 4420 170 0 0 {name=x_348_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 4940 170 0 0 {name=x_349_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 5460 170 0 0 {name=x_350_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 5980 170 0 0 {name=x_351_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 6500 170 0 0 {name=x_352_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 7020 170 0 0 {name=x_353_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 7540 170 0 0 {name=x_354_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 8060 170 0 0 {name=x_355_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 210 460 0 0 {name=xload_slew69 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 730 460 0 0 {name=xload_slew70 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1250 460 0 0 {name=xload_slew72 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1770 460 0 0 {name=xload_slew86 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 2290 460 0 0 {name=xmax_cap45 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 2810 460 0 0 {name=xmax_cap47 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 3330 460 0 0 {name=xmax_cap49 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 3850 460 0 0 {name=xmax_cap50 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 4370 460 0 0 {name=xmax_cap51 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 4890 460 0 0 {name=xmax_cap54 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 5410 460 0 0 {name=xmax_cap55 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 5930 460 0 0 {name=xmax_cap57 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 6450 460 0 0 {name=xmax_cap58 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 6970 460 0 0 {name=xmax_cap60 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 7490 460 0 0 {name=xmax_cap62 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 8010 460 0 0 {name=xmax_cap65 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 210 580 0 0 {name=xmax_cap73 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 730 580 0 0 {name=xmax_cap79 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1250 580 0 0 {name=xmax_cap80 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1770 580 0 0 {name=xmax_cap81 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 2290 580 0 0 {name=xload_slew71 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 2810 580 0 0 {name=xmax_cap64 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3330 580 0 0 {name=xfanout74 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3850 580 0 0 {name=xfanout76 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4370 580 0 0 {name=xfanout82 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4890 580 0 0 {name=xfanout84 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5410 580 0 0 {name=xinput10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5930 580 0 0 {name=xload_slew68 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6450 580 0 0 {name=xload_slew89 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6970 580 0 0 {name=xload_slew90 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7490 580 0 0 {name=xload_slew92 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8010 580 0 0 {name=xmax_cap44 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 210 700 0 0 {name=xmax_cap48 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 730 700 0 0 {name=xmax_cap52 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1250 700 0 0 {name=xmax_cap53 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1770 700 0 0 {name=xmax_cap56 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2290 700 0 0 {name=xmax_cap59 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2810 700 0 0 {name=xmax_cap63 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3330 700 0 0 {name=xoutput12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3850 700 0 0 {name=xoutput13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4370 700 0 0 {name=xoutput14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4890 700 0 0 {name=xoutput15 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5410 700 0 0 {name=xoutput16 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5930 700 0 0 {name=xoutput17 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6450 700 0 0 {name=xoutput18 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6970 700 0 0 {name=xoutput19 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7490 700 0 0 {name=xoutput20 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8010 700 0 0 {name=xoutput21 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 210 820 0 0 {name=xoutput22 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 730 820 0 0 {name=xoutput23 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1250 820 0 0 {name=xoutput24 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1770 820 0 0 {name=xoutput25 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2290 820 0 0 {name=xoutput26 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2810 820 0 0 {name=xoutput27 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3330 820 0 0 {name=xoutput28 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3850 820 0 0 {name=xoutput29 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4370 820 0 0 {name=xoutput30 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4890 820 0 0 {name=xoutput31 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5410 820 0 0 {name=xoutput32 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5930 820 0 0 {name=xoutput33 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6450 820 0 0 {name=xoutput34 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6970 820 0 0 {name=xoutput35 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7490 820 0 0 {name=xoutput36 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8010 820 0 0 {name=xoutput37 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 210 940 0 0 {name=xoutput38 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 730 940 0 0 {name=xoutput39 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1250 940 0 0 {name=xoutput40 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1770 940 0 0 {name=xoutput41 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2290 940 0 0 {name=xoutput42 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2810 940 0 0 {name=xoutput43 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3330 940 0 0 {name=xwire46 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3850 940 0 0 {name=xwire66 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4370 940 0 0 {name=xwire61 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4890 940 0 0 {name=xwire77 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5410 940 0 0 {name=xwire78 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 5930 940 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 6450 940 0 0 {name=xclkbuf_2_0__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 6970 940 0 0 {name=xclkbuf_2_1__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 7490 940 0 0 {name=xclkbuf_2_2__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 8010 940 0 0 {name=xclkbuf_2_3__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 1060 0 0 {name=xfanout67 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 1060 0 0 {name=xfanout75 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 1060 0 0 {name=xfanout83 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 1060 0 0 {name=xfanout85 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 1060 0 0 {name=xfanout87 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 1060 0 0 {name=xfanout88 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 1060 0 0 {name=xfanout91 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1060 0 0 {name=xhold93 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1060 0 0 {name=xhold94 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 1060 0 0 {name=xhold95 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 1060 0 0 {name=xhold96 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 1060 0 0 {name=xhold97 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 1060 0 0 {name=xhold98 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 1060 0 0 {name=xhold99 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 1060 0 0 {name=xhold100 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8010 1060 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 1180 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 1180 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 1180 0 0 {name=xinput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 1180 0 0 {name=xinput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 1180 0 0 {name=xinput6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 1180 0 0 {name=xinput7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 1180 0 0 {name=xinput8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1180 0 0 {name=xinput9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1180 0 0 {name=xinput11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 250 1490 0 0 {name=x_214_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 770 1490 0 0 {name=x_221_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 1290 1490 0 0 {name=x_227_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 1810 1490 0 0 {name=x_233_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 2330 1490 0 0 {name=x_238_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 2850 1490 0 0 {name=x_243_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 3370 1490 0 0 {name=x_248_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 3890 1490 0 0 {name=x_253_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 4410 1490 0 0 {name=x_257_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 4930 1490 0 0 {name=x_261_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 5450 1490 0 0 {name=x_266_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 5970 1490 0 0 {name=x_272_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 6490 1490 0 0 {name=x_276_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 7010 1490 0 0 {name=x_280_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 7530 1490 0 0 {name=x_283_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 8050 1490 0 0 {name=x_293_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 250 1750 0 0 {name=x_296_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 770 1750 0 0 {name=x_299_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 1290 1750 0 0 {name=x_303_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 1810 1750 0 0 {name=x_306_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 2330 1750 0 0 {name=x_310_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 2850 1750 0 0 {name=x_315_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 3370 1750 0 0 {name=x_319_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 3890 1770 0 0 {name=x_184_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 4410 1770 0 0 {name=x_205_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 4930 1770 0 0 {name=x_222_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 5450 1770 0 0 {name=x_239_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 5970 1770 0 0 {name=x_267_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 6490 1770 0 0 {name=x_304_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 6990 1730 0 0 {name=x_285_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 7510 1730 0 0 {name=x_288_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 8030 1730 0 0 {name=x_321_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 210 1980 0 0 {name=x_146_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 730 1980 0 0 {name=x_147_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1250 1980 0 0 {name=x_148_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1770 1980 0 0 {name=x_149_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2290 1980 0 0 {name=x_150_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2810 1980 0 0 {name=x_151_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3330 1980 0 0 {name=x_152_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3850 1980 0 0 {name=x_153_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4370 1980 0 0 {name=x_154_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4890 1980 0 0 {name=x_155_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5410 1980 0 0 {name=x_156_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5930 1980 0 0 {name=x_157_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6450 1980 0 0 {name=x_158_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6970 1980 0 0 {name=x_159_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7490 1980 0 0 {name=x_160_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8010 1980 0 0 {name=x_161_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 210 2240 0 0 {name=x_162_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 730 2240 0 0 {name=x_163_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1250 2240 0 0 {name=x_164_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1770 2240 0 0 {name=x_165_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2290 2240 0 0 {name=x_166_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2810 2240 0 0 {name=x_167_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3330 2240 0 0 {name=x_168_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3850 2240 0 0 {name=x_169_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4370 2240 0 0 {name=x_170_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4890 2240 0 0 {name=x_171_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5410 2240 0 0 {name=x_172_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5930 2240 0 0 {name=x_173_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6450 2240 0 0 {name=x_174_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6970 2240 0 0 {name=x_175_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7490 2240 0 0 {name=x_176_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8010 2240 0 0 {name=x_177_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 210 2500 0 0 {name=x_178_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 730 2500 0 0 {name=x_183_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1250 2500 0 0 {name=x_204_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1770 2510 0 0 {name=x_203_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 2310 2510 0 0 {name=x_182_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2830 2510 0 0 {name=x_213_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3350 2510 0 0 {name=x_220_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3870 2510 0 0 {name=x_226_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4390 2510 0 0 {name=x_232_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4910 2510 0 0 {name=x_237_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 5430 2510 0 0 {name=x_242_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 5950 2510 0 0 {name=x_247_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 6470 2510 0 0 {name=x_252_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 6990 2510 0 0 {name=x_256_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 7510 2510 0 0 {name=x_260_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 8030 2510 0 0 {name=x_265_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 230 2770 0 0 {name=x_271_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 750 2770 0 0 {name=x_275_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1270 2770 0 0 {name=x_279_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1790 2770 0 0 {name=x_282_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2310 2770 0 0 {name=x_286_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2830 2770 0 0 {name=x_289_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3350 2770 0 0 {name=x_292_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3870 2770 0 0 {name=x_295_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4390 2770 0 0 {name=x_298_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4910 2770 0 0 {name=x_302_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 5430 2770 0 0 {name=x_305_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 5950 2770 0 0 {name=x_309_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 6470 2770 0 0 {name=x_314_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 6990 2770 0 0 {name=x_318_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 7510 2770 0 0 {name=x_322_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 8050 2810 0 0 {name=x_191_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 250 3070 0 0 {name=x_194_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 770 3070 0 0 {name=x_198_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 1290 3070 0 0 {name=x_210_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 1810 3070 0 0 {name=x_215_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 2330 3070 0 0 {name=x_228_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 2850 3070 0 0 {name=x_234_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 3370 3070 0 0 {name=x_244_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 3890 3070 0 0 {name=x_249_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 4410 3070 0 0 {name=x_254_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 4930 3070 0 0 {name=x_258_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 5450 3070 0 0 {name=x_262_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 5970 3070 0 0 {name=x_273_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 6490 3070 0 0 {name=x_277_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 7010 3070 0 0 {name=x_281_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 7530 3070 0 0 {name=x_284_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 8050 3070 0 0 {name=x_294_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 250 3330 0 0 {name=x_297_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 770 3330 0 0 {name=x_300_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 1290 3330 0 0 {name=x_307_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 1810 3330 0 0 {name=x_311_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 2330 3330 0 0 {name=x_316_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 2850 3330 0 0 {name=x_320_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o32a_2.sym} 3370 3350 0 0 {name=x_287_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o32a_2.sym} 3890 3350 0 0 {name=x_290_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o32a_2.sym} 4410 3350 0 0 {name=x_323_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4910 3290 0 0 {name=x_185_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5430 3290 0 0 {name=x_190_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5950 3290 0 0 {name=x_202_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 6470 3290 0 0 {name=x_201_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 6990 3290 0 0 {name=x_217_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 7510 3290 0 0 {name=x_219_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 8030 3290 0 0 {name=x_224_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 230 3550 0 0 {name=x_225_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 750 3550 0 0 {name=x_230_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 1270 3550 0 0 {name=x_231_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 1790 3550 0 0 {name=x_235_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 2310 3550 0 0 {name=x_236_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 2830 3550 0 0 {name=x_240_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 3350 3550 0 0 {name=x_241_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 3870 3550 0 0 {name=x_245_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 4390 3550 0 0 {name=x_246_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 4910 3550 0 0 {name=x_250_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 5430 3550 0 0 {name=x_251_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 5950 3550 0 0 {name=x_255_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 6470 3550 0 0 {name=x_259_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 6990 3550 0 0 {name=x_263_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 7510 3550 0 0 {name=x_264_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 8030 3550 0 0 {name=x_268_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 230 3810 0 0 {name=x_269_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 750 3810 0 0 {name=x_270_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 1270 3810 0 0 {name=x_274_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 1790 3810 0 0 {name=x_278_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 2310 3810 0 0 {name=x_291_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 2830 3810 0 0 {name=x_301_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 3350 3810 0 0 {name=x_308_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 3870 3810 0 0 {name=x_312_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 4390 3810 0 0 {name=x_313_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 4910 3810 0 0 {name=x_317_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_4.sym} 5430 3810 0 0 {name=x_180_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_4.sym} 5950 3810 0 0 {name=x_181_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_4.sym} 6470 3810 0 0 {name=x_188_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_4.sym} 6990 3810 0 0 {name=x_189_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_4.sym} 7510 3810 0 0 {name=x_196_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_4.sym} 8030 3810 0 0 {name=x_200_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_4.sym} 230 4070 0 0 {name=x_206_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_4.sym} 750 4070 0 0 {name=x_207_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_1.sym} 1270 4070 0 0 {name=x_187_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 1790 4070 0 0 {name=x_193_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 2310 4070 0 0 {name=x_197_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 2830 4070 0 0 {name=x_208_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 3350 4070 0 0 {name=x_209_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 3870 4070 0 0 {name=x_211_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 4390 4070 0 0 {name=x_212_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 4910 4070 0 0 {name=x_216_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 5430 4070 0 0 {name=x_223_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 5950 4070 0 0 {name=x_229_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_4.sym} 6470 4070 0 0 {name=x_179_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_4.sym} 6990 4070 0 0 {name=x_186_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_4.sym} 7510 4070 0 0 {name=x_192_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_4.sym} 8030 4070 0 0 {name=x_195_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_4.sym} 230 4330 0 0 {name=x_199_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_4.sym} 750 4330 0 0 {name=x_218_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 170 10 0 0 {name=l1 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 170 30 0 0 {name=l2 lab=_000_}
C {devices/lab_pin.sym} 170 50 0 0 {name=l3 lab=net86}
C {devices/lab_pin.sym} 350 10 0 1 {name=l4 lab=rout_31_}
C {devices/lab_pin.sym} 690 10 0 0 {name=l5 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 690 30 0 0 {name=l6 lab=_001_}
C {devices/lab_pin.sym} 690 50 0 0 {name=l7 lab=net89}
C {devices/lab_pin.sym} 870 10 0 1 {name=l8 lab=rout_30_}
C {devices/lab_pin.sym} 1210 10 0 0 {name=l9 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 1210 30 0 0 {name=l10 lab=_002_}
C {devices/lab_pin.sym} 1210 50 0 0 {name=l11 lab=net92}
C {devices/lab_pin.sym} 1390 10 0 1 {name=l12 lab=rout_29_}
C {devices/lab_pin.sym} 1730 10 0 0 {name=l13 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 1730 30 0 0 {name=l14 lab=_003_}
C {devices/lab_pin.sym} 1730 50 0 0 {name=l15 lab=net91}
C {devices/lab_pin.sym} 1910 10 0 1 {name=l16 lab=rout_28_}
C {devices/lab_pin.sym} 2250 10 0 0 {name=l17 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 2250 30 0 0 {name=l18 lab=_004_}
C {devices/lab_pin.sym} 2250 50 0 0 {name=l19 lab=net86}
C {devices/lab_pin.sym} 2430 10 0 1 {name=l20 lab=rout_27_}
C {devices/lab_pin.sym} 2770 10 0 0 {name=l21 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 2770 30 0 0 {name=l22 lab=_005_}
C {devices/lab_pin.sym} 2770 50 0 0 {name=l23 lab=net92}
C {devices/lab_pin.sym} 2950 10 0 1 {name=l24 lab=rout_26_}
C {devices/lab_pin.sym} 3290 10 0 0 {name=l25 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 3290 30 0 0 {name=l26 lab=_006_}
C {devices/lab_pin.sym} 3290 50 0 0 {name=l27 lab=net89}
C {devices/lab_pin.sym} 3470 10 0 1 {name=l28 lab=rout_25_}
C {devices/lab_pin.sym} 3810 10 0 0 {name=l29 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 3810 30 0 0 {name=l30 lab=_007_}
C {devices/lab_pin.sym} 3810 50 0 0 {name=l31 lab=net86}
C {devices/lab_pin.sym} 3990 10 0 1 {name=l32 lab=rout_24_}
C {devices/lab_pin.sym} 4330 10 0 0 {name=l33 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 4330 30 0 0 {name=l34 lab=_008_}
C {devices/lab_pin.sym} 4330 50 0 0 {name=l35 lab=net87}
C {devices/lab_pin.sym} 4510 10 0 1 {name=l36 lab=rout_23_}
C {devices/lab_pin.sym} 4850 10 0 0 {name=l37 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 4850 30 0 0 {name=l38 lab=_009_}
C {devices/lab_pin.sym} 4850 50 0 0 {name=l39 lab=net91}
C {devices/lab_pin.sym} 5030 10 0 1 {name=l40 lab=rout_22_}
C {devices/lab_pin.sym} 5370 10 0 0 {name=l41 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 5370 30 0 0 {name=l42 lab=_010_}
C {devices/lab_pin.sym} 5370 50 0 0 {name=l43 lab=net87}
C {devices/lab_pin.sym} 5550 10 0 1 {name=l44 lab=rout_21_}
C {devices/lab_pin.sym} 5890 10 0 0 {name=l45 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 5890 30 0 0 {name=l46 lab=_011_}
C {devices/lab_pin.sym} 5890 50 0 0 {name=l47 lab=net87}
C {devices/lab_pin.sym} 6070 10 0 1 {name=l48 lab=rout_20_}
C {devices/lab_pin.sym} 6410 10 0 0 {name=l49 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 6410 30 0 0 {name=l50 lab=_012_}
C {devices/lab_pin.sym} 6410 50 0 0 {name=l51 lab=net92}
C {devices/lab_pin.sym} 6590 10 0 1 {name=l52 lab=rout_19_}
C {devices/lab_pin.sym} 6930 10 0 0 {name=l53 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 6930 30 0 0 {name=l54 lab=_013_}
C {devices/lab_pin.sym} 6930 50 0 0 {name=l55 lab=net91}
C {devices/lab_pin.sym} 7110 10 0 1 {name=l56 lab=rout_18_}
C {devices/lab_pin.sym} 7450 10 0 0 {name=l57 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 7450 30 0 0 {name=l58 lab=_014_}
C {devices/lab_pin.sym} 7450 50 0 0 {name=l59 lab=net86}
C {devices/lab_pin.sym} 7630 10 0 1 {name=l60 lab=rout_17_}
C {devices/lab_pin.sym} 7970 10 0 0 {name=l61 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 7970 30 0 0 {name=l62 lab=_015_}
C {devices/lab_pin.sym} 7970 50 0 0 {name=l63 lab=net92}
C {devices/lab_pin.sym} 8150 10 0 1 {name=l64 lab=rout_16_}
C {devices/lab_pin.sym} 170 150 0 0 {name=l65 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 170 170 0 0 {name=l66 lab=_016_}
C {devices/lab_pin.sym} 170 190 0 0 {name=l67 lab=net87}
C {devices/lab_pin.sym} 350 150 0 1 {name=l68 lab=rout_15_}
C {devices/lab_pin.sym} 690 150 0 0 {name=l69 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 690 170 0 0 {name=l70 lab=_017_}
C {devices/lab_pin.sym} 690 190 0 0 {name=l71 lab=net85}
C {devices/lab_pin.sym} 870 150 0 1 {name=l72 lab=rout_14_}
C {devices/lab_pin.sym} 1210 150 0 0 {name=l73 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 1210 170 0 0 {name=l74 lab=_018_}
C {devices/lab_pin.sym} 1210 190 0 0 {name=l75 lab=net89}
C {devices/lab_pin.sym} 1390 150 0 1 {name=l76 lab=rout_13_}
C {devices/lab_pin.sym} 1730 150 0 0 {name=l77 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 1730 170 0 0 {name=l78 lab=_019_}
C {devices/lab_pin.sym} 1730 190 0 0 {name=l79 lab=net88}
C {devices/lab_pin.sym} 1910 150 0 1 {name=l80 lab=rout_12_}
C {devices/lab_pin.sym} 2250 150 0 0 {name=l81 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 2250 170 0 0 {name=l82 lab=_020_}
C {devices/lab_pin.sym} 2250 190 0 0 {name=l83 lab=net85}
C {devices/lab_pin.sym} 2430 150 0 1 {name=l84 lab=rout_11_}
C {devices/lab_pin.sym} 2770 150 0 0 {name=l85 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 2770 170 0 0 {name=l86 lab=_021_}
C {devices/lab_pin.sym} 2770 190 0 0 {name=l87 lab=net90}
C {devices/lab_pin.sym} 2950 150 0 1 {name=l88 lab=rout_10_}
C {devices/lab_pin.sym} 3290 150 0 0 {name=l89 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 3290 170 0 0 {name=l90 lab=_022_}
C {devices/lab_pin.sym} 3290 190 0 0 {name=l91 lab=net86}
C {devices/lab_pin.sym} 3470 150 0 1 {name=l92 lab=rout_9_}
C {devices/lab_pin.sym} 3810 150 0 0 {name=l93 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 3810 170 0 0 {name=l94 lab=_023_}
C {devices/lab_pin.sym} 3810 190 0 0 {name=l95 lab=net90}
C {devices/lab_pin.sym} 3990 150 0 1 {name=l96 lab=rout_8_}
C {devices/lab_pin.sym} 4330 150 0 0 {name=l97 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 4330 170 0 0 {name=l98 lab=_024_}
C {devices/lab_pin.sym} 4330 190 0 0 {name=l99 lab=net87}
C {devices/lab_pin.sym} 4510 150 0 1 {name=l100 lab=rout_7_}
C {devices/lab_pin.sym} 4850 150 0 0 {name=l101 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 4850 170 0 0 {name=l102 lab=_025_}
C {devices/lab_pin.sym} 4850 190 0 0 {name=l103 lab=net85}
C {devices/lab_pin.sym} 5030 150 0 1 {name=l104 lab=rout_6_}
C {devices/lab_pin.sym} 5370 150 0 0 {name=l105 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 5370 170 0 0 {name=l106 lab=_026_}
C {devices/lab_pin.sym} 5370 190 0 0 {name=l107 lab=net86}
C {devices/lab_pin.sym} 5550 150 0 1 {name=l108 lab=rout_5_}
C {devices/lab_pin.sym} 5890 150 0 0 {name=l109 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 5890 170 0 0 {name=l110 lab=_027_}
C {devices/lab_pin.sym} 5890 190 0 0 {name=l111 lab=net89}
C {devices/lab_pin.sym} 6070 150 0 1 {name=l112 lab=rout_4_}
C {devices/lab_pin.sym} 6410 150 0 0 {name=l113 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 6410 170 0 0 {name=l114 lab=_028_}
C {devices/lab_pin.sym} 6410 190 0 0 {name=l115 lab=net88}
C {devices/lab_pin.sym} 6590 150 0 1 {name=l116 lab=rout_3_}
C {devices/lab_pin.sym} 6930 150 0 0 {name=l117 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 6930 170 0 0 {name=l118 lab=_029_}
C {devices/lab_pin.sym} 6930 190 0 0 {name=l119 lab=net90}
C {devices/lab_pin.sym} 7110 150 0 1 {name=l120 lab=rout_2_}
C {devices/lab_pin.sym} 7450 150 0 0 {name=l121 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 7450 170 0 0 {name=l122 lab=_030_}
C {devices/lab_pin.sym} 7450 190 0 0 {name=l123 lab=net85}
C {devices/lab_pin.sym} 7630 150 0 1 {name=l124 lab=rout_1_}
C {devices/lab_pin.sym} 7970 150 0 0 {name=l125 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 7970 170 0 0 {name=l126 lab=_031_}
C {devices/lab_pin.sym} 7970 190 0 0 {name=l127 lab=net90}
C {devices/lab_pin.sym} 8150 150 0 1 {name=l128 lab=rout_0_}
C {devices/lab_pin.sym} 170 460 0 0 {name=l129 lab=net70}
C {devices/lab_pin.sym} 250 460 0 1 {name=l130 lab=net69}
C {devices/lab_pin.sym} 690 460 0 0 {name=l131 lab=net71}
C {devices/lab_pin.sym} 770 460 0 1 {name=l132 lab=net70}
C {devices/lab_pin.sym} 1210 460 0 0 {name=l133 lab=net67}
C {devices/lab_pin.sym} 1290 460 0 1 {name=l134 lab=net72}
C {devices/lab_pin.sym} 1730 460 0 0 {name=l135 lab=net85}
C {devices/lab_pin.sym} 1810 460 0 1 {name=l136 lab=net86}
C {devices/lab_pin.sym} 2250 460 0 0 {name=l137 lab=_065_}
C {devices/lab_pin.sym} 2330 460 0 1 {name=l138 lab=net45}
C {devices/lab_pin.sym} 2770 460 0 0 {name=l139 lab=_042_}
C {devices/lab_pin.sym} 2850 460 0 1 {name=l140 lab=net47}
C {devices/lab_pin.sym} 3290 460 0 0 {name=l141 lab=net50}
C {devices/lab_pin.sym} 3370 460 0 1 {name=l142 lab=net49}
C {devices/lab_pin.sym} 3810 460 0 0 {name=l143 lab=_056_}
C {devices/lab_pin.sym} 3890 460 0 1 {name=l144 lab=net50}
C {devices/lab_pin.sym} 4330 460 0 0 {name=l145 lab=_050_}
C {devices/lab_pin.sym} 4410 460 0 1 {name=l146 lab=net51}
C {devices/lab_pin.sym} 4850 460 0 0 {name=l147 lab=net55}
C {devices/lab_pin.sym} 4930 460 0 1 {name=l148 lab=net54}
C {devices/lab_pin.sym} 5370 460 0 0 {name=l149 lab=_041_}
C {devices/lab_pin.sym} 5450 460 0 1 {name=l150 lab=net55}
C {devices/lab_pin.sym} 5890 460 0 0 {name=l151 lab=net58}
C {devices/lab_pin.sym} 5970 460 0 1 {name=l152 lab=net57}
C {devices/lab_pin.sym} 6410 460 0 0 {name=l153 lab=_055_}
C {devices/lab_pin.sym} 6490 460 0 1 {name=l154 lab=net58}
C {devices/lab_pin.sym} 6930 460 0 0 {name=l155 lab=_049_}
C {devices/lab_pin.sym} 7010 460 0 1 {name=l156 lab=net60}
C {devices/lab_pin.sym} 7450 460 0 0 {name=l157 lab=_046_}
C {devices/lab_pin.sym} 7530 460 0 1 {name=l158 lab=net62}
C {devices/lab_pin.sym} 7970 460 0 0 {name=l159 lab=_044_}
C {devices/lab_pin.sym} 8050 460 0 1 {name=l160 lab=net65}
C {devices/lab_pin.sym} 170 580 0 0 {name=l161 lab=_039_}
C {devices/lab_pin.sym} 250 580 0 1 {name=l162 lab=net73}
C {devices/lab_pin.sym} 690 580 0 0 {name=l163 lab=net81}
C {devices/lab_pin.sym} 770 580 0 1 {name=l164 lab=net79}
C {devices/lab_pin.sym} 1210 580 0 0 {name=l165 lab=_033_}
C {devices/lab_pin.sym} 1290 580 0 1 {name=l166 lab=net80}
C {devices/lab_pin.sym} 1730 580 0 0 {name=l167 lab=_033_}
C {devices/lab_pin.sym} 1810 580 0 1 {name=l168 lab=net81}
C {devices/lab_pin.sym} 2250 580 0 0 {name=l169 lab=net72}
C {devices/lab_pin.sym} 2330 580 0 1 {name=l170 lab=net71}
C {devices/lab_pin.sym} 2770 580 0 0 {name=l171 lab=_044_}
C {devices/lab_pin.sym} 2850 580 0 1 {name=l172 lab=net64}
C {devices/lab_pin.sym} 3290 580 0 0 {name=l173 lab=_038_}
C {devices/lab_pin.sym} 3370 580 0 1 {name=l174 lab=net74}
C {devices/lab_pin.sym} 3810 580 0 0 {name=l175 lab=_038_}
C {devices/lab_pin.sym} 3890 580 0 1 {name=l176 lab=net76}
C {devices/lab_pin.sym} 4330 580 0 0 {name=l177 lab=_043_}
C {devices/lab_pin.sym} 4410 580 0 1 {name=l178 lab=net82}
C {devices/lab_pin.sym} 4850 580 0 0 {name=l179 lab=_043_}
C {devices/lab_pin.sym} 4930 580 0 1 {name=l180 lab=net84}
C {devices/lab_pin.sym} 5370 580 0 0 {name=l181 lab=init}
C {devices/lab_pin.sym} 5450 580 0 1 {name=l182 lab=net10}
C {devices/lab_pin.sym} 5890 580 0 0 {name=l183 lab=net71}
C {devices/lab_pin.sym} 5970 580 0 1 {name=l184 lab=net68}
C {devices/lab_pin.sym} 6410 580 0 0 {name=l185 lab=net90}
C {devices/lab_pin.sym} 6490 580 0 1 {name=l186 lab=net89}
C {devices/lab_pin.sym} 6930 580 0 0 {name=l187 lab=net88}
C {devices/lab_pin.sym} 7010 580 0 1 {name=l188 lab=net90}
C {devices/lab_pin.sym} 7450 580 0 0 {name=l189 lab=net91}
C {devices/lab_pin.sym} 7530 580 0 1 {name=l190 lab=net92}
C {devices/lab_pin.sym} 7970 580 0 0 {name=l191 lab=_074_}
C {devices/lab_pin.sym} 8050 580 0 1 {name=l192 lab=net44}
C {devices/lab_pin.sym} 170 700 0 0 {name=l193 lab=_063_}
C {devices/lab_pin.sym} 250 700 0 1 {name=l194 lab=net48}
C {devices/lab_pin.sym} 690 700 0 0 {name=l195 lab=_047_}
C {devices/lab_pin.sym} 770 700 0 1 {name=l196 lab=net52}
C {devices/lab_pin.sym} 1210 700 0 0 {name=l197 lab=net54}
C {devices/lab_pin.sym} 1290 700 0 1 {name=l198 lab=net53}
C {devices/lab_pin.sym} 1730 700 0 0 {name=l199 lab=net57}
C {devices/lab_pin.sym} 1810 700 0 1 {name=l200 lab=net56}
C {devices/lab_pin.sym} 2250 700 0 0 {name=l201 lab=net60}
C {devices/lab_pin.sym} 2330 700 0 1 {name=l202 lab=net59}
C {devices/lab_pin.sym} 2770 700 0 0 {name=l203 lab=net64}
C {devices/lab_pin.sym} 2850 700 0 1 {name=l204 lab=net63}
C {devices/lab_pin.sym} 3290 700 0 0 {name=l205 lab=net12}
C {devices/lab_pin.sym} 3370 700 0 1 {name=l206 lab=crc[0]}
C {devices/lab_pin.sym} 3810 700 0 0 {name=l207 lab=net13}
C {devices/lab_pin.sym} 3890 700 0 1 {name=l208 lab=crc[10]}
C {devices/lab_pin.sym} 4330 700 0 0 {name=l209 lab=net14}
C {devices/lab_pin.sym} 4410 700 0 1 {name=l210 lab=crc[11]}
C {devices/lab_pin.sym} 4850 700 0 0 {name=l211 lab=net15}
C {devices/lab_pin.sym} 4930 700 0 1 {name=l212 lab=crc[12]}
C {devices/lab_pin.sym} 5370 700 0 0 {name=l213 lab=net16}
C {devices/lab_pin.sym} 5450 700 0 1 {name=l214 lab=crc[13]}
C {devices/lab_pin.sym} 5890 700 0 0 {name=l215 lab=net17}
C {devices/lab_pin.sym} 5970 700 0 1 {name=l216 lab=crc[14]}
C {devices/lab_pin.sym} 6410 700 0 0 {name=l217 lab=net18}
C {devices/lab_pin.sym} 6490 700 0 1 {name=l218 lab=crc[15]}
C {devices/lab_pin.sym} 6930 700 0 0 {name=l219 lab=net19}
C {devices/lab_pin.sym} 7010 700 0 1 {name=l220 lab=crc[16]}
C {devices/lab_pin.sym} 7450 700 0 0 {name=l221 lab=net20}
C {devices/lab_pin.sym} 7530 700 0 1 {name=l222 lab=crc[17]}
C {devices/lab_pin.sym} 7970 700 0 0 {name=l223 lab=net21}
C {devices/lab_pin.sym} 8050 700 0 1 {name=l224 lab=crc[18]}
C {devices/lab_pin.sym} 170 820 0 0 {name=l225 lab=net22}
C {devices/lab_pin.sym} 250 820 0 1 {name=l226 lab=crc[19]}
C {devices/lab_pin.sym} 690 820 0 0 {name=l227 lab=net23}
C {devices/lab_pin.sym} 770 820 0 1 {name=l228 lab=crc[1]}
C {devices/lab_pin.sym} 1210 820 0 0 {name=l229 lab=net24}
C {devices/lab_pin.sym} 1290 820 0 1 {name=l230 lab=crc[20]}
C {devices/lab_pin.sym} 1730 820 0 0 {name=l231 lab=net25}
C {devices/lab_pin.sym} 1810 820 0 1 {name=l232 lab=crc[21]}
C {devices/lab_pin.sym} 2250 820 0 0 {name=l233 lab=net26}
C {devices/lab_pin.sym} 2330 820 0 1 {name=l234 lab=crc[22]}
C {devices/lab_pin.sym} 2770 820 0 0 {name=l235 lab=net27}
C {devices/lab_pin.sym} 2850 820 0 1 {name=l236 lab=crc[23]}
C {devices/lab_pin.sym} 3290 820 0 0 {name=l237 lab=net28}
C {devices/lab_pin.sym} 3370 820 0 1 {name=l238 lab=crc[24]}
C {devices/lab_pin.sym} 3810 820 0 0 {name=l239 lab=net29}
C {devices/lab_pin.sym} 3890 820 0 1 {name=l240 lab=crc[25]}
C {devices/lab_pin.sym} 4330 820 0 0 {name=l241 lab=net30}
C {devices/lab_pin.sym} 4410 820 0 1 {name=l242 lab=crc[26]}
C {devices/lab_pin.sym} 4850 820 0 0 {name=l243 lab=net31}
C {devices/lab_pin.sym} 4930 820 0 1 {name=l244 lab=crc[27]}
C {devices/lab_pin.sym} 5370 820 0 0 {name=l245 lab=net32}
C {devices/lab_pin.sym} 5450 820 0 1 {name=l246 lab=crc[28]}
C {devices/lab_pin.sym} 5890 820 0 0 {name=l247 lab=net33}
C {devices/lab_pin.sym} 5970 820 0 1 {name=l248 lab=crc[29]}
C {devices/lab_pin.sym} 6410 820 0 0 {name=l249 lab=net34}
C {devices/lab_pin.sym} 6490 820 0 1 {name=l250 lab=crc[2]}
C {devices/lab_pin.sym} 6930 820 0 0 {name=l251 lab=net35}
C {devices/lab_pin.sym} 7010 820 0 1 {name=l252 lab=crc[30]}
C {devices/lab_pin.sym} 7450 820 0 0 {name=l253 lab=net36}
C {devices/lab_pin.sym} 7530 820 0 1 {name=l254 lab=crc[31]}
C {devices/lab_pin.sym} 7970 820 0 0 {name=l255 lab=net37}
C {devices/lab_pin.sym} 8050 820 0 1 {name=l256 lab=crc[3]}
C {devices/lab_pin.sym} 170 940 0 0 {name=l257 lab=net38}
C {devices/lab_pin.sym} 250 940 0 1 {name=l258 lab=crc[4]}
C {devices/lab_pin.sym} 690 940 0 0 {name=l259 lab=net39}
C {devices/lab_pin.sym} 770 940 0 1 {name=l260 lab=crc[5]}
C {devices/lab_pin.sym} 1210 940 0 0 {name=l261 lab=net40}
C {devices/lab_pin.sym} 1290 940 0 1 {name=l262 lab=crc[6]}
C {devices/lab_pin.sym} 1730 940 0 0 {name=l263 lab=net41}
C {devices/lab_pin.sym} 1810 940 0 1 {name=l264 lab=crc[7]}
C {devices/lab_pin.sym} 2250 940 0 0 {name=l265 lab=net42}
C {devices/lab_pin.sym} 2330 940 0 1 {name=l266 lab=crc[8]}
C {devices/lab_pin.sym} 2770 940 0 0 {name=l267 lab=net43}
C {devices/lab_pin.sym} 2850 940 0 1 {name=l268 lab=crc[9]}
C {devices/lab_pin.sym} 3290 940 0 0 {name=l269 lab=_057_}
C {devices/lab_pin.sym} 3370 940 0 1 {name=l270 lab=net46}
C {devices/lab_pin.sym} 3810 940 0 0 {name=l271 lab=_040_}
C {devices/lab_pin.sym} 3890 940 0 1 {name=l272 lab=net66}
C {devices/lab_pin.sym} 4330 940 0 0 {name=l273 lab=net62}
C {devices/lab_pin.sym} 4410 940 0 1 {name=l274 lab=net61}
C {devices/lab_pin.sym} 4850 940 0 0 {name=l275 lab=_034_}
C {devices/lab_pin.sym} 4930 940 0 1 {name=l276 lab=net77}
C {devices/lab_pin.sym} 5370 940 0 0 {name=l277 lab=net79}
C {devices/lab_pin.sym} 5450 940 0 1 {name=l278 lab=net78}
C {devices/lab_pin.sym} 5890 940 0 0 {name=l279 lab=clk}
C {devices/lab_pin.sym} 5970 940 0 1 {name=l280 lab=clknet_0_clk}
C {devices/lab_pin.sym} 6410 940 0 0 {name=l281 lab=clknet_0_clk}
C {devices/lab_pin.sym} 6490 940 0 1 {name=l282 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 6930 940 0 0 {name=l283 lab=clknet_0_clk}
C {devices/lab_pin.sym} 7010 940 0 1 {name=l284 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 7450 940 0 0 {name=l285 lab=clknet_0_clk}
C {devices/lab_pin.sym} 7530 940 0 1 {name=l286 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 7970 940 0 0 {name=l287 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8050 940 0 1 {name=l288 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 170 1060 0 0 {name=l289 lab=_039_}
C {devices/lab_pin.sym} 250 1060 0 1 {name=l290 lab=net67}
C {devices/lab_pin.sym} 690 1060 0 0 {name=l291 lab=net76}
C {devices/lab_pin.sym} 770 1060 0 1 {name=l292 lab=net75}
C {devices/lab_pin.sym} 1210 1060 0 0 {name=l293 lab=net84}
C {devices/lab_pin.sym} 1290 1060 0 1 {name=l294 lab=net83}
C {devices/lab_pin.sym} 1730 1060 0 0 {name=l295 lab=net11}
C {devices/lab_pin.sym} 1810 1060 0 1 {name=l296 lab=net85}
C {devices/lab_pin.sym} 2250 1060 0 0 {name=l297 lab=net11}
C {devices/lab_pin.sym} 2330 1060 0 1 {name=l298 lab=net87}
C {devices/lab_pin.sym} 2770 1060 0 0 {name=l299 lab=net11}
C {devices/lab_pin.sym} 2850 1060 0 1 {name=l300 lab=net88}
C {devices/lab_pin.sym} 3290 1060 0 0 {name=l301 lab=net11}
C {devices/lab_pin.sym} 3370 1060 0 1 {name=l302 lab=net91}
C {devices/lab_pin.sym} 3810 1060 0 0 {name=l303 lab=rout_10_}
C {devices/lab_pin.sym} 3890 1060 0 1 {name=l304 lab=net93}
C {devices/lab_pin.sym} 4330 1060 0 0 {name=l305 lab=rout_30_}
C {devices/lab_pin.sym} 4410 1060 0 1 {name=l306 lab=net94}
C {devices/lab_pin.sym} 4850 1060 0 0 {name=l307 lab=rout_9_}
C {devices/lab_pin.sym} 4930 1060 0 1 {name=l308 lab=net95}
C {devices/lab_pin.sym} 5370 1060 0 0 {name=l309 lab=rout_23_}
C {devices/lab_pin.sym} 5450 1060 0 1 {name=l310 lab=net96}
C {devices/lab_pin.sym} 5890 1060 0 0 {name=l311 lab=rout_19_}
C {devices/lab_pin.sym} 5970 1060 0 1 {name=l312 lab=net97}
C {devices/lab_pin.sym} 6410 1060 0 0 {name=l313 lab=rout_0_}
C {devices/lab_pin.sym} 6490 1060 0 1 {name=l314 lab=net98}
C {devices/lab_pin.sym} 6930 1060 0 0 {name=l315 lab=rout_29_}
C {devices/lab_pin.sym} 7010 1060 0 1 {name=l316 lab=net99}
C {devices/lab_pin.sym} 7450 1060 0 0 {name=l317 lab=rout_13_}
C {devices/lab_pin.sym} 7530 1060 0 1 {name=l318 lab=net100}
C {devices/lab_pin.sym} 7970 1060 0 0 {name=l319 lab=din[0]}
C {devices/lab_pin.sym} 8050 1060 0 1 {name=l320 lab=net1}
C {devices/lab_pin.sym} 170 1180 0 0 {name=l321 lab=din[1]}
C {devices/lab_pin.sym} 250 1180 0 1 {name=l322 lab=net2}
C {devices/lab_pin.sym} 690 1180 0 0 {name=l323 lab=din[2]}
C {devices/lab_pin.sym} 770 1180 0 1 {name=l324 lab=net3}
C {devices/lab_pin.sym} 1210 1180 0 0 {name=l325 lab=din[3]}
C {devices/lab_pin.sym} 1290 1180 0 1 {name=l326 lab=net4}
C {devices/lab_pin.sym} 1730 1180 0 0 {name=l327 lab=din[4]}
C {devices/lab_pin.sym} 1810 1180 0 1 {name=l328 lab=net5}
C {devices/lab_pin.sym} 2250 1180 0 0 {name=l329 lab=din[5]}
C {devices/lab_pin.sym} 2330 1180 0 1 {name=l330 lab=net6}
C {devices/lab_pin.sym} 2770 1180 0 0 {name=l331 lab=din[6]}
C {devices/lab_pin.sym} 2850 1180 0 1 {name=l332 lab=net7}
C {devices/lab_pin.sym} 3290 1180 0 0 {name=l333 lab=din[7]}
C {devices/lab_pin.sym} 3370 1180 0 1 {name=l334 lab=net8}
C {devices/lab_pin.sym} 3810 1180 0 0 {name=l335 lab=din_valid}
C {devices/lab_pin.sym} 3890 1180 0 1 {name=l336 lab=net9}
C {devices/lab_pin.sym} 4330 1180 0 0 {name=l337 lab=rst_n}
C {devices/lab_pin.sym} 4410 1180 0 1 {name=l338 lab=net11}
C {devices/lab_pin.sym} 170 1450 0 0 {name=l339 lab=_059_}
C {devices/lab_pin.sym} 170 1490 0 0 {name=l340 lab=_060_}
C {devices/lab_pin.sym} 170 1530 0 0 {name=l341 lab=net74}
C {devices/lab_pin.sym} 330 1490 0 1 {name=l342 lab=_062_}
C {devices/lab_pin.sym} 690 1450 0 0 {name=l343 lab=_032_}
C {devices/lab_pin.sym} 690 1490 0 0 {name=l344 lab=rout_24_}
C {devices/lab_pin.sym} 690 1530 0 0 {name=l345 lab=net10}
C {devices/lab_pin.sym} 850 1490 0 1 {name=l346 lab=_068_}
C {devices/lab_pin.sym} 1210 1450 0 0 {name=l347 lab=_069_}
C {devices/lab_pin.sym} 1210 1490 0 0 {name=l348 lab=_071_}
C {devices/lab_pin.sym} 1210 1530 0 0 {name=l349 lab=net76}
C {devices/lab_pin.sym} 1370 1490 0 1 {name=l350 lab=_073_}
C {devices/lab_pin.sym} 1730 1450 0 0 {name=l351 lab=net44}
C {devices/lab_pin.sym} 1730 1490 0 0 {name=l352 lab=_076_}
C {devices/lab_pin.sym} 1730 1530 0 0 {name=l353 lab=net75}
C {devices/lab_pin.sym} 1890 1490 0 1 {name=l354 lab=_078_}
C {devices/lab_pin.sym} 2250 1450 0 0 {name=l355 lab=_032_}
C {devices/lab_pin.sym} 2250 1490 0 0 {name=l356 lab=rout_21_}
C {devices/lab_pin.sym} 2250 1530 0 0 {name=l357 lab=net10}
C {devices/lab_pin.sym} 2410 1490 0 1 {name=l358 lab=_082_}
C {devices/lab_pin.sym} 2770 1450 0 0 {name=l359 lab=_069_}
C {devices/lab_pin.sym} 2770 1490 0 0 {name=l360 lab=_084_}
C {devices/lab_pin.sym} 2770 1530 0 0 {name=l361 lab=net76}
C {devices/lab_pin.sym} 2930 1490 0 1 {name=l362 lab=_086_}
C {devices/lab_pin.sym} 3290 1450 0 0 {name=l363 lab=_045_}
C {devices/lab_pin.sym} 3290 1490 0 0 {name=l364 lab=_088_}
C {devices/lab_pin.sym} 3290 1530 0 0 {name=l365 lab=net75}
C {devices/lab_pin.sym} 3450 1490 0 1 {name=l366 lab=_090_}
C {devices/lab_pin.sym} 3810 1450 0 0 {name=l367 lab=_065_}
C {devices/lab_pin.sym} 3810 1490 0 0 {name=l368 lab=_092_}
C {devices/lab_pin.sym} 3810 1530 0 0 {name=l369 lab=net75}
C {devices/lab_pin.sym} 3970 1490 0 1 {name=l370 lab=_094_}
C {devices/lab_pin.sym} 4330 1450 0 0 {name=l371 lab=_051_}
C {devices/lab_pin.sym} 4330 1490 0 0 {name=l372 lab=_095_}
C {devices/lab_pin.sym} 4330 1530 0 0 {name=l373 lab=net76}
C {devices/lab_pin.sym} 4490 1490 0 1 {name=l374 lab=_097_}
C {devices/lab_pin.sym} 4850 1450 0 0 {name=l375 lab=net46}
C {devices/lab_pin.sym} 4850 1490 0 0 {name=l376 lab=_098_}
C {devices/lab_pin.sym} 4850 1530 0 0 {name=l377 lab=net75}
C {devices/lab_pin.sym} 5010 1490 0 1 {name=l378 lab=_100_}
C {devices/lab_pin.sym} 5370 1450 0 0 {name=l379 lab=_032_}
C {devices/lab_pin.sym} 5370 1490 0 0 {name=l380 lab=rout_15_}
C {devices/lab_pin.sym} 5370 1530 0 0 {name=l381 lab=net10}
C {devices/lab_pin.sym} 5530 1490 0 1 {name=l382 lab=_104_}
C {devices/lab_pin.sym} 5890 1450 0 0 {name=l383 lab=net53}
C {devices/lab_pin.sym} 5890 1490 0 0 {name=l384 lab=_107_}
C {devices/lab_pin.sym} 5890 1530 0 0 {name=l385 lab=net76}
C {devices/lab_pin.sym} 6050 1490 0 1 {name=l386 lab=_109_}
C {devices/lab_pin.sym} 6410 1450 0 0 {name=l387 lab=_059_}
C {devices/lab_pin.sym} 6410 1490 0 0 {name=l388 lab=_110_}
C {devices/lab_pin.sym} 6410 1530 0 0 {name=l389 lab=net74}
C {devices/lab_pin.sym} 6570 1490 0 1 {name=l390 lab=_112_}
C {devices/lab_pin.sym} 6930 1450 0 0 {name=l391 lab=_046_}
C {devices/lab_pin.sym} 6930 1490 0 0 {name=l392 lab=_113_}
C {devices/lab_pin.sym} 6930 1530 0 0 {name=l393 lab=net75}
C {devices/lab_pin.sym} 7090 1490 0 1 {name=l394 lab=_115_}
C {devices/lab_pin.sym} 7450 1450 0 0 {name=l395 lab=net22}
C {devices/lab_pin.sym} 7450 1490 0 0 {name=l396 lab=net60}
C {devices/lab_pin.sym} 7450 1530 0 0 {name=l397 lab=net76}
C {devices/lab_pin.sym} 7610 1490 0 1 {name=l398 lab=_117_}
C {devices/lab_pin.sym} 7970 1450 0 0 {name=l399 lab=_042_}
C {devices/lab_pin.sym} 7970 1490 0 0 {name=l400 lab=_122_}
C {devices/lab_pin.sym} 7970 1530 0 0 {name=l401 lab=net74}
C {devices/lab_pin.sym} 8130 1490 0 1 {name=l402 lab=_124_}
C {devices/lab_pin.sym} 170 1710 0 0 {name=l403 lab=rout_15_}
C {devices/lab_pin.sym} 170 1750 0 0 {name=l404 lab=_074_}
C {devices/lab_pin.sym} 170 1790 0 0 {name=l405 lab=net76}
C {devices/lab_pin.sym} 330 1750 0 1 {name=l406 lab=_126_}
C {devices/lab_pin.sym} 690 1710 0 0 {name=l407 lab=rout_14_}
C {devices/lab_pin.sym} 690 1750 0 0 {name=l408 lab=_047_}
C {devices/lab_pin.sym} 690 1790 0 0 {name=l409 lab=net76}
C {devices/lab_pin.sym} 850 1750 0 1 {name=l410 lab=_128_}
C {devices/lab_pin.sym} 1210 1710 0 0 {name=l411 lab=_032_}
C {devices/lab_pin.sym} 1210 1750 0 0 {name=l412 lab=rout_5_}
C {devices/lab_pin.sym} 1210 1790 0 0 {name=l413 lab=net10}
C {devices/lab_pin.sym} 1370 1750 0 1 {name=l414 lab=_131_}
C {devices/lab_pin.sym} 1730 1710 0 0 {name=l415 lab=rout_12_}
C {devices/lab_pin.sym} 1730 1750 0 0 {name=l416 lab=_060_}
C {devices/lab_pin.sym} 1730 1790 0 0 {name=l417 lab=net74}
C {devices/lab_pin.sym} 1890 1750 0 1 {name=l418 lab=_133_}
C {devices/lab_pin.sym} 2250 1710 0 0 {name=l419 lab=_064_}
C {devices/lab_pin.sym} 2250 1750 0 0 {name=l420 lab=_134_}
C {devices/lab_pin.sym} 2250 1790 0 0 {name=l421 lab=net74}
C {devices/lab_pin.sym} 2410 1750 0 1 {name=l422 lab=_136_}
C {devices/lab_pin.sym} 2770 1710 0 0 {name=l423 lab=_137_}
C {devices/lab_pin.sym} 2770 1750 0 0 {name=l424 lab=_138_}
C {devices/lab_pin.sym} 2770 1790 0 0 {name=l425 lab=net74}
C {devices/lab_pin.sym} 2930 1750 0 1 {name=l426 lab=_140_}
C {devices/lab_pin.sym} 3290 1710 0 0 {name=l427 lab=_049_}
C {devices/lab_pin.sym} 3290 1750 0 0 {name=l428 lab=_141_}
C {devices/lab_pin.sym} 3290 1790 0 0 {name=l429 lab=net76}
C {devices/lab_pin.sym} 3450 1750 0 1 {name=l430 lab=_143_}
C {devices/lab_pin.sym} 3810 1710 0 0 {name=l431 lab=_032_}
C {devices/lab_pin.sym} 3810 1750 0 0 {name=l432 lab=rout_31_}
C {devices/lab_pin.sym} 3810 1790 0 0 {name=l433 lab=_037_}
C {devices/lab_pin.sym} 3810 1830 0 0 {name=l434 lab=net10}
C {devices/lab_pin.sym} 3970 1770 0 1 {name=l435 lab=_000_}
C {devices/lab_pin.sym} 4330 1710 0 0 {name=l436 lab=_032_}
C {devices/lab_pin.sym} 4330 1750 0 0 {name=l437 lab=rout_27_}
C {devices/lab_pin.sym} 4330 1790 0 0 {name=l438 lab=_054_}
C {devices/lab_pin.sym} 4330 1830 0 0 {name=l439 lab=net10}
C {devices/lab_pin.sym} 4490 1770 0 1 {name=l440 lab=_004_}
C {devices/lab_pin.sym} 4850 1710 0 0 {name=l441 lab=_037_}
C {devices/lab_pin.sym} 4850 1750 0 0 {name=l442 lab=_066_}
C {devices/lab_pin.sym} 4850 1790 0 0 {name=l443 lab=_067_}
C {devices/lab_pin.sym} 4850 1830 0 0 {name=l444 lab=_068_}
C {devices/lab_pin.sym} 5010 1770 0 1 {name=l445 lab=_007_}
C {devices/lab_pin.sym} 5370 1710 0 0 {name=l446 lab=_037_}
C {devices/lab_pin.sym} 5370 1750 0 0 {name=l447 lab=_080_}
C {devices/lab_pin.sym} 5370 1790 0 0 {name=l448 lab=_081_}
C {devices/lab_pin.sym} 5370 1830 0 0 {name=l449 lab=_082_}
C {devices/lab_pin.sym} 5530 1770 0 1 {name=l450 lab=_010_}
C {devices/lab_pin.sym} 5890 1710 0 0 {name=l451 lab=_037_}
C {devices/lab_pin.sym} 5890 1750 0 0 {name=l452 lab=_102_}
C {devices/lab_pin.sym} 5890 1790 0 0 {name=l453 lab=_103_}
C {devices/lab_pin.sym} 5890 1830 0 0 {name=l454 lab=_104_}
C {devices/lab_pin.sym} 6050 1770 0 1 {name=l455 lab=_016_}
C {devices/lab_pin.sym} 6410 1710 0 0 {name=l456 lab=_037_}
C {devices/lab_pin.sym} 6410 1750 0 0 {name=l457 lab=_129_}
C {devices/lab_pin.sym} 6410 1790 0 0 {name=l458 lab=_130_}
C {devices/lab_pin.sym} 6410 1830 0 0 {name=l459 lab=_131_}
C {devices/lab_pin.sym} 6570 1770 0 1 {name=l460 lab=_026_}
C {devices/lab_pin.sym} 6930 1710 0 0 {name=l461 lab=rout_18_}
C {devices/lab_pin.sym} 6930 1750 0 0 {name=l462 lab=_055_}
C {devices/lab_pin.sym} 7050 1730 0 1 {name=l463 lab=_118_}
C {devices/lab_pin.sym} 7450 1710 0 0 {name=l464 lab=rout_17_}
C {devices/lab_pin.sym} 7450 1750 0 0 {name=l465 lab=net77}
C {devices/lab_pin.sym} 7570 1730 0 1 {name=l466 lab=_120_}
C {devices/lab_pin.sym} 7970 1710 0 0 {name=l467 lab=rout_8_}
C {devices/lab_pin.sym} 7970 1750 0 0 {name=l468 lab=_055_}
C {devices/lab_pin.sym} 8090 1730 0 1 {name=l469 lab=_144_}
C {devices/lab_pin.sym} 170 1980 0 0 {name=l470 lab=net9}
C {devices/lab_pin.sym} 250 1980 0 1 {name=l471 lab=_032_}
C {devices/lab_pin.sym} 690 1980 0 0 {name=l472 lab=rout_1_}
C {devices/lab_pin.sym} 770 1980 0 1 {name=l473 lab=net23}
C {devices/lab_pin.sym} 1210 1980 0 0 {name=l474 lab=rout_7_}
C {devices/lab_pin.sym} 1290 1980 0 1 {name=l475 lab=net41}
C {devices/lab_pin.sym} 1730 1980 0 0 {name=l476 lab=rout_0_}
C {devices/lab_pin.sym} 1810 1980 0 1 {name=l477 lab=net12}
C {devices/lab_pin.sym} 2250 1980 0 0 {name=l478 lab=rout_6_}
C {devices/lab_pin.sym} 2330 1980 0 1 {name=l479 lab=net40}
C {devices/lab_pin.sym} 2770 1980 0 0 {name=l480 lab=rout_5_}
C {devices/lab_pin.sym} 2850 1980 0 1 {name=l481 lab=net39}
C {devices/lab_pin.sym} 3290 1980 0 0 {name=l482 lab=rout_4_}
C {devices/lab_pin.sym} 3370 1980 0 1 {name=l483 lab=net38}
C {devices/lab_pin.sym} 3810 1980 0 0 {name=l484 lab=rout_3_}
C {devices/lab_pin.sym} 3890 1980 0 1 {name=l485 lab=net37}
C {devices/lab_pin.sym} 4330 1980 0 0 {name=l486 lab=rout_2_}
C {devices/lab_pin.sym} 4410 1980 0 1 {name=l487 lab=net34}
C {devices/lab_pin.sym} 4850 1980 0 0 {name=l488 lab=rout_31_}
C {devices/lab_pin.sym} 4930 1980 0 1 {name=l489 lab=net36}
C {devices/lab_pin.sym} 5370 1980 0 0 {name=l490 lab=rout_30_}
C {devices/lab_pin.sym} 5450 1980 0 1 {name=l491 lab=net35}
C {devices/lab_pin.sym} 5890 1980 0 0 {name=l492 lab=rout_29_}
C {devices/lab_pin.sym} 5970 1980 0 1 {name=l493 lab=net33}
C {devices/lab_pin.sym} 6410 1980 0 0 {name=l494 lab=rout_28_}
C {devices/lab_pin.sym} 6490 1980 0 1 {name=l495 lab=net32}
C {devices/lab_pin.sym} 6930 1980 0 0 {name=l496 lab=rout_27_}
C {devices/lab_pin.sym} 7010 1980 0 1 {name=l497 lab=net31}
C {devices/lab_pin.sym} 7450 1980 0 0 {name=l498 lab=rout_26_}
C {devices/lab_pin.sym} 7530 1980 0 1 {name=l499 lab=net30}
C {devices/lab_pin.sym} 7970 1980 0 0 {name=l500 lab=rout_25_}
C {devices/lab_pin.sym} 8050 1980 0 1 {name=l501 lab=net29}
C {devices/lab_pin.sym} 170 2240 0 0 {name=l502 lab=rout_24_}
C {devices/lab_pin.sym} 250 2240 0 1 {name=l503 lab=net28}
C {devices/lab_pin.sym} 690 2240 0 0 {name=l504 lab=rout_23_}
C {devices/lab_pin.sym} 770 2240 0 1 {name=l505 lab=net27}
C {devices/lab_pin.sym} 1210 2240 0 0 {name=l506 lab=rout_22_}
C {devices/lab_pin.sym} 1290 2240 0 1 {name=l507 lab=net26}
C {devices/lab_pin.sym} 1730 2240 0 0 {name=l508 lab=rout_21_}
C {devices/lab_pin.sym} 1810 2240 0 1 {name=l509 lab=net25}
C {devices/lab_pin.sym} 2250 2240 0 0 {name=l510 lab=rout_20_}
C {devices/lab_pin.sym} 2330 2240 0 1 {name=l511 lab=net24}
C {devices/lab_pin.sym} 2770 2240 0 0 {name=l512 lab=rout_19_}
C {devices/lab_pin.sym} 2850 2240 0 1 {name=l513 lab=net22}
C {devices/lab_pin.sym} 3290 2240 0 0 {name=l514 lab=rout_18_}
C {devices/lab_pin.sym} 3370 2240 0 1 {name=l515 lab=net21}
C {devices/lab_pin.sym} 3810 2240 0 0 {name=l516 lab=rout_17_}
C {devices/lab_pin.sym} 3890 2240 0 1 {name=l517 lab=net20}
C {devices/lab_pin.sym} 4330 2240 0 0 {name=l518 lab=rout_16_}
C {devices/lab_pin.sym} 4410 2240 0 1 {name=l519 lab=net19}
C {devices/lab_pin.sym} 4850 2240 0 0 {name=l520 lab=rout_15_}
C {devices/lab_pin.sym} 4930 2240 0 1 {name=l521 lab=net18}
C {devices/lab_pin.sym} 5370 2240 0 0 {name=l522 lab=rout_14_}
C {devices/lab_pin.sym} 5450 2240 0 1 {name=l523 lab=net17}
C {devices/lab_pin.sym} 5890 2240 0 0 {name=l524 lab=rout_13_}
C {devices/lab_pin.sym} 5970 2240 0 1 {name=l525 lab=net16}
C {devices/lab_pin.sym} 6410 2240 0 0 {name=l526 lab=rout_12_}
C {devices/lab_pin.sym} 6490 2240 0 1 {name=l527 lab=net15}
C {devices/lab_pin.sym} 6930 2240 0 0 {name=l528 lab=rout_11_}
C {devices/lab_pin.sym} 7010 2240 0 1 {name=l529 lab=net14}
C {devices/lab_pin.sym} 7450 2240 0 0 {name=l530 lab=rout_10_}
C {devices/lab_pin.sym} 7530 2240 0 1 {name=l531 lab=net13}
C {devices/lab_pin.sym} 7970 2240 0 0 {name=l532 lab=rout_9_}
C {devices/lab_pin.sym} 8050 2240 0 1 {name=l533 lab=net43}
C {devices/lab_pin.sym} 170 2500 0 0 {name=l534 lab=rout_8_}
C {devices/lab_pin.sym} 250 2500 0 1 {name=l535 lab=net42}
C {devices/lab_pin.sym} 690 2500 0 0 {name=l536 lab=_036_}
C {devices/lab_pin.sym} 770 2500 0 1 {name=l537 lab=_037_}
C {devices/lab_pin.sym} 1210 2500 0 0 {name=l538 lab=_053_}
C {devices/lab_pin.sym} 1290 2500 0 1 {name=l539 lab=_054_}
C {devices/lab_pin.sym} 1730 2490 0 0 {name=l540 lab=_036_}
C {devices/lab_pin.sym} 1730 2530 0 0 {name=l541 lab=_052_}
C {devices/lab_pin.sym} 1730 2570 1 0 {name=l542 lab=_051_}
C {devices/lab_pin.sym} 1810 2510 0 1 {name=l543 lab=_053_}
C {devices/lab_pin.sym} 2250 2490 0 0 {name=l544 lab=net9}
C {devices/lab_pin.sym} 2250 2530 0 0 {name=l545 lab=_035_}
C {devices/lab_pin.sym} 2370 2510 0 1 {name=l546 lab=_036_}
C {devices/lab_pin.sym} 2770 2490 0 0 {name=l547 lab=_059_}
C {devices/lab_pin.sym} 2770 2530 0 0 {name=l548 lab=_060_}
C {devices/lab_pin.sym} 2890 2510 0 1 {name=l549 lab=_061_}
C {devices/lab_pin.sym} 3290 2490 0 0 {name=l550 lab=_052_}
C {devices/lab_pin.sym} 3290 2530 0 0 {name=l551 lab=_066_}
C {devices/lab_pin.sym} 3410 2510 0 1 {name=l552 lab=_067_}
C {devices/lab_pin.sym} 3810 2490 0 0 {name=l553 lab=_069_}
C {devices/lab_pin.sym} 3810 2530 0 0 {name=l554 lab=_071_}
C {devices/lab_pin.sym} 3930 2510 0 1 {name=l555 lab=_072_}
C {devices/lab_pin.sym} 4330 2490 0 0 {name=l556 lab=net44}
C {devices/lab_pin.sym} 4330 2530 0 0 {name=l557 lab=_076_}
C {devices/lab_pin.sym} 4450 2510 0 1 {name=l558 lab=_077_}
C {devices/lab_pin.sym} 4850 2490 0 0 {name=l559 lab=_052_}
C {devices/lab_pin.sym} 4850 2530 0 0 {name=l560 lab=_080_}
C {devices/lab_pin.sym} 4970 2510 0 1 {name=l561 lab=_081_}
C {devices/lab_pin.sym} 5370 2490 0 0 {name=l562 lab=_069_}
C {devices/lab_pin.sym} 5370 2530 0 0 {name=l563 lab=_084_}
C {devices/lab_pin.sym} 5490 2510 0 1 {name=l564 lab=_085_}
C {devices/lab_pin.sym} 5890 2490 0 0 {name=l565 lab=_045_}
C {devices/lab_pin.sym} 5890 2530 0 0 {name=l566 lab=_088_}
C {devices/lab_pin.sym} 6010 2510 0 1 {name=l567 lab=_089_}
C {devices/lab_pin.sym} 6410 2490 0 0 {name=l568 lab=_065_}
C {devices/lab_pin.sym} 6410 2530 0 0 {name=l569 lab=_092_}
C {devices/lab_pin.sym} 6530 2510 0 1 {name=l570 lab=_093_}
C {devices/lab_pin.sym} 6930 2490 0 0 {name=l571 lab=_051_}
C {devices/lab_pin.sym} 6930 2530 0 0 {name=l572 lab=_095_}
C {devices/lab_pin.sym} 7050 2510 0 1 {name=l573 lab=_096_}
C {devices/lab_pin.sym} 7450 2490 0 0 {name=l574 lab=net46}
C {devices/lab_pin.sym} 7450 2530 0 0 {name=l575 lab=_098_}
C {devices/lab_pin.sym} 7570 2510 0 1 {name=l576 lab=_099_}
C {devices/lab_pin.sym} 7970 2490 0 0 {name=l577 lab=_052_}
C {devices/lab_pin.sym} 7970 2530 0 0 {name=l578 lab=_102_}
C {devices/lab_pin.sym} 8090 2510 0 1 {name=l579 lab=_103_}
C {devices/lab_pin.sym} 170 2750 0 0 {name=l580 lab=net53}
C {devices/lab_pin.sym} 170 2790 0 0 {name=l581 lab=_107_}
C {devices/lab_pin.sym} 290 2770 0 1 {name=l582 lab=_108_}
C {devices/lab_pin.sym} 690 2750 0 0 {name=l583 lab=_059_}
C {devices/lab_pin.sym} 690 2790 0 0 {name=l584 lab=_110_}
C {devices/lab_pin.sym} 810 2770 0 1 {name=l585 lab=_111_}
C {devices/lab_pin.sym} 1210 2750 0 0 {name=l586 lab=_046_}
C {devices/lab_pin.sym} 1210 2790 0 0 {name=l587 lab=_113_}
C {devices/lab_pin.sym} 1330 2770 0 1 {name=l588 lab=_114_}
C {devices/lab_pin.sym} 1730 2750 0 0 {name=l589 lab=net22}
C {devices/lab_pin.sym} 1730 2790 0 0 {name=l590 lab=_049_}
C {devices/lab_pin.sym} 1850 2770 0 1 {name=l591 lab=_116_}
C {devices/lab_pin.sym} 2250 2750 0 0 {name=l592 lab=rout_18_}
C {devices/lab_pin.sym} 2250 2790 0 0 {name=l593 lab=_055_}
C {devices/lab_pin.sym} 2370 2770 0 1 {name=l594 lab=_119_}
C {devices/lab_pin.sym} 2770 2750 0 0 {name=l595 lab=rout_17_}
C {devices/lab_pin.sym} 2770 2790 0 0 {name=l596 lab=net77}
C {devices/lab_pin.sym} 2890 2770 0 1 {name=l597 lab=_121_}
C {devices/lab_pin.sym} 3290 2750 0 0 {name=l598 lab=_042_}
C {devices/lab_pin.sym} 3290 2790 0 0 {name=l599 lab=_122_}
C {devices/lab_pin.sym} 3410 2770 0 1 {name=l600 lab=_123_}
C {devices/lab_pin.sym} 3810 2750 0 0 {name=l601 lab=rout_15_}
C {devices/lab_pin.sym} 3810 2790 0 0 {name=l602 lab=_074_}
C {devices/lab_pin.sym} 3930 2770 0 1 {name=l603 lab=_125_}
C {devices/lab_pin.sym} 4330 2750 0 0 {name=l604 lab=rout_14_}
C {devices/lab_pin.sym} 4330 2790 0 0 {name=l605 lab=_047_}
C {devices/lab_pin.sym} 4450 2770 0 1 {name=l606 lab=_127_}
C {devices/lab_pin.sym} 4850 2750 0 0 {name=l607 lab=_052_}
C {devices/lab_pin.sym} 4850 2790 0 0 {name=l608 lab=_129_}
C {devices/lab_pin.sym} 4970 2770 0 1 {name=l609 lab=_130_}
C {devices/lab_pin.sym} 5370 2750 0 0 {name=l610 lab=rout_12_}
C {devices/lab_pin.sym} 5370 2790 0 0 {name=l611 lab=_060_}
C {devices/lab_pin.sym} 5490 2770 0 1 {name=l612 lab=_132_}
C {devices/lab_pin.sym} 5890 2750 0 0 {name=l613 lab=_064_}
C {devices/lab_pin.sym} 5890 2790 0 0 {name=l614 lab=_134_}
C {devices/lab_pin.sym} 6010 2770 0 1 {name=l615 lab=_135_}
C {devices/lab_pin.sym} 6410 2750 0 0 {name=l616 lab=_137_}
C {devices/lab_pin.sym} 6410 2790 0 0 {name=l617 lab=_138_}
C {devices/lab_pin.sym} 6530 2770 0 1 {name=l618 lab=_139_}
C {devices/lab_pin.sym} 6930 2750 0 0 {name=l619 lab=_049_}
C {devices/lab_pin.sym} 6930 2790 0 0 {name=l620 lab=_141_}
C {devices/lab_pin.sym} 7050 2770 0 1 {name=l621 lab=_142_}
C {devices/lab_pin.sym} 7450 2750 0 0 {name=l622 lab=rout_8_}
C {devices/lab_pin.sym} 7450 2790 0 0 {name=l623 lab=_055_}
C {devices/lab_pin.sym} 7570 2770 0 1 {name=l624 lab=_145_}
C {devices/lab_pin.sym} 7970 2750 0 0 {name=l625 lab=net74}
C {devices/lab_pin.sym} 7970 2790 0 0 {name=l626 lab=net47}
C {devices/lab_pin.sym} 7970 2830 0 0 {name=l627 lab=net82}
C {devices/lab_pin.sym} 7970 2870 0 0 {name=l628 lab=net94}
C {devices/lab_pin.sym} 8130 2810 0 1 {name=l629 lab=_001_}
C {devices/lab_pin.sym} 170 3010 0 0 {name=l630 lab=net99}
C {devices/lab_pin.sym} 170 3050 0 0 {name=l631 lab=net83}
C {devices/lab_pin.sym} 170 3090 0 0 {name=l632 lab=_045_}
C {devices/lab_pin.sym} 170 3130 0 0 {name=l633 lab=net74}
C {devices/lab_pin.sym} 330 3070 0 1 {name=l634 lab=_002_}
C {devices/lab_pin.sym} 690 3010 0 0 {name=l635 lab=rout_28_}
C {devices/lab_pin.sym} 690 3050 0 0 {name=l636 lab=net83}
C {devices/lab_pin.sym} 690 3090 0 0 {name=l637 lab=_048_}
C {devices/lab_pin.sym} 690 3130 0 0 {name=l638 lab=net75}
C {devices/lab_pin.sym} 850 3070 0 1 {name=l639 lab=_003_}
C {devices/lab_pin.sym} 1210 3010 0 0 {name=l640 lab=rout_26_}
C {devices/lab_pin.sym} 1210 3050 0 0 {name=l641 lab=net83}
C {devices/lab_pin.sym} 1210 3090 0 0 {name=l642 lab=_058_}
C {devices/lab_pin.sym} 1210 3130 0 0 {name=l643 lab=net75}
C {devices/lab_pin.sym} 1370 3070 0 1 {name=l644 lab=_005_}
C {devices/lab_pin.sym} 1730 3010 0 0 {name=l645 lab=rout_25_}
C {devices/lab_pin.sym} 1730 3050 0 0 {name=l646 lab=net82}
C {devices/lab_pin.sym} 1730 3090 0 0 {name=l647 lab=_061_}
C {devices/lab_pin.sym} 1730 3130 0 0 {name=l648 lab=_062_}
C {devices/lab_pin.sym} 1890 3070 0 1 {name=l649 lab=_006_}
C {devices/lab_pin.sym} 2250 3010 0 0 {name=l650 lab=net96}
C {devices/lab_pin.sym} 2250 3050 0 0 {name=l651 lab=net84}
C {devices/lab_pin.sym} 2250 3090 0 0 {name=l652 lab=_072_}
C {devices/lab_pin.sym} 2250 3130 0 0 {name=l653 lab=_073_}
C {devices/lab_pin.sym} 2410 3070 0 1 {name=l654 lab=_008_}
C {devices/lab_pin.sym} 2770 3010 0 0 {name=l655 lab=rout_22_}
C {devices/lab_pin.sym} 2770 3050 0 0 {name=l656 lab=net83}
C {devices/lab_pin.sym} 2770 3090 0 0 {name=l657 lab=_077_}
C {devices/lab_pin.sym} 2770 3130 0 0 {name=l658 lab=_078_}
C {devices/lab_pin.sym} 2930 3070 0 1 {name=l659 lab=_009_}
C {devices/lab_pin.sym} 3290 3010 0 0 {name=l660 lab=rout_20_}
C {devices/lab_pin.sym} 3290 3050 0 0 {name=l661 lab=net84}
C {devices/lab_pin.sym} 3290 3090 0 0 {name=l662 lab=_085_}
C {devices/lab_pin.sym} 3290 3130 0 0 {name=l663 lab=_086_}
C {devices/lab_pin.sym} 3450 3070 0 1 {name=l664 lab=_011_}
C {devices/lab_pin.sym} 3810 3010 0 0 {name=l665 lab=net97}
C {devices/lab_pin.sym} 3810 3050 0 0 {name=l666 lab=net83}
C {devices/lab_pin.sym} 3810 3090 0 0 {name=l667 lab=_089_}
C {devices/lab_pin.sym} 3810 3130 0 0 {name=l668 lab=_090_}
C {devices/lab_pin.sym} 3970 3070 0 1 {name=l669 lab=_012_}
C {devices/lab_pin.sym} 4330 3010 0 0 {name=l670 lab=rout_18_}
C {devices/lab_pin.sym} 4330 3050 0 0 {name=l671 lab=net83}
C {devices/lab_pin.sym} 4330 3090 0 0 {name=l672 lab=_093_}
C {devices/lab_pin.sym} 4330 3130 0 0 {name=l673 lab=_094_}
C {devices/lab_pin.sym} 4490 3070 0 1 {name=l674 lab=_013_}
C {devices/lab_pin.sym} 4850 3010 0 0 {name=l675 lab=rout_17_}
C {devices/lab_pin.sym} 4850 3050 0 0 {name=l676 lab=net84}
C {devices/lab_pin.sym} 4850 3090 0 0 {name=l677 lab=_096_}
C {devices/lab_pin.sym} 4850 3130 0 0 {name=l678 lab=_097_}
C {devices/lab_pin.sym} 5010 3070 0 1 {name=l679 lab=_014_}
C {devices/lab_pin.sym} 5370 3010 0 0 {name=l680 lab=rout_16_}
C {devices/lab_pin.sym} 5370 3050 0 0 {name=l681 lab=net83}
C {devices/lab_pin.sym} 5370 3090 0 0 {name=l682 lab=_099_}
C {devices/lab_pin.sym} 5370 3130 0 0 {name=l683 lab=_100_}
C {devices/lab_pin.sym} 5530 3070 0 1 {name=l684 lab=_015_}
C {devices/lab_pin.sym} 5890 3010 0 0 {name=l685 lab=rout_14_}
C {devices/lab_pin.sym} 5890 3050 0 0 {name=l686 lab=net84}
C {devices/lab_pin.sym} 5890 3090 0 0 {name=l687 lab=_108_}
C {devices/lab_pin.sym} 5890 3130 0 0 {name=l688 lab=_109_}
C {devices/lab_pin.sym} 6050 3070 0 1 {name=l689 lab=_017_}
C {devices/lab_pin.sym} 6410 3010 0 0 {name=l690 lab=net100}
C {devices/lab_pin.sym} 6410 3050 0 0 {name=l691 lab=net82}
C {devices/lab_pin.sym} 6410 3090 0 0 {name=l692 lab=_111_}
C {devices/lab_pin.sym} 6410 3130 0 0 {name=l693 lab=_112_}
C {devices/lab_pin.sym} 6570 3070 0 1 {name=l694 lab=_018_}
C {devices/lab_pin.sym} 6930 3010 0 0 {name=l695 lab=rout_12_}
C {devices/lab_pin.sym} 6930 3050 0 0 {name=l696 lab=net82}
C {devices/lab_pin.sym} 6930 3090 0 0 {name=l697 lab=_114_}
C {devices/lab_pin.sym} 6930 3130 0 0 {name=l698 lab=_115_}
C {devices/lab_pin.sym} 7090 3070 0 1 {name=l699 lab=_019_}
C {devices/lab_pin.sym} 7450 3010 0 0 {name=l700 lab=rout_11_}
C {devices/lab_pin.sym} 7450 3050 0 0 {name=l701 lab=net84}
C {devices/lab_pin.sym} 7450 3090 0 0 {name=l702 lab=_116_}
C {devices/lab_pin.sym} 7450 3130 0 0 {name=l703 lab=_117_}
C {devices/lab_pin.sym} 7610 3070 0 1 {name=l704 lab=_020_}
C {devices/lab_pin.sym} 7970 3010 0 0 {name=l705 lab=rout_8_}
C {devices/lab_pin.sym} 7970 3050 0 0 {name=l706 lab=net82}
C {devices/lab_pin.sym} 7970 3090 0 0 {name=l707 lab=_123_}
C {devices/lab_pin.sym} 7970 3130 0 0 {name=l708 lab=_124_}
C {devices/lab_pin.sym} 8130 3070 0 1 {name=l709 lab=_023_}
C {devices/lab_pin.sym} 170 3270 0 0 {name=l710 lab=rout_7_}
C {devices/lab_pin.sym} 170 3310 0 0 {name=l711 lab=net84}
C {devices/lab_pin.sym} 170 3350 0 0 {name=l712 lab=_125_}
C {devices/lab_pin.sym} 170 3390 0 0 {name=l713 lab=_126_}
C {devices/lab_pin.sym} 330 3330 0 1 {name=l714 lab=_024_}
C {devices/lab_pin.sym} 690 3270 0 0 {name=l715 lab=rout_6_}
C {devices/lab_pin.sym} 690 3310 0 0 {name=l716 lab=net84}
C {devices/lab_pin.sym} 690 3350 0 0 {name=l717 lab=_127_}
C {devices/lab_pin.sym} 690 3390 0 0 {name=l718 lab=_128_}
C {devices/lab_pin.sym} 850 3330 0 1 {name=l719 lab=_025_}
C {devices/lab_pin.sym} 1210 3270 0 0 {name=l720 lab=rout_4_}
C {devices/lab_pin.sym} 1210 3310 0 0 {name=l721 lab=net82}
C {devices/lab_pin.sym} 1210 3350 0 0 {name=l722 lab=_132_}
C {devices/lab_pin.sym} 1210 3390 0 0 {name=l723 lab=_133_}
C {devices/lab_pin.sym} 1370 3330 0 1 {name=l724 lab=_027_}
C {devices/lab_pin.sym} 1730 3270 0 0 {name=l725 lab=rout_3_}
C {devices/lab_pin.sym} 1730 3310 0 0 {name=l726 lab=net82}
C {devices/lab_pin.sym} 1730 3350 0 0 {name=l727 lab=_135_}
C {devices/lab_pin.sym} 1730 3390 0 0 {name=l728 lab=_136_}
C {devices/lab_pin.sym} 1890 3330 0 1 {name=l729 lab=_028_}
C {devices/lab_pin.sym} 2250 3270 0 0 {name=l730 lab=rout_2_}
C {devices/lab_pin.sym} 2250 3310 0 0 {name=l731 lab=net82}
C {devices/lab_pin.sym} 2250 3350 0 0 {name=l732 lab=_139_}
C {devices/lab_pin.sym} 2250 3390 0 0 {name=l733 lab=_140_}
C {devices/lab_pin.sym} 2410 3330 0 1 {name=l734 lab=_029_}
C {devices/lab_pin.sym} 2770 3270 0 0 {name=l735 lab=rout_1_}
C {devices/lab_pin.sym} 2770 3310 0 0 {name=l736 lab=net84}
C {devices/lab_pin.sym} 2770 3350 0 0 {name=l737 lab=_142_}
C {devices/lab_pin.sym} 2770 3390 0 0 {name=l738 lab=_143_}
C {devices/lab_pin.sym} 2930 3330 0 1 {name=l739 lab=_030_}
C {devices/lab_pin.sym} 3290 3270 0 0 {name=l740 lab=net74}
C {devices/lab_pin.sym} 3290 3310 0 0 {name=l741 lab=_118_}
C {devices/lab_pin.sym} 3290 3350 0 0 {name=l742 lab=_119_}
C {devices/lab_pin.sym} 3290 3390 0 0 {name=l743 lab=net82}
C {devices/lab_pin.sym} 3290 3430 0 0 {name=l744 lab=net93}
C {devices/lab_pin.sym} 3450 3350 0 1 {name=l745 lab=_021_}
C {devices/lab_pin.sym} 3810 3270 0 0 {name=l746 lab=net76}
C {devices/lab_pin.sym} 3810 3310 0 0 {name=l747 lab=_120_}
C {devices/lab_pin.sym} 3810 3350 0 0 {name=l748 lab=_121_}
C {devices/lab_pin.sym} 3810 3390 0 0 {name=l749 lab=net84}
C {devices/lab_pin.sym} 3810 3430 0 0 {name=l750 lab=net95}
C {devices/lab_pin.sym} 3970 3350 0 1 {name=l751 lab=_022_}
C {devices/lab_pin.sym} 4330 3270 0 0 {name=l752 lab=net74}
C {devices/lab_pin.sym} 4330 3310 0 0 {name=l753 lab=_144_}
C {devices/lab_pin.sym} 4330 3350 0 0 {name=l754 lab=_145_}
C {devices/lab_pin.sym} 4330 3390 0 0 {name=l755 lab=net82}
C {devices/lab_pin.sym} 4330 3430 0 0 {name=l756 lab=net98}
C {devices/lab_pin.sym} 4490 3350 0 1 {name=l757 lab=_031_}
C {devices/lab_pin.sym} 4850 3270 0 0 {name=l758 lab=_032_}
C {devices/lab_pin.sym} 4850 3310 0 0 {name=l759 lab=net10}
C {devices/lab_pin.sym} 4970 3290 0 1 {name=l760 lab=_038_}
C {devices/lab_pin.sym} 5370 3270 0 0 {name=l761 lab=net9}
C {devices/lab_pin.sym} 5370 3310 0 0 {name=l762 lab=net10}
C {devices/lab_pin.sym} 5490 3290 0 1 {name=l763 lab=_043_}
C {devices/lab_pin.sym} 5890 3270 0 0 {name=l764 lab=_032_}
C {devices/lab_pin.sym} 5890 3310 0 0 {name=l765 lab=_035_}
C {devices/lab_pin.sym} 6010 3290 0 1 {name=l766 lab=_052_}
C {devices/lab_pin.sym} 6410 3270 0 0 {name=l767 lab=_044_}
C {devices/lab_pin.sym} 6410 3310 0 0 {name=l768 lab=_050_}
C {devices/lab_pin.sym} 6530 3290 0 1 {name=l769 lab=_051_}
C {devices/lab_pin.sym} 6930 3270 0 0 {name=l770 lab=net64}
C {devices/lab_pin.sym} 6930 3310 0 0 {name=l771 lab=net58}
C {devices/lab_pin.sym} 7050 3290 0 1 {name=l772 lab=_064_}
C {devices/lab_pin.sym} 7450 3270 0 0 {name=l773 lab=net48}
C {devices/lab_pin.sym} 7450 3310 0 0 {name=l774 lab=net45}
C {devices/lab_pin.sym} 7570 3290 0 1 {name=l775 lab=_066_}
C {devices/lab_pin.sym} 7970 3270 0 0 {name=l776 lab=rout_31_}
C {devices/lab_pin.sym} 7970 3310 0 0 {name=l777 lab=net71}
C {devices/lab_pin.sym} 8090 3290 0 1 {name=l778 lab=_070_}
C {devices/lab_pin.sym} 170 3530 0 0 {name=l779 lab=net51}
C {devices/lab_pin.sym} 170 3570 0 0 {name=l780 lab=_070_}
C {devices/lab_pin.sym} 290 3550 0 1 {name=l781 lab=_071_}
C {devices/lab_pin.sym} 690 3530 0 0 {name=l782 lab=rout_30_}
C {devices/lab_pin.sym} 690 3570 0 0 {name=l783 lab=net70}
C {devices/lab_pin.sym} 810 3550 0 1 {name=l784 lab=_075_}
C {devices/lab_pin.sym} 1210 3530 0 0 {name=l785 lab=net49}
C {devices/lab_pin.sym} 1210 3570 0 0 {name=l786 lab=_075_}
C {devices/lab_pin.sym} 1330 3550 0 1 {name=l787 lab=_076_}
C {devices/lab_pin.sym} 1730 3530 0 0 {name=l788 lab=net33}
C {devices/lab_pin.sym} 1730 3570 0 0 {name=l789 lab=net79}
C {devices/lab_pin.sym} 1850 3550 0 1 {name=l790 lab=_079_}
C {devices/lab_pin.sym} 2250 3530 0 0 {name=l791 lab=net45}
C {devices/lab_pin.sym} 2250 3570 0 0 {name=l792 lab=_079_}
C {devices/lab_pin.sym} 2370 3550 0 1 {name=l793 lab=_080_}
C {devices/lab_pin.sym} 2770 3530 0 0 {name=l794 lab=rout_28_}
C {devices/lab_pin.sym} 2770 3570 0 0 {name=l795 lab=net71}
C {devices/lab_pin.sym} 2890 3550 0 1 {name=l796 lab=_083_}
C {devices/lab_pin.sym} 3290 3530 0 0 {name=l797 lab=net51}
C {devices/lab_pin.sym} 3290 3570 0 0 {name=l798 lab=_083_}
C {devices/lab_pin.sym} 3410 3550 0 1 {name=l799 lab=_084_}
C {devices/lab_pin.sym} 3810 3530 0 0 {name=l800 lab=net31}
C {devices/lab_pin.sym} 3810 3570 0 0 {name=l801 lab=net70}
C {devices/lab_pin.sym} 3930 3550 0 1 {name=l802 lab=_087_}
C {devices/lab_pin.sym} 4330 3530 0 0 {name=l803 lab=net49}
C {devices/lab_pin.sym} 4330 3570 0 0 {name=l804 lab=_087_}
C {devices/lab_pin.sym} 4450 3550 0 1 {name=l805 lab=_088_}
C {devices/lab_pin.sym} 4850 3530 0 0 {name=l806 lab=rout_26_}
C {devices/lab_pin.sym} 4850 3570 0 0 {name=l807 lab=net78}
C {devices/lab_pin.sym} 4970 3550 0 1 {name=l808 lab=_091_}
C {devices/lab_pin.sym} 5370 3530 0 0 {name=l809 lab=net54}
C {devices/lab_pin.sym} 5370 3570 0 0 {name=l810 lab=_091_}
C {devices/lab_pin.sym} 5490 3550 0 1 {name=l811 lab=_092_}
C {devices/lab_pin.sym} 5890 3530 0 0 {name=l812 lab=rout_25_}
C {devices/lab_pin.sym} 5890 3570 0 0 {name=l813 lab=_063_}
C {devices/lab_pin.sym} 6010 3550 0 1 {name=l814 lab=_095_}
C {devices/lab_pin.sym} 6410 3530 0 0 {name=l815 lab=rout_24_}
C {devices/lab_pin.sym} 6410 3570 0 0 {name=l816 lab=net69}
C {devices/lab_pin.sym} 6530 3550 0 1 {name=l817 lab=_098_}
C {devices/lab_pin.sym} 6930 3530 0 0 {name=l818 lab=net27}
C {devices/lab_pin.sym} 6930 3570 0 0 {name=l819 lab=net78}
C {devices/lab_pin.sym} 7050 3550 0 1 {name=l820 lab=_101_}
C {devices/lab_pin.sym} 7450 3530 0 0 {name=l821 lab=_056_}
C {devices/lab_pin.sym} 7450 3570 0 0 {name=l822 lab=_101_}
C {devices/lab_pin.sym} 7570 3550 0 1 {name=l823 lab=_102_}
C {devices/lab_pin.sym} 7970 3530 0 0 {name=l824 lab=rout_22_}
C {devices/lab_pin.sym} 7970 3570 0 0 {name=l825 lab=net78}
C {devices/lab_pin.sym} 8090 3550 0 1 {name=l826 lab=_105_}
C {devices/lab_pin.sym} 170 3790 0 0 {name=l827 lab=net72}
C {devices/lab_pin.sym} 170 3830 0 0 {name=l828 lab=net58}
C {devices/lab_pin.sym} 290 3810 0 1 {name=l829 lab=_106_}
C {devices/lab_pin.sym} 690 3790 0 0 {name=l830 lab=_105_}
C {devices/lab_pin.sym} 690 3830 0 0 {name=l831 lab=_106_}
C {devices/lab_pin.sym} 810 3810 0 1 {name=l832 lab=_107_}
C {devices/lab_pin.sym} 1210 3790 0 0 {name=l833 lab=rout_21_}
C {devices/lab_pin.sym} 1210 3830 0 0 {name=l834 lab=net69}
C {devices/lab_pin.sym} 1330 3810 0 1 {name=l835 lab=_110_}
C {devices/lab_pin.sym} 1730 3790 0 0 {name=l836 lab=rout_20_}
C {devices/lab_pin.sym} 1730 3830 0 0 {name=l837 lab=net73}
C {devices/lab_pin.sym} 1850 3810 0 1 {name=l838 lab=_113_}
C {devices/lab_pin.sym} 2250 3790 0 0 {name=l839 lab=rout_16_}
C {devices/lab_pin.sym} 2250 3830 0 0 {name=l840 lab=net73}
C {devices/lab_pin.sym} 2370 3810 0 1 {name=l841 lab=_122_}
C {devices/lab_pin.sym} 2770 3790 0 0 {name=l842 lab=net16}
C {devices/lab_pin.sym} 2770 3830 0 0 {name=l843 lab=_050_}
C {devices/lab_pin.sym} 2890 3810 0 1 {name=l844 lab=_129_}
C {devices/lab_pin.sym} 3290 3790 0 0 {name=l845 lab=rout_11_}
C {devices/lab_pin.sym} 3290 3830 0 0 {name=l846 lab=_033_}
C {devices/lab_pin.sym} 3410 3810 0 1 {name=l847 lab=_134_}
C {devices/lab_pin.sym} 3810 3790 0 0 {name=l848 lab=net13}
C {devices/lab_pin.sym} 3810 3830 0 0 {name=l849 lab=_039_}
C {devices/lab_pin.sym} 3930 3810 0 1 {name=l850 lab=_137_}
C {devices/lab_pin.sym} 4330 3790 0 0 {name=l851 lab=net80}
C {devices/lab_pin.sym} 4330 3830 0 0 {name=l852 lab=net61}
C {devices/lab_pin.sym} 4450 3810 0 1 {name=l853 lab=_138_}
C {devices/lab_pin.sym} 4850 3790 0 0 {name=l854 lab=rout_9_}
C {devices/lab_pin.sym} 4850 3830 0 0 {name=l855 lab=net67}
C {devices/lab_pin.sym} 4970 3810 0 1 {name=l856 lab=_141_}
C {devices/lab_pin.sym} 5370 3790 0 0 {name=l857 lab=rout_7_}
C {devices/lab_pin.sym} 5370 3830 0 0 {name=l858 lab=net8}
C {devices/lab_pin.sym} 5490 3810 0 1 {name=l859 lab=_034_}
C {devices/lab_pin.sym} 5890 3790 0 0 {name=l860 lab=net81}
C {devices/lab_pin.sym} 5890 3830 0 0 {name=l861 lab=net77}
C {devices/lab_pin.sym} 6010 3810 0 1 {name=l862 lab=_035_}
C {devices/lab_pin.sym} 6410 3790 0 0 {name=l863 lab=net68}
C {devices/lab_pin.sym} 6410 3830 0 0 {name=l864 lab=net66}
C {devices/lab_pin.sym} 6530 3810 0 1 {name=l865 lab=_041_}
C {devices/lab_pin.sym} 6930 3790 0 0 {name=l866 lab=_035_}
C {devices/lab_pin.sym} 6930 3830 0 0 {name=l867 lab=net55}
C {devices/lab_pin.sym} 7050 3810 0 1 {name=l868 lab=_042_}
C {devices/lab_pin.sym} 7450 3790 0 0 {name=l869 lab=net63}
C {devices/lab_pin.sym} 7450 3830 0 0 {name=l870 lab=net61}
C {devices/lab_pin.sym} 7570 3810 0 1 {name=l871 lab=_047_}
C {devices/lab_pin.sym} 7970 3790 0 0 {name=l872 lab=net62}
C {devices/lab_pin.sym} 7970 3830 0 0 {name=l873 lab=net60}
C {devices/lab_pin.sym} 8090 3810 0 1 {name=l874 lab=_050_}
C {devices/lab_pin.sym} 170 4050 0 0 {name=l875 lab=net3}
C {devices/lab_pin.sym} 170 4090 0 0 {name=l876 lab=rout_2_}
C {devices/lab_pin.sym} 290 4070 0 1 {name=l877 lab=_055_}
C {devices/lab_pin.sym} 690 4050 0 0 {name=l878 lab=net59}
C {devices/lab_pin.sym} 690 4090 0 0 {name=l879 lab=net56}
C {devices/lab_pin.sym} 810 4070 0 1 {name=l880 lab=_056_}
C {devices/lab_pin.sym} 1210 4050 0 0 {name=l881 lab=rout_6_}
C {devices/lab_pin.sym} 1210 4090 0 0 {name=l882 lab=net7}
C {devices/lab_pin.sym} 1330 4070 0 1 {name=l883 lab=_040_}
C {devices/lab_pin.sym} 1730 4050 0 0 {name=l884 lab=net47}
C {devices/lab_pin.sym} 1730 4090 0 0 {name=l885 lab=net65}
C {devices/lab_pin.sym} 1850 4070 0 1 {name=l886 lab=_045_}
C {devices/lab_pin.sym} 2250 4050 0 0 {name=l887 lab=net54}
C {devices/lab_pin.sym} 2250 4090 0 0 {name=l888 lab=_047_}
C {devices/lab_pin.sym} 2370 4070 0 1 {name=l889 lab=_048_}
C {devices/lab_pin.sym} 2770 4050 0 0 {name=l890 lab=_046_}
C {devices/lab_pin.sym} 2770 4090 0 0 {name=l891 lab=net50}
C {devices/lab_pin.sym} 2890 4070 0 1 {name=l892 lab=_057_}
C {devices/lab_pin.sym} 3290 4050 0 0 {name=l893 lab=net47}
C {devices/lab_pin.sym} 3290 4090 0 0 {name=l894 lab=net46}
C {devices/lab_pin.sym} 3410 4070 0 1 {name=l895 lab=_058_}
C {devices/lab_pin.sym} 3810 4050 0 0 {name=l896 lab=net80}
C {devices/lab_pin.sym} 3810 4090 0 0 {name=l897 lab=net64}
C {devices/lab_pin.sym} 3930 4070 0 1 {name=l898 lab=_059_}
C {devices/lab_pin.sym} 4330 4050 0 0 {name=l899 lab=net53}
C {devices/lab_pin.sym} 4330 4090 0 0 {name=l900 lab=net50}
C {devices/lab_pin.sym} 4450 4070 0 1 {name=l901 lab=_060_}
C {devices/lab_pin.sym} 4850 4050 0 0 {name=l902 lab=net79}
C {devices/lab_pin.sym} 4850 4090 0 0 {name=l903 lab=net72}
C {devices/lab_pin.sym} 4970 4070 0 1 {name=l904 lab=_063_}
C {devices/lab_pin.sym} 5370 4050 0 0 {name=l905 lab=_034_}
C {devices/lab_pin.sym} 5370 4090 0 0 {name=l906 lab=_041_}
C {devices/lab_pin.sym} 5490 4070 0 1 {name=l907 lab=_069_}
C {devices/lab_pin.sym} 5890 4050 0 0 {name=l908 lab=_041_}
C {devices/lab_pin.sym} 5890 4090 0 0 {name=l909 lab=net65}
C {devices/lab_pin.sym} 6010 4070 0 1 {name=l910 lab=_074_}
C {devices/lab_pin.sym} 6410 4050 0 0 {name=l911 lab=net2}
C {devices/lab_pin.sym} 6410 4090 0 0 {name=l912 lab=rout_1_}
C {devices/lab_pin.sym} 6530 4070 0 1 {name=l913 lab=_033_}
C {devices/lab_pin.sym} 6930 4050 0 0 {name=l914 lab=net1}
C {devices/lab_pin.sym} 6930 4090 0 0 {name=l915 lab=rout_0_}
C {devices/lab_pin.sym} 7050 4070 0 1 {name=l916 lab=_039_}
C {devices/lab_pin.sym} 7450 4050 0 0 {name=l917 lab=net6}
C {devices/lab_pin.sym} 7450 4090 0 0 {name=l918 lab=rout_5_}
C {devices/lab_pin.sym} 7570 4070 0 1 {name=l919 lab=_044_}
C {devices/lab_pin.sym} 7970 4050 0 0 {name=l920 lab=net5}
C {devices/lab_pin.sym} 7970 4090 0 0 {name=l921 lab=rout_4_}
C {devices/lab_pin.sym} 8090 4070 0 1 {name=l922 lab=_046_}
C {devices/lab_pin.sym} 170 4310 0 0 {name=l923 lab=net4}
C {devices/lab_pin.sym} 170 4350 0 0 {name=l924 lab=rout_3_}
C {devices/lab_pin.sym} 290 4330 0 1 {name=l925 lab=_049_}
C {devices/lab_pin.sym} 690 4310 0 0 {name=l926 lab=net52}
C {devices/lab_pin.sym} 690 4350 0 0 {name=l927 lab=net57}
C {devices/lab_pin.sym} 810 4330 0 1 {name=l928 lab=_065_}
