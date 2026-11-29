v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_i2c_master: gate-level schematic of its hardened layout (LibreLane final netlist, 435 logical cells; 569 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -360 -200 0 0 0.6 0.6 {}
T {sequential (66)} 0 -60 0 0 0.5 0.5 {}
T {buffers and clock tree (133)} 0 660 0 0 0.5 0.5 {}
T {logic (236)} 0 1660 0 0 0.5 0.5 {}
C {devices/ipin.sym} -360 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -360 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -360 80 0 0 {name=p3 lab=prescale[15]}
C {devices/ipin.sym} -360 120 0 0 {name=p4 lab=prescale[14]}
C {devices/ipin.sym} -360 160 0 0 {name=p5 lab=prescale[13]}
C {devices/ipin.sym} -360 200 0 0 {name=p6 lab=prescale[12]}
C {devices/ipin.sym} -360 240 0 0 {name=p7 lab=prescale[11]}
C {devices/ipin.sym} -360 280 0 0 {name=p8 lab=prescale[10]}
C {devices/ipin.sym} -360 320 0 0 {name=p9 lab=prescale[9]}
C {devices/ipin.sym} -360 360 0 0 {name=p10 lab=prescale[8]}
C {devices/ipin.sym} -360 400 0 0 {name=p11 lab=prescale[7]}
C {devices/ipin.sym} -360 440 0 0 {name=p12 lab=prescale[6]}
C {devices/ipin.sym} -360 480 0 0 {name=p13 lab=prescale[5]}
C {devices/ipin.sym} -360 520 0 0 {name=p14 lab=prescale[4]}
C {devices/ipin.sym} -360 560 0 0 {name=p15 lab=prescale[3]}
C {devices/ipin.sym} -360 600 0 0 {name=p16 lab=prescale[2]}
C {devices/ipin.sym} -360 640 0 0 {name=p17 lab=prescale[1]}
C {devices/ipin.sym} -360 680 0 0 {name=p18 lab=prescale[0]}
C {devices/ipin.sym} -360 720 0 0 {name=p19 lab=cmd_valid}
C {devices/ipin.sym} -360 760 0 0 {name=p20 lab=cmd_start}
C {devices/ipin.sym} -360 800 0 0 {name=p21 lab=cmd_stop}
C {devices/ipin.sym} -360 840 0 0 {name=p22 lab=cmd_write}
C {devices/ipin.sym} -360 880 0 0 {name=p23 lab=cmd_read}
C {devices/ipin.sym} -360 920 0 0 {name=p24 lab=cmd_nack}
C {devices/ipin.sym} -360 960 0 0 {name=p25 lab=tx_data[7]}
C {devices/ipin.sym} -360 1000 0 0 {name=p26 lab=tx_data[6]}
C {devices/ipin.sym} -360 1040 0 0 {name=p27 lab=tx_data[5]}
C {devices/ipin.sym} -360 1080 0 0 {name=p28 lab=tx_data[4]}
C {devices/ipin.sym} -360 1120 0 0 {name=p29 lab=tx_data[3]}
C {devices/ipin.sym} -360 1160 0 0 {name=p30 lab=tx_data[2]}
C {devices/ipin.sym} -360 1200 0 0 {name=p31 lab=tx_data[1]}
C {devices/ipin.sym} -360 1240 0 0 {name=p32 lab=tx_data[0]}
C {devices/opin.sym} 10040 0 0 0 {name=p33 lab=rx_data[7]}
C {devices/opin.sym} 10040 40 0 0 {name=p34 lab=rx_data[6]}
C {devices/opin.sym} 10040 80 0 0 {name=p35 lab=rx_data[5]}
C {devices/opin.sym} 10040 120 0 0 {name=p36 lab=rx_data[4]}
C {devices/opin.sym} 10040 160 0 0 {name=p37 lab=rx_data[3]}
C {devices/opin.sym} 10040 200 0 0 {name=p38 lab=rx_data[2]}
C {devices/opin.sym} 10040 240 0 0 {name=p39 lab=rx_data[1]}
C {devices/opin.sym} 10040 280 0 0 {name=p40 lab=rx_data[0]}
C {devices/opin.sym} 10040 320 0 0 {name=p41 lab=rx_nack}
C {devices/opin.sym} 10040 360 0 0 {name=p42 lab=busy}
C {devices/opin.sym} 10040 400 0 0 {name=p43 lab=done}
C {devices/opin.sym} 10040 440 0 0 {name=p44 lab=arb_lost}
C {devices/ipin.sym} -360 1280 0 0 {name=p45 lab=scl_i}
C {devices/opin.sym} 10040 480 0 0 {name=p46 lab=scl_o_en}
C {devices/ipin.sym} -360 1320 0 0 {name=p47 lab=sda_i}
C {devices/opin.sym} 10040 520 0 0 {name=p48 lab=sda_o_en}
C {devices/iopin.sym} 10040 560 0 0 {name=p49 lab=VPWR}
C {devices/iopin.sym} 10040 600 0 0 {name=p50 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 260 30 0 0 {name=x_472_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 30 0 0 {name=x_473_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1300 30 0 0 {name=x_474_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1820 30 0 0 {name=x_475_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2340 30 0 0 {name=x_476_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2860 30 0 0 {name=x_477_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3380 30 0 0 {name=x_478_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3900 30 0 0 {name=x_479_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4420 30 0 0 {name=x_480_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4940 30 0 0 {name=x_481_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5460 30 0 0 {name=x_482_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5980 30 0 0 {name=x_483_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6500 30 0 0 {name=x_484_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7020 30 0 0 {name=x_485_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7540 30 0 0 {name=x_486_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8060 30 0 0 {name=x_487_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8580 30 0 0 {name=x_488_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9100 30 0 0 {name=x_492_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9620 30 0 0 {name=x_493_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 260 170 0 0 {name=x_494_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 170 0 0 {name=x_495_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1300 170 0 0 {name=x_496_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1820 170 0 0 {name=x_497_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2340 170 0 0 {name=x_498_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2860 170 0 0 {name=x_499_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3380 170 0 0 {name=x_500_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3900 170 0 0 {name=x_501_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4420 170 0 0 {name=x_502_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4940 170 0 0 {name=x_503_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5460 170 0 0 {name=x_504_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5980 170 0 0 {name=x_505_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6500 170 0 0 {name=x_506_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7020 170 0 0 {name=x_507_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7540 170 0 0 {name=x_508_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8060 170 0 0 {name=x_509_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8580 170 0 0 {name=x_510_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9100 170 0 0 {name=x_511_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9620 170 0 0 {name=x_512_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 260 310 0 0 {name=x_513_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 310 0 0 {name=x_518_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1300 310 0 0 {name=x_519_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1820 310 0 0 {name=x_520_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2340 310 0 0 {name=x_521_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2860 310 0 0 {name=x_522_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3380 310 0 0 {name=x_523_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3900 310 0 0 {name=x_524_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4420 310 0 0 {name=x_525_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4940 310 0 0 {name=x_526_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5460 310 0 0 {name=x_527_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5980 310 0 0 {name=x_528_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6500 310 0 0 {name=x_529_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7020 310 0 0 {name=x_530_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7540 310 0 0 {name=x_531_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8060 310 0 0 {name=x_532_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8580 310 0 0 {name=x_533_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9100 310 0 0 {name=x_534_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9620 310 0 0 {name=x_535_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 260 450 0 0 {name=x_536_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 450 0 0 {name=x_537_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 1300 450 0 0 {name=x_489_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 1820 450 0 0 {name=x_490_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 2340 450 0 0 {name=x_491_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 2860 450 0 0 {name=x_514_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 3380 450 0 0 {name=x_515_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 3900 450 0 0 {name=x_516_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 4420 450 0 0 {name=x_517_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 210 740 0 0 {name=xload_slew60 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 730 740 0 0 {name=xload_slew62 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 1250 740 0 0 {name=xload_slew64 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 1770 740 0 0 {name=xload_slew66 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 2290 740 0 0 {name=xload_slew68 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 2810 740 0 0 {name=xwire70 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3330 740 0 0 {name=xfanout57 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3850 740 0 0 {name=xfanout58 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4370 740 0 0 {name=xmax_cap50 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4890 740 0 0 {name=xmax_cap51 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5410 740 0 0 {name=xmax_cap53 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5930 740 0 0 {name=xmax_cap55 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6450 740 0 0 {name=xoutput34 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6970 740 0 0 {name=xoutput35 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7490 740 0 0 {name=xoutput36 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8010 740 0 0 {name=xoutput37 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8530 740 0 0 {name=xoutput38 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9050 740 0 0 {name=xoutput39 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9570 740 0 0 {name=xoutput40 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 210 860 0 0 {name=xoutput41 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 730 860 0 0 {name=xoutput42 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1250 860 0 0 {name=xoutput43 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1770 860 0 0 {name=xoutput44 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2290 860 0 0 {name=xoutput45 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2810 860 0 0 {name=xoutput46 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3330 860 0 0 {name=xoutput47 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 3850 860 0 0 {name=xclkload0 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4370 860 0 0 {name=xclkload1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4890 860 0 0 {name=xclkload2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5410 860 0 0 {name=xclkload3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5930 860 0 0 {name=xclkload4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 6450 860 0 0 {name=xclkload5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 6970 860 0 0 {name=xmax_cap54 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 7490 860 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 8010 860 0 0 {name=xclkbuf_3_0__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 8530 860 0 0 {name=xclkbuf_3_1__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 9050 860 0 0 {name=xclkbuf_3_2__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 9570 860 0 0 {name=xclkbuf_3_3__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 210 980 0 0 {name=xclkbuf_3_4__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 730 980 0 0 {name=xclkbuf_3_5__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 1250 980 0 0 {name=xclkbuf_3_6__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 1770 980 0 0 {name=xclkbuf_3_7__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 980 0 0 {name=xfanout48 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 980 0 0 {name=xfanout49 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 980 0 0 {name=xfanout56 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 980 0 0 {name=xfanout59 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 980 0 0 {name=xfanout61 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 980 0 0 {name=xfanout63 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 980 0 0 {name=xfanout65 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 980 0 0 {name=xfanout67 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 980 0 0 {name=xfanout69 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 980 0 0 {name=xfanout71 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 980 0 0 {name=xfanout72 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8010 980 0 0 {name=xhold73 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8530 980 0 0 {name=xhold74 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9050 980 0 0 {name=xhold75 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9570 980 0 0 {name=xhold76 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 1100 0 0 {name=xhold77 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 1100 0 0 {name=xhold78 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 1100 0 0 {name=xhold79 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 1100 0 0 {name=xhold80 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 1100 0 0 {name=xhold81 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 1100 0 0 {name=xhold82 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 1100 0 0 {name=xhold83 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1100 0 0 {name=xhold84 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1100 0 0 {name=xhold85 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 1100 0 0 {name=xhold86 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 1100 0 0 {name=xhold87 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 1100 0 0 {name=xhold88 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 1100 0 0 {name=xhold89 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 1100 0 0 {name=xhold90 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 1100 0 0 {name=xhold91 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8010 1100 0 0 {name=xhold92 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8530 1100 0 0 {name=xhold93 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9050 1100 0 0 {name=xhold94 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9570 1100 0 0 {name=xhold95 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 1220 0 0 {name=xhold96 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 1220 0 0 {name=xhold97 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 1220 0 0 {name=xhold98 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 1220 0 0 {name=xhold99 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 1220 0 0 {name=xhold100 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 1220 0 0 {name=xhold101 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 1220 0 0 {name=xhold102 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1220 0 0 {name=xhold103 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1220 0 0 {name=xhold104 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 1220 0 0 {name=xhold105 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 1220 0 0 {name=xhold106 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 1220 0 0 {name=xhold107 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 1220 0 0 {name=xhold108 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 1220 0 0 {name=xhold109 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 1220 0 0 {name=xhold110 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8010 1220 0 0 {name=xhold111 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8530 1220 0 0 {name=xhold112 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9050 1220 0 0 {name=xhold113 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9570 1220 0 0 {name=xhold114 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 1340 0 0 {name=xhold115 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 1340 0 0 {name=xhold116 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 1340 0 0 {name=xhold117 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 1340 0 0 {name=xhold118 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 1340 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 1340 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 1340 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1340 0 0 {name=xinput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1340 0 0 {name=xinput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 1340 0 0 {name=xinput6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 1340 0 0 {name=xinput7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 1340 0 0 {name=xinput8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 1340 0 0 {name=xinput9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 1340 0 0 {name=xinput10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 1340 0 0 {name=xinput11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8010 1340 0 0 {name=xinput12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8530 1340 0 0 {name=xinput13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9050 1340 0 0 {name=xinput14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9570 1340 0 0 {name=xinput15 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 1460 0 0 {name=xinput16 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 1460 0 0 {name=xinput17 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 1460 0 0 {name=xinput18 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 1460 0 0 {name=xinput19 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 1460 0 0 {name=xinput20 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 1460 0 0 {name=xinput21 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 1460 0 0 {name=xinput22 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1460 0 0 {name=xinput23 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1460 0 0 {name=xinput24 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 1460 0 0 {name=xinput25 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 1460 0 0 {name=xinput26 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 1460 0 0 {name=xinput27 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 1460 0 0 {name=xinput28 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 1460 0 0 {name=xinput29 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 1460 0 0 {name=xinput30 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8010 1460 0 0 {name=xinput31 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8530 1460 0 0 {name=xinput32 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9050 1460 0 0 {name=xinput33 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlymetal6s2s_1.sym} 9570 1460 0 0 {name=xwire52 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 250 1790 0 0 {name=x_264_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 770 1790 0 0 {name=x_277_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 1290 1790 0 0 {name=x_278_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 1810 1790 0 0 {name=x_280_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2oi_2.sym} 2330 1790 0 0 {name=x_330_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21bo_2.sym} 2850 1770 0 0 {name=x_333_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21bo_2.sym} 3370 1770 0 0 {name=x_463_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21boi_2.sym} 3890 1770 0 0 {name=x_269_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21boi_2.sym} 4410 1770 0 0 {name=x_380_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 4930 1770 0 0 {name=x_296_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 5450 1770 0 0 {name=x_298_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 5970 1770 0 0 {name=x_301_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 6490 1770 0 0 {name=x_311_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 7010 1770 0 0 {name=x_341_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 7530 1770 0 0 {name=x_389_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 8050 1770 0 0 {name=x_407_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 8570 1770 0 0 {name=x_417_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 9090 1770 0 0 {name=x_289_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 9610 1770 0 0 {name=x_293_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 250 2030 0 0 {name=x_295_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 770 2030 0 0 {name=x_396_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 1290 2030 0 0 {name=x_401_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 1810 2050 0 0 {name=x_316_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2330 2050 0 0 {name=x_439_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2850 2050 0 0 {name=x_468_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 3370 2050 0 0 {name=x_270_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 3890 2050 0 0 {name=x_271_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 4410 2050 0 0 {name=x_322_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 4930 2050 0 0 {name=x_323_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 5450 2050 0 0 {name=x_328_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 5970 2050 0 0 {name=x_329_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 6490 2050 0 0 {name=x_369_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 7010 2050 0 0 {name=x_377_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 7530 2050 0 0 {name=x_385_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 8050 2070 0 0 {name=x_324_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 8570 2070 0 0 {name=x_326_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 9090 2070 0 0 {name=x_410_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 9610 2050 0 0 {name=x_256_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 250 2310 0 0 {name=x_312_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 770 2310 0 0 {name=x_457_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 1290 2310 0 0 {name=x_458_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211oi_2.sym} 1810 2310 0 0 {name=x_415_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 2330 2330 0 0 {name=x_258_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 2850 2330 0 0 {name=x_391_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2111o_2.sym} 3370 2330 0 0 {name=x_276_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2111o_2.sym} 3890 2330 0 0 {name=x_287_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2111o_2.sym} 4410 2330 0 0 {name=x_381_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2111oi_4.sym} 4930 2330 0 0 {name=x_405_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5430 2270 0 0 {name=x_317_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5950 2270 0 0 {name=x_319_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 6470 2270 0 0 {name=x_362_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 6990 2270 0 0 {name=x_372_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 7510 2270 0 0 {name=x_398_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 8030 2270 0 0 {name=x_403_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 8550 2270 0 0 {name=x_255_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 9070 2270 0 0 {name=x_272_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 9590 2270 0 0 {name=x_273_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 230 2530 0 0 {name=x_275_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 750 2530 0 0 {name=x_282_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 1270 2530 0 0 {name=x_283_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 1790 2530 0 0 {name=x_284_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 2310 2530 0 0 {name=x_285_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 2830 2530 0 0 {name=x_337_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 3350 2530 0 0 {name=x_465_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 3870 2550 0 0 {name=x_321_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 4390 2550 0 0 {name=x_340_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 4910 2550 0 0 {name=x_342_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 5430 2550 0 0 {name=x_349_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 5950 2550 0 0 {name=x_358_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 6470 2550 0 0 {name=x_359_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 6990 2550 0 0 {name=x_367_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 7510 2550 0 0 {name=x_368_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 8030 2550 0 0 {name=x_376_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 8550 2550 0 0 {name=x_379_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 9070 2550 0 0 {name=x_412_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 9590 2550 0 0 {name=x_467_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 230 2810 0 0 {name=x_470_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 750 2810 0 0 {name=x_343_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 1270 2810 0 0 {name=x_346_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 1790 2810 0 0 {name=x_352_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 2310 2810 0 0 {name=x_355_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 2830 2810 0 0 {name=x_361_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 3350 2810 0 0 {name=x_364_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 3870 2810 0 0 {name=x_370_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 4390 2810 0 0 {name=x_373_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 4910 2810 0 0 {name=x_390_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 5430 2810 0 0 {name=x_441_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 5950 2810 0 0 {name=x_443_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 6470 2830 0 0 {name=x_263_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 6990 2830 0 0 {name=x_344_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 7510 2830 0 0 {name=x_353_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 8030 2830 0 0 {name=x_445_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4b_2.sym} 8550 2830 0 0 {name=x_268_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4b_2.sym} 9070 2830 0 0 {name=x_384_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 9570 2780 0 0 {name=x_236_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 210 3040 0 0 {name=x_237_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 730 3040 0 0 {name=x_238_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1250 3040 0 0 {name=x_239_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1770 3040 0 0 {name=x_240_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2290 3040 0 0 {name=x_241_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2810 3040 0 0 {name=x_242_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3330 3040 0 0 {name=x_243_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3850 3040 0 0 {name=x_244_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4370 3040 0 0 {name=x_245_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4890 3040 0 0 {name=x_246_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5410 3040 0 0 {name=x_247_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5930 3040 0 0 {name=x_248_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6450 3040 0 0 {name=x_249_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6970 3040 0 0 {name=x_250_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7490 3040 0 0 {name=x_314_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8010 3050 0 0 {name=x_382_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8530 3050 0 0 {name=x_418_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9050 3050 0 0 {name=x_419_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9570 3050 0 0 {name=x_420_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 210 3310 0 0 {name=x_421_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 730 3310 0 0 {name=x_422_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1250 3310 0 0 {name=x_423_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1770 3310 0 0 {name=x_424_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2290 3310 0 0 {name=x_425_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2810 3310 0 0 {name=x_426_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3330 3310 0 0 {name=x_427_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3850 3310 0 0 {name=x_428_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4370 3310 0 0 {name=x_429_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4890 3310 0 0 {name=x_430_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5410 3310 0 0 {name=x_431_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5930 3310 0 0 {name=x_432_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6450 3310 0 0 {name=x_433_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6970 3310 0 0 {name=x_435_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7490 3310 0 0 {name=x_436_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8010 3310 0 0 {name=x_440_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8530 3310 0 0 {name=x_442_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9050 3310 0 0 {name=x_444_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9570 3310 0 0 {name=x_446_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 210 3570 0 0 {name=x_447_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 730 3570 0 0 {name=x_448_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1250 3570 0 0 {name=x_449_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1770 3570 0 0 {name=x_450_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2290 3570 0 0 {name=x_451_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2810 3570 0 0 {name=x_452_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3330 3570 0 0 {name=x_453_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3850 3570 0 0 {name=x_456_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4370 3570 0 0 {name=x_461_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4890 3570 0 0 {name=x_462_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5410 3570 0 0 {name=x_471_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5950 3570 0 0 {name=x_266_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 6470 3570 0 0 {name=x_297_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 6990 3570 0 0 {name=x_305_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 7510 3570 0 0 {name=x_309_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 8030 3570 0 0 {name=x_320_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 8550 3570 0 0 {name=x_339_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 9070 3570 0 0 {name=x_347_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 9590 3570 0 0 {name=x_351_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 230 3830 0 0 {name=x_356_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 750 3830 0 0 {name=x_360_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 1270 3830 0 0 {name=x_365_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 1790 3830 0 0 {name=x_375_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 2310 3830 0 0 {name=x_404_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 2830 3830 0 0 {name=x_409_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 3350 3830 0 0 {name=x_454_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 3870 3830 0 0 {name=x_259_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 4390 3830 0 0 {name=x_260_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 4910 3830 0 0 {name=x_261_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 5430 3830 0 0 {name=x_262_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 5950 3830 0 0 {name=x_265_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 6470 3850 0 0 {name=x_378_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 6990 3850 0 0 {name=x_469_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 7510 3830 0 0 {name=x_274_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 8030 3830 0 0 {name=x_281_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 8550 3830 0 0 {name=x_288_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 9070 3830 0 0 {name=x_291_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 9590 3830 0 0 {name=x_313_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 230 4090 0 0 {name=x_315_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 750 4090 0 0 {name=x_335_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1270 4090 0 0 {name=x_350_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1790 4090 0 0 {name=x_383_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2310 4090 0 0 {name=x_388_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2830 4090 0 0 {name=x_395_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3350 4090 0 0 {name=x_400_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3870 4090 0 0 {name=x_406_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4390 4090 0 0 {name=x_437_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4910 4090 0 0 {name=x_464_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3_2.sym} 5430 4110 0 0 {name=x_252_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3_2.sym} 5950 4110 0 0 {name=x_307_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3_2.sym} 6470 4110 0 0 {name=x_318_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3_2.sym} 6990 4110 0 0 {name=x_336_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3_4.sym} 7510 4110 0 0 {name=x_254_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3b_2.sym} 8030 4110 0 0 {name=x_304_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 8570 4130 0 0 {name=x_294_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 9090 4130 0 0 {name=x_416_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 9610 4110 0 0 {name=x_300_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 250 4370 0 0 {name=x_327_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 770 4370 0 0 {name=x_397_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 1290 4370 0 0 {name=x_402_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 1810 4370 0 0 {name=x_408_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 2330 4370 0 0 {name=x_302_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 2850 4370 0 0 {name=x_413_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 3370 4370 0 0 {name=x_292_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 3890 4370 0 0 {name=x_325_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 4410 4370 0 0 {name=x_438_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 4930 4390 0 0 {name=x_257_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 5450 4390 0 0 {name=x_392_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 5970 4390 0 0 {name=x_466_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22ai_2.sym} 6490 4390 0 0 {name=x_393_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o31a_2.sym} 7010 4390 0 0 {name=x_331_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 7530 4390 0 0 {name=x_387_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 8050 4390 0 0 {name=x_411_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 8570 4390 0 0 {name=x_414_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 9090 4390 0 0 {name=x_459_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211ai_2.sym} 9610 4390 0 0 {name=x_334_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2111a_2.sym} 250 4670 0 0 {name=x_460_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 750 4610 0 0 {name=x_267_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 1270 4610 0 0 {name=x_290_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 1790 4610 0 0 {name=x_299_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 2310 4610 0 0 {name=x_303_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 2830 4610 0 0 {name=x_306_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 3350 4610 0 0 {name=x_338_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 3870 4610 0 0 {name=x_345_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4390 4610 0 0 {name=x_348_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4910 4610 0 0 {name=x_354_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5430 4610 0 0 {name=x_357_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5950 4610 0 0 {name=x_363_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 6470 4610 0 0 {name=x_366_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 6990 4610 0 0 {name=x_371_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 7510 4610 0 0 {name=x_374_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 8030 4630 0 0 {name=x_253_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 8550 4630 0 0 {name=x_279_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 9070 4630 0 0 {name=x_308_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 9590 4630 0 0 {name=x_386_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 230 4890 0 0 {name=x_434_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 750 4890 0 0 {name=x_251_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 1270 4910 0 0 {name=x_286_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 1790 4910 0 0 {name=x_332_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 2310 4910 0 0 {name=x_455_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4bb_2.sym} 2830 4910 0 0 {name=x_310_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 3350 4870 0 0 {name=x_394_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 3870 4870 0 0 {name=x_399_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 170 10 0 0 {name=l1 lab=clknet_3_4__leaf_clk}
C {devices/lab_pin.sym} 170 30 0 0 {name=l2 lab=_029_}
C {devices/lab_pin.sym} 170 50 0 0 {name=l3 lab=net68}
C {devices/lab_pin.sym} 350 10 0 1 {name=l4 lab=bitn_0_}
C {devices/lab_pin.sym} 690 10 0 0 {name=l5 lab=clknet_3_4__leaf_clk}
C {devices/lab_pin.sym} 690 30 0 0 {name=l6 lab=_030_}
C {devices/lab_pin.sym} 690 50 0 0 {name=l7 lab=net65}
C {devices/lab_pin.sym} 870 10 0 1 {name=l8 lab=bitn_1_}
C {devices/lab_pin.sym} 1210 10 0 0 {name=l9 lab=clknet_3_5__leaf_clk}
C {devices/lab_pin.sym} 1210 30 0 0 {name=l10 lab=_031_}
C {devices/lab_pin.sym} 1210 50 0 0 {name=l11 lab=net66}
C {devices/lab_pin.sym} 1390 10 0 1 {name=l12 lab=bitn_2_}
C {devices/lab_pin.sym} 1730 10 0 0 {name=l13 lab=clknet_3_6__leaf_clk}
C {devices/lab_pin.sym} 1730 30 0 0 {name=l14 lab=_032_}
C {devices/lab_pin.sym} 1730 50 0 0 {name=l15 lab=net68}
C {devices/lab_pin.sym} 1910 10 0 1 {name=l16 lab=bitn_3_}
C {devices/lab_pin.sym} 2250 10 0 0 {name=l17 lab=clknet_3_4__leaf_clk}
C {devices/lab_pin.sym} 2250 30 0 0 {name=l18 lab=_033_}
C {devices/lab_pin.sym} 2250 50 0 0 {name=l19 lab=net68}
C {devices/lab_pin.sym} 2430 10 0 1 {name=l20 lab=sr_0_}
C {devices/lab_pin.sym} 2770 10 0 0 {name=l21 lab=clknet_3_4__leaf_clk}
C {devices/lab_pin.sym} 2770 30 0 0 {name=l22 lab=_034_}
C {devices/lab_pin.sym} 2770 50 0 0 {name=l23 lab=net68}
C {devices/lab_pin.sym} 2950 10 0 1 {name=l24 lab=sr_1_}
C {devices/lab_pin.sym} 3290 10 0 0 {name=l25 lab=clknet_3_1__leaf_clk}
C {devices/lab_pin.sym} 3290 30 0 0 {name=l26 lab=_035_}
C {devices/lab_pin.sym} 3290 50 0 0 {name=l27 lab=net67}
C {devices/lab_pin.sym} 3470 10 0 1 {name=l28 lab=sr_2_}
C {devices/lab_pin.sym} 3810 10 0 0 {name=l29 lab=clknet_3_1__leaf_clk}
C {devices/lab_pin.sym} 3810 30 0 0 {name=l30 lab=_036_}
C {devices/lab_pin.sym} 3810 50 0 0 {name=l31 lab=net67}
C {devices/lab_pin.sym} 3990 10 0 1 {name=l32 lab=sr_3_}
C {devices/lab_pin.sym} 4330 10 0 0 {name=l33 lab=clknet_3_1__leaf_clk}
C {devices/lab_pin.sym} 4330 30 0 0 {name=l34 lab=_037_}
C {devices/lab_pin.sym} 4330 50 0 0 {name=l35 lab=net67}
C {devices/lab_pin.sym} 4510 10 0 1 {name=l36 lab=sr_4_}
C {devices/lab_pin.sym} 4850 10 0 0 {name=l37 lab=clknet_3_3__leaf_clk}
C {devices/lab_pin.sym} 4850 30 0 0 {name=l38 lab=_038_}
C {devices/lab_pin.sym} 4850 50 0 0 {name=l39 lab=net62}
C {devices/lab_pin.sym} 5030 10 0 1 {name=l40 lab=sr_5_}
C {devices/lab_pin.sym} 5370 10 0 0 {name=l41 lab=clknet_3_3__leaf_clk}
C {devices/lab_pin.sym} 5370 30 0 0 {name=l42 lab=_039_}
C {devices/lab_pin.sym} 5370 50 0 0 {name=l43 lab=net69}
C {devices/lab_pin.sym} 5550 10 0 1 {name=l44 lab=sr_6_}
C {devices/lab_pin.sym} 5890 10 0 0 {name=l45 lab=clknet_3_7__leaf_clk}
C {devices/lab_pin.sym} 5890 30 0 0 {name=l46 lab=_040_}
C {devices/lab_pin.sym} 5890 50 0 0 {name=l47 lab=net70}
C {devices/lab_pin.sym} 6070 10 0 1 {name=l48 lab=sr_7_}
C {devices/lab_pin.sym} 6410 10 0 0 {name=l49 lab=clknet_3_1__leaf_clk}
C {devices/lab_pin.sym} 6410 30 0 0 {name=l50 lab=_041_}
C {devices/lab_pin.sym} 6410 50 0 0 {name=l51 lab=net68}
C {devices/lab_pin.sym} 6590 10 0 1 {name=l52 lab=rbit}
C {devices/lab_pin.sym} 6930 10 0 0 {name=l53 lab=clknet_3_2__leaf_clk}
C {devices/lab_pin.sym} 6930 30 0 0 {name=l54 lab=_042_}
C {devices/lab_pin.sym} 6930 50 0 0 {name=l55 lab=net59}
C {devices/lab_pin.sym} 7110 10 0 1 {name=l56 lab=f_stop}
C {devices/lab_pin.sym} 7450 10 0 0 {name=l57 lab=clknet_3_1__leaf_clk}
C {devices/lab_pin.sym} 7450 30 0 0 {name=l58 lab=_043_}
C {devices/lab_pin.sym} 7450 50 0 0 {name=l59 lab=net62}
C {devices/lab_pin.sym} 7630 10 0 1 {name=l60 lab=f_write}
C {devices/lab_pin.sym} 7970 10 0 0 {name=l61 lab=clknet_3_0__leaf_clk}
C {devices/lab_pin.sym} 7970 30 0 0 {name=l62 lab=_044_}
C {devices/lab_pin.sym} 7970 50 0 0 {name=l63 lab=net62}
C {devices/lab_pin.sym} 8150 10 0 1 {name=l64 lab=f_read}
C {devices/lab_pin.sym} 8490 10 0 0 {name=l65 lab=clknet_3_2__leaf_clk}
C {devices/lab_pin.sym} 8490 30 0 0 {name=l66 lab=_045_}
C {devices/lab_pin.sym} 8490 50 0 0 {name=l67 lab=net60}
C {devices/lab_pin.sym} 8670 10 0 1 {name=l68 lab=f_nack}
C {devices/lab_pin.sym} 9010 10 0 0 {name=l69 lab=clknet_3_1__leaf_clk}
C {devices/lab_pin.sym} 9010 30 0 0 {name=l70 lab=_026_}
C {devices/lab_pin.sym} 9010 50 0 0 {name=l71 lab=net62}
C {devices/lab_pin.sym} 9190 10 0 1 {name=l72 lab=state_1_}
C {devices/lab_pin.sym} 9530 10 0 0 {name=l73 lab=clknet_3_3__leaf_clk}
C {devices/lab_pin.sym} 9530 30 0 0 {name=l74 lab=_027_}
C {devices/lab_pin.sym} 9530 50 0 0 {name=l75 lab=net62}
C {devices/lab_pin.sym} 9710 10 0 1 {name=l76 lab=state_2_}
C {devices/lab_pin.sym} 170 150 0 0 {name=l77 lab=clknet_3_0__leaf_clk}
C {devices/lab_pin.sym} 170 170 0 0 {name=l78 lab=_028_}
C {devices/lab_pin.sym} 170 190 0 0 {name=l79 lab=net62}
C {devices/lab_pin.sym} 350 150 0 1 {name=l80 lab=state_3_}
C {devices/lab_pin.sym} 690 150 0 0 {name=l81 lab=clknet_3_7__leaf_clk}
C {devices/lab_pin.sym} 690 170 0 0 {name=l82 lab=_016_}
C {devices/lab_pin.sym} 690 190 0 0 {name=l83 lab=net70}
C {devices/lab_pin.sym} 870 150 0 1 {name=l84 lab=net36}
C {devices/lab_pin.sym} 1210 150 0 0 {name=l85 lab=clknet_3_6__leaf_clk}
C {devices/lab_pin.sym} 1210 170 0 0 {name=l86 lab=_020_}
C {devices/lab_pin.sym} 1210 190 0 0 {name=l87 lab=net70}
C {devices/lab_pin.sym} 1390 150 0 1 {name=l88 lab=net46}
C {devices/lab_pin.sym} 1730 150 0 0 {name=l89 lab=clknet_3_7__leaf_clk}
C {devices/lab_pin.sym} 1730 170 0 0 {name=l90 lab=_024_}
C {devices/lab_pin.sym} 1730 190 0 0 {name=l91 lab=net70}
C {devices/lab_pin.sym} 1910 150 0 1 {name=l92 lab=net47}
C {devices/lab_pin.sym} 2250 150 0 0 {name=l93 lab=clknet_3_4__leaf_clk}
C {devices/lab_pin.sym} 2250 170 0 0 {name=l94 lab=_000_}
C {devices/lab_pin.sym} 2250 190 0 0 {name=l95 lab=net67}
C {devices/lab_pin.sym} 2430 150 0 1 {name=l96 lab=cnt_0_}
C {devices/lab_pin.sym} 2770 150 0 0 {name=l97 lab=clknet_3_4__leaf_clk}
C {devices/lab_pin.sym} 2770 170 0 0 {name=l98 lab=_007_}
C {devices/lab_pin.sym} 2770 190 0 0 {name=l99 lab=net68}
C {devices/lab_pin.sym} 2950 150 0 1 {name=l100 lab=cnt_1_}
C {devices/lab_pin.sym} 3290 150 0 0 {name=l101 lab=clknet_3_4__leaf_clk}
C {devices/lab_pin.sym} 3290 170 0 0 {name=l102 lab=_008_}
C {devices/lab_pin.sym} 3290 190 0 0 {name=l103 lab=net64}
C {devices/lab_pin.sym} 3470 150 0 1 {name=l104 lab=cnt_2_}
C {devices/lab_pin.sym} 3810 150 0 0 {name=l105 lab=clknet_3_0__leaf_clk}
C {devices/lab_pin.sym} 3810 170 0 0 {name=l106 lab=_009_}
C {devices/lab_pin.sym} 3810 190 0 0 {name=l107 lab=net64}
C {devices/lab_pin.sym} 3990 150 0 1 {name=l108 lab=cnt_3_}
C {devices/lab_pin.sym} 4330 150 0 0 {name=l109 lab=clknet_3_0__leaf_clk}
C {devices/lab_pin.sym} 4330 170 0 0 {name=l110 lab=_010_}
C {devices/lab_pin.sym} 4330 190 0 0 {name=l111 lab=net63}
C {devices/lab_pin.sym} 4510 150 0 1 {name=l112 lab=cnt_4_}
C {devices/lab_pin.sym} 4850 150 0 0 {name=l113 lab=clknet_3_0__leaf_clk}
C {devices/lab_pin.sym} 4850 170 0 0 {name=l114 lab=_011_}
C {devices/lab_pin.sym} 4850 190 0 0 {name=l115 lab=net63}
C {devices/lab_pin.sym} 5030 150 0 1 {name=l116 lab=cnt_5_}
C {devices/lab_pin.sym} 5370 150 0 0 {name=l117 lab=clknet_3_4__leaf_clk}
C {devices/lab_pin.sym} 5370 170 0 0 {name=l118 lab=_012_}
C {devices/lab_pin.sym} 5370 190 0 0 {name=l119 lab=net64}
C {devices/lab_pin.sym} 5550 150 0 1 {name=l120 lab=cnt_6_}
C {devices/lab_pin.sym} 5890 150 0 0 {name=l121 lab=clknet_3_4__leaf_clk}
C {devices/lab_pin.sym} 5890 170 0 0 {name=l122 lab=_013_}
C {devices/lab_pin.sym} 5890 190 0 0 {name=l123 lab=net64}
C {devices/lab_pin.sym} 6070 150 0 1 {name=l124 lab=cnt_7_}
C {devices/lab_pin.sym} 6410 150 0 0 {name=l125 lab=clknet_3_0__leaf_clk}
C {devices/lab_pin.sym} 6410 170 0 0 {name=l126 lab=_014_}
C {devices/lab_pin.sym} 6410 190 0 0 {name=l127 lab=net64}
C {devices/lab_pin.sym} 6590 150 0 1 {name=l128 lab=cnt_8_}
C {devices/lab_pin.sym} 6930 150 0 0 {name=l129 lab=clknet_3_1__leaf_clk}
C {devices/lab_pin.sym} 6930 170 0 0 {name=l130 lab=_015_}
C {devices/lab_pin.sym} 6930 190 0 0 {name=l131 lab=net64}
C {devices/lab_pin.sym} 7110 150 0 1 {name=l132 lab=cnt_9_}
C {devices/lab_pin.sym} 7450 150 0 0 {name=l133 lab=clknet_3_1__leaf_clk}
C {devices/lab_pin.sym} 7450 170 0 0 {name=l134 lab=_001_}
C {devices/lab_pin.sym} 7450 190 0 0 {name=l135 lab=net64}
C {devices/lab_pin.sym} 7630 150 0 1 {name=l136 lab=cnt_10_}
C {devices/lab_pin.sym} 7970 150 0 0 {name=l137 lab=clknet_3_0__leaf_clk}
C {devices/lab_pin.sym} 7970 170 0 0 {name=l138 lab=_002_}
C {devices/lab_pin.sym} 7970 190 0 0 {name=l139 lab=net64}
C {devices/lab_pin.sym} 8150 150 0 1 {name=l140 lab=cnt_11_}
C {devices/lab_pin.sym} 8490 150 0 0 {name=l141 lab=clknet_3_0__leaf_clk}
C {devices/lab_pin.sym} 8490 170 0 0 {name=l142 lab=_003_}
C {devices/lab_pin.sym} 8490 190 0 0 {name=l143 lab=net72}
C {devices/lab_pin.sym} 8670 150 0 1 {name=l144 lab=cnt_12_}
C {devices/lab_pin.sym} 9010 150 0 0 {name=l145 lab=clknet_3_2__leaf_clk}
C {devices/lab_pin.sym} 9010 170 0 0 {name=l146 lab=_004_}
C {devices/lab_pin.sym} 9010 190 0 0 {name=l147 lab=net59}
C {devices/lab_pin.sym} 9190 150 0 1 {name=l148 lab=cnt_13_}
C {devices/lab_pin.sym} 9530 150 0 0 {name=l149 lab=clknet_3_0__leaf_clk}
C {devices/lab_pin.sym} 9530 170 0 0 {name=l150 lab=_005_}
C {devices/lab_pin.sym} 9530 190 0 0 {name=l151 lab=net59}
C {devices/lab_pin.sym} 9710 150 0 1 {name=l152 lab=cnt_14_}
C {devices/lab_pin.sym} 170 290 0 0 {name=l153 lab=clknet_3_2__leaf_clk}
C {devices/lab_pin.sym} 170 310 0 0 {name=l154 lab=net111}
C {devices/lab_pin.sym} 170 330 0 0 {name=l155 lab=net60}
C {devices/lab_pin.sym} 350 290 0 1 {name=l156 lab=cnt_15_}
C {devices/lab_pin.sym} 690 290 0 0 {name=l157 lab=clknet_3_3__leaf_clk}
C {devices/lab_pin.sym} 690 310 0 0 {name=l158 lab=_017_}
C {devices/lab_pin.sym} 690 330 0 0 {name=l159 lab=net60}
C {devices/lab_pin.sym} 870 290 0 1 {name=l160 lab=scl_cnt_0_}
C {devices/lab_pin.sym} 1210 290 0 0 {name=l161 lab=clknet_3_2__leaf_clk}
C {devices/lab_pin.sym} 1210 310 0 0 {name=l162 lab=_018_}
C {devices/lab_pin.sym} 1210 330 0 0 {name=l163 lab=net61}
C {devices/lab_pin.sym} 1390 290 0 1 {name=l164 lab=scl_cnt_1_}
C {devices/lab_pin.sym} 1730 290 0 0 {name=l165 lab=clknet_3_2__leaf_clk}
C {devices/lab_pin.sym} 1730 310 0 0 {name=l166 lab=_019_}
C {devices/lab_pin.sym} 1730 330 0 0 {name=l167 lab=net61}
C {devices/lab_pin.sym} 1910 290 0 1 {name=l168 lab=scl_cnt_2_}
C {devices/lab_pin.sym} 2250 290 0 0 {name=l169 lab=clknet_3_7__leaf_clk}
C {devices/lab_pin.sym} 2250 310 0 0 {name=l170 lab=_021_}
C {devices/lab_pin.sym} 2250 330 0 0 {name=l171 lab=net70}
C {devices/lab_pin.sym} 2430 290 0 1 {name=l172 lab=sda_cnt_0_}
C {devices/lab_pin.sym} 2770 290 0 0 {name=l173 lab=clknet_3_7__leaf_clk}
C {devices/lab_pin.sym} 2770 310 0 0 {name=l174 lab=net106}
C {devices/lab_pin.sym} 2770 330 0 0 {name=l175 lab=net70}
C {devices/lab_pin.sym} 2950 290 0 1 {name=l176 lab=sda_cnt_1_}
C {devices/lab_pin.sym} 3290 290 0 0 {name=l177 lab=clknet_3_7__leaf_clk}
C {devices/lab_pin.sym} 3290 310 0 0 {name=l178 lab=_023_}
C {devices/lab_pin.sym} 3290 330 0 0 {name=l179 lab=net70}
C {devices/lab_pin.sym} 3470 290 0 1 {name=l180 lab=sda_cnt_2_}
C {devices/lab_pin.sym} 3810 290 0 0 {name=l181 lab=clknet_3_5__leaf_clk}
C {devices/lab_pin.sym} 3810 310 0 0 {name=l182 lab=net91}
C {devices/lab_pin.sym} 3810 330 0 0 {name=l183 lab=net66}
C {devices/lab_pin.sym} 3990 290 0 1 {name=l184 lab=net37}
C {devices/lab_pin.sym} 4330 290 0 0 {name=l185 lab=clknet_3_5__leaf_clk}
C {devices/lab_pin.sym} 4330 310 0 0 {name=l186 lab=net80}
C {devices/lab_pin.sym} 4330 330 0 0 {name=l187 lab=net66}
C {devices/lab_pin.sym} 4510 290 0 1 {name=l188 lab=net38}
C {devices/lab_pin.sym} 4850 290 0 0 {name=l189 lab=clknet_3_5__leaf_clk}
C {devices/lab_pin.sym} 4850 310 0 0 {name=l190 lab=net84}
C {devices/lab_pin.sym} 4850 330 0 0 {name=l191 lab=net66}
C {devices/lab_pin.sym} 5030 290 0 1 {name=l192 lab=net39}
C {devices/lab_pin.sym} 5370 290 0 0 {name=l193 lab=clknet_3_5__leaf_clk}
C {devices/lab_pin.sym} 5370 310 0 0 {name=l194 lab=net78}
C {devices/lab_pin.sym} 5370 330 0 0 {name=l195 lab=net66}
C {devices/lab_pin.sym} 5550 290 0 1 {name=l196 lab=net40}
C {devices/lab_pin.sym} 5890 290 0 0 {name=l197 lab=clknet_3_5__leaf_clk}
C {devices/lab_pin.sym} 5890 310 0 0 {name=l198 lab=net82}
C {devices/lab_pin.sym} 5890 330 0 0 {name=l199 lab=net66}
C {devices/lab_pin.sym} 6070 290 0 1 {name=l200 lab=net41}
C {devices/lab_pin.sym} 6410 290 0 0 {name=l201 lab=clknet_3_5__leaf_clk}
C {devices/lab_pin.sym} 6410 310 0 0 {name=l202 lab=net87}
C {devices/lab_pin.sym} 6410 330 0 0 {name=l203 lab=net66}
C {devices/lab_pin.sym} 6590 290 0 1 {name=l204 lab=net42}
C {devices/lab_pin.sym} 6930 290 0 0 {name=l205 lab=clknet_3_6__leaf_clk}
C {devices/lab_pin.sym} 6930 310 0 0 {name=l206 lab=net93}
C {devices/lab_pin.sym} 6930 330 0 0 {name=l207 lab=net66}
C {devices/lab_pin.sym} 7110 290 0 1 {name=l208 lab=net43}
C {devices/lab_pin.sym} 7450 290 0 0 {name=l209 lab=clknet_3_6__leaf_clk}
C {devices/lab_pin.sym} 7450 310 0 0 {name=l210 lab=net89}
C {devices/lab_pin.sym} 7450 330 0 0 {name=l211 lab=net70}
C {devices/lab_pin.sym} 7630 290 0 1 {name=l212 lab=net44}
C {devices/lab_pin.sym} 7970 290 0 0 {name=l213 lab=clknet_3_6__leaf_clk}
C {devices/lab_pin.sym} 7970 310 0 0 {name=l214 lab=_056_}
C {devices/lab_pin.sym} 7970 330 0 0 {name=l215 lab=net71}
C {devices/lab_pin.sym} 8150 290 0 1 {name=l216 lab=net45}
C {devices/lab_pin.sym} 8490 290 0 0 {name=l217 lab=clknet_3_7__leaf_clk}
C {devices/lab_pin.sym} 8490 310 0 0 {name=l218 lab=_057_}
C {devices/lab_pin.sym} 8490 330 0 0 {name=l219 lab=net71}
C {devices/lab_pin.sym} 8670 290 0 1 {name=l220 lab=net35}
C {devices/lab_pin.sym} 9010 290 0 0 {name=l221 lab=clknet_3_6__leaf_clk}
C {devices/lab_pin.sym} 9010 310 0 0 {name=l222 lab=_058_}
C {devices/lab_pin.sym} 9010 330 0 0 {name=l223 lab=net71}
C {devices/lab_pin.sym} 9190 290 0 1 {name=l224 lab=net34}
C {devices/lab_pin.sym} 9530 290 0 0 {name=l225 lab=clknet_3_6__leaf_clk}
C {devices/lab_pin.sym} 9530 310 0 0 {name=l226 lab=_059_}
C {devices/lab_pin.sym} 9530 330 0 0 {name=l227 lab=net65}
C {devices/lab_pin.sym} 9710 290 0 1 {name=l228 lab=phase_0_}
C {devices/lab_pin.sym} 170 430 0 0 {name=l229 lab=clknet_3_6__leaf_clk}
C {devices/lab_pin.sym} 170 450 0 0 {name=l230 lab=_060_}
C {devices/lab_pin.sym} 170 470 0 0 {name=l231 lab=net71}
C {devices/lab_pin.sym} 350 430 0 1 {name=l232 lab=phase_1_}
C {devices/lab_pin.sym} 690 430 0 0 {name=l233 lab=clknet_3_5__leaf_clk}
C {devices/lab_pin.sym} 690 450 0 0 {name=l234 lab=_061_}
C {devices/lab_pin.sym} 690 470 0 0 {name=l235 lab=net71}
C {devices/lab_pin.sym} 870 430 0 1 {name=l236 lab=phase_2_}
C {devices/lab_pin.sym} 1210 430 0 0 {name=l237 lab=clknet_3_2__leaf_clk}
C {devices/lab_pin.sym} 1210 450 0 0 {name=l238 lab=_046_}
C {devices/lab_pin.sym} 1210 470 0 0 {name=l239 lab=net59}
C {devices/lab_pin.sym} 1390 430 0 1 {name=l240 lab=scl_s}
C {devices/lab_pin.sym} 1730 430 0 0 {name=l241 lab=clknet_3_7__leaf_clk}
C {devices/lab_pin.sym} 1730 450 0 0 {name=l242 lab=_047_}
C {devices/lab_pin.sym} 1730 470 0 0 {name=l243 lab=net70}
C {devices/lab_pin.sym} 1910 430 0 1 {name=l244 lab=sda_s}
C {devices/lab_pin.sym} 2250 430 0 0 {name=l245 lab=clknet_3_3__leaf_clk}
C {devices/lab_pin.sym} 2250 450 0 0 {name=l246 lab=_025_}
C {devices/lab_pin.sym} 2250 470 0 0 {name=l247 lab=net62}
C {devices/lab_pin.sym} 2430 430 0 1 {name=l248 lab=state_0_}
C {devices/lab_pin.sym} 2770 430 0 0 {name=l249 lab=clknet_3_3__leaf_clk}
C {devices/lab_pin.sym} 2770 450 0 0 {name=l250 lab=net24}
C {devices/lab_pin.sym} 2770 470 0 0 {name=l251 lab=net60}
C {devices/lab_pin.sym} 2950 430 0 1 {name=l252 lab=scl_q_0_}
C {devices/lab_pin.sym} 3290 430 0 0 {name=l253 lab=clknet_3_2__leaf_clk}
C {devices/lab_pin.sym} 3290 450 0 0 {name=l254 lab=net73}
C {devices/lab_pin.sym} 3290 470 0 0 {name=l255 lab=net60}
C {devices/lab_pin.sym} 3470 430 0 1 {name=l256 lab=scl_q_1_}
C {devices/lab_pin.sym} 3810 430 0 0 {name=l257 lab=clknet_3_3__leaf_clk}
C {devices/lab_pin.sym} 3810 450 0 0 {name=l258 lab=net25}
C {devices/lab_pin.sym} 3810 470 0 0 {name=l259 lab=net60}
C {devices/lab_pin.sym} 3990 430 0 1 {name=l260 lab=sda_q_0_}
C {devices/lab_pin.sym} 4330 430 0 0 {name=l261 lab=clknet_3_3__leaf_clk}
C {devices/lab_pin.sym} 4330 450 0 0 {name=l262 lab=net74}
C {devices/lab_pin.sym} 4330 470 0 0 {name=l263 lab=net72}
C {devices/lab_pin.sym} 4510 430 0 1 {name=l264 lab=sda_q_1_}
C {devices/lab_pin.sym} 170 740 0 0 {name=l265 lab=net59}
C {devices/lab_pin.sym} 250 740 0 1 {name=l266 lab=net60}
C {devices/lab_pin.sym} 690 740 0 0 {name=l267 lab=net61}
C {devices/lab_pin.sym} 770 740 0 1 {name=l268 lab=net62}
C {devices/lab_pin.sym} 1210 740 0 0 {name=l269 lab=net63}
C {devices/lab_pin.sym} 1290 740 0 1 {name=l270 lab=net64}
C {devices/lab_pin.sym} 1730 740 0 0 {name=l271 lab=net65}
C {devices/lab_pin.sym} 1810 740 0 1 {name=l272 lab=net66}
C {devices/lab_pin.sym} 2250 740 0 0 {name=l273 lab=net67}
C {devices/lab_pin.sym} 2330 740 0 1 {name=l274 lab=net68}
C {devices/lab_pin.sym} 2770 740 0 0 {name=l275 lab=net69}
C {devices/lab_pin.sym} 2850 740 0 1 {name=l276 lab=net70}
C {devices/lab_pin.sym} 3290 740 0 0 {name=l277 lab=net58}
C {devices/lab_pin.sym} 3370 740 0 1 {name=l278 lab=net57}
C {devices/lab_pin.sym} 3810 740 0 0 {name=l279 lab=state_0_}
C {devices/lab_pin.sym} 3890 740 0 1 {name=l280 lab=net58}
C {devices/lab_pin.sym} 4330 740 0 0 {name=l281 lab=net51}
C {devices/lab_pin.sym} 4410 740 0 1 {name=l282 lab=net50}
C {devices/lab_pin.sym} 4850 740 0 0 {name=l283 lab=net52}
C {devices/lab_pin.sym} 4930 740 0 1 {name=l284 lab=net51}
C {devices/lab_pin.sym} 5370 740 0 0 {name=l285 lab=_133_}
C {devices/lab_pin.sym} 5450 740 0 1 {name=l286 lab=net53}
C {devices/lab_pin.sym} 5890 740 0 0 {name=l287 lab=_078_}
C {devices/lab_pin.sym} 5970 740 0 1 {name=l288 lab=net55}
C {devices/lab_pin.sym} 6410 740 0 0 {name=l289 lab=net34}
C {devices/lab_pin.sym} 6490 740 0 1 {name=l290 lab=arb_lost}
C {devices/lab_pin.sym} 6930 740 0 0 {name=l291 lab=net35}
C {devices/lab_pin.sym} 7010 740 0 1 {name=l292 lab=busy}
C {devices/lab_pin.sym} 7450 740 0 0 {name=l293 lab=net36}
C {devices/lab_pin.sym} 7530 740 0 1 {name=l294 lab=done}
C {devices/lab_pin.sym} 7970 740 0 0 {name=l295 lab=net37}
C {devices/lab_pin.sym} 8050 740 0 1 {name=l296 lab=rx_data[0]}
C {devices/lab_pin.sym} 8490 740 0 0 {name=l297 lab=net38}
C {devices/lab_pin.sym} 8570 740 0 1 {name=l298 lab=rx_data[1]}
C {devices/lab_pin.sym} 9010 740 0 0 {name=l299 lab=net39}
C {devices/lab_pin.sym} 9090 740 0 1 {name=l300 lab=rx_data[2]}
C {devices/lab_pin.sym} 9530 740 0 0 {name=l301 lab=net40}
C {devices/lab_pin.sym} 9610 740 0 1 {name=l302 lab=rx_data[3]}
C {devices/lab_pin.sym} 170 860 0 0 {name=l303 lab=net41}
C {devices/lab_pin.sym} 250 860 0 1 {name=l304 lab=rx_data[4]}
C {devices/lab_pin.sym} 690 860 0 0 {name=l305 lab=net42}
C {devices/lab_pin.sym} 770 860 0 1 {name=l306 lab=rx_data[5]}
C {devices/lab_pin.sym} 1210 860 0 0 {name=l307 lab=net43}
C {devices/lab_pin.sym} 1290 860 0 1 {name=l308 lab=rx_data[6]}
C {devices/lab_pin.sym} 1730 860 0 0 {name=l309 lab=net44}
C {devices/lab_pin.sym} 1810 860 0 1 {name=l310 lab=rx_data[7]}
C {devices/lab_pin.sym} 2250 860 0 0 {name=l311 lab=net45}
C {devices/lab_pin.sym} 2330 860 0 1 {name=l312 lab=rx_nack}
C {devices/lab_pin.sym} 2770 860 0 0 {name=l313 lab=net46}
C {devices/lab_pin.sym} 2850 860 0 1 {name=l314 lab=scl_o_en}
C {devices/lab_pin.sym} 3290 860 0 0 {name=l315 lab=net47}
C {devices/lab_pin.sym} 3370 860 0 1 {name=l316 lab=sda_o_en}
C {devices/lab_pin.sym} 3810 860 0 0 {name=l317 lab=clknet_3_1__leaf_clk}
C {devices/lab_pin.sym} 3890 860 0 1 {name=l318 lab=nc_clkload0_X}
C {devices/lab_pin.sym} 4330 860 0 0 {name=l319 lab=clknet_3_2__leaf_clk}
C {devices/lab_pin.sym} 4410 860 0 1 {name=l320 lab=nc_clkload1_X}
C {devices/lab_pin.sym} 4850 860 0 0 {name=l321 lab=clknet_3_3__leaf_clk}
C {devices/lab_pin.sym} 4930 860 0 1 {name=l322 lab=nc_clkload2_X}
C {devices/lab_pin.sym} 5370 860 0 0 {name=l323 lab=clknet_3_5__leaf_clk}
C {devices/lab_pin.sym} 5450 860 0 1 {name=l324 lab=nc_clkload3_X}
C {devices/lab_pin.sym} 5890 860 0 0 {name=l325 lab=clknet_3_6__leaf_clk}
C {devices/lab_pin.sym} 5970 860 0 1 {name=l326 lab=nc_clkload4_X}
C {devices/lab_pin.sym} 6410 860 0 0 {name=l327 lab=clknet_3_7__leaf_clk}
C {devices/lab_pin.sym} 6490 860 0 1 {name=l328 lab=nc_clkload5_X}
C {devices/lab_pin.sym} 6930 860 0 0 {name=l329 lab=_080_}
C {devices/lab_pin.sym} 7010 860 0 1 {name=l330 lab=net54}
C {devices/lab_pin.sym} 7450 860 0 0 {name=l331 lab=clk}
C {devices/lab_pin.sym} 7530 860 0 1 {name=l332 lab=clknet_0_clk}
C {devices/lab_pin.sym} 7970 860 0 0 {name=l333 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8050 860 0 1 {name=l334 lab=clknet_3_0__leaf_clk}
C {devices/lab_pin.sym} 8490 860 0 0 {name=l335 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8570 860 0 1 {name=l336 lab=clknet_3_1__leaf_clk}
C {devices/lab_pin.sym} 9010 860 0 0 {name=l337 lab=clknet_0_clk}
C {devices/lab_pin.sym} 9090 860 0 1 {name=l338 lab=clknet_3_2__leaf_clk}
C {devices/lab_pin.sym} 9530 860 0 0 {name=l339 lab=clknet_0_clk}
C {devices/lab_pin.sym} 9610 860 0 1 {name=l340 lab=clknet_3_3__leaf_clk}
C {devices/lab_pin.sym} 170 980 0 0 {name=l341 lab=clknet_0_clk}
C {devices/lab_pin.sym} 250 980 0 1 {name=l342 lab=clknet_3_4__leaf_clk}
C {devices/lab_pin.sym} 690 980 0 0 {name=l343 lab=clknet_0_clk}
C {devices/lab_pin.sym} 770 980 0 1 {name=l344 lab=clknet_3_5__leaf_clk}
C {devices/lab_pin.sym} 1210 980 0 0 {name=l345 lab=clknet_0_clk}
C {devices/lab_pin.sym} 1290 980 0 1 {name=l346 lab=clknet_3_6__leaf_clk}
C {devices/lab_pin.sym} 1730 980 0 0 {name=l347 lab=clknet_0_clk}
C {devices/lab_pin.sym} 1810 980 0 1 {name=l348 lab=clknet_3_7__leaf_clk}
C {devices/lab_pin.sym} 2250 980 0 0 {name=l349 lab=_158_}
C {devices/lab_pin.sym} 2330 980 0 1 {name=l350 lab=net48}
C {devices/lab_pin.sym} 2770 980 0 0 {name=l351 lab=_158_}
C {devices/lab_pin.sym} 2850 980 0 1 {name=l352 lab=net49}
C {devices/lab_pin.sym} 3290 980 0 0 {name=l353 lab=state_1_}
C {devices/lab_pin.sym} 3370 980 0 1 {name=l354 lab=net56}
C {devices/lab_pin.sym} 3810 980 0 0 {name=l355 lab=net61}
C {devices/lab_pin.sym} 3890 980 0 1 {name=l356 lab=net59}
C {devices/lab_pin.sym} 4330 980 0 0 {name=l357 lab=net72}
C {devices/lab_pin.sym} 4410 980 0 1 {name=l358 lab=net61}
C {devices/lab_pin.sym} 4850 980 0 0 {name=l359 lab=net72}
C {devices/lab_pin.sym} 4930 980 0 1 {name=l360 lab=net63}
C {devices/lab_pin.sym} 5370 980 0 0 {name=l361 lab=net71}
C {devices/lab_pin.sym} 5450 980 0 1 {name=l362 lab=net65}
C {devices/lab_pin.sym} 5890 980 0 0 {name=l363 lab=net71}
C {devices/lab_pin.sym} 5970 980 0 1 {name=l364 lab=net67}
C {devices/lab_pin.sym} 6410 980 0 0 {name=l365 lab=net71}
C {devices/lab_pin.sym} 6490 980 0 1 {name=l366 lab=net69}
C {devices/lab_pin.sym} 6930 980 0 0 {name=l367 lab=net72}
C {devices/lab_pin.sym} 7010 980 0 1 {name=l368 lab=net71}
C {devices/lab_pin.sym} 7450 980 0 0 {name=l369 lab=net23}
C {devices/lab_pin.sym} 7530 980 0 1 {name=l370 lab=net72}
C {devices/lab_pin.sym} 7970 980 0 0 {name=l371 lab=scl_q_0_}
C {devices/lab_pin.sym} 8050 980 0 1 {name=l372 lab=net73}
C {devices/lab_pin.sym} 8490 980 0 0 {name=l373 lab=sda_q_0_}
C {devices/lab_pin.sym} 8570 980 0 1 {name=l374 lab=net74}
C {devices/lab_pin.sym} 9010 980 0 0 {name=l375 lab=sda_cnt_0_}
C {devices/lab_pin.sym} 9090 980 0 1 {name=l376 lab=net75}
C {devices/lab_pin.sym} 9530 980 0 0 {name=l377 lab=scl_cnt_0_}
C {devices/lab_pin.sym} 9610 980 0 1 {name=l378 lab=net76}
C {devices/lab_pin.sym} 170 1100 0 0 {name=l379 lab=net40}
C {devices/lab_pin.sym} 250 1100 0 1 {name=l380 lab=net77}
C {devices/lab_pin.sym} 690 1100 0 0 {name=l381 lab=_051_}
C {devices/lab_pin.sym} 770 1100 0 1 {name=l382 lab=net78}
C {devices/lab_pin.sym} 1210 1100 0 0 {name=l383 lab=net38}
C {devices/lab_pin.sym} 1290 1100 0 1 {name=l384 lab=net79}
C {devices/lab_pin.sym} 1730 1100 0 0 {name=l385 lab=_049_}
C {devices/lab_pin.sym} 1810 1100 0 1 {name=l386 lab=net80}
C {devices/lab_pin.sym} 2250 1100 0 0 {name=l387 lab=net41}
C {devices/lab_pin.sym} 2330 1100 0 1 {name=l388 lab=net81}
C {devices/lab_pin.sym} 2770 1100 0 0 {name=l389 lab=_052_}
C {devices/lab_pin.sym} 2850 1100 0 1 {name=l390 lab=net82}
C {devices/lab_pin.sym} 3290 1100 0 0 {name=l391 lab=net39}
C {devices/lab_pin.sym} 3370 1100 0 1 {name=l392 lab=net83}
C {devices/lab_pin.sym} 3810 1100 0 0 {name=l393 lab=_050_}
C {devices/lab_pin.sym} 3890 1100 0 1 {name=l394 lab=net84}
C {devices/lab_pin.sym} 4330 1100 0 0 {name=l395 lab=scl_cnt_2_}
C {devices/lab_pin.sym} 4410 1100 0 1 {name=l396 lab=net85}
C {devices/lab_pin.sym} 4850 1100 0 0 {name=l397 lab=net42}
C {devices/lab_pin.sym} 4930 1100 0 1 {name=l398 lab=net86}
C {devices/lab_pin.sym} 5370 1100 0 0 {name=l399 lab=_053_}
C {devices/lab_pin.sym} 5450 1100 0 1 {name=l400 lab=net87}
C {devices/lab_pin.sym} 5890 1100 0 0 {name=l401 lab=net44}
C {devices/lab_pin.sym} 5970 1100 0 1 {name=l402 lab=net88}
C {devices/lab_pin.sym} 6410 1100 0 0 {name=l403 lab=_055_}
C {devices/lab_pin.sym} 6490 1100 0 1 {name=l404 lab=net89}
C {devices/lab_pin.sym} 6930 1100 0 0 {name=l405 lab=net37}
C {devices/lab_pin.sym} 7010 1100 0 1 {name=l406 lab=net90}
C {devices/lab_pin.sym} 7450 1100 0 0 {name=l407 lab=_048_}
C {devices/lab_pin.sym} 7530 1100 0 1 {name=l408 lab=net91}
C {devices/lab_pin.sym} 7970 1100 0 0 {name=l409 lab=net43}
C {devices/lab_pin.sym} 8050 1100 0 1 {name=l410 lab=net92}
C {devices/lab_pin.sym} 8490 1100 0 0 {name=l411 lab=_054_}
C {devices/lab_pin.sym} 8570 1100 0 1 {name=l412 lab=net93}
C {devices/lab_pin.sym} 9010 1100 0 0 {name=l413 lab=sda_cnt_2_}
C {devices/lab_pin.sym} 9090 1100 0 1 {name=l414 lab=net94}
C {devices/lab_pin.sym} 9530 1100 0 0 {name=l415 lab=net45}
C {devices/lab_pin.sym} 9610 1100 0 1 {name=l416 lab=net95}
C {devices/lab_pin.sym} 170 1220 0 0 {name=l417 lab=net34}
C {devices/lab_pin.sym} 250 1220 0 1 {name=l418 lab=net96}
C {devices/lab_pin.sym} 690 1220 0 0 {name=l419 lab=sr_7_}
C {devices/lab_pin.sym} 770 1220 0 1 {name=l420 lab=net97}
C {devices/lab_pin.sym} 1210 1220 0 0 {name=l421 lab=scl_cnt_1_}
C {devices/lab_pin.sym} 1290 1220 0 1 {name=l422 lab=net98}
C {devices/lab_pin.sym} 1730 1220 0 0 {name=l423 lab=sr_3_}
C {devices/lab_pin.sym} 1810 1220 0 1 {name=l424 lab=net99}
C {devices/lab_pin.sym} 2250 1220 0 0 {name=l425 lab=sr_1_}
C {devices/lab_pin.sym} 2330 1220 0 1 {name=l426 lab=net100}
C {devices/lab_pin.sym} 2770 1220 0 0 {name=l427 lab=sr_2_}
C {devices/lab_pin.sym} 2850 1220 0 1 {name=l428 lab=net101}
C {devices/lab_pin.sym} 3290 1220 0 0 {name=l429 lab=f_nack}
C {devices/lab_pin.sym} 3370 1220 0 1 {name=l430 lab=net102}
C {devices/lab_pin.sym} 3810 1220 0 0 {name=l431 lab=net46}
C {devices/lab_pin.sym} 3890 1220 0 1 {name=l432 lab=net103}
C {devices/lab_pin.sym} 4330 1220 0 0 {name=l433 lab=sr_0_}
C {devices/lab_pin.sym} 4410 1220 0 1 {name=l434 lab=net104}
C {devices/lab_pin.sym} 4850 1220 0 0 {name=l435 lab=sda_cnt_1_}
C {devices/lab_pin.sym} 4930 1220 0 1 {name=l436 lab=net105}
C {devices/lab_pin.sym} 5370 1220 0 0 {name=l437 lab=_022_}
C {devices/lab_pin.sym} 5450 1220 0 1 {name=l438 lab=net106}
C {devices/lab_pin.sym} 5890 1220 0 0 {name=l439 lab=net35}
C {devices/lab_pin.sym} 5970 1220 0 1 {name=l440 lab=net107}
C {devices/lab_pin.sym} 6410 1220 0 0 {name=l441 lab=rbit}
C {devices/lab_pin.sym} 6490 1220 0 1 {name=l442 lab=net108}
C {devices/lab_pin.sym} 6930 1220 0 0 {name=l443 lab=sr_6_}
C {devices/lab_pin.sym} 7010 1220 0 1 {name=l444 lab=net109}
C {devices/lab_pin.sym} 7450 1220 0 0 {name=l445 lab=cnt_15_}
C {devices/lab_pin.sym} 7530 1220 0 1 {name=l446 lab=net110}
C {devices/lab_pin.sym} 7970 1220 0 0 {name=l447 lab=_006_}
C {devices/lab_pin.sym} 8050 1220 0 1 {name=l448 lab=net111}
C {devices/lab_pin.sym} 8490 1220 0 0 {name=l449 lab=bitn_1_}
C {devices/lab_pin.sym} 8570 1220 0 1 {name=l450 lab=net112}
C {devices/lab_pin.sym} 9010 1220 0 0 {name=l451 lab=sr_4_}
C {devices/lab_pin.sym} 9090 1220 0 1 {name=l452 lab=net113}
C {devices/lab_pin.sym} 9530 1220 0 0 {name=l453 lab=sr_5_}
C {devices/lab_pin.sym} 9610 1220 0 1 {name=l454 lab=net114}
C {devices/lab_pin.sym} 170 1340 0 0 {name=l455 lab=net47}
C {devices/lab_pin.sym} 250 1340 0 1 {name=l456 lab=net115}
C {devices/lab_pin.sym} 690 1340 0 0 {name=l457 lab=f_stop}
C {devices/lab_pin.sym} 770 1340 0 1 {name=l458 lab=net116}
C {devices/lab_pin.sym} 1210 1340 0 0 {name=l459 lab=f_read}
C {devices/lab_pin.sym} 1290 1340 0 1 {name=l460 lab=net117}
C {devices/lab_pin.sym} 1730 1340 0 0 {name=l461 lab=bitn_2_}
C {devices/lab_pin.sym} 1810 1340 0 1 {name=l462 lab=net118}
C {devices/lab_pin.sym} 2250 1340 0 0 {name=l463 lab=cmd_nack}
C {devices/lab_pin.sym} 2330 1340 0 1 {name=l464 lab=net1}
C {devices/lab_pin.sym} 2770 1340 0 0 {name=l465 lab=cmd_read}
C {devices/lab_pin.sym} 2850 1340 0 1 {name=l466 lab=net2}
C {devices/lab_pin.sym} 3290 1340 0 0 {name=l467 lab=cmd_start}
C {devices/lab_pin.sym} 3370 1340 0 1 {name=l468 lab=net3}
C {devices/lab_pin.sym} 3810 1340 0 0 {name=l469 lab=cmd_stop}
C {devices/lab_pin.sym} 3890 1340 0 1 {name=l470 lab=net4}
C {devices/lab_pin.sym} 4330 1340 0 0 {name=l471 lab=cmd_valid}
C {devices/lab_pin.sym} 4410 1340 0 1 {name=l472 lab=net5}
C {devices/lab_pin.sym} 4850 1340 0 0 {name=l473 lab=cmd_write}
C {devices/lab_pin.sym} 4930 1340 0 1 {name=l474 lab=net6}
C {devices/lab_pin.sym} 5370 1340 0 0 {name=l475 lab=prescale[0]}
C {devices/lab_pin.sym} 5450 1340 0 1 {name=l476 lab=net7}
C {devices/lab_pin.sym} 5890 1340 0 0 {name=l477 lab=prescale[10]}
C {devices/lab_pin.sym} 5970 1340 0 1 {name=l478 lab=net8}
C {devices/lab_pin.sym} 6410 1340 0 0 {name=l479 lab=prescale[11]}
C {devices/lab_pin.sym} 6490 1340 0 1 {name=l480 lab=net9}
C {devices/lab_pin.sym} 6930 1340 0 0 {name=l481 lab=prescale[12]}
C {devices/lab_pin.sym} 7010 1340 0 1 {name=l482 lab=net10}
C {devices/lab_pin.sym} 7450 1340 0 0 {name=l483 lab=prescale[13]}
C {devices/lab_pin.sym} 7530 1340 0 1 {name=l484 lab=net11}
C {devices/lab_pin.sym} 7970 1340 0 0 {name=l485 lab=prescale[14]}
C {devices/lab_pin.sym} 8050 1340 0 1 {name=l486 lab=net12}
C {devices/lab_pin.sym} 8490 1340 0 0 {name=l487 lab=prescale[15]}
C {devices/lab_pin.sym} 8570 1340 0 1 {name=l488 lab=net13}
C {devices/lab_pin.sym} 9010 1340 0 0 {name=l489 lab=prescale[1]}
C {devices/lab_pin.sym} 9090 1340 0 1 {name=l490 lab=net14}
C {devices/lab_pin.sym} 9530 1340 0 0 {name=l491 lab=prescale[2]}
C {devices/lab_pin.sym} 9610 1340 0 1 {name=l492 lab=net15}
C {devices/lab_pin.sym} 170 1460 0 0 {name=l493 lab=prescale[3]}
C {devices/lab_pin.sym} 250 1460 0 1 {name=l494 lab=net16}
C {devices/lab_pin.sym} 690 1460 0 0 {name=l495 lab=prescale[4]}
C {devices/lab_pin.sym} 770 1460 0 1 {name=l496 lab=net17}
C {devices/lab_pin.sym} 1210 1460 0 0 {name=l497 lab=prescale[5]}
C {devices/lab_pin.sym} 1290 1460 0 1 {name=l498 lab=net18}
C {devices/lab_pin.sym} 1730 1460 0 0 {name=l499 lab=prescale[6]}
C {devices/lab_pin.sym} 1810 1460 0 1 {name=l500 lab=net19}
C {devices/lab_pin.sym} 2250 1460 0 0 {name=l501 lab=prescale[7]}
C {devices/lab_pin.sym} 2330 1460 0 1 {name=l502 lab=net20}
C {devices/lab_pin.sym} 2770 1460 0 0 {name=l503 lab=prescale[8]}
C {devices/lab_pin.sym} 2850 1460 0 1 {name=l504 lab=net21}
C {devices/lab_pin.sym} 3290 1460 0 0 {name=l505 lab=prescale[9]}
C {devices/lab_pin.sym} 3370 1460 0 1 {name=l506 lab=net22}
C {devices/lab_pin.sym} 3810 1460 0 0 {name=l507 lab=rst_n}
C {devices/lab_pin.sym} 3890 1460 0 1 {name=l508 lab=net23}
C {devices/lab_pin.sym} 4330 1460 0 0 {name=l509 lab=scl_i}
C {devices/lab_pin.sym} 4410 1460 0 1 {name=l510 lab=net24}
C {devices/lab_pin.sym} 4850 1460 0 0 {name=l511 lab=sda_i}
C {devices/lab_pin.sym} 4930 1460 0 1 {name=l512 lab=net25}
C {devices/lab_pin.sym} 5370 1460 0 0 {name=l513 lab=tx_data[0]}
C {devices/lab_pin.sym} 5450 1460 0 1 {name=l514 lab=net26}
C {devices/lab_pin.sym} 5890 1460 0 0 {name=l515 lab=tx_data[1]}
C {devices/lab_pin.sym} 5970 1460 0 1 {name=l516 lab=net27}
C {devices/lab_pin.sym} 6410 1460 0 0 {name=l517 lab=tx_data[2]}
C {devices/lab_pin.sym} 6490 1460 0 1 {name=l518 lab=net28}
C {devices/lab_pin.sym} 6930 1460 0 0 {name=l519 lab=tx_data[3]}
C {devices/lab_pin.sym} 7010 1460 0 1 {name=l520 lab=net29}
C {devices/lab_pin.sym} 7450 1460 0 0 {name=l521 lab=tx_data[4]}
C {devices/lab_pin.sym} 7530 1460 0 1 {name=l522 lab=net30}
C {devices/lab_pin.sym} 7970 1460 0 0 {name=l523 lab=tx_data[5]}
C {devices/lab_pin.sym} 8050 1460 0 1 {name=l524 lab=net31}
C {devices/lab_pin.sym} 8490 1460 0 0 {name=l525 lab=tx_data[6]}
C {devices/lab_pin.sym} 8570 1460 0 1 {name=l526 lab=net32}
C {devices/lab_pin.sym} 9010 1460 0 0 {name=l527 lab=tx_data[7]}
C {devices/lab_pin.sym} 9090 1460 0 1 {name=l528 lab=net33}
C {devices/lab_pin.sym} 9530 1460 0 0 {name=l529 lab=_202_}
C {devices/lab_pin.sym} 9610 1460 0 1 {name=l530 lab=net52}
C {devices/lab_pin.sym} 170 1730 0 0 {name=l531 lab=net18}
C {devices/lab_pin.sym} 170 1770 0 0 {name=l532 lab=_071_}
C {devices/lab_pin.sym} 170 1810 0 0 {name=l533 lab=_072_}
C {devices/lab_pin.sym} 170 1850 0 0 {name=l534 lab=cnt_4_}
C {devices/lab_pin.sym} 330 1790 0 1 {name=l535 lab=_090_}
C {devices/lab_pin.sym} 690 1730 0 0 {name=l536 lab=net13}
C {devices/lab_pin.sym} 690 1770 0 0 {name=l537 lab=_065_}
C {devices/lab_pin.sym} 690 1810 0 0 {name=l538 lab=_066_}
C {devices/lab_pin.sym} 690 1850 0 0 {name=l539 lab=cnt_14_}
C {devices/lab_pin.sym} 850 1790 0 1 {name=l540 lab=_103_}
C {devices/lab_pin.sym} 1210 1730 0 0 {name=l541 lab=_068_}
C {devices/lab_pin.sym} 1210 1770 0 0 {name=l542 lab=net10}
C {devices/lab_pin.sym} 1210 1810 0 0 {name=l543 lab=cnt_13_}
C {devices/lab_pin.sym} 1210 1850 0 0 {name=l544 lab=_067_}
C {devices/lab_pin.sym} 1370 1790 0 1 {name=l545 lab=_104_}
C {devices/lab_pin.sym} 1730 1730 0 0 {name=l546 lab=_070_}
C {devices/lab_pin.sym} 1730 1770 0 0 {name=l547 lab=net21}
C {devices/lab_pin.sym} 1730 1810 0 0 {name=l548 lab=cnt_9_}
C {devices/lab_pin.sym} 1730 1850 0 0 {name=l549 lab=_069_}
C {devices/lab_pin.sym} 1890 1790 0 1 {name=l550 lab=_106_}
C {devices/lab_pin.sym} 2250 1730 0 0 {name=l551 lab=state_2_}
C {devices/lab_pin.sym} 2250 1770 0 0 {name=l552 lab=net56}
C {devices/lab_pin.sym} 2250 1810 0 0 {name=l553 lab=_076_}
C {devices/lab_pin.sym} 2250 1850 0 0 {name=l554 lab=_142_}
C {devices/lab_pin.sym} 2410 1790 0 1 {name=l555 lab=_153_}
C {devices/lab_pin.sym} 2770 1730 0 0 {name=l556 lab=net5}
C {devices/lab_pin.sym} 2770 1770 0 0 {name=l557 lab=_155_}
C {devices/lab_pin.sym} 2770 1810 0 0 {name=l558 lab=net58}
C {devices/lab_pin.sym} 2930 1770 0 1 {name=l559 lab=_156_}
C {devices/lab_pin.sym} 3290 1730 0 0 {name=l560 lab=net96}
C {devices/lab_pin.sym} 3290 1770 0 0 {name=l561 lab=_146_}
C {devices/lab_pin.sym} 3290 1810 0 0 {name=l562 lab=_187_}
C {devices/lab_pin.sym} 3450 1770 0 1 {name=l563 lab=_058_}
C {devices/lab_pin.sym} 3810 1730 0 0 {name=l564 lab=_085_}
C {devices/lab_pin.sym} 3810 1770 0 0 {name=l565 lab=_086_}
C {devices/lab_pin.sym} 3810 1810 0 0 {name=l566 lab=_088_}
C {devices/lab_pin.sym} 3970 1770 0 1 {name=l567 lab=_095_}
C {devices/lab_pin.sym} 4330 1730 0 0 {name=l568 lab=_065_}
C {devices/lab_pin.sym} 4330 1770 0 0 {name=l569 lab=_186_}
C {devices/lab_pin.sym} 4330 1810 0 0 {name=l570 lab=net49}
C {devices/lab_pin.sym} 4490 1770 0 1 {name=l571 lab=_006_}
C {devices/lab_pin.sym} 4850 1730 0 0 {name=l572 lab=_116_}
C {devices/lab_pin.sym} 4850 1770 0 0 {name=l573 lab=_120_}
C {devices/lab_pin.sym} 4850 1810 0 0 {name=l574 lab=net54}
C {devices/lab_pin.sym} 5010 1770 0 1 {name=l575 lab=_122_}
C {devices/lab_pin.sym} 5370 1730 0 0 {name=l576 lab=phase_0_}
C {devices/lab_pin.sym} 5370 1770 0 0 {name=l577 lab=phase_1_}
C {devices/lab_pin.sym} 5370 1810 0 0 {name=l578 lab=phase_2_}
C {devices/lab_pin.sym} 5530 1770 0 1 {name=l579 lab=_124_}
C {devices/lab_pin.sym} 5890 1730 0 0 {name=l580 lab=phase_2_}
C {devices/lab_pin.sym} 5890 1770 0 0 {name=l581 lab=state_3_}
C {devices/lab_pin.sym} 5890 1810 0 0 {name=l582 lab=net56}
C {devices/lab_pin.sym} 6050 1770 0 1 {name=l583 lab=_127_}
C {devices/lab_pin.sym} 6410 1730 0 0 {name=l584 lab=_131_}
C {devices/lab_pin.sym} 6410 1770 0 0 {name=l585 lab=_136_}
C {devices/lab_pin.sym} 6410 1810 0 0 {name=l586 lab=sda_s}
C {devices/lab_pin.sym} 6570 1770 0 1 {name=l587 lab=_137_}
C {devices/lab_pin.sym} 6930 1730 0 0 {name=l588 lab=cnt_1_}
C {devices/lab_pin.sym} 6930 1770 0 0 {name=l589 lab=cnt_0_}
C {devices/lab_pin.sym} 6930 1810 0 0 {name=l590 lab=cnt_2_}
C {devices/lab_pin.sym} 7090 1770 0 1 {name=l591 lab=_161_}
C {devices/lab_pin.sym} 7450 1730 0 0 {name=l592 lab=net46}
C {devices/lab_pin.sym} 7450 1770 0 0 {name=l593 lab=_193_}
C {devices/lab_pin.sym} 7450 1810 0 0 {name=l594 lab=_126_}
C {devices/lab_pin.sym} 7610 1770 0 1 {name=l595 lab=_194_}
C {devices/lab_pin.sym} 7970 1730 0 0 {name=l596 lab=_134_}
C {devices/lab_pin.sym} 7970 1770 0 0 {name=l597 lab=net51}
C {devices/lab_pin.sym} 7970 1810 0 0 {name=l598 lab=bitn_0_}
C {devices/lab_pin.sym} 8130 1770 0 1 {name=l599 lab=_204_}
C {devices/lab_pin.sym} 8490 1730 0 0 {name=l600 lab=_134_}
C {devices/lab_pin.sym} 8490 1770 0 0 {name=l601 lab=net52}
C {devices/lab_pin.sym} 8490 1810 0 0 {name=l602 lab=_145_}
C {devices/lab_pin.sym} 8650 1770 0 1 {name=l603 lab=_210_}
C {devices/lab_pin.sym} 9010 1730 0 0 {name=l604 lab=_100_}
C {devices/lab_pin.sym} 9010 1770 0 0 {name=l605 lab=_104_}
C {devices/lab_pin.sym} 9010 1810 0 0 {name=l606 lab=_103_}
C {devices/lab_pin.sym} 9170 1770 0 1 {name=l607 lab=_115_}
C {devices/lab_pin.sym} 9530 1730 0 0 {name=l608 lab=_106_}
C {devices/lab_pin.sym} 9530 1770 0 0 {name=l609 lab=_117_}
C {devices/lab_pin.sym} 9530 1810 0 0 {name=l610 lab=_118_}
C {devices/lab_pin.sym} 9690 1770 0 1 {name=l611 lab=_119_}
C {devices/lab_pin.sym} 170 1990 0 0 {name=l612 lab=_116_}
C {devices/lab_pin.sym} 170 2030 0 0 {name=l613 lab=_120_}
C {devices/lab_pin.sym} 170 2070 0 0 {name=l614 lab=net54}
C {devices/lab_pin.sym} 330 2030 0 1 {name=l615 lab=_121_}
C {devices/lab_pin.sym} 690 1990 0 0 {name=l616 lab=net105}
C {devices/lab_pin.sym} 690 2030 0 0 {name=l617 lab=sda_cnt_0_}
C {devices/lab_pin.sym} 690 2070 0 0 {name=l618 lab=_197_}
C {devices/lab_pin.sym} 850 2030 0 1 {name=l619 lab=_198_}
C {devices/lab_pin.sym} 1210 1990 0 0 {name=l620 lab=net76}
C {devices/lab_pin.sym} 1210 2030 0 0 {name=l621 lab=net98}
C {devices/lab_pin.sym} 1210 2070 0 0 {name=l622 lab=_199_}
C {devices/lab_pin.sym} 1370 2030 0 1 {name=l623 lab=_200_}
C {devices/lab_pin.sym} 1730 1990 0 0 {name=l624 lab=net56}
C {devices/lab_pin.sym} 1730 2030 0 0 {name=l625 lab=net53}
C {devices/lab_pin.sym} 1730 2070 0 0 {name=l626 lab=_141_}
C {devices/lab_pin.sym} 1730 2110 0 0 {name=l627 lab=state_2_}
C {devices/lab_pin.sym} 1890 2050 0 1 {name=l628 lab=_142_}
C {devices/lab_pin.sym} 2250 1990 0 0 {name=l629 lab=net117}
C {devices/lab_pin.sym} 2250 2030 0 0 {name=l630 lab=_146_}
C {devices/lab_pin.sym} 2250 2070 0 0 {name=l631 lab=_220_}
C {devices/lab_pin.sym} 2250 2110 0 0 {name=l632 lab=net2}
C {devices/lab_pin.sym} 2410 2050 0 1 {name=l633 lab=_044_}
C {devices/lab_pin.sym} 2770 1990 0 0 {name=l634 lab=phase_1_}
C {devices/lab_pin.sym} 2770 2030 0 0 {name=l635 lab=_157_}
C {devices/lab_pin.sym} 2770 2070 0 0 {name=l636 lab=_231_}
C {devices/lab_pin.sym} 2770 2110 0 0 {name=l637 lab=_233_}
C {devices/lab_pin.sym} 2930 2050 0 1 {name=l638 lab=_060_}
C {devices/lab_pin.sym} 3290 1990 0 0 {name=l639 lab=_089_}
C {devices/lab_pin.sym} 3290 2030 0 0 {name=l640 lab=_090_}
C {devices/lab_pin.sym} 3290 2070 0 0 {name=l641 lab=_092_}
C {devices/lab_pin.sym} 3290 2110 0 0 {name=l642 lab=_095_}
C {devices/lab_pin.sym} 3450 2050 0 1 {name=l643 lab=_096_}
C {devices/lab_pin.sym} 3810 1990 0 0 {name=l644 lab=_084_}
C {devices/lab_pin.sym} 3810 2030 0 0 {name=l645 lab=_089_}
C {devices/lab_pin.sym} 3810 2070 0 0 {name=l646 lab=_094_}
C {devices/lab_pin.sym} 3810 2110 0 0 {name=l647 lab=_096_}
C {devices/lab_pin.sym} 3970 2050 0 1 {name=l648 lab=_097_}
C {devices/lab_pin.sym} 4330 1990 0 0 {name=l649 lab=_121_}
C {devices/lab_pin.sym} 4330 2030 0 0 {name=l650 lab=_139_}
C {devices/lab_pin.sym} 4330 2070 0 0 {name=l651 lab=_143_}
C {devices/lab_pin.sym} 4330 2110 0 0 {name=l652 lab=_147_}
C {devices/lab_pin.sym} 4490 2050 0 1 {name=l653 lab=_148_}
C {devices/lab_pin.sym} 4850 1990 0 0 {name=l654 lab=state_3_}
C {devices/lab_pin.sym} 4850 2030 0 0 {name=l655 lab=_129_}
C {devices/lab_pin.sym} 4850 2070 0 0 {name=l656 lab=_138_}
C {devices/lab_pin.sym} 4850 2110 0 0 {name=l657 lab=_148_}
C {devices/lab_pin.sym} 5010 2050 0 1 {name=l658 lab=_028_}
C {devices/lab_pin.sym} 5370 1990 0 0 {name=l659 lab=_121_}
C {devices/lab_pin.sym} 5370 2030 0 0 {name=l660 lab=_139_}
C {devices/lab_pin.sym} 5370 2070 0 0 {name=l661 lab=_151_}
C {devices/lab_pin.sym} 5370 2110 0 0 {name=l662 lab=_150_}
C {devices/lab_pin.sym} 5530 2050 0 1 {name=l663 lab=_152_}
C {devices/lab_pin.sym} 5890 1990 0 0 {name=l664 lab=net56}
C {devices/lab_pin.sym} 5890 2030 0 0 {name=l665 lab=_129_}
C {devices/lab_pin.sym} 5890 2070 0 0 {name=l666 lab=_138_}
C {devices/lab_pin.sym} 5890 2110 0 0 {name=l667 lab=_152_}
C {devices/lab_pin.sym} 6050 2050 0 1 {name=l668 lab=_026_}
C {devices/lab_pin.sym} 6410 1990 0 0 {name=l669 lab=cnt_10_}
C {devices/lab_pin.sym} 6410 2030 0 0 {name=l670 lab=cnt_9_}
C {devices/lab_pin.sym} 6410 2070 0 0 {name=l671 lab=_173_}
C {devices/lab_pin.sym} 6410 2110 0 0 {name=l672 lab=cnt_11_}
C {devices/lab_pin.sym} 6570 2050 0 1 {name=l673 lab=_180_}
C {devices/lab_pin.sym} 6930 1990 0 0 {name=l674 lab=cnt_13_}
C {devices/lab_pin.sym} 6930 2030 0 0 {name=l675 lab=cnt_12_}
C {devices/lab_pin.sym} 6930 2070 0 0 {name=l676 lab=_179_}
C {devices/lab_pin.sym} 6930 2110 0 0 {name=l677 lab=cnt_14_}
C {devices/lab_pin.sym} 7090 2050 0 1 {name=l678 lab=_185_}
C {devices/lab_pin.sym} 7450 1990 0 0 {name=l679 lab=net56}
C {devices/lab_pin.sym} 7450 2030 0 0 {name=l680 lab=net53}
C {devices/lab_pin.sym} 7450 2070 0 0 {name=l681 lab=_189_}
C {devices/lab_pin.sym} 7450 2110 0 0 {name=l682 lab=_190_}
C {devices/lab_pin.sym} 7610 2050 0 1 {name=l683 lab=_191_}
C {devices/lab_pin.sym} 7970 1990 0 0 {name=l684 lab=state_2_}
C {devices/lab_pin.sym} 7970 2030 0 0 {name=l685 lab=_129_}
C {devices/lab_pin.sym} 7970 2070 0 0 {name=l686 lab=_138_}
C {devices/lab_pin.sym} 7970 2110 0 0 {name=l687 lab=_145_}
C {devices/lab_pin.sym} 7970 2150 0 0 {name=l688 lab=net3}
C {devices/lab_pin.sym} 8130 2070 0 1 {name=l689 lab=_027_}
C {devices/lab_pin.sym} 8490 1990 0 0 {name=l690 lab=net56}
C {devices/lab_pin.sym} 8490 2030 0 0 {name=l691 lab=_134_}
C {devices/lab_pin.sym} 8490 2070 0 0 {name=l692 lab=_137_}
C {devices/lab_pin.sym} 8490 2110 0 0 {name=l693 lab=_145_}
C {devices/lab_pin.sym} 8490 2150 0 0 {name=l694 lab=_149_}
C {devices/lab_pin.sym} 8650 2070 0 1 {name=l695 lab=_150_}
C {devices/lab_pin.sym} 9010 1990 0 0 {name=l696 lab=_132_}
C {devices/lab_pin.sym} 9010 2030 0 0 {name=l697 lab=net51}
C {devices/lab_pin.sym} 9010 2070 0 0 {name=l698 lab=_205_}
C {devices/lab_pin.sym} 9010 2110 0 0 {name=l699 lab=_203_}
C {devices/lab_pin.sym} 9010 2150 0 0 {name=l700 lab=net112}
C {devices/lab_pin.sym} 9170 2070 0 1 {name=l701 lab=_030_}
C {devices/lab_pin.sym} 9530 1990 0 0 {name=l702 lab=_074_}
C {devices/lab_pin.sym} 9530 2030 0 0 {name=l703 lab=cnt_1_}
C {devices/lab_pin.sym} 9530 2070 0 0 {name=l704 lab=_075_}
C {devices/lab_pin.sym} 9530 2110 0 0 {name=l705 lab=cnt_0_}
C {devices/lab_pin.sym} 9690 2050 0 1 {name=l706 lab=_082_}
C {devices/lab_pin.sym} 170 2250 0 0 {name=l707 lab=_116_}
C {devices/lab_pin.sym} 170 2290 0 0 {name=l708 lab=_120_}
C {devices/lab_pin.sym} 170 2330 0 0 {name=l709 lab=_137_}
C {devices/lab_pin.sym} 170 2370 0 0 {name=l710 lab=_080_}
C {devices/lab_pin.sym} 330 2310 0 1 {name=l711 lab=_138_}
C {devices/lab_pin.sym} 690 2250 0 0 {name=l712 lab=net56}
C {devices/lab_pin.sym} 690 2290 0 0 {name=l713 lab=_134_}
C {devices/lab_pin.sym} 690 2330 0 0 {name=l714 lab=_140_}
C {devices/lab_pin.sym} 690 2370 0 0 {name=l715 lab=_151_}
C {devices/lab_pin.sym} 850 2310 0 1 {name=l716 lab=_226_}
C {devices/lab_pin.sym} 1210 2250 0 0 {name=l717 lab=_116_}
C {devices/lab_pin.sym} 1210 2290 0 0 {name=l718 lab=_120_}
C {devices/lab_pin.sym} 1210 2330 0 0 {name=l719 lab=_226_}
C {devices/lab_pin.sym} 1210 2370 0 0 {name=l720 lab=net54}
C {devices/lab_pin.sym} 1370 2310 0 1 {name=l721 lab=_227_}
C {devices/lab_pin.sym} 1730 2250 0 0 {name=l722 lab=bitn_3_}
C {devices/lab_pin.sym} 1730 2290 0 0 {name=l723 lab=_207_}
C {devices/lab_pin.sym} 1730 2330 0 0 {name=l724 lab=_133_}
C {devices/lab_pin.sym} 1730 2370 0 0 {name=l725 lab=net57}
C {devices/lab_pin.sym} 1890 2310 0 1 {name=l726 lab=_209_}
C {devices/lab_pin.sym} 2250 2250 0 0 {name=l727 lab=_073_}
C {devices/lab_pin.sym} 2250 2290 0 0 {name=l728 lab=cnt_2_}
C {devices/lab_pin.sym} 2250 2330 0 0 {name=l729 lab=_082_}
C {devices/lab_pin.sym} 2250 2370 0 0 {name=l730 lab=_083_}
C {devices/lab_pin.sym} 2250 2410 0 0 {name=l731 lab=_081_}
C {devices/lab_pin.sym} 2410 2330 0 1 {name=l732 lab=_084_}
C {devices/lab_pin.sym} 2770 2250 0 0 {name=l733 lab=state_3_}
C {devices/lab_pin.sym} 2770 2290 0 0 {name=l734 lab=_193_}
C {devices/lab_pin.sym} 2770 2330 0 0 {name=l735 lab=_194_}
C {devices/lab_pin.sym} 2770 2370 0 0 {name=l736 lab=state_2_}
C {devices/lab_pin.sym} 2770 2410 0 0 {name=l737 lab=_078_}
C {devices/lab_pin.sym} 2930 2330 0 1 {name=l738 lab=_196_}
C {devices/lab_pin.sym} 3290 2250 0 0 {name=l739 lab=net10}
C {devices/lab_pin.sym} 3290 2290 0 0 {name=l740 lab=_068_}
C {devices/lab_pin.sym} 3290 2330 0 0 {name=l741 lab=_098_}
C {devices/lab_pin.sym} 3290 2370 0 0 {name=l742 lab=_099_}
C {devices/lab_pin.sym} 3290 2410 0 0 {name=l743 lab=_101_}
C {devices/lab_pin.sym} 3450 2330 0 1 {name=l744 lab=_102_}
C {devices/lab_pin.sym} 3810 2250 0 0 {name=l745 lab=net21}
C {devices/lab_pin.sym} 3810 2290 0 0 {name=l746 lab=_070_}
C {devices/lab_pin.sym} 3810 2330 0 0 {name=l747 lab=_106_}
C {devices/lab_pin.sym} 3810 2370 0 0 {name=l748 lab=_107_}
C {devices/lab_pin.sym} 3810 2410 0 0 {name=l749 lab=_112_}
C {devices/lab_pin.sym} 3970 2330 0 1 {name=l750 lab=_113_}
C {devices/lab_pin.sym} 4330 2250 0 0 {name=l751 lab=_116_}
C {devices/lab_pin.sym} 4330 2290 0 0 {name=l752 lab=_120_}
C {devices/lab_pin.sym} 4330 2330 0 0 {name=l753 lab=_137_}
C {devices/lab_pin.sym} 4330 2370 0 0 {name=l754 lab=_080_}
C {devices/lab_pin.sym} 4330 2410 0 0 {name=l755 lab=net58}
C {devices/lab_pin.sym} 4490 2330 0 1 {name=l756 lab=_187_}
C {devices/lab_pin.sym} 4850 2250 0 0 {name=l757 lab=_116_}
C {devices/lab_pin.sym} 4850 2290 0 0 {name=l758 lab=_120_}
C {devices/lab_pin.sym} 4850 2330 0 0 {name=l759 lab=_201_}
C {devices/lab_pin.sym} 4850 2370 0 0 {name=l760 lab=net54}
C {devices/lab_pin.sym} 4850 2410 0 0 {name=l761 lab=net57}
C {devices/lab_pin.sym} 5010 2330 0 1 {name=l762 lab=_202_}
C {devices/lab_pin.sym} 5370 2250 0 0 {name=l763 lab=f_stop}
C {devices/lab_pin.sym} 5370 2290 0 0 {name=l764 lab=_142_}
C {devices/lab_pin.sym} 5490 2270 0 1 {name=l765 lab=_143_}
C {devices/lab_pin.sym} 5890 2250 0 0 {name=l766 lab=net58}
C {devices/lab_pin.sym} 5890 2290 0 0 {name=l767 lab=net5}
C {devices/lab_pin.sym} 6010 2270 0 1 {name=l768 lab=_145_}
C {devices/lab_pin.sym} 6410 2250 0 0 {name=l769 lab=cnt_9_}
C {devices/lab_pin.sym} 6410 2290 0 0 {name=l770 lab=_173_}
C {devices/lab_pin.sym} 6530 2270 0 1 {name=l771 lab=_175_}
C {devices/lab_pin.sym} 6930 2250 0 0 {name=l772 lab=cnt_12_}
C {devices/lab_pin.sym} 6930 2290 0 0 {name=l773 lab=_179_}
C {devices/lab_pin.sym} 7050 2270 0 1 {name=l774 lab=_182_}
C {devices/lab_pin.sym} 7450 2250 0 0 {name=l775 lab=net94}
C {devices/lab_pin.sym} 7450 2290 0 0 {name=l776 lab=_198_}
C {devices/lab_pin.sym} 7570 2270 0 1 {name=l777 lab=_023_}
C {devices/lab_pin.sym} 7970 2250 0 0 {name=l778 lab=net85}
C {devices/lab_pin.sym} 7970 2290 0 0 {name=l779 lab=_200_}
C {devices/lab_pin.sym} 8090 2270 0 1 {name=l780 lab=_019_}
C {devices/lab_pin.sym} 8490 2250 0 0 {name=l781 lab=net16}
C {devices/lab_pin.sym} 8490 2290 0 0 {name=l782 lab=cnt_3_}
C {devices/lab_pin.sym} 8610 2270 0 1 {name=l783 lab=_081_}
C {devices/lab_pin.sym} 9010 2250 0 0 {name=l784 lab=cnt_13_}
C {devices/lab_pin.sym} 9010 2290 0 0 {name=l785 lab=net11}
C {devices/lab_pin.sym} 9130 2270 0 1 {name=l786 lab=_098_}
C {devices/lab_pin.sym} 9530 2250 0 0 {name=l787 lab=cnt_14_}
C {devices/lab_pin.sym} 9530 2290 0 0 {name=l788 lab=net12}
C {devices/lab_pin.sym} 9650 2270 0 1 {name=l789 lab=_099_}
C {devices/lab_pin.sym} 170 2510 0 0 {name=l790 lab=cnt_15_}
C {devices/lab_pin.sym} 170 2550 0 0 {name=l791 lab=net13}
C {devices/lab_pin.sym} 290 2530 0 1 {name=l792 lab=_101_}
C {devices/lab_pin.sym} 690 2510 0 0 {name=l793 lab=net9}
C {devices/lab_pin.sym} 690 2550 0 0 {name=l794 lab=cnt_11_}
C {devices/lab_pin.sym} 810 2530 0 1 {name=l795 lab=_108_}
C {devices/lab_pin.sym} 1210 2510 0 0 {name=l796 lab=net8}
C {devices/lab_pin.sym} 1210 2550 0 0 {name=l797 lab=cnt_10_}
C {devices/lab_pin.sym} 1330 2530 0 1 {name=l798 lab=_109_}
C {devices/lab_pin.sym} 1730 2510 0 0 {name=l799 lab=cnt_10_}
C {devices/lab_pin.sym} 1730 2550 0 0 {name=l800 lab=net8}
C {devices/lab_pin.sym} 1850 2530 0 1 {name=l801 lab=_110_}
C {devices/lab_pin.sym} 2250 2510 0 0 {name=l802 lab=cnt_11_}
C {devices/lab_pin.sym} 2250 2550 0 0 {name=l803 lab=net9}
C {devices/lab_pin.sym} 2370 2530 0 1 {name=l804 lab=_111_}
C {devices/lab_pin.sym} 2770 2510 0 0 {name=l805 lab=cnt_0_}
C {devices/lab_pin.sym} 2770 2550 0 0 {name=l806 lab=net48}
C {devices/lab_pin.sym} 2890 2530 0 1 {name=l807 lab=_000_}
C {devices/lab_pin.sym} 3290 2510 0 0 {name=l808 lab=phase_0_}
C {devices/lab_pin.sym} 3290 2550 0 0 {name=l809 lab=_231_}
C {devices/lab_pin.sym} 3410 2530 0 1 {name=l810 lab=_232_}
C {devices/lab_pin.sym} 3810 2510 0 0 {name=l811 lab=net4}
C {devices/lab_pin.sym} 3810 2550 0 0 {name=l812 lab=_144_}
C {devices/lab_pin.sym} 3810 2590 0 0 {name=l813 lab=_145_}
C {devices/lab_pin.sym} 3930 2550 0 1 {name=l814 lab=_147_}
C {devices/lab_pin.sym} 4330 2510 0 0 {name=l815 lab=net48}
C {devices/lab_pin.sym} 4330 2550 0 0 {name=l816 lab=_159_}
C {devices/lab_pin.sym} 4330 2590 0 0 {name=l817 lab=_160_}
C {devices/lab_pin.sym} 4450 2550 0 1 {name=l818 lab=_007_}
C {devices/lab_pin.sym} 4850 2510 0 0 {name=l819 lab=cnt_2_}
C {devices/lab_pin.sym} 4850 2550 0 0 {name=l820 lab=cnt_1_}
C {devices/lab_pin.sym} 4850 2590 0 0 {name=l821 lab=cnt_0_}
C {devices/lab_pin.sym} 4970 2550 0 1 {name=l822 lab=_162_}
C {devices/lab_pin.sym} 5370 2510 0 0 {name=l823 lab=net48}
C {devices/lab_pin.sym} 5370 2550 0 0 {name=l824 lab=_165_}
C {devices/lab_pin.sym} 5370 2590 0 0 {name=l825 lab=_166_}
C {devices/lab_pin.sym} 5490 2550 0 1 {name=l826 lab=_010_}
C {devices/lab_pin.sym} 5890 2510 0 0 {name=l827 lab=net48}
C {devices/lab_pin.sym} 5890 2550 0 0 {name=l828 lab=_171_}
C {devices/lab_pin.sym} 5890 2590 0 0 {name=l829 lab=_172_}
C {devices/lab_pin.sym} 6010 2550 0 1 {name=l830 lab=_013_}
C {devices/lab_pin.sym} 6410 2510 0 0 {name=l831 lab=cnt_8_}
C {devices/lab_pin.sym} 6410 2550 0 0 {name=l832 lab=cnt_7_}
C {devices/lab_pin.sym} 6410 2590 0 0 {name=l833 lab=_169_}
C {devices/lab_pin.sym} 6530 2550 0 1 {name=l834 lab=_173_}
C {devices/lab_pin.sym} 6930 2510 0 0 {name=l835 lab=net49}
C {devices/lab_pin.sym} 6930 2550 0 0 {name=l836 lab=_177_}
C {devices/lab_pin.sym} 6930 2590 0 0 {name=l837 lab=_178_}
C {devices/lab_pin.sym} 7050 2550 0 1 {name=l838 lab=_001_}
C {devices/lab_pin.sym} 7450 2510 0 0 {name=l839 lab=cnt_11_}
C {devices/lab_pin.sym} 7450 2550 0 0 {name=l840 lab=cnt_10_}
C {devices/lab_pin.sym} 7450 2590 0 0 {name=l841 lab=_175_}
C {devices/lab_pin.sym} 7570 2550 0 1 {name=l842 lab=_179_}
C {devices/lab_pin.sym} 7970 2510 0 0 {name=l843 lab=net49}
C {devices/lab_pin.sym} 7970 2550 0 0 {name=l844 lab=_183_}
C {devices/lab_pin.sym} 7970 2590 0 0 {name=l845 lab=_184_}
C {devices/lab_pin.sym} 8090 2550 0 1 {name=l846 lab=_004_}
C {devices/lab_pin.sym} 8490 2510 0 0 {name=l847 lab=net49}
C {devices/lab_pin.sym} 8490 2550 0 0 {name=l848 lab=_185_}
C {devices/lab_pin.sym} 8490 2590 0 0 {name=l849 lab=_186_}
C {devices/lab_pin.sym} 8610 2550 0 1 {name=l850 lab=_005_}
C {devices/lab_pin.sym} 9010 2510 0 0 {name=l851 lab=bitn_1_}
C {devices/lab_pin.sym} 9010 2550 0 0 {name=l852 lab=bitn_0_}
C {devices/lab_pin.sym} 9010 2590 0 0 {name=l853 lab=bitn_2_}
C {devices/lab_pin.sym} 9130 2550 0 1 {name=l854 lab=_207_}
C {devices/lab_pin.sym} 9530 2510 0 0 {name=l855 lab=_121_}
C {devices/lab_pin.sym} 9530 2550 0 0 {name=l856 lab=_123_}
C {devices/lab_pin.sym} 9530 2590 0 0 {name=l857 lab=_125_}
C {devices/lab_pin.sym} 9650 2550 0 1 {name=l858 lab=_233_}
C {devices/lab_pin.sym} 170 2770 0 0 {name=l859 lab=_124_}
C {devices/lab_pin.sym} 170 2810 0 0 {name=l860 lab=_231_}
C {devices/lab_pin.sym} 170 2850 0 0 {name=l861 lab=_234_}
C {devices/lab_pin.sym} 290 2810 0 1 {name=l862 lab=_235_}
C {devices/lab_pin.sym} 690 2770 0 0 {name=l863 lab=_162_}
C {devices/lab_pin.sym} 690 2810 0 0 {name=l864 lab=net48}
C {devices/lab_pin.sym} 690 2850 0 0 {name=l865 lab=_161_}
C {devices/lab_pin.sym} 810 2810 0 1 {name=l866 lab=_008_}
C {devices/lab_pin.sym} 1210 2770 0 0 {name=l867 lab=_163_}
C {devices/lab_pin.sym} 1210 2810 0 0 {name=l868 lab=_164_}
C {devices/lab_pin.sym} 1210 2850 0 0 {name=l869 lab=net48}
C {devices/lab_pin.sym} 1330 2810 0 1 {name=l870 lab=_009_}
C {devices/lab_pin.sym} 1730 2770 0 0 {name=l871 lab=_167_}
C {devices/lab_pin.sym} 1730 2810 0 0 {name=l872 lab=_168_}
C {devices/lab_pin.sym} 1730 2850 0 0 {name=l873 lab=net48}
C {devices/lab_pin.sym} 1850 2810 0 1 {name=l874 lab=_011_}
C {devices/lab_pin.sym} 2250 2770 0 0 {name=l875 lab=_169_}
C {devices/lab_pin.sym} 2250 2810 0 0 {name=l876 lab=_170_}
C {devices/lab_pin.sym} 2250 2850 0 0 {name=l877 lab=net48}
C {devices/lab_pin.sym} 2370 2810 0 1 {name=l878 lab=_012_}
C {devices/lab_pin.sym} 2770 2770 0 0 {name=l879 lab=_173_}
C {devices/lab_pin.sym} 2770 2810 0 0 {name=l880 lab=_174_}
C {devices/lab_pin.sym} 2770 2850 0 0 {name=l881 lab=net48}
C {devices/lab_pin.sym} 2890 2810 0 1 {name=l882 lab=_014_}
C {devices/lab_pin.sym} 3290 2770 0 0 {name=l883 lab=_175_}
C {devices/lab_pin.sym} 3290 2810 0 0 {name=l884 lab=_176_}
C {devices/lab_pin.sym} 3290 2850 0 0 {name=l885 lab=net48}
C {devices/lab_pin.sym} 3410 2810 0 1 {name=l886 lab=_015_}
C {devices/lab_pin.sym} 3810 2770 0 0 {name=l887 lab=_179_}
C {devices/lab_pin.sym} 3810 2810 0 0 {name=l888 lab=_180_}
C {devices/lab_pin.sym} 3810 2850 0 0 {name=l889 lab=net49}
C {devices/lab_pin.sym} 3930 2810 0 1 {name=l890 lab=_002_}
C {devices/lab_pin.sym} 4330 2770 0 0 {name=l891 lab=_182_}
C {devices/lab_pin.sym} 4330 2810 0 0 {name=l892 lab=net49}
C {devices/lab_pin.sym} 4330 2850 0 0 {name=l893 lab=_181_}
C {devices/lab_pin.sym} 4450 2810 0 1 {name=l894 lab=_003_}
C {devices/lab_pin.sym} 4850 2770 0 0 {name=l895 lab=_130_}
C {devices/lab_pin.sym} 4850 2810 0 0 {name=l896 lab=state_1_}
C {devices/lab_pin.sym} 4850 2850 0 0 {name=l897 lab=_077_}
C {devices/lab_pin.sym} 4970 2810 0 1 {name=l898 lab=_195_}
C {devices/lab_pin.sym} 5370 2770 0 0 {name=l899 lab=scl_cnt_2_}
C {devices/lab_pin.sym} 5370 2810 0 0 {name=l900 lab=scl_cnt_1_}
C {devices/lab_pin.sym} 5370 2850 0 0 {name=l901 lab=scl_cnt_0_}
C {devices/lab_pin.sym} 5490 2810 0 1 {name=l902 lab=_221_}
C {devices/lab_pin.sym} 5890 2770 0 0 {name=l903 lab=sda_cnt_2_}
C {devices/lab_pin.sym} 5890 2810 0 0 {name=l904 lab=sda_cnt_0_}
C {devices/lab_pin.sym} 5890 2850 0 0 {name=l905 lab=sda_cnt_1_}
C {devices/lab_pin.sym} 6010 2810 0 1 {name=l906 lab=_222_}
C {devices/lab_pin.sym} 6410 2770 0 0 {name=l907 lab=_085_}
C {devices/lab_pin.sym} 6410 2810 0 0 {name=l908 lab=_086_}
C {devices/lab_pin.sym} 6410 2850 0 0 {name=l909 lab=_087_}
C {devices/lab_pin.sym} 6410 2890 0 0 {name=l910 lab=_088_}
C {devices/lab_pin.sym} 6530 2830 0 1 {name=l911 lab=_089_}
C {devices/lab_pin.sym} 6930 2770 0 0 {name=l912 lab=cnt_3_}
C {devices/lab_pin.sym} 6930 2810 0 0 {name=l913 lab=cnt_2_}
C {devices/lab_pin.sym} 6930 2850 0 0 {name=l914 lab=cnt_1_}
C {devices/lab_pin.sym} 6930 2890 0 0 {name=l915 lab=cnt_0_}
C {devices/lab_pin.sym} 7050 2830 0 1 {name=l916 lab=_163_}
C {devices/lab_pin.sym} 7450 2770 0 0 {name=l917 lab=cnt_6_}
C {devices/lab_pin.sym} 7450 2810 0 0 {name=l918 lab=cnt_5_}
C {devices/lab_pin.sym} 7450 2850 0 0 {name=l919 lab=cnt_4_}
C {devices/lab_pin.sym} 7450 2890 0 0 {name=l920 lab=_163_}
C {devices/lab_pin.sym} 7570 2830 0 1 {name=l921 lab=_169_}
C {devices/lab_pin.sym} 7970 2770 0 0 {name=l922 lab=_063_}
C {devices/lab_pin.sym} 7970 2810 0 0 {name=l923 lab=f_read}
C {devices/lab_pin.sym} 7970 2850 0 0 {name=l924 lab=net50}
C {devices/lab_pin.sym} 7970 2890 0 0 {name=l925 lab=_207_}
C {devices/lab_pin.sym} 8090 2830 0 1 {name=l926 lab=_223_}
C {devices/lab_pin.sym} 8490 2770 0 0 {name=l927 lab=_090_}
C {devices/lab_pin.sym} 8490 2810 0 0 {name=l928 lab=_091_}
C {devices/lab_pin.sym} 8490 2850 0 0 {name=l929 lab=_092_}
C {devices/lab_pin.sym} 8490 2890 0 0 {name=l930 lab=_093_}
C {devices/lab_pin.sym} 8610 2830 0 1 {name=l931 lab=_094_}
C {devices/lab_pin.sym} 9010 2770 0 0 {name=l932 lab=sr_7_}
C {devices/lab_pin.sym} 9010 2810 0 0 {name=l933 lab=_134_}
C {devices/lab_pin.sym} 9010 2850 0 0 {name=l934 lab=net56}
C {devices/lab_pin.sym} 9010 2890 0 0 {name=l935 lab=f_write}
C {devices/lab_pin.sym} 9130 2830 0 1 {name=l936 lab=_190_}
C {devices/lab_pin.sym} 9530 2780 0 0 {name=l937 lab=bitn_0_}
C {devices/lab_pin.sym} 9610 2780 0 1 {name=l938 lab=_062_}
C {devices/lab_pin.sym} 170 3040 0 0 {name=l939 lab=bitn_3_}
C {devices/lab_pin.sym} 250 3040 0 1 {name=l940 lab=_063_}
C {devices/lab_pin.sym} 690 3040 0 0 {name=l941 lab=state_3_}
C {devices/lab_pin.sym} 770 3040 0 1 {name=l942 lab=_064_}
C {devices/lab_pin.sym} 1210 3040 0 0 {name=l943 lab=net110}
C {devices/lab_pin.sym} 1290 3040 0 1 {name=l944 lab=_065_}
C {devices/lab_pin.sym} 1730 3040 0 0 {name=l945 lab=net12}
C {devices/lab_pin.sym} 1810 3040 0 1 {name=l946 lab=_066_}
C {devices/lab_pin.sym} 2250 3040 0 0 {name=l947 lab=net11}
C {devices/lab_pin.sym} 2330 3040 0 1 {name=l948 lab=_067_}
C {devices/lab_pin.sym} 2770 3040 0 0 {name=l949 lab=cnt_12_}
C {devices/lab_pin.sym} 2850 3040 0 1 {name=l950 lab=_068_}
C {devices/lab_pin.sym} 3290 3040 0 0 {name=l951 lab=net22}
C {devices/lab_pin.sym} 3370 3040 0 1 {name=l952 lab=_069_}
C {devices/lab_pin.sym} 3810 3040 0 0 {name=l953 lab=cnt_8_}
C {devices/lab_pin.sym} 3890 3040 0 1 {name=l954 lab=_070_}
C {devices/lab_pin.sym} 4330 3040 0 0 {name=l955 lab=cnt_5_}
C {devices/lab_pin.sym} 4410 3040 0 1 {name=l956 lab=_071_}
C {devices/lab_pin.sym} 4850 3040 0 0 {name=l957 lab=net17}
C {devices/lab_pin.sym} 4930 3040 0 1 {name=l958 lab=_072_}
C {devices/lab_pin.sym} 5370 3040 0 0 {name=l959 lab=net15}
C {devices/lab_pin.sym} 5450 3040 0 1 {name=l960 lab=_073_}
C {devices/lab_pin.sym} 5890 3040 0 0 {name=l961 lab=net14}
C {devices/lab_pin.sym} 5970 3040 0 1 {name=l962 lab=_074_}
C {devices/lab_pin.sym} 6410 3040 0 0 {name=l963 lab=net7}
C {devices/lab_pin.sym} 6490 3040 0 1 {name=l964 lab=_075_}
C {devices/lab_pin.sym} 6930 3040 0 0 {name=l965 lab=f_stop}
C {devices/lab_pin.sym} 7010 3040 0 1 {name=l966 lab=_076_}
C {devices/lab_pin.sym} 7450 3040 0 0 {name=l967 lab=_139_}
C {devices/lab_pin.sym} 7530 3040 0 1 {name=l968 lab=_140_}
C {devices/lab_pin.sym} 7970 3030 0 0 {name=l969 lab=state_3_}
C {devices/lab_pin.sym} 7970 3070 0 0 {name=l970 lab=state_2_}
C {devices/lab_pin.sym} 7970 3110 1 0 {name=l971 lab=_124_}
C {devices/lab_pin.sym} 8050 3050 0 1 {name=l972 lab=_188_}
C {devices/lab_pin.sym} 8490 3030 0 0 {name=l973 lab=rbit}
C {devices/lab_pin.sym} 8490 3070 0 0 {name=l974 lab=net26}
C {devices/lab_pin.sym} 8490 3110 1 0 {name=l975 lab=net57}
C {devices/lab_pin.sym} 8570 3050 0 1 {name=l976 lab=_211_}
C {devices/lab_pin.sym} 9010 3030 0 0 {name=l977 lab=net104}
C {devices/lab_pin.sym} 9010 3070 0 0 {name=l978 lab=_211_}
C {devices/lab_pin.sym} 9010 3110 1 0 {name=l979 lab=_210_}
C {devices/lab_pin.sym} 9090 3050 0 1 {name=l980 lab=_033_}
C {devices/lab_pin.sym} 9530 3030 0 0 {name=l981 lab=sr_0_}
C {devices/lab_pin.sym} 9530 3070 0 0 {name=l982 lab=net27}
C {devices/lab_pin.sym} 9530 3110 1 0 {name=l983 lab=net57}
C {devices/lab_pin.sym} 9610 3050 0 1 {name=l984 lab=_212_}
C {devices/lab_pin.sym} 170 3290 0 0 {name=l985 lab=net100}
C {devices/lab_pin.sym} 170 3330 0 0 {name=l986 lab=_212_}
C {devices/lab_pin.sym} 170 3370 1 0 {name=l987 lab=_210_}
C {devices/lab_pin.sym} 250 3310 0 1 {name=l988 lab=_034_}
C {devices/lab_pin.sym} 690 3290 0 0 {name=l989 lab=net100}
C {devices/lab_pin.sym} 690 3330 0 0 {name=l990 lab=net28}
C {devices/lab_pin.sym} 690 3370 1 0 {name=l991 lab=net57}
C {devices/lab_pin.sym} 770 3310 0 1 {name=l992 lab=_213_}
C {devices/lab_pin.sym} 1210 3290 0 0 {name=l993 lab=net101}
C {devices/lab_pin.sym} 1210 3330 0 0 {name=l994 lab=_213_}
C {devices/lab_pin.sym} 1210 3370 1 0 {name=l995 lab=_210_}
C {devices/lab_pin.sym} 1290 3310 0 1 {name=l996 lab=_035_}
C {devices/lab_pin.sym} 1730 3290 0 0 {name=l997 lab=sr_2_}
C {devices/lab_pin.sym} 1730 3330 0 0 {name=l998 lab=net29}
C {devices/lab_pin.sym} 1730 3370 1 0 {name=l999 lab=net57}
C {devices/lab_pin.sym} 1810 3310 0 1 {name=l1000 lab=_214_}
C {devices/lab_pin.sym} 2250 3290 0 0 {name=l1001 lab=net99}
C {devices/lab_pin.sym} 2250 3330 0 0 {name=l1002 lab=_214_}
C {devices/lab_pin.sym} 2250 3370 1 0 {name=l1003 lab=_210_}
C {devices/lab_pin.sym} 2330 3310 0 1 {name=l1004 lab=_036_}
C {devices/lab_pin.sym} 2770 3290 0 0 {name=l1005 lab=net99}
C {devices/lab_pin.sym} 2770 3330 0 0 {name=l1006 lab=net30}
C {devices/lab_pin.sym} 2770 3370 1 0 {name=l1007 lab=net58}
C {devices/lab_pin.sym} 2850 3310 0 1 {name=l1008 lab=_215_}
C {devices/lab_pin.sym} 3290 3290 0 0 {name=l1009 lab=net113}
C {devices/lab_pin.sym} 3290 3330 0 0 {name=l1010 lab=_215_}
C {devices/lab_pin.sym} 3290 3370 1 0 {name=l1011 lab=_210_}
C {devices/lab_pin.sym} 3370 3310 0 1 {name=l1012 lab=_037_}
C {devices/lab_pin.sym} 3810 3290 0 0 {name=l1013 lab=sr_4_}
C {devices/lab_pin.sym} 3810 3330 0 0 {name=l1014 lab=net31}
C {devices/lab_pin.sym} 3810 3370 1 0 {name=l1015 lab=net58}
C {devices/lab_pin.sym} 3890 3310 0 1 {name=l1016 lab=_216_}
C {devices/lab_pin.sym} 4330 3290 0 0 {name=l1017 lab=net114}
C {devices/lab_pin.sym} 4330 3330 0 0 {name=l1018 lab=_216_}
C {devices/lab_pin.sym} 4330 3370 1 0 {name=l1019 lab=_210_}
C {devices/lab_pin.sym} 4410 3310 0 1 {name=l1020 lab=_038_}
C {devices/lab_pin.sym} 4850 3290 0 0 {name=l1021 lab=sr_5_}
C {devices/lab_pin.sym} 4850 3330 0 0 {name=l1022 lab=net32}
C {devices/lab_pin.sym} 4850 3370 1 0 {name=l1023 lab=net58}
C {devices/lab_pin.sym} 4930 3310 0 1 {name=l1024 lab=_217_}
C {devices/lab_pin.sym} 5370 3290 0 0 {name=l1025 lab=net109}
C {devices/lab_pin.sym} 5370 3330 0 0 {name=l1026 lab=_217_}
C {devices/lab_pin.sym} 5370 3370 1 0 {name=l1027 lab=_210_}
C {devices/lab_pin.sym} 5450 3310 0 1 {name=l1028 lab=_039_}
C {devices/lab_pin.sym} 5890 3290 0 0 {name=l1029 lab=sr_6_}
C {devices/lab_pin.sym} 5890 3330 0 0 {name=l1030 lab=net33}
C {devices/lab_pin.sym} 5890 3370 1 0 {name=l1031 lab=state_0_}
C {devices/lab_pin.sym} 5970 3310 0 1 {name=l1032 lab=_218_}
C {devices/lab_pin.sym} 6410 3290 0 0 {name=l1033 lab=net97}
C {devices/lab_pin.sym} 6410 3330 0 0 {name=l1034 lab=_218_}
C {devices/lab_pin.sym} 6410 3370 1 0 {name=l1035 lab=_210_}
C {devices/lab_pin.sym} 6490 3310 0 1 {name=l1036 lab=_040_}
C {devices/lab_pin.sym} 6930 3290 0 0 {name=l1037 lab=sda_s}
C {devices/lab_pin.sym} 6930 3330 0 0 {name=l1038 lab=net108}
C {devices/lab_pin.sym} 6930 3370 1 0 {name=l1039 lab=_219_}
C {devices/lab_pin.sym} 7010 3310 0 1 {name=l1040 lab=_041_}
C {devices/lab_pin.sym} 7450 3290 0 0 {name=l1041 lab=net116}
C {devices/lab_pin.sym} 7450 3330 0 0 {name=l1042 lab=net4}
C {devices/lab_pin.sym} 7450 3370 1 0 {name=l1043 lab=_145_}
C {devices/lab_pin.sym} 7530 3310 0 1 {name=l1044 lab=_042_}
C {devices/lab_pin.sym} 7970 3290 0 0 {name=l1045 lab=net102}
C {devices/lab_pin.sym} 7970 3330 0 0 {name=l1046 lab=net1}
C {devices/lab_pin.sym} 7970 3370 1 0 {name=l1047 lab=_145_}
C {devices/lab_pin.sym} 8050 3310 0 1 {name=l1048 lab=_045_}
C {devices/lab_pin.sym} 8490 3290 0 0 {name=l1049 lab=scl_s}
C {devices/lab_pin.sym} 8490 3330 0 0 {name=l1050 lab=scl_q_1_}
C {devices/lab_pin.sym} 8490 3370 1 0 {name=l1051 lab=_221_}
C {devices/lab_pin.sym} 8570 3310 0 1 {name=l1052 lab=_046_}
C {devices/lab_pin.sym} 9010 3290 0 0 {name=l1053 lab=sda_s}
C {devices/lab_pin.sym} 9010 3330 0 0 {name=l1054 lab=sda_q_1_}
C {devices/lab_pin.sym} 9010 3370 1 0 {name=l1055 lab=_222_}
C {devices/lab_pin.sym} 9090 3310 0 1 {name=l1056 lab=_047_}
C {devices/lab_pin.sym} 9530 3290 0 0 {name=l1057 lab=net90}
C {devices/lab_pin.sym} 9530 3330 0 0 {name=l1058 lab=rbit}
C {devices/lab_pin.sym} 9530 3370 1 0 {name=l1059 lab=_223_}
C {devices/lab_pin.sym} 9610 3310 0 1 {name=l1060 lab=_048_}
C {devices/lab_pin.sym} 170 3550 0 0 {name=l1061 lab=net79}
C {devices/lab_pin.sym} 170 3590 0 0 {name=l1062 lab=sr_0_}
C {devices/lab_pin.sym} 170 3630 1 0 {name=l1063 lab=_223_}
C {devices/lab_pin.sym} 250 3570 0 1 {name=l1064 lab=_049_}
C {devices/lab_pin.sym} 690 3550 0 0 {name=l1065 lab=net83}
C {devices/lab_pin.sym} 690 3590 0 0 {name=l1066 lab=sr_1_}
C {devices/lab_pin.sym} 690 3630 1 0 {name=l1067 lab=_223_}
C {devices/lab_pin.sym} 770 3570 0 1 {name=l1068 lab=_050_}
C {devices/lab_pin.sym} 1210 3550 0 0 {name=l1069 lab=net77}
C {devices/lab_pin.sym} 1210 3590 0 0 {name=l1070 lab=sr_2_}
C {devices/lab_pin.sym} 1210 3630 1 0 {name=l1071 lab=_223_}
C {devices/lab_pin.sym} 1290 3570 0 1 {name=l1072 lab=_051_}
C {devices/lab_pin.sym} 1730 3550 0 0 {name=l1073 lab=net81}
C {devices/lab_pin.sym} 1730 3590 0 0 {name=l1074 lab=sr_3_}
C {devices/lab_pin.sym} 1730 3630 1 0 {name=l1075 lab=_223_}
C {devices/lab_pin.sym} 1810 3570 0 1 {name=l1076 lab=_052_}
C {devices/lab_pin.sym} 2250 3550 0 0 {name=l1077 lab=net86}
C {devices/lab_pin.sym} 2250 3590 0 0 {name=l1078 lab=sr_4_}
C {devices/lab_pin.sym} 2250 3630 1 0 {name=l1079 lab=_223_}
C {devices/lab_pin.sym} 2330 3570 0 1 {name=l1080 lab=_053_}
C {devices/lab_pin.sym} 2770 3550 0 0 {name=l1081 lab=net92}
C {devices/lab_pin.sym} 2770 3590 0 0 {name=l1082 lab=sr_5_}
C {devices/lab_pin.sym} 2770 3630 1 0 {name=l1083 lab=_223_}
C {devices/lab_pin.sym} 2850 3570 0 1 {name=l1084 lab=_054_}
C {devices/lab_pin.sym} 3290 3550 0 0 {name=l1085 lab=net88}
C {devices/lab_pin.sym} 3290 3590 0 0 {name=l1086 lab=sr_6_}
C {devices/lab_pin.sym} 3290 3630 1 0 {name=l1087 lab=_223_}
C {devices/lab_pin.sym} 3370 3570 0 1 {name=l1088 lab=_055_}
C {devices/lab_pin.sym} 3810 3550 0 0 {name=l1089 lab=sda_s}
C {devices/lab_pin.sym} 3810 3590 0 0 {name=l1090 lab=net95}
C {devices/lab_pin.sym} 3810 3630 1 0 {name=l1091 lab=_225_}
C {devices/lab_pin.sym} 3890 3570 0 1 {name=l1092 lab=_056_}
C {devices/lab_pin.sym} 4330 3550 0 0 {name=l1093 lab=_229_}
C {devices/lab_pin.sym} 4330 3590 0 0 {name=l1094 lab=_155_}
C {devices/lab_pin.sym} 4330 3630 1 0 {name=l1095 lab=state_0_}
C {devices/lab_pin.sym} 4410 3570 0 1 {name=l1096 lab=_230_}
C {devices/lab_pin.sym} 4850 3550 0 0 {name=l1097 lab=_230_}
C {devices/lab_pin.sym} 4850 3590 0 0 {name=l1098 lab=net107}
C {devices/lab_pin.sym} 4850 3630 1 0 {name=l1099 lab=_228_}
C {devices/lab_pin.sym} 4930 3570 0 1 {name=l1100 lab=_057_}
C {devices/lab_pin.sym} 5370 3550 0 0 {name=l1101 lab=_235_}
C {devices/lab_pin.sym} 5370 3590 0 0 {name=l1102 lab=phase_2_}
C {devices/lab_pin.sym} 5370 3630 1 0 {name=l1103 lab=_157_}
C {devices/lab_pin.sym} 5450 3570 0 1 {name=l1104 lab=_061_}
C {devices/lab_pin.sym} 5890 3550 0 0 {name=l1105 lab=net18}
C {devices/lab_pin.sym} 5890 3590 0 0 {name=l1106 lab=_071_}
C {devices/lab_pin.sym} 6010 3570 0 1 {name=l1107 lab=_092_}
C {devices/lab_pin.sym} 6410 3550 0 0 {name=l1108 lab=phase_0_}
C {devices/lab_pin.sym} 6410 3590 0 0 {name=l1109 lab=phase_1_}
C {devices/lab_pin.sym} 6530 3570 0 1 {name=l1110 lab=_123_}
C {devices/lab_pin.sym} 6930 3550 0 0 {name=l1111 lab=state_2_}
C {devices/lab_pin.sym} 6930 3590 0 0 {name=l1112 lab=_130_}
C {devices/lab_pin.sym} 7050 3570 0 1 {name=l1113 lab=_131_}
C {devices/lab_pin.sym} 7450 3550 0 0 {name=l1114 lab=state_1_}
C {devices/lab_pin.sym} 7450 3590 0 0 {name=l1115 lab=_130_}
C {devices/lab_pin.sym} 7570 3570 0 1 {name=l1116 lab=_135_}
C {devices/lab_pin.sym} 7970 3550 0 0 {name=l1117 lab=net58}
C {devices/lab_pin.sym} 7970 3590 0 0 {name=l1118 lab=net5}
C {devices/lab_pin.sym} 8090 3570 0 1 {name=l1119 lab=_146_}
C {devices/lab_pin.sym} 8490 3550 0 0 {name=l1120 lab=cnt_1_}
C {devices/lab_pin.sym} 8490 3590 0 0 {name=l1121 lab=cnt_0_}
C {devices/lab_pin.sym} 8610 3570 0 1 {name=l1122 lab=_160_}
C {devices/lab_pin.sym} 9010 3550 0 0 {name=l1123 lab=cnt_4_}
C {devices/lab_pin.sym} 9010 3590 0 0 {name=l1124 lab=_163_}
C {devices/lab_pin.sym} 9130 3570 0 1 {name=l1125 lab=_165_}
C {devices/lab_pin.sym} 9530 3550 0 0 {name=l1126 lab=_071_}
C {devices/lab_pin.sym} 9530 3590 0 0 {name=l1127 lab=_165_}
C {devices/lab_pin.sym} 9650 3570 0 1 {name=l1128 lab=_168_}
C {devices/lab_pin.sym} 170 3810 0 0 {name=l1129 lab=cnt_7_}
C {devices/lab_pin.sym} 170 3850 0 0 {name=l1130 lab=_169_}
C {devices/lab_pin.sym} 290 3830 0 1 {name=l1131 lab=_171_}
C {devices/lab_pin.sym} 690 3810 0 0 {name=l1132 lab=_070_}
C {devices/lab_pin.sym} 690 3850 0 0 {name=l1133 lab=_171_}
C {devices/lab_pin.sym} 810 3830 0 1 {name=l1134 lab=_174_}
C {devices/lab_pin.sym} 1210 3810 0 0 {name=l1135 lab=cnt_10_}
C {devices/lab_pin.sym} 1210 3850 0 0 {name=l1136 lab=_175_}
C {devices/lab_pin.sym} 1330 3830 0 1 {name=l1137 lab=_177_}
C {devices/lab_pin.sym} 1730 3810 0 0 {name=l1138 lab=cnt_13_}
C {devices/lab_pin.sym} 1730 3850 0 0 {name=l1139 lab=_182_}
C {devices/lab_pin.sym} 1850 3830 0 1 {name=l1140 lab=_184_}
C {devices/lab_pin.sym} 2250 3810 0 0 {name=l1141 lab=state_1_}
C {devices/lab_pin.sym} 2250 3850 0 0 {name=l1142 lab=_124_}
C {devices/lab_pin.sym} 2370 3830 0 1 {name=l1143 lab=_201_}
C {devices/lab_pin.sym} 2770 3810 0 0 {name=l1144 lab=bitn_1_}
C {devices/lab_pin.sym} 2770 3850 0 0 {name=l1145 lab=bitn_0_}
C {devices/lab_pin.sym} 2890 3830 0 1 {name=l1146 lab=_205_}
C {devices/lab_pin.sym} 3290 3810 0 0 {name=l1147 lab=f_write}
C {devices/lab_pin.sym} 3290 3850 0 0 {name=l1148 lab=net53}
C {devices/lab_pin.sym} 3410 3830 0 1 {name=l1149 lab=_224_}
C {devices/lab_pin.sym} 3810 3810 0 0 {name=l1150 lab=net19}
C {devices/lab_pin.sym} 3810 3850 0 0 {name=l1151 lab=cnt_6_}
C {devices/lab_pin.sym} 3930 3830 0 1 {name=l1152 lab=_085_}
C {devices/lab_pin.sym} 4330 3810 0 0 {name=l1153 lab=net20}
C {devices/lab_pin.sym} 4330 3850 0 0 {name=l1154 lab=cnt_7_}
C {devices/lab_pin.sym} 4450 3830 0 1 {name=l1155 lab=_086_}
C {devices/lab_pin.sym} 4850 3810 0 0 {name=l1156 lab=cnt_6_}
C {devices/lab_pin.sym} 4850 3850 0 0 {name=l1157 lab=net19}
C {devices/lab_pin.sym} 4970 3830 0 1 {name=l1158 lab=_087_}
C {devices/lab_pin.sym} 5370 3810 0 0 {name=l1159 lab=cnt_7_}
C {devices/lab_pin.sym} 5370 3850 0 0 {name=l1160 lab=net20}
C {devices/lab_pin.sym} 5490 3830 0 1 {name=l1161 lab=_088_}
C {devices/lab_pin.sym} 5890 3810 0 0 {name=l1162 lab=cnt_3_}
C {devices/lab_pin.sym} 5890 3850 0 0 {name=l1163 lab=net16}
C {devices/lab_pin.sym} 6010 3830 0 1 {name=l1164 lab=_091_}
C {devices/lab_pin.sym} 6410 3810 0 0 {name=l1165 lab=cnt_14_}
C {devices/lab_pin.sym} 6410 3850 0 0 {name=l1166 lab=cnt_13_}
C {devices/lab_pin.sym} 6410 3890 0 0 {name=l1167 lab=_182_}
C {devices/lab_pin.sym} 6530 3850 0 1 {name=l1168 lab=_186_}
C {devices/lab_pin.sym} 6930 3810 0 0 {name=l1169 lab=phase_0_}
C {devices/lab_pin.sym} 6930 3850 0 0 {name=l1170 lab=phase_1_}
C {devices/lab_pin.sym} 6930 3890 0 0 {name=l1171 lab=phase_2_}
C {devices/lab_pin.sym} 7050 3850 0 1 {name=l1172 lab=_234_}
C {devices/lab_pin.sym} 7450 3810 0 0 {name=l1173 lab=_098_}
C {devices/lab_pin.sym} 7450 3850 0 0 {name=l1174 lab=_099_}
C {devices/lab_pin.sym} 7570 3830 0 1 {name=l1175 lab=_100_}
C {devices/lab_pin.sym} 7970 3810 0 0 {name=l1176 lab=_069_}
C {devices/lab_pin.sym} 7970 3850 0 0 {name=l1177 lab=cnt_9_}
C {devices/lab_pin.sym} 8090 3830 0 1 {name=l1178 lab=_107_}
C {devices/lab_pin.sym} 8490 3810 0 0 {name=l1179 lab=_105_}
C {devices/lab_pin.sym} 8490 3850 0 0 {name=l1180 lab=_113_}
C {devices/lab_pin.sym} 8610 3830 0 1 {name=l1181 lab=_114_}
C {devices/lab_pin.sym} 9010 3810 0 0 {name=l1182 lab=_107_}
C {devices/lab_pin.sym} 9010 3850 0 0 {name=l1183 lab=_112_}
C {devices/lab_pin.sym} 9130 3830 0 1 {name=l1184 lab=_117_}
C {devices/lab_pin.sym} 9530 3810 0 0 {name=l1185 lab=net55}
C {devices/lab_pin.sym} 9530 3850 0 0 {name=l1186 lab=_128_}
C {devices/lab_pin.sym} 9650 3830 0 1 {name=l1187 lab=_139_}
C {devices/lab_pin.sym} 170 4070 0 0 {name=l1188 lab=f_write}
C {devices/lab_pin.sym} 170 4110 0 0 {name=l1189 lab=f_read}
C {devices/lab_pin.sym} 290 4090 0 1 {name=l1190 lab=_141_}
C {devices/lab_pin.sym} 690 4070 0 0 {name=l1191 lab=net57}
C {devices/lab_pin.sym} 690 4110 0 0 {name=l1192 lab=_121_}
C {devices/lab_pin.sym} 810 4090 0 1 {name=l1193 lab=_157_}
C {devices/lab_pin.sym} 1210 4070 0 0 {name=l1194 lab=_071_}
C {devices/lab_pin.sym} 1210 4110 0 0 {name=l1195 lab=_165_}
C {devices/lab_pin.sym} 1330 4090 0 1 {name=l1196 lab=_167_}
C {devices/lab_pin.sym} 1730 4070 0 0 {name=l1197 lab=f_write}
C {devices/lab_pin.sym} 1730 4110 0 0 {name=l1198 lab=f_nack}
C {devices/lab_pin.sym} 1850 4090 0 1 {name=l1199 lab=_189_}
C {devices/lab_pin.sym} 2250 4070 0 0 {name=l1200 lab=phase_2_}
C {devices/lab_pin.sym} 2250 4110 0 0 {name=l1201 lab=_125_}
C {devices/lab_pin.sym} 2370 4090 0 1 {name=l1202 lab=_193_}
C {devices/lab_pin.sym} 2770 4070 0 0 {name=l1203 lab=net75}
C {devices/lab_pin.sym} 2770 4110 0 0 {name=l1204 lab=_197_}
C {devices/lab_pin.sym} 2890 4090 0 1 {name=l1205 lab=_021_}
C {devices/lab_pin.sym} 3290 4070 0 0 {name=l1206 lab=net76}
C {devices/lab_pin.sym} 3290 4110 0 0 {name=l1207 lab=_199_}
C {devices/lab_pin.sym} 3410 4090 0 1 {name=l1208 lab=_017_}
C {devices/lab_pin.sym} 3810 4070 0 0 {name=l1209 lab=_145_}
C {devices/lab_pin.sym} 3810 4110 0 0 {name=l1210 lab=net52}
C {devices/lab_pin.sym} 3930 4090 0 1 {name=l1211 lab=_203_}
C {devices/lab_pin.sym} 4330 4070 0 0 {name=l1212 lab=net6}
C {devices/lab_pin.sym} 4330 4110 0 0 {name=l1213 lab=_146_}
C {devices/lab_pin.sym} 4450 4090 0 1 {name=l1214 lab=_220_}
C {devices/lab_pin.sym} 4850 4070 0 0 {name=l1215 lab=net58}
C {devices/lab_pin.sym} 4850 4110 0 0 {name=l1216 lab=_139_}
C {devices/lab_pin.sym} 4970 4090 0 1 {name=l1217 lab=_231_}
C {devices/lab_pin.sym} 5370 4070 0 0 {name=l1218 lab=state_2_}
C {devices/lab_pin.sym} 5370 4110 0 0 {name=l1219 lab=net56}
C {devices/lab_pin.sym} 5370 4150 0 0 {name=l1220 lab=state_3_}
C {devices/lab_pin.sym} 5490 4110 0 1 {name=l1221 lab=_078_}
C {devices/lab_pin.sym} 5890 4070 0 0 {name=l1222 lab=bitn_2_}
C {devices/lab_pin.sym} 5890 4110 0 0 {name=l1223 lab=_063_}
C {devices/lab_pin.sym} 5890 4150 0 0 {name=l1224 lab=_132_}
C {devices/lab_pin.sym} 6010 4110 0 1 {name=l1225 lab=_133_}
C {devices/lab_pin.sym} 6410 4070 0 0 {name=l1226 lab=net3}
C {devices/lab_pin.sym} 6410 4110 0 0 {name=l1227 lab=net2}
C {devices/lab_pin.sym} 6410 4150 0 0 {name=l1228 lab=net6}
C {devices/lab_pin.sym} 6530 4110 0 1 {name=l1229 lab=_144_}
C {devices/lab_pin.sym} 6930 4070 0 0 {name=l1230 lab=net57}
C {devices/lab_pin.sym} 6930 4110 0 0 {name=l1231 lab=net54}
C {devices/lab_pin.sym} 6930 4150 0 0 {name=l1232 lab=_121_}
C {devices/lab_pin.sym} 7050 4110 0 1 {name=l1233 lab=_158_}
C {devices/lab_pin.sym} 7450 4070 0 0 {name=l1234 lab=scl_s}
C {devices/lab_pin.sym} 7450 4110 0 0 {name=l1235 lab=_077_}
C {devices/lab_pin.sym} 7450 4150 0 0 {name=l1236 lab=net55}
C {devices/lab_pin.sym} 7570 4110 0 1 {name=l1237 lab=_080_}
C {devices/lab_pin.sym} 7970 4070 0 0 {name=l1238 lab=phase_0_}
C {devices/lab_pin.sym} 7970 4110 0 0 {name=l1239 lab=phase_2_}
C {devices/lab_pin.sym} 7970 4150 0 0 {name=l1240 lab=phase_1_}
C {devices/lab_pin.sym} 8090 4110 0 1 {name=l1241 lab=_130_}
C {devices/lab_pin.sym} 8490 4070 0 0 {name=l1242 lab=_097_}
C {devices/lab_pin.sym} 8490 4110 0 0 {name=l1243 lab=_114_}
C {devices/lab_pin.sym} 8490 4150 0 0 {name=l1244 lab=_119_}
C {devices/lab_pin.sym} 8490 4190 0 0 {name=l1245 lab=_105_}
C {devices/lab_pin.sym} 8650 4130 0 1 {name=l1246 lab=_120_}
C {devices/lab_pin.sym} 9010 4070 0 0 {name=l1247 lab=_063_}
C {devices/lab_pin.sym} 9010 4110 0 0 {name=l1248 lab=_208_}
C {devices/lab_pin.sym} 9010 4150 0 0 {name=l1249 lab=_209_}
C {devices/lab_pin.sym} 9010 4190 0 0 {name=l1250 lab=_203_}
C {devices/lab_pin.sym} 9170 4130 0 1 {name=l1251 lab=_032_}
C {devices/lab_pin.sym} 9530 4070 0 0 {name=l1252 lab=phase_0_}
C {devices/lab_pin.sym} 9530 4110 0 0 {name=l1253 lab=phase_1_}
C {devices/lab_pin.sym} 9530 4150 0 0 {name=l1254 lab=phase_2_}
C {devices/lab_pin.sym} 9690 4110 0 1 {name=l1255 lab=_126_}
C {devices/lab_pin.sym} 170 4330 0 0 {name=l1256 lab=f_write}
C {devices/lab_pin.sym} 170 4370 0 0 {name=l1257 lab=f_read}
C {devices/lab_pin.sym} 170 4410 0 0 {name=l1258 lab=state_2_}
C {devices/lab_pin.sym} 330 4370 0 1 {name=l1259 lab=_151_}
C {devices/lab_pin.sym} 690 4330 0 0 {name=l1260 lab=net105}
C {devices/lab_pin.sym} 690 4370 0 0 {name=l1261 lab=net75}
C {devices/lab_pin.sym} 690 4410 0 0 {name=l1262 lab=_198_}
C {devices/lab_pin.sym} 850 4370 0 1 {name=l1263 lab=_022_}
C {devices/lab_pin.sym} 1210 4330 0 0 {name=l1264 lab=net76}
C {devices/lab_pin.sym} 1210 4370 0 0 {name=l1265 lab=net98}
C {devices/lab_pin.sym} 1210 4410 0 0 {name=l1266 lab=_200_}
C {devices/lab_pin.sym} 1370 4370 0 1 {name=l1267 lab=_018_}
C {devices/lab_pin.sym} 1730 4330 0 0 {name=l1268 lab=_062_}
C {devices/lab_pin.sym} 1730 4370 0 0 {name=l1269 lab=_203_}
C {devices/lab_pin.sym} 1730 4410 0 0 {name=l1270 lab=_204_}
C {devices/lab_pin.sym} 1890 4370 0 1 {name=l1271 lab=_029_}
C {devices/lab_pin.sym} 2250 4330 0 0 {name=l1272 lab=_126_}
C {devices/lab_pin.sym} 2250 4370 0 0 {name=l1273 lab=_127_}
C {devices/lab_pin.sym} 2250 4410 0 0 {name=l1274 lab=_124_}
C {devices/lab_pin.sym} 2410 4370 0 1 {name=l1275 lab=_128_}
C {devices/lab_pin.sym} 2770 4330 0 0 {name=l1276 lab=_145_}
C {devices/lab_pin.sym} 2770 4370 0 0 {name=l1277 lab=net50}
C {devices/lab_pin.sym} 2770 4410 0 0 {name=l1278 lab=_207_}
C {devices/lab_pin.sym} 2930 4370 0 1 {name=l1279 lab=_208_}
C {devices/lab_pin.sym} 3290 4330 0 0 {name=l1280 lab=_108_}
C {devices/lab_pin.sym} 3290 4370 0 0 {name=l1281 lab=_109_}
C {devices/lab_pin.sym} 3290 4410 0 0 {name=l1282 lab=_111_}
C {devices/lab_pin.sym} 3450 4370 0 1 {name=l1283 lab=_118_}
C {devices/lab_pin.sym} 3810 4330 0 0 {name=l1284 lab=net2}
C {devices/lab_pin.sym} 3810 4370 0 0 {name=l1285 lab=net6}
C {devices/lab_pin.sym} 3810 4410 0 0 {name=l1286 lab=net3}
C {devices/lab_pin.sym} 3970 4370 0 1 {name=l1287 lab=_149_}
C {devices/lab_pin.sym} 4330 4330 0 0 {name=l1288 lab=f_write}
C {devices/lab_pin.sym} 4330 4370 0 0 {name=l1289 lab=_145_}
C {devices/lab_pin.sym} 4330 4410 0 0 {name=l1290 lab=_220_}
C {devices/lab_pin.sym} 4490 4370 0 1 {name=l1291 lab=_043_}
C {devices/lab_pin.sym} 4850 4330 0 0 {name=l1292 lab=_073_}
C {devices/lab_pin.sym} 4850 4370 0 0 {name=l1293 lab=cnt_2_}
C {devices/lab_pin.sym} 4850 4410 0 0 {name=l1294 lab=_074_}
C {devices/lab_pin.sym} 4850 4450 0 0 {name=l1295 lab=cnt_1_}
C {devices/lab_pin.sym} 5010 4390 0 1 {name=l1296 lab=_083_}
C {devices/lab_pin.sym} 5370 4330 0 0 {name=l1297 lab=net103}
C {devices/lab_pin.sym} 5370 4370 0 0 {name=l1298 lab=_079_}
C {devices/lab_pin.sym} 5370 4410 0 0 {name=l1299 lab=_195_}
C {devices/lab_pin.sym} 5370 4450 0 0 {name=l1300 lab=_196_}
C {devices/lab_pin.sym} 5530 4390 0 1 {name=l1301 lab=_020_}
C {devices/lab_pin.sym} 5890 4330 0 0 {name=l1302 lab=phase_0_}
C {devices/lab_pin.sym} 5890 4370 0 0 {name=l1303 lab=_121_}
C {devices/lab_pin.sym} 5890 4410 0 0 {name=l1304 lab=_157_}
C {devices/lab_pin.sym} 5890 4450 0 0 {name=l1305 lab=_232_}
C {devices/lab_pin.sym} 6050 4390 0 1 {name=l1306 lab=_059_}
C {devices/lab_pin.sym} 6410 4330 0 0 {name=l1307 lab=net58}
C {devices/lab_pin.sym} 6410 4370 0 0 {name=l1308 lab=_154_}
C {devices/lab_pin.sym} 6410 4410 0 0 {name=l1309 lab=_155_}
C {devices/lab_pin.sym} 6410 4450 0 0 {name=l1310 lab=_146_}
C {devices/lab_pin.sym} 6570 4390 0 1 {name=l1311 lab=_016_}
C {devices/lab_pin.sym} 6930 4330 0 0 {name=l1312 lab=_122_}
C {devices/lab_pin.sym} 6930 4370 0 0 {name=l1313 lab=_140_}
C {devices/lab_pin.sym} 6930 4410 0 0 {name=l1314 lab=_153_}
C {devices/lab_pin.sym} 6930 4450 0 0 {name=l1315 lab=_138_}
C {devices/lab_pin.sym} 7090 4390 0 1 {name=l1316 lab=_154_}
C {devices/lab_pin.sym} 7450 4330 0 0 {name=l1317 lab=net115}
C {devices/lab_pin.sym} 7450 4370 0 0 {name=l1318 lab=_079_}
C {devices/lab_pin.sym} 7450 4410 0 0 {name=l1319 lab=_187_}
C {devices/lab_pin.sym} 7450 4450 0 0 {name=l1320 lab=_192_}
C {devices/lab_pin.sym} 7610 4390 0 1 {name=l1321 lab=_024_}
C {devices/lab_pin.sym} 7970 4330 0 0 {name=l1322 lab=_145_}
C {devices/lab_pin.sym} 7970 4370 0 0 {name=l1323 lab=net50}
C {devices/lab_pin.sym} 7970 4410 0 0 {name=l1324 lab=bitn_1_}
C {devices/lab_pin.sym} 7970 4450 0 0 {name=l1325 lab=bitn_0_}
C {devices/lab_pin.sym} 8130 4390 0 1 {name=l1326 lab=_206_}
C {devices/lab_pin.sym} 8490 4330 0 0 {name=l1327 lab=net118}
C {devices/lab_pin.sym} 8490 4370 0 0 {name=l1328 lab=_206_}
C {devices/lab_pin.sym} 8490 4410 0 0 {name=l1329 lab=_208_}
C {devices/lab_pin.sym} 8490 4450 0 0 {name=l1330 lab=_146_}
C {devices/lab_pin.sym} 8650 4390 0 1 {name=l1331 lab=_031_}
C {devices/lab_pin.sym} 9010 4330 0 0 {name=l1332 lab=state_0_}
C {devices/lab_pin.sym} 9010 4370 0 0 {name=l1333 lab=_227_}
C {devices/lab_pin.sym} 9010 4410 0 0 {name=l1334 lab=_187_}
C {devices/lab_pin.sym} 9010 4450 0 0 {name=l1335 lab=_146_}
C {devices/lab_pin.sym} 9170 4390 0 1 {name=l1336 lab=_228_}
C {devices/lab_pin.sym} 9530 4330 0 0 {name=l1337 lab=_064_}
C {devices/lab_pin.sym} 9530 4370 0 0 {name=l1338 lab=_129_}
C {devices/lab_pin.sym} 9530 4410 0 0 {name=l1339 lab=_154_}
C {devices/lab_pin.sym} 9530 4450 0 0 {name=l1340 lab=_156_}
C {devices/lab_pin.sym} 9690 4390 0 1 {name=l1341 lab=_025_}
C {devices/lab_pin.sym} 170 4590 0 0 {name=l1342 lab=state_2_}
C {devices/lab_pin.sym} 170 4630 0 0 {name=l1343 lab=state_1_}
C {devices/lab_pin.sym} 170 4670 0 0 {name=l1344 lab=f_stop}
C {devices/lab_pin.sym} 170 4710 0 0 {name=l1345 lab=net35}
C {devices/lab_pin.sym} 170 4750 0 0 {name=l1346 lab=_137_}
C {devices/lab_pin.sym} 330 4670 0 1 {name=l1347 lab=_229_}
C {devices/lab_pin.sym} 690 4590 0 0 {name=l1348 lab=_072_}
C {devices/lab_pin.sym} 690 4630 0 0 {name=l1349 lab=cnt_4_}
C {devices/lab_pin.sym} 810 4610 0 1 {name=l1350 lab=_093_}
C {devices/lab_pin.sym} 1210 4590 0 0 {name=l1351 lab=_101_}
C {devices/lab_pin.sym} 1210 4630 0 0 {name=l1352 lab=_115_}
C {devices/lab_pin.sym} 1330 4610 0 1 {name=l1353 lab=_116_}
C {devices/lab_pin.sym} 1730 4590 0 0 {name=l1354 lab=phase_0_}
C {devices/lab_pin.sym} 1730 4630 0 0 {name=l1355 lab=phase_1_}
C {devices/lab_pin.sym} 1850 4610 0 1 {name=l1356 lab=_125_}
C {devices/lab_pin.sym} 2250 4590 0 0 {name=l1357 lab=_122_}
C {devices/lab_pin.sym} 2250 4630 0 0 {name=l1358 lab=_128_}
C {devices/lab_pin.sym} 2370 4610 0 1 {name=l1359 lab=_129_}
C {devices/lab_pin.sym} 2770 4590 0 0 {name=l1360 lab=bitn_1_}
C {devices/lab_pin.sym} 2770 4630 0 0 {name=l1361 lab=bitn_0_}
C {devices/lab_pin.sym} 2890 4610 0 1 {name=l1362 lab=_132_}
C {devices/lab_pin.sym} 3290 4590 0 0 {name=l1363 lab=cnt_1_}
C {devices/lab_pin.sym} 3290 4630 0 0 {name=l1364 lab=cnt_0_}
C {devices/lab_pin.sym} 3410 4610 0 1 {name=l1365 lab=_159_}
C {devices/lab_pin.sym} 3810 4590 0 0 {name=l1366 lab=cnt_3_}
C {devices/lab_pin.sym} 3810 4630 0 0 {name=l1367 lab=_162_}
C {devices/lab_pin.sym} 3930 4610 0 1 {name=l1368 lab=_164_}
C {devices/lab_pin.sym} 4330 4590 0 0 {name=l1369 lab=cnt_4_}
C {devices/lab_pin.sym} 4330 4630 0 0 {name=l1370 lab=_163_}
C {devices/lab_pin.sym} 4450 4610 0 1 {name=l1371 lab=_166_}
C {devices/lab_pin.sym} 4850 4590 0 0 {name=l1372 lab=cnt_6_}
C {devices/lab_pin.sym} 4850 4630 0 0 {name=l1373 lab=_167_}
C {devices/lab_pin.sym} 4970 4610 0 1 {name=l1374 lab=_170_}
C {devices/lab_pin.sym} 5370 4590 0 0 {name=l1375 lab=cnt_7_}
C {devices/lab_pin.sym} 5370 4630 0 0 {name=l1376 lab=_169_}
C {devices/lab_pin.sym} 5490 4610 0 1 {name=l1377 lab=_172_}
C {devices/lab_pin.sym} 5890 4590 0 0 {name=l1378 lab=cnt_9_}
C {devices/lab_pin.sym} 5890 4630 0 0 {name=l1379 lab=_173_}
C {devices/lab_pin.sym} 6010 4610 0 1 {name=l1380 lab=_176_}
C {devices/lab_pin.sym} 6410 4590 0 0 {name=l1381 lab=cnt_10_}
C {devices/lab_pin.sym} 6410 4630 0 0 {name=l1382 lab=_175_}
C {devices/lab_pin.sym} 6530 4610 0 1 {name=l1383 lab=_178_}
C {devices/lab_pin.sym} 6930 4590 0 0 {name=l1384 lab=cnt_12_}
C {devices/lab_pin.sym} 6930 4630 0 0 {name=l1385 lab=_179_}
C {devices/lab_pin.sym} 7050 4610 0 1 {name=l1386 lab=_181_}
C {devices/lab_pin.sym} 7450 4590 0 0 {name=l1387 lab=cnt_13_}
C {devices/lab_pin.sym} 7450 4630 0 0 {name=l1388 lab=_182_}
C {devices/lab_pin.sym} 7570 4610 0 1 {name=l1389 lab=_183_}
C {devices/lab_pin.sym} 7970 4590 0 0 {name=l1390 lab=state_2_}
C {devices/lab_pin.sym} 7970 4630 0 0 {name=l1391 lab=net56}
C {devices/lab_pin.sym} 7970 4670 0 0 {name=l1392 lab=state_3_}
C {devices/lab_pin.sym} 8090 4630 0 1 {name=l1393 lab=_079_}
C {devices/lab_pin.sym} 8490 4590 0 0 {name=l1394 lab=_102_}
C {devices/lab_pin.sym} 8490 4630 0 0 {name=l1395 lab=_103_}
C {devices/lab_pin.sym} 8490 4670 0 0 {name=l1396 lab=_104_}
C {devices/lab_pin.sym} 8610 4630 0 1 {name=l1397 lab=_105_}
C {devices/lab_pin.sym} 9010 4590 0 0 {name=l1398 lab=bitn_2_}
C {devices/lab_pin.sym} 9010 4630 0 0 {name=l1399 lab=_063_}
C {devices/lab_pin.sym} 9010 4670 0 0 {name=l1400 lab=_132_}
C {devices/lab_pin.sym} 9130 4630 0 1 {name=l1401 lab=_134_}
C {devices/lab_pin.sym} 9530 4590 0 0 {name=l1402 lab=net55}
C {devices/lab_pin.sym} 9530 4630 0 0 {name=l1403 lab=_188_}
C {devices/lab_pin.sym} 9530 4670 0 0 {name=l1404 lab=_191_}
C {devices/lab_pin.sym} 9650 4630 0 1 {name=l1405 lab=_192_}
C {devices/lab_pin.sym} 170 4850 0 0 {name=l1406 lab=net57}
C {devices/lab_pin.sym} 170 4890 0 0 {name=l1407 lab=_122_}
C {devices/lab_pin.sym} 170 4930 0 0 {name=l1408 lab=_135_}
C {devices/lab_pin.sym} 290 4890 0 1 {name=l1409 lab=_219_}
C {devices/lab_pin.sym} 690 4850 0 0 {name=l1410 lab=phase_1_}
C {devices/lab_pin.sym} 690 4890 0 0 {name=l1411 lab=phase_2_}
C {devices/lab_pin.sym} 690 4930 0 0 {name=l1412 lab=phase_0_}
C {devices/lab_pin.sym} 810 4890 0 1 {name=l1413 lab=_077_}
C {devices/lab_pin.sym} 1210 4850 0 0 {name=l1414 lab=_108_}
C {devices/lab_pin.sym} 1210 4890 0 0 {name=l1415 lab=_109_}
C {devices/lab_pin.sym} 1210 4930 0 0 {name=l1416 lab=_110_}
C {devices/lab_pin.sym} 1210 4970 0 0 {name=l1417 lab=_111_}
C {devices/lab_pin.sym} 1330 4910 0 1 {name=l1418 lab=_112_}
C {devices/lab_pin.sym} 1730 4850 0 0 {name=l1419 lab=net3}
C {devices/lab_pin.sym} 1730 4890 0 0 {name=l1420 lab=net2}
C {devices/lab_pin.sym} 1730 4930 0 0 {name=l1421 lab=net6}
C {devices/lab_pin.sym} 1730 4970 0 0 {name=l1422 lab=net4}
C {devices/lab_pin.sym} 1850 4910 0 1 {name=l1423 lab=_155_}
C {devices/lab_pin.sym} 2250 4850 0 0 {name=l1424 lab=net57}
C {devices/lab_pin.sym} 2250 4890 0 0 {name=l1425 lab=_122_}
C {devices/lab_pin.sym} 2250 4930 0 0 {name=l1426 lab=_135_}
C {devices/lab_pin.sym} 2250 4970 0 0 {name=l1427 lab=_224_}
C {devices/lab_pin.sym} 2370 4910 0 1 {name=l1428 lab=_225_}
C {devices/lab_pin.sym} 2770 4850 0 0 {name=l1429 lab=net53}
C {devices/lab_pin.sym} 2770 4890 0 0 {name=l1430 lab=_135_}
C {devices/lab_pin.sym} 2770 4930 0 0 {name=l1431 lab=f_write}
C {devices/lab_pin.sym} 2770 4970 0 0 {name=l1432 lab=sr_7_}
C {devices/lab_pin.sym} 2890 4910 0 1 {name=l1433 lab=_136_}
C {devices/lab_pin.sym} 3290 4850 0 0 {name=l1434 lab=sda_s}
C {devices/lab_pin.sym} 3290 4890 0 0 {name=l1435 lab=sda_q_1_}
C {devices/lab_pin.sym} 3410 4870 0 1 {name=l1436 lab=_197_}
C {devices/lab_pin.sym} 3810 4850 0 0 {name=l1437 lab=scl_s}
C {devices/lab_pin.sym} 3810 4890 0 0 {name=l1438 lab=scl_q_1_}
C {devices/lab_pin.sym} 3930 4870 0 1 {name=l1439 lab=_199_}
