v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_i2c_slave: gate-level schematic of its hardened layout (LibreLane final netlist, 436 logical cells; 502 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -339 -200 0 0 0.6 0.6 {}
T {sequential (74)} 0 -60 0 0 0.5 0.5 {}
T {tie (1)} 0 660 0 0 0.5 0.5 {}
T {buffers and clock tree (168)} 0 960 0 0 0.5 0.5 {}
T {logic (193)} 0 2200 0 0 0.5 0.5 {}
C {devices/ipin.sym} -339 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -339 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -339 80 0 0 {name=p3 lab=dev_addr[6]}
C {devices/ipin.sym} -339 120 0 0 {name=p4 lab=dev_addr[5]}
C {devices/ipin.sym} -339 160 0 0 {name=p5 lab=dev_addr[4]}
C {devices/ipin.sym} -339 200 0 0 {name=p6 lab=dev_addr[3]}
C {devices/ipin.sym} -339 240 0 0 {name=p7 lab=dev_addr[2]}
C {devices/ipin.sym} -339 280 0 0 {name=p8 lab=dev_addr[1]}
C {devices/ipin.sym} -339 320 0 0 {name=p9 lab=dev_addr[0]}
C {devices/ipin.sym} -339 360 0 0 {name=p10 lab=scl_i}
C {devices/opin.sym} 9760 0 0 0 {name=p11 lab=scl_o_en}
C {devices/ipin.sym} -339 400 0 0 {name=p12 lab=sda_i}
C {devices/opin.sym} 9760 40 0 0 {name=p13 lab=sda_o_en}
C {devices/opin.sym} 9760 80 0 0 {name=p14 lab=reg_addr[6]}
C {devices/opin.sym} 9760 120 0 0 {name=p15 lab=reg_addr[5]}
C {devices/opin.sym} 9760 160 0 0 {name=p16 lab=reg_addr[4]}
C {devices/opin.sym} 9760 200 0 0 {name=p17 lab=reg_addr[3]}
C {devices/opin.sym} 9760 240 0 0 {name=p18 lab=reg_addr[2]}
C {devices/opin.sym} 9760 280 0 0 {name=p19 lab=reg_addr[1]}
C {devices/opin.sym} 9760 320 0 0 {name=p20 lab=reg_addr[0]}
C {devices/opin.sym} 9760 360 0 0 {name=p21 lab=reg_wdata[7]}
C {devices/opin.sym} 9760 400 0 0 {name=p22 lab=reg_wdata[6]}
C {devices/opin.sym} 9760 440 0 0 {name=p23 lab=reg_wdata[5]}
C {devices/opin.sym} 9760 480 0 0 {name=p24 lab=reg_wdata[4]}
C {devices/opin.sym} 9760 520 0 0 {name=p25 lab=reg_wdata[3]}
C {devices/opin.sym} 9760 560 0 0 {name=p26 lab=reg_wdata[2]}
C {devices/opin.sym} 9760 600 0 0 {name=p27 lab=reg_wdata[1]}
C {devices/opin.sym} 9760 640 0 0 {name=p28 lab=reg_wdata[0]}
C {devices/opin.sym} 9760 680 0 0 {name=p29 lab=reg_we}
C {devices/opin.sym} 9760 720 0 0 {name=p30 lab=reg_re}
C {devices/ipin.sym} -339 440 0 0 {name=p31 lab=reg_rdata[7]}
C {devices/ipin.sym} -339 480 0 0 {name=p32 lab=reg_rdata[6]}
C {devices/ipin.sym} -339 520 0 0 {name=p33 lab=reg_rdata[5]}
C {devices/ipin.sym} -339 560 0 0 {name=p34 lab=reg_rdata[4]}
C {devices/ipin.sym} -339 600 0 0 {name=p35 lab=reg_rdata[3]}
C {devices/ipin.sym} -339 640 0 0 {name=p36 lab=reg_rdata[2]}
C {devices/ipin.sym} -339 680 0 0 {name=p37 lab=reg_rdata[1]}
C {devices/ipin.sym} -339 720 0 0 {name=p38 lab=reg_rdata[0]}
C {devices/opin.sym} 9760 760 0 0 {name=p39 lab=addressed}
C {devices/iopin.sym} 9760 800 0 0 {name=p40 lab=VPWR}
C {devices/iopin.sym} 9760 840 0 0 {name=p41 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 239 30 0 0 {name=x_385_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 30 0 0 {name=x_386_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 30 0 0 {name=x_387_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 30 0 0 {name=x_388_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 30 0 0 {name=x_389_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 30 0 0 {name=x_390_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3119 30 0 0 {name=x_391_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3599 30 0 0 {name=x_392_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4079 30 0 0 {name=x_393_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4559 30 0 0 {name=x_394_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5039 30 0 0 {name=x_395_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5519 30 0 0 {name=x_396_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5999 30 0 0 {name=x_397_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6479 30 0 0 {name=x_398_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6959 30 0 0 {name=x_399_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7439 30 0 0 {name=x_400_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7919 30 0 0 {name=x_401_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8399 30 0 0 {name=x_402_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8879 30 0 0 {name=x_403_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9359 30 0 0 {name=x_406_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 239 170 0 0 {name=x_407_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 170 0 0 {name=x_408_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 170 0 0 {name=x_415_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 170 0 0 {name=x_416_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 170 0 0 {name=x_417_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 170 0 0 {name=x_418_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3119 170 0 0 {name=x_419_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3599 170 0 0 {name=x_420_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4079 170 0 0 {name=x_421_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4559 170 0 0 {name=x_422_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5039 170 0 0 {name=x_423_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5519 170 0 0 {name=x_424_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5999 170 0 0 {name=x_425_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6479 170 0 0 {name=x_426_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6959 170 0 0 {name=x_427_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7439 170 0 0 {name=x_428_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7919 170 0 0 {name=x_429_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8399 170 0 0 {name=x_430_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8879 170 0 0 {name=x_431_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9359 170 0 0 {name=x_432_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 239 310 0 0 {name=x_433_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 310 0 0 {name=x_434_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 310 0 0 {name=x_435_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 310 0 0 {name=x_436_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 310 0 0 {name=x_437_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 310 0 0 {name=x_438_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3119 310 0 0 {name=x_439_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3599 310 0 0 {name=x_440_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4079 310 0 0 {name=x_441_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4559 310 0 0 {name=x_442_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5039 310 0 0 {name=x_443_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5519 310 0 0 {name=x_444_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5999 310 0 0 {name=x_445_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6479 310 0 0 {name=x_446_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6959 310 0 0 {name=x_447_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7439 310 0 0 {name=x_448_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7919 310 0 0 {name=x_449_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8399 310 0 0 {name=x_450_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8879 310 0 0 {name=x_451_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9359 310 0 0 {name=x_452_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 239 450 0 0 {name=x_453_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 450 0 0 {name=x_454_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 450 0 0 {name=x_455_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 450 0 0 {name=x_456_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 450 0 0 {name=x_457_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 450 0 0 {name=x_458_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 3119 450 0 0 {name=x_404_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 3599 450 0 0 {name=x_405_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 4079 450 0 0 {name=x_409_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 4559 450 0 0 {name=x_410_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 5039 450 0 0 {name=x_411_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 5519 450 0 0 {name=x_412_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 5999 450 0 0 {name=x_413_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 6479 450 0 0 {name=x_414_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 159 750 0 0 {name=xdig_i2c_slave VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 189 1040 0 0 {name=xload_slew57 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 669 1040 0 0 {name=xload_slew45 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 1149 1040 0 0 {name=xload_slew49 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 1629 1040 0 0 {name=xload_slew55 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2109 1040 0 0 {name=xload_slew53 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2589 1040 0 0 {name=xmax_cap38 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3069 1040 0 0 {name=xmax_cap39 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3549 1040 0 0 {name=xmax_cap42 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4029 1040 0 0 {name=xclkload0 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4509 1040 0 0 {name=xclkload1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4989 1040 0 0 {name=xclkload2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5469 1040 0 0 {name=xclkload3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5949 1040 0 0 {name=xclkload4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 6429 1040 0 0 {name=xclkload5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 6909 1040 0 0 {name=xclkload6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 7389 1040 0 0 {name=xclkload7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 7869 1040 0 0 {name=xclkload8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 8349 1040 0 0 {name=xclkload9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 8829 1040 0 0 {name=xclkload10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 9309 1040 0 0 {name=xclkload11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 189 1160 0 0 {name=xclkload12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 669 1160 0 0 {name=xclkload13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1149 1160 0 0 {name=xclkload14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1629 1160 0 0 {name=xload_slew47 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 2109 1160 0 0 {name=xload_slew51 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 2589 1160 0 0 {name=xclkbuf_4_0_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 3069 1160 0 0 {name=xclkbuf_4_1_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 3549 1160 0 0 {name=xclkbuf_4_2_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 4029 1160 0 0 {name=xclkbuf_4_3_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 4509 1160 0 0 {name=xclkbuf_4_4_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 4989 1160 0 0 {name=xclkbuf_4_5_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 5469 1160 0 0 {name=xclkbuf_4_6_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 5949 1160 0 0 {name=xclkbuf_4_7_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 6429 1160 0 0 {name=xclkbuf_4_8_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 6909 1160 0 0 {name=xclkbuf_4_9_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 7389 1160 0 0 {name=xclkbuf_4_10_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 7869 1160 0 0 {name=xclkbuf_4_11_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 8349 1160 0 0 {name=xclkbuf_4_12_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 8829 1160 0 0 {name=xclkbuf_4_13_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 9309 1160 0 0 {name=xclkbuf_4_14_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 189 1280 0 0 {name=xclkbuf_4_15_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 669 1280 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 1149 1280 0 0 {name=xfanout40 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 1629 1280 0 0 {name=xfanout41 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 2109 1280 0 0 {name=xfanout43 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 2589 1280 0 0 {name=xfanout44 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 3069 1280 0 0 {name=xfanout46 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 3549 1280 0 0 {name=xfanout48 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 4029 1280 0 0 {name=xfanout50 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 4509 1280 0 0 {name=xfanout52 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 4989 1280 0 0 {name=xfanout54 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 5469 1280 0 0 {name=xfanout56 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 5949 1280 0 0 {name=xfanout58 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 6429 1280 0 0 {name=xfanout59 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 6909 1280 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 7389 1280 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 7869 1280 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 8349 1280 0 0 {name=xinput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 8829 1280 0 0 {name=xinput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 9309 1280 0 0 {name=xinput6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 189 1400 0 0 {name=xinput7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 669 1400 0 0 {name=xinput8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 1149 1400 0 0 {name=xinput9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 1629 1400 0 0 {name=xinput10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 2109 1400 0 0 {name=xinput11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 2589 1400 0 0 {name=xinput12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 3069 1400 0 0 {name=xinput13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 3549 1400 0 0 {name=xinput14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 4029 1400 0 0 {name=xinput15 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 4509 1400 0 0 {name=xinput16 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 4989 1400 0 0 {name=xinput17 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 5469 1400 0 0 {name=xinput18 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 5949 1400 0 0 {name=xoutput19 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 6429 1400 0 0 {name=xoutput20 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 6909 1400 0 0 {name=xoutput21 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 7389 1400 0 0 {name=xoutput22 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 7869 1400 0 0 {name=xoutput23 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 8349 1400 0 0 {name=xoutput24 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 8829 1400 0 0 {name=xoutput25 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 9309 1400 0 0 {name=xoutput26 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 189 1520 0 0 {name=xoutput27 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 669 1520 0 0 {name=xoutput28 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 1149 1520 0 0 {name=xoutput29 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 1629 1520 0 0 {name=xoutput30 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 2109 1520 0 0 {name=xoutput31 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 2589 1520 0 0 {name=xoutput32 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 3069 1520 0 0 {name=xoutput33 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 3549 1520 0 0 {name=xoutput34 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 4029 1520 0 0 {name=xoutput35 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 4509 1520 0 0 {name=xoutput36 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s50_1.sym} 4989 1520 0 0 {name=xoutput37 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1520 0 0 {name=xhold60 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1520 0 0 {name=xhold61 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1520 0 0 {name=xhold62 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1520 0 0 {name=xhold63 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1520 0 0 {name=xhold64 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1520 0 0 {name=xhold65 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1520 0 0 {name=xhold66 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1520 0 0 {name=xhold67 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1520 0 0 {name=xhold68 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1640 0 0 {name=xhold69 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1640 0 0 {name=xhold70 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1640 0 0 {name=xhold71 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1640 0 0 {name=xhold72 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1640 0 0 {name=xhold73 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1640 0 0 {name=xhold74 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1640 0 0 {name=xhold75 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1640 0 0 {name=xhold76 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1640 0 0 {name=xhold77 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1640 0 0 {name=xhold78 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1640 0 0 {name=xhold79 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1640 0 0 {name=xhold80 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1640 0 0 {name=xhold81 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1640 0 0 {name=xhold82 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1640 0 0 {name=xhold83 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1640 0 0 {name=xhold84 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1640 0 0 {name=xhold85 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1640 0 0 {name=xhold86 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1640 0 0 {name=xhold87 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1640 0 0 {name=xhold88 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1760 0 0 {name=xhold89 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1760 0 0 {name=xhold90 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1760 0 0 {name=xhold91 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1760 0 0 {name=xhold92 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1760 0 0 {name=xhold93 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1760 0 0 {name=xhold94 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1760 0 0 {name=xhold95 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1760 0 0 {name=xhold96 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1760 0 0 {name=xhold97 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1760 0 0 {name=xhold98 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1760 0 0 {name=xhold99 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1760 0 0 {name=xhold100 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1760 0 0 {name=xhold101 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1760 0 0 {name=xhold102 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1760 0 0 {name=xhold103 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1760 0 0 {name=xhold104 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1760 0 0 {name=xhold105 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1760 0 0 {name=xhold106 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1760 0 0 {name=xhold107 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1760 0 0 {name=xhold108 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1880 0 0 {name=xhold109 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1880 0 0 {name=xhold110 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1880 0 0 {name=xhold111 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1880 0 0 {name=xhold112 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1880 0 0 {name=xhold113 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1880 0 0 {name=xhold114 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1880 0 0 {name=xhold115 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1880 0 0 {name=xhold116 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1880 0 0 {name=xhold117 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1880 0 0 {name=xhold118 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1880 0 0 {name=xhold119 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1880 0 0 {name=xhold120 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1880 0 0 {name=xhold121 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1880 0 0 {name=xhold122 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1880 0 0 {name=xhold123 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1880 0 0 {name=xhold124 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1880 0 0 {name=xhold125 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1880 0 0 {name=xhold126 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1880 0 0 {name=xhold127 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1880 0 0 {name=xhold128 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 2000 0 0 {name=xhold129 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 2000 0 0 {name=xhold130 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 2000 0 0 {name=xhold131 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 2000 0 0 {name=xhold132 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 2000 0 0 {name=xhold133 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 2000 0 0 {name=xhold134 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 2000 0 0 {name=xhold135 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 2000 0 0 {name=xhold136 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 229 2330 0 0 {name=x_361_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21boi_2.sym} 709 2310 0 0 {name=x_250_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 1189 2310 0 0 {name=x_203_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 1669 2310 0 0 {name=x_243_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 2149 2310 0 0 {name=x_262_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 2629 2310 0 0 {name=x_316_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 3109 2310 0 0 {name=x_223_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 3589 2310 0 0 {name=x_228_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 4069 2310 0 0 {name=x_242_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 4549 2310 0 0 {name=x_248_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 5029 2310 0 0 {name=x_255_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 5509 2310 0 0 {name=x_278_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 5989 2310 0 0 {name=x_280_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 6469 2310 0 0 {name=x_281_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 6949 2310 0 0 {name=x_327_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 7429 2310 0 0 {name=x_353_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 7909 2310 0 0 {name=x_367_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 8389 2330 0 0 {name=x_360_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 8869 2330 0 0 {name=x_356_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 9349 2330 0 0 {name=x_363_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 229 2590 0 0 {name=x_371_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 709 2610 0 0 {name=x_362_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 1189 2590 0 0 {name=x_249_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 1669 2590 0 0 {name=x_333_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 2129 2550 0 0 {name=x_225_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 2609 2550 0 0 {name=x_230_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 3089 2550 0 0 {name=x_246_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 3569 2550 0 0 {name=x_256_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 4049 2550 0 0 {name=x_259_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 4529 2550 0 0 {name=x_261_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5009 2550 0 0 {name=x_265_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5489 2550 0 0 {name=x_289_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5969 2550 0 0 {name=x_303_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 6449 2550 0 0 {name=x_305_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 6929 2550 0 0 {name=x_320_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 7409 2550 0 0 {name=x_357_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 7889 2550 0 0 {name=x_374_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 8369 2550 0 0 {name=x_207_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 8849 2550 0 0 {name=x_274_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 9329 2570 0 0 {name=x_252_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 209 2830 0 0 {name=x_330_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 689 2830 0 0 {name=x_352_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 1169 2830 0 0 {name=x_219_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 1649 2830 0 0 {name=x_283_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 2129 2830 0 0 {name=x_285_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 2609 2850 0 0 {name=x_313_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 3089 2850 0 0 {name=x_332_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4b_2.sym} 3569 2850 0 0 {name=x_209_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4b_2.sym} 4049 2850 0 0 {name=x_211_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4b_2.sym} 4529 2850 0 0 {name=x_213_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4bb_2.sym} 5009 2850 0 0 {name=x_239_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5469 2800 0 0 {name=x_192_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5949 2800 0 0 {name=x_193_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6429 2800 0 0 {name=x_194_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6909 2800 0 0 {name=x_195_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7389 2800 0 0 {name=x_196_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7869 2800 0 0 {name=x_197_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8349 2800 0 0 {name=x_198_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8829 2800 0 0 {name=x_199_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 9309 2800 0 0 {name=x_200_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 189 3060 0 0 {name=x_201_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 669 3060 0 0 {name=x_240_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1149 3060 0 0 {name=x_329_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 3070 0 0 {name=x_231_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 3070 0 0 {name=x_232_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 3070 0 0 {name=x_233_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 3070 0 0 {name=x_234_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 3070 0 0 {name=x_235_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 3070 0 0 {name=x_236_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 3070 0 0 {name=x_237_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 3070 0 0 {name=x_238_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 3070 0 0 {name=x_269_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 3070 0 0 {name=x_270_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 3070 0 0 {name=x_284_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 3070 0 0 {name=x_286_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 3070 0 0 {name=x_290_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 3070 0 0 {name=x_291_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 3070 0 0 {name=x_292_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 3070 0 0 {name=x_293_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 3070 0 0 {name=x_294_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 3330 0 0 {name=x_295_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 3330 0 0 {name=x_296_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 3330 0 0 {name=x_297_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 3330 0 0 {name=x_298_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 3330 0 0 {name=x_299_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 3330 0 0 {name=x_300_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 3330 0 0 {name=x_301_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 3330 0 0 {name=x_302_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 3330 0 0 {name=x_326_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 3330 0 0 {name=x_335_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 3330 0 0 {name=x_337_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 3330 0 0 {name=x_338_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 3330 0 0 {name=x_339_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 3330 0 0 {name=x_340_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 3330 0 0 {name=x_341_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 3330 0 0 {name=x_342_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 3330 0 0 {name=x_343_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 3330 0 0 {name=x_344_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 3330 0 0 {name=x_345_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 3330 0 0 {name=x_346_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 3590 0 0 {name=x_347_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 3590 0 0 {name=x_348_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 3590 0 0 {name=x_349_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 3590 0 0 {name=x_350_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 3590 0 0 {name=x_351_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 3590 0 0 {name=x_366_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 3590 0 0 {name=x_369_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 3590 0 0 {name=x_375_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 3590 0 0 {name=x_377_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 3590 0 0 {name=x_378_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 3590 0 0 {name=x_379_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 3590 0 0 {name=x_380_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 3590 0 0 {name=x_381_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 3590 0 0 {name=x_382_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 3590 0 0 {name=x_383_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 3590 0 0 {name=x_384_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 7889 3590 0 0 {name=x_216_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 8369 3590 0 0 {name=x_241_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 8849 3590 0 0 {name=x_254_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 9329 3590 0 0 {name=x_258_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 209 3850 0 0 {name=x_263_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 689 3850 0 0 {name=x_277_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 1169 3850 0 0 {name=x_279_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 1649 3850 0 0 {name=x_321_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 2129 3850 0 0 {name=x_331_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 2609 3850 0 0 {name=x_208_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand4b_2.sym} 3089 3890 0 0 {name=x_212_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand4b_2.sym} 3569 3890 0 0 {name=x_214_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4049 3850 0 0 {name=x_205_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4529 3850 0 0 {name=x_215_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 5009 3850 0 0 {name=x_222_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 5489 3850 0 0 {name=x_227_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 5969 3850 0 0 {name=x_244_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 6449 3850 0 0 {name=x_273_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 6929 3850 0 0 {name=x_276_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 7409 3850 0 0 {name=x_282_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 7889 3850 0 0 {name=x_304_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 8369 3850 0 0 {name=x_306_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 8849 3850 0 0 {name=x_318_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 9329 3850 0 0 {name=x_365_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 209 4110 0 0 {name=x_372_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3_2.sym} 689 4130 0 0 {name=x_358_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3_4.sym} 1169 4130 0 0 {name=x_220_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3b_2.sym} 1649 4130 0 0 {name=x_202_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 2149 4150 0 0 {name=x_264_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 2629 4150 0 0 {name=x_268_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 3109 4150 0 0 {name=x_322_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 3589 4150 0 0 {name=x_355_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 4069 4150 0 0 {name=x_373_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 4549 4130 0 0 {name=x_224_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 5029 4130 0 0 {name=x_229_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 5509 4130 0 0 {name=x_253_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 5989 4130 0 0 {name=x_245_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 6469 4130 0 0 {name=x_251_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 6949 4150 0 0 {name=x_247_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 7429 4150 0 0 {name=x_260_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o41a_2.sym} 7909 4170 0 0 {name=x_287_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 8389 4150 0 0 {name=x_319_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 8869 4150 0 0 {name=x_323_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 9349 4150 0 0 {name=x_325_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 229 4410 0 0 {name=x_368_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 709 4430 0 0 {name=x_308_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221ai_2.sym} 1189 4430 0 0 {name=x_324_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2111a_2.sym} 1669 4430 0 0 {name=x_336_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2111ai_2.sym} 2149 4430 0 0 {name=x_267_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 2609 4370 0 0 {name=x_257_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 3089 4370 0 0 {name=x_266_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 3569 4370 0 0 {name=x_271_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4049 4370 0 0 {name=x_272_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4529 4370 0 0 {name=x_334_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5009 4370 0 0 {name=x_364_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 5489 4390 0 0 {name=x_275_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 5969 4390 0 0 {name=x_354_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 6449 4390 0 0 {name=x_359_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 6929 4390 0 0 {name=x_376_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 7409 4390 0 0 {name=x_204_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 7889 4390 0 0 {name=x_218_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 8369 4390 0 0 {name=x_288_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 8849 4390 0 0 {name=x_314_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 9329 4390 0 0 {name=x_328_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 209 4670 0 0 {name=x_217_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 689 4670 0 0 {name=x_315_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 1169 4670 0 0 {name=x_370_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 1649 4670 0 0 {name=x_206_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 2129 4670 0 0 {name=x_210_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 2609 4630 0 0 {name=x_221_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 3089 4630 0 0 {name=x_226_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 3569 4630 0 0 {name=x_307_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 4049 4630 0 0 {name=x_309_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 4529 4630 0 0 {name=x_310_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 5009 4630 0 0 {name=x_311_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 5489 4630 0 0 {name=x_312_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 5969 4630 0 0 {name=x_317_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 149 10 0 0 {name=l1 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 149 30 0 0 {name=l2 lab=_008_}
C {devices/lab_pin.sym} 149 50 0 0 {name=l3 lab=net49}
C {devices/lab_pin.sym} 329 10 0 1 {name=l4 lab=rd_buf_0_}
C {devices/lab_pin.sym} 629 10 0 0 {name=l5 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 629 30 0 0 {name=l6 lab=_009_}
C {devices/lab_pin.sym} 629 50 0 0 {name=l7 lab=net49}
C {devices/lab_pin.sym} 809 10 0 1 {name=l8 lab=rd_buf_1_}
C {devices/lab_pin.sym} 1109 10 0 0 {name=l9 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 1109 30 0 0 {name=l10 lab=_010_}
C {devices/lab_pin.sym} 1109 50 0 0 {name=l11 lab=net49}
C {devices/lab_pin.sym} 1289 10 0 1 {name=l12 lab=rd_buf_2_}
C {devices/lab_pin.sym} 1589 10 0 0 {name=l13 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 1589 30 0 0 {name=l14 lab=_011_}
C {devices/lab_pin.sym} 1589 50 0 0 {name=l15 lab=net49}
C {devices/lab_pin.sym} 1769 10 0 1 {name=l16 lab=rd_buf_3_}
C {devices/lab_pin.sym} 2069 10 0 0 {name=l17 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 2069 30 0 0 {name=l18 lab=_012_}
C {devices/lab_pin.sym} 2069 50 0 0 {name=l19 lab=net49}
C {devices/lab_pin.sym} 2249 10 0 1 {name=l20 lab=rd_buf_4_}
C {devices/lab_pin.sym} 2549 10 0 0 {name=l21 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 2549 30 0 0 {name=l22 lab=_013_}
C {devices/lab_pin.sym} 2549 50 0 0 {name=l23 lab=net49}
C {devices/lab_pin.sym} 2729 10 0 1 {name=l24 lab=rd_buf_5_}
C {devices/lab_pin.sym} 3029 10 0 0 {name=l25 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 3029 30 0 0 {name=l26 lab=_014_}
C {devices/lab_pin.sym} 3029 50 0 0 {name=l27 lab=net51}
C {devices/lab_pin.sym} 3209 10 0 1 {name=l28 lab=rd_buf_6_}
C {devices/lab_pin.sym} 3509 10 0 0 {name=l29 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 3509 30 0 0 {name=l30 lab=_015_}
C {devices/lab_pin.sym} 3509 50 0 0 {name=l31 lab=net51}
C {devices/lab_pin.sym} 3689 10 0 1 {name=l32 lab=rd_buf_7_}
C {devices/lab_pin.sym} 3989 10 0 0 {name=l33 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 3989 30 0 0 {name=l34 lab=_016_}
C {devices/lab_pin.sym} 3989 50 0 0 {name=l35 lab=net54}
C {devices/lab_pin.sym} 4169 10 0 1 {name=l36 lab=ptr_0_}
C {devices/lab_pin.sym} 4469 10 0 0 {name=l37 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 4469 30 0 0 {name=l38 lab=_017_}
C {devices/lab_pin.sym} 4469 50 0 0 {name=l39 lab=net52}
C {devices/lab_pin.sym} 4649 10 0 1 {name=l40 lab=ptr_1_}
C {devices/lab_pin.sym} 4949 10 0 0 {name=l41 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 4949 30 0 0 {name=l42 lab=_018_}
C {devices/lab_pin.sym} 4949 50 0 0 {name=l43 lab=net53}
C {devices/lab_pin.sym} 5129 10 0 1 {name=l44 lab=ptr_2_}
C {devices/lab_pin.sym} 5429 10 0 0 {name=l45 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 5429 30 0 0 {name=l46 lab=_019_}
C {devices/lab_pin.sym} 5429 50 0 0 {name=l47 lab=net53}
C {devices/lab_pin.sym} 5609 10 0 1 {name=l48 lab=ptr_3_}
C {devices/lab_pin.sym} 5909 10 0 0 {name=l49 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 5909 30 0 0 {name=l50 lab=_020_}
C {devices/lab_pin.sym} 5909 50 0 0 {name=l51 lab=net55}
C {devices/lab_pin.sym} 6089 10 0 1 {name=l52 lab=ptr_4_}
C {devices/lab_pin.sym} 6389 10 0 0 {name=l53 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 6389 30 0 0 {name=l54 lab=_021_}
C {devices/lab_pin.sym} 6389 50 0 0 {name=l55 lab=net55}
C {devices/lab_pin.sym} 6569 10 0 1 {name=l56 lab=ptr_5_}
C {devices/lab_pin.sym} 6869 10 0 0 {name=l57 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 6869 30 0 0 {name=l58 lab=_022_}
C {devices/lab_pin.sym} 6869 50 0 0 {name=l59 lab=net53}
C {devices/lab_pin.sym} 7049 10 0 1 {name=l60 lab=ptr_6_}
C {devices/lab_pin.sym} 7349 10 0 0 {name=l61 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 7349 30 0 0 {name=l62 lab=_023_}
C {devices/lab_pin.sym} 7349 50 0 0 {name=l63 lab=net47}
C {devices/lab_pin.sym} 7529 10 0 1 {name=l64 lab=hold_cnt_0_}
C {devices/lab_pin.sym} 7829 10 0 0 {name=l65 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 7829 30 0 0 {name=l66 lab=net129}
C {devices/lab_pin.sym} 7829 50 0 0 {name=l67 lab=net55}
C {devices/lab_pin.sym} 8009 10 0 1 {name=l68 lab=hold_cnt_1_}
C {devices/lab_pin.sym} 8309 10 0 0 {name=l69 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 8309 30 0 0 {name=l70 lab=_025_}
C {devices/lab_pin.sym} 8309 50 0 0 {name=l71 lab=net55}
C {devices/lab_pin.sym} 8489 10 0 1 {name=l72 lab=hold_cnt_2_}
C {devices/lab_pin.sym} 8789 10 0 0 {name=l73 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 8789 30 0 0 {name=l74 lab=_026_}
C {devices/lab_pin.sym} 8789 50 0 0 {name=l75 lab=net47}
C {devices/lab_pin.sym} 8969 10 0 1 {name=l76 lab=hold_cnt_3_}
C {devices/lab_pin.sym} 9269 10 0 0 {name=l77 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 9269 30 0 0 {name=l78 lab=net39}
C {devices/lab_pin.sym} 9269 50 0 0 {name=l79 lab=net57}
C {devices/lab_pin.sym} 9449 10 0 1 {name=l80 lab=net36}
C {devices/lab_pin.sym} 149 150 0 0 {name=l81 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 149 170 0 0 {name=l82 lab=_000_}
C {devices/lab_pin.sym} 149 190 0 0 {name=l83 lab=net57}
C {devices/lab_pin.sym} 329 150 0 1 {name=l84 lab=net27}
C {devices/lab_pin.sym} 629 150 0 0 {name=l85 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 629 170 0 0 {name=l86 lab=net62}
C {devices/lab_pin.sym} 629 190 0 0 {name=l87 lab=net57}
C {devices/lab_pin.sym} 809 150 0 1 {name=l88 lab=rd_pend}
C {devices/lab_pin.sym} 1109 150 0 0 {name=l89 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 1109 170 0 0 {name=l90 lab=_002_}
C {devices/lab_pin.sym} 1109 190 0 0 {name=l91 lab=net47}
C {devices/lab_pin.sym} 1289 150 0 1 {name=l92 lab=scl_cnt_0_}
C {devices/lab_pin.sym} 1589 150 0 0 {name=l93 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 1589 170 0 0 {name=l94 lab=_003_}
C {devices/lab_pin.sym} 1589 190 0 0 {name=l95 lab=net44}
C {devices/lab_pin.sym} 1769 150 0 1 {name=l96 lab=scl_cnt_1_}
C {devices/lab_pin.sym} 2069 150 0 0 {name=l97 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 2069 170 0 0 {name=l98 lab=_004_}
C {devices/lab_pin.sym} 2069 190 0 0 {name=l99 lab=net44}
C {devices/lab_pin.sym} 2249 150 0 1 {name=l100 lab=scl_cnt_2_}
C {devices/lab_pin.sym} 2549 150 0 0 {name=l101 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 2549 170 0 0 {name=l102 lab=_005_}
C {devices/lab_pin.sym} 2549 190 0 0 {name=l103 lab=net44}
C {devices/lab_pin.sym} 2729 150 0 1 {name=l104 lab=sda_cnt_0_}
C {devices/lab_pin.sym} 3029 150 0 0 {name=l105 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 3029 170 0 0 {name=l106 lab=_006_}
C {devices/lab_pin.sym} 3029 190 0 0 {name=l107 lab=net45}
C {devices/lab_pin.sym} 3209 150 0 1 {name=l108 lab=sda_cnt_1_}
C {devices/lab_pin.sym} 3509 150 0 0 {name=l109 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 3509 170 0 0 {name=l110 lab=_007_}
C {devices/lab_pin.sym} 3509 190 0 0 {name=l111 lab=net45}
C {devices/lab_pin.sym} 3689 150 0 1 {name=l112 lab=sda_cnt_2_}
C {devices/lab_pin.sym} 3989 150 0 0 {name=l113 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 3989 170 0 0 {name=l114 lab=_029_}
C {devices/lab_pin.sym} 3989 190 0 0 {name=l115 lab=net48}
C {devices/lab_pin.sym} 4169 150 0 1 {name=l116 lab=tx_sr_1_}
C {devices/lab_pin.sym} 4469 150 0 0 {name=l117 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 4469 170 0 0 {name=l118 lab=_030_}
C {devices/lab_pin.sym} 4469 190 0 0 {name=l119 lab=net48}
C {devices/lab_pin.sym} 4649 150 0 1 {name=l120 lab=tx_sr_2_}
C {devices/lab_pin.sym} 4949 150 0 0 {name=l121 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 4949 170 0 0 {name=l122 lab=net97}
C {devices/lab_pin.sym} 4949 190 0 0 {name=l123 lab=net48}
C {devices/lab_pin.sym} 5129 150 0 1 {name=l124 lab=tx_sr_3_}
C {devices/lab_pin.sym} 5429 150 0 0 {name=l125 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 5429 170 0 0 {name=l126 lab=net75}
C {devices/lab_pin.sym} 5429 190 0 0 {name=l127 lab=net49}
C {devices/lab_pin.sym} 5609 150 0 1 {name=l128 lab=tx_sr_4_}
C {devices/lab_pin.sym} 5909 150 0 0 {name=l129 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 5909 170 0 0 {name=l130 lab=net108}
C {devices/lab_pin.sym} 5909 190 0 0 {name=l131 lab=net51}
C {devices/lab_pin.sym} 6089 150 0 1 {name=l132 lab=tx_sr_5_}
C {devices/lab_pin.sym} 6389 150 0 0 {name=l133 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 6389 170 0 0 {name=l134 lab=net106}
C {devices/lab_pin.sym} 6389 190 0 0 {name=l135 lab=net51}
C {devices/lab_pin.sym} 6569 150 0 1 {name=l136 lab=tx_sr_6_}
C {devices/lab_pin.sym} 6869 150 0 0 {name=l137 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 6869 170 0 0 {name=l138 lab=_035_}
C {devices/lab_pin.sym} 6869 190 0 0 {name=l139 lab=net51}
C {devices/lab_pin.sym} 7049 150 0 1 {name=l140 lab=tx_sr_7_}
C {devices/lab_pin.sym} 7349 150 0 0 {name=l141 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 7349 170 0 0 {name=l142 lab=_036_}
C {devices/lab_pin.sym} 7349 190 0 0 {name=l143 lab=net56}
C {devices/lab_pin.sym} 7529 150 0 1 {name=l144 lab=net37}
C {devices/lab_pin.sym} 7829 150 0 0 {name=l145 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 7829 170 0 0 {name=l146 lab=net103}
C {devices/lab_pin.sym} 7829 190 0 0 {name=l147 lab=net52}
C {devices/lab_pin.sym} 8009 150 0 1 {name=l148 lab=net20}
C {devices/lab_pin.sym} 8309 150 0 0 {name=l149 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 8309 170 0 0 {name=l150 lab=net114}
C {devices/lab_pin.sym} 8309 190 0 0 {name=l151 lab=net52}
C {devices/lab_pin.sym} 8489 150 0 1 {name=l152 lab=net21}
C {devices/lab_pin.sym} 8789 150 0 0 {name=l153 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 8789 170 0 0 {name=l154 lab=net72}
C {devices/lab_pin.sym} 8789 190 0 0 {name=l155 lab=net52}
C {devices/lab_pin.sym} 8969 150 0 1 {name=l156 lab=net22}
C {devices/lab_pin.sym} 9269 150 0 0 {name=l157 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 9269 170 0 0 {name=l158 lab=net80}
C {devices/lab_pin.sym} 9269 190 0 0 {name=l159 lab=net52}
C {devices/lab_pin.sym} 9449 150 0 1 {name=l160 lab=net23}
C {devices/lab_pin.sym} 149 290 0 0 {name=l161 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 149 310 0 0 {name=l162 lab=net89}
C {devices/lab_pin.sym} 149 330 0 0 {name=l163 lab=net53}
C {devices/lab_pin.sym} 329 290 0 1 {name=l164 lab=net24}
C {devices/lab_pin.sym} 629 290 0 0 {name=l165 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 629 310 0 0 {name=l166 lab=net95}
C {devices/lab_pin.sym} 629 330 0 0 {name=l167 lab=net53}
C {devices/lab_pin.sym} 809 290 0 1 {name=l168 lab=net25}
C {devices/lab_pin.sym} 1109 290 0 0 {name=l169 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 1109 310 0 0 {name=l170 lab=net91}
C {devices/lab_pin.sym} 1109 330 0 0 {name=l171 lab=net55}
C {devices/lab_pin.sym} 1289 290 0 1 {name=l172 lab=net26}
C {devices/lab_pin.sym} 1589 290 0 0 {name=l173 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 1589 310 0 0 {name=l174 lab=net112}
C {devices/lab_pin.sym} 1589 330 0 0 {name=l175 lab=net56}
C {devices/lab_pin.sym} 1769 290 0 1 {name=l176 lab=net28}
C {devices/lab_pin.sym} 2069 290 0 0 {name=l177 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 2069 310 0 0 {name=l178 lab=net82}
C {devices/lab_pin.sym} 2069 330 0 0 {name=l179 lab=net57}
C {devices/lab_pin.sym} 2249 290 0 1 {name=l180 lab=net29}
C {devices/lab_pin.sym} 2549 290 0 0 {name=l181 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 2549 310 0 0 {name=l182 lab=net116}
C {devices/lab_pin.sym} 2549 330 0 0 {name=l183 lab=net56}
C {devices/lab_pin.sym} 2729 290 0 1 {name=l184 lab=net30}
C {devices/lab_pin.sym} 3029 290 0 0 {name=l185 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 3029 310 0 0 {name=l186 lab=net77}
C {devices/lab_pin.sym} 3029 330 0 0 {name=l187 lab=net57}
C {devices/lab_pin.sym} 3209 290 0 1 {name=l188 lab=net31}
C {devices/lab_pin.sym} 3509 290 0 0 {name=l189 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 3509 310 0 0 {name=l190 lab=net69}
C {devices/lab_pin.sym} 3509 330 0 0 {name=l191 lab=net57}
C {devices/lab_pin.sym} 3689 290 0 1 {name=l192 lab=net32}
C {devices/lab_pin.sym} 3989 290 0 0 {name=l193 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 3989 310 0 0 {name=l194 lab=net110}
C {devices/lab_pin.sym} 3989 330 0 0 {name=l195 lab=net56}
C {devices/lab_pin.sym} 4169 290 0 1 {name=l196 lab=net33}
C {devices/lab_pin.sym} 4469 290 0 0 {name=l197 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 4469 310 0 0 {name=l198 lab=net100}
C {devices/lab_pin.sym} 4469 330 0 0 {name=l199 lab=net58}
C {devices/lab_pin.sym} 4649 290 0 1 {name=l200 lab=net34}
C {devices/lab_pin.sym} 4949 290 0 0 {name=l201 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 4949 310 0 0 {name=l202 lab=net87}
C {devices/lab_pin.sym} 4949 330 0 0 {name=l203 lab=net58}
C {devices/lab_pin.sym} 5129 290 0 1 {name=l204 lab=net35}
C {devices/lab_pin.sym} 5429 290 0 0 {name=l205 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 5429 310 0 0 {name=l206 lab=_052_}
C {devices/lab_pin.sym} 5429 330 0 0 {name=l207 lab=net58}
C {devices/lab_pin.sym} 5609 290 0 1 {name=l208 lab=mode_0_}
C {devices/lab_pin.sym} 5909 290 0 0 {name=l209 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 5909 310 0 0 {name=l210 lab=_053_}
C {devices/lab_pin.sym} 5909 330 0 0 {name=l211 lab=net55}
C {devices/lab_pin.sym} 6089 290 0 1 {name=l212 lab=mode_1_}
C {devices/lab_pin.sym} 6389 290 0 0 {name=l213 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 6389 310 0 0 {name=l214 lab=_054_}
C {devices/lab_pin.sym} 6389 330 0 0 {name=l215 lab=net55}
C {devices/lab_pin.sym} 6569 290 0 1 {name=l216 lab=mode_2_}
C {devices/lab_pin.sym} 6869 290 0 0 {name=l217 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 6869 310 0 0 {name=l218 lab=_055_}
C {devices/lab_pin.sym} 6869 330 0 0 {name=l219 lab=net51}
C {devices/lab_pin.sym} 7049 290 0 1 {name=l220 lab=bitcnt_0_}
C {devices/lab_pin.sym} 7349 290 0 0 {name=l221 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 7349 310 0 0 {name=l222 lab=_056_}
C {devices/lab_pin.sym} 7349 330 0 0 {name=l223 lab=net58}
C {devices/lab_pin.sym} 7529 290 0 1 {name=l224 lab=bitcnt_1_}
C {devices/lab_pin.sym} 7829 290 0 0 {name=l225 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 7829 310 0 0 {name=l226 lab=_057_}
C {devices/lab_pin.sym} 7829 330 0 0 {name=l227 lab=net58}
C {devices/lab_pin.sym} 8009 290 0 1 {name=l228 lab=bitcnt_2_}
C {devices/lab_pin.sym} 8309 290 0 0 {name=l229 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 8309 310 0 0 {name=l230 lab=_058_}
C {devices/lab_pin.sym} 8309 330 0 0 {name=l231 lab=net58}
C {devices/lab_pin.sym} 8489 290 0 1 {name=l232 lab=bitcnt_3_}
C {devices/lab_pin.sym} 8789 290 0 0 {name=l233 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 8789 310 0 0 {name=l234 lab=_059_}
C {devices/lab_pin.sym} 8789 330 0 0 {name=l235 lab=net55}
C {devices/lab_pin.sym} 8969 290 0 1 {name=l236 lab=rx_sr_0_}
C {devices/lab_pin.sym} 9269 290 0 0 {name=l237 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 9269 310 0 0 {name=l238 lab=_060_}
C {devices/lab_pin.sym} 9269 330 0 0 {name=l239 lab=net47}
C {devices/lab_pin.sym} 9449 290 0 1 {name=l240 lab=rx_sr_1_}
C {devices/lab_pin.sym} 149 430 0 0 {name=l241 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 149 450 0 0 {name=l242 lab=_061_}
C {devices/lab_pin.sym} 149 470 0 0 {name=l243 lab=net59}
C {devices/lab_pin.sym} 329 430 0 1 {name=l244 lab=rx_sr_2_}
C {devices/lab_pin.sym} 629 430 0 0 {name=l245 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 629 450 0 0 {name=l246 lab=_062_}
C {devices/lab_pin.sym} 629 470 0 0 {name=l247 lab=net59}
C {devices/lab_pin.sym} 809 430 0 1 {name=l248 lab=rx_sr_3_}
C {devices/lab_pin.sym} 1109 430 0 0 {name=l249 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 1109 450 0 0 {name=l250 lab=_063_}
C {devices/lab_pin.sym} 1109 470 0 0 {name=l251 lab=net47}
C {devices/lab_pin.sym} 1289 430 0 1 {name=l252 lab=rx_sr_4_}
C {devices/lab_pin.sym} 1589 430 0 0 {name=l253 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 1589 450 0 0 {name=l254 lab=net134}
C {devices/lab_pin.sym} 1589 470 0 0 {name=l255 lab=net47}
C {devices/lab_pin.sym} 1769 430 0 1 {name=l256 lab=rx_sr_5_}
C {devices/lab_pin.sym} 2069 430 0 0 {name=l257 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 2069 450 0 0 {name=l258 lab=_065_}
C {devices/lab_pin.sym} 2069 470 0 0 {name=l259 lab=net47}
C {devices/lab_pin.sym} 2249 430 0 1 {name=l260 lab=rx_sr_6_}
C {devices/lab_pin.sym} 2549 430 0 0 {name=l261 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 2549 450 0 0 {name=l262 lab=net131}
C {devices/lab_pin.sym} 2549 470 0 0 {name=l263 lab=net51}
C {devices/lab_pin.sym} 2729 430 0 1 {name=l264 lab=rx_sr_7_}
C {devices/lab_pin.sym} 3029 430 0 0 {name=l265 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 3029 450 0 0 {name=l266 lab=_027_}
C {devices/lab_pin.sym} 3029 470 0 0 {name=l267 lab=net46}
C {devices/lab_pin.sym} 3209 430 0 1 {name=l268 lab=scl_f}
C {devices/lab_pin.sym} 3509 430 0 0 {name=l269 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 3509 450 0 0 {name=l270 lab=_028_}
C {devices/lab_pin.sym} 3509 470 0 0 {name=l271 lab=net45}
C {devices/lab_pin.sym} 3689 430 0 1 {name=l272 lab=sda_f}
C {devices/lab_pin.sym} 3989 430 0 0 {name=l273 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 3989 450 0 0 {name=l274 lab=net17}
C {devices/lab_pin.sym} 3989 470 0 0 {name=l275 lab=net45}
C {devices/lab_pin.sym} 4169 430 0 1 {name=l276 lab=scl_q_0_}
C {devices/lab_pin.sym} 4469 430 0 0 {name=l277 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 4469 450 0 0 {name=l278 lab=net61}
C {devices/lab_pin.sym} 4469 470 0 0 {name=l279 lab=net45}
C {devices/lab_pin.sym} 4649 430 0 1 {name=l280 lab=scl_q_1_}
C {devices/lab_pin.sym} 4949 430 0 0 {name=l281 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 4949 450 0 0 {name=l282 lab=net18}
C {devices/lab_pin.sym} 4949 470 0 0 {name=l283 lab=net45}
C {devices/lab_pin.sym} 5129 430 0 1 {name=l284 lab=sda_q_0_}
C {devices/lab_pin.sym} 5429 430 0 0 {name=l285 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 5429 450 0 0 {name=l286 lab=net60}
C {devices/lab_pin.sym} 5429 470 0 0 {name=l287 lab=net45}
C {devices/lab_pin.sym} 5609 430 0 1 {name=l288 lab=sda_q_1_}
C {devices/lab_pin.sym} 5909 430 0 0 {name=l289 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 5909 450 0 0 {name=l290 lab=net63}
C {devices/lab_pin.sym} 5909 470 0 0 {name=l291 lab=net47}
C {devices/lab_pin.sym} 6089 430 0 1 {name=l292 lab=scl_p}
C {devices/lab_pin.sym} 6389 430 0 0 {name=l293 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 6389 450 0 0 {name=l294 lab=net64}
C {devices/lab_pin.sym} 6389 470 0 0 {name=l295 lab=net51}
C {devices/lab_pin.sym} 6569 430 0 1 {name=l296 lab=sda_p}
C {devices/lab_pin.sym} 219 730 0 1 {name=l297 lab=nc_dig_i2c_slave_HI}
C {devices/lab_pin.sym} 219 770 0 1 {name=l298 lab=scl_o_en}
C {devices/lab_pin.sym} 149 1040 0 0 {name=l299 lab=net56}
C {devices/lab_pin.sym} 229 1040 0 1 {name=l300 lab=net57}
C {devices/lab_pin.sym} 629 1040 0 0 {name=l301 lab=net44}
C {devices/lab_pin.sym} 709 1040 0 1 {name=l302 lab=net45}
C {devices/lab_pin.sym} 1109 1040 0 0 {name=l303 lab=net48}
C {devices/lab_pin.sym} 1189 1040 0 1 {name=l304 lab=net49}
C {devices/lab_pin.sym} 1589 1040 0 0 {name=l305 lab=net54}
C {devices/lab_pin.sym} 1669 1040 0 1 {name=l306 lab=net55}
C {devices/lab_pin.sym} 2069 1040 0 0 {name=l307 lab=net52}
C {devices/lab_pin.sym} 2149 1040 0 1 {name=l308 lab=net53}
C {devices/lab_pin.sym} 2549 1040 0 0 {name=l309 lab=_100_}
C {devices/lab_pin.sym} 2629 1040 0 1 {name=l310 lab=net38}
C {devices/lab_pin.sym} 3029 1040 0 0 {name=l311 lab=_001_}
C {devices/lab_pin.sym} 3109 1040 0 1 {name=l312 lab=net39}
C {devices/lab_pin.sym} 3509 1040 0 0 {name=l313 lab=_077_}
C {devices/lab_pin.sym} 3589 1040 0 1 {name=l314 lab=net42}
C {devices/lab_pin.sym} 3989 1040 0 0 {name=l315 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 4069 1040 0 1 {name=l316 lab=nc_clkload0_X}
C {devices/lab_pin.sym} 4469 1040 0 0 {name=l317 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 4549 1040 0 1 {name=l318 lab=nc_clkload1_X}
C {devices/lab_pin.sym} 4949 1040 0 0 {name=l319 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 5029 1040 0 1 {name=l320 lab=nc_clkload2_X}
C {devices/lab_pin.sym} 5429 1040 0 0 {name=l321 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 5509 1040 0 1 {name=l322 lab=nc_clkload3_X}
C {devices/lab_pin.sym} 5909 1040 0 0 {name=l323 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 5989 1040 0 1 {name=l324 lab=nc_clkload4_X}
C {devices/lab_pin.sym} 6389 1040 0 0 {name=l325 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 6469 1040 0 1 {name=l326 lab=nc_clkload5_X}
C {devices/lab_pin.sym} 6869 1040 0 0 {name=l327 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 6949 1040 0 1 {name=l328 lab=nc_clkload6_X}
C {devices/lab_pin.sym} 7349 1040 0 0 {name=l329 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 7429 1040 0 1 {name=l330 lab=nc_clkload7_X}
C {devices/lab_pin.sym} 7829 1040 0 0 {name=l331 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 7909 1040 0 1 {name=l332 lab=nc_clkload8_X}
C {devices/lab_pin.sym} 8309 1040 0 0 {name=l333 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 8389 1040 0 1 {name=l334 lab=nc_clkload9_X}
C {devices/lab_pin.sym} 8789 1040 0 0 {name=l335 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 8869 1040 0 1 {name=l336 lab=nc_clkload10_X}
C {devices/lab_pin.sym} 9269 1040 0 0 {name=l337 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 9349 1040 0 1 {name=l338 lab=nc_clkload11_X}
C {devices/lab_pin.sym} 149 1160 0 0 {name=l339 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 229 1160 0 1 {name=l340 lab=nc_clkload12_X}
C {devices/lab_pin.sym} 629 1160 0 0 {name=l341 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 709 1160 0 1 {name=l342 lab=nc_clkload13_X}
C {devices/lab_pin.sym} 1109 1160 0 0 {name=l343 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 1189 1160 0 1 {name=l344 lab=nc_clkload14_X}
C {devices/lab_pin.sym} 1589 1160 0 0 {name=l345 lab=net46}
C {devices/lab_pin.sym} 1669 1160 0 1 {name=l346 lab=net47}
C {devices/lab_pin.sym} 2069 1160 0 0 {name=l347 lab=net50}
C {devices/lab_pin.sym} 2149 1160 0 1 {name=l348 lab=net51}
C {devices/lab_pin.sym} 2549 1160 0 0 {name=l349 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2629 1160 0 1 {name=l350 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 3029 1160 0 0 {name=l351 lab=clknet_0_clk}
C {devices/lab_pin.sym} 3109 1160 0 1 {name=l352 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 3509 1160 0 0 {name=l353 lab=clknet_0_clk}
C {devices/lab_pin.sym} 3589 1160 0 1 {name=l354 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 3989 1160 0 0 {name=l355 lab=clknet_0_clk}
C {devices/lab_pin.sym} 4069 1160 0 1 {name=l356 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 4469 1160 0 0 {name=l357 lab=clknet_0_clk}
C {devices/lab_pin.sym} 4549 1160 0 1 {name=l358 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 4949 1160 0 0 {name=l359 lab=clknet_0_clk}
C {devices/lab_pin.sym} 5029 1160 0 1 {name=l360 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 5429 1160 0 0 {name=l361 lab=clknet_0_clk}
C {devices/lab_pin.sym} 5509 1160 0 1 {name=l362 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 5909 1160 0 0 {name=l363 lab=clknet_0_clk}
C {devices/lab_pin.sym} 5989 1160 0 1 {name=l364 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 6389 1160 0 0 {name=l365 lab=clknet_0_clk}
C {devices/lab_pin.sym} 6469 1160 0 1 {name=l366 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 6869 1160 0 0 {name=l367 lab=clknet_0_clk}
C {devices/lab_pin.sym} 6949 1160 0 1 {name=l368 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 7349 1160 0 0 {name=l369 lab=clknet_0_clk}
C {devices/lab_pin.sym} 7429 1160 0 1 {name=l370 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 7829 1160 0 0 {name=l371 lab=clknet_0_clk}
C {devices/lab_pin.sym} 7909 1160 0 1 {name=l372 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 8309 1160 0 0 {name=l373 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8389 1160 0 1 {name=l374 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 8789 1160 0 0 {name=l375 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8869 1160 0 1 {name=l376 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 9269 1160 0 0 {name=l377 lab=clknet_0_clk}
C {devices/lab_pin.sym} 9349 1160 0 1 {name=l378 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 149 1280 0 0 {name=l379 lab=clknet_0_clk}
C {devices/lab_pin.sym} 229 1280 0 1 {name=l380 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 629 1280 0 0 {name=l381 lab=clk}
C {devices/lab_pin.sym} 709 1280 0 1 {name=l382 lab=clknet_0_clk}
C {devices/lab_pin.sym} 1109 1280 0 0 {name=l383 lab=_102_}
C {devices/lab_pin.sym} 1189 1280 0 1 {name=l384 lab=net40}
C {devices/lab_pin.sym} 1589 1280 0 0 {name=l385 lab=_082_}
C {devices/lab_pin.sym} 1669 1280 0 1 {name=l386 lab=net41}
C {devices/lab_pin.sym} 2069 1280 0 0 {name=l387 lab=bitcnt_0_}
C {devices/lab_pin.sym} 2149 1280 0 1 {name=l388 lab=net43}
C {devices/lab_pin.sym} 2549 1280 0 0 {name=l389 lab=net46}
C {devices/lab_pin.sym} 2629 1280 0 1 {name=l390 lab=net44}
C {devices/lab_pin.sym} 3029 1280 0 0 {name=l391 lab=net59}
C {devices/lab_pin.sym} 3109 1280 0 1 {name=l392 lab=net46}
C {devices/lab_pin.sym} 3509 1280 0 0 {name=l393 lab=net50}
C {devices/lab_pin.sym} 3589 1280 0 1 {name=l394 lab=net48}
C {devices/lab_pin.sym} 3989 1280 0 0 {name=l395 lab=net59}
C {devices/lab_pin.sym} 4069 1280 0 1 {name=l396 lab=net50}
C {devices/lab_pin.sym} 4469 1280 0 0 {name=l397 lab=net54}
C {devices/lab_pin.sym} 4549 1280 0 1 {name=l398 lab=net52}
C {devices/lab_pin.sym} 4949 1280 0 0 {name=l399 lab=net59}
C {devices/lab_pin.sym} 5029 1280 0 1 {name=l400 lab=net54}
C {devices/lab_pin.sym} 5429 1280 0 0 {name=l401 lab=net58}
C {devices/lab_pin.sym} 5509 1280 0 1 {name=l402 lab=net56}
C {devices/lab_pin.sym} 5909 1280 0 0 {name=l403 lab=net59}
C {devices/lab_pin.sym} 5989 1280 0 1 {name=l404 lab=net58}
C {devices/lab_pin.sym} 6389 1280 0 0 {name=l405 lab=net16}
C {devices/lab_pin.sym} 6469 1280 0 1 {name=l406 lab=net59}
C {devices/lab_pin.sym} 6869 1280 0 0 {name=l407 lab=dev_addr[0]}
C {devices/lab_pin.sym} 6949 1280 0 1 {name=l408 lab=net1}
C {devices/lab_pin.sym} 7349 1280 0 0 {name=l409 lab=dev_addr[1]}
C {devices/lab_pin.sym} 7429 1280 0 1 {name=l410 lab=net2}
C {devices/lab_pin.sym} 7829 1280 0 0 {name=l411 lab=dev_addr[2]}
C {devices/lab_pin.sym} 7909 1280 0 1 {name=l412 lab=net3}
C {devices/lab_pin.sym} 8309 1280 0 0 {name=l413 lab=dev_addr[3]}
C {devices/lab_pin.sym} 8389 1280 0 1 {name=l414 lab=net4}
C {devices/lab_pin.sym} 8789 1280 0 0 {name=l415 lab=dev_addr[4]}
C {devices/lab_pin.sym} 8869 1280 0 1 {name=l416 lab=net5}
C {devices/lab_pin.sym} 9269 1280 0 0 {name=l417 lab=dev_addr[5]}
C {devices/lab_pin.sym} 9349 1280 0 1 {name=l418 lab=net6}
C {devices/lab_pin.sym} 149 1400 0 0 {name=l419 lab=dev_addr[6]}
C {devices/lab_pin.sym} 229 1400 0 1 {name=l420 lab=net7}
C {devices/lab_pin.sym} 629 1400 0 0 {name=l421 lab=reg_rdata[0]}
C {devices/lab_pin.sym} 709 1400 0 1 {name=l422 lab=net8}
C {devices/lab_pin.sym} 1109 1400 0 0 {name=l423 lab=reg_rdata[1]}
C {devices/lab_pin.sym} 1189 1400 0 1 {name=l424 lab=net9}
C {devices/lab_pin.sym} 1589 1400 0 0 {name=l425 lab=reg_rdata[2]}
C {devices/lab_pin.sym} 1669 1400 0 1 {name=l426 lab=net10}
C {devices/lab_pin.sym} 2069 1400 0 0 {name=l427 lab=reg_rdata[3]}
C {devices/lab_pin.sym} 2149 1400 0 1 {name=l428 lab=net11}
C {devices/lab_pin.sym} 2549 1400 0 0 {name=l429 lab=reg_rdata[4]}
C {devices/lab_pin.sym} 2629 1400 0 1 {name=l430 lab=net12}
C {devices/lab_pin.sym} 3029 1400 0 0 {name=l431 lab=reg_rdata[5]}
C {devices/lab_pin.sym} 3109 1400 0 1 {name=l432 lab=net13}
C {devices/lab_pin.sym} 3509 1400 0 0 {name=l433 lab=reg_rdata[6]}
C {devices/lab_pin.sym} 3589 1400 0 1 {name=l434 lab=net14}
C {devices/lab_pin.sym} 3989 1400 0 0 {name=l435 lab=reg_rdata[7]}
C {devices/lab_pin.sym} 4069 1400 0 1 {name=l436 lab=net15}
C {devices/lab_pin.sym} 4469 1400 0 0 {name=l437 lab=rst_n}
C {devices/lab_pin.sym} 4549 1400 0 1 {name=l438 lab=net16}
C {devices/lab_pin.sym} 4949 1400 0 0 {name=l439 lab=scl_i}
C {devices/lab_pin.sym} 5029 1400 0 1 {name=l440 lab=net17}
C {devices/lab_pin.sym} 5429 1400 0 0 {name=l441 lab=sda_i}
C {devices/lab_pin.sym} 5509 1400 0 1 {name=l442 lab=net18}
C {devices/lab_pin.sym} 5909 1400 0 0 {name=l443 lab=net19}
C {devices/lab_pin.sym} 5989 1400 0 1 {name=l444 lab=addressed}
C {devices/lab_pin.sym} 6389 1400 0 0 {name=l445 lab=net20}
C {devices/lab_pin.sym} 6469 1400 0 1 {name=l446 lab=reg_addr[0]}
C {devices/lab_pin.sym} 6869 1400 0 0 {name=l447 lab=net21}
C {devices/lab_pin.sym} 6949 1400 0 1 {name=l448 lab=reg_addr[1]}
C {devices/lab_pin.sym} 7349 1400 0 0 {name=l449 lab=net22}
C {devices/lab_pin.sym} 7429 1400 0 1 {name=l450 lab=reg_addr[2]}
C {devices/lab_pin.sym} 7829 1400 0 0 {name=l451 lab=net23}
C {devices/lab_pin.sym} 7909 1400 0 1 {name=l452 lab=reg_addr[3]}
C {devices/lab_pin.sym} 8309 1400 0 0 {name=l453 lab=net24}
C {devices/lab_pin.sym} 8389 1400 0 1 {name=l454 lab=reg_addr[4]}
C {devices/lab_pin.sym} 8789 1400 0 0 {name=l455 lab=net25}
C {devices/lab_pin.sym} 8869 1400 0 1 {name=l456 lab=reg_addr[5]}
C {devices/lab_pin.sym} 9269 1400 0 0 {name=l457 lab=net26}
C {devices/lab_pin.sym} 9349 1400 0 1 {name=l458 lab=reg_addr[6]}
C {devices/lab_pin.sym} 149 1520 0 0 {name=l459 lab=net27}
C {devices/lab_pin.sym} 229 1520 0 1 {name=l460 lab=reg_re}
C {devices/lab_pin.sym} 629 1520 0 0 {name=l461 lab=net28}
C {devices/lab_pin.sym} 709 1520 0 1 {name=l462 lab=reg_wdata[0]}
C {devices/lab_pin.sym} 1109 1520 0 0 {name=l463 lab=net29}
C {devices/lab_pin.sym} 1189 1520 0 1 {name=l464 lab=reg_wdata[1]}
C {devices/lab_pin.sym} 1589 1520 0 0 {name=l465 lab=net30}
C {devices/lab_pin.sym} 1669 1520 0 1 {name=l466 lab=reg_wdata[2]}
C {devices/lab_pin.sym} 2069 1520 0 0 {name=l467 lab=net31}
C {devices/lab_pin.sym} 2149 1520 0 1 {name=l468 lab=reg_wdata[3]}
C {devices/lab_pin.sym} 2549 1520 0 0 {name=l469 lab=net32}
C {devices/lab_pin.sym} 2629 1520 0 1 {name=l470 lab=reg_wdata[4]}
C {devices/lab_pin.sym} 3029 1520 0 0 {name=l471 lab=net33}
C {devices/lab_pin.sym} 3109 1520 0 1 {name=l472 lab=reg_wdata[5]}
C {devices/lab_pin.sym} 3509 1520 0 0 {name=l473 lab=net34}
C {devices/lab_pin.sym} 3589 1520 0 1 {name=l474 lab=reg_wdata[6]}
C {devices/lab_pin.sym} 3989 1520 0 0 {name=l475 lab=net35}
C {devices/lab_pin.sym} 4069 1520 0 1 {name=l476 lab=reg_wdata[7]}
C {devices/lab_pin.sym} 4469 1520 0 0 {name=l477 lab=net36}
C {devices/lab_pin.sym} 4549 1520 0 1 {name=l478 lab=reg_we}
C {devices/lab_pin.sym} 4949 1520 0 0 {name=l479 lab=net37}
C {devices/lab_pin.sym} 5029 1520 0 1 {name=l480 lab=sda_o_en}
C {devices/lab_pin.sym} 5429 1520 0 0 {name=l481 lab=sda_q_0_}
C {devices/lab_pin.sym} 5509 1520 0 1 {name=l482 lab=net60}
C {devices/lab_pin.sym} 5909 1520 0 0 {name=l483 lab=scl_q_0_}
C {devices/lab_pin.sym} 5989 1520 0 1 {name=l484 lab=net61}
C {devices/lab_pin.sym} 6389 1520 0 0 {name=l485 lab=net27}
C {devices/lab_pin.sym} 6469 1520 0 1 {name=l486 lab=net62}
C {devices/lab_pin.sym} 6869 1520 0 0 {name=l487 lab=scl_f}
C {devices/lab_pin.sym} 6949 1520 0 1 {name=l488 lab=net63}
C {devices/lab_pin.sym} 7349 1520 0 0 {name=l489 lab=sda_f}
C {devices/lab_pin.sym} 7429 1520 0 1 {name=l490 lab=net64}
C {devices/lab_pin.sym} 7829 1520 0 0 {name=l491 lab=hold_cnt_0_}
C {devices/lab_pin.sym} 7909 1520 0 1 {name=l492 lab=net65}
C {devices/lab_pin.sym} 8309 1520 0 0 {name=l493 lab=scl_cnt_0_}
C {devices/lab_pin.sym} 8389 1520 0 1 {name=l494 lab=net66}
C {devices/lab_pin.sym} 8789 1520 0 0 {name=l495 lab=sda_cnt_0_}
C {devices/lab_pin.sym} 8869 1520 0 1 {name=l496 lab=net67}
C {devices/lab_pin.sym} 9269 1520 0 0 {name=l497 lab=net32}
C {devices/lab_pin.sym} 9349 1520 0 1 {name=l498 lab=net68}
C {devices/lab_pin.sym} 149 1640 0 0 {name=l499 lab=_048_}
C {devices/lab_pin.sym} 229 1640 0 1 {name=l500 lab=net69}
C {devices/lab_pin.sym} 629 1640 0 0 {name=l501 lab=rd_buf_3_}
C {devices/lab_pin.sym} 709 1640 0 1 {name=l502 lab=net70}
C {devices/lab_pin.sym} 1109 1640 0 0 {name=l503 lab=net22}
C {devices/lab_pin.sym} 1189 1640 0 1 {name=l504 lab=net71}
C {devices/lab_pin.sym} 1589 1640 0 0 {name=l505 lab=_039_}
C {devices/lab_pin.sym} 1669 1640 0 1 {name=l506 lab=net72}
C {devices/lab_pin.sym} 2069 1640 0 0 {name=l507 lab=rd_buf_6_}
C {devices/lab_pin.sym} 2149 1640 0 1 {name=l508 lab=net73}
C {devices/lab_pin.sym} 2549 1640 0 0 {name=l509 lab=tx_sr_4_}
C {devices/lab_pin.sym} 2629 1640 0 1 {name=l510 lab=net74}
C {devices/lab_pin.sym} 3029 1640 0 0 {name=l511 lab=_032_}
C {devices/lab_pin.sym} 3109 1640 0 1 {name=l512 lab=net75}
C {devices/lab_pin.sym} 3509 1640 0 0 {name=l513 lab=net31}
C {devices/lab_pin.sym} 3589 1640 0 1 {name=l514 lab=net76}
C {devices/lab_pin.sym} 3989 1640 0 0 {name=l515 lab=_047_}
C {devices/lab_pin.sym} 4069 1640 0 1 {name=l516 lab=net77}
C {devices/lab_pin.sym} 4469 1640 0 0 {name=l517 lab=tx_sr_2_}
C {devices/lab_pin.sym} 4549 1640 0 1 {name=l518 lab=net78}
C {devices/lab_pin.sym} 4949 1640 0 0 {name=l519 lab=net23}
C {devices/lab_pin.sym} 5029 1640 0 1 {name=l520 lab=net79}
C {devices/lab_pin.sym} 5429 1640 0 0 {name=l521 lab=_040_}
C {devices/lab_pin.sym} 5509 1640 0 1 {name=l522 lab=net80}
C {devices/lab_pin.sym} 5909 1640 0 0 {name=l523 lab=net29}
C {devices/lab_pin.sym} 5989 1640 0 1 {name=l524 lab=net81}
C {devices/lab_pin.sym} 6389 1640 0 0 {name=l525 lab=_045_}
C {devices/lab_pin.sym} 6469 1640 0 1 {name=l526 lab=net82}
C {devices/lab_pin.sym} 6869 1640 0 0 {name=l527 lab=rd_buf_0_}
C {devices/lab_pin.sym} 6949 1640 0 1 {name=l528 lab=net83}
C {devices/lab_pin.sym} 7349 1640 0 0 {name=l529 lab=sda_cnt_2_}
C {devices/lab_pin.sym} 7429 1640 0 1 {name=l530 lab=net84}
C {devices/lab_pin.sym} 7829 1640 0 0 {name=l531 lab=rd_buf_5_}
C {devices/lab_pin.sym} 7909 1640 0 1 {name=l532 lab=net85}
C {devices/lab_pin.sym} 8309 1640 0 0 {name=l533 lab=net35}
C {devices/lab_pin.sym} 8389 1640 0 1 {name=l534 lab=net86}
C {devices/lab_pin.sym} 8789 1640 0 0 {name=l535 lab=_051_}
C {devices/lab_pin.sym} 8869 1640 0 1 {name=l536 lab=net87}
C {devices/lab_pin.sym} 9269 1640 0 0 {name=l537 lab=net24}
C {devices/lab_pin.sym} 9349 1640 0 1 {name=l538 lab=net88}
C {devices/lab_pin.sym} 149 1760 0 0 {name=l539 lab=_041_}
C {devices/lab_pin.sym} 229 1760 0 1 {name=l540 lab=net89}
C {devices/lab_pin.sym} 629 1760 0 0 {name=l541 lab=net26}
C {devices/lab_pin.sym} 709 1760 0 1 {name=l542 lab=net90}
C {devices/lab_pin.sym} 1109 1760 0 0 {name=l543 lab=_043_}
C {devices/lab_pin.sym} 1189 1760 0 1 {name=l544 lab=net91}
C {devices/lab_pin.sym} 1589 1760 0 0 {name=l545 lab=rd_buf_1_}
C {devices/lab_pin.sym} 1669 1760 0 1 {name=l546 lab=net92}
C {devices/lab_pin.sym} 2069 1760 0 0 {name=l547 lab=rd_buf_4_}
C {devices/lab_pin.sym} 2149 1760 0 1 {name=l548 lab=net93}
C {devices/lab_pin.sym} 2549 1760 0 0 {name=l549 lab=net25}
C {devices/lab_pin.sym} 2629 1760 0 1 {name=l550 lab=net94}
C {devices/lab_pin.sym} 3029 1760 0 0 {name=l551 lab=_042_}
C {devices/lab_pin.sym} 3109 1760 0 1 {name=l552 lab=net95}
C {devices/lab_pin.sym} 3509 1760 0 0 {name=l553 lab=tx_sr_3_}
C {devices/lab_pin.sym} 3589 1760 0 1 {name=l554 lab=net96}
C {devices/lab_pin.sym} 3989 1760 0 0 {name=l555 lab=_031_}
C {devices/lab_pin.sym} 4069 1760 0 1 {name=l556 lab=net97}
C {devices/lab_pin.sym} 4469 1760 0 0 {name=l557 lab=scl_cnt_2_}
C {devices/lab_pin.sym} 4549 1760 0 1 {name=l558 lab=net98}
C {devices/lab_pin.sym} 4949 1760 0 0 {name=l559 lab=net34}
C {devices/lab_pin.sym} 5029 1760 0 1 {name=l560 lab=net99}
C {devices/lab_pin.sym} 5429 1760 0 0 {name=l561 lab=_050_}
C {devices/lab_pin.sym} 5509 1760 0 1 {name=l562 lab=net100}
C {devices/lab_pin.sym} 5909 1760 0 0 {name=l563 lab=tx_sr_1_}
C {devices/lab_pin.sym} 5989 1760 0 1 {name=l564 lab=net101}
C {devices/lab_pin.sym} 6389 1760 0 0 {name=l565 lab=net20}
C {devices/lab_pin.sym} 6469 1760 0 1 {name=l566 lab=net102}
C {devices/lab_pin.sym} 6869 1760 0 0 {name=l567 lab=_037_}
C {devices/lab_pin.sym} 6949 1760 0 1 {name=l568 lab=net103}
C {devices/lab_pin.sym} 7349 1760 0 0 {name=l569 lab=rd_buf_2_}
C {devices/lab_pin.sym} 7429 1760 0 1 {name=l570 lab=net104}
C {devices/lab_pin.sym} 7829 1760 0 0 {name=l571 lab=tx_sr_6_}
C {devices/lab_pin.sym} 7909 1760 0 1 {name=l572 lab=net105}
C {devices/lab_pin.sym} 8309 1760 0 0 {name=l573 lab=_034_}
C {devices/lab_pin.sym} 8389 1760 0 1 {name=l574 lab=net106}
C {devices/lab_pin.sym} 8789 1760 0 0 {name=l575 lab=tx_sr_5_}
C {devices/lab_pin.sym} 8869 1760 0 1 {name=l576 lab=net107}
C {devices/lab_pin.sym} 9269 1760 0 0 {name=l577 lab=_033_}
C {devices/lab_pin.sym} 9349 1760 0 1 {name=l578 lab=net108}
C {devices/lab_pin.sym} 149 1880 0 0 {name=l579 lab=net33}
C {devices/lab_pin.sym} 229 1880 0 1 {name=l580 lab=net109}
C {devices/lab_pin.sym} 629 1880 0 0 {name=l581 lab=_049_}
C {devices/lab_pin.sym} 709 1880 0 1 {name=l582 lab=net110}
C {devices/lab_pin.sym} 1109 1880 0 0 {name=l583 lab=net28}
C {devices/lab_pin.sym} 1189 1880 0 1 {name=l584 lab=net111}
C {devices/lab_pin.sym} 1589 1880 0 0 {name=l585 lab=_044_}
C {devices/lab_pin.sym} 1669 1880 0 1 {name=l586 lab=net112}
C {devices/lab_pin.sym} 2069 1880 0 0 {name=l587 lab=net21}
C {devices/lab_pin.sym} 2149 1880 0 1 {name=l588 lab=net113}
C {devices/lab_pin.sym} 2549 1880 0 0 {name=l589 lab=_038_}
C {devices/lab_pin.sym} 2629 1880 0 1 {name=l590 lab=net114}
C {devices/lab_pin.sym} 3029 1880 0 0 {name=l591 lab=net30}
C {devices/lab_pin.sym} 3109 1880 0 1 {name=l592 lab=net115}
C {devices/lab_pin.sym} 3509 1880 0 0 {name=l593 lab=_046_}
C {devices/lab_pin.sym} 3589 1880 0 1 {name=l594 lab=net116}
C {devices/lab_pin.sym} 3989 1880 0 0 {name=l595 lab=ptr_3_}
C {devices/lab_pin.sym} 4069 1880 0 1 {name=l596 lab=net117}
C {devices/lab_pin.sym} 4469 1880 0 0 {name=l597 lab=rd_buf_7_}
C {devices/lab_pin.sym} 4549 1880 0 1 {name=l598 lab=net118}
C {devices/lab_pin.sym} 4949 1880 0 0 {name=l599 lab=net37}
C {devices/lab_pin.sym} 5029 1880 0 1 {name=l600 lab=net119}
C {devices/lab_pin.sym} 5429 1880 0 0 {name=l601 lab=sda_cnt_1_}
C {devices/lab_pin.sym} 5509 1880 0 1 {name=l602 lab=net120}
C {devices/lab_pin.sym} 5909 1880 0 0 {name=l603 lab=tx_sr_7_}
C {devices/lab_pin.sym} 5989 1880 0 1 {name=l604 lab=net121}
C {devices/lab_pin.sym} 6389 1880 0 0 {name=l605 lab=scl_cnt_1_}
C {devices/lab_pin.sym} 6469 1880 0 1 {name=l606 lab=net122}
C {devices/lab_pin.sym} 6869 1880 0 0 {name=l607 lab=hold_cnt_3_}
C {devices/lab_pin.sym} 6949 1880 0 1 {name=l608 lab=net123}
C {devices/lab_pin.sym} 7349 1880 0 0 {name=l609 lab=ptr_6_}
C {devices/lab_pin.sym} 7429 1880 0 1 {name=l610 lab=net124}
C {devices/lab_pin.sym} 7829 1880 0 0 {name=l611 lab=rx_sr_0_}
C {devices/lab_pin.sym} 7909 1880 0 1 {name=l612 lab=net125}
C {devices/lab_pin.sym} 8309 1880 0 0 {name=l613 lab=hold_cnt_2_}
C {devices/lab_pin.sym} 8389 1880 0 1 {name=l614 lab=net126}
C {devices/lab_pin.sym} 8789 1880 0 0 {name=l615 lab=ptr_0_}
C {devices/lab_pin.sym} 8869 1880 0 1 {name=l616 lab=net127}
C {devices/lab_pin.sym} 9269 1880 0 0 {name=l617 lab=hold_cnt_0_}
C {devices/lab_pin.sym} 9349 1880 0 1 {name=l618 lab=net128}
C {devices/lab_pin.sym} 149 2000 0 0 {name=l619 lab=_024_}
C {devices/lab_pin.sym} 229 2000 0 1 {name=l620 lab=net129}
C {devices/lab_pin.sym} 629 2000 0 0 {name=l621 lab=rx_sr_6_}
C {devices/lab_pin.sym} 709 2000 0 1 {name=l622 lab=net130}
C {devices/lab_pin.sym} 1109 2000 0 0 {name=l623 lab=_066_}
C {devices/lab_pin.sym} 1189 2000 0 1 {name=l624 lab=net131}
C {devices/lab_pin.sym} 1589 2000 0 0 {name=l625 lab=ptr_1_}
C {devices/lab_pin.sym} 1669 2000 0 1 {name=l626 lab=net132}
C {devices/lab_pin.sym} 2069 2000 0 0 {name=l627 lab=rx_sr_4_}
C {devices/lab_pin.sym} 2149 2000 0 1 {name=l628 lab=net133}
C {devices/lab_pin.sym} 2549 2000 0 0 {name=l629 lab=_064_}
C {devices/lab_pin.sym} 2629 2000 0 1 {name=l630 lab=net134}
C {devices/lab_pin.sym} 3029 2000 0 0 {name=l631 lab=rx_sr_5_}
C {devices/lab_pin.sym} 3109 2000 0 1 {name=l632 lab=net135}
C {devices/lab_pin.sym} 3509 2000 0 0 {name=l633 lab=rx_sr_1_}
C {devices/lab_pin.sym} 3589 2000 0 1 {name=l634 lab=net136}
C {devices/lab_pin.sym} 149 2270 0 0 {name=l635 lab=_178_}
C {devices/lab_pin.sym} 149 2310 0 0 {name=l636 lab=_180_}
C {devices/lab_pin.sym} 149 2350 0 0 {name=l637 lab=mode_2_}
C {devices/lab_pin.sym} 149 2390 0 0 {name=l638 lab=_171_}
C {devices/lab_pin.sym} 309 2330 0 1 {name=l639 lab=_054_}
C {devices/lab_pin.sym} 629 2270 0 0 {name=l640 lab=_073_}
C {devices/lab_pin.sym} 629 2310 0 0 {name=l641 lab=_103_}
C {devices/lab_pin.sym} 629 2350 0 0 {name=l642 lab=_106_}
C {devices/lab_pin.sym} 789 2310 0 1 {name=l643 lab=_017_}
C {devices/lab_pin.sym} 1109 2270 0 0 {name=l644 lab=_070_}
C {devices/lab_pin.sym} 1109 2310 0 0 {name=l645 lab=mode_1_}
C {devices/lab_pin.sym} 1109 2350 0 0 {name=l646 lab=net42}
C {devices/lab_pin.sym} 1269 2310 0 1 {name=l647 lab=net19}
C {devices/lab_pin.sym} 1589 2270 0 0 {name=l648 lab=_091_}
C {devices/lab_pin.sym} 1589 2310 0 0 {name=l649 lab=_099_}
C {devices/lab_pin.sym} 1589 2350 0 0 {name=l650 lab=_090_}
C {devices/lab_pin.sym} 1749 2310 0 1 {name=l651 lab=_101_}
C {devices/lab_pin.sym} 2069 2270 0 0 {name=l652 lab=ptr_4_}
C {devices/lab_pin.sym} 2069 2310 0 0 {name=l653 lab=_111_}
C {devices/lab_pin.sym} 2069 2350 0 0 {name=l654 lab=net40}
C {devices/lab_pin.sym} 2229 2310 0 1 {name=l655 lab=_116_}
C {devices/lab_pin.sym} 2549 2270 0 0 {name=l656 lab=_146_}
C {devices/lab_pin.sym} 2549 2310 0 0 {name=l657 lab=_151_}
C {devices/lab_pin.sym} 2549 2350 0 0 {name=l658 lab=_153_}
C {devices/lab_pin.sym} 2709 2310 0 1 {name=l659 lab=_154_}
C {devices/lab_pin.sym} 3029 2270 0 0 {name=l660 lab=net67}
C {devices/lab_pin.sym} 3029 2310 0 0 {name=l661 lab=net120}
C {devices/lab_pin.sym} 3029 2350 0 0 {name=l662 lab=_093_}
C {devices/lab_pin.sym} 3189 2310 0 1 {name=l663 lab=_094_}
C {devices/lab_pin.sym} 3509 2270 0 0 {name=l664 lab=net122}
C {devices/lab_pin.sym} 3509 2310 0 0 {name=l665 lab=net66}
C {devices/lab_pin.sym} 3509 2350 0 0 {name=l666 lab=_095_}
C {devices/lab_pin.sym} 3669 2310 0 1 {name=l667 lab=_096_}
C {devices/lab_pin.sym} 3989 2270 0 0 {name=l668 lab=_091_}
C {devices/lab_pin.sym} 3989 2310 0 0 {name=l669 lab=_099_}
C {devices/lab_pin.sym} 3989 2350 0 0 {name=l670 lab=_090_}
C {devices/lab_pin.sym} 4149 2310 0 1 {name=l671 lab=_100_}
C {devices/lab_pin.sym} 4469 2270 0 0 {name=l672 lab=ptr_0_}
C {devices/lab_pin.sym} 4469 2310 0 0 {name=l673 lab=ptr_1_}
C {devices/lab_pin.sym} 4469 2350 0 0 {name=l674 lab=net40}
C {devices/lab_pin.sym} 4629 2310 0 1 {name=l675 lab=_105_}
C {devices/lab_pin.sym} 4949 2270 0 0 {name=l676 lab=_109_}
C {devices/lab_pin.sym} 4949 2310 0 0 {name=l677 lab=_110_}
C {devices/lab_pin.sym} 4949 2350 0 0 {name=l678 lab=_107_}
C {devices/lab_pin.sym} 5109 2310 0 1 {name=l679 lab=_018_}
C {devices/lab_pin.sym} 5429 2270 0 0 {name=l680 lab=_122_}
C {devices/lab_pin.sym} 5429 2310 0 0 {name=l681 lab=_127_}
C {devices/lab_pin.sym} 5429 2350 0 0 {name=l682 lab=_126_}
C {devices/lab_pin.sym} 5589 2310 0 1 {name=l683 lab=_024_}
C {devices/lab_pin.sym} 5909 2270 0 0 {name=l684 lab=_123_}
C {devices/lab_pin.sym} 5909 2310 0 0 {name=l685 lab=_128_}
C {devices/lab_pin.sym} 5909 2350 0 0 {name=l686 lab=_126_}
C {devices/lab_pin.sym} 6069 2310 0 1 {name=l687 lab=_025_}
C {devices/lab_pin.sym} 6389 2270 0 0 {name=l688 lab=net123}
C {devices/lab_pin.sym} 6389 2310 0 0 {name=l689 lab=_123_}
C {devices/lab_pin.sym} 6389 2350 0 0 {name=l690 lab=_125_}
C {devices/lab_pin.sym} 6549 2310 0 1 {name=l691 lab=_129_}
C {devices/lab_pin.sym} 6869 2270 0 0 {name=l692 lab=sda_f}
C {devices/lab_pin.sym} 6869 2310 0 0 {name=l693 lab=_077_}
C {devices/lab_pin.sym} 6869 2350 0 0 {name=l694 lab=net41}
C {devices/lab_pin.sym} 7029 2310 0 1 {name=l695 lab=_164_}
C {devices/lab_pin.sym} 7349 2270 0 0 {name=l696 lab=net41}
C {devices/lab_pin.sym} 7349 2310 0 0 {name=l697 lab=_174_}
C {devices/lab_pin.sym} 7349 2350 0 0 {name=l698 lab=_084_}
C {devices/lab_pin.sym} 7509 2310 0 1 {name=l699 lab=_175_}
C {devices/lab_pin.sym} 7829 2270 0 0 {name=l700 lab=bitcnt_1_}
C {devices/lab_pin.sym} 7829 2310 0 0 {name=l701 lab=net43}
C {devices/lab_pin.sym} 7829 2350 0 0 {name=l702 lab=bitcnt_3_}
C {devices/lab_pin.sym} 7989 2310 0 1 {name=l703 lab=_185_}
C {devices/lab_pin.sym} 8309 2270 0 0 {name=l704 lab=mode_1_}
C {devices/lab_pin.sym} 8309 2310 0 0 {name=l705 lab=_171_}
C {devices/lab_pin.sym} 8309 2350 0 0 {name=l706 lab=_178_}
C {devices/lab_pin.sym} 8309 2390 0 0 {name=l707 lab=_179_}
C {devices/lab_pin.sym} 8469 2330 0 1 {name=l708 lab=_053_}
C {devices/lab_pin.sym} 8789 2270 0 0 {name=l709 lab=_072_}
C {devices/lab_pin.sym} 8789 2310 0 0 {name=l710 lab=_146_}
C {devices/lab_pin.sym} 8789 2350 0 0 {name=l711 lab=_151_}
C {devices/lab_pin.sym} 8789 2390 0 0 {name=l712 lab=_166_}
C {devices/lab_pin.sym} 8949 2330 0 1 {name=l713 lab=_177_}
C {devices/lab_pin.sym} 9269 2270 0 0 {name=l714 lab=net41}
C {devices/lab_pin.sym} 9269 2310 0 0 {name=l715 lab=_088_}
C {devices/lab_pin.sym} 9269 2350 0 0 {name=l716 lab=_098_}
C {devices/lab_pin.sym} 9269 2390 0 0 {name=l717 lab=_169_}
C {devices/lab_pin.sym} 9429 2330 0 1 {name=l718 lab=_182_}
C {devices/lab_pin.sym} 149 2530 0 0 {name=l719 lab=bitcnt_1_}
C {devices/lab_pin.sym} 149 2570 0 0 {name=l720 lab=bitcnt_0_}
C {devices/lab_pin.sym} 149 2610 0 0 {name=l721 lab=bitcnt_2_}
C {devices/lab_pin.sym} 149 2650 0 0 {name=l722 lab=bitcnt_3_}
C {devices/lab_pin.sym} 309 2590 0 1 {name=l723 lab=_188_}
C {devices/lab_pin.sym} 629 2530 0 0 {name=l724 lab=bitcnt_3_}
C {devices/lab_pin.sym} 629 2570 0 0 {name=l725 lab=_080_}
C {devices/lab_pin.sym} 629 2610 0 0 {name=l726 lab=_081_}
C {devices/lab_pin.sym} 629 2650 0 0 {name=l727 lab=_088_}
C {devices/lab_pin.sym} 629 2690 0 0 {name=l728 lab=_156_}
C {devices/lab_pin.sym} 789 2610 0 1 {name=l729 lab=_181_}
C {devices/lab_pin.sym} 1109 2530 0 0 {name=l730 lab=rx_sr_1_}
C {devices/lab_pin.sym} 1109 2570 0 0 {name=l731 lab=net40}
C {devices/lab_pin.sym} 1109 2610 0 0 {name=l732 lab=_105_}
C {devices/lab_pin.sym} 1109 2650 0 0 {name=l733 lab=_101_}
C {devices/lab_pin.sym} 1269 2590 0 1 {name=l734 lab=_106_}
C {devices/lab_pin.sym} 1589 2530 0 0 {name=l735 lab=_088_}
C {devices/lab_pin.sym} 1589 2570 0 0 {name=l736 lab=_167_}
C {devices/lab_pin.sym} 1589 2610 0 0 {name=l737 lab=_169_}
C {devices/lab_pin.sym} 1589 2650 0 0 {name=l738 lab=_164_}
C {devices/lab_pin.sym} 1749 2590 0 1 {name=l739 lab=_170_}
C {devices/lab_pin.sym} 2069 2530 0 0 {name=l740 lab=net84}
C {devices/lab_pin.sym} 2069 2570 0 0 {name=l741 lab=_094_}
C {devices/lab_pin.sym} 2189 2550 0 1 {name=l742 lab=_007_}
C {devices/lab_pin.sym} 2549 2530 0 0 {name=l743 lab=net98}
C {devices/lab_pin.sym} 2549 2570 0 0 {name=l744 lab=_096_}
C {devices/lab_pin.sym} 2669 2550 0 1 {name=l745 lab=_004_}
C {devices/lab_pin.sym} 3029 2530 0 0 {name=l746 lab=rx_sr_0_}
C {devices/lab_pin.sym} 3029 2570 0 0 {name=l747 lab=net40}
C {devices/lab_pin.sym} 3149 2550 0 1 {name=l748 lab=_104_}
C {devices/lab_pin.sym} 3509 2530 0 0 {name=l749 lab=ptr_3_}
C {devices/lab_pin.sym} 3509 2570 0 0 {name=l750 lab=_108_}
C {devices/lab_pin.sym} 3629 2550 0 1 {name=l751 lab=_111_}
C {devices/lab_pin.sym} 3989 2530 0 0 {name=l752 lab=rx_sr_3_}
C {devices/lab_pin.sym} 3989 2570 0 0 {name=l753 lab=net40}
C {devices/lab_pin.sym} 4109 2550 0 1 {name=l754 lab=_114_}
C {devices/lab_pin.sym} 4469 2530 0 0 {name=l755 lab=rx_sr_4_}
C {devices/lab_pin.sym} 4469 2570 0 0 {name=l756 lab=net40}
C {devices/lab_pin.sym} 4589 2550 0 1 {name=l757 lab=_115_}
C {devices/lab_pin.sym} 4949 2530 0 0 {name=l758 lab=rx_sr_5_}
C {devices/lab_pin.sym} 4949 2570 0 0 {name=l759 lab=_102_}
C {devices/lab_pin.sym} 5069 2550 0 1 {name=l760 lab=_118_}
C {devices/lab_pin.sym} 5429 2530 0 0 {name=l761 lab=rd_buf_0_}
C {devices/lab_pin.sym} 5429 2570 0 0 {name=l762 lab=_097_}
C {devices/lab_pin.sym} 5549 2550 0 1 {name=l763 lab=_134_}
C {devices/lab_pin.sym} 5909 2530 0 0 {name=l764 lab=net5}
C {devices/lab_pin.sym} 5909 2570 0 0 {name=l765 lab=rx_sr_5_}
C {devices/lab_pin.sym} 6029 2550 0 1 {name=l766 lab=_141_}
C {devices/lab_pin.sym} 6389 2530 0 0 {name=l767 lab=net6}
C {devices/lab_pin.sym} 6389 2570 0 0 {name=l768 lab=rx_sr_6_}
C {devices/lab_pin.sym} 6509 2550 0 1 {name=l769 lab=_143_}
C {devices/lab_pin.sym} 6869 2530 0 0 {name=l770 lab=_080_}
C {devices/lab_pin.sym} 6869 2570 0 0 {name=l771 lab=_157_}
C {devices/lab_pin.sym} 6989 2550 0 1 {name=l772 lab=_158_}
C {devices/lab_pin.sym} 7349 2530 0 0 {name=l773 lab=net41}
C {devices/lab_pin.sym} 7349 2570 0 0 {name=l774 lab=_177_}
C {devices/lab_pin.sym} 7469 2550 0 1 {name=l775 lab=_178_}
C {devices/lab_pin.sym} 7829 2530 0 0 {name=l776 lab=_081_}
C {devices/lab_pin.sym} 7829 2570 0 0 {name=l777 lab=_188_}
C {devices/lab_pin.sym} 7949 2550 0 1 {name=l778 lab=_190_}
C {devices/lab_pin.sym} 8309 2530 0 0 {name=l779 lab=scl_p}
C {devices/lab_pin.sym} 8309 2570 0 0 {name=l780 lab=scl_f}
C {devices/lab_pin.sym} 8429 2550 0 1 {name=l781 lab=_081_}
C {devices/lab_pin.sym} 8789 2530 0 0 {name=l782 lab=scl_f}
C {devices/lab_pin.sym} 8789 2570 0 0 {name=l783 lab=scl_p}
C {devices/lab_pin.sym} 8909 2550 0 1 {name=l784 lab=_125_}
C {devices/lab_pin.sym} 9269 2530 0 0 {name=l785 lab=ptr_0_}
C {devices/lab_pin.sym} 9269 2570 0 0 {name=l786 lab=ptr_1_}
C {devices/lab_pin.sym} 9269 2610 0 0 {name=l787 lab=ptr_2_}
C {devices/lab_pin.sym} 9389 2570 0 1 {name=l788 lab=_108_}
C {devices/lab_pin.sym} 149 2790 0 0 {name=l789 lab=net41}
C {devices/lab_pin.sym} 149 2830 0 0 {name=l790 lab=_152_}
C {devices/lab_pin.sym} 149 2870 0 0 {name=l791 lab=_165_}
C {devices/lab_pin.sym} 269 2830 0 1 {name=l792 lab=_167_}
C {devices/lab_pin.sym} 629 2790 0 0 {name=l793 lab=_146_}
C {devices/lab_pin.sym} 629 2830 0 0 {name=l794 lab=_151_}
C {devices/lab_pin.sym} 629 2870 0 0 {name=l795 lab=_165_}
C {devices/lab_pin.sym} 749 2830 0 1 {name=l796 lab=_174_}
C {devices/lab_pin.sym} 1109 2790 0 0 {name=l797 lab=mode_2_}
C {devices/lab_pin.sym} 1109 2830 0 0 {name=l798 lab=mode_1_}
C {devices/lab_pin.sym} 1109 2870 0 0 {name=l799 lab=mode_0_}
C {devices/lab_pin.sym} 1229 2830 0 1 {name=l800 lab=_092_}
C {devices/lab_pin.sym} 1589 2790 0 0 {name=l801 lab=scl_cnt_2_}
C {devices/lab_pin.sym} 1589 2830 0 0 {name=l802 lab=scl_cnt_0_}
C {devices/lab_pin.sym} 1589 2870 0 0 {name=l803 lab=scl_cnt_1_}
C {devices/lab_pin.sym} 1709 2830 0 1 {name=l804 lab=_130_}
C {devices/lab_pin.sym} 2069 2790 0 0 {name=l805 lab=sda_cnt_2_}
C {devices/lab_pin.sym} 2069 2830 0 0 {name=l806 lab=sda_cnt_1_}
C {devices/lab_pin.sym} 2069 2870 0 0 {name=l807 lab=sda_cnt_0_}
C {devices/lab_pin.sym} 2189 2830 0 1 {name=l808 lab=_131_}
C {devices/lab_pin.sym} 2549 2790 0 0 {name=l809 lab=_147_}
C {devices/lab_pin.sym} 2549 2830 0 0 {name=l810 lab=_148_}
C {devices/lab_pin.sym} 2549 2870 0 0 {name=l811 lab=_149_}
C {devices/lab_pin.sym} 2549 2910 0 0 {name=l812 lab=_150_}
C {devices/lab_pin.sym} 2669 2850 0 1 {name=l813 lab=_151_}
C {devices/lab_pin.sym} 3029 2790 0 0 {name=l814 lab=net41}
C {devices/lab_pin.sym} 3029 2830 0 0 {name=l815 lab=_083_}
C {devices/lab_pin.sym} 3029 2870 0 0 {name=l816 lab=_085_}
C {devices/lab_pin.sym} 3029 2910 0 0 {name=l817 lab=_087_}
C {devices/lab_pin.sym} 3149 2850 0 1 {name=l818 lab=_169_}
C {devices/lab_pin.sym} 3509 2790 0 0 {name=l819 lab=sda_f}
C {devices/lab_pin.sym} 3509 2830 0 0 {name=l820 lab=net42}
C {devices/lab_pin.sym} 3509 2870 0 0 {name=l821 lab=_079_}
C {devices/lab_pin.sym} 3509 2910 0 0 {name=l822 lab=_081_}
C {devices/lab_pin.sym} 3629 2850 0 1 {name=l823 lab=_000_}
C {devices/lab_pin.sym} 3989 2790 0 0 {name=l824 lab=sda_p}
C {devices/lab_pin.sym} 3989 2830 0 0 {name=l825 lab=sda_f}
C {devices/lab_pin.sym} 3989 2870 0 0 {name=l826 lab=scl_f}
C {devices/lab_pin.sym} 3989 2910 0 0 {name=l827 lab=scl_p}
C {devices/lab_pin.sym} 4109 2850 0 1 {name=l828 lab=_084_}
C {devices/lab_pin.sym} 4469 2790 0 0 {name=l829 lab=sda_f}
C {devices/lab_pin.sym} 4469 2830 0 0 {name=l830 lab=sda_p}
C {devices/lab_pin.sym} 4469 2870 0 0 {name=l831 lab=scl_p}
C {devices/lab_pin.sym} 4469 2910 0 0 {name=l832 lab=scl_f}
C {devices/lab_pin.sym} 4589 2850 0 1 {name=l833 lab=_086_}
C {devices/lab_pin.sym} 4949 2790 0 0 {name=l834 lab=bitcnt_1_}
C {devices/lab_pin.sym} 4949 2830 0 0 {name=l835 lab=bitcnt_2_}
C {devices/lab_pin.sym} 4949 2870 0 0 {name=l836 lab=bitcnt_3_}
C {devices/lab_pin.sym} 4949 2910 0 0 {name=l837 lab=net43}
C {devices/lab_pin.sym} 5069 2850 0 1 {name=l838 lab=_097_}
C {devices/lab_pin.sym} 5429 2800 0 0 {name=l839 lab=bitcnt_1_}
C {devices/lab_pin.sym} 5509 2800 0 1 {name=l840 lab=_067_}
C {devices/lab_pin.sym} 5909 2800 0 0 {name=l841 lab=net43}
C {devices/lab_pin.sym} 5989 2800 0 1 {name=l842 lab=_068_}
C {devices/lab_pin.sym} 6389 2800 0 0 {name=l843 lab=bitcnt_2_}
C {devices/lab_pin.sym} 6469 2800 0 1 {name=l844 lab=_069_}
C {devices/lab_pin.sym} 6869 2800 0 0 {name=l845 lab=mode_2_}
C {devices/lab_pin.sym} 6949 2800 0 1 {name=l846 lab=_070_}
C {devices/lab_pin.sym} 7349 2800 0 0 {name=l847 lab=mode_0_}
C {devices/lab_pin.sym} 7429 2800 0 1 {name=l848 lab=_071_}
C {devices/lab_pin.sym} 7829 2800 0 0 {name=l849 lab=rx_sr_0_}
C {devices/lab_pin.sym} 7909 2800 0 1 {name=l850 lab=_072_}
C {devices/lab_pin.sym} 8309 2800 0 0 {name=l851 lab=net132}
C {devices/lab_pin.sym} 8389 2800 0 1 {name=l852 lab=_073_}
C {devices/lab_pin.sym} 8789 2800 0 0 {name=l853 lab=ptr_4_}
C {devices/lab_pin.sym} 8869 2800 0 1 {name=l854 lab=_074_}
C {devices/lab_pin.sym} 9269 2800 0 0 {name=l855 lab=ptr_5_}
C {devices/lab_pin.sym} 9349 2800 0 1 {name=l856 lab=_075_}
C {devices/lab_pin.sym} 149 3060 0 0 {name=l857 lab=ptr_6_}
C {devices/lab_pin.sym} 229 3060 0 1 {name=l858 lab=_076_}
C {devices/lab_pin.sym} 629 3060 0 0 {name=l859 lab=_097_}
C {devices/lab_pin.sym} 709 3060 0 1 {name=l860 lab=_098_}
C {devices/lab_pin.sym} 1109 3060 0 0 {name=l861 lab=_165_}
C {devices/lab_pin.sym} 1189 3060 0 1 {name=l862 lab=_166_}
C {devices/lab_pin.sym} 1589 3050 0 0 {name=l863 lab=net83}
C {devices/lab_pin.sym} 1589 3090 0 0 {name=l864 lab=net8}
C {devices/lab_pin.sym} 1589 3130 1 0 {name=l865 lab=rd_pend}
C {devices/lab_pin.sym} 1669 3070 0 1 {name=l866 lab=_008_}
C {devices/lab_pin.sym} 2069 3050 0 0 {name=l867 lab=net92}
C {devices/lab_pin.sym} 2069 3090 0 0 {name=l868 lab=net9}
C {devices/lab_pin.sym} 2069 3130 1 0 {name=l869 lab=rd_pend}
C {devices/lab_pin.sym} 2149 3070 0 1 {name=l870 lab=_009_}
C {devices/lab_pin.sym} 2549 3050 0 0 {name=l871 lab=net104}
C {devices/lab_pin.sym} 2549 3090 0 0 {name=l872 lab=net10}
C {devices/lab_pin.sym} 2549 3130 1 0 {name=l873 lab=rd_pend}
C {devices/lab_pin.sym} 2629 3070 0 1 {name=l874 lab=_010_}
C {devices/lab_pin.sym} 3029 3050 0 0 {name=l875 lab=net70}
C {devices/lab_pin.sym} 3029 3090 0 0 {name=l876 lab=net11}
C {devices/lab_pin.sym} 3029 3130 1 0 {name=l877 lab=rd_pend}
C {devices/lab_pin.sym} 3109 3070 0 1 {name=l878 lab=_011_}
C {devices/lab_pin.sym} 3509 3050 0 0 {name=l879 lab=net93}
C {devices/lab_pin.sym} 3509 3090 0 0 {name=l880 lab=net12}
C {devices/lab_pin.sym} 3509 3130 1 0 {name=l881 lab=rd_pend}
C {devices/lab_pin.sym} 3589 3070 0 1 {name=l882 lab=_012_}
C {devices/lab_pin.sym} 3989 3050 0 0 {name=l883 lab=net85}
C {devices/lab_pin.sym} 3989 3090 0 0 {name=l884 lab=net13}
C {devices/lab_pin.sym} 3989 3130 1 0 {name=l885 lab=rd_pend}
C {devices/lab_pin.sym} 4069 3070 0 1 {name=l886 lab=_013_}
C {devices/lab_pin.sym} 4469 3050 0 0 {name=l887 lab=net73}
C {devices/lab_pin.sym} 4469 3090 0 0 {name=l888 lab=net14}
C {devices/lab_pin.sym} 4469 3130 1 0 {name=l889 lab=rd_pend}
C {devices/lab_pin.sym} 4549 3070 0 1 {name=l890 lab=_014_}
C {devices/lab_pin.sym} 4949 3050 0 0 {name=l891 lab=net118}
C {devices/lab_pin.sym} 4949 3090 0 0 {name=l892 lab=net15}
C {devices/lab_pin.sym} 4949 3130 1 0 {name=l893 lab=rd_pend}
C {devices/lab_pin.sym} 5029 3070 0 1 {name=l894 lab=_015_}
C {devices/lab_pin.sym} 5429 3050 0 0 {name=l895 lab=_076_}
C {devices/lab_pin.sym} 5429 3090 0 0 {name=l896 lab=rx_sr_6_}
C {devices/lab_pin.sym} 5429 3130 1 0 {name=l897 lab=_102_}
C {devices/lab_pin.sym} 5509 3070 0 1 {name=l898 lab=_121_}
C {devices/lab_pin.sym} 5909 3050 0 0 {name=l899 lab=_121_}
C {devices/lab_pin.sym} 5909 3090 0 0 {name=l900 lab=net124}
C {devices/lab_pin.sym} 5909 3130 1 0 {name=l901 lab=_120_}
C {devices/lab_pin.sym} 5989 3070 0 1 {name=l902 lab=_022_}
C {devices/lab_pin.sym} 6389 3050 0 0 {name=l903 lab=scl_f}
C {devices/lab_pin.sym} 6389 3090 0 0 {name=l904 lab=scl_q_1_}
C {devices/lab_pin.sym} 6389 3130 1 0 {name=l905 lab=_130_}
C {devices/lab_pin.sym} 6469 3070 0 1 {name=l906 lab=_027_}
C {devices/lab_pin.sym} 6869 3050 0 0 {name=l907 lab=sda_f}
C {devices/lab_pin.sym} 6869 3090 0 0 {name=l908 lab=sda_q_1_}
C {devices/lab_pin.sym} 6869 3130 1 0 {name=l909 lab=_131_}
C {devices/lab_pin.sym} 6949 3070 0 1 {name=l910 lab=_028_}
C {devices/lab_pin.sym} 7349 3050 0 0 {name=l911 lab=_134_}
C {devices/lab_pin.sym} 7349 3090 0 0 {name=l912 lab=net101}
C {devices/lab_pin.sym} 7349 3130 1 0 {name=l913 lab=_133_}
C {devices/lab_pin.sym} 7429 3070 0 1 {name=l914 lab=_029_}
C {devices/lab_pin.sym} 7829 3050 0 0 {name=l915 lab=tx_sr_1_}
C {devices/lab_pin.sym} 7829 3090 0 0 {name=l916 lab=rd_buf_1_}
C {devices/lab_pin.sym} 7829 3130 1 0 {name=l917 lab=_097_}
C {devices/lab_pin.sym} 7909 3070 0 1 {name=l918 lab=_135_}
C {devices/lab_pin.sym} 8309 3050 0 0 {name=l919 lab=_135_}
C {devices/lab_pin.sym} 8309 3090 0 0 {name=l920 lab=net78}
C {devices/lab_pin.sym} 8309 3130 1 0 {name=l921 lab=_133_}
C {devices/lab_pin.sym} 8389 3070 0 1 {name=l922 lab=_030_}
C {devices/lab_pin.sym} 8789 3050 0 0 {name=l923 lab=net78}
C {devices/lab_pin.sym} 8789 3090 0 0 {name=l924 lab=rd_buf_2_}
C {devices/lab_pin.sym} 8789 3130 1 0 {name=l925 lab=_097_}
C {devices/lab_pin.sym} 8869 3070 0 1 {name=l926 lab=_136_}
C {devices/lab_pin.sym} 9269 3050 0 0 {name=l927 lab=_136_}
C {devices/lab_pin.sym} 9269 3090 0 0 {name=l928 lab=net96}
C {devices/lab_pin.sym} 9269 3130 1 0 {name=l929 lab=_133_}
C {devices/lab_pin.sym} 9349 3070 0 1 {name=l930 lab=_031_}
C {devices/lab_pin.sym} 149 3310 0 0 {name=l931 lab=tx_sr_3_}
C {devices/lab_pin.sym} 149 3350 0 0 {name=l932 lab=rd_buf_3_}
C {devices/lab_pin.sym} 149 3390 1 0 {name=l933 lab=_097_}
C {devices/lab_pin.sym} 229 3330 0 1 {name=l934 lab=_137_}
C {devices/lab_pin.sym} 629 3310 0 0 {name=l935 lab=_137_}
C {devices/lab_pin.sym} 629 3350 0 0 {name=l936 lab=net74}
C {devices/lab_pin.sym} 629 3390 1 0 {name=l937 lab=_133_}
C {devices/lab_pin.sym} 709 3330 0 1 {name=l938 lab=_032_}
C {devices/lab_pin.sym} 1109 3310 0 0 {name=l939 lab=tx_sr_4_}
C {devices/lab_pin.sym} 1109 3350 0 0 {name=l940 lab=rd_buf_4_}
C {devices/lab_pin.sym} 1109 3390 1 0 {name=l941 lab=_097_}
C {devices/lab_pin.sym} 1189 3330 0 1 {name=l942 lab=_138_}
C {devices/lab_pin.sym} 1589 3310 0 0 {name=l943 lab=_138_}
C {devices/lab_pin.sym} 1589 3350 0 0 {name=l944 lab=net107}
C {devices/lab_pin.sym} 1589 3390 1 0 {name=l945 lab=_133_}
C {devices/lab_pin.sym} 1669 3330 0 1 {name=l946 lab=_033_}
C {devices/lab_pin.sym} 2069 3310 0 0 {name=l947 lab=tx_sr_5_}
C {devices/lab_pin.sym} 2069 3350 0 0 {name=l948 lab=rd_buf_5_}
C {devices/lab_pin.sym} 2069 3390 1 0 {name=l949 lab=_097_}
C {devices/lab_pin.sym} 2149 3330 0 1 {name=l950 lab=_139_}
C {devices/lab_pin.sym} 2549 3310 0 0 {name=l951 lab=_139_}
C {devices/lab_pin.sym} 2549 3350 0 0 {name=l952 lab=net105}
C {devices/lab_pin.sym} 2549 3390 1 0 {name=l953 lab=_133_}
C {devices/lab_pin.sym} 2629 3330 0 1 {name=l954 lab=_034_}
C {devices/lab_pin.sym} 3029 3310 0 0 {name=l955 lab=net105}
C {devices/lab_pin.sym} 3029 3350 0 0 {name=l956 lab=rd_buf_6_}
C {devices/lab_pin.sym} 3029 3390 1 0 {name=l957 lab=_097_}
C {devices/lab_pin.sym} 3109 3330 0 1 {name=l958 lab=_140_}
C {devices/lab_pin.sym} 3509 3310 0 0 {name=l959 lab=_140_}
C {devices/lab_pin.sym} 3509 3350 0 0 {name=l960 lab=net121}
C {devices/lab_pin.sym} 3509 3390 1 0 {name=l961 lab=_133_}
C {devices/lab_pin.sym} 3589 3330 0 1 {name=l962 lab=_035_}
C {devices/lab_pin.sym} 3989 3310 0 0 {name=l963 lab=net119}
C {devices/lab_pin.sym} 3989 3350 0 0 {name=l964 lab=_163_}
C {devices/lab_pin.sym} 3989 3390 1 0 {name=l965 lab=_161_}
C {devices/lab_pin.sym} 4069 3330 0 1 {name=l966 lab=_036_}
C {devices/lab_pin.sym} 4469 3310 0 0 {name=l967 lab=_077_}
C {devices/lab_pin.sym} 4469 3350 0 0 {name=l968 lab=_092_}
C {devices/lab_pin.sym} 4469 3390 1 0 {name=l969 lab=net41}
C {devices/lab_pin.sym} 4549 3330 0 1 {name=l970 lab=_172_}
C {devices/lab_pin.sym} 4949 3310 0 0 {name=l971 lab=net102}
C {devices/lab_pin.sym} 4949 3350 0 0 {name=l972 lab=ptr_0_}
C {devices/lab_pin.sym} 4949 3390 1 0 {name=l973 lab=_173_}
C {devices/lab_pin.sym} 5029 3330 0 1 {name=l974 lab=_037_}
C {devices/lab_pin.sym} 5429 3310 0 0 {name=l975 lab=net113}
C {devices/lab_pin.sym} 5429 3350 0 0 {name=l976 lab=ptr_1_}
C {devices/lab_pin.sym} 5429 3390 1 0 {name=l977 lab=_173_}
C {devices/lab_pin.sym} 5509 3330 0 1 {name=l978 lab=_038_}
C {devices/lab_pin.sym} 5909 3310 0 0 {name=l979 lab=net71}
C {devices/lab_pin.sym} 5909 3350 0 0 {name=l980 lab=ptr_2_}
C {devices/lab_pin.sym} 5909 3390 1 0 {name=l981 lab=_173_}
C {devices/lab_pin.sym} 5989 3330 0 1 {name=l982 lab=_039_}
C {devices/lab_pin.sym} 6389 3310 0 0 {name=l983 lab=net79}
C {devices/lab_pin.sym} 6389 3350 0 0 {name=l984 lab=ptr_3_}
C {devices/lab_pin.sym} 6389 3390 1 0 {name=l985 lab=_173_}
C {devices/lab_pin.sym} 6469 3330 0 1 {name=l986 lab=_040_}
C {devices/lab_pin.sym} 6869 3310 0 0 {name=l987 lab=net88}
C {devices/lab_pin.sym} 6869 3350 0 0 {name=l988 lab=ptr_4_}
C {devices/lab_pin.sym} 6869 3390 1 0 {name=l989 lab=_173_}
C {devices/lab_pin.sym} 6949 3330 0 1 {name=l990 lab=_041_}
C {devices/lab_pin.sym} 7349 3310 0 0 {name=l991 lab=net94}
C {devices/lab_pin.sym} 7349 3350 0 0 {name=l992 lab=ptr_5_}
C {devices/lab_pin.sym} 7349 3390 1 0 {name=l993 lab=_173_}
C {devices/lab_pin.sym} 7429 3330 0 1 {name=l994 lab=_042_}
C {devices/lab_pin.sym} 7829 3310 0 0 {name=l995 lab=net90}
C {devices/lab_pin.sym} 7829 3350 0 0 {name=l996 lab=ptr_6_}
C {devices/lab_pin.sym} 7829 3390 1 0 {name=l997 lab=_173_}
C {devices/lab_pin.sym} 7909 3330 0 1 {name=l998 lab=_043_}
C {devices/lab_pin.sym} 8309 3310 0 0 {name=l999 lab=net111}
C {devices/lab_pin.sym} 8309 3350 0 0 {name=l1000 lab=rx_sr_0_}
C {devices/lab_pin.sym} 8309 3390 1 0 {name=l1001 lab=net39}
C {devices/lab_pin.sym} 8389 3330 0 1 {name=l1002 lab=_044_}
C {devices/lab_pin.sym} 8789 3310 0 0 {name=l1003 lab=net81}
C {devices/lab_pin.sym} 8789 3350 0 0 {name=l1004 lab=rx_sr_1_}
C {devices/lab_pin.sym} 8789 3390 1 0 {name=l1005 lab=net39}
C {devices/lab_pin.sym} 8869 3330 0 1 {name=l1006 lab=_045_}
C {devices/lab_pin.sym} 9269 3310 0 0 {name=l1007 lab=net115}
C {devices/lab_pin.sym} 9269 3350 0 0 {name=l1008 lab=rx_sr_2_}
C {devices/lab_pin.sym} 9269 3390 1 0 {name=l1009 lab=_001_}
C {devices/lab_pin.sym} 9349 3330 0 1 {name=l1010 lab=_046_}
C {devices/lab_pin.sym} 149 3570 0 0 {name=l1011 lab=net76}
C {devices/lab_pin.sym} 149 3610 0 0 {name=l1012 lab=rx_sr_3_}
C {devices/lab_pin.sym} 149 3650 1 0 {name=l1013 lab=net39}
C {devices/lab_pin.sym} 229 3590 0 1 {name=l1014 lab=_047_}
C {devices/lab_pin.sym} 629 3570 0 0 {name=l1015 lab=net68}
C {devices/lab_pin.sym} 629 3610 0 0 {name=l1016 lab=rx_sr_4_}
C {devices/lab_pin.sym} 629 3650 1 0 {name=l1017 lab=net39}
C {devices/lab_pin.sym} 709 3590 0 1 {name=l1018 lab=_048_}
C {devices/lab_pin.sym} 1109 3570 0 0 {name=l1019 lab=net109}
C {devices/lab_pin.sym} 1109 3610 0 0 {name=l1020 lab=rx_sr_5_}
C {devices/lab_pin.sym} 1109 3650 1 0 {name=l1021 lab=_001_}
C {devices/lab_pin.sym} 1189 3590 0 1 {name=l1022 lab=_049_}
C {devices/lab_pin.sym} 1589 3570 0 0 {name=l1023 lab=net99}
C {devices/lab_pin.sym} 1589 3610 0 0 {name=l1024 lab=rx_sr_6_}
C {devices/lab_pin.sym} 1589 3650 1 0 {name=l1025 lab=net39}
C {devices/lab_pin.sym} 1669 3590 0 1 {name=l1026 lab=_050_}
C {devices/lab_pin.sym} 2069 3570 0 0 {name=l1027 lab=net86}
C {devices/lab_pin.sym} 2069 3610 0 0 {name=l1028 lab=rx_sr_7_}
C {devices/lab_pin.sym} 2069 3650 1 0 {name=l1029 lab=_001_}
C {devices/lab_pin.sym} 2149 3590 0 1 {name=l1030 lab=_051_}
C {devices/lab_pin.sym} 2549 3570 0 0 {name=l1031 lab=_184_}
C {devices/lab_pin.sym} 2549 3610 0 0 {name=l1032 lab=net43}
C {devices/lab_pin.sym} 2549 3650 1 0 {name=l1033 lab=_183_}
C {devices/lab_pin.sym} 2629 3590 0 1 {name=l1034 lab=_055_}
C {devices/lab_pin.sym} 3029 3570 0 0 {name=l1035 lab=_186_}
C {devices/lab_pin.sym} 3029 3610 0 0 {name=l1036 lab=bitcnt_1_}
C {devices/lab_pin.sym} 3029 3650 1 0 {name=l1037 lab=_183_}
C {devices/lab_pin.sym} 3109 3590 0 1 {name=l1038 lab=_056_}
C {devices/lab_pin.sym} 3509 3570 0 0 {name=l1039 lab=_190_}
C {devices/lab_pin.sym} 3509 3610 0 0 {name=l1040 lab=bitcnt_3_}
C {devices/lab_pin.sym} 3509 3650 1 0 {name=l1041 lab=_183_}
C {devices/lab_pin.sym} 3589 3590 0 1 {name=l1042 lab=_058_}
C {devices/lab_pin.sym} 3989 3570 0 0 {name=l1043 lab=sda_f}
C {devices/lab_pin.sym} 3989 3610 0 0 {name=l1044 lab=net125}
C {devices/lab_pin.sym} 3989 3650 1 0 {name=l1045 lab=_191_}
C {devices/lab_pin.sym} 4069 3590 0 1 {name=l1046 lab=_059_}
C {devices/lab_pin.sym} 4469 3570 0 0 {name=l1047 lab=net125}
C {devices/lab_pin.sym} 4469 3610 0 0 {name=l1048 lab=rx_sr_1_}
C {devices/lab_pin.sym} 4469 3650 1 0 {name=l1049 lab=_191_}
C {devices/lab_pin.sym} 4549 3590 0 1 {name=l1050 lab=_060_}
C {devices/lab_pin.sym} 4949 3570 0 0 {name=l1051 lab=net136}
C {devices/lab_pin.sym} 4949 3610 0 0 {name=l1052 lab=rx_sr_2_}
C {devices/lab_pin.sym} 4949 3650 1 0 {name=l1053 lab=_191_}
C {devices/lab_pin.sym} 5029 3590 0 1 {name=l1054 lab=_061_}
C {devices/lab_pin.sym} 5429 3570 0 0 {name=l1055 lab=rx_sr_2_}
C {devices/lab_pin.sym} 5429 3610 0 0 {name=l1056 lab=rx_sr_3_}
C {devices/lab_pin.sym} 5429 3650 1 0 {name=l1057 lab=_191_}
C {devices/lab_pin.sym} 5509 3590 0 1 {name=l1058 lab=_062_}
C {devices/lab_pin.sym} 5909 3570 0 0 {name=l1059 lab=rx_sr_3_}
C {devices/lab_pin.sym} 5909 3610 0 0 {name=l1060 lab=rx_sr_4_}
C {devices/lab_pin.sym} 5909 3650 1 0 {name=l1061 lab=_191_}
C {devices/lab_pin.sym} 5989 3590 0 1 {name=l1062 lab=_063_}
C {devices/lab_pin.sym} 6389 3570 0 0 {name=l1063 lab=net133}
C {devices/lab_pin.sym} 6389 3610 0 0 {name=l1064 lab=rx_sr_5_}
C {devices/lab_pin.sym} 6389 3650 1 0 {name=l1065 lab=_191_}
C {devices/lab_pin.sym} 6469 3590 0 1 {name=l1066 lab=_064_}
C {devices/lab_pin.sym} 6869 3570 0 0 {name=l1067 lab=net135}
C {devices/lab_pin.sym} 6869 3610 0 0 {name=l1068 lab=net130}
C {devices/lab_pin.sym} 6869 3650 1 0 {name=l1069 lab=_191_}
C {devices/lab_pin.sym} 6949 3590 0 1 {name=l1070 lab=_065_}
C {devices/lab_pin.sym} 7349 3570 0 0 {name=l1071 lab=net130}
C {devices/lab_pin.sym} 7349 3610 0 0 {name=l1072 lab=rx_sr_7_}
C {devices/lab_pin.sym} 7349 3650 1 0 {name=l1073 lab=_191_}
C {devices/lab_pin.sym} 7429 3590 0 1 {name=l1074 lab=_066_}
C {devices/lab_pin.sym} 7829 3570 0 0 {name=l1075 lab=_085_}
C {devices/lab_pin.sym} 7829 3610 0 0 {name=l1076 lab=_087_}
C {devices/lab_pin.sym} 7949 3590 0 1 {name=l1077 lab=_089_}
C {devices/lab_pin.sym} 8309 3570 0 0 {name=l1078 lab=net42}
C {devices/lab_pin.sym} 8309 3610 0 0 {name=l1079 lab=_097_}
C {devices/lab_pin.sym} 8429 3590 0 1 {name=l1080 lab=_099_}
C {devices/lab_pin.sym} 8789 3570 0 0 {name=l1081 lab=rx_sr_2_}
C {devices/lab_pin.sym} 8789 3610 0 0 {name=l1082 lab=net40}
C {devices/lab_pin.sym} 8909 3590 0 1 {name=l1083 lab=_110_}
C {devices/lab_pin.sym} 9269 3570 0 0 {name=l1084 lab=net38}
C {devices/lab_pin.sym} 9269 3610 0 0 {name=l1085 lab=_112_}
C {devices/lab_pin.sym} 9389 3590 0 1 {name=l1086 lab=_113_}
C {devices/lab_pin.sym} 149 3830 0 0 {name=l1087 lab=net38}
C {devices/lab_pin.sym} 149 3870 0 0 {name=l1088 lab=_116_}
C {devices/lab_pin.sym} 269 3850 0 1 {name=l1089 lab=_117_}
C {devices/lab_pin.sym} 629 3830 0 0 {name=l1090 lab=net65}
C {devices/lab_pin.sym} 629 3870 0 0 {name=l1091 lab=hold_cnt_1_}
C {devices/lab_pin.sym} 749 3850 0 1 {name=l1092 lab=_127_}
C {devices/lab_pin.sym} 1109 3830 0 0 {name=l1093 lab=net126}
C {devices/lab_pin.sym} 1109 3870 0 0 {name=l1094 lab=_122_}
C {devices/lab_pin.sym} 1229 3850 0 1 {name=l1095 lab=_128_}
C {devices/lab_pin.sym} 1589 3830 0 0 {name=l1096 lab=_078_}
C {devices/lab_pin.sym} 1589 3870 0 0 {name=l1097 lab=_157_}
C {devices/lab_pin.sym} 1709 3850 0 1 {name=l1098 lab=_159_}
C {devices/lab_pin.sym} 2069 3830 0 0 {name=l1099 lab=net41}
C {devices/lab_pin.sym} 2069 3870 0 0 {name=l1100 lab=_083_}
C {devices/lab_pin.sym} 2189 3850 0 1 {name=l1101 lab=_168_}
C {devices/lab_pin.sym} 2549 3830 0 0 {name=l1102 lab=scl_p}
C {devices/lab_pin.sym} 2549 3870 0 0 {name=l1103 lab=scl_f}
C {devices/lab_pin.sym} 2669 3850 0 1 {name=l1104 lab=_082_}
C {devices/lab_pin.sym} 3029 3830 0 0 {name=l1105 lab=sda_p}
C {devices/lab_pin.sym} 3029 3870 0 0 {name=l1106 lab=sda_f}
C {devices/lab_pin.sym} 3029 3910 0 0 {name=l1107 lab=scl_f}
C {devices/lab_pin.sym} 3029 3950 0 0 {name=l1108 lab=scl_p}
C {devices/lab_pin.sym} 3149 3890 0 1 {name=l1109 lab=_085_}
C {devices/lab_pin.sym} 3509 3830 0 0 {name=l1110 lab=sda_f}
C {devices/lab_pin.sym} 3509 3870 0 0 {name=l1111 lab=sda_p}
C {devices/lab_pin.sym} 3509 3910 0 0 {name=l1112 lab=scl_p}
C {devices/lab_pin.sym} 3509 3950 0 0 {name=l1113 lab=scl_f}
C {devices/lab_pin.sym} 3629 3890 0 1 {name=l1114 lab=_087_}
C {devices/lab_pin.sym} 3989 3830 0 0 {name=l1115 lab=net43}
C {devices/lab_pin.sym} 3989 3870 0 0 {name=l1116 lab=_078_}
C {devices/lab_pin.sym} 4109 3850 0 1 {name=l1117 lab=_079_}
C {devices/lab_pin.sym} 4469 3830 0 0 {name=l1118 lab=_084_}
C {devices/lab_pin.sym} 4469 3870 0 0 {name=l1119 lab=_086_}
C {devices/lab_pin.sym} 4589 3850 0 1 {name=l1120 lab=_088_}
C {devices/lab_pin.sym} 4949 3830 0 0 {name=l1121 lab=net67}
C {devices/lab_pin.sym} 4949 3870 0 0 {name=l1122 lab=_093_}
C {devices/lab_pin.sym} 5069 3850 0 1 {name=l1123 lab=_005_}
C {devices/lab_pin.sym} 5429 3830 0 0 {name=l1124 lab=net66}
C {devices/lab_pin.sym} 5429 3870 0 0 {name=l1125 lab=_095_}
C {devices/lab_pin.sym} 5549 3850 0 1 {name=l1126 lab=_002_}
C {devices/lab_pin.sym} 5909 3830 0 0 {name=l1127 lab=_080_}
C {devices/lab_pin.sym} 5909 3870 0 0 {name=l1128 lab=_092_}
C {devices/lab_pin.sym} 6029 3850 0 1 {name=l1129 lab=_102_}
C {devices/lab_pin.sym} 6389 3830 0 0 {name=l1130 lab=hold_cnt_3_}
C {devices/lab_pin.sym} 6389 3870 0 0 {name=l1131 lab=_123_}
C {devices/lab_pin.sym} 6509 3850 0 1 {name=l1132 lab=_124_}
C {devices/lab_pin.sym} 6869 3830 0 0 {name=l1133 lab=net65}
C {devices/lab_pin.sym} 6869 3870 0 0 {name=l1134 lab=_126_}
C {devices/lab_pin.sym} 6989 3850 0 1 {name=l1135 lab=_023_}
C {devices/lab_pin.sym} 7349 3830 0 0 {name=l1136 lab=_089_}
C {devices/lab_pin.sym} 7349 3870 0 0 {name=l1137 lab=_129_}
C {devices/lab_pin.sym} 7469 3850 0 1 {name=l1138 lab=_026_}
C {devices/lab_pin.sym} 7829 3830 0 0 {name=l1139 lab=net5}
C {devices/lab_pin.sym} 7829 3870 0 0 {name=l1140 lab=rx_sr_5_}
C {devices/lab_pin.sym} 7949 3850 0 1 {name=l1141 lab=_142_}
C {devices/lab_pin.sym} 8309 3830 0 0 {name=l1142 lab=net6}
C {devices/lab_pin.sym} 8309 3870 0 0 {name=l1143 lab=rx_sr_6_}
C {devices/lab_pin.sym} 8429 3850 0 1 {name=l1144 lab=_144_}
C {devices/lab_pin.sym} 8789 3830 0 0 {name=l1145 lab=mode_1_}
C {devices/lab_pin.sym} 8789 3870 0 0 {name=l1146 lab=_155_}
C {devices/lab_pin.sym} 8909 3850 0 1 {name=l1147 lab=_156_}
C {devices/lab_pin.sym} 9269 3830 0 0 {name=l1148 lab=scl_p}
C {devices/lab_pin.sym} 9269 3870 0 0 {name=l1149 lab=net43}
C {devices/lab_pin.sym} 9389 3850 0 1 {name=l1150 lab=_184_}
C {devices/lab_pin.sym} 149 4090 0 0 {name=l1151 lab=net41}
C {devices/lab_pin.sym} 149 4130 0 0 {name=l1152 lab=_188_}
C {devices/lab_pin.sym} 269 4110 0 1 {name=l1153 lab=_189_}
C {devices/lab_pin.sym} 629 4090 0 0 {name=l1154 lab=_089_}
C {devices/lab_pin.sym} 629 4130 0 0 {name=l1155 lab=_158_}
C {devices/lab_pin.sym} 629 4170 0 0 {name=l1156 lab=_170_}
C {devices/lab_pin.sym} 749 4130 0 1 {name=l1157 lab=_179_}
C {devices/lab_pin.sym} 1109 4090 0 0 {name=l1158 lab=_071_}
C {devices/lab_pin.sym} 1109 4130 0 0 {name=l1159 lab=_090_}
C {devices/lab_pin.sym} 1109 4170 0 0 {name=l1160 lab=_091_}
C {devices/lab_pin.sym} 1229 4130 0 1 {name=l1161 lab=_001_}
C {devices/lab_pin.sym} 1589 4090 0 0 {name=l1162 lab=mode_1_}
C {devices/lab_pin.sym} 1589 4130 0 0 {name=l1163 lab=mode_0_}
C {devices/lab_pin.sym} 1589 4170 0 0 {name=l1164 lab=mode_2_}
C {devices/lab_pin.sym} 1709 4130 0 1 {name=l1165 lab=_077_}
C {devices/lab_pin.sym} 2069 4090 0 0 {name=l1166 lab=_074_}
C {devices/lab_pin.sym} 2069 4130 0 0 {name=l1167 lab=_113_}
C {devices/lab_pin.sym} 2069 4170 0 0 {name=l1168 lab=_115_}
C {devices/lab_pin.sym} 2069 4210 0 0 {name=l1169 lab=_117_}
C {devices/lab_pin.sym} 2229 4150 0 1 {name=l1170 lab=_020_}
C {devices/lab_pin.sym} 2549 4090 0 0 {name=l1171 lab=_075_}
C {devices/lab_pin.sym} 2549 4130 0 0 {name=l1172 lab=_117_}
C {devices/lab_pin.sym} 2549 4170 0 0 {name=l1173 lab=_118_}
C {devices/lab_pin.sym} 2549 4210 0 0 {name=l1174 lab=_120_}
C {devices/lab_pin.sym} 2709 4150 0 1 {name=l1175 lab=_021_}
C {devices/lab_pin.sym} 3029 4090 0 0 {name=l1176 lab=_083_}
C {devices/lab_pin.sym} 3029 4130 0 0 {name=l1177 lab=_157_}
C {devices/lab_pin.sym} 3029 4170 0 0 {name=l1178 lab=_156_}
C {devices/lab_pin.sym} 3029 4210 0 0 {name=l1179 lab=net41}
C {devices/lab_pin.sym} 3189 4150 0 1 {name=l1180 lab=_160_}
C {devices/lab_pin.sym} 3509 4090 0 0 {name=l1181 lab=_071_}
C {devices/lab_pin.sym} 3509 4130 0 0 {name=l1182 lab=_171_}
C {devices/lab_pin.sym} 3509 4170 0 0 {name=l1183 lab=_175_}
C {devices/lab_pin.sym} 3509 4210 0 0 {name=l1184 lab=_176_}
C {devices/lab_pin.sym} 3669 4150 0 1 {name=l1185 lab=_052_}
C {devices/lab_pin.sym} 3989 4090 0 0 {name=l1186 lab=_069_}
C {devices/lab_pin.sym} 3989 4130 0 0 {name=l1187 lab=_187_}
C {devices/lab_pin.sym} 3989 4170 0 0 {name=l1188 lab=_189_}
C {devices/lab_pin.sym} 3989 4210 0 0 {name=l1189 lab=_183_}
C {devices/lab_pin.sym} 4149 4150 0 1 {name=l1190 lab=_057_}
C {devices/lab_pin.sym} 4469 4090 0 0 {name=l1191 lab=net67}
C {devices/lab_pin.sym} 4469 4130 0 0 {name=l1192 lab=net120}
C {devices/lab_pin.sym} 4469 4170 0 0 {name=l1193 lab=_094_}
C {devices/lab_pin.sym} 4629 4130 0 1 {name=l1194 lab=_006_}
C {devices/lab_pin.sym} 4949 4090 0 0 {name=l1195 lab=net122}
C {devices/lab_pin.sym} 4949 4130 0 0 {name=l1196 lab=net66}
C {devices/lab_pin.sym} 4949 4170 0 0 {name=l1197 lab=_096_}
C {devices/lab_pin.sym} 5109 4130 0 1 {name=l1198 lab=_003_}
C {devices/lab_pin.sym} 5429 4090 0 0 {name=l1199 lab=net40}
C {devices/lab_pin.sym} 5429 4130 0 0 {name=l1200 lab=_108_}
C {devices/lab_pin.sym} 5429 4170 0 0 {name=l1201 lab=net38}
C {devices/lab_pin.sym} 5589 4130 0 1 {name=l1202 lab=_109_}
C {devices/lab_pin.sym} 5909 4090 0 0 {name=l1203 lab=ptr_0_}
C {devices/lab_pin.sym} 5909 4130 0 0 {name=l1204 lab=net40}
C {devices/lab_pin.sym} 5909 4170 0 0 {name=l1205 lab=net38}
C {devices/lab_pin.sym} 6069 4130 0 1 {name=l1206 lab=_103_}
C {devices/lab_pin.sym} 6389 4090 0 0 {name=l1207 lab=_101_}
C {devices/lab_pin.sym} 6389 4130 0 0 {name=l1208 lab=_105_}
C {devices/lab_pin.sym} 6389 4170 0 0 {name=l1209 lab=ptr_2_}
C {devices/lab_pin.sym} 6549 4130 0 1 {name=l1210 lab=_107_}
C {devices/lab_pin.sym} 6869 4090 0 0 {name=l1211 lab=net127}
C {devices/lab_pin.sym} 6869 4130 0 0 {name=l1212 lab=net38}
C {devices/lab_pin.sym} 6869 4170 0 0 {name=l1213 lab=_103_}
C {devices/lab_pin.sym} 6869 4210 0 0 {name=l1214 lab=_104_}
C {devices/lab_pin.sym} 7029 4150 0 1 {name=l1215 lab=_016_}
C {devices/lab_pin.sym} 7349 4090 0 0 {name=l1216 lab=net117}
C {devices/lab_pin.sym} 7349 4130 0 0 {name=l1217 lab=_109_}
C {devices/lab_pin.sym} 7349 4170 0 0 {name=l1218 lab=_113_}
C {devices/lab_pin.sym} 7349 4210 0 0 {name=l1219 lab=_114_}
C {devices/lab_pin.sym} 7509 4150 0 1 {name=l1220 lab=_019_}
C {devices/lab_pin.sym} 7829 4090 0 0 {name=l1221 lab=bitcnt_1_}
C {devices/lab_pin.sym} 7829 4130 0 0 {name=l1222 lab=net43}
C {devices/lab_pin.sym} 7829 4170 0 0 {name=l1223 lab=bitcnt_2_}
C {devices/lab_pin.sym} 7829 4210 0 0 {name=l1224 lab=bitcnt_3_}
C {devices/lab_pin.sym} 7829 4250 0 0 {name=l1225 lab=net42}
C {devices/lab_pin.sym} 7989 4170 0 1 {name=l1226 lab=_132_}
C {devices/lab_pin.sym} 8309 4090 0 0 {name=l1227 lab=mode_1_}
C {devices/lab_pin.sym} 8309 4130 0 0 {name=l1228 lab=_155_}
C {devices/lab_pin.sym} 8309 4170 0 0 {name=l1229 lab=_087_}
C {devices/lab_pin.sym} 8309 4210 0 0 {name=l1230 lab=_085_}
C {devices/lab_pin.sym} 8469 4150 0 1 {name=l1231 lab=_157_}
C {devices/lab_pin.sym} 8789 4090 0 0 {name=l1232 lab=_132_}
C {devices/lab_pin.sym} 8789 4130 0 0 {name=l1233 lab=_159_}
C {devices/lab_pin.sym} 8789 4170 0 0 {name=l1234 lab=_160_}
C {devices/lab_pin.sym} 8789 4210 0 0 {name=l1235 lab=_154_}
C {devices/lab_pin.sym} 8949 4150 0 1 {name=l1236 lab=_161_}
C {devices/lab_pin.sym} 9269 4090 0 0 {name=l1237 lab=_070_}
C {devices/lab_pin.sym} 9269 4130 0 0 {name=l1238 lab=_080_}
C {devices/lab_pin.sym} 9269 4170 0 0 {name=l1239 lab=_157_}
C {devices/lab_pin.sym} 9269 4210 0 0 {name=l1240 lab=_162_}
C {devices/lab_pin.sym} 9429 4150 0 1 {name=l1241 lab=_163_}
C {devices/lab_pin.sym} 149 4350 0 0 {name=l1242 lab=bitcnt_1_}
C {devices/lab_pin.sym} 149 4390 0 0 {name=l1243 lab=net43}
C {devices/lab_pin.sym} 149 4430 0 0 {name=l1244 lab=_081_}
C {devices/lab_pin.sym} 149 4470 0 0 {name=l1245 lab=_185_}
C {devices/lab_pin.sym} 309 4410 0 1 {name=l1246 lab=_186_}
C {devices/lab_pin.sym} 629 4350 0 0 {name=l1247 lab=_141_}
C {devices/lab_pin.sym} 629 4390 0 0 {name=l1248 lab=_142_}
C {devices/lab_pin.sym} 629 4430 0 0 {name=l1249 lab=_143_}
C {devices/lab_pin.sym} 629 4470 0 0 {name=l1250 lab=_144_}
C {devices/lab_pin.sym} 629 4510 0 0 {name=l1251 lab=_145_}
C {devices/lab_pin.sym} 789 4430 0 1 {name=l1252 lab=_146_}
C {devices/lab_pin.sym} 1109 4350 0 0 {name=l1253 lab=tx_sr_7_}
C {devices/lab_pin.sym} 1109 4390 0 0 {name=l1254 lab=_097_}
C {devices/lab_pin.sym} 1109 4430 0 0 {name=l1255 lab=_099_}
C {devices/lab_pin.sym} 1109 4470 0 0 {name=l1256 lab=rd_buf_7_}
C {devices/lab_pin.sym} 1109 4510 0 0 {name=l1257 lab=_080_}
C {devices/lab_pin.sym} 1269 4430 0 1 {name=l1258 lab=_162_}
C {devices/lab_pin.sym} 1589 4350 0 0 {name=l1259 lab=_158_}
C {devices/lab_pin.sym} 1589 4390 0 0 {name=l1260 lab=_170_}
C {devices/lab_pin.sym} 1589 4430 0 0 {name=l1261 lab=_172_}
C {devices/lab_pin.sym} 1589 4470 0 0 {name=l1262 lab=_168_}
C {devices/lab_pin.sym} 1589 4510 0 0 {name=l1263 lab=_079_}
C {devices/lab_pin.sym} 1749 4430 0 1 {name=l1264 lab=_173_}
C {devices/lab_pin.sym} 2069 4350 0 0 {name=l1265 lab=ptr_4_}
C {devices/lab_pin.sym} 2069 4390 0 0 {name=l1266 lab=_102_}
C {devices/lab_pin.sym} 2069 4430 0 0 {name=l1267 lab=_112_}
C {devices/lab_pin.sym} 2069 4470 0 0 {name=l1268 lab=_119_}
C {devices/lab_pin.sym} 2069 4510 0 0 {name=l1269 lab=_100_}
C {devices/lab_pin.sym} 2229 4430 0 1 {name=l1270 lab=_120_}
C {devices/lab_pin.sym} 2549 4350 0 0 {name=l1271 lab=net40}
C {devices/lab_pin.sym} 2549 4390 0 0 {name=l1272 lab=_111_}
C {devices/lab_pin.sym} 2669 4370 0 1 {name=l1273 lab=_112_}
C {devices/lab_pin.sym} 3029 4350 0 0 {name=l1274 lab=ptr_5_}
C {devices/lab_pin.sym} 3029 4390 0 0 {name=l1275 lab=_102_}
C {devices/lab_pin.sym} 3149 4370 0 1 {name=l1276 lab=_119_}
C {devices/lab_pin.sym} 3509 4350 0 0 {name=l1277 lab=net128}
C {devices/lab_pin.sym} 3509 4390 0 0 {name=l1278 lab=hold_cnt_1_}
C {devices/lab_pin.sym} 3629 4370 0 1 {name=l1279 lab=_122_}
C {devices/lab_pin.sym} 3989 4350 0 0 {name=l1280 lab=hold_cnt_2_}
C {devices/lab_pin.sym} 3989 4390 0 0 {name=l1281 lab=_122_}
C {devices/lab_pin.sym} 4109 4370 0 1 {name=l1282 lab=_123_}
C {devices/lab_pin.sym} 4469 4350 0 0 {name=l1283 lab=_158_}
C {devices/lab_pin.sym} 4469 4390 0 0 {name=l1284 lab=_170_}
C {devices/lab_pin.sym} 4589 4370 0 1 {name=l1285 lab=_171_}
C {devices/lab_pin.sym} 4949 4350 0 0 {name=l1286 lab=_181_}
C {devices/lab_pin.sym} 4949 4390 0 0 {name=l1287 lab=_182_}
C {devices/lab_pin.sym} 5069 4370 0 1 {name=l1288 lab=_183_}
C {devices/lab_pin.sym} 5429 4350 0 0 {name=l1289 lab=_089_}
C {devices/lab_pin.sym} 5429 4390 0 0 {name=l1290 lab=_124_}
C {devices/lab_pin.sym} 5429 4430 0 0 {name=l1291 lab=_125_}
C {devices/lab_pin.sym} 5549 4390 0 1 {name=l1292 lab=_126_}
C {devices/lab_pin.sym} 5909 4350 0 0 {name=l1293 lab=_086_}
C {devices/lab_pin.sym} 5909 4390 0 0 {name=l1294 lab=_158_}
C {devices/lab_pin.sym} 5909 4430 0 0 {name=l1295 lab=_170_}
C {devices/lab_pin.sym} 6029 4390 0 1 {name=l1296 lab=_176_}
C {devices/lab_pin.sym} 6389 4350 0 0 {name=l1297 lab=_089_}
C {devices/lab_pin.sym} 6389 4390 0 0 {name=l1298 lab=_158_}
C {devices/lab_pin.sym} 6389 4430 0 0 {name=l1299 lab=_170_}
C {devices/lab_pin.sym} 6509 4390 0 1 {name=l1300 lab=_180_}
C {devices/lab_pin.sym} 6869 4350 0 0 {name=l1301 lab=bitcnt_3_}
C {devices/lab_pin.sym} 6869 4390 0 0 {name=l1302 lab=_082_}
C {devices/lab_pin.sym} 6869 4430 0 0 {name=l1303 lab=_156_}
C {devices/lab_pin.sym} 6989 4390 0 1 {name=l1304 lab=_191_}
C {devices/lab_pin.sym} 7349 4350 0 0 {name=l1305 lab=bitcnt_1_}
C {devices/lab_pin.sym} 7349 4390 0 0 {name=l1306 lab=bitcnt_2_}
C {devices/lab_pin.sym} 7349 4430 0 0 {name=l1307 lab=bitcnt_3_}
C {devices/lab_pin.sym} 7469 4390 0 1 {name=l1308 lab=_078_}
C {devices/lab_pin.sym} 7829 4350 0 0 {name=l1309 lab=_080_}
C {devices/lab_pin.sym} 7829 4390 0 0 {name=l1310 lab=mode_2_}
C {devices/lab_pin.sym} 7829 4430 0 0 {name=l1311 lab=mode_1_}
C {devices/lab_pin.sym} 7949 4390 0 1 {name=l1312 lab=_091_}
C {devices/lab_pin.sym} 8309 4350 0 0 {name=l1313 lab=_079_}
C {devices/lab_pin.sym} 8309 4390 0 0 {name=l1314 lab=_090_}
C {devices/lab_pin.sym} 8309 4430 0 0 {name=l1315 lab=_132_}
C {devices/lab_pin.sym} 8429 4390 0 1 {name=l1316 lab=_133_}
C {devices/lab_pin.sym} 8789 4350 0 0 {name=l1317 lab=mode_2_}
C {devices/lab_pin.sym} 8789 4390 0 0 {name=l1318 lab=mode_1_}
C {devices/lab_pin.sym} 8789 4430 0 0 {name=l1319 lab=mode_0_}
C {devices/lab_pin.sym} 8909 4390 0 1 {name=l1320 lab=_152_}
C {devices/lab_pin.sym} 9269 4350 0 0 {name=l1321 lab=mode_2_}
C {devices/lab_pin.sym} 9269 4390 0 0 {name=l1322 lab=mode_0_}
C {devices/lab_pin.sym} 9269 4430 0 0 {name=l1323 lab=mode_1_}
C {devices/lab_pin.sym} 9389 4390 0 1 {name=l1324 lab=_165_}
C {devices/lab_pin.sym} 149 4610 0 0 {name=l1325 lab=_081_}
C {devices/lab_pin.sym} 149 4650 0 0 {name=l1326 lab=_083_}
C {devices/lab_pin.sym} 149 4690 0 0 {name=l1327 lab=_084_}
C {devices/lab_pin.sym} 149 4730 0 0 {name=l1328 lab=_086_}
C {devices/lab_pin.sym} 269 4670 0 1 {name=l1329 lab=_090_}
C {devices/lab_pin.sym} 629 4610 0 0 {name=l1330 lab=net43}
C {devices/lab_pin.sym} 629 4650 0 0 {name=l1331 lab=_084_}
C {devices/lab_pin.sym} 629 4690 0 0 {name=l1332 lab=_086_}
C {devices/lab_pin.sym} 629 4730 0 0 {name=l1333 lab=_152_}
C {devices/lab_pin.sym} 749 4670 0 1 {name=l1334 lab=_153_}
C {devices/lab_pin.sym} 1109 4610 0 0 {name=l1335 lab=_067_}
C {devices/lab_pin.sym} 1109 4650 0 0 {name=l1336 lab=_068_}
C {devices/lab_pin.sym} 1109 4690 0 0 {name=l1337 lab=_181_}
C {devices/lab_pin.sym} 1109 4730 0 0 {name=l1338 lab=_182_}
C {devices/lab_pin.sym} 1229 4670 0 1 {name=l1339 lab=_187_}
C {devices/lab_pin.sym} 1589 4610 0 0 {name=l1340 lab=bitcnt_1_}
C {devices/lab_pin.sym} 1589 4650 0 0 {name=l1341 lab=net43}
C {devices/lab_pin.sym} 1589 4690 0 0 {name=l1342 lab=bitcnt_2_}
C {devices/lab_pin.sym} 1589 4730 0 0 {name=l1343 lab=bitcnt_3_}
C {devices/lab_pin.sym} 1709 4670 0 1 {name=l1344 lab=_080_}
C {devices/lab_pin.sym} 2069 4610 0 0 {name=l1345 lab=hold_cnt_1_}
C {devices/lab_pin.sym} 2069 4650 0 0 {name=l1346 lab=hold_cnt_3_}
C {devices/lab_pin.sym} 2069 4690 0 0 {name=l1347 lab=hold_cnt_2_}
C {devices/lab_pin.sym} 2069 4730 0 0 {name=l1348 lab=hold_cnt_0_}
C {devices/lab_pin.sym} 2189 4670 0 1 {name=l1349 lab=_083_}
C {devices/lab_pin.sym} 2549 4610 0 0 {name=l1350 lab=sda_f}
C {devices/lab_pin.sym} 2549 4650 0 0 {name=l1351 lab=sda_q_1_}
C {devices/lab_pin.sym} 2669 4630 0 1 {name=l1352 lab=_093_}
C {devices/lab_pin.sym} 3029 4610 0 0 {name=l1353 lab=scl_f}
C {devices/lab_pin.sym} 3029 4650 0 0 {name=l1354 lab=scl_q_1_}
C {devices/lab_pin.sym} 3149 4630 0 1 {name=l1355 lab=_095_}
C {devices/lab_pin.sym} 3509 4610 0 0 {name=l1356 lab=net7}
C {devices/lab_pin.sym} 3509 4650 0 0 {name=l1357 lab=rx_sr_7_}
C {devices/lab_pin.sym} 3629 4630 0 1 {name=l1358 lab=_145_}
C {devices/lab_pin.sym} 3989 4610 0 0 {name=l1359 lab=net2}
C {devices/lab_pin.sym} 3989 4650 0 0 {name=l1360 lab=rx_sr_2_}
C {devices/lab_pin.sym} 4109 4630 0 1 {name=l1361 lab=_147_}
C {devices/lab_pin.sym} 4469 4610 0 0 {name=l1362 lab=net3}
C {devices/lab_pin.sym} 4469 4650 0 0 {name=l1363 lab=rx_sr_3_}
C {devices/lab_pin.sym} 4589 4630 0 1 {name=l1364 lab=_148_}
C {devices/lab_pin.sym} 4949 4610 0 0 {name=l1365 lab=net1}
C {devices/lab_pin.sym} 4949 4650 0 0 {name=l1366 lab=rx_sr_1_}
C {devices/lab_pin.sym} 5069 4630 0 1 {name=l1367 lab=_149_}
C {devices/lab_pin.sym} 5429 4610 0 0 {name=l1368 lab=net4}
C {devices/lab_pin.sym} 5429 4650 0 0 {name=l1369 lab=rx_sr_4_}
C {devices/lab_pin.sym} 5549 4630 0 1 {name=l1370 lab=_150_}
C {devices/lab_pin.sym} 5909 4610 0 0 {name=l1371 lab=mode_2_}
C {devices/lab_pin.sym} 5909 4650 0 0 {name=l1372 lab=mode_0_}
C {devices/lab_pin.sym} 6029 4630 0 1 {name=l1373 lab=_155_}
