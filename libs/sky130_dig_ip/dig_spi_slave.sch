v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_spi_slave: gate-level schematic of its hardened layout (LibreLane final netlist, 437 logical cells; 950 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -339 -200 0 0 0.6 0.6 {}
T {sequential (78)} 0 -60 0 0 0.5 0.5 {}
T {buffers and clock tree (166)} 0 660 0 0 0.5 0.5 {}
T {logic (193)} 0 1900 0 0 0.5 0.5 {}
C {devices/ipin.sym} -339 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -339 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -339 80 0 0 {name=p3 lab=sclk}
C {devices/ipin.sym} -339 120 0 0 {name=p4 lab=mosi}
C {devices/ipin.sym} -339 160 0 0 {name=p5 lab=cs_n}
C {devices/opin.sym} 9760 0 0 0 {name=p6 lab=miso}
C {devices/opin.sym} 9760 40 0 0 {name=p7 lab=miso_oe}
C {devices/opin.sym} 9760 80 0 0 {name=p8 lab=reg_addr[6]}
C {devices/opin.sym} 9760 120 0 0 {name=p9 lab=reg_addr[5]}
C {devices/opin.sym} 9760 160 0 0 {name=p10 lab=reg_addr[4]}
C {devices/opin.sym} 9760 200 0 0 {name=p11 lab=reg_addr[3]}
C {devices/opin.sym} 9760 240 0 0 {name=p12 lab=reg_addr[2]}
C {devices/opin.sym} 9760 280 0 0 {name=p13 lab=reg_addr[1]}
C {devices/opin.sym} 9760 320 0 0 {name=p14 lab=reg_addr[0]}
C {devices/opin.sym} 9760 360 0 0 {name=p15 lab=reg_wdata[7]}
C {devices/opin.sym} 9760 400 0 0 {name=p16 lab=reg_wdata[6]}
C {devices/opin.sym} 9760 440 0 0 {name=p17 lab=reg_wdata[5]}
C {devices/opin.sym} 9760 480 0 0 {name=p18 lab=reg_wdata[4]}
C {devices/opin.sym} 9760 520 0 0 {name=p19 lab=reg_wdata[3]}
C {devices/opin.sym} 9760 560 0 0 {name=p20 lab=reg_wdata[2]}
C {devices/opin.sym} 9760 600 0 0 {name=p21 lab=reg_wdata[1]}
C {devices/opin.sym} 9760 640 0 0 {name=p22 lab=reg_wdata[0]}
C {devices/opin.sym} 9760 680 0 0 {name=p23 lab=reg_we}
C {devices/opin.sym} 9760 720 0 0 {name=p24 lab=reg_re}
C {devices/ipin.sym} -339 200 0 0 {name=p25 lab=reg_rdata[7]}
C {devices/ipin.sym} -339 240 0 0 {name=p26 lab=reg_rdata[6]}
C {devices/ipin.sym} -339 280 0 0 {name=p27 lab=reg_rdata[5]}
C {devices/ipin.sym} -339 320 0 0 {name=p28 lab=reg_rdata[4]}
C {devices/ipin.sym} -339 360 0 0 {name=p29 lab=reg_rdata[3]}
C {devices/ipin.sym} -339 400 0 0 {name=p30 lab=reg_rdata[2]}
C {devices/ipin.sym} -339 440 0 0 {name=p31 lab=reg_rdata[1]}
C {devices/ipin.sym} -339 480 0 0 {name=p32 lab=reg_rdata[0]}
C {devices/iopin.sym} 9760 760 0 0 {name=p33 lab=VPWR}
C {devices/iopin.sym} 9760 800 0 0 {name=p34 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 239 30 0 0 {name=x_386_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 30 0 0 {name=x_387_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 30 0 0 {name=x_388_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 30 0 0 {name=x_389_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 30 0 0 {name=x_390_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 30 0 0 {name=x_391_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3119 30 0 0 {name=x_392_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3599 30 0 0 {name=x_393_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4079 30 0 0 {name=x_394_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4559 30 0 0 {name=x_395_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5039 30 0 0 {name=x_396_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5519 30 0 0 {name=x_397_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5999 30 0 0 {name=x_398_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6479 30 0 0 {name=x_399_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6959 30 0 0 {name=x_400_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7439 30 0 0 {name=x_401_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7919 30 0 0 {name=x_402_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8399 30 0 0 {name=x_403_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8879 30 0 0 {name=x_404_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9359 30 0 0 {name=x_405_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 239 170 0 0 {name=x_406_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 170 0 0 {name=x_407_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 170 0 0 {name=x_408_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 170 0 0 {name=x_409_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 170 0 0 {name=x_410_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 170 0 0 {name=x_411_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3119 170 0 0 {name=x_412_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3599 170 0 0 {name=x_413_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4079 170 0 0 {name=x_414_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4559 170 0 0 {name=x_415_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5039 170 0 0 {name=x_416_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5519 170 0 0 {name=x_417_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5999 170 0 0 {name=x_418_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6479 170 0 0 {name=x_419_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6959 170 0 0 {name=x_420_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7439 170 0 0 {name=x_421_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7919 170 0 0 {name=x_422_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8399 170 0 0 {name=x_423_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8879 170 0 0 {name=x_424_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9359 170 0 0 {name=x_425_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 239 310 0 0 {name=x_426_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 310 0 0 {name=x_427_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 310 0 0 {name=x_428_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 310 0 0 {name=x_429_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 310 0 0 {name=x_430_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 310 0 0 {name=x_431_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3119 310 0 0 {name=x_432_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3599 310 0 0 {name=x_433_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4079 310 0 0 {name=x_434_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4559 310 0 0 {name=x_435_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5039 310 0 0 {name=x_436_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5519 310 0 0 {name=x_437_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5999 310 0 0 {name=x_438_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6479 310 0 0 {name=x_439_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6959 310 0 0 {name=x_440_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7439 310 0 0 {name=x_441_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7919 310 0 0 {name=x_442_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8399 310 0 0 {name=x_443_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8879 310 0 0 {name=x_444_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9359 310 0 0 {name=x_445_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 239 450 0 0 {name=x_446_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 450 0 0 {name=x_447_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 450 0 0 {name=x_448_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 450 0 0 {name=x_449_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 450 0 0 {name=x_450_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 450 0 0 {name=x_451_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3119 450 0 0 {name=x_452_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3599 450 0 0 {name=x_453_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4079 450 0 0 {name=x_454_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4559 450 0 0 {name=x_455_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5039 450 0 0 {name=x_456_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5519 450 0 0 {name=x_457_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5999 450 0 0 {name=x_458_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6479 450 0 0 {name=x_459_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6959 450 0 0 {name=x_460_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 7439 450 0 0 {name=x_385_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 7919 450 0 0 {name=x_461_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 8399 450 0 0 {name=x_462_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 189 740 0 0 {name=xload_slew66 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 669 740 0 0 {name=xload_slew53 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 1149 740 0 0 {name=xload_slew55 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 1629 740 0 0 {name=xload_slew59 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 2109 740 0 0 {name=xload_slew62 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 2589 740 0 0 {name=xload_slew64 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 3069 740 0 0 {name=xwire39 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3549 740 0 0 {name=xfanout33 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4029 740 0 0 {name=xfanout41 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4509 740 0 0 {name=xfanout42 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4989 740 0 0 {name=xfanout43 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5469 740 0 0 {name=xfanout44 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5949 740 0 0 {name=xfanout45 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6429 740 0 0 {name=xfanout48 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6909 740 0 0 {name=xfanout50 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7389 740 0 0 {name=xmax_cap40 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7869 740 0 0 {name=xoutput13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8349 740 0 0 {name=xoutput14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8829 740 0 0 {name=xoutput15 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9309 740 0 0 {name=xoutput16 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 189 860 0 0 {name=xoutput17 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 669 860 0 0 {name=xoutput18 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1149 860 0 0 {name=xoutput19 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1629 860 0 0 {name=xoutput20 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2109 860 0 0 {name=xoutput21 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2589 860 0 0 {name=xoutput22 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3069 860 0 0 {name=xoutput23 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3549 860 0 0 {name=xoutput24 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4029 860 0 0 {name=xoutput25 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4509 860 0 0 {name=xoutput26 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4989 860 0 0 {name=xoutput27 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5469 860 0 0 {name=xoutput28 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5949 860 0 0 {name=xoutput29 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6429 860 0 0 {name=xoutput30 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6909 860 0 0 {name=xoutput31 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 7389 860 0 0 {name=xclkload0 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 7869 860 0 0 {name=xclkload1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 8349 860 0 0 {name=xclkload2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 8829 860 0 0 {name=xclkload3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 9309 860 0 0 {name=xclkload4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 189 980 0 0 {name=xclkload5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 669 980 0 0 {name=xclkload6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1149 980 0 0 {name=xclkload7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1629 980 0 0 {name=xclkload8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 2109 980 0 0 {name=xclkload9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 2589 980 0 0 {name=xclkload10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 3069 980 0 0 {name=xclkload11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 3549 980 0 0 {name=xclkload12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4029 980 0 0 {name=xclkload13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4509 980 0 0 {name=xclkload14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 4989 980 0 0 {name=xclkbuf_4_0_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 5469 980 0 0 {name=xclkbuf_4_1_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 5949 980 0 0 {name=xclkbuf_4_2_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 6429 980 0 0 {name=xclkbuf_4_3_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 6909 980 0 0 {name=xclkbuf_4_4_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 7389 980 0 0 {name=xclkbuf_4_5_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 7869 980 0 0 {name=xclkbuf_4_6_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 8349 980 0 0 {name=xclkbuf_4_7_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 8829 980 0 0 {name=xclkbuf_4_8_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 9309 980 0 0 {name=xclkbuf_4_9_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 189 1100 0 0 {name=xclkbuf_4_10_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 669 1100 0 0 {name=xclkbuf_4_11_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 1149 1100 0 0 {name=xclkbuf_4_12_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 1629 1100 0 0 {name=xclkbuf_4_13_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 2109 1100 0 0 {name=xclkbuf_4_14_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 2589 1100 0 0 {name=xclkbuf_4_15_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 3069 1100 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1100 0 0 {name=xfanout32 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1100 0 0 {name=xfanout34 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1100 0 0 {name=xfanout35 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1100 0 0 {name=xfanout36 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1100 0 0 {name=xfanout37 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1100 0 0 {name=xfanout38 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1100 0 0 {name=xfanout46 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1100 0 0 {name=xfanout47 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1100 0 0 {name=xfanout49 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1100 0 0 {name=xfanout51 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1100 0 0 {name=xfanout52 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1100 0 0 {name=xfanout54 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1100 0 0 {name=xfanout56 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1220 0 0 {name=xfanout57 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1220 0 0 {name=xfanout58 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1220 0 0 {name=xfanout60 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1220 0 0 {name=xfanout61 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1220 0 0 {name=xfanout63 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1220 0 0 {name=xfanout65 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1220 0 0 {name=xfanout67 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1220 0 0 {name=xfanout68 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1220 0 0 {name=xhold69 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1220 0 0 {name=xhold70 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1220 0 0 {name=xhold71 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1220 0 0 {name=xhold72 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1220 0 0 {name=xhold73 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1220 0 0 {name=xhold74 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1220 0 0 {name=xhold75 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1220 0 0 {name=xhold76 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1220 0 0 {name=xhold77 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1220 0 0 {name=xhold78 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1220 0 0 {name=xhold79 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1220 0 0 {name=xhold80 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1340 0 0 {name=xhold81 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1340 0 0 {name=xhold82 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1340 0 0 {name=xhold83 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1340 0 0 {name=xhold84 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1340 0 0 {name=xhold85 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1340 0 0 {name=xhold86 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1340 0 0 {name=xhold87 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1340 0 0 {name=xhold88 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1340 0 0 {name=xhold89 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1340 0 0 {name=xhold90 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1340 0 0 {name=xhold91 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1340 0 0 {name=xhold92 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1340 0 0 {name=xhold93 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1340 0 0 {name=xhold94 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1340 0 0 {name=xhold95 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1340 0 0 {name=xhold96 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1340 0 0 {name=xhold97 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1340 0 0 {name=xhold98 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1340 0 0 {name=xhold99 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1340 0 0 {name=xhold100 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1460 0 0 {name=xhold101 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1460 0 0 {name=xhold102 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1460 0 0 {name=xhold103 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1460 0 0 {name=xhold104 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1460 0 0 {name=xhold105 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1460 0 0 {name=xhold106 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1460 0 0 {name=xhold107 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1460 0 0 {name=xhold108 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1460 0 0 {name=xhold109 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1460 0 0 {name=xhold110 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1460 0 0 {name=xhold111 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1460 0 0 {name=xhold112 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1460 0 0 {name=xhold113 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1460 0 0 {name=xhold114 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1460 0 0 {name=xhold115 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1460 0 0 {name=xhold116 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1460 0 0 {name=xhold117 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1460 0 0 {name=xhold118 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1460 0 0 {name=xhold119 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1460 0 0 {name=xhold120 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1580 0 0 {name=xhold121 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1580 0 0 {name=xhold122 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1580 0 0 {name=xhold123 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1580 0 0 {name=xhold124 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1580 0 0 {name=xhold125 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1580 0 0 {name=xhold126 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1580 0 0 {name=xhold127 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1580 0 0 {name=xhold128 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1580 0 0 {name=xhold129 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1580 0 0 {name=xhold130 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1580 0 0 {name=xhold131 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1580 0 0 {name=xhold132 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1580 0 0 {name=xhold133 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1580 0 0 {name=xhold134 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1580 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1580 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1580 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1580 0 0 {name=xinput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1580 0 0 {name=xinput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1580 0 0 {name=xinput6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1700 0 0 {name=xinput7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1700 0 0 {name=xinput8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1700 0 0 {name=xinput9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1700 0 0 {name=xinput10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1700 0 0 {name=xinput11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1700 0 0 {name=xinput12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 229 2030 0 0 {name=x_250_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 709 2030 0 0 {name=x_256_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 1189 2030 0 0 {name=x_371_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 1669 2030 0 0 {name=x_376_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 2149 2010 0 0 {name=x_245_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 2629 2010 0 0 {name=x_251_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 3109 2010 0 0 {name=x_257_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 3589 2010 0 0 {name=x_264_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 4069 2010 0 0 {name=x_350_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 4549 2010 0 0 {name=x_383_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 5029 2010 0 0 {name=x_247_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 5509 2010 0 0 {name=x_278_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 5989 2010 0 0 {name=x_346_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 6469 2010 0 0 {name=x_360_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 6949 2010 0 0 {name=x_362_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 7429 2010 0 0 {name=x_368_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 7909 2030 0 0 {name=x_244_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 8389 2030 0 0 {name=x_301_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 8869 2030 0 0 {name=x_305_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 9349 2030 0 0 {name=x_308_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 229 2290 0 0 {name=x_311_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 709 2290 0 0 {name=x_314_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 1189 2290 0 0 {name=x_317_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 1669 2290 0 0 {name=x_320_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2149 2290 0 0 {name=x_323_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2629 2290 0 0 {name=x_354_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 3109 2290 0 0 {name=x_273_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 3589 2290 0 0 {name=x_274_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 4069 2290 0 0 {name=x_343_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 4549 2290 0 0 {name=x_348_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 5029 2290 0 0 {name=x_366_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 5509 2290 0 0 {name=x_369_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 5989 2290 0 0 {name=x_373_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 6469 2290 0 0 {name=x_377_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31oi_2.sym} 6949 2290 0 0 {name=x_252_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 7429 2310 0 0 {name=x_243_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 7909 2310 0 0 {name=x_260_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 8389 2310 0 0 {name=x_266_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 8869 2310 0 0 {name=x_290_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 9349 2310 0 0 {name=x_303_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 229 2570 0 0 {name=x_306_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 709 2570 0 0 {name=x_309_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 1189 2570 0 0 {name=x_312_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 1669 2570 0 0 {name=x_315_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 2149 2570 0 0 {name=x_318_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 2629 2570 0 0 {name=x_321_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 3109 2570 0 0 {name=x_353_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 3589 2550 0 0 {name=x_270_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 4069 2570 0 0 {name=x_263_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 4549 2570 0 0 {name=x_277_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5009 2510 0 0 {name=x_220_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5489 2510 0 0 {name=x_222_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5969 2510 0 0 {name=x_231_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 6449 2510 0 0 {name=x_240_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 6929 2510 0 0 {name=x_269_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 7409 2510 0 0 {name=x_271_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 7889 2510 0 0 {name=x_364_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 8369 2510 0 0 {name=x_212_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 8849 2510 0 0 {name=x_324_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 9329 2530 0 0 {name=x_218_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 209 2790 0 0 {name=x_224_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 689 2790 0 0 {name=x_248_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 1169 2790 0 0 {name=x_262_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 1649 2790 0 0 {name=x_268_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 2129 2790 0 0 {name=x_276_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 2609 2790 0 0 {name=x_302_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 3089 2790 0 0 {name=x_345_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 3569 2790 0 0 {name=x_351_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 4049 2790 0 0 {name=x_227_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 4529 2790 0 0 {name=x_374_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 5009 2810 0 0 {name=x_253_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 5489 2810 0 0 {name=x_355_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 5969 2810 0 0 {name=x_357_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 6449 2810 0 0 {name=x_372_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4b_2.sym} 6929 2810 0 0 {name=x_214_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7389 2760 0 0 {name=x_192_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7869 2760 0 0 {name=x_193_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8349 2760 0 0 {name=x_194_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8829 2760 0 0 {name=x_195_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 9309 2760 0 0 {name=x_196_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 189 3020 0 0 {name=x_197_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 669 3020 0 0 {name=x_198_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1149 3020 0 0 {name=x_199_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1629 3020 0 0 {name=x_200_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2109 3020 0 0 {name=x_201_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2589 3020 0 0 {name=x_202_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3069 3020 0 0 {name=x_203_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3549 3020 0 0 {name=x_204_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4029 3020 0 0 {name=x_205_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4509 3020 0 0 {name=x_206_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4989 3020 0 0 {name=x_207_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5469 3020 0 0 {name=x_208_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5949 3020 0 0 {name=x_209_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6429 3020 0 0 {name=x_210_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6909 3020 0 0 {name=x_211_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7389 3020 0 0 {name=x_216_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7869 3020 0 0 {name=x_230_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8349 3020 0 0 {name=x_352_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 3030 0 0 {name=x_219_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 3030 0 0 {name=x_236_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 3290 0 0 {name=x_238_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 3290 0 0 {name=x_246_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 3290 0 0 {name=x_255_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 3290 0 0 {name=x_261_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 3290 0 0 {name=x_267_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 3290 0 0 {name=x_275_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 3290 0 0 {name=x_279_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 3290 0 0 {name=x_280_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 3290 0 0 {name=x_281_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 3290 0 0 {name=x_282_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 3290 0 0 {name=x_283_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 3290 0 0 {name=x_284_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 3290 0 0 {name=x_285_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 3290 0 0 {name=x_286_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 3290 0 0 {name=x_288_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 3290 0 0 {name=x_293_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 3290 0 0 {name=x_294_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 3290 0 0 {name=x_295_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 3290 0 0 {name=x_296_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 3290 0 0 {name=x_297_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 3550 0 0 {name=x_298_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 3550 0 0 {name=x_299_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 3550 0 0 {name=x_300_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 3550 0 0 {name=x_325_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 3550 0 0 {name=x_326_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 3550 0 0 {name=x_327_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 3550 0 0 {name=x_328_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 3550 0 0 {name=x_329_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 3550 0 0 {name=x_330_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 3550 0 0 {name=x_331_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 3550 0 0 {name=x_332_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 3550 0 0 {name=x_334_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 3550 0 0 {name=x_335_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 3550 0 0 {name=x_336_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 3550 0 0 {name=x_337_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 3550 0 0 {name=x_338_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 3550 0 0 {name=x_339_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 3550 0 0 {name=x_340_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 3550 0 0 {name=x_341_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 3550 0 0 {name=x_342_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 3810 0 0 {name=x_379_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 3810 0 0 {name=x_380_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 3810 0 0 {name=x_381_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 3810 0 0 {name=x_382_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 3810 0 0 {name=x_384_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 2609 3810 0 0 {name=x_217_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 3089 3810 0 0 {name=x_221_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 3569 3810 0 0 {name=x_223_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 4049 3810 0 0 {name=x_232_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 4529 3810 0 0 {name=x_234_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5009 3810 0 0 {name=x_241_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5489 3810 0 0 {name=x_242_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5969 3810 0 0 {name=x_258_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 6449 3810 0 0 {name=x_333_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 6929 3810 0 0 {name=x_349_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 7409 3810 0 0 {name=x_363_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 7889 3810 0 0 {name=x_367_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 8369 3830 0 0 {name=x_215_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 8849 3830 0 0 {name=x_265_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand4_2.sym} 9329 3850 0 0 {name=x_272_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 209 4070 0 0 {name=x_225_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 689 4070 0 0 {name=x_287_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1169 4070 0 0 {name=x_291_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3b_2.sym} 1649 4090 0 0 {name=x_213_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 2149 4110 0 0 {name=x_304_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 2629 4110 0 0 {name=x_307_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 3109 4110 0 0 {name=x_310_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 3589 4110 0 0 {name=x_313_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 4069 4110 0 0 {name=x_316_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 4549 4110 0 0 {name=x_319_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 5029 4110 0 0 {name=x_322_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 5509 4090 0 0 {name=x_228_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 5989 4090 0 0 {name=x_347_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 6469 4090 0 0 {name=x_356_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 6949 4090 0 0 {name=x_358_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 7429 4090 0 0 {name=x_361_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 7909 4110 0 0 {name=x_237_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o32a_2.sym} 8389 4130 0 0 {name=x_249_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o32a_2.sym} 8869 4130 0 0 {name=x_254_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o32a_2.sym} 9349 4130 0 0 {name=x_365_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o32a_2.sym} 229 4390 0 0 {name=x_370_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 709 4370 0 0 {name=x_292_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211ai_2.sym} 1189 4370 0 0 {name=x_229_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 1669 4390 0 0 {name=x_359_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2111a_2.sym} 2149 4390 0 0 {name=x_235_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 2609 4330 0 0 {name=x_233_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 3089 4330 0 0 {name=x_239_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 3569 4330 0 0 {name=x_259_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4049 4330 0 0 {name=x_289_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4529 4330 0 0 {name=x_378_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 5009 4350 0 0 {name=x_226_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 5489 4350 0 0 {name=x_375_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 5969 4330 0 0 {name=x_344_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 149 10 0 0 {name=l1 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 149 30 0 0 {name=l2 lab=net81}
C {devices/lab_pin.sym} 149 50 0 0 {name=l3 lab=net59}
C {devices/lab_pin.sym} 329 10 0 1 {name=l4 lab=net23}
C {devices/lab_pin.sym} 629 10 0 0 {name=l5 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 629 30 0 0 {name=l6 lab=_013_}
C {devices/lab_pin.sym} 629 50 0 0 {name=l7 lab=net59}
C {devices/lab_pin.sym} 809 10 0 1 {name=l8 lab=net24}
C {devices/lab_pin.sym} 1109 10 0 0 {name=l9 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 1109 30 0 0 {name=l10 lab=_014_}
C {devices/lab_pin.sym} 1109 50 0 0 {name=l11 lab=net60}
C {devices/lab_pin.sym} 1289 10 0 1 {name=l12 lab=net25}
C {devices/lab_pin.sym} 1589 10 0 0 {name=l13 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 1589 30 0 0 {name=l14 lab=_015_}
C {devices/lab_pin.sym} 1589 50 0 0 {name=l15 lab=net60}
C {devices/lab_pin.sym} 1769 10 0 1 {name=l16 lab=net26}
C {devices/lab_pin.sym} 2069 10 0 0 {name=l17 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 2069 30 0 0 {name=l18 lab=_016_}
C {devices/lab_pin.sym} 2069 50 0 0 {name=l19 lab=net60}
C {devices/lab_pin.sym} 2249 10 0 1 {name=l20 lab=net27}
C {devices/lab_pin.sym} 2549 10 0 0 {name=l21 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 2549 30 0 0 {name=l22 lab=net84}
C {devices/lab_pin.sym} 2549 50 0 0 {name=l23 lab=net66}
C {devices/lab_pin.sym} 2729 10 0 1 {name=l24 lab=net28}
C {devices/lab_pin.sym} 3029 10 0 0 {name=l25 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 3029 30 0 0 {name=l26 lab=_018_}
C {devices/lab_pin.sym} 3029 50 0 0 {name=l27 lab=net65}
C {devices/lab_pin.sym} 3209 10 0 1 {name=l28 lab=net29}
C {devices/lab_pin.sym} 3509 10 0 0 {name=l29 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 3509 30 0 0 {name=l30 lab=net90}
C {devices/lab_pin.sym} 3509 50 0 0 {name=l31 lab=net66}
C {devices/lab_pin.sym} 3689 10 0 1 {name=l32 lab=net30}
C {devices/lab_pin.sym} 3989 10 0 0 {name=l33 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 3989 30 0 0 {name=l34 lab=_020_}
C {devices/lab_pin.sym} 3989 50 0 0 {name=l35 lab=net55}
C {devices/lab_pin.sym} 4169 10 0 1 {name=l36 lab=bitcnt_0_}
C {devices/lab_pin.sym} 4469 10 0 0 {name=l37 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 4469 30 0 0 {name=l38 lab=_021_}
C {devices/lab_pin.sym} 4469 50 0 0 {name=l39 lab=net55}
C {devices/lab_pin.sym} 4649 10 0 1 {name=l40 lab=bitcnt_1_}
C {devices/lab_pin.sym} 4949 10 0 0 {name=l41 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 4949 30 0 0 {name=l42 lab=_022_}
C {devices/lab_pin.sym} 4949 50 0 0 {name=l43 lab=net55}
C {devices/lab_pin.sym} 5129 10 0 1 {name=l44 lab=bitcnt_2_}
C {devices/lab_pin.sym} 5429 10 0 0 {name=l45 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 5429 30 0 0 {name=l46 lab=_023_}
C {devices/lab_pin.sym} 5429 50 0 0 {name=l47 lab=net53}
C {devices/lab_pin.sym} 5609 10 0 1 {name=l48 lab=rx_byte_1_}
C {devices/lab_pin.sym} 5909 10 0 0 {name=l49 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 5909 30 0 0 {name=l50 lab=_024_}
C {devices/lab_pin.sym} 5909 50 0 0 {name=l51 lab=net62}
C {devices/lab_pin.sym} 6089 10 0 1 {name=l52 lab=rx_byte_2_}
C {devices/lab_pin.sym} 6389 10 0 0 {name=l53 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 6389 30 0 0 {name=l54 lab=_025_}
C {devices/lab_pin.sym} 6389 50 0 0 {name=l55 lab=net60}
C {devices/lab_pin.sym} 6569 10 0 1 {name=l56 lab=rx_byte_3_}
C {devices/lab_pin.sym} 6869 10 0 0 {name=l57 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 6869 30 0 0 {name=l58 lab=_026_}
C {devices/lab_pin.sym} 6869 50 0 0 {name=l59 lab=net62}
C {devices/lab_pin.sym} 7049 10 0 1 {name=l60 lab=rx_byte_4_}
C {devices/lab_pin.sym} 7349 10 0 0 {name=l61 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 7349 30 0 0 {name=l62 lab=_027_}
C {devices/lab_pin.sym} 7349 50 0 0 {name=l63 lab=net52}
C {devices/lab_pin.sym} 7529 10 0 1 {name=l64 lab=rx_byte_5_}
C {devices/lab_pin.sym} 7829 10 0 0 {name=l65 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 7829 30 0 0 {name=l66 lab=_028_}
C {devices/lab_pin.sym} 7829 50 0 0 {name=l67 lab=net64}
C {devices/lab_pin.sym} 8009 10 0 1 {name=l68 lab=rx_byte_6_}
C {devices/lab_pin.sym} 8309 10 0 0 {name=l69 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 8309 30 0 0 {name=l70 lab=_029_}
C {devices/lab_pin.sym} 8309 50 0 0 {name=l71 lab=net64}
C {devices/lab_pin.sym} 8489 10 0 1 {name=l72 lab=rx_byte_7_}
C {devices/lab_pin.sym} 8789 10 0 0 {name=l73 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 8789 30 0 0 {name=l74 lab=net92}
C {devices/lab_pin.sym} 8789 50 0 0 {name=l75 lab=net56}
C {devices/lab_pin.sym} 8969 10 0 1 {name=l76 lab=tx_sr_0_}
C {devices/lab_pin.sym} 9269 10 0 0 {name=l77 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 9269 30 0 0 {name=l78 lab=_031_}
C {devices/lab_pin.sym} 9269 50 0 0 {name=l79 lab=net56}
C {devices/lab_pin.sym} 9449 10 0 1 {name=l80 lab=tx_sr_1_}
C {devices/lab_pin.sym} 149 150 0 0 {name=l81 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 149 170 0 0 {name=l82 lab=_032_}
C {devices/lab_pin.sym} 149 190 0 0 {name=l83 lab=net56}
C {devices/lab_pin.sym} 329 150 0 1 {name=l84 lab=tx_sr_2_}
C {devices/lab_pin.sym} 629 150 0 0 {name=l85 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 629 170 0 0 {name=l86 lab=_033_}
C {devices/lab_pin.sym} 629 190 0 0 {name=l87 lab=net56}
C {devices/lab_pin.sym} 809 150 0 1 {name=l88 lab=tx_sr_3_}
C {devices/lab_pin.sym} 1109 150 0 0 {name=l89 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 1109 170 0 0 {name=l90 lab=_034_}
C {devices/lab_pin.sym} 1109 190 0 0 {name=l91 lab=net56}
C {devices/lab_pin.sym} 1289 150 0 1 {name=l92 lab=tx_sr_4_}
C {devices/lab_pin.sym} 1589 150 0 0 {name=l93 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 1589 170 0 0 {name=l94 lab=_035_}
C {devices/lab_pin.sym} 1589 190 0 0 {name=l95 lab=net54}
C {devices/lab_pin.sym} 1769 150 0 1 {name=l96 lab=tx_sr_5_}
C {devices/lab_pin.sym} 2069 150 0 0 {name=l97 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 2069 170 0 0 {name=l98 lab=_036_}
C {devices/lab_pin.sym} 2069 190 0 0 {name=l99 lab=net54}
C {devices/lab_pin.sym} 2249 150 0 1 {name=l100 lab=tx_sr_6_}
C {devices/lab_pin.sym} 2549 150 0 0 {name=l101 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 2549 170 0 0 {name=l102 lab=_037_}
C {devices/lab_pin.sym} 2549 190 0 0 {name=l103 lab=net55}
C {devices/lab_pin.sym} 2729 150 0 1 {name=l104 lab=net13}
C {devices/lab_pin.sym} 3029 150 0 0 {name=l105 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 3029 170 0 0 {name=l106 lab=_038_}
C {devices/lab_pin.sym} 3029 190 0 0 {name=l107 lab=net64}
C {devices/lab_pin.sym} 3209 150 0 1 {name=l108 lab=buf0_0_}
C {devices/lab_pin.sym} 3509 150 0 0 {name=l109 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 3509 170 0 0 {name=l110 lab=_039_}
C {devices/lab_pin.sym} 3509 190 0 0 {name=l111 lab=net65}
C {devices/lab_pin.sym} 3689 150 0 1 {name=l112 lab=buf0_1_}
C {devices/lab_pin.sym} 3989 150 0 0 {name=l113 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 3989 170 0 0 {name=l114 lab=_040_}
C {devices/lab_pin.sym} 3989 190 0 0 {name=l115 lab=net64}
C {devices/lab_pin.sym} 4169 150 0 1 {name=l116 lab=buf0_2_}
C {devices/lab_pin.sym} 4469 150 0 0 {name=l117 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 4469 170 0 0 {name=l118 lab=_041_}
C {devices/lab_pin.sym} 4469 190 0 0 {name=l119 lab=net67}
C {devices/lab_pin.sym} 4649 150 0 1 {name=l120 lab=buf0_3_}
C {devices/lab_pin.sym} 4949 150 0 0 {name=l121 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 4949 170 0 0 {name=l122 lab=_042_}
C {devices/lab_pin.sym} 4949 190 0 0 {name=l123 lab=net67}
C {devices/lab_pin.sym} 5129 150 0 1 {name=l124 lab=buf0_4_}
C {devices/lab_pin.sym} 5429 150 0 0 {name=l125 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 5429 170 0 0 {name=l126 lab=_043_}
C {devices/lab_pin.sym} 5429 190 0 0 {name=l127 lab=net64}
C {devices/lab_pin.sym} 5609 150 0 1 {name=l128 lab=buf0_5_}
C {devices/lab_pin.sym} 5909 150 0 0 {name=l129 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 5909 170 0 0 {name=l130 lab=_044_}
C {devices/lab_pin.sym} 5909 190 0 0 {name=l131 lab=net67}
C {devices/lab_pin.sym} 6089 150 0 1 {name=l132 lab=buf0_6_}
C {devices/lab_pin.sym} 6389 150 0 0 {name=l133 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 6389 170 0 0 {name=l134 lab=_045_}
C {devices/lab_pin.sym} 6389 190 0 0 {name=l135 lab=net63}
C {devices/lab_pin.sym} 6569 150 0 1 {name=l136 lab=buf0_7_}
C {devices/lab_pin.sym} 6869 150 0 0 {name=l137 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 6869 170 0 0 {name=l138 lab=_046_}
C {devices/lab_pin.sym} 6869 190 0 0 {name=l139 lab=net64}
C {devices/lab_pin.sym} 7049 150 0 1 {name=l140 lab=buf1_0_}
C {devices/lab_pin.sym} 7349 150 0 0 {name=l141 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 7349 170 0 0 {name=l142 lab=_047_}
C {devices/lab_pin.sym} 7349 190 0 0 {name=l143 lab=net64}
C {devices/lab_pin.sym} 7529 150 0 1 {name=l144 lab=buf1_1_}
C {devices/lab_pin.sym} 7829 150 0 0 {name=l145 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 7829 170 0 0 {name=l146 lab=_048_}
C {devices/lab_pin.sym} 7829 190 0 0 {name=l147 lab=net64}
C {devices/lab_pin.sym} 8009 150 0 1 {name=l148 lab=buf1_2_}
C {devices/lab_pin.sym} 8309 150 0 0 {name=l149 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 8309 170 0 0 {name=l150 lab=_049_}
C {devices/lab_pin.sym} 8309 190 0 0 {name=l151 lab=net67}
C {devices/lab_pin.sym} 8489 150 0 1 {name=l152 lab=buf1_3_}
C {devices/lab_pin.sym} 8789 150 0 0 {name=l153 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 8789 170 0 0 {name=l154 lab=_050_}
C {devices/lab_pin.sym} 8789 190 0 0 {name=l155 lab=net67}
C {devices/lab_pin.sym} 8969 150 0 1 {name=l156 lab=buf1_4_}
C {devices/lab_pin.sym} 9269 150 0 0 {name=l157 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 9269 170 0 0 {name=l158 lab=_051_}
C {devices/lab_pin.sym} 9269 190 0 0 {name=l159 lab=net63}
C {devices/lab_pin.sym} 9449 150 0 1 {name=l160 lab=buf1_5_}
C {devices/lab_pin.sym} 149 290 0 0 {name=l161 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 149 310 0 0 {name=l162 lab=_052_}
C {devices/lab_pin.sym} 149 330 0 0 {name=l163 lab=net67}
C {devices/lab_pin.sym} 329 290 0 1 {name=l164 lab=buf1_6_}
C {devices/lab_pin.sym} 629 290 0 0 {name=l165 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 629 310 0 0 {name=l166 lab=_053_}
C {devices/lab_pin.sym} 629 330 0 0 {name=l167 lab=net68}
C {devices/lab_pin.sym} 809 290 0 1 {name=l168 lab=buf1_7_}
C {devices/lab_pin.sym} 1109 290 0 0 {name=l169 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 1109 310 0 0 {name=l170 lab=_054_}
C {devices/lab_pin.sym} 1109 330 0 0 {name=l171 lab=net56}
C {devices/lab_pin.sym} 1289 290 0 1 {name=l172 lab=ptr_0_}
C {devices/lab_pin.sym} 1589 290 0 0 {name=l173 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 1589 310 0 0 {name=l174 lab=_055_}
C {devices/lab_pin.sym} 1589 330 0 0 {name=l175 lab=net57}
C {devices/lab_pin.sym} 1769 290 0 1 {name=l176 lab=ptr_1_}
C {devices/lab_pin.sym} 2069 290 0 0 {name=l177 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 2069 310 0 0 {name=l178 lab=_056_}
C {devices/lab_pin.sym} 2069 330 0 0 {name=l179 lab=net53}
C {devices/lab_pin.sym} 2249 290 0 1 {name=l180 lab=ptr_2_}
C {devices/lab_pin.sym} 2549 290 0 0 {name=l181 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 2549 310 0 0 {name=l182 lab=_057_}
C {devices/lab_pin.sym} 2549 330 0 0 {name=l183 lab=net53}
C {devices/lab_pin.sym} 2729 290 0 1 {name=l184 lab=ptr_3_}
C {devices/lab_pin.sym} 3029 290 0 0 {name=l185 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 3029 310 0 0 {name=l186 lab=_058_}
C {devices/lab_pin.sym} 3029 330 0 0 {name=l187 lab=net53}
C {devices/lab_pin.sym} 3209 290 0 1 {name=l188 lab=ptr_4_}
C {devices/lab_pin.sym} 3509 290 0 0 {name=l189 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 3509 310 0 0 {name=l190 lab=_059_}
C {devices/lab_pin.sym} 3509 330 0 0 {name=l191 lab=net53}
C {devices/lab_pin.sym} 3689 290 0 1 {name=l192 lab=ptr_5_}
C {devices/lab_pin.sym} 3989 290 0 0 {name=l193 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 3989 310 0 0 {name=l194 lab=_060_}
C {devices/lab_pin.sym} 3989 330 0 0 {name=l195 lab=net57}
C {devices/lab_pin.sym} 4169 290 0 1 {name=l196 lab=ptr_6_}
C {devices/lab_pin.sym} 4469 290 0 0 {name=l197 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 4469 310 0 0 {name=l198 lab=_061_}
C {devices/lab_pin.sym} 4469 330 0 0 {name=l199 lab=net56}
C {devices/lab_pin.sym} 4649 290 0 1 {name=l200 lab=rw}
C {devices/lab_pin.sym} 4949 290 0 0 {name=l201 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 4949 310 0 0 {name=l202 lab=_062_}
C {devices/lab_pin.sym} 4949 330 0 0 {name=l203 lab=net59}
C {devices/lab_pin.sym} 5129 290 0 1 {name=l204 lab=re2_addr_0_}
C {devices/lab_pin.sym} 5429 290 0 0 {name=l205 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 5429 310 0 0 {name=l206 lab=net87}
C {devices/lab_pin.sym} 5429 330 0 0 {name=l207 lab=net59}
C {devices/lab_pin.sym} 5609 290 0 1 {name=l208 lab=re2_addr_1_}
C {devices/lab_pin.sym} 5909 290 0 0 {name=l209 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 5909 310 0 0 {name=l210 lab=_064_}
C {devices/lab_pin.sym} 5909 330 0 0 {name=l211 lab=net59}
C {devices/lab_pin.sym} 6089 290 0 1 {name=l212 lab=re2_addr_2_}
C {devices/lab_pin.sym} 6389 290 0 0 {name=l213 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 6389 310 0 0 {name=l214 lab=net97}
C {devices/lab_pin.sym} 6389 330 0 0 {name=l215 lab=net60}
C {devices/lab_pin.sym} 6569 290 0 1 {name=l216 lab=re2_addr_3_}
C {devices/lab_pin.sym} 6869 290 0 0 {name=l217 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 6869 310 0 0 {name=l218 lab=_066_}
C {devices/lab_pin.sym} 6869 330 0 0 {name=l219 lab=net58}
C {devices/lab_pin.sym} 7049 290 0 1 {name=l220 lab=re2_addr_4_}
C {devices/lab_pin.sym} 7349 290 0 0 {name=l221 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 7349 310 0 0 {name=l222 lab=_067_}
C {devices/lab_pin.sym} 7349 330 0 0 {name=l223 lab=net62}
C {devices/lab_pin.sym} 7529 290 0 1 {name=l224 lab=re2_addr_5_}
C {devices/lab_pin.sym} 7829 290 0 0 {name=l225 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 7829 310 0 0 {name=l226 lab=net102}
C {devices/lab_pin.sym} 7829 330 0 0 {name=l227 lab=net62}
C {devices/lab_pin.sym} 8009 290 0 1 {name=l228 lab=re2_addr_6_}
C {devices/lab_pin.sym} 8309 290 0 0 {name=l229 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 8309 310 0 0 {name=l230 lab=_002_}
C {devices/lab_pin.sym} 8309 330 0 0 {name=l231 lab=net59}
C {devices/lab_pin.sym} 8489 290 0 1 {name=l232 lab=net15}
C {devices/lab_pin.sym} 8789 290 0 0 {name=l233 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 8789 310 0 0 {name=l234 lab=_003_}
C {devices/lab_pin.sym} 8789 330 0 0 {name=l235 lab=net59}
C {devices/lab_pin.sym} 8969 290 0 1 {name=l236 lab=net16}
C {devices/lab_pin.sym} 9269 290 0 0 {name=l237 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 9269 310 0 0 {name=l238 lab=_004_}
C {devices/lab_pin.sym} 9269 330 0 0 {name=l239 lab=net59}
C {devices/lab_pin.sym} 9449 290 0 1 {name=l240 lab=net17}
C {devices/lab_pin.sym} 149 430 0 0 {name=l241 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 149 450 0 0 {name=l242 lab=_005_}
C {devices/lab_pin.sym} 149 470 0 0 {name=l243 lab=net58}
C {devices/lab_pin.sym} 329 430 0 1 {name=l244 lab=net18}
C {devices/lab_pin.sym} 629 430 0 0 {name=l245 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 629 450 0 0 {name=l246 lab=_006_}
C {devices/lab_pin.sym} 629 470 0 0 {name=l247 lab=net62}
C {devices/lab_pin.sym} 809 430 0 1 {name=l248 lab=net19}
C {devices/lab_pin.sym} 1109 430 0 0 {name=l249 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 1109 450 0 0 {name=l250 lab=_007_}
C {devices/lab_pin.sym} 1109 470 0 0 {name=l251 lab=net62}
C {devices/lab_pin.sym} 1289 430 0 1 {name=l252 lab=net20}
C {devices/lab_pin.sym} 1589 430 0 0 {name=l253 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 1589 450 0 0 {name=l254 lab=_008_}
C {devices/lab_pin.sym} 1589 470 0 0 {name=l255 lab=net62}
C {devices/lab_pin.sym} 1769 430 0 1 {name=l256 lab=net21}
C {devices/lab_pin.sym} 2069 430 0 0 {name=l257 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 2069 450 0 0 {name=l258 lab=_010_}
C {devices/lab_pin.sym} 2069 470 0 0 {name=l259 lab=net65}
C {devices/lab_pin.sym} 2249 430 0 1 {name=l260 lab=net31}
C {devices/lab_pin.sym} 2549 430 0 0 {name=l261 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 2549 450 0 0 {name=l262 lab=_009_}
C {devices/lab_pin.sym} 2549 470 0 0 {name=l263 lab=net66}
C {devices/lab_pin.sym} 2729 430 0 1 {name=l264 lab=net22}
C {devices/lab_pin.sym} 3029 430 0 0 {name=l265 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 3029 450 0 0 {name=l266 lab=net74}
C {devices/lab_pin.sym} 3029 470 0 0 {name=l267 lab=net65}
C {devices/lab_pin.sym} 3209 430 0 1 {name=l268 lab=rd_pend}
C {devices/lab_pin.sym} 3509 430 0 0 {name=l269 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 3509 450 0 0 {name=l270 lab=net73}
C {devices/lab_pin.sym} 3509 470 0 0 {name=l271 lab=net65}
C {devices/lab_pin.sym} 3689 430 0 1 {name=l272 lab=rd_tag}
C {devices/lab_pin.sym} 3989 430 0 0 {name=l273 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 3989 450 0 0 {name=l274 lab=_001_}
C {devices/lab_pin.sym} 3989 470 0 0 {name=l275 lab=net66}
C {devices/lab_pin.sym} 4169 430 0 1 {name=l276 lab=re_tag}
C {devices/lab_pin.sym} 4469 430 0 0 {name=l277 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 4469 450 0 0 {name=l278 lab=_000_}
C {devices/lab_pin.sym} 4469 470 0 0 {name=l279 lab=net66}
C {devices/lab_pin.sym} 4649 430 0 1 {name=l280 lab=re2_pend}
C {devices/lab_pin.sym} 4949 430 0 0 {name=l281 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 4949 450 0 0 {name=l282 lab=net12}
C {devices/lab_pin.sym} 4949 470 0 0 {name=l283 lab=net53}
C {devices/lab_pin.sym} 5129 430 0 1 {name=l284 lab=sclk_q_0_}
C {devices/lab_pin.sym} 5429 430 0 0 {name=l285 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 5429 450 0 0 {name=l286 lab=net71}
C {devices/lab_pin.sym} 5429 470 0 0 {name=l287 lab=net52}
C {devices/lab_pin.sym} 5609 430 0 1 {name=l288 lab=sclk_q_1_}
C {devices/lab_pin.sym} 5909 430 0 0 {name=l289 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 5909 450 0 0 {name=l290 lab=net72}
C {devices/lab_pin.sym} 5909 470 0 0 {name=l291 lab=net55}
C {devices/lab_pin.sym} 6089 430 0 1 {name=l292 lab=sclk_q_2_}
C {devices/lab_pin.sym} 6389 430 0 0 {name=l293 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 6389 450 0 0 {name=l294 lab=net2}
C {devices/lab_pin.sym} 6389 470 0 0 {name=l295 lab=net53}
C {devices/lab_pin.sym} 6569 430 0 1 {name=l296 lab=mosi_q_0_}
C {devices/lab_pin.sym} 6869 430 0 0 {name=l297 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 6869 450 0 0 {name=l298 lab=net70}
C {devices/lab_pin.sym} 6869 470 0 0 {name=l299 lab=net53}
C {devices/lab_pin.sym} 7049 430 0 1 {name=l300 lab=mosi_q_1_}
C {devices/lab_pin.sym} 7349 430 0 0 {name=l301 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 7349 450 0 0 {name=l302 lab=_011_}
C {devices/lab_pin.sym} 7349 470 0 0 {name=l303 lab=net55}
C {devices/lab_pin.sym} 7529 430 0 1 {name=l304 lab=first}
C {devices/lab_pin.sym} 7829 430 0 0 {name=l305 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 7829 450 0 0 {name=l306 lab=net1}
C {devices/lab_pin.sym} 7829 470 0 0 {name=l307 lab=net55}
C {devices/lab_pin.sym} 8009 430 0 1 {name=l308 lab=csn_q_0_}
C {devices/lab_pin.sym} 8309 430 0 0 {name=l309 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 8309 450 0 0 {name=l310 lab=net69}
C {devices/lab_pin.sym} 8309 470 0 0 {name=l311 lab=net55}
C {devices/lab_pin.sym} 8489 430 0 1 {name=l312 lab=csn_q_1_}
C {devices/lab_pin.sym} 149 740 0 0 {name=l313 lab=net65}
C {devices/lab_pin.sym} 229 740 0 1 {name=l314 lab=net66}
C {devices/lab_pin.sym} 629 740 0 0 {name=l315 lab=net52}
C {devices/lab_pin.sym} 709 740 0 1 {name=l316 lab=net53}
C {devices/lab_pin.sym} 1109 740 0 0 {name=l317 lab=net54}
C {devices/lab_pin.sym} 1189 740 0 1 {name=l318 lab=net55}
C {devices/lab_pin.sym} 1589 740 0 0 {name=l319 lab=net58}
C {devices/lab_pin.sym} 1669 740 0 1 {name=l320 lab=net59}
C {devices/lab_pin.sym} 2069 740 0 0 {name=l321 lab=net61}
C {devices/lab_pin.sym} 2149 740 0 1 {name=l322 lab=net62}
C {devices/lab_pin.sym} 2549 740 0 0 {name=l323 lab=net63}
C {devices/lab_pin.sym} 2629 740 0 1 {name=l324 lab=net64}
C {devices/lab_pin.sym} 3029 740 0 0 {name=l325 lab=net38}
C {devices/lab_pin.sym} 3109 740 0 1 {name=l326 lab=net39}
C {devices/lab_pin.sym} 3509 740 0 0 {name=l327 lab=_097_}
C {devices/lab_pin.sym} 3589 740 0 1 {name=l328 lab=net33}
C {devices/lab_pin.sym} 3989 740 0 0 {name=l329 lab=_070_}
C {devices/lab_pin.sym} 4069 740 0 1 {name=l330 lab=net41}
C {devices/lab_pin.sym} 4469 740 0 0 {name=l331 lab=mosi_q_1_}
C {devices/lab_pin.sym} 4549 740 0 1 {name=l332 lab=net42}
C {devices/lab_pin.sym} 4949 740 0 0 {name=l333 lab=rx_byte_7_}
C {devices/lab_pin.sym} 5029 740 0 1 {name=l334 lab=net43}
C {devices/lab_pin.sym} 5429 740 0 0 {name=l335 lab=rx_byte_5_}
C {devices/lab_pin.sym} 5509 740 0 1 {name=l336 lab=net44}
C {devices/lab_pin.sym} 5909 740 0 0 {name=l337 lab=net46}
C {devices/lab_pin.sym} 5989 740 0 1 {name=l338 lab=net45}
C {devices/lab_pin.sym} 6389 740 0 0 {name=l339 lab=rx_byte_1_}
C {devices/lab_pin.sym} 6469 740 0 1 {name=l340 lab=net48}
C {devices/lab_pin.sym} 6869 740 0 0 {name=l341 lab=net51}
C {devices/lab_pin.sym} 6949 740 0 1 {name=l342 lab=net50}
C {devices/lab_pin.sym} 7349 740 0 0 {name=l343 lab=_089_}
C {devices/lab_pin.sym} 7429 740 0 1 {name=l344 lab=net40}
C {devices/lab_pin.sym} 7829 740 0 0 {name=l345 lab=net13}
C {devices/lab_pin.sym} 7909 740 0 1 {name=l346 lab=miso}
C {devices/lab_pin.sym} 8309 740 0 0 {name=l347 lab=net14}
C {devices/lab_pin.sym} 8389 740 0 1 {name=l348 lab=miso_oe}
C {devices/lab_pin.sym} 8789 740 0 0 {name=l349 lab=net15}
C {devices/lab_pin.sym} 8869 740 0 1 {name=l350 lab=reg_addr[0]}
C {devices/lab_pin.sym} 9269 740 0 0 {name=l351 lab=net16}
C {devices/lab_pin.sym} 9349 740 0 1 {name=l352 lab=reg_addr[1]}
C {devices/lab_pin.sym} 149 860 0 0 {name=l353 lab=net17}
C {devices/lab_pin.sym} 229 860 0 1 {name=l354 lab=reg_addr[2]}
C {devices/lab_pin.sym} 629 860 0 0 {name=l355 lab=net18}
C {devices/lab_pin.sym} 709 860 0 1 {name=l356 lab=reg_addr[3]}
C {devices/lab_pin.sym} 1109 860 0 0 {name=l357 lab=net19}
C {devices/lab_pin.sym} 1189 860 0 1 {name=l358 lab=reg_addr[4]}
C {devices/lab_pin.sym} 1589 860 0 0 {name=l359 lab=net20}
C {devices/lab_pin.sym} 1669 860 0 1 {name=l360 lab=reg_addr[5]}
C {devices/lab_pin.sym} 2069 860 0 0 {name=l361 lab=net21}
C {devices/lab_pin.sym} 2149 860 0 1 {name=l362 lab=reg_addr[6]}
C {devices/lab_pin.sym} 2549 860 0 0 {name=l363 lab=net22}
C {devices/lab_pin.sym} 2629 860 0 1 {name=l364 lab=reg_re}
C {devices/lab_pin.sym} 3029 860 0 0 {name=l365 lab=net23}
C {devices/lab_pin.sym} 3109 860 0 1 {name=l366 lab=reg_wdata[0]}
C {devices/lab_pin.sym} 3509 860 0 0 {name=l367 lab=net24}
C {devices/lab_pin.sym} 3589 860 0 1 {name=l368 lab=reg_wdata[1]}
C {devices/lab_pin.sym} 3989 860 0 0 {name=l369 lab=net25}
C {devices/lab_pin.sym} 4069 860 0 1 {name=l370 lab=reg_wdata[2]}
C {devices/lab_pin.sym} 4469 860 0 0 {name=l371 lab=net26}
C {devices/lab_pin.sym} 4549 860 0 1 {name=l372 lab=reg_wdata[3]}
C {devices/lab_pin.sym} 4949 860 0 0 {name=l373 lab=net27}
C {devices/lab_pin.sym} 5029 860 0 1 {name=l374 lab=reg_wdata[4]}
C {devices/lab_pin.sym} 5429 860 0 0 {name=l375 lab=net28}
C {devices/lab_pin.sym} 5509 860 0 1 {name=l376 lab=reg_wdata[5]}
C {devices/lab_pin.sym} 5909 860 0 0 {name=l377 lab=net29}
C {devices/lab_pin.sym} 5989 860 0 1 {name=l378 lab=reg_wdata[6]}
C {devices/lab_pin.sym} 6389 860 0 0 {name=l379 lab=net30}
C {devices/lab_pin.sym} 6469 860 0 1 {name=l380 lab=reg_wdata[7]}
C {devices/lab_pin.sym} 6869 860 0 0 {name=l381 lab=net31}
C {devices/lab_pin.sym} 6949 860 0 1 {name=l382 lab=reg_we}
C {devices/lab_pin.sym} 7349 860 0 0 {name=l383 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 7429 860 0 1 {name=l384 lab=nc_clkload0_X}
C {devices/lab_pin.sym} 7829 860 0 0 {name=l385 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 7909 860 0 1 {name=l386 lab=nc_clkload1_X}
C {devices/lab_pin.sym} 8309 860 0 0 {name=l387 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 8389 860 0 1 {name=l388 lab=nc_clkload2_X}
C {devices/lab_pin.sym} 8789 860 0 0 {name=l389 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 8869 860 0 1 {name=l390 lab=nc_clkload3_X}
C {devices/lab_pin.sym} 9269 860 0 0 {name=l391 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 9349 860 0 1 {name=l392 lab=nc_clkload4_X}
C {devices/lab_pin.sym} 149 980 0 0 {name=l393 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 229 980 0 1 {name=l394 lab=nc_clkload5_X}
C {devices/lab_pin.sym} 629 980 0 0 {name=l395 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 709 980 0 1 {name=l396 lab=nc_clkload6_X}
C {devices/lab_pin.sym} 1109 980 0 0 {name=l397 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 1189 980 0 1 {name=l398 lab=nc_clkload7_X}
C {devices/lab_pin.sym} 1589 980 0 0 {name=l399 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 1669 980 0 1 {name=l400 lab=nc_clkload8_X}
C {devices/lab_pin.sym} 2069 980 0 0 {name=l401 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 2149 980 0 1 {name=l402 lab=nc_clkload9_X}
C {devices/lab_pin.sym} 2549 980 0 0 {name=l403 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 2629 980 0 1 {name=l404 lab=nc_clkload10_X}
C {devices/lab_pin.sym} 3029 980 0 0 {name=l405 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 3109 980 0 1 {name=l406 lab=nc_clkload11_X}
C {devices/lab_pin.sym} 3509 980 0 0 {name=l407 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 3589 980 0 1 {name=l408 lab=nc_clkload12_X}
C {devices/lab_pin.sym} 3989 980 0 0 {name=l409 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 4069 980 0 1 {name=l410 lab=nc_clkload13_X}
C {devices/lab_pin.sym} 4469 980 0 0 {name=l411 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 4549 980 0 1 {name=l412 lab=nc_clkload14_X}
C {devices/lab_pin.sym} 4949 980 0 0 {name=l413 lab=clknet_0_clk}
C {devices/lab_pin.sym} 5029 980 0 1 {name=l414 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 5429 980 0 0 {name=l415 lab=clknet_0_clk}
C {devices/lab_pin.sym} 5509 980 0 1 {name=l416 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 5909 980 0 0 {name=l417 lab=clknet_0_clk}
C {devices/lab_pin.sym} 5989 980 0 1 {name=l418 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 6389 980 0 0 {name=l419 lab=clknet_0_clk}
C {devices/lab_pin.sym} 6469 980 0 1 {name=l420 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 6869 980 0 0 {name=l421 lab=clknet_0_clk}
C {devices/lab_pin.sym} 6949 980 0 1 {name=l422 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 7349 980 0 0 {name=l423 lab=clknet_0_clk}
C {devices/lab_pin.sym} 7429 980 0 1 {name=l424 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 7829 980 0 0 {name=l425 lab=clknet_0_clk}
C {devices/lab_pin.sym} 7909 980 0 1 {name=l426 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 8309 980 0 0 {name=l427 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8389 980 0 1 {name=l428 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 8789 980 0 0 {name=l429 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8869 980 0 1 {name=l430 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 9269 980 0 0 {name=l431 lab=clknet_0_clk}
C {devices/lab_pin.sym} 9349 980 0 1 {name=l432 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 149 1100 0 0 {name=l433 lab=clknet_0_clk}
C {devices/lab_pin.sym} 229 1100 0 1 {name=l434 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 629 1100 0 0 {name=l435 lab=clknet_0_clk}
C {devices/lab_pin.sym} 709 1100 0 1 {name=l436 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 1109 1100 0 0 {name=l437 lab=clknet_0_clk}
C {devices/lab_pin.sym} 1189 1100 0 1 {name=l438 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 1589 1100 0 0 {name=l439 lab=clknet_0_clk}
C {devices/lab_pin.sym} 1669 1100 0 1 {name=l440 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 2069 1100 0 0 {name=l441 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2149 1100 0 1 {name=l442 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 2549 1100 0 0 {name=l443 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2629 1100 0 1 {name=l444 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 3029 1100 0 0 {name=l445 lab=clk}
C {devices/lab_pin.sym} 3109 1100 0 1 {name=l446 lab=clknet_0_clk}
C {devices/lab_pin.sym} 3509 1100 0 0 {name=l447 lab=_143_}
C {devices/lab_pin.sym} 3589 1100 0 1 {name=l448 lab=net32}
C {devices/lab_pin.sym} 3989 1100 0 0 {name=l449 lab=_091_}
C {devices/lab_pin.sym} 4069 1100 0 1 {name=l450 lab=net34}
C {devices/lab_pin.sym} 4469 1100 0 0 {name=l451 lab=_093_}
C {devices/lab_pin.sym} 4549 1100 0 1 {name=l452 lab=net35}
C {devices/lab_pin.sym} 4949 1100 0 0 {name=l453 lab=_093_}
C {devices/lab_pin.sym} 5029 1100 0 1 {name=l454 lab=net36}
C {devices/lab_pin.sym} 5429 1100 0 0 {name=l455 lab=net38}
C {devices/lab_pin.sym} 5509 1100 0 1 {name=l456 lab=net37}
C {devices/lab_pin.sym} 5909 1100 0 0 {name=l457 lab=_089_}
C {devices/lab_pin.sym} 5989 1100 0 1 {name=l458 lab=net38}
C {devices/lab_pin.sym} 6389 1100 0 0 {name=l459 lab=rx_byte_4_}
C {devices/lab_pin.sym} 6469 1100 0 1 {name=l460 lab=net46}
C {devices/lab_pin.sym} 6869 1100 0 0 {name=l461 lab=rx_byte_2_}
C {devices/lab_pin.sym} 6949 1100 0 1 {name=l462 lab=net47}
C {devices/lab_pin.sym} 7349 1100 0 0 {name=l463 lab=rx_byte_1_}
C {devices/lab_pin.sym} 7429 1100 0 1 {name=l464 lab=net49}
C {devices/lab_pin.sym} 7829 1100 0 0 {name=l465 lab=first}
C {devices/lab_pin.sym} 7909 1100 0 1 {name=l466 lab=net51}
C {devices/lab_pin.sym} 8309 1100 0 0 {name=l467 lab=net57}
C {devices/lab_pin.sym} 8389 1100 0 1 {name=l468 lab=net52}
C {devices/lab_pin.sym} 8789 1100 0 0 {name=l469 lab=net57}
C {devices/lab_pin.sym} 8869 1100 0 1 {name=l470 lab=net54}
C {devices/lab_pin.sym} 9269 1100 0 0 {name=l471 lab=net57}
C {devices/lab_pin.sym} 9349 1100 0 1 {name=l472 lab=net56}
C {devices/lab_pin.sym} 149 1220 0 0 {name=l473 lab=net11}
C {devices/lab_pin.sym} 229 1220 0 1 {name=l474 lab=net57}
C {devices/lab_pin.sym} 629 1220 0 0 {name=l475 lab=net61}
C {devices/lab_pin.sym} 709 1220 0 1 {name=l476 lab=net58}
C {devices/lab_pin.sym} 1109 1220 0 0 {name=l477 lab=net62}
C {devices/lab_pin.sym} 1189 1220 0 1 {name=l478 lab=net60}
C {devices/lab_pin.sym} 1589 1220 0 0 {name=l479 lab=net68}
C {devices/lab_pin.sym} 1669 1220 0 1 {name=l480 lab=net61}
C {devices/lab_pin.sym} 2069 1220 0 0 {name=l481 lab=net68}
C {devices/lab_pin.sym} 2149 1220 0 1 {name=l482 lab=net63}
C {devices/lab_pin.sym} 2549 1220 0 0 {name=l483 lab=net68}
C {devices/lab_pin.sym} 2629 1220 0 1 {name=l484 lab=net65}
C {devices/lab_pin.sym} 3029 1220 0 0 {name=l485 lab=net68}
C {devices/lab_pin.sym} 3109 1220 0 1 {name=l486 lab=net67}
C {devices/lab_pin.sym} 3509 1220 0 0 {name=l487 lab=net11}
C {devices/lab_pin.sym} 3589 1220 0 1 {name=l488 lab=net68}
C {devices/lab_pin.sym} 3989 1220 0 0 {name=l489 lab=csn_q_0_}
C {devices/lab_pin.sym} 4069 1220 0 1 {name=l490 lab=net69}
C {devices/lab_pin.sym} 4469 1220 0 0 {name=l491 lab=mosi_q_0_}
C {devices/lab_pin.sym} 4549 1220 0 1 {name=l492 lab=net70}
C {devices/lab_pin.sym} 4949 1220 0 0 {name=l493 lab=sclk_q_0_}
C {devices/lab_pin.sym} 5029 1220 0 1 {name=l494 lab=net71}
C {devices/lab_pin.sym} 5429 1220 0 0 {name=l495 lab=sclk_q_1_}
C {devices/lab_pin.sym} 5509 1220 0 1 {name=l496 lab=net72}
C {devices/lab_pin.sym} 5909 1220 0 0 {name=l497 lab=re_tag}
C {devices/lab_pin.sym} 5989 1220 0 1 {name=l498 lab=net73}
C {devices/lab_pin.sym} 6389 1220 0 0 {name=l499 lab=net22}
C {devices/lab_pin.sym} 6469 1220 0 1 {name=l500 lab=net74}
C {devices/lab_pin.sym} 6869 1220 0 0 {name=l501 lab=re2_addr_0_}
C {devices/lab_pin.sym} 6949 1220 0 1 {name=l502 lab=net75}
C {devices/lab_pin.sym} 7349 1220 0 0 {name=l503 lab=re2_addr_5_}
C {devices/lab_pin.sym} 7429 1220 0 1 {name=l504 lab=net76}
C {devices/lab_pin.sym} 7829 1220 0 0 {name=l505 lab=net24}
C {devices/lab_pin.sym} 7909 1220 0 1 {name=l506 lab=net77}
C {devices/lab_pin.sym} 8309 1220 0 0 {name=l507 lab=buf0_0_}
C {devices/lab_pin.sym} 8389 1220 0 1 {name=l508 lab=net78}
C {devices/lab_pin.sym} 8789 1220 0 0 {name=l509 lab=net29}
C {devices/lab_pin.sym} 8869 1220 0 1 {name=l510 lab=net79}
C {devices/lab_pin.sym} 9269 1220 0 0 {name=l511 lab=net23}
C {devices/lab_pin.sym} 9349 1220 0 1 {name=l512 lab=net80}
C {devices/lab_pin.sym} 149 1340 0 0 {name=l513 lab=_012_}
C {devices/lab_pin.sym} 229 1340 0 1 {name=l514 lab=net81}
C {devices/lab_pin.sym} 629 1340 0 0 {name=l515 lab=net25}
C {devices/lab_pin.sym} 709 1340 0 1 {name=l516 lab=net82}
C {devices/lab_pin.sym} 1109 1340 0 0 {name=l517 lab=net28}
C {devices/lab_pin.sym} 1189 1340 0 1 {name=l518 lab=net83}
C {devices/lab_pin.sym} 1589 1340 0 0 {name=l519 lab=_017_}
C {devices/lab_pin.sym} 1669 1340 0 1 {name=l520 lab=net84}
C {devices/lab_pin.sym} 2069 1340 0 0 {name=l521 lab=net26}
C {devices/lab_pin.sym} 2149 1340 0 1 {name=l522 lab=net85}
C {devices/lab_pin.sym} 2549 1340 0 0 {name=l523 lab=re2_addr_1_}
C {devices/lab_pin.sym} 2629 1340 0 1 {name=l524 lab=net86}
C {devices/lab_pin.sym} 3029 1340 0 0 {name=l525 lab=_063_}
C {devices/lab_pin.sym} 3109 1340 0 1 {name=l526 lab=net87}
C {devices/lab_pin.sym} 3509 1340 0 0 {name=l527 lab=re2_addr_2_}
C {devices/lab_pin.sym} 3589 1340 0 1 {name=l528 lab=net88}
C {devices/lab_pin.sym} 3989 1340 0 0 {name=l529 lab=rx_byte_7_}
C {devices/lab_pin.sym} 4069 1340 0 1 {name=l530 lab=net89}
C {devices/lab_pin.sym} 4469 1340 0 0 {name=l531 lab=_019_}
C {devices/lab_pin.sym} 4549 1340 0 1 {name=l532 lab=net90}
C {devices/lab_pin.sym} 4949 1340 0 0 {name=l533 lab=tx_sr_0_}
C {devices/lab_pin.sym} 5029 1340 0 1 {name=l534 lab=net91}
C {devices/lab_pin.sym} 5429 1340 0 0 {name=l535 lab=_030_}
C {devices/lab_pin.sym} 5509 1340 0 1 {name=l536 lab=net92}
C {devices/lab_pin.sym} 5909 1340 0 0 {name=l537 lab=tx_sr_5_}
C {devices/lab_pin.sym} 5989 1340 0 1 {name=l538 lab=net93}
C {devices/lab_pin.sym} 6389 1340 0 0 {name=l539 lab=re2_addr_4_}
C {devices/lab_pin.sym} 6469 1340 0 1 {name=l540 lab=net94}
C {devices/lab_pin.sym} 6869 1340 0 0 {name=l541 lab=tx_sr_3_}
C {devices/lab_pin.sym} 6949 1340 0 1 {name=l542 lab=net95}
C {devices/lab_pin.sym} 7349 1340 0 0 {name=l543 lab=re2_addr_3_}
C {devices/lab_pin.sym} 7429 1340 0 1 {name=l544 lab=net96}
C {devices/lab_pin.sym} 7829 1340 0 0 {name=l545 lab=_065_}
C {devices/lab_pin.sym} 7909 1340 0 1 {name=l546 lab=net97}
C {devices/lab_pin.sym} 8309 1340 0 0 {name=l547 lab=tx_sr_4_}
C {devices/lab_pin.sym} 8389 1340 0 1 {name=l548 lab=net98}
C {devices/lab_pin.sym} 8789 1340 0 0 {name=l549 lab=tx_sr_2_}
C {devices/lab_pin.sym} 8869 1340 0 1 {name=l550 lab=net99}
C {devices/lab_pin.sym} 9269 1340 0 0 {name=l551 lab=tx_sr_6_}
C {devices/lab_pin.sym} 9349 1340 0 1 {name=l552 lab=net100}
C {devices/lab_pin.sym} 149 1460 0 0 {name=l553 lab=re2_addr_6_}
C {devices/lab_pin.sym} 229 1460 0 1 {name=l554 lab=net101}
C {devices/lab_pin.sym} 629 1460 0 0 {name=l555 lab=_068_}
C {devices/lab_pin.sym} 709 1460 0 1 {name=l556 lab=net102}
C {devices/lab_pin.sym} 1109 1460 0 0 {name=l557 lab=tx_sr_1_}
C {devices/lab_pin.sym} 1189 1460 0 1 {name=l558 lab=net103}
C {devices/lab_pin.sym} 1589 1460 0 0 {name=l559 lab=buf1_0_}
C {devices/lab_pin.sym} 1669 1460 0 1 {name=l560 lab=net104}
C {devices/lab_pin.sym} 2069 1460 0 0 {name=l561 lab=net27}
C {devices/lab_pin.sym} 2149 1460 0 1 {name=l562 lab=net105}
C {devices/lab_pin.sym} 2549 1460 0 0 {name=l563 lab=net13}
C {devices/lab_pin.sym} 2629 1460 0 1 {name=l564 lab=net106}
C {devices/lab_pin.sym} 3029 1460 0 0 {name=l565 lab=buf0_4_}
C {devices/lab_pin.sym} 3109 1460 0 1 {name=l566 lab=net107}
C {devices/lab_pin.sym} 3509 1460 0 0 {name=l567 lab=buf0_1_}
C {devices/lab_pin.sym} 3589 1460 0 1 {name=l568 lab=net108}
C {devices/lab_pin.sym} 3989 1460 0 0 {name=l569 lab=buf0_2_}
C {devices/lab_pin.sym} 4069 1460 0 1 {name=l570 lab=net109}
C {devices/lab_pin.sym} 4469 1460 0 0 {name=l571 lab=buf0_3_}
C {devices/lab_pin.sym} 4549 1460 0 1 {name=l572 lab=net110}
C {devices/lab_pin.sym} 4949 1460 0 0 {name=l573 lab=buf0_6_}
C {devices/lab_pin.sym} 5029 1460 0 1 {name=l574 lab=net111}
C {devices/lab_pin.sym} 5429 1460 0 0 {name=l575 lab=buf0_7_}
C {devices/lab_pin.sym} 5509 1460 0 1 {name=l576 lab=net112}
C {devices/lab_pin.sym} 5909 1460 0 0 {name=l577 lab=buf0_5_}
C {devices/lab_pin.sym} 5989 1460 0 1 {name=l578 lab=net113}
C {devices/lab_pin.sym} 6389 1460 0 0 {name=l579 lab=buf1_3_}
C {devices/lab_pin.sym} 6469 1460 0 1 {name=l580 lab=net114}
C {devices/lab_pin.sym} 6869 1460 0 0 {name=l581 lab=buf1_2_}
C {devices/lab_pin.sym} 6949 1460 0 1 {name=l582 lab=net115}
C {devices/lab_pin.sym} 7349 1460 0 0 {name=l583 lab=rx_byte_2_}
C {devices/lab_pin.sym} 7429 1460 0 1 {name=l584 lab=net116}
C {devices/lab_pin.sym} 7829 1460 0 0 {name=l585 lab=buf1_7_}
C {devices/lab_pin.sym} 7909 1460 0 1 {name=l586 lab=net117}
C {devices/lab_pin.sym} 8309 1460 0 0 {name=l587 lab=buf1_6_}
C {devices/lab_pin.sym} 8389 1460 0 1 {name=l588 lab=net118}
C {devices/lab_pin.sym} 8789 1460 0 0 {name=l589 lab=ptr_6_}
C {devices/lab_pin.sym} 8869 1460 0 1 {name=l590 lab=net119}
C {devices/lab_pin.sym} 9269 1460 0 0 {name=l591 lab=buf1_5_}
C {devices/lab_pin.sym} 9349 1460 0 1 {name=l592 lab=net120}
C {devices/lab_pin.sym} 149 1580 0 0 {name=l593 lab=buf1_4_}
C {devices/lab_pin.sym} 229 1580 0 1 {name=l594 lab=net121}
C {devices/lab_pin.sym} 629 1580 0 0 {name=l595 lab=buf1_1_}
C {devices/lab_pin.sym} 709 1580 0 1 {name=l596 lab=net122}
C {devices/lab_pin.sym} 1109 1580 0 0 {name=l597 lab=rw}
C {devices/lab_pin.sym} 1189 1580 0 1 {name=l598 lab=net123}
C {devices/lab_pin.sym} 1589 1580 0 0 {name=l599 lab=csn_q_1_}
C {devices/lab_pin.sym} 1669 1580 0 1 {name=l600 lab=net124}
C {devices/lab_pin.sym} 2069 1580 0 0 {name=l601 lab=ptr_4_}
C {devices/lab_pin.sym} 2149 1580 0 1 {name=l602 lab=net125}
C {devices/lab_pin.sym} 2549 1580 0 0 {name=l603 lab=rx_byte_5_}
C {devices/lab_pin.sym} 2629 1580 0 1 {name=l604 lab=net126}
C {devices/lab_pin.sym} 3029 1580 0 0 {name=l605 lab=ptr_0_}
C {devices/lab_pin.sym} 3109 1580 0 1 {name=l606 lab=net127}
C {devices/lab_pin.sym} 3509 1580 0 0 {name=l607 lab=bitcnt_1_}
C {devices/lab_pin.sym} 3589 1580 0 1 {name=l608 lab=net128}
C {devices/lab_pin.sym} 3989 1580 0 0 {name=l609 lab=ptr_3_}
C {devices/lab_pin.sym} 4069 1580 0 1 {name=l610 lab=net129}
C {devices/lab_pin.sym} 4469 1580 0 0 {name=l611 lab=ptr_2_}
C {devices/lab_pin.sym} 4549 1580 0 1 {name=l612 lab=net130}
C {devices/lab_pin.sym} 4949 1580 0 0 {name=l613 lab=bitcnt_2_}
C {devices/lab_pin.sym} 5029 1580 0 1 {name=l614 lab=net131}
C {devices/lab_pin.sym} 5429 1580 0 0 {name=l615 lab=bitcnt_0_}
C {devices/lab_pin.sym} 5509 1580 0 1 {name=l616 lab=net132}
C {devices/lab_pin.sym} 5909 1580 0 0 {name=l617 lab=ptr_5_}
C {devices/lab_pin.sym} 5989 1580 0 1 {name=l618 lab=net133}
C {devices/lab_pin.sym} 6389 1580 0 0 {name=l619 lab=re2_addr_3_}
C {devices/lab_pin.sym} 6469 1580 0 1 {name=l620 lab=net134}
C {devices/lab_pin.sym} 6869 1580 0 0 {name=l621 lab=cs_n}
C {devices/lab_pin.sym} 6949 1580 0 1 {name=l622 lab=net1}
C {devices/lab_pin.sym} 7349 1580 0 0 {name=l623 lab=mosi}
C {devices/lab_pin.sym} 7429 1580 0 1 {name=l624 lab=net2}
C {devices/lab_pin.sym} 7829 1580 0 0 {name=l625 lab=reg_rdata[0]}
C {devices/lab_pin.sym} 7909 1580 0 1 {name=l626 lab=net3}
C {devices/lab_pin.sym} 8309 1580 0 0 {name=l627 lab=reg_rdata[1]}
C {devices/lab_pin.sym} 8389 1580 0 1 {name=l628 lab=net4}
C {devices/lab_pin.sym} 8789 1580 0 0 {name=l629 lab=reg_rdata[2]}
C {devices/lab_pin.sym} 8869 1580 0 1 {name=l630 lab=net5}
C {devices/lab_pin.sym} 9269 1580 0 0 {name=l631 lab=reg_rdata[3]}
C {devices/lab_pin.sym} 9349 1580 0 1 {name=l632 lab=net6}
C {devices/lab_pin.sym} 149 1700 0 0 {name=l633 lab=reg_rdata[4]}
C {devices/lab_pin.sym} 229 1700 0 1 {name=l634 lab=net7}
C {devices/lab_pin.sym} 629 1700 0 0 {name=l635 lab=reg_rdata[5]}
C {devices/lab_pin.sym} 709 1700 0 1 {name=l636 lab=net8}
C {devices/lab_pin.sym} 1109 1700 0 0 {name=l637 lab=reg_rdata[6]}
C {devices/lab_pin.sym} 1189 1700 0 1 {name=l638 lab=net9}
C {devices/lab_pin.sym} 1589 1700 0 0 {name=l639 lab=reg_rdata[7]}
C {devices/lab_pin.sym} 1669 1700 0 1 {name=l640 lab=net10}
C {devices/lab_pin.sym} 2069 1700 0 0 {name=l641 lab=rst_n}
C {devices/lab_pin.sym} 2149 1700 0 1 {name=l642 lab=net11}
C {devices/lab_pin.sym} 2549 1700 0 0 {name=l643 lab=sclk}
C {devices/lab_pin.sym} 2629 1700 0 1 {name=l644 lab=net12}
C {devices/lab_pin.sym} 149 1970 0 0 {name=l645 lab=_098_}
C {devices/lab_pin.sym} 149 2010 0 0 {name=l646 lab=_119_}
C {devices/lab_pin.sym} 149 2050 0 0 {name=l647 lab=net49}
C {devices/lab_pin.sym} 149 2090 0 0 {name=l648 lab=_000_}
C {devices/lab_pin.sym} 309 2030 0 1 {name=l649 lab=_120_}
C {devices/lab_pin.sym} 629 1970 0 0 {name=l650 lab=_098_}
C {devices/lab_pin.sym} 629 2010 0 0 {name=l651 lab=_123_}
C {devices/lab_pin.sym} 629 2050 0 0 {name=l652 lab=net47}
C {devices/lab_pin.sym} 629 2090 0 0 {name=l653 lab=_000_}
C {devices/lab_pin.sym} 789 2030 0 1 {name=l654 lab=_125_}
C {devices/lab_pin.sym} 1109 1970 0 0 {name=l655 lab=_187_}
C {devices/lab_pin.sym} 1109 2010 0 0 {name=l656 lab=_098_}
C {devices/lab_pin.sym} 1109 2050 0 0 {name=l657 lab=net133}
C {devices/lab_pin.sym} 1109 2090 0 0 {name=l658 lab=_184_}
C {devices/lab_pin.sym} 1269 2030 0 1 {name=l659 lab=_059_}
C {devices/lab_pin.sym} 1589 1970 0 0 {name=l660 lab=_190_}
C {devices/lab_pin.sym} 1589 2010 0 0 {name=l661 lab=_191_}
C {devices/lab_pin.sym} 1589 2050 0 0 {name=l662 lab=net119}
C {devices/lab_pin.sym} 1589 2090 0 0 {name=l663 lab=_184_}
C {devices/lab_pin.sym} 1749 2030 0 1 {name=l664 lab=_060_}
C {devices/lab_pin.sym} 2069 1970 0 0 {name=l665 lab=_103_}
C {devices/lab_pin.sym} 2069 2010 0 0 {name=l666 lab=_109_}
C {devices/lab_pin.sym} 2069 2050 0 0 {name=l667 lab=_115_}
C {devices/lab_pin.sym} 2229 2010 0 1 {name=l668 lab=_003_}
C {devices/lab_pin.sym} 2549 1970 0 0 {name=l669 lab=_103_}
C {devices/lab_pin.sym} 2549 2010 0 0 {name=l670 lab=_116_}
C {devices/lab_pin.sym} 2549 2050 0 0 {name=l671 lab=_120_}
C {devices/lab_pin.sym} 2709 2010 0 1 {name=l672 lab=_004_}
C {devices/lab_pin.sym} 3029 1970 0 0 {name=l673 lab=_103_}
C {devices/lab_pin.sym} 3029 2010 0 0 {name=l674 lab=_124_}
C {devices/lab_pin.sym} 3029 2050 0 0 {name=l675 lab=_125_}
C {devices/lab_pin.sym} 3189 2010 0 1 {name=l676 lab=_005_}
C {devices/lab_pin.sym} 3509 1970 0 0 {name=l677 lab=net45}
C {devices/lab_pin.sym} 3509 2010 0 0 {name=l678 lab=_122_}
C {devices/lab_pin.sym} 3509 2050 0 0 {name=l679 lab=net44}
C {devices/lab_pin.sym} 3669 2010 0 1 {name=l680 lab=_131_}
C {devices/lab_pin.sym} 3989 1970 0 0 {name=l681 lab=net43}
C {devices/lab_pin.sym} 3989 2010 0 0 {name=l682 lab=net48}
C {devices/lab_pin.sym} 3989 2050 0 0 {name=l683 lab=net47}
C {devices/lab_pin.sym} 4149 2010 0 1 {name=l684 lab=_170_}
C {devices/lab_pin.sym} 4469 1970 0 0 {name=l685 lab=net76}
C {devices/lab_pin.sym} 4469 2010 0 0 {name=l686 lab=net34}
C {devices/lab_pin.sym} 4469 2050 0 0 {name=l687 lab=_136_}
C {devices/lab_pin.sym} 4629 2010 0 1 {name=l688 lab=_067_}
C {devices/lab_pin.sym} 4949 1970 0 0 {name=l689 lab=net42}
C {devices/lab_pin.sym} 4949 2010 0 0 {name=l690 lab=net48}
C {devices/lab_pin.sym} 4949 2050 0 0 {name=l691 lab=net47}
C {devices/lab_pin.sym} 5109 2010 0 1 {name=l692 lab=_117_}
C {devices/lab_pin.sym} 5429 1970 0 0 {name=l693 lab=_069_}
C {devices/lab_pin.sym} 5429 2010 0 0 {name=l694 lab=net41}
C {devices/lab_pin.sym} 5429 2050 0 0 {name=l695 lab=net33}
C {devices/lab_pin.sym} 5589 2010 0 1 {name=l696 lab=_011_}
C {devices/lab_pin.sym} 5909 1970 0 0 {name=l697 lab=net51}
C {devices/lab_pin.sym} 5909 2010 0 0 {name=l698 lab=_165_}
C {devices/lab_pin.sym} 5909 2050 0 0 {name=l699 lab=_166_}
C {devices/lab_pin.sym} 6069 2010 0 1 {name=l700 lab=_167_}
C {devices/lab_pin.sym} 6389 1970 0 0 {name=l701 lab=_073_}
C {devices/lab_pin.sym} 6389 2010 0 0 {name=l702 lab=_169_}
C {devices/lab_pin.sym} 6389 2050 0 0 {name=l703 lab=_178_}
C {devices/lab_pin.sym} 6549 2010 0 1 {name=l704 lab=_057_}
C {devices/lab_pin.sym} 6869 1970 0 0 {name=l705 lab=net45}
C {devices/lab_pin.sym} 6869 2010 0 0 {name=l706 lab=_176_}
C {devices/lab_pin.sym} 6869 2050 0 0 {name=l707 lab=_179_}
C {devices/lab_pin.sym} 7029 2010 0 1 {name=l708 lab=_180_}
C {devices/lab_pin.sym} 7349 1970 0 0 {name=l709 lab=net45}
C {devices/lab_pin.sym} 7349 2010 0 0 {name=l710 lab=_176_}
C {devices/lab_pin.sym} 7349 2050 0 0 {name=l711 lab=net44}
C {devices/lab_pin.sym} 7509 2010 0 1 {name=l712 lab=_185_}
C {devices/lab_pin.sym} 7829 1970 0 0 {name=l713 lab=net42}
C {devices/lab_pin.sym} 7829 2010 0 0 {name=l714 lab=_000_}
C {devices/lab_pin.sym} 7829 2050 0 0 {name=l715 lab=net33}
C {devices/lab_pin.sym} 7829 2090 0 0 {name=l716 lab=_114_}
C {devices/lab_pin.sym} 7989 2030 0 1 {name=l717 lab=_115_}
C {devices/lab_pin.sym} 8309 1970 0 0 {name=l718 lab=net91}
C {devices/lab_pin.sym} 8309 2010 0 0 {name=l719 lab=net32}
C {devices/lab_pin.sym} 8309 2050 0 0 {name=l720 lab=_146_}
C {devices/lab_pin.sym} 8309 2090 0 0 {name=l721 lab=_099_}
C {devices/lab_pin.sym} 8469 2030 0 1 {name=l722 lab=_030_}
C {devices/lab_pin.sym} 8789 1970 0 0 {name=l723 lab=net103}
C {devices/lab_pin.sym} 8789 2010 0 0 {name=l724 lab=net32}
C {devices/lab_pin.sym} 8789 2050 0 0 {name=l725 lab=_149_}
C {devices/lab_pin.sym} 8789 2090 0 0 {name=l726 lab=net37}
C {devices/lab_pin.sym} 8949 2030 0 1 {name=l727 lab=_031_}
C {devices/lab_pin.sym} 9269 1970 0 0 {name=l728 lab=net99}
C {devices/lab_pin.sym} 9269 2010 0 0 {name=l729 lab=net32}
C {devices/lab_pin.sym} 9269 2050 0 0 {name=l730 lab=_151_}
C {devices/lab_pin.sym} 9269 2090 0 0 {name=l731 lab=net37}
C {devices/lab_pin.sym} 9429 2030 0 1 {name=l732 lab=_032_}
C {devices/lab_pin.sym} 149 2230 0 0 {name=l733 lab=net95}
C {devices/lab_pin.sym} 149 2270 0 0 {name=l734 lab=net32}
C {devices/lab_pin.sym} 149 2310 0 0 {name=l735 lab=_153_}
C {devices/lab_pin.sym} 149 2350 0 0 {name=l736 lab=net37}
C {devices/lab_pin.sym} 309 2290 0 1 {name=l737 lab=_033_}
C {devices/lab_pin.sym} 629 2230 0 0 {name=l738 lab=net98}
C {devices/lab_pin.sym} 629 2270 0 0 {name=l739 lab=_143_}
C {devices/lab_pin.sym} 629 2310 0 0 {name=l740 lab=_155_}
C {devices/lab_pin.sym} 629 2350 0 0 {name=l741 lab=net37}
C {devices/lab_pin.sym} 789 2290 0 1 {name=l742 lab=_034_}
C {devices/lab_pin.sym} 1109 2230 0 0 {name=l743 lab=net93}
C {devices/lab_pin.sym} 1109 2270 0 0 {name=l744 lab=net32}
C {devices/lab_pin.sym} 1109 2310 0 0 {name=l745 lab=_157_}
C {devices/lab_pin.sym} 1109 2350 0 0 {name=l746 lab=net37}
C {devices/lab_pin.sym} 1269 2290 0 1 {name=l747 lab=_035_}
C {devices/lab_pin.sym} 1589 2230 0 0 {name=l748 lab=net100}
C {devices/lab_pin.sym} 1589 2270 0 0 {name=l749 lab=net32}
C {devices/lab_pin.sym} 1589 2310 0 0 {name=l750 lab=_159_}
C {devices/lab_pin.sym} 1589 2350 0 0 {name=l751 lab=net39}
C {devices/lab_pin.sym} 1749 2290 0 1 {name=l752 lab=_036_}
C {devices/lab_pin.sym} 2069 2230 0 0 {name=l753 lab=net106}
C {devices/lab_pin.sym} 2069 2270 0 0 {name=l754 lab=net32}
C {devices/lab_pin.sym} 2069 2310 0 0 {name=l755 lab=_161_}
C {devices/lab_pin.sym} 2069 2350 0 0 {name=l756 lab=net38}
C {devices/lab_pin.sym} 2229 2290 0 1 {name=l757 lab=_037_}
C {devices/lab_pin.sym} 2549 2230 0 0 {name=l758 lab=net130}
C {devices/lab_pin.sym} 2549 2270 0 0 {name=l759 lab=_169_}
C {devices/lab_pin.sym} 2549 2310 0 0 {name=l760 lab=_173_}
C {devices/lab_pin.sym} 2549 2350 0 0 {name=l761 lab=_097_}
C {devices/lab_pin.sym} 2709 2290 0 1 {name=l762 lab=_056_}
C {devices/lab_pin.sym} 3029 2230 0 0 {name=l763 lab=net46}
C {devices/lab_pin.sym} 3029 2270 0 0 {name=l764 lab=net44}
C {devices/lab_pin.sym} 3029 2310 0 0 {name=l765 lab=_122_}
C {devices/lab_pin.sym} 3029 2350 0 0 {name=l766 lab=rx_byte_6_}
C {devices/lab_pin.sym} 3189 2290 0 1 {name=l767 lab=_139_}
C {devices/lab_pin.sym} 3509 2230 0 0 {name=l768 lab=_111_}
C {devices/lab_pin.sym} 3509 2270 0 0 {name=l769 lab=_138_}
C {devices/lab_pin.sym} 3509 2310 0 0 {name=l770 lab=_139_}
C {devices/lab_pin.sym} 3509 2350 0 0 {name=l771 lab=_137_}
C {devices/lab_pin.sym} 3669 2290 0 1 {name=l772 lab=_140_}
C {devices/lab_pin.sym} 3989 2230 0 0 {name=l773 lab=net40}
C {devices/lab_pin.sym} 3989 2270 0 0 {name=l774 lab=net35}
C {devices/lab_pin.sym} 3989 2310 0 0 {name=l775 lab=_105_}
C {devices/lab_pin.sym} 3989 2350 0 0 {name=l776 lab=ptr_1_}
C {devices/lab_pin.sym} 4149 2290 0 1 {name=l777 lab=_164_}
C {devices/lab_pin.sym} 4469 2230 0 0 {name=l778 lab=ptr_0_}
C {devices/lab_pin.sym} 4469 2270 0 0 {name=l779 lab=ptr_1_}
C {devices/lab_pin.sym} 4469 2310 0 0 {name=l780 lab=ptr_2_}
C {devices/lab_pin.sym} 4469 2350 0 0 {name=l781 lab=first}
C {devices/lab_pin.sym} 4629 2290 0 1 {name=l782 lab=_168_}
C {devices/lab_pin.sym} 4949 2230 0 0 {name=l783 lab=ptr_4_}
C {devices/lab_pin.sym} 4949 2270 0 0 {name=l784 lab=ptr_5_}
C {devices/lab_pin.sym} 4949 2310 0 0 {name=l785 lab=_174_}
C {devices/lab_pin.sym} 4949 2350 0 0 {name=l786 lab=net50}
C {devices/lab_pin.sym} 5109 2290 0 1 {name=l787 lab=_183_}
C {devices/lab_pin.sym} 5429 2230 0 0 {name=l788 lab=net45}
C {devices/lab_pin.sym} 5429 2270 0 0 {name=l789 lab=net44}
C {devices/lab_pin.sym} 5429 2310 0 0 {name=l790 lab=_176_}
C {devices/lab_pin.sym} 5429 2350 0 0 {name=l791 lab=net41}
C {devices/lab_pin.sym} 5589 2290 0 1 {name=l792 lab=_186_}
C {devices/lab_pin.sym} 5909 2230 0 0 {name=l793 lab=net45}
C {devices/lab_pin.sym} 5909 2270 0 0 {name=l794 lab=net44}
C {devices/lab_pin.sym} 5909 2310 0 0 {name=l795 lab=_176_}
C {devices/lab_pin.sym} 5909 2350 0 0 {name=l796 lab=_071_}
C {devices/lab_pin.sym} 6069 2290 0 1 {name=l797 lab=_189_}
C {devices/lab_pin.sym} 6389 2230 0 0 {name=l798 lab=_069_}
C {devices/lab_pin.sym} 6389 2270 0 0 {name=l799 lab=net123}
C {devices/lab_pin.sym} 6389 2310 0 0 {name=l800 lab=_096_}
C {devices/lab_pin.sym} 6389 2350 0 0 {name=l801 lab=_099_}
C {devices/lab_pin.sym} 6549 2290 0 1 {name=l802 lab=_061_}
C {devices/lab_pin.sym} 6869 2230 0 0 {name=l803 lab=net42}
C {devices/lab_pin.sym} 6869 2270 0 0 {name=l804 lab=net48}
C {devices/lab_pin.sym} 6869 2310 0 0 {name=l805 lab=net47}
C {devices/lab_pin.sym} 6869 2350 0 0 {name=l806 lab=rx_byte_3_}
C {devices/lab_pin.sym} 7029 2290 0 1 {name=l807 lab=_121_}
C {devices/lab_pin.sym} 7349 2230 0 0 {name=l808 lab=_110_}
C {devices/lab_pin.sym} 7349 2270 0 0 {name=l809 lab=_111_}
C {devices/lab_pin.sym} 7349 2310 0 0 {name=l810 lab=_113_}
C {devices/lab_pin.sym} 7349 2350 0 0 {name=l811 lab=ptr_1_}
C {devices/lab_pin.sym} 7349 2390 0 0 {name=l812 lab=net41}
C {devices/lab_pin.sym} 7509 2310 0 1 {name=l813 lab=_114_}
C {devices/lab_pin.sym} 7829 2230 0 0 {name=l814 lab=_111_}
C {devices/lab_pin.sym} 7829 2270 0 0 {name=l815 lab=_126_}
C {devices/lab_pin.sym} 7829 2310 0 0 {name=l816 lab=_127_}
C {devices/lab_pin.sym} 7829 2350 0 0 {name=l817 lab=ptr_4_}
C {devices/lab_pin.sym} 7829 2390 0 0 {name=l818 lab=net41}
C {devices/lab_pin.sym} 7989 2310 0 1 {name=l819 lab=_128_}
C {devices/lab_pin.sym} 8309 2230 0 0 {name=l820 lab=_111_}
C {devices/lab_pin.sym} 8309 2270 0 0 {name=l821 lab=_131_}
C {devices/lab_pin.sym} 8309 2310 0 0 {name=l822 lab=_132_}
C {devices/lab_pin.sym} 8309 2350 0 0 {name=l823 lab=ptr_5_}
C {devices/lab_pin.sym} 8309 2390 0 0 {name=l824 lab=net41}
C {devices/lab_pin.sym} 8469 2310 0 1 {name=l825 lab=_133_}
C {devices/lab_pin.sym} 8789 2230 0 0 {name=l826 lab=net37}
C {devices/lab_pin.sym} 8789 2270 0 0 {name=l827 lab=_092_}
C {devices/lab_pin.sym} 8789 2310 0 0 {name=l828 lab=_144_}
C {devices/lab_pin.sym} 8789 2350 0 0 {name=l829 lab=net32}
C {devices/lab_pin.sym} 8789 2390 0 0 {name=l830 lab=net128}
C {devices/lab_pin.sym} 8949 2310 0 1 {name=l831 lab=_021_}
C {devices/lab_pin.sym} 9269 2230 0 0 {name=l832 lab=_074_}
C {devices/lab_pin.sym} 9269 2270 0 0 {name=l833 lab=_094_}
C {devices/lab_pin.sym} 9269 2310 0 0 {name=l834 lab=_104_}
C {devices/lab_pin.sym} 9269 2350 0 0 {name=l835 lab=_147_}
C {devices/lab_pin.sym} 9269 2390 0 0 {name=l836 lab=_075_}
C {devices/lab_pin.sym} 9429 2310 0 1 {name=l837 lab=_148_}
C {devices/lab_pin.sym} 149 2490 0 0 {name=l838 lab=_076_}
C {devices/lab_pin.sym} 149 2530 0 0 {name=l839 lab=_094_}
C {devices/lab_pin.sym} 149 2570 0 0 {name=l840 lab=_104_}
C {devices/lab_pin.sym} 149 2610 0 0 {name=l841 lab=_147_}
C {devices/lab_pin.sym} 149 2650 0 0 {name=l842 lab=_077_}
C {devices/lab_pin.sym} 309 2570 0 1 {name=l843 lab=_150_}
C {devices/lab_pin.sym} 629 2490 0 0 {name=l844 lab=_078_}
C {devices/lab_pin.sym} 629 2530 0 0 {name=l845 lab=_094_}
C {devices/lab_pin.sym} 629 2570 0 0 {name=l846 lab=_104_}
C {devices/lab_pin.sym} 629 2610 0 0 {name=l847 lab=_147_}
C {devices/lab_pin.sym} 629 2650 0 0 {name=l848 lab=_079_}
C {devices/lab_pin.sym} 789 2570 0 1 {name=l849 lab=_152_}
C {devices/lab_pin.sym} 1109 2490 0 0 {name=l850 lab=_080_}
C {devices/lab_pin.sym} 1109 2530 0 0 {name=l851 lab=_094_}
C {devices/lab_pin.sym} 1109 2570 0 0 {name=l852 lab=_104_}
C {devices/lab_pin.sym} 1109 2610 0 0 {name=l853 lab=_147_}
C {devices/lab_pin.sym} 1109 2650 0 0 {name=l854 lab=_081_}
C {devices/lab_pin.sym} 1269 2570 0 1 {name=l855 lab=_154_}
C {devices/lab_pin.sym} 1589 2490 0 0 {name=l856 lab=_082_}
C {devices/lab_pin.sym} 1589 2530 0 0 {name=l857 lab=_094_}
C {devices/lab_pin.sym} 1589 2570 0 0 {name=l858 lab=_104_}
C {devices/lab_pin.sym} 1589 2610 0 0 {name=l859 lab=_147_}
C {devices/lab_pin.sym} 1589 2650 0 0 {name=l860 lab=_083_}
C {devices/lab_pin.sym} 1749 2570 0 1 {name=l861 lab=_156_}
C {devices/lab_pin.sym} 2069 2490 0 0 {name=l862 lab=_084_}
C {devices/lab_pin.sym} 2069 2530 0 0 {name=l863 lab=_094_}
C {devices/lab_pin.sym} 2069 2570 0 0 {name=l864 lab=_104_}
C {devices/lab_pin.sym} 2069 2610 0 0 {name=l865 lab=_147_}
C {devices/lab_pin.sym} 2069 2650 0 0 {name=l866 lab=_085_}
C {devices/lab_pin.sym} 2229 2570 0 1 {name=l867 lab=_158_}
C {devices/lab_pin.sym} 2549 2490 0 0 {name=l868 lab=_086_}
C {devices/lab_pin.sym} 2549 2530 0 0 {name=l869 lab=_094_}
C {devices/lab_pin.sym} 2549 2570 0 0 {name=l870 lab=_104_}
C {devices/lab_pin.sym} 2549 2610 0 0 {name=l871 lab=_147_}
C {devices/lab_pin.sym} 2549 2650 0 0 {name=l872 lab=_087_}
C {devices/lab_pin.sym} 2709 2570 0 1 {name=l873 lab=_160_}
C {devices/lab_pin.sym} 3029 2490 0 0 {name=l874 lab=net50}
C {devices/lab_pin.sym} 3029 2530 0 0 {name=l875 lab=_170_}
C {devices/lab_pin.sym} 3029 2570 0 0 {name=l876 lab=_172_}
C {devices/lab_pin.sym} 3029 2610 0 0 {name=l877 lab=_072_}
C {devices/lab_pin.sym} 3029 2650 0 0 {name=l878 lab=_166_}
C {devices/lab_pin.sym} 3189 2570 0 1 {name=l879 lab=_173_}
C {devices/lab_pin.sym} 3509 2490 0 0 {name=l880 lab=net33}
C {devices/lab_pin.sym} 3509 2530 0 0 {name=l881 lab=_133_}
C {devices/lab_pin.sym} 3509 2570 0 0 {name=l882 lab=_135_}
C {devices/lab_pin.sym} 3509 2610 0 0 {name=l883 lab=_136_}
C {devices/lab_pin.sym} 3669 2550 0 1 {name=l884 lab=_007_}
C {devices/lab_pin.sym} 3989 2490 0 0 {name=l885 lab=rx_byte_3_}
C {devices/lab_pin.sym} 3989 2530 0 0 {name=l886 lab=_000_}
C {devices/lab_pin.sym} 3989 2570 0 0 {name=l887 lab=net33}
C {devices/lab_pin.sym} 3989 2610 0 0 {name=l888 lab=_128_}
C {devices/lab_pin.sym} 3989 2650 0 0 {name=l889 lab=_130_}
C {devices/lab_pin.sym} 4149 2570 0 1 {name=l890 lab=_006_}
C {devices/lab_pin.sym} 4469 2490 0 0 {name=l891 lab=net44}
C {devices/lab_pin.sym} 4469 2530 0 0 {name=l892 lab=_000_}
C {devices/lab_pin.sym} 4469 2570 0 0 {name=l893 lab=net33}
C {devices/lab_pin.sym} 4469 2610 0 0 {name=l894 lab=_140_}
C {devices/lab_pin.sym} 4469 2650 0 0 {name=l895 lab=_142_}
C {devices/lab_pin.sym} 4629 2570 0 1 {name=l896 lab=_008_}
C {devices/lab_pin.sym} 4949 2490 0 0 {name=l897 lab=net35}
C {devices/lab_pin.sym} 4949 2530 0 0 {name=l898 lab=_094_}
C {devices/lab_pin.sym} 5069 2510 0 1 {name=l899 lab=_095_}
C {devices/lab_pin.sym} 5429 2490 0 0 {name=l900 lab=net37}
C {devices/lab_pin.sym} 5429 2530 0 0 {name=l901 lab=net35}
C {devices/lab_pin.sym} 5549 2510 0 1 {name=l902 lab=_097_}
C {devices/lab_pin.sym} 5909 2490 0 0 {name=l903 lab=net34}
C {devices/lab_pin.sym} 5909 2530 0 0 {name=l904 lab=_101_}
C {devices/lab_pin.sym} 6029 2510 0 1 {name=l905 lab=_103_}
C {devices/lab_pin.sym} 6389 2490 0 0 {name=l906 lab=net50}
C {devices/lab_pin.sym} 6389 2530 0 0 {name=l907 lab=net43}
C {devices/lab_pin.sym} 6509 2510 0 1 {name=l908 lab=_111_}
C {devices/lab_pin.sym} 6869 2490 0 0 {name=l909 lab=net46}
C {devices/lab_pin.sym} 6869 2530 0 0 {name=l910 lab=_000_}
C {devices/lab_pin.sym} 6989 2510 0 1 {name=l911 lab=_136_}
C {devices/lab_pin.sym} 7349 2490 0 0 {name=l912 lab=net41}
C {devices/lab_pin.sym} 7349 2530 0 0 {name=l913 lab=ptr_6_}
C {devices/lab_pin.sym} 7469 2510 0 1 {name=l914 lab=_137_}
C {devices/lab_pin.sym} 7829 2490 0 0 {name=l915 lab=net41}
C {devices/lab_pin.sym} 7829 2530 0 0 {name=l916 lab=_181_}
C {devices/lab_pin.sym} 7949 2510 0 1 {name=l917 lab=_182_}
C {devices/lab_pin.sym} 8309 2490 0 0 {name=l918 lab=sclk_q_2_}
C {devices/lab_pin.sym} 8309 2530 0 0 {name=l919 lab=sclk_q_1_}
C {devices/lab_pin.sym} 8429 2510 0 1 {name=l920 lab=_088_}
C {devices/lab_pin.sym} 8789 2490 0 0 {name=l921 lab=rd_tag}
C {devices/lab_pin.sym} 8789 2530 0 0 {name=l922 lab=rd_pend}
C {devices/lab_pin.sym} 8909 2510 0 1 {name=l923 lab=_162_}
C {devices/lab_pin.sym} 9269 2490 0 0 {name=l924 lab=bitcnt_2_}
C {devices/lab_pin.sym} 9269 2530 0 0 {name=l925 lab=bitcnt_1_}
C {devices/lab_pin.sym} 9269 2570 0 0 {name=l926 lab=bitcnt_0_}
C {devices/lab_pin.sym} 9389 2530 0 1 {name=l927 lab=_093_}
C {devices/lab_pin.sym} 149 2750 0 0 {name=l928 lab=net39}
C {devices/lab_pin.sym} 149 2790 0 0 {name=l929 lab=net35}
C {devices/lab_pin.sym} 149 2830 0 0 {name=l930 lab=_094_}
C {devices/lab_pin.sym} 269 2790 0 1 {name=l931 lab=_099_}
C {devices/lab_pin.sym} 629 2750 0 0 {name=l932 lab=net42}
C {devices/lab_pin.sym} 629 2790 0 0 {name=l933 lab=net48}
C {devices/lab_pin.sym} 629 2830 0 0 {name=l934 lab=net47}
C {devices/lab_pin.sym} 749 2790 0 1 {name=l935 lab=_118_}
C {devices/lab_pin.sym} 1109 2750 0 0 {name=l936 lab=net34}
C {devices/lab_pin.sym} 1109 2790 0 0 {name=l937 lab=_101_}
C {devices/lab_pin.sym} 1109 2830 0 0 {name=l938 lab=_129_}
C {devices/lab_pin.sym} 1229 2790 0 1 {name=l939 lab=_130_}
C {devices/lab_pin.sym} 1589 2750 0 0 {name=l940 lab=net34}
C {devices/lab_pin.sym} 1589 2790 0 0 {name=l941 lab=_101_}
C {devices/lab_pin.sym} 1589 2830 0 0 {name=l942 lab=_134_}
C {devices/lab_pin.sym} 1709 2790 0 1 {name=l943 lab=_135_}
C {devices/lab_pin.sym} 2069 2750 0 0 {name=l944 lab=net34}
C {devices/lab_pin.sym} 2069 2790 0 0 {name=l945 lab=_101_}
C {devices/lab_pin.sym} 2069 2830 0 0 {name=l946 lab=_141_}
C {devices/lab_pin.sym} 2189 2790 0 1 {name=l947 lab=_142_}
C {devices/lab_pin.sym} 2549 2750 0 0 {name=l948 lab=net51}
C {devices/lab_pin.sym} 2549 2790 0 0 {name=l949 lab=net43}
C {devices/lab_pin.sym} 2549 2830 0 0 {name=l950 lab=net42}
C {devices/lab_pin.sym} 2669 2790 0 1 {name=l951 lab=_147_}
C {devices/lab_pin.sym} 3029 2750 0 0 {name=l952 lab=_070_}
C {devices/lab_pin.sym} 3029 2790 0 0 {name=l953 lab=ptr_0_}
C {devices/lab_pin.sym} 3029 2830 0 0 {name=l954 lab=ptr_1_}
C {devices/lab_pin.sym} 3149 2790 0 1 {name=l955 lab=_166_}
C {devices/lab_pin.sym} 3509 2750 0 0 {name=l956 lab=net43}
C {devices/lab_pin.sym} 3509 2790 0 0 {name=l957 lab=net48}
C {devices/lab_pin.sym} 3509 2830 0 0 {name=l958 lab=net47}
C {devices/lab_pin.sym} 3629 2790 0 1 {name=l959 lab=_171_}
C {devices/lab_pin.sym} 3989 2750 0 0 {name=l960 lab=rw}
C {devices/lab_pin.sym} 3989 2790 0 0 {name=l961 lab=net41}
C {devices/lab_pin.sym} 3989 2830 0 0 {name=l962 lab=net33}
C {devices/lab_pin.sym} 4109 2790 0 1 {name=l963 lab=_010_}
C {devices/lab_pin.sym} 4469 2750 0 0 {name=l964 lab=_188_}
C {devices/lab_pin.sym} 4469 2790 0 0 {name=l965 lab=_189_}
C {devices/lab_pin.sym} 4469 2830 0 0 {name=l966 lab=net50}
C {devices/lab_pin.sym} 4589 2790 0 1 {name=l967 lab=_190_}
C {devices/lab_pin.sym} 4949 2750 0 0 {name=l968 lab=net42}
C {devices/lab_pin.sym} 4949 2790 0 0 {name=l969 lab=net48}
C {devices/lab_pin.sym} 4949 2830 0 0 {name=l970 lab=net47}
C {devices/lab_pin.sym} 4949 2870 0 0 {name=l971 lab=rx_byte_3_}
C {devices/lab_pin.sym} 5069 2810 0 1 {name=l972 lab=_122_}
C {devices/lab_pin.sym} 5429 2750 0 0 {name=l973 lab=ptr_0_}
C {devices/lab_pin.sym} 5429 2790 0 0 {name=l974 lab=ptr_1_}
C {devices/lab_pin.sym} 5429 2830 0 0 {name=l975 lab=ptr_2_}
C {devices/lab_pin.sym} 5429 2870 0 0 {name=l976 lab=ptr_3_}
C {devices/lab_pin.sym} 5549 2810 0 1 {name=l977 lab=_174_}
C {devices/lab_pin.sym} 5909 2750 0 0 {name=l978 lab=net43}
C {devices/lab_pin.sym} 5909 2790 0 0 {name=l979 lab=net48}
C {devices/lab_pin.sym} 5909 2830 0 0 {name=l980 lab=net47}
C {devices/lab_pin.sym} 5909 2870 0 0 {name=l981 lab=rx_byte_3_}
C {devices/lab_pin.sym} 6029 2810 0 1 {name=l982 lab=_176_}
C {devices/lab_pin.sym} 6389 2750 0 0 {name=l983 lab=_071_}
C {devices/lab_pin.sym} 6389 2790 0 0 {name=l984 lab=net45}
C {devices/lab_pin.sym} 6389 2830 0 0 {name=l985 lab=net44}
C {devices/lab_pin.sym} 6389 2870 0 0 {name=l986 lab=_176_}
C {devices/lab_pin.sym} 6509 2810 0 1 {name=l987 lab=_188_}
C {devices/lab_pin.sym} 6869 2750 0 0 {name=l988 lab=bitcnt_0_}
C {devices/lab_pin.sym} 6869 2790 0 0 {name=l989 lab=bitcnt_1_}
C {devices/lab_pin.sym} 6869 2830 0 0 {name=l990 lab=bitcnt_2_}
C {devices/lab_pin.sym} 6869 2870 0 0 {name=l991 lab=net51}
C {devices/lab_pin.sym} 6989 2810 0 1 {name=l992 lab=_090_}
C {devices/lab_pin.sym} 7349 2760 0 0 {name=l993 lab=net124}
C {devices/lab_pin.sym} 7429 2760 0 1 {name=l994 lab=_069_}
C {devices/lab_pin.sym} 7829 2760 0 0 {name=l995 lab=net51}
C {devices/lab_pin.sym} 7909 2760 0 1 {name=l996 lab=_070_}
C {devices/lab_pin.sym} 8309 2760 0 0 {name=l997 lab=rx_byte_6_}
C {devices/lab_pin.sym} 8389 2760 0 1 {name=l998 lab=_071_}
C {devices/lab_pin.sym} 8789 2760 0 0 {name=l999 lab=ptr_2_}
C {devices/lab_pin.sym} 8869 2760 0 1 {name=l1000 lab=_072_}
C {devices/lab_pin.sym} 9269 2760 0 0 {name=l1001 lab=net129}
C {devices/lab_pin.sym} 9349 2760 0 1 {name=l1002 lab=_073_}
C {devices/lab_pin.sym} 149 3020 0 0 {name=l1003 lab=buf0_1_}
C {devices/lab_pin.sym} 229 3020 0 1 {name=l1004 lab=_074_}
C {devices/lab_pin.sym} 629 3020 0 0 {name=l1005 lab=buf1_1_}
C {devices/lab_pin.sym} 709 3020 0 1 {name=l1006 lab=_075_}
C {devices/lab_pin.sym} 1109 3020 0 0 {name=l1007 lab=buf0_2_}
C {devices/lab_pin.sym} 1189 3020 0 1 {name=l1008 lab=_076_}
C {devices/lab_pin.sym} 1589 3020 0 0 {name=l1009 lab=buf1_2_}
C {devices/lab_pin.sym} 1669 3020 0 1 {name=l1010 lab=_077_}
C {devices/lab_pin.sym} 2069 3020 0 0 {name=l1011 lab=buf0_3_}
C {devices/lab_pin.sym} 2149 3020 0 1 {name=l1012 lab=_078_}
C {devices/lab_pin.sym} 2549 3020 0 0 {name=l1013 lab=buf1_3_}
C {devices/lab_pin.sym} 2629 3020 0 1 {name=l1014 lab=_079_}
C {devices/lab_pin.sym} 3029 3020 0 0 {name=l1015 lab=buf0_4_}
C {devices/lab_pin.sym} 3109 3020 0 1 {name=l1016 lab=_080_}
C {devices/lab_pin.sym} 3509 3020 0 0 {name=l1017 lab=buf1_4_}
C {devices/lab_pin.sym} 3589 3020 0 1 {name=l1018 lab=_081_}
C {devices/lab_pin.sym} 3989 3020 0 0 {name=l1019 lab=buf0_5_}
C {devices/lab_pin.sym} 4069 3020 0 1 {name=l1020 lab=_082_}
C {devices/lab_pin.sym} 4469 3020 0 0 {name=l1021 lab=buf1_5_}
C {devices/lab_pin.sym} 4549 3020 0 1 {name=l1022 lab=_083_}
C {devices/lab_pin.sym} 4949 3020 0 0 {name=l1023 lab=buf0_6_}
C {devices/lab_pin.sym} 5029 3020 0 1 {name=l1024 lab=_084_}
C {devices/lab_pin.sym} 5429 3020 0 0 {name=l1025 lab=buf1_6_}
C {devices/lab_pin.sym} 5509 3020 0 1 {name=l1026 lab=_085_}
C {devices/lab_pin.sym} 5909 3020 0 0 {name=l1027 lab=buf0_7_}
C {devices/lab_pin.sym} 5989 3020 0 1 {name=l1028 lab=_086_}
C {devices/lab_pin.sym} 6389 3020 0 0 {name=l1029 lab=buf1_7_}
C {devices/lab_pin.sym} 6469 3020 0 1 {name=l1030 lab=_087_}
C {devices/lab_pin.sym} 6869 3020 0 0 {name=l1031 lab=net1}
C {devices/lab_pin.sym} 6949 3020 0 1 {name=l1032 lab=net14}
C {devices/lab_pin.sym} 7349 3020 0 0 {name=l1033 lab=net34}
C {devices/lab_pin.sym} 7429 3020 0 1 {name=l1034 lab=_000_}
C {devices/lab_pin.sym} 7829 3020 0 0 {name=l1035 lab=_101_}
C {devices/lab_pin.sym} 7909 3020 0 1 {name=l1036 lab=_102_}
C {devices/lab_pin.sym} 8309 3020 0 0 {name=l1037 lab=_171_}
C {devices/lab_pin.sym} 8389 3020 0 1 {name=l1038 lab=_172_}
C {devices/lab_pin.sym} 8789 3010 0 0 {name=l1039 lab=rw}
C {devices/lab_pin.sym} 8789 3050 0 0 {name=l1040 lab=net43}
C {devices/lab_pin.sym} 8789 3090 1 0 {name=l1041 lab=net51}
C {devices/lab_pin.sym} 8869 3030 0 1 {name=l1042 lab=_094_}
C {devices/lab_pin.sym} 9269 3010 0 0 {name=l1043 lab=net15}
C {devices/lab_pin.sym} 9269 3050 0 0 {name=l1044 lab=re2_addr_0_}
C {devices/lab_pin.sym} 9269 3090 1 0 {name=l1045 lab=re2_pend}
C {devices/lab_pin.sym} 9349 3030 0 1 {name=l1046 lab=_108_}
C {devices/lab_pin.sym} 149 3270 0 0 {name=l1047 lab=net16}
C {devices/lab_pin.sym} 149 3310 0 0 {name=l1048 lab=net86}
C {devices/lab_pin.sym} 149 3350 1 0 {name=l1049 lab=re2_pend}
C {devices/lab_pin.sym} 229 3290 0 1 {name=l1050 lab=_109_}
C {devices/lab_pin.sym} 629 3270 0 0 {name=l1051 lab=net17}
C {devices/lab_pin.sym} 629 3310 0 0 {name=l1052 lab=re2_addr_2_}
C {devices/lab_pin.sym} 629 3350 1 0 {name=l1053 lab=re2_pend}
C {devices/lab_pin.sym} 709 3290 0 1 {name=l1054 lab=_116_}
C {devices/lab_pin.sym} 1109 3270 0 0 {name=l1055 lab=net18}
C {devices/lab_pin.sym} 1109 3310 0 0 {name=l1056 lab=net134}
C {devices/lab_pin.sym} 1109 3350 1 0 {name=l1057 lab=re2_pend}
C {devices/lab_pin.sym} 1189 3290 0 1 {name=l1058 lab=_124_}
C {devices/lab_pin.sym} 1589 3270 0 0 {name=l1059 lab=net19}
C {devices/lab_pin.sym} 1589 3310 0 0 {name=l1060 lab=re2_addr_4_}
C {devices/lab_pin.sym} 1589 3350 1 0 {name=l1061 lab=re2_pend}
C {devices/lab_pin.sym} 1669 3290 0 1 {name=l1062 lab=_129_}
C {devices/lab_pin.sym} 2069 3270 0 0 {name=l1063 lab=net20}
C {devices/lab_pin.sym} 2069 3310 0 0 {name=l1064 lab=re2_addr_5_}
C {devices/lab_pin.sym} 2069 3350 1 0 {name=l1065 lab=re2_pend}
C {devices/lab_pin.sym} 2149 3290 0 1 {name=l1066 lab=_134_}
C {devices/lab_pin.sym} 2549 3270 0 0 {name=l1067 lab=net21}
C {devices/lab_pin.sym} 2549 3310 0 0 {name=l1068 lab=re2_addr_6_}
C {devices/lab_pin.sym} 2549 3350 1 0 {name=l1069 lab=re2_pend}
C {devices/lab_pin.sym} 2629 3290 0 1 {name=l1070 lab=_141_}
C {devices/lab_pin.sym} 3029 3270 0 0 {name=l1071 lab=net80}
C {devices/lab_pin.sym} 3029 3310 0 0 {name=l1072 lab=mosi_q_1_}
C {devices/lab_pin.sym} 3029 3350 1 0 {name=l1073 lab=_010_}
C {devices/lab_pin.sym} 3109 3290 0 1 {name=l1074 lab=_012_}
C {devices/lab_pin.sym} 3509 3270 0 0 {name=l1075 lab=net77}
C {devices/lab_pin.sym} 3509 3310 0 0 {name=l1076 lab=net49}
C {devices/lab_pin.sym} 3509 3350 1 0 {name=l1077 lab=_010_}
C {devices/lab_pin.sym} 3589 3290 0 1 {name=l1078 lab=_013_}
C {devices/lab_pin.sym} 3989 3270 0 0 {name=l1079 lab=net82}
C {devices/lab_pin.sym} 3989 3310 0 0 {name=l1080 lab=net47}
C {devices/lab_pin.sym} 3989 3350 1 0 {name=l1081 lab=_010_}
C {devices/lab_pin.sym} 4069 3290 0 1 {name=l1082 lab=_014_}
C {devices/lab_pin.sym} 4469 3270 0 0 {name=l1083 lab=net85}
C {devices/lab_pin.sym} 4469 3310 0 0 {name=l1084 lab=rx_byte_3_}
C {devices/lab_pin.sym} 4469 3350 1 0 {name=l1085 lab=_010_}
C {devices/lab_pin.sym} 4549 3290 0 1 {name=l1086 lab=_015_}
C {devices/lab_pin.sym} 4949 3270 0 0 {name=l1087 lab=net105}
C {devices/lab_pin.sym} 4949 3310 0 0 {name=l1088 lab=net46}
C {devices/lab_pin.sym} 4949 3350 1 0 {name=l1089 lab=_010_}
C {devices/lab_pin.sym} 5029 3290 0 1 {name=l1090 lab=_016_}
C {devices/lab_pin.sym} 5429 3270 0 0 {name=l1091 lab=net83}
C {devices/lab_pin.sym} 5429 3310 0 0 {name=l1092 lab=rx_byte_5_}
C {devices/lab_pin.sym} 5429 3350 1 0 {name=l1093 lab=_010_}
C {devices/lab_pin.sym} 5509 3290 0 1 {name=l1094 lab=_017_}
C {devices/lab_pin.sym} 5909 3270 0 0 {name=l1095 lab=net79}
C {devices/lab_pin.sym} 5909 3310 0 0 {name=l1096 lab=rx_byte_6_}
C {devices/lab_pin.sym} 5909 3350 1 0 {name=l1097 lab=_010_}
C {devices/lab_pin.sym} 5989 3290 0 1 {name=l1098 lab=_018_}
C {devices/lab_pin.sym} 6389 3270 0 0 {name=l1099 lab=net30}
C {devices/lab_pin.sym} 6389 3310 0 0 {name=l1100 lab=net89}
C {devices/lab_pin.sym} 6389 3350 1 0 {name=l1101 lab=_010_}
C {devices/lab_pin.sym} 6469 3290 0 1 {name=l1102 lab=_019_}
C {devices/lab_pin.sym} 6869 3270 0 0 {name=l1103 lab=net37}
C {devices/lab_pin.sym} 6869 3310 0 0 {name=l1104 lab=net32}
C {devices/lab_pin.sym} 6869 3350 1 0 {name=l1105 lab=net132}
C {devices/lab_pin.sym} 6949 3290 0 1 {name=l1106 lab=_020_}
C {devices/lab_pin.sym} 7349 3270 0 0 {name=l1107 lab=net48}
C {devices/lab_pin.sym} 7349 3310 0 0 {name=l1108 lab=net42}
C {devices/lab_pin.sym} 7349 3350 1 0 {name=l1109 lab=net37}
C {devices/lab_pin.sym} 7429 3290 0 1 {name=l1110 lab=_023_}
C {devices/lab_pin.sym} 7829 3270 0 0 {name=l1111 lab=net47}
C {devices/lab_pin.sym} 7829 3310 0 0 {name=l1112 lab=net49}
C {devices/lab_pin.sym} 7829 3350 1 0 {name=l1113 lab=net39}
C {devices/lab_pin.sym} 7909 3290 0 1 {name=l1114 lab=_024_}
C {devices/lab_pin.sym} 8309 3270 0 0 {name=l1115 lab=rx_byte_3_}
C {devices/lab_pin.sym} 8309 3310 0 0 {name=l1116 lab=net116}
C {devices/lab_pin.sym} 8309 3350 1 0 {name=l1117 lab=net39}
C {devices/lab_pin.sym} 8389 3290 0 1 {name=l1118 lab=_025_}
C {devices/lab_pin.sym} 8789 3270 0 0 {name=l1119 lab=net46}
C {devices/lab_pin.sym} 8789 3310 0 0 {name=l1120 lab=rx_byte_3_}
C {devices/lab_pin.sym} 8789 3350 1 0 {name=l1121 lab=net39}
C {devices/lab_pin.sym} 8869 3290 0 1 {name=l1122 lab=_026_}
C {devices/lab_pin.sym} 9269 3270 0 0 {name=l1123 lab=net44}
C {devices/lab_pin.sym} 9269 3310 0 0 {name=l1124 lab=net46}
C {devices/lab_pin.sym} 9269 3350 1 0 {name=l1125 lab=net37}
C {devices/lab_pin.sym} 9349 3290 0 1 {name=l1126 lab=_027_}
C {devices/lab_pin.sym} 149 3530 0 0 {name=l1127 lab=rx_byte_6_}
C {devices/lab_pin.sym} 149 3570 0 0 {name=l1128 lab=net126}
C {devices/lab_pin.sym} 149 3610 1 0 {name=l1129 lab=net40}
C {devices/lab_pin.sym} 229 3550 0 1 {name=l1130 lab=_028_}
C {devices/lab_pin.sym} 629 3530 0 0 {name=l1131 lab=net89}
C {devices/lab_pin.sym} 629 3570 0 0 {name=l1132 lab=rx_byte_6_}
C {devices/lab_pin.sym} 629 3610 1 0 {name=l1133 lab=net40}
C {devices/lab_pin.sym} 709 3550 0 1 {name=l1134 lab=_029_}
C {devices/lab_pin.sym} 1109 3530 0 0 {name=l1135 lab=buf1_0_}
C {devices/lab_pin.sym} 1109 3570 0 0 {name=l1136 lab=buf0_0_}
C {devices/lab_pin.sym} 1109 3610 1 0 {name=l1137 lab=_104_}
C {devices/lab_pin.sym} 1189 3550 0 1 {name=l1138 lab=_146_}
C {devices/lab_pin.sym} 1589 3530 0 0 {name=l1139 lab=net78}
C {devices/lab_pin.sym} 1589 3570 0 0 {name=l1140 lab=net3}
C {devices/lab_pin.sym} 1589 3610 1 0 {name=l1141 lab=_162_}
C {devices/lab_pin.sym} 1669 3550 0 1 {name=l1142 lab=_038_}
C {devices/lab_pin.sym} 2069 3530 0 0 {name=l1143 lab=net108}
C {devices/lab_pin.sym} 2069 3570 0 0 {name=l1144 lab=net4}
C {devices/lab_pin.sym} 2069 3610 1 0 {name=l1145 lab=_162_}
C {devices/lab_pin.sym} 2149 3550 0 1 {name=l1146 lab=_039_}
C {devices/lab_pin.sym} 2549 3530 0 0 {name=l1147 lab=net109}
C {devices/lab_pin.sym} 2549 3570 0 0 {name=l1148 lab=net5}
C {devices/lab_pin.sym} 2549 3610 1 0 {name=l1149 lab=_162_}
C {devices/lab_pin.sym} 2629 3550 0 1 {name=l1150 lab=_040_}
C {devices/lab_pin.sym} 3029 3530 0 0 {name=l1151 lab=net110}
C {devices/lab_pin.sym} 3029 3570 0 0 {name=l1152 lab=net6}
C {devices/lab_pin.sym} 3029 3610 1 0 {name=l1153 lab=_162_}
C {devices/lab_pin.sym} 3109 3550 0 1 {name=l1154 lab=_041_}
C {devices/lab_pin.sym} 3509 3530 0 0 {name=l1155 lab=net107}
C {devices/lab_pin.sym} 3509 3570 0 0 {name=l1156 lab=net7}
C {devices/lab_pin.sym} 3509 3610 1 0 {name=l1157 lab=_162_}
C {devices/lab_pin.sym} 3589 3550 0 1 {name=l1158 lab=_042_}
C {devices/lab_pin.sym} 3989 3530 0 0 {name=l1159 lab=net113}
C {devices/lab_pin.sym} 3989 3570 0 0 {name=l1160 lab=net8}
C {devices/lab_pin.sym} 3989 3610 1 0 {name=l1161 lab=_162_}
C {devices/lab_pin.sym} 4069 3550 0 1 {name=l1162 lab=_043_}
C {devices/lab_pin.sym} 4469 3530 0 0 {name=l1163 lab=net111}
C {devices/lab_pin.sym} 4469 3570 0 0 {name=l1164 lab=net9}
C {devices/lab_pin.sym} 4469 3610 1 0 {name=l1165 lab=_162_}
C {devices/lab_pin.sym} 4549 3550 0 1 {name=l1166 lab=_044_}
C {devices/lab_pin.sym} 4949 3530 0 0 {name=l1167 lab=net112}
C {devices/lab_pin.sym} 4949 3570 0 0 {name=l1168 lab=net10}
C {devices/lab_pin.sym} 4949 3610 1 0 {name=l1169 lab=_162_}
C {devices/lab_pin.sym} 5029 3550 0 1 {name=l1170 lab=_045_}
C {devices/lab_pin.sym} 5429 3530 0 0 {name=l1171 lab=net3}
C {devices/lab_pin.sym} 5429 3570 0 0 {name=l1172 lab=net104}
C {devices/lab_pin.sym} 5429 3610 1 0 {name=l1173 lab=_163_}
C {devices/lab_pin.sym} 5509 3550 0 1 {name=l1174 lab=_046_}
C {devices/lab_pin.sym} 5909 3530 0 0 {name=l1175 lab=net4}
C {devices/lab_pin.sym} 5909 3570 0 0 {name=l1176 lab=net122}
C {devices/lab_pin.sym} 5909 3610 1 0 {name=l1177 lab=_163_}
C {devices/lab_pin.sym} 5989 3550 0 1 {name=l1178 lab=_047_}
C {devices/lab_pin.sym} 6389 3530 0 0 {name=l1179 lab=net5}
C {devices/lab_pin.sym} 6389 3570 0 0 {name=l1180 lab=net115}
C {devices/lab_pin.sym} 6389 3610 1 0 {name=l1181 lab=_163_}
C {devices/lab_pin.sym} 6469 3550 0 1 {name=l1182 lab=_048_}
C {devices/lab_pin.sym} 6869 3530 0 0 {name=l1183 lab=net6}
C {devices/lab_pin.sym} 6869 3570 0 0 {name=l1184 lab=net114}
C {devices/lab_pin.sym} 6869 3610 1 0 {name=l1185 lab=_163_}
C {devices/lab_pin.sym} 6949 3550 0 1 {name=l1186 lab=_049_}
C {devices/lab_pin.sym} 7349 3530 0 0 {name=l1187 lab=net7}
C {devices/lab_pin.sym} 7349 3570 0 0 {name=l1188 lab=net121}
C {devices/lab_pin.sym} 7349 3610 1 0 {name=l1189 lab=_163_}
C {devices/lab_pin.sym} 7429 3550 0 1 {name=l1190 lab=_050_}
C {devices/lab_pin.sym} 7829 3530 0 0 {name=l1191 lab=net8}
C {devices/lab_pin.sym} 7829 3570 0 0 {name=l1192 lab=net120}
C {devices/lab_pin.sym} 7829 3610 1 0 {name=l1193 lab=_163_}
C {devices/lab_pin.sym} 7909 3550 0 1 {name=l1194 lab=_051_}
C {devices/lab_pin.sym} 8309 3530 0 0 {name=l1195 lab=net9}
C {devices/lab_pin.sym} 8309 3570 0 0 {name=l1196 lab=net118}
C {devices/lab_pin.sym} 8309 3610 1 0 {name=l1197 lab=_163_}
C {devices/lab_pin.sym} 8389 3550 0 1 {name=l1198 lab=_052_}
C {devices/lab_pin.sym} 8789 3530 0 0 {name=l1199 lab=net10}
C {devices/lab_pin.sym} 8789 3570 0 0 {name=l1200 lab=net117}
C {devices/lab_pin.sym} 8789 3610 1 0 {name=l1201 lab=_163_}
C {devices/lab_pin.sym} 8869 3550 0 1 {name=l1202 lab=_053_}
C {devices/lab_pin.sym} 9269 3530 0 0 {name=l1203 lab=net127}
C {devices/lab_pin.sym} 9269 3570 0 0 {name=l1204 lab=_106_}
C {devices/lab_pin.sym} 9269 3610 1 0 {name=l1205 lab=net33}
C {devices/lab_pin.sym} 9349 3550 0 1 {name=l1206 lab=_054_}
C {devices/lab_pin.sym} 149 3790 0 0 {name=l1207 lab=mosi_q_1_}
C {devices/lab_pin.sym} 149 3830 0 0 {name=l1208 lab=net86}
C {devices/lab_pin.sym} 149 3870 1 0 {name=l1209 lab=net34}
C {devices/lab_pin.sym} 229 3810 0 1 {name=l1210 lab=_063_}
C {devices/lab_pin.sym} 629 3790 0 0 {name=l1211 lab=net49}
C {devices/lab_pin.sym} 629 3830 0 0 {name=l1212 lab=net88}
C {devices/lab_pin.sym} 629 3870 1 0 {name=l1213 lab=net34}
C {devices/lab_pin.sym} 709 3810 0 1 {name=l1214 lab=_064_}
C {devices/lab_pin.sym} 1109 3790 0 0 {name=l1215 lab=rx_byte_2_}
C {devices/lab_pin.sym} 1109 3830 0 0 {name=l1216 lab=net96}
C {devices/lab_pin.sym} 1109 3870 1 0 {name=l1217 lab=net34}
C {devices/lab_pin.sym} 1189 3810 0 1 {name=l1218 lab=_065_}
C {devices/lab_pin.sym} 1589 3790 0 0 {name=l1219 lab=rx_byte_3_}
C {devices/lab_pin.sym} 1589 3830 0 0 {name=l1220 lab=net94}
C {devices/lab_pin.sym} 1589 3870 1 0 {name=l1221 lab=net34}
C {devices/lab_pin.sym} 1669 3810 0 1 {name=l1222 lab=_066_}
C {devices/lab_pin.sym} 2069 3790 0 0 {name=l1223 lab=rx_byte_5_}
C {devices/lab_pin.sym} 2069 3830 0 0 {name=l1224 lab=net101}
C {devices/lab_pin.sym} 2069 3870 1 0 {name=l1225 lab=_091_}
C {devices/lab_pin.sym} 2149 3810 0 1 {name=l1226 lab=_068_}
C {devices/lab_pin.sym} 2549 3790 0 0 {name=l1227 lab=bitcnt_1_}
C {devices/lab_pin.sym} 2549 3830 0 0 {name=l1228 lab=bitcnt_0_}
C {devices/lab_pin.sym} 2669 3810 0 1 {name=l1229 lab=_092_}
C {devices/lab_pin.sym} 3029 3790 0 0 {name=l1230 lab=_088_}
C {devices/lab_pin.sym} 3029 3830 0 0 {name=l1231 lab=net35}
C {devices/lab_pin.sym} 3149 3810 0 1 {name=l1232 lab=_096_}
C {devices/lab_pin.sym} 3509 3790 0 0 {name=l1233 lab=net39}
C {devices/lab_pin.sym} 3509 3830 0 0 {name=l1234 lab=net35}
C {devices/lab_pin.sym} 3629 3810 0 1 {name=l1235 lab=_098_}
C {devices/lab_pin.sym} 3989 3790 0 0 {name=l1236 lab=net51}
C {devices/lab_pin.sym} 3989 3830 0 0 {name=l1237 lab=net42}
C {devices/lab_pin.sym} 4109 3810 0 1 {name=l1238 lab=_104_}
C {devices/lab_pin.sym} 4469 3790 0 0 {name=l1239 lab=_104_}
C {devices/lab_pin.sym} 4469 3830 0 0 {name=l1240 lab=_105_}
C {devices/lab_pin.sym} 4589 3810 0 1 {name=l1241 lab=_106_}
C {devices/lab_pin.sym} 4949 3790 0 0 {name=l1242 lab=net50}
C {devices/lab_pin.sym} 4949 3830 0 0 {name=l1243 lab=net43}
C {devices/lab_pin.sym} 5069 3810 0 1 {name=l1244 lab=_112_}
C {devices/lab_pin.sym} 5429 3790 0 0 {name=l1245 lab=net42}
C {devices/lab_pin.sym} 5429 3830 0 0 {name=l1246 lab=net49}
C {devices/lab_pin.sym} 5549 3810 0 1 {name=l1247 lab=_113_}
C {devices/lab_pin.sym} 5909 3790 0 0 {name=l1248 lab=net45}
C {devices/lab_pin.sym} 5909 3830 0 0 {name=l1249 lab=_122_}
C {devices/lab_pin.sym} 6029 3810 0 1 {name=l1250 lab=_126_}
C {devices/lab_pin.sym} 6389 3790 0 0 {name=l1251 lab=rd_pend}
C {devices/lab_pin.sym} 6389 3830 0 0 {name=l1252 lab=rd_tag}
C {devices/lab_pin.sym} 6509 3810 0 1 {name=l1253 lab=_163_}
C {devices/lab_pin.sym} 6869 3790 0 0 {name=l1254 lab=_097_}
C {devices/lab_pin.sym} 6869 3830 0 0 {name=l1255 lab=_168_}
C {devices/lab_pin.sym} 6989 3810 0 1 {name=l1256 lab=_169_}
C {devices/lab_pin.sym} 7349 3790 0 0 {name=l1257 lab=ptr_4_}
C {devices/lab_pin.sym} 7349 3830 0 0 {name=l1258 lab=_174_}
C {devices/lab_pin.sym} 7469 3810 0 1 {name=l1259 lab=_181_}
C {devices/lab_pin.sym} 7829 3790 0 0 {name=l1260 lab=net33}
C {devices/lab_pin.sym} 7829 3830 0 0 {name=l1261 lab=_183_}
C {devices/lab_pin.sym} 7949 3810 0 1 {name=l1262 lab=_184_}
C {devices/lab_pin.sym} 8309 3790 0 0 {name=l1263 lab=rx_byte_6_}
C {devices/lab_pin.sym} 8309 3830 0 0 {name=l1264 lab=net39}
C {devices/lab_pin.sym} 8309 3870 0 0 {name=l1265 lab=_090_}
C {devices/lab_pin.sym} 8429 3830 0 1 {name=l1266 lab=_091_}
C {devices/lab_pin.sym} 8789 3790 0 0 {name=l1267 lab=net45}
C {devices/lab_pin.sym} 8789 3830 0 0 {name=l1268 lab=net44}
C {devices/lab_pin.sym} 8789 3870 0 0 {name=l1269 lab=_122_}
C {devices/lab_pin.sym} 8909 3830 0 1 {name=l1270 lab=_132_}
C {devices/lab_pin.sym} 9269 3790 0 0 {name=l1271 lab=rx_byte_6_}
C {devices/lab_pin.sym} 9269 3830 0 0 {name=l1272 lab=net46}
C {devices/lab_pin.sym} 9269 3870 0 0 {name=l1273 lab=net44}
C {devices/lab_pin.sym} 9269 3910 0 0 {name=l1274 lab=_122_}
C {devices/lab_pin.sym} 9389 3850 0 1 {name=l1275 lab=_138_}
C {devices/lab_pin.sym} 149 4050 0 0 {name=l1276 lab=_000_}
C {devices/lab_pin.sym} 149 4090 0 0 {name=l1277 lab=_099_}
C {devices/lab_pin.sym} 269 4070 0 1 {name=l1278 lab=_100_}
C {devices/lab_pin.sym} 629 4050 0 0 {name=l1279 lab=csn_q_1_}
C {devices/lab_pin.sym} 629 4090 0 0 {name=l1280 lab=_088_}
C {devices/lab_pin.sym} 749 4070 0 1 {name=l1281 lab=_143_}
C {devices/lab_pin.sym} 1109 4050 0 0 {name=l1282 lab=_092_}
C {devices/lab_pin.sym} 1109 4090 0 0 {name=l1283 lab=net32}
C {devices/lab_pin.sym} 1229 4070 0 1 {name=l1284 lab=_145_}
C {devices/lab_pin.sym} 1589 4050 0 0 {name=l1285 lab=sclk_q_2_}
C {devices/lab_pin.sym} 1589 4090 0 0 {name=l1286 lab=csn_q_1_}
C {devices/lab_pin.sym} 1589 4130 0 0 {name=l1287 lab=sclk_q_1_}
C {devices/lab_pin.sym} 1709 4090 0 1 {name=l1288 lab=_089_}
C {devices/lab_pin.sym} 2069 4050 0 0 {name=l1289 lab=net35}
C {devices/lab_pin.sym} 2069 4090 0 0 {name=l1290 lab=_148_}
C {devices/lab_pin.sym} 2069 4130 0 0 {name=l1291 lab=_095_}
C {devices/lab_pin.sym} 2069 4170 0 0 {name=l1292 lab=tx_sr_0_}
C {devices/lab_pin.sym} 2229 4110 0 1 {name=l1293 lab=_149_}
C {devices/lab_pin.sym} 2549 4050 0 0 {name=l1294 lab=net35}
C {devices/lab_pin.sym} 2549 4090 0 0 {name=l1295 lab=_150_}
C {devices/lab_pin.sym} 2549 4130 0 0 {name=l1296 lab=_095_}
C {devices/lab_pin.sym} 2549 4170 0 0 {name=l1297 lab=tx_sr_1_}
C {devices/lab_pin.sym} 2709 4110 0 1 {name=l1298 lab=_151_}
C {devices/lab_pin.sym} 3029 4050 0 0 {name=l1299 lab=net36}
C {devices/lab_pin.sym} 3029 4090 0 0 {name=l1300 lab=_152_}
C {devices/lab_pin.sym} 3029 4130 0 0 {name=l1301 lab=_095_}
C {devices/lab_pin.sym} 3029 4170 0 0 {name=l1302 lab=tx_sr_2_}
C {devices/lab_pin.sym} 3189 4110 0 1 {name=l1303 lab=_153_}
C {devices/lab_pin.sym} 3509 4050 0 0 {name=l1304 lab=net36}
C {devices/lab_pin.sym} 3509 4090 0 0 {name=l1305 lab=_154_}
C {devices/lab_pin.sym} 3509 4130 0 0 {name=l1306 lab=_095_}
C {devices/lab_pin.sym} 3509 4170 0 0 {name=l1307 lab=tx_sr_3_}
C {devices/lab_pin.sym} 3669 4110 0 1 {name=l1308 lab=_155_}
C {devices/lab_pin.sym} 3989 4050 0 0 {name=l1309 lab=net36}
C {devices/lab_pin.sym} 3989 4090 0 0 {name=l1310 lab=_156_}
C {devices/lab_pin.sym} 3989 4130 0 0 {name=l1311 lab=_095_}
C {devices/lab_pin.sym} 3989 4170 0 0 {name=l1312 lab=tx_sr_4_}
C {devices/lab_pin.sym} 4149 4110 0 1 {name=l1313 lab=_157_}
C {devices/lab_pin.sym} 4469 4050 0 0 {name=l1314 lab=net36}
C {devices/lab_pin.sym} 4469 4090 0 0 {name=l1315 lab=_158_}
C {devices/lab_pin.sym} 4469 4130 0 0 {name=l1316 lab=_095_}
C {devices/lab_pin.sym} 4469 4170 0 0 {name=l1317 lab=tx_sr_5_}
C {devices/lab_pin.sym} 4629 4110 0 1 {name=l1318 lab=_159_}
C {devices/lab_pin.sym} 4949 4050 0 0 {name=l1319 lab=net36}
C {devices/lab_pin.sym} 4949 4090 0 0 {name=l1320 lab=_160_}
C {devices/lab_pin.sym} 4949 4130 0 0 {name=l1321 lab=_095_}
C {devices/lab_pin.sym} 4949 4170 0 0 {name=l1322 lab=tx_sr_6_}
C {devices/lab_pin.sym} 5109 4110 0 1 {name=l1323 lab=_161_}
C {devices/lab_pin.sym} 5429 4050 0 0 {name=l1324 lab=re2_pend}
C {devices/lab_pin.sym} 5429 4090 0 0 {name=l1325 lab=net73}
C {devices/lab_pin.sym} 5429 4130 0 0 {name=l1326 lab=_100_}
C {devices/lab_pin.sym} 5589 4090 0 1 {name=l1327 lab=_001_}
C {devices/lab_pin.sym} 5909 4050 0 0 {name=l1328 lab=_098_}
C {devices/lab_pin.sym} 5909 4090 0 0 {name=l1329 lab=_167_}
C {devices/lab_pin.sym} 5909 4130 0 0 {name=l1330 lab=_164_}
C {devices/lab_pin.sym} 6069 4090 0 1 {name=l1331 lab=_055_}
C {devices/lab_pin.sym} 6389 4050 0 0 {name=l1332 lab=net50}
C {devices/lab_pin.sym} 6389 4090 0 0 {name=l1333 lab=_174_}
C {devices/lab_pin.sym} 6389 4130 0 0 {name=l1334 lab=net33}
C {devices/lab_pin.sym} 6549 4090 0 1 {name=l1335 lab=_175_}
C {devices/lab_pin.sym} 6869 4050 0 0 {name=l1336 lab=rx_byte_3_}
C {devices/lab_pin.sym} 6869 4090 0 0 {name=l1337 lab=_171_}
C {devices/lab_pin.sym} 6869 4130 0 0 {name=l1338 lab=net50}
C {devices/lab_pin.sym} 7029 4090 0 1 {name=l1339 lab=_177_}
C {devices/lab_pin.sym} 7349 4050 0 0 {name=l1340 lab=net45}
C {devices/lab_pin.sym} 7349 4090 0 0 {name=l1341 lab=_176_}
C {devices/lab_pin.sym} 7349 4130 0 0 {name=l1342 lab=net50}
C {devices/lab_pin.sym} 7509 4090 0 1 {name=l1343 lab=_179_}
C {devices/lab_pin.sym} 7829 4050 0 0 {name=l1344 lab=_103_}
C {devices/lab_pin.sym} 7829 4090 0 0 {name=l1345 lab=_107_}
C {devices/lab_pin.sym} 7829 4130 0 0 {name=l1346 lab=_108_}
C {devices/lab_pin.sym} 7829 4170 0 0 {name=l1347 lab=_102_}
C {devices/lab_pin.sym} 7989 4110 0 1 {name=l1348 lab=_002_}
C {devices/lab_pin.sym} 8309 4050 0 0 {name=l1349 lab=_112_}
C {devices/lab_pin.sym} 8309 4090 0 0 {name=l1350 lab=_117_}
C {devices/lab_pin.sym} 8309 4130 0 0 {name=l1351 lab=_118_}
C {devices/lab_pin.sym} 8309 4170 0 0 {name=l1352 lab=_072_}
C {devices/lab_pin.sym} 8309 4210 0 0 {name=l1353 lab=net51}
C {devices/lab_pin.sym} 8469 4130 0 1 {name=l1354 lab=_119_}
C {devices/lab_pin.sym} 8789 4050 0 0 {name=l1355 lab=_112_}
C {devices/lab_pin.sym} 8789 4090 0 0 {name=l1356 lab=_121_}
C {devices/lab_pin.sym} 8789 4130 0 0 {name=l1357 lab=_122_}
C {devices/lab_pin.sym} 8789 4170 0 0 {name=l1358 lab=_073_}
C {devices/lab_pin.sym} 8789 4210 0 0 {name=l1359 lab=net51}
C {devices/lab_pin.sym} 8949 4130 0 1 {name=l1360 lab=_123_}
C {devices/lab_pin.sym} 9269 4050 0 0 {name=l1361 lab=_098_}
C {devices/lab_pin.sym} 9269 4090 0 0 {name=l1362 lab=_180_}
C {devices/lab_pin.sym} 9269 4130 0 0 {name=l1363 lab=_182_}
C {devices/lab_pin.sym} 9269 4170 0 0 {name=l1364 lab=_175_}
C {devices/lab_pin.sym} 9269 4210 0 0 {name=l1365 lab=net125}
C {devices/lab_pin.sym} 9429 4130 0 1 {name=l1366 lab=_058_}
C {devices/lab_pin.sym} 149 4310 0 0 {name=l1367 lab=net50}
C {devices/lab_pin.sym} 149 4350 0 0 {name=l1368 lab=ptr_5_}
C {devices/lab_pin.sym} 149 4390 0 0 {name=l1369 lab=_181_}
C {devices/lab_pin.sym} 149 4430 0 0 {name=l1370 lab=_185_}
C {devices/lab_pin.sym} 149 4470 0 0 {name=l1371 lab=_186_}
C {devices/lab_pin.sym} 309 4390 0 1 {name=l1372 lab=_187_}
C {devices/lab_pin.sym} 629 4310 0 0 {name=l1373 lab=net131}
C {devices/lab_pin.sym} 629 4350 0 0 {name=l1374 lab=_145_}
C {devices/lab_pin.sym} 629 4390 0 0 {name=l1375 lab=_096_}
C {devices/lab_pin.sym} 629 4430 0 0 {name=l1376 lab=_069_}
C {devices/lab_pin.sym} 789 4370 0 1 {name=l1377 lab=_022_}
C {devices/lab_pin.sym} 1109 4310 0 0 {name=l1378 lab=net41}
C {devices/lab_pin.sym} 1109 4350 0 0 {name=l1379 lab=net43}
C {devices/lab_pin.sym} 1109 4390 0 0 {name=l1380 lab=net39}
C {devices/lab_pin.sym} 1109 4430 0 0 {name=l1381 lab=net35}
C {devices/lab_pin.sym} 1269 4370 0 1 {name=l1382 lab=_101_}
C {devices/lab_pin.sym} 1589 4310 0 0 {name=l1383 lab=net50}
C {devices/lab_pin.sym} 1589 4350 0 0 {name=l1384 lab=_174_}
C {devices/lab_pin.sym} 1589 4390 0 0 {name=l1385 lab=_176_}
C {devices/lab_pin.sym} 1589 4430 0 0 {name=l1386 lab=_177_}
C {devices/lab_pin.sym} 1589 4470 0 0 {name=l1387 lab=net33}
C {devices/lab_pin.sym} 1749 4390 0 1 {name=l1388 lab=_178_}
C {devices/lab_pin.sym} 2069 4310 0 0 {name=l1389 lab=net41}
C {devices/lab_pin.sym} 2069 4350 0 0 {name=l1390 lab=net43}
C {devices/lab_pin.sym} 2069 4390 0 0 {name=l1391 lab=net35}
C {devices/lab_pin.sym} 2069 4430 0 0 {name=l1392 lab=_104_}
C {devices/lab_pin.sym} 2069 4470 0 0 {name=l1393 lab=_105_}
C {devices/lab_pin.sym} 2229 4390 0 1 {name=l1394 lab=_107_}
C {devices/lab_pin.sym} 2549 4310 0 0 {name=l1395 lab=net51}
C {devices/lab_pin.sym} 2549 4350 0 0 {name=l1396 lab=ptr_0_}
C {devices/lab_pin.sym} 2669 4330 0 1 {name=l1397 lab=_105_}
C {devices/lab_pin.sym} 3029 4310 0 0 {name=l1398 lab=net42}
C {devices/lab_pin.sym} 3029 4350 0 0 {name=l1399 lab=net48}
C {devices/lab_pin.sym} 3149 4330 0 1 {name=l1400 lab=_110_}
C {devices/lab_pin.sym} 3509 4310 0 0 {name=l1401 lab=net45}
C {devices/lab_pin.sym} 3509 4350 0 0 {name=l1402 lab=_122_}
C {devices/lab_pin.sym} 3629 4330 0 1 {name=l1403 lab=_127_}
C {devices/lab_pin.sym} 3989 4310 0 0 {name=l1404 lab=bitcnt_1_}
C {devices/lab_pin.sym} 3989 4350 0 0 {name=l1405 lab=bitcnt_0_}
C {devices/lab_pin.sym} 4109 4330 0 1 {name=l1406 lab=_144_}
C {devices/lab_pin.sym} 4469 4310 0 0 {name=l1407 lab=net75}
C {devices/lab_pin.sym} 4469 4350 0 0 {name=l1408 lab=_000_}
C {devices/lab_pin.sym} 4589 4330 0 1 {name=l1409 lab=_062_}
C {devices/lab_pin.sym} 4949 4310 0 0 {name=l1410 lab=re2_pend}
C {devices/lab_pin.sym} 4949 4350 0 0 {name=l1411 lab=_000_}
C {devices/lab_pin.sym} 4949 4390 0 0 {name=l1412 lab=_099_}
C {devices/lab_pin.sym} 5069 4350 0 1 {name=l1413 lab=_009_}
C {devices/lab_pin.sym} 5429 4310 0 0 {name=l1414 lab=_098_}
C {devices/lab_pin.sym} 5429 4350 0 0 {name=l1415 lab=_137_}
C {devices/lab_pin.sym} 5429 4390 0 0 {name=l1416 lab=_183_}
C {devices/lab_pin.sym} 5549 4350 0 1 {name=l1417 lab=_191_}
C {devices/lab_pin.sym} 5909 4310 0 0 {name=l1418 lab=net43}
C {devices/lab_pin.sym} 5909 4350 0 0 {name=l1419 lab=net48}
C {devices/lab_pin.sym} 6029 4330 0 1 {name=l1420 lab=_165_}
