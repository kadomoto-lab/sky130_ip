v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_comms_fifo: gate-level schematic of its hardened layout (LibreLane final netlist, 368 logical cells; 294 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -339 -200 0 0 0.6 0.6 {}
T {sequential (74)} 0 -60 0 0 0.5 0.5 {}
T {buffers and clock tree (128)} 0 660 0 0 0.5 0.5 {}
T {logic (166)} 0 1660 0 0 0.5 0.5 {}
C {devices/ipin.sym} -339 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -339 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -339 80 0 0 {name=p3 lab=clr}
C {devices/ipin.sym} -339 120 0 0 {name=p4 lab=push}
C {devices/ipin.sym} -339 160 0 0 {name=p5 lab=wdata[7]}
C {devices/ipin.sym} -339 200 0 0 {name=p6 lab=wdata[6]}
C {devices/ipin.sym} -339 240 0 0 {name=p7 lab=wdata[5]}
C {devices/ipin.sym} -339 280 0 0 {name=p8 lab=wdata[4]}
C {devices/ipin.sym} -339 320 0 0 {name=p9 lab=wdata[3]}
C {devices/ipin.sym} -339 360 0 0 {name=p10 lab=wdata[2]}
C {devices/ipin.sym} -339 400 0 0 {name=p11 lab=wdata[1]}
C {devices/ipin.sym} -339 440 0 0 {name=p12 lab=wdata[0]}
C {devices/ipin.sym} -339 480 0 0 {name=p13 lab=pop}
C {devices/opin.sym} 9760 0 0 0 {name=p14 lab=rdata[7]}
C {devices/opin.sym} 9760 40 0 0 {name=p15 lab=rdata[6]}
C {devices/opin.sym} 9760 80 0 0 {name=p16 lab=rdata[5]}
C {devices/opin.sym} 9760 120 0 0 {name=p17 lab=rdata[4]}
C {devices/opin.sym} 9760 160 0 0 {name=p18 lab=rdata[3]}
C {devices/opin.sym} 9760 200 0 0 {name=p19 lab=rdata[2]}
C {devices/opin.sym} 9760 240 0 0 {name=p20 lab=rdata[1]}
C {devices/opin.sym} 9760 280 0 0 {name=p21 lab=rdata[0]}
C {devices/opin.sym} 9760 320 0 0 {name=p22 lab=full}
C {devices/opin.sym} 9760 360 0 0 {name=p23 lab=empty}
C {devices/opin.sym} 9760 400 0 0 {name=p24 lab=count[3]}
C {devices/opin.sym} 9760 440 0 0 {name=p25 lab=count[2]}
C {devices/opin.sym} 9760 480 0 0 {name=p26 lab=count[1]}
C {devices/opin.sym} 9760 520 0 0 {name=p27 lab=count[0]}
C {devices/iopin.sym} 9760 560 0 0 {name=p28 lab=VPWR}
C {devices/iopin.sym} 9760 600 0 0 {name=p29 lab=VGND}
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
C {sky130_stdcells/dfxtp_2.sym} 5039 20 0 0 {name=x_322_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5519 20 0 0 {name=x_323_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5999 20 0 0 {name=x_324_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6479 20 0 0 {name=x_325_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6959 20 0 0 {name=x_326_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7439 20 0 0 {name=x_327_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7919 20 0 0 {name=x_328_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8399 20 0 0 {name=x_329_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8879 20 0 0 {name=x_330_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9359 20 0 0 {name=x_331_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 239 160 0 0 {name=x_332_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 719 160 0 0 {name=x_333_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1199 160 0 0 {name=x_334_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1679 160 0 0 {name=x_335_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2159 160 0 0 {name=x_336_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2639 160 0 0 {name=x_337_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3119 160 0 0 {name=x_338_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3599 160 0 0 {name=x_339_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4079 160 0 0 {name=x_340_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4559 160 0 0 {name=x_341_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5039 160 0 0 {name=x_342_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5519 160 0 0 {name=x_343_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5999 160 0 0 {name=x_344_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6479 160 0 0 {name=x_345_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6959 160 0 0 {name=x_346_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7439 160 0 0 {name=x_347_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7919 160 0 0 {name=x_348_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8399 160 0 0 {name=x_349_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8879 160 0 0 {name=x_350_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9359 160 0 0 {name=x_351_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 239 300 0 0 {name=x_352_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 719 300 0 0 {name=x_353_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1199 300 0 0 {name=x_354_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1679 300 0 0 {name=x_355_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2159 300 0 0 {name=x_356_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2639 300 0 0 {name=x_357_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3119 300 0 0 {name=x_358_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3599 300 0 0 {name=x_359_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4079 300 0 0 {name=x_360_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4559 300 0 0 {name=x_361_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5039 300 0 0 {name=x_362_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5519 300 0 0 {name=x_363_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5999 300 0 0 {name=x_364_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6479 300 0 0 {name=x_365_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6959 300 0 0 {name=x_366_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7439 300 0 0 {name=x_367_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7919 300 0 0 {name=x_368_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8399 300 0 0 {name=x_369_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8879 300 0 0 {name=x_370_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9359 300 0 0 {name=x_371_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 239 440 0 0 {name=x_372_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 719 440 0 0 {name=x_373_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1199 440 0 0 {name=x_374_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1679 440 0 0 {name=x_375_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2159 440 0 0 {name=x_376_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2639 440 0 0 {name=x_377_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3119 440 0 0 {name=x_378_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3599 440 0 0 {name=x_379_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4079 440 0 0 {name=x_380_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4559 440 0 0 {name=x_381_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5039 440 0 0 {name=x_382_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5519 440 0 0 {name=x_383_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5999 440 0 0 {name=x_384_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6479 440 0 0 {name=x_385_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 189 740 0 0 {name=xfanout33 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 669 740 0 0 {name=xfanout37 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1149 740 0 0 {name=xfanout39 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1629 740 0 0 {name=xfanout40 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2109 740 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2589 740 0 0 {name=xinput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3069 740 0 0 {name=xmax_cap27 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3549 740 0 0 {name=xmax_cap28 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4029 740 0 0 {name=xmax_cap29 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4509 740 0 0 {name=xmax_cap30 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4989 740 0 0 {name=xmax_cap31 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5469 740 0 0 {name=xoutput13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5949 740 0 0 {name=xoutput14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6429 740 0 0 {name=xoutput15 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6909 740 0 0 {name=xoutput16 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7389 740 0 0 {name=xoutput17 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7869 740 0 0 {name=xoutput18 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8349 740 0 0 {name=xoutput19 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8829 740 0 0 {name=xoutput20 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9309 740 0 0 {name=xoutput21 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 189 860 0 0 {name=xoutput22 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 669 860 0 0 {name=xoutput23 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1149 860 0 0 {name=xoutput24 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1629 860 0 0 {name=xoutput25 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2109 860 0 0 {name=xoutput26 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 2589 860 0 0 {name=xclkload0 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 3069 860 0 0 {name=xclkload1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 3549 860 0 0 {name=xclkload2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4029 860 0 0 {name=xclkload3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4509 860 0 0 {name=xclkload4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4989 860 0 0 {name=xclkload5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5469 860 0 0 {name=xclkload6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 5949 860 0 0 {name=xclkbuf_4_0_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 6429 860 0 0 {name=xclkbuf_4_1_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 6909 860 0 0 {name=xclkbuf_4_2_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 7389 860 0 0 {name=xclkbuf_4_3_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 7869 860 0 0 {name=xclkbuf_4_4_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 8349 860 0 0 {name=xclkbuf_4_5_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 8829 860 0 0 {name=xclkbuf_4_6_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 9309 860 0 0 {name=xclkbuf_4_7_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 189 980 0 0 {name=xclkbuf_4_8_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 669 980 0 0 {name=xclkbuf_4_9_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 1149 980 0 0 {name=xclkbuf_4_10_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 1629 980 0 0 {name=xclkbuf_4_11_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 2109 980 0 0 {name=xclkbuf_4_12_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 2589 980 0 0 {name=xclkbuf_4_13_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 3069 980 0 0 {name=xclkbuf_4_14_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 3549 980 0 0 {name=xclkbuf_4_15_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 4029 980 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 980 0 0 {name=xfanout34 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 980 0 0 {name=xfanout35 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 980 0 0 {name=xfanout36 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 980 0 0 {name=xfanout38 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 980 0 0 {name=xhold41 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 980 0 0 {name=xhold42 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 980 0 0 {name=xhold43 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 980 0 0 {name=xhold44 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 980 0 0 {name=xhold45 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 980 0 0 {name=xhold46 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 980 0 0 {name=xhold47 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1100 0 0 {name=xhold48 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1100 0 0 {name=xhold49 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1100 0 0 {name=xhold50 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1100 0 0 {name=xhold51 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1100 0 0 {name=xhold52 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1100 0 0 {name=xhold53 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1100 0 0 {name=xhold54 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1100 0 0 {name=xhold55 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1100 0 0 {name=xhold56 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1100 0 0 {name=xhold57 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1100 0 0 {name=xhold58 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1100 0 0 {name=xhold59 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1100 0 0 {name=xhold60 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1100 0 0 {name=xhold61 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1100 0 0 {name=xhold62 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1100 0 0 {name=xhold63 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1100 0 0 {name=xhold64 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1100 0 0 {name=xhold65 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1100 0 0 {name=xhold66 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1100 0 0 {name=xhold67 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1220 0 0 {name=xhold68 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1220 0 0 {name=xhold69 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1220 0 0 {name=xhold70 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1220 0 0 {name=xhold71 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1220 0 0 {name=xhold72 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1220 0 0 {name=xhold73 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1220 0 0 {name=xhold74 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1220 0 0 {name=xhold75 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1220 0 0 {name=xhold76 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1220 0 0 {name=xhold77 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1220 0 0 {name=xhold78 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1220 0 0 {name=xhold79 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1220 0 0 {name=xhold80 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1220 0 0 {name=xhold81 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1220 0 0 {name=xhold82 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1220 0 0 {name=xhold83 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1220 0 0 {name=xhold84 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1220 0 0 {name=xhold85 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1220 0 0 {name=xhold86 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1220 0 0 {name=xhold87 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1340 0 0 {name=xhold88 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1340 0 0 {name=xhold89 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1340 0 0 {name=xhold90 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1340 0 0 {name=xhold91 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1340 0 0 {name=xhold92 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1340 0 0 {name=xhold93 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1340 0 0 {name=xhold94 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1340 0 0 {name=xhold95 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1340 0 0 {name=xhold96 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1340 0 0 {name=xhold97 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1340 0 0 {name=xhold98 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1340 0 0 {name=xhold99 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1340 0 0 {name=xhold100 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1340 0 0 {name=xhold101 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1340 0 0 {name=xhold102 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1340 0 0 {name=xhold103 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1340 0 0 {name=xhold104 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1340 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1340 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1340 0 0 {name=xinput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1460 0 0 {name=xinput6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1460 0 0 {name=xinput7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1460 0 0 {name=xinput8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1460 0 0 {name=xinput9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1460 0 0 {name=xinput10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1460 0 0 {name=xinput11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1460 0 0 {name=xinput12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlymetal6s2s_1.sym} 3549 1460 0 0 {name=xmax_cap32 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 229 1770 0 0 {name=x_230_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 709 1770 0 0 {name=x_298_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 1189 1770 0 0 {name=x_217_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 1669 1770 0 0 {name=x_242_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2149 1790 0 0 {name=x_219_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2629 1790 0 0 {name=x_225_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 3109 1810 0 0 {name=x_229_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211oi_2.sym} 3589 1790 0 0 {name=x_209_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211oi_2.sym} 4069 1790 0 0 {name=x_210_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 4549 1810 0 0 {name=x_254_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 5029 1810 0 0 {name=x_260_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 5509 1810 0 0 {name=x_266_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 5989 1810 0 0 {name=x_272_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 6469 1810 0 0 {name=x_278_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 6949 1810 0 0 {name=x_284_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 7429 1810 0 0 {name=x_290_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 7909 1810 0 0 {name=x_296_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2111o_2.sym} 8389 1810 0 0 {name=x_213_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 8849 1750 0 0 {name=x_162_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 9329 1750 0 0 {name=x_236_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 209 2050 0 0 {name=x_163_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 689 2050 0 0 {name=x_224_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 1169 2070 0 0 {name=x_190_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 1649 2070 0 0 {name=x_216_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 2129 2070 0 0 {name=x_239_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 2609 2070 0 0 {name=x_172_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 3089 2070 0 0 {name=x_235_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 3569 2070 0 0 {name=x_319_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4029 2040 0 0 {name=x_244_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4509 2040 0 0 {name=x_245_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4989 2040 0 0 {name=x_246_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5469 2040 0 0 {name=x_247_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 2050 0 0 {name=x_156_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 2050 0 0 {name=x_157_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 2050 0 0 {name=x_158_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 2050 0 0 {name=x_159_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 2050 0 0 {name=x_160_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 2050 0 0 {name=x_161_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 2050 0 0 {name=x_164_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 2050 0 0 {name=x_165_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 2350 0 0 {name=x_166_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 2350 0 0 {name=x_167_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 2350 0 0 {name=x_168_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 2350 0 0 {name=x_169_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 2350 0 0 {name=x_170_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 2350 0 0 {name=x_171_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 2350 0 0 {name=x_173_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 2350 0 0 {name=x_174_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 2350 0 0 {name=x_175_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 2350 0 0 {name=x_176_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 2350 0 0 {name=x_177_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 2350 0 0 {name=x_178_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 2350 0 0 {name=x_179_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 2350 0 0 {name=x_180_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 2350 0 0 {name=x_182_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 2350 0 0 {name=x_183_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 2350 0 0 {name=x_184_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 2350 0 0 {name=x_185_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 2350 0 0 {name=x_186_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 2350 0 0 {name=x_187_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 2650 0 0 {name=x_188_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 2650 0 0 {name=x_189_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 2650 0 0 {name=x_191_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 2650 0 0 {name=x_192_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 2650 0 0 {name=x_193_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 2650 0 0 {name=x_194_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 2650 0 0 {name=x_195_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 2650 0 0 {name=x_196_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 2650 0 0 {name=x_197_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 2650 0 0 {name=x_198_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 2650 0 0 {name=x_200_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 2650 0 0 {name=x_201_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 2650 0 0 {name=x_202_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 2650 0 0 {name=x_203_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 2650 0 0 {name=x_204_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 2650 0 0 {name=x_205_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 2650 0 0 {name=x_206_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 2650 0 0 {name=x_207_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 2650 0 0 {name=x_212_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 2650 0 0 {name=x_253_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 2950 0 0 {name=x_259_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 2950 0 0 {name=x_265_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 2950 0 0 {name=x_271_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 2950 0 0 {name=x_277_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 2950 0 0 {name=x_283_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 2950 0 0 {name=x_289_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 2950 0 0 {name=x_295_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 2950 0 0 {name=x_301_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 2950 0 0 {name=x_302_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 2950 0 0 {name=x_303_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 2950 0 0 {name=x_304_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 2950 0 0 {name=x_305_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 2950 0 0 {name=x_306_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 2950 0 0 {name=x_307_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 2950 0 0 {name=x_308_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 2950 0 0 {name=x_311_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 2950 0 0 {name=x_312_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 2950 0 0 {name=x_313_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 2950 0 0 {name=x_314_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 2950 0 0 {name=x_315_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 3250 0 0 {name=x_316_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 3250 0 0 {name=x_317_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 3250 0 0 {name=x_318_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 3250 0 0 {name=x_320_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 3250 0 0 {name=x_321_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 2589 3290 0 0 {name=x_250_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 3069 3290 0 0 {name=x_256_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 3549 3290 0 0 {name=x_262_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 4029 3290 0 0 {name=x_268_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 4509 3290 0 0 {name=x_274_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 4989 3290 0 0 {name=x_280_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 5469 3290 0 0 {name=x_286_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 5949 3290 0 0 {name=x_292_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 6449 3250 0 0 {name=x_199_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 6929 3250 0 0 {name=x_251_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 7409 3250 0 0 {name=x_257_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 7889 3250 0 0 {name=x_263_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 8369 3250 0 0 {name=x_269_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 8849 3250 0 0 {name=x_275_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 9329 3250 0 0 {name=x_281_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 209 3550 0 0 {name=x_287_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 689 3550 0 0 {name=x_293_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1169 3550 0 0 {name=x_211_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1649 3550 0 0 {name=x_218_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2129 3550 0 0 {name=x_231_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2609 3550 0 0 {name=x_232_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3089 3550 0 0 {name=x_237_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3569 3550 0 0 {name=x_240_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4049 3550 0 0 {name=x_299_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4529 3550 0 0 {name=x_309_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor4_2.sym} 5009 3590 0 0 {name=x_248_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor4_4.sym} 5489 3590 0 0 {name=x_300_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor4b_2.sym} 5969 3590 0 0 {name=x_249_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 6469 3570 0 0 {name=x_214_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 6949 3570 0 0 {name=x_220_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 7429 3570 0 0 {name=x_223_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 7909 3570 0 0 {name=x_233_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 8389 3570 0 0 {name=x_238_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 8869 3570 0 0 {name=x_241_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 9349 3570 0 0 {name=x_243_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 229 3870 0 0 {name=x_255_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 709 3870 0 0 {name=x_261_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 1189 3870 0 0 {name=x_267_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 1669 3870 0 0 {name=x_273_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 2149 3870 0 0 {name=x_279_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 2629 3870 0 0 {name=x_285_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 3109 3870 0 0 {name=x_291_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 3589 3870 0 0 {name=x_297_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 4069 3870 0 0 {name=x_215_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 4549 3870 0 0 {name=x_228_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 5029 3870 0 0 {name=x_252_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 5509 3870 0 0 {name=x_258_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 5989 3870 0 0 {name=x_264_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 6469 3870 0 0 {name=x_270_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 6949 3870 0 0 {name=x_276_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 7429 3870 0 0 {name=x_282_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 7909 3870 0 0 {name=x_288_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 8389 3870 0 0 {name=x_294_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o41a_2.sym} 8869 3910 0 0 {name=x_208_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 9329 3850 0 0 {name=x_234_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 209 4170 0 0 {name=x_222_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 689 4170 0 0 {name=x_227_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 1169 4190 0 0 {name=x_310_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 1649 4190 0 0 {name=x_181_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 2129 4150 0 0 {name=x_221_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 2609 4150 0 0 {name=x_226_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 149 10 0 0 {name=l1 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 149 30 0 0 {name=l2 lab=_064_}
C {devices/lab_pin.sym} 149 50 0 0 {name=l3 lab=net4}
C {devices/lab_pin.sym} 329 10 0 1 {name=l4 lab=net13}
C {devices/lab_pin.sym} 629 10 0 0 {name=l5 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 629 30 0 0 {name=l6 lab=_065_}
C {devices/lab_pin.sym} 629 50 0 0 {name=l7 lab=net4}
C {devices/lab_pin.sym} 809 10 0 1 {name=l8 lab=net14}
C {devices/lab_pin.sym} 1109 10 0 0 {name=l9 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 1109 30 0 0 {name=l10 lab=_066_}
C {devices/lab_pin.sym} 1109 50 0 0 {name=l11 lab=net4}
C {devices/lab_pin.sym} 1289 10 0 1 {name=l12 lab=net15}
C {devices/lab_pin.sym} 1589 10 0 0 {name=l13 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 1589 30 0 0 {name=l14 lab=_067_}
C {devices/lab_pin.sym} 1589 50 0 0 {name=l15 lab=net4}
C {devices/lab_pin.sym} 1769 10 0 1 {name=l16 lab=net16}
C {devices/lab_pin.sym} 2069 10 0 0 {name=l17 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 2069 30 0 0 {name=l18 lab=_068_}
C {devices/lab_pin.sym} 2069 50 0 0 {name=l19 lab=net4}
C {devices/lab_pin.sym} 2249 10 0 1 {name=l20 lab=wptr_0_}
C {devices/lab_pin.sym} 2549 10 0 0 {name=l21 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 2549 30 0 0 {name=l22 lab=_069_}
C {devices/lab_pin.sym} 2549 50 0 0 {name=l23 lab=net4}
C {devices/lab_pin.sym} 2729 10 0 1 {name=l24 lab=wptr_1_}
C {devices/lab_pin.sym} 3029 10 0 0 {name=l25 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 3029 30 0 0 {name=l26 lab=_070_}
C {devices/lab_pin.sym} 3029 50 0 0 {name=l27 lab=net4}
C {devices/lab_pin.sym} 3209 10 0 1 {name=l28 lab=wptr_2_}
C {devices/lab_pin.sym} 3509 10 0 0 {name=l29 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 3509 30 0 0 {name=l30 lab=_071_}
C {devices/lab_pin.sym} 3509 50 0 0 {name=l31 lab=net4}
C {devices/lab_pin.sym} 3689 10 0 1 {name=l32 lab=rptr_0_}
C {devices/lab_pin.sym} 3989 10 0 0 {name=l33 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 3989 30 0 0 {name=l34 lab=_072_}
C {devices/lab_pin.sym} 3989 50 0 0 {name=l35 lab=net4}
C {devices/lab_pin.sym} 4169 10 0 1 {name=l36 lab=rptr_1_}
C {devices/lab_pin.sym} 4469 10 0 0 {name=l37 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 4469 30 0 0 {name=l38 lab=_073_}
C {devices/lab_pin.sym} 4469 50 0 0 {name=l39 lab=net4}
C {devices/lab_pin.sym} 4649 10 0 1 {name=l40 lab=rptr_2_}
C {devices/lab_pin.sym} 4949 10 0 0 {name=l41 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 4949 30 0 0 {name=l42 lab=_000_}
C {devices/lab_pin.sym} 5129 10 0 1 {name=l43 lab=mem_0__0_}
C {devices/lab_pin.sym} 5429 10 0 0 {name=l44 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 5429 30 0 0 {name=l45 lab=_001_}
C {devices/lab_pin.sym} 5609 10 0 1 {name=l46 lab=mem_0__1_}
C {devices/lab_pin.sym} 5909 10 0 0 {name=l47 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 5909 30 0 0 {name=l48 lab=_002_}
C {devices/lab_pin.sym} 6089 10 0 1 {name=l49 lab=mem_0__2_}
C {devices/lab_pin.sym} 6389 10 0 0 {name=l50 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 6389 30 0 0 {name=l51 lab=_003_}
C {devices/lab_pin.sym} 6569 10 0 1 {name=l52 lab=mem_0__3_}
C {devices/lab_pin.sym} 6869 10 0 0 {name=l53 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 6869 30 0 0 {name=l54 lab=_004_}
C {devices/lab_pin.sym} 7049 10 0 1 {name=l55 lab=mem_0__4_}
C {devices/lab_pin.sym} 7349 10 0 0 {name=l56 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 7349 30 0 0 {name=l57 lab=_005_}
C {devices/lab_pin.sym} 7529 10 0 1 {name=l58 lab=mem_0__5_}
C {devices/lab_pin.sym} 7829 10 0 0 {name=l59 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 7829 30 0 0 {name=l60 lab=_006_}
C {devices/lab_pin.sym} 8009 10 0 1 {name=l61 lab=mem_0__6_}
C {devices/lab_pin.sym} 8309 10 0 0 {name=l62 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 8309 30 0 0 {name=l63 lab=_007_}
C {devices/lab_pin.sym} 8489 10 0 1 {name=l64 lab=mem_0__7_}
C {devices/lab_pin.sym} 8789 10 0 0 {name=l65 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 8789 30 0 0 {name=l66 lab=_008_}
C {devices/lab_pin.sym} 8969 10 0 1 {name=l67 lab=mem_1__0_}
C {devices/lab_pin.sym} 9269 10 0 0 {name=l68 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 9269 30 0 0 {name=l69 lab=_009_}
C {devices/lab_pin.sym} 9449 10 0 1 {name=l70 lab=mem_1__1_}
C {devices/lab_pin.sym} 149 150 0 0 {name=l71 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 149 170 0 0 {name=l72 lab=_010_}
C {devices/lab_pin.sym} 329 150 0 1 {name=l73 lab=mem_1__2_}
C {devices/lab_pin.sym} 629 150 0 0 {name=l74 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 629 170 0 0 {name=l75 lab=_011_}
C {devices/lab_pin.sym} 809 150 0 1 {name=l76 lab=mem_1__3_}
C {devices/lab_pin.sym} 1109 150 0 0 {name=l77 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 1109 170 0 0 {name=l78 lab=_012_}
C {devices/lab_pin.sym} 1289 150 0 1 {name=l79 lab=mem_1__4_}
C {devices/lab_pin.sym} 1589 150 0 0 {name=l80 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 1589 170 0 0 {name=l81 lab=_013_}
C {devices/lab_pin.sym} 1769 150 0 1 {name=l82 lab=mem_1__5_}
C {devices/lab_pin.sym} 2069 150 0 0 {name=l83 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 2069 170 0 0 {name=l84 lab=_014_}
C {devices/lab_pin.sym} 2249 150 0 1 {name=l85 lab=mem_1__6_}
C {devices/lab_pin.sym} 2549 150 0 0 {name=l86 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 2549 170 0 0 {name=l87 lab=_015_}
C {devices/lab_pin.sym} 2729 150 0 1 {name=l88 lab=mem_1__7_}
C {devices/lab_pin.sym} 3029 150 0 0 {name=l89 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 3029 170 0 0 {name=l90 lab=_016_}
C {devices/lab_pin.sym} 3209 150 0 1 {name=l91 lab=mem_2__0_}
C {devices/lab_pin.sym} 3509 150 0 0 {name=l92 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 3509 170 0 0 {name=l93 lab=_017_}
C {devices/lab_pin.sym} 3689 150 0 1 {name=l94 lab=mem_2__1_}
C {devices/lab_pin.sym} 3989 150 0 0 {name=l95 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 3989 170 0 0 {name=l96 lab=_018_}
C {devices/lab_pin.sym} 4169 150 0 1 {name=l97 lab=mem_2__2_}
C {devices/lab_pin.sym} 4469 150 0 0 {name=l98 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 4469 170 0 0 {name=l99 lab=_019_}
C {devices/lab_pin.sym} 4649 150 0 1 {name=l100 lab=mem_2__3_}
C {devices/lab_pin.sym} 4949 150 0 0 {name=l101 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 4949 170 0 0 {name=l102 lab=_020_}
C {devices/lab_pin.sym} 5129 150 0 1 {name=l103 lab=mem_2__4_}
C {devices/lab_pin.sym} 5429 150 0 0 {name=l104 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 5429 170 0 0 {name=l105 lab=_021_}
C {devices/lab_pin.sym} 5609 150 0 1 {name=l106 lab=mem_2__5_}
C {devices/lab_pin.sym} 5909 150 0 0 {name=l107 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 5909 170 0 0 {name=l108 lab=_022_}
C {devices/lab_pin.sym} 6089 150 0 1 {name=l109 lab=mem_2__6_}
C {devices/lab_pin.sym} 6389 150 0 0 {name=l110 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 6389 170 0 0 {name=l111 lab=_023_}
C {devices/lab_pin.sym} 6569 150 0 1 {name=l112 lab=mem_2__7_}
C {devices/lab_pin.sym} 6869 150 0 0 {name=l113 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 6869 170 0 0 {name=l114 lab=_024_}
C {devices/lab_pin.sym} 7049 150 0 1 {name=l115 lab=mem_3__0_}
C {devices/lab_pin.sym} 7349 150 0 0 {name=l116 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 7349 170 0 0 {name=l117 lab=_025_}
C {devices/lab_pin.sym} 7529 150 0 1 {name=l118 lab=mem_3__1_}
C {devices/lab_pin.sym} 7829 150 0 0 {name=l119 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 7829 170 0 0 {name=l120 lab=_026_}
C {devices/lab_pin.sym} 8009 150 0 1 {name=l121 lab=mem_3__2_}
C {devices/lab_pin.sym} 8309 150 0 0 {name=l122 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 8309 170 0 0 {name=l123 lab=_027_}
C {devices/lab_pin.sym} 8489 150 0 1 {name=l124 lab=mem_3__3_}
C {devices/lab_pin.sym} 8789 150 0 0 {name=l125 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 8789 170 0 0 {name=l126 lab=_028_}
C {devices/lab_pin.sym} 8969 150 0 1 {name=l127 lab=mem_3__4_}
C {devices/lab_pin.sym} 9269 150 0 0 {name=l128 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 9269 170 0 0 {name=l129 lab=_029_}
C {devices/lab_pin.sym} 9449 150 0 1 {name=l130 lab=mem_3__5_}
C {devices/lab_pin.sym} 149 290 0 0 {name=l131 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 149 310 0 0 {name=l132 lab=_030_}
C {devices/lab_pin.sym} 329 290 0 1 {name=l133 lab=mem_3__6_}
C {devices/lab_pin.sym} 629 290 0 0 {name=l134 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 629 310 0 0 {name=l135 lab=_031_}
C {devices/lab_pin.sym} 809 290 0 1 {name=l136 lab=mem_3__7_}
C {devices/lab_pin.sym} 1109 290 0 0 {name=l137 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 1109 310 0 0 {name=l138 lab=_032_}
C {devices/lab_pin.sym} 1289 290 0 1 {name=l139 lab=mem_4__0_}
C {devices/lab_pin.sym} 1589 290 0 0 {name=l140 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 1589 310 0 0 {name=l141 lab=_033_}
C {devices/lab_pin.sym} 1769 290 0 1 {name=l142 lab=mem_4__1_}
C {devices/lab_pin.sym} 2069 290 0 0 {name=l143 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 2069 310 0 0 {name=l144 lab=_034_}
C {devices/lab_pin.sym} 2249 290 0 1 {name=l145 lab=mem_4__2_}
C {devices/lab_pin.sym} 2549 290 0 0 {name=l146 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 2549 310 0 0 {name=l147 lab=_035_}
C {devices/lab_pin.sym} 2729 290 0 1 {name=l148 lab=mem_4__3_}
C {devices/lab_pin.sym} 3029 290 0 0 {name=l149 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 3029 310 0 0 {name=l150 lab=_036_}
C {devices/lab_pin.sym} 3209 290 0 1 {name=l151 lab=mem_4__4_}
C {devices/lab_pin.sym} 3509 290 0 0 {name=l152 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 3509 310 0 0 {name=l153 lab=_037_}
C {devices/lab_pin.sym} 3689 290 0 1 {name=l154 lab=mem_4__5_}
C {devices/lab_pin.sym} 3989 290 0 0 {name=l155 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 3989 310 0 0 {name=l156 lab=_038_}
C {devices/lab_pin.sym} 4169 290 0 1 {name=l157 lab=mem_4__6_}
C {devices/lab_pin.sym} 4469 290 0 0 {name=l158 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 4469 310 0 0 {name=l159 lab=_039_}
C {devices/lab_pin.sym} 4649 290 0 1 {name=l160 lab=mem_4__7_}
C {devices/lab_pin.sym} 4949 290 0 0 {name=l161 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 4949 310 0 0 {name=l162 lab=_040_}
C {devices/lab_pin.sym} 5129 290 0 1 {name=l163 lab=mem_5__0_}
C {devices/lab_pin.sym} 5429 290 0 0 {name=l164 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 5429 310 0 0 {name=l165 lab=_041_}
C {devices/lab_pin.sym} 5609 290 0 1 {name=l166 lab=mem_5__1_}
C {devices/lab_pin.sym} 5909 290 0 0 {name=l167 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 5909 310 0 0 {name=l168 lab=_042_}
C {devices/lab_pin.sym} 6089 290 0 1 {name=l169 lab=mem_5__2_}
C {devices/lab_pin.sym} 6389 290 0 0 {name=l170 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 6389 310 0 0 {name=l171 lab=_043_}
C {devices/lab_pin.sym} 6569 290 0 1 {name=l172 lab=mem_5__3_}
C {devices/lab_pin.sym} 6869 290 0 0 {name=l173 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 6869 310 0 0 {name=l174 lab=_044_}
C {devices/lab_pin.sym} 7049 290 0 1 {name=l175 lab=mem_5__4_}
C {devices/lab_pin.sym} 7349 290 0 0 {name=l176 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 7349 310 0 0 {name=l177 lab=_045_}
C {devices/lab_pin.sym} 7529 290 0 1 {name=l178 lab=mem_5__5_}
C {devices/lab_pin.sym} 7829 290 0 0 {name=l179 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 7829 310 0 0 {name=l180 lab=_046_}
C {devices/lab_pin.sym} 8009 290 0 1 {name=l181 lab=mem_5__6_}
C {devices/lab_pin.sym} 8309 290 0 0 {name=l182 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 8309 310 0 0 {name=l183 lab=_047_}
C {devices/lab_pin.sym} 8489 290 0 1 {name=l184 lab=mem_5__7_}
C {devices/lab_pin.sym} 8789 290 0 0 {name=l185 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 8789 310 0 0 {name=l186 lab=_048_}
C {devices/lab_pin.sym} 8969 290 0 1 {name=l187 lab=mem_6__0_}
C {devices/lab_pin.sym} 9269 290 0 0 {name=l188 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 9269 310 0 0 {name=l189 lab=_049_}
C {devices/lab_pin.sym} 9449 290 0 1 {name=l190 lab=mem_6__1_}
C {devices/lab_pin.sym} 149 430 0 0 {name=l191 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 149 450 0 0 {name=l192 lab=_050_}
C {devices/lab_pin.sym} 329 430 0 1 {name=l193 lab=mem_6__2_}
C {devices/lab_pin.sym} 629 430 0 0 {name=l194 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 629 450 0 0 {name=l195 lab=_051_}
C {devices/lab_pin.sym} 809 430 0 1 {name=l196 lab=mem_6__3_}
C {devices/lab_pin.sym} 1109 430 0 0 {name=l197 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 1109 450 0 0 {name=l198 lab=_052_}
C {devices/lab_pin.sym} 1289 430 0 1 {name=l199 lab=mem_6__4_}
C {devices/lab_pin.sym} 1589 430 0 0 {name=l200 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 1589 450 0 0 {name=l201 lab=_053_}
C {devices/lab_pin.sym} 1769 430 0 1 {name=l202 lab=mem_6__5_}
C {devices/lab_pin.sym} 2069 430 0 0 {name=l203 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 2069 450 0 0 {name=l204 lab=_054_}
C {devices/lab_pin.sym} 2249 430 0 1 {name=l205 lab=mem_6__6_}
C {devices/lab_pin.sym} 2549 430 0 0 {name=l206 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 2549 450 0 0 {name=l207 lab=_055_}
C {devices/lab_pin.sym} 2729 430 0 1 {name=l208 lab=mem_6__7_}
C {devices/lab_pin.sym} 3029 430 0 0 {name=l209 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 3029 450 0 0 {name=l210 lab=_056_}
C {devices/lab_pin.sym} 3209 430 0 1 {name=l211 lab=mem_7__0_}
C {devices/lab_pin.sym} 3509 430 0 0 {name=l212 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 3509 450 0 0 {name=l213 lab=_057_}
C {devices/lab_pin.sym} 3689 430 0 1 {name=l214 lab=mem_7__1_}
C {devices/lab_pin.sym} 3989 430 0 0 {name=l215 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 3989 450 0 0 {name=l216 lab=_058_}
C {devices/lab_pin.sym} 4169 430 0 1 {name=l217 lab=mem_7__2_}
C {devices/lab_pin.sym} 4469 430 0 0 {name=l218 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 4469 450 0 0 {name=l219 lab=_059_}
C {devices/lab_pin.sym} 4649 430 0 1 {name=l220 lab=mem_7__3_}
C {devices/lab_pin.sym} 4949 430 0 0 {name=l221 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 4949 450 0 0 {name=l222 lab=_060_}
C {devices/lab_pin.sym} 5129 430 0 1 {name=l223 lab=mem_7__4_}
C {devices/lab_pin.sym} 5429 430 0 0 {name=l224 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 5429 450 0 0 {name=l225 lab=_061_}
C {devices/lab_pin.sym} 5609 430 0 1 {name=l226 lab=mem_7__5_}
C {devices/lab_pin.sym} 5909 430 0 0 {name=l227 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 5909 450 0 0 {name=l228 lab=_062_}
C {devices/lab_pin.sym} 6089 430 0 1 {name=l229 lab=mem_7__6_}
C {devices/lab_pin.sym} 6389 430 0 0 {name=l230 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 6389 450 0 0 {name=l231 lab=_063_}
C {devices/lab_pin.sym} 6569 430 0 1 {name=l232 lab=mem_7__7_}
C {devices/lab_pin.sym} 149 740 0 0 {name=l233 lab=rptr_2_}
C {devices/lab_pin.sym} 229 740 0 1 {name=l234 lab=net33}
C {devices/lab_pin.sym} 629 740 0 0 {name=l235 lab=rptr_0_}
C {devices/lab_pin.sym} 709 740 0 1 {name=l236 lab=net37}
C {devices/lab_pin.sym} 1109 740 0 0 {name=l237 lab=net40}
C {devices/lab_pin.sym} 1189 740 0 1 {name=l238 lab=net39}
C {devices/lab_pin.sym} 1589 740 0 0 {name=l239 lab=rptr_0_}
C {devices/lab_pin.sym} 1669 740 0 1 {name=l240 lab=net40}
C {devices/lab_pin.sym} 2069 740 0 0 {name=l241 lab=clr}
C {devices/lab_pin.sym} 2149 740 0 1 {name=l242 lab=net1}
C {devices/lab_pin.sym} 2549 740 0 0 {name=l243 lab=rst_n}
C {devices/lab_pin.sym} 2629 740 0 1 {name=l244 lab=net4}
C {devices/lab_pin.sym} 3029 740 0 0 {name=l245 lab=_120_}
C {devices/lab_pin.sym} 3109 740 0 1 {name=l246 lab=net27}
C {devices/lab_pin.sym} 3509 740 0 0 {name=l247 lab=_120_}
C {devices/lab_pin.sym} 3589 740 0 1 {name=l248 lab=net28}
C {devices/lab_pin.sym} 3989 740 0 0 {name=l249 lab=_132_}
C {devices/lab_pin.sym} 4069 740 0 1 {name=l250 lab=net29}
C {devices/lab_pin.sym} 4469 740 0 0 {name=l251 lab=net31}
C {devices/lab_pin.sym} 4549 740 0 1 {name=l252 lab=net30}
C {devices/lab_pin.sym} 4949 740 0 0 {name=l253 lab=_131_}
C {devices/lab_pin.sym} 5029 740 0 1 {name=l254 lab=net31}
C {devices/lab_pin.sym} 5429 740 0 0 {name=l255 lab=net13}
C {devices/lab_pin.sym} 5509 740 0 1 {name=l256 lab=count[0]}
C {devices/lab_pin.sym} 5909 740 0 0 {name=l257 lab=net14}
C {devices/lab_pin.sym} 5989 740 0 1 {name=l258 lab=count[1]}
C {devices/lab_pin.sym} 6389 740 0 0 {name=l259 lab=net15}
C {devices/lab_pin.sym} 6469 740 0 1 {name=l260 lab=count[2]}
C {devices/lab_pin.sym} 6869 740 0 0 {name=l261 lab=net16}
C {devices/lab_pin.sym} 6949 740 0 1 {name=l262 lab=count[3]}
C {devices/lab_pin.sym} 7349 740 0 0 {name=l263 lab=net17}
C {devices/lab_pin.sym} 7429 740 0 1 {name=l264 lab=empty}
C {devices/lab_pin.sym} 7829 740 0 0 {name=l265 lab=net18}
C {devices/lab_pin.sym} 7909 740 0 1 {name=l266 lab=full}
C {devices/lab_pin.sym} 8309 740 0 0 {name=l267 lab=net19}
C {devices/lab_pin.sym} 8389 740 0 1 {name=l268 lab=rdata[0]}
C {devices/lab_pin.sym} 8789 740 0 0 {name=l269 lab=net20}
C {devices/lab_pin.sym} 8869 740 0 1 {name=l270 lab=rdata[1]}
C {devices/lab_pin.sym} 9269 740 0 0 {name=l271 lab=net21}
C {devices/lab_pin.sym} 9349 740 0 1 {name=l272 lab=rdata[2]}
C {devices/lab_pin.sym} 149 860 0 0 {name=l273 lab=net22}
C {devices/lab_pin.sym} 229 860 0 1 {name=l274 lab=rdata[3]}
C {devices/lab_pin.sym} 629 860 0 0 {name=l275 lab=net23}
C {devices/lab_pin.sym} 709 860 0 1 {name=l276 lab=rdata[4]}
C {devices/lab_pin.sym} 1109 860 0 0 {name=l277 lab=net24}
C {devices/lab_pin.sym} 1189 860 0 1 {name=l278 lab=rdata[5]}
C {devices/lab_pin.sym} 1589 860 0 0 {name=l279 lab=net25}
C {devices/lab_pin.sym} 1669 860 0 1 {name=l280 lab=rdata[6]}
C {devices/lab_pin.sym} 2069 860 0 0 {name=l281 lab=net26}
C {devices/lab_pin.sym} 2149 860 0 1 {name=l282 lab=rdata[7]}
C {devices/lab_pin.sym} 2549 860 0 0 {name=l283 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 2629 860 0 1 {name=l284 lab=nc_clkload0_X}
C {devices/lab_pin.sym} 3029 860 0 0 {name=l285 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 3109 860 0 1 {name=l286 lab=nc_clkload1_X}
C {devices/lab_pin.sym} 3509 860 0 0 {name=l287 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 3589 860 0 1 {name=l288 lab=nc_clkload2_X}
C {devices/lab_pin.sym} 3989 860 0 0 {name=l289 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 4069 860 0 1 {name=l290 lab=nc_clkload3_X}
C {devices/lab_pin.sym} 4469 860 0 0 {name=l291 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 4549 860 0 1 {name=l292 lab=nc_clkload4_X}
C {devices/lab_pin.sym} 4949 860 0 0 {name=l293 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 5029 860 0 1 {name=l294 lab=nc_clkload5_X}
C {devices/lab_pin.sym} 5429 860 0 0 {name=l295 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 5509 860 0 1 {name=l296 lab=nc_clkload6_X}
C {devices/lab_pin.sym} 5909 860 0 0 {name=l297 lab=clknet_0_clk}
C {devices/lab_pin.sym} 5989 860 0 1 {name=l298 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 6389 860 0 0 {name=l299 lab=clknet_0_clk}
C {devices/lab_pin.sym} 6469 860 0 1 {name=l300 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 6869 860 0 0 {name=l301 lab=clknet_0_clk}
C {devices/lab_pin.sym} 6949 860 0 1 {name=l302 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 7349 860 0 0 {name=l303 lab=clknet_0_clk}
C {devices/lab_pin.sym} 7429 860 0 1 {name=l304 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 7829 860 0 0 {name=l305 lab=clknet_0_clk}
C {devices/lab_pin.sym} 7909 860 0 1 {name=l306 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 8309 860 0 0 {name=l307 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8389 860 0 1 {name=l308 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 8789 860 0 0 {name=l309 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8869 860 0 1 {name=l310 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 9269 860 0 0 {name=l311 lab=clknet_0_clk}
C {devices/lab_pin.sym} 9349 860 0 1 {name=l312 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 149 980 0 0 {name=l313 lab=clknet_0_clk}
C {devices/lab_pin.sym} 229 980 0 1 {name=l314 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 629 980 0 0 {name=l315 lab=clknet_0_clk}
C {devices/lab_pin.sym} 709 980 0 1 {name=l316 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 1109 980 0 0 {name=l317 lab=clknet_0_clk}
C {devices/lab_pin.sym} 1189 980 0 1 {name=l318 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 1589 980 0 0 {name=l319 lab=clknet_0_clk}
C {devices/lab_pin.sym} 1669 980 0 1 {name=l320 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 2069 980 0 0 {name=l321 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2149 980 0 1 {name=l322 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 2549 980 0 0 {name=l323 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2629 980 0 1 {name=l324 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 3029 980 0 0 {name=l325 lab=clknet_0_clk}
C {devices/lab_pin.sym} 3109 980 0 1 {name=l326 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 3509 980 0 0 {name=l327 lab=clknet_0_clk}
C {devices/lab_pin.sym} 3589 980 0 1 {name=l328 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 3989 980 0 0 {name=l329 lab=clk}
C {devices/lab_pin.sym} 4069 980 0 1 {name=l330 lab=clknet_0_clk}
C {devices/lab_pin.sym} 4469 980 0 0 {name=l331 lab=net36}
C {devices/lab_pin.sym} 4549 980 0 1 {name=l332 lab=net34}
C {devices/lab_pin.sym} 4949 980 0 0 {name=l333 lab=net36}
C {devices/lab_pin.sym} 5029 980 0 1 {name=l334 lab=net35}
C {devices/lab_pin.sym} 5429 980 0 0 {name=l335 lab=rptr_1_}
C {devices/lab_pin.sym} 5509 980 0 1 {name=l336 lab=net36}
C {devices/lab_pin.sym} 5909 980 0 0 {name=l337 lab=rptr_0_}
C {devices/lab_pin.sym} 5989 980 0 1 {name=l338 lab=net38}
C {devices/lab_pin.sym} 6389 980 0 0 {name=l339 lab=mem_2__1_}
C {devices/lab_pin.sym} 6469 980 0 1 {name=l340 lab=net41}
C {devices/lab_pin.sym} 6869 980 0 0 {name=l341 lab=mem_6__0_}
C {devices/lab_pin.sym} 6949 980 0 1 {name=l342 lab=net42}
C {devices/lab_pin.sym} 7349 980 0 0 {name=l343 lab=mem_4__0_}
C {devices/lab_pin.sym} 7429 980 0 1 {name=l344 lab=net43}
C {devices/lab_pin.sym} 7829 980 0 0 {name=l345 lab=mem_3__0_}
C {devices/lab_pin.sym} 7909 980 0 1 {name=l346 lab=net44}
C {devices/lab_pin.sym} 8309 980 0 0 {name=l347 lab=mem_4__4_}
C {devices/lab_pin.sym} 8389 980 0 1 {name=l348 lab=net45}
C {devices/lab_pin.sym} 8789 980 0 0 {name=l349 lab=mem_6__1_}
C {devices/lab_pin.sym} 8869 980 0 1 {name=l350 lab=net46}
C {devices/lab_pin.sym} 9269 980 0 0 {name=l351 lab=mem_4__2_}
C {devices/lab_pin.sym} 9349 980 0 1 {name=l352 lab=net47}
C {devices/lab_pin.sym} 149 1100 0 0 {name=l353 lab=mem_4__3_}
C {devices/lab_pin.sym} 229 1100 0 1 {name=l354 lab=net48}
C {devices/lab_pin.sym} 629 1100 0 0 {name=l355 lab=mem_6__7_}
C {devices/lab_pin.sym} 709 1100 0 1 {name=l356 lab=net49}
C {devices/lab_pin.sym} 1109 1100 0 0 {name=l357 lab=mem_3__5_}
C {devices/lab_pin.sym} 1189 1100 0 1 {name=l358 lab=net50}
C {devices/lab_pin.sym} 1589 1100 0 0 {name=l359 lab=mem_1__1_}
C {devices/lab_pin.sym} 1669 1100 0 1 {name=l360 lab=net51}
C {devices/lab_pin.sym} 2069 1100 0 0 {name=l361 lab=mem_4__7_}
C {devices/lab_pin.sym} 2149 1100 0 1 {name=l362 lab=net52}
C {devices/lab_pin.sym} 2549 1100 0 0 {name=l363 lab=mem_4__1_}
C {devices/lab_pin.sym} 2629 1100 0 1 {name=l364 lab=net53}
C {devices/lab_pin.sym} 3029 1100 0 0 {name=l365 lab=mem_4__6_}
C {devices/lab_pin.sym} 3109 1100 0 1 {name=l366 lab=net54}
C {devices/lab_pin.sym} 3509 1100 0 0 {name=l367 lab=mem_6__6_}
C {devices/lab_pin.sym} 3589 1100 0 1 {name=l368 lab=net55}
C {devices/lab_pin.sym} 3989 1100 0 0 {name=l369 lab=mem_3__1_}
C {devices/lab_pin.sym} 4069 1100 0 1 {name=l370 lab=net56}
C {devices/lab_pin.sym} 4469 1100 0 0 {name=l371 lab=mem_2__2_}
C {devices/lab_pin.sym} 4549 1100 0 1 {name=l372 lab=net57}
C {devices/lab_pin.sym} 4949 1100 0 0 {name=l373 lab=mem_1__7_}
C {devices/lab_pin.sym} 5029 1100 0 1 {name=l374 lab=net58}
C {devices/lab_pin.sym} 5429 1100 0 0 {name=l375 lab=mem_6__4_}
C {devices/lab_pin.sym} 5509 1100 0 1 {name=l376 lab=net59}
C {devices/lab_pin.sym} 5909 1100 0 0 {name=l377 lab=mem_4__5_}
C {devices/lab_pin.sym} 5989 1100 0 1 {name=l378 lab=net60}
C {devices/lab_pin.sym} 6389 1100 0 0 {name=l379 lab=mem_1__5_}
C {devices/lab_pin.sym} 6469 1100 0 1 {name=l380 lab=net61}
C {devices/lab_pin.sym} 6869 1100 0 0 {name=l381 lab=mem_1__0_}
C {devices/lab_pin.sym} 6949 1100 0 1 {name=l382 lab=net62}
C {devices/lab_pin.sym} 7349 1100 0 0 {name=l383 lab=mem_2__3_}
C {devices/lab_pin.sym} 7429 1100 0 1 {name=l384 lab=net63}
C {devices/lab_pin.sym} 7829 1100 0 0 {name=l385 lab=mem_0__0_}
C {devices/lab_pin.sym} 7909 1100 0 1 {name=l386 lab=net64}
C {devices/lab_pin.sym} 8309 1100 0 0 {name=l387 lab=mem_0__6_}
C {devices/lab_pin.sym} 8389 1100 0 1 {name=l388 lab=net65}
C {devices/lab_pin.sym} 8789 1100 0 0 {name=l389 lab=mem_2__5_}
C {devices/lab_pin.sym} 8869 1100 0 1 {name=l390 lab=net66}
C {devices/lab_pin.sym} 9269 1100 0 0 {name=l391 lab=mem_2__0_}
C {devices/lab_pin.sym} 9349 1100 0 1 {name=l392 lab=net67}
C {devices/lab_pin.sym} 149 1220 0 0 {name=l393 lab=mem_5__4_}
C {devices/lab_pin.sym} 229 1220 0 1 {name=l394 lab=net68}
C {devices/lab_pin.sym} 629 1220 0 0 {name=l395 lab=mem_5__1_}
C {devices/lab_pin.sym} 709 1220 0 1 {name=l396 lab=net69}
C {devices/lab_pin.sym} 1109 1220 0 0 {name=l397 lab=mem_1__4_}
C {devices/lab_pin.sym} 1189 1220 0 1 {name=l398 lab=net70}
C {devices/lab_pin.sym} 1589 1220 0 0 {name=l399 lab=mem_5__5_}
C {devices/lab_pin.sym} 1669 1220 0 1 {name=l400 lab=net71}
C {devices/lab_pin.sym} 2069 1220 0 0 {name=l401 lab=mem_6__3_}
C {devices/lab_pin.sym} 2149 1220 0 1 {name=l402 lab=net72}
C {devices/lab_pin.sym} 2549 1220 0 0 {name=l403 lab=mem_2__7_}
C {devices/lab_pin.sym} 2629 1220 0 1 {name=l404 lab=net73}
C {devices/lab_pin.sym} 3029 1220 0 0 {name=l405 lab=mem_7__5_}
C {devices/lab_pin.sym} 3109 1220 0 1 {name=l406 lab=net74}
C {devices/lab_pin.sym} 3509 1220 0 0 {name=l407 lab=mem_2__4_}
C {devices/lab_pin.sym} 3589 1220 0 1 {name=l408 lab=net75}
C {devices/lab_pin.sym} 3989 1220 0 0 {name=l409 lab=mem_0__1_}
C {devices/lab_pin.sym} 4069 1220 0 1 {name=l410 lab=net76}
C {devices/lab_pin.sym} 4469 1220 0 0 {name=l411 lab=mem_3__7_}
C {devices/lab_pin.sym} 4549 1220 0 1 {name=l412 lab=net77}
C {devices/lab_pin.sym} 4949 1220 0 0 {name=l413 lab=mem_7__6_}
C {devices/lab_pin.sym} 5029 1220 0 1 {name=l414 lab=net78}
C {devices/lab_pin.sym} 5429 1220 0 0 {name=l415 lab=mem_3__2_}
C {devices/lab_pin.sym} 5509 1220 0 1 {name=l416 lab=net79}
C {devices/lab_pin.sym} 5909 1220 0 0 {name=l417 lab=mem_0__5_}
C {devices/lab_pin.sym} 5989 1220 0 1 {name=l418 lab=net80}
C {devices/lab_pin.sym} 6389 1220 0 0 {name=l419 lab=mem_0__2_}
C {devices/lab_pin.sym} 6469 1220 0 1 {name=l420 lab=net81}
C {devices/lab_pin.sym} 6869 1220 0 0 {name=l421 lab=mem_0__4_}
C {devices/lab_pin.sym} 6949 1220 0 1 {name=l422 lab=net82}
C {devices/lab_pin.sym} 7349 1220 0 0 {name=l423 lab=mem_7__0_}
C {devices/lab_pin.sym} 7429 1220 0 1 {name=l424 lab=net83}
C {devices/lab_pin.sym} 7829 1220 0 0 {name=l425 lab=mem_3__4_}
C {devices/lab_pin.sym} 7909 1220 0 1 {name=l426 lab=net84}
C {devices/lab_pin.sym} 8309 1220 0 0 {name=l427 lab=mem_3__6_}
C {devices/lab_pin.sym} 8389 1220 0 1 {name=l428 lab=net85}
C {devices/lab_pin.sym} 8789 1220 0 0 {name=l429 lab=mem_6__2_}
C {devices/lab_pin.sym} 8869 1220 0 1 {name=l430 lab=net86}
C {devices/lab_pin.sym} 9269 1220 0 0 {name=l431 lab=mem_7__7_}
C {devices/lab_pin.sym} 9349 1220 0 1 {name=l432 lab=net87}
C {devices/lab_pin.sym} 149 1340 0 0 {name=l433 lab=mem_5__6_}
C {devices/lab_pin.sym} 229 1340 0 1 {name=l434 lab=net88}
C {devices/lab_pin.sym} 629 1340 0 0 {name=l435 lab=mem_7__3_}
C {devices/lab_pin.sym} 709 1340 0 1 {name=l436 lab=net89}
C {devices/lab_pin.sym} 1109 1340 0 0 {name=l437 lab=mem_0__3_}
C {devices/lab_pin.sym} 1189 1340 0 1 {name=l438 lab=net90}
C {devices/lab_pin.sym} 1589 1340 0 0 {name=l439 lab=mem_2__6_}
C {devices/lab_pin.sym} 1669 1340 0 1 {name=l440 lab=net91}
C {devices/lab_pin.sym} 2069 1340 0 0 {name=l441 lab=mem_6__5_}
C {devices/lab_pin.sym} 2149 1340 0 1 {name=l442 lab=net92}
C {devices/lab_pin.sym} 2549 1340 0 0 {name=l443 lab=mem_1__2_}
C {devices/lab_pin.sym} 2629 1340 0 1 {name=l444 lab=net93}
C {devices/lab_pin.sym} 3029 1340 0 0 {name=l445 lab=mem_1__3_}
C {devices/lab_pin.sym} 3109 1340 0 1 {name=l446 lab=net94}
C {devices/lab_pin.sym} 3509 1340 0 0 {name=l447 lab=mem_3__3_}
C {devices/lab_pin.sym} 3589 1340 0 1 {name=l448 lab=net95}
C {devices/lab_pin.sym} 3989 1340 0 0 {name=l449 lab=mem_7__2_}
C {devices/lab_pin.sym} 4069 1340 0 1 {name=l450 lab=net96}
C {devices/lab_pin.sym} 4469 1340 0 0 {name=l451 lab=mem_5__3_}
C {devices/lab_pin.sym} 4549 1340 0 1 {name=l452 lab=net97}
C {devices/lab_pin.sym} 4949 1340 0 0 {name=l453 lab=mem_7__4_}
C {devices/lab_pin.sym} 5029 1340 0 1 {name=l454 lab=net98}
C {devices/lab_pin.sym} 5429 1340 0 0 {name=l455 lab=mem_7__1_}
C {devices/lab_pin.sym} 5509 1340 0 1 {name=l456 lab=net99}
C {devices/lab_pin.sym} 5909 1340 0 0 {name=l457 lab=mem_5__7_}
C {devices/lab_pin.sym} 5989 1340 0 1 {name=l458 lab=net100}
C {devices/lab_pin.sym} 6389 1340 0 0 {name=l459 lab=mem_5__0_}
C {devices/lab_pin.sym} 6469 1340 0 1 {name=l460 lab=net101}
C {devices/lab_pin.sym} 6869 1340 0 0 {name=l461 lab=mem_5__2_}
C {devices/lab_pin.sym} 6949 1340 0 1 {name=l462 lab=net102}
C {devices/lab_pin.sym} 7349 1340 0 0 {name=l463 lab=mem_0__7_}
C {devices/lab_pin.sym} 7429 1340 0 1 {name=l464 lab=net103}
C {devices/lab_pin.sym} 7829 1340 0 0 {name=l465 lab=mem_1__6_}
C {devices/lab_pin.sym} 7909 1340 0 1 {name=l466 lab=net104}
C {devices/lab_pin.sym} 8309 1340 0 0 {name=l467 lab=pop}
C {devices/lab_pin.sym} 8389 1340 0 1 {name=l468 lab=net2}
C {devices/lab_pin.sym} 8789 1340 0 0 {name=l469 lab=push}
C {devices/lab_pin.sym} 8869 1340 0 1 {name=l470 lab=net3}
C {devices/lab_pin.sym} 9269 1340 0 0 {name=l471 lab=wdata[0]}
C {devices/lab_pin.sym} 9349 1340 0 1 {name=l472 lab=net5}
C {devices/lab_pin.sym} 149 1460 0 0 {name=l473 lab=wdata[1]}
C {devices/lab_pin.sym} 229 1460 0 1 {name=l474 lab=net6}
C {devices/lab_pin.sym} 629 1460 0 0 {name=l475 lab=wdata[2]}
C {devices/lab_pin.sym} 709 1460 0 1 {name=l476 lab=net7}
C {devices/lab_pin.sym} 1109 1460 0 0 {name=l477 lab=wdata[3]}
C {devices/lab_pin.sym} 1189 1460 0 1 {name=l478 lab=net8}
C {devices/lab_pin.sym} 1589 1460 0 0 {name=l479 lab=wdata[4]}
C {devices/lab_pin.sym} 1669 1460 0 1 {name=l480 lab=net9}
C {devices/lab_pin.sym} 2069 1460 0 0 {name=l481 lab=wdata[5]}
C {devices/lab_pin.sym} 2149 1460 0 1 {name=l482 lab=net10}
C {devices/lab_pin.sym} 2549 1460 0 0 {name=l483 lab=wdata[6]}
C {devices/lab_pin.sym} 2629 1460 0 1 {name=l484 lab=net11}
C {devices/lab_pin.sym} 3029 1460 0 0 {name=l485 lab=wdata[7]}
C {devices/lab_pin.sym} 3109 1460 0 1 {name=l486 lab=net12}
C {devices/lab_pin.sym} 3509 1460 0 0 {name=l487 lab=net18}
C {devices/lab_pin.sym} 3589 1460 0 1 {name=l488 lab=net32}
C {devices/lab_pin.sym} 149 1730 0 0 {name=l489 lab=_074_}
C {devices/lab_pin.sym} 149 1770 0 0 {name=l490 lab=_118_}
C {devices/lab_pin.sym} 149 1810 0 0 {name=l491 lab=net1}
C {devices/lab_pin.sym} 309 1770 0 1 {name=l492 lab=_148_}
C {devices/lab_pin.sym} 629 1730 0 0 {name=l493 lab=_075_}
C {devices/lab_pin.sym} 629 1770 0 0 {name=l494 lab=net32}
C {devices/lab_pin.sym} 629 1810 0 0 {name=l495 lab=_076_}
C {devices/lab_pin.sym} 789 1770 0 1 {name=l496 lab=_118_}
C {devices/lab_pin.sym} 1109 1730 0 0 {name=l497 lab=_134_}
C {devices/lab_pin.sym} 1109 1770 0 0 {name=l498 lab=_136_}
C {devices/lab_pin.sym} 1109 1810 0 0 {name=l499 lab=net13}
C {devices/lab_pin.sym} 1269 1770 0 1 {name=l500 lab=_138_}
C {devices/lab_pin.sym} 1589 1730 0 0 {name=l501 lab=net33}
C {devices/lab_pin.sym} 1589 1770 0 0 {name=l502 lab=_153_}
C {devices/lab_pin.sym} 1589 1810 0 0 {name=l503 lab=net1}
C {devices/lab_pin.sym} 1749 1770 0 1 {name=l504 lab=_155_}
C {devices/lab_pin.sym} 2069 1730 0 0 {name=l505 lab=net14}
C {devices/lab_pin.sym} 2069 1770 0 0 {name=l506 lab=net29}
C {devices/lab_pin.sym} 2069 1810 0 0 {name=l507 lab=_133_}
C {devices/lab_pin.sym} 2069 1850 0 0 {name=l508 lab=_139_}
C {devices/lab_pin.sym} 2229 1790 0 1 {name=l509 lab=_065_}
C {devices/lab_pin.sym} 2549 1730 0 0 {name=l510 lab=net15}
C {devices/lab_pin.sym} 2549 1770 0 0 {name=l511 lab=net29}
C {devices/lab_pin.sym} 2549 1810 0 0 {name=l512 lab=_142_}
C {devices/lab_pin.sym} 2549 1850 0 0 {name=l513 lab=_144_}
C {devices/lab_pin.sym} 2709 1790 0 1 {name=l514 lab=_066_}
C {devices/lab_pin.sym} 3029 1730 0 0 {name=l515 lab=_133_}
C {devices/lab_pin.sym} 3029 1770 0 0 {name=l516 lab=_146_}
C {devices/lab_pin.sym} 3029 1810 0 0 {name=l517 lab=_147_}
C {devices/lab_pin.sym} 3029 1850 0 0 {name=l518 lab=_132_}
C {devices/lab_pin.sym} 3029 1890 0 0 {name=l519 lab=net16}
C {devices/lab_pin.sym} 3189 1810 0 1 {name=l520 lab=_067_}
C {devices/lab_pin.sym} 3509 1730 0 0 {name=l521 lab=_075_}
C {devices/lab_pin.sym} 3509 1770 0 0 {name=l522 lab=net32}
C {devices/lab_pin.sym} 3509 1810 0 0 {name=l523 lab=_130_}
C {devices/lab_pin.sym} 3509 1850 0 0 {name=l524 lab=_076_}
C {devices/lab_pin.sym} 3669 1790 0 1 {name=l525 lab=_131_}
C {devices/lab_pin.sym} 3989 1730 0 0 {name=l526 lab=_076_}
C {devices/lab_pin.sym} 3989 1770 0 0 {name=l527 lab=_130_}
C {devices/lab_pin.sym} 3989 1810 0 0 {name=l528 lab=_131_}
C {devices/lab_pin.sym} 3989 1850 0 0 {name=l529 lab=net1}
C {devices/lab_pin.sym} 4149 1790 0 1 {name=l530 lab=_132_}
C {devices/lab_pin.sym} 4469 1730 0 0 {name=l531 lab=_079_}
C {devices/lab_pin.sym} 4469 1770 0 0 {name=l532 lab=_080_}
C {devices/lab_pin.sym} 4469 1810 0 0 {name=l533 lab=_081_}
C {devices/lab_pin.sym} 4469 1850 0 0 {name=l534 lab=net35}
C {devices/lab_pin.sym} 4469 1890 0 0 {name=l535 lab=net33}
C {devices/lab_pin.sym} 4629 1810 0 1 {name=l536 lab=_082_}
C {devices/lab_pin.sym} 4949 1730 0 0 {name=l537 lab=_084_}
C {devices/lab_pin.sym} 4949 1770 0 0 {name=l538 lab=_085_}
C {devices/lab_pin.sym} 4949 1810 0 0 {name=l539 lab=_086_}
C {devices/lab_pin.sym} 4949 1850 0 0 {name=l540 lab=net35}
C {devices/lab_pin.sym} 4949 1890 0 0 {name=l541 lab=net33}
C {devices/lab_pin.sym} 5109 1810 0 1 {name=l542 lab=_087_}
C {devices/lab_pin.sym} 5429 1730 0 0 {name=l543 lab=_089_}
C {devices/lab_pin.sym} 5429 1770 0 0 {name=l544 lab=_090_}
C {devices/lab_pin.sym} 5429 1810 0 0 {name=l545 lab=_091_}
C {devices/lab_pin.sym} 5429 1850 0 0 {name=l546 lab=net34}
C {devices/lab_pin.sym} 5429 1890 0 0 {name=l547 lab=net33}
C {devices/lab_pin.sym} 5589 1810 0 1 {name=l548 lab=_092_}
C {devices/lab_pin.sym} 5909 1730 0 0 {name=l549 lab=_094_}
C {devices/lab_pin.sym} 5909 1770 0 0 {name=l550 lab=_095_}
C {devices/lab_pin.sym} 5909 1810 0 0 {name=l551 lab=_096_}
C {devices/lab_pin.sym} 5909 1850 0 0 {name=l552 lab=net34}
C {devices/lab_pin.sym} 5909 1890 0 0 {name=l553 lab=net33}
C {devices/lab_pin.sym} 6069 1810 0 1 {name=l554 lab=_097_}
C {devices/lab_pin.sym} 6389 1730 0 0 {name=l555 lab=_099_}
C {devices/lab_pin.sym} 6389 1770 0 0 {name=l556 lab=_100_}
C {devices/lab_pin.sym} 6389 1810 0 0 {name=l557 lab=_101_}
C {devices/lab_pin.sym} 6389 1850 0 0 {name=l558 lab=net34}
C {devices/lab_pin.sym} 6389 1890 0 0 {name=l559 lab=net33}
C {devices/lab_pin.sym} 6549 1810 0 1 {name=l560 lab=_102_}
C {devices/lab_pin.sym} 6869 1730 0 0 {name=l561 lab=_104_}
C {devices/lab_pin.sym} 6869 1770 0 0 {name=l562 lab=_105_}
C {devices/lab_pin.sym} 6869 1810 0 0 {name=l563 lab=_106_}
C {devices/lab_pin.sym} 6869 1850 0 0 {name=l564 lab=net35}
C {devices/lab_pin.sym} 6869 1890 0 0 {name=l565 lab=net33}
C {devices/lab_pin.sym} 7029 1810 0 1 {name=l566 lab=_107_}
C {devices/lab_pin.sym} 7349 1730 0 0 {name=l567 lab=_109_}
C {devices/lab_pin.sym} 7349 1770 0 0 {name=l568 lab=_110_}
C {devices/lab_pin.sym} 7349 1810 0 0 {name=l569 lab=_111_}
C {devices/lab_pin.sym} 7349 1850 0 0 {name=l570 lab=net36}
C {devices/lab_pin.sym} 7349 1890 0 0 {name=l571 lab=rptr_2_}
C {devices/lab_pin.sym} 7509 1810 0 1 {name=l572 lab=_112_}
C {devices/lab_pin.sym} 7829 1730 0 0 {name=l573 lab=_114_}
C {devices/lab_pin.sym} 7829 1770 0 0 {name=l574 lab=_115_}
C {devices/lab_pin.sym} 7829 1810 0 0 {name=l575 lab=_116_}
C {devices/lab_pin.sym} 7829 1850 0 0 {name=l576 lab=net36}
C {devices/lab_pin.sym} 7829 1890 0 0 {name=l577 lab=net33}
C {devices/lab_pin.sym} 7989 1810 0 1 {name=l578 lab=_117_}
C {devices/lab_pin.sym} 8309 1730 0 0 {name=l579 lab=_075_}
C {devices/lab_pin.sym} 8309 1770 0 0 {name=l580 lab=net18}
C {devices/lab_pin.sym} 8309 1810 0 0 {name=l581 lab=_130_}
C {devices/lab_pin.sym} 8309 1850 0 0 {name=l582 lab=_076_}
C {devices/lab_pin.sym} 8309 1890 0 0 {name=l583 lab=net14}
C {devices/lab_pin.sym} 8469 1810 0 1 {name=l584 lab=_134_}
C {devices/lab_pin.sym} 8789 1730 0 0 {name=l585 lab=wptr_1_}
C {devices/lab_pin.sym} 8789 1770 0 0 {name=l586 lab=_121_}
C {devices/lab_pin.sym} 8909 1750 0 1 {name=l587 lab=_124_}
C {devices/lab_pin.sym} 9269 1730 0 0 {name=l588 lab=net40}
C {devices/lab_pin.sym} 9269 1770 0 0 {name=l589 lab=_130_}
C {devices/lab_pin.sym} 9389 1750 0 1 {name=l590 lab=_151_}
C {devices/lab_pin.sym} 149 2030 0 0 {name=l591 lab=wptr_2_}
C {devices/lab_pin.sym} 149 2070 0 0 {name=l592 lab=_124_}
C {devices/lab_pin.sym} 269 2050 0 1 {name=l593 lab=_125_}
C {devices/lab_pin.sym} 629 2030 0 0 {name=l594 lab=_143_}
C {devices/lab_pin.sym} 629 2070 0 0 {name=l595 lab=_133_}
C {devices/lab_pin.sym} 749 2050 0 1 {name=l596 lab=_144_}
C {devices/lab_pin.sym} 1109 2030 0 0 {name=l597 lab=wptr_1_}
C {devices/lab_pin.sym} 1109 2070 0 0 {name=l598 lab=wptr_2_}
C {devices/lab_pin.sym} 1109 2110 0 0 {name=l599 lab=_119_}
C {devices/lab_pin.sym} 1229 2070 0 1 {name=l600 lab=_128_}
C {devices/lab_pin.sym} 1589 2030 0 0 {name=l601 lab=net13}
C {devices/lab_pin.sym} 1589 2070 0 0 {name=l602 lab=_134_}
C {devices/lab_pin.sym} 1589 2110 0 0 {name=l603 lab=_136_}
C {devices/lab_pin.sym} 1709 2070 0 1 {name=l604 lab=_137_}
C {devices/lab_pin.sym} 2069 2030 0 0 {name=l605 lab=net40}
C {devices/lab_pin.sym} 2069 2070 0 0 {name=l606 lab=net35}
C {devices/lab_pin.sym} 2069 2110 0 0 {name=l607 lab=_130_}
C {devices/lab_pin.sym} 2189 2070 0 1 {name=l608 lab=_153_}
C {devices/lab_pin.sym} 2549 2030 0 0 {name=l609 lab=wptr_1_}
C {devices/lab_pin.sym} 2549 2070 0 0 {name=l610 lab=wptr_2_}
C {devices/lab_pin.sym} 2549 2110 0 0 {name=l611 lab=_119_}
C {devices/lab_pin.sym} 2669 2070 0 1 {name=l612 lab=_126_}
C {devices/lab_pin.sym} 3029 2030 0 0 {name=l613 lab=net1}
C {devices/lab_pin.sym} 3029 2070 0 0 {name=l614 lab=_129_}
C {devices/lab_pin.sym} 3029 2110 0 0 {name=l615 lab=_150_}
C {devices/lab_pin.sym} 3149 2070 0 1 {name=l616 lab=_070_}
C {devices/lab_pin.sym} 3509 2030 0 0 {name=l617 lab=wptr_2_}
C {devices/lab_pin.sym} 3509 2070 0 0 {name=l618 lab=_119_}
C {devices/lab_pin.sym} 3509 2110 0 0 {name=l619 lab=wptr_1_}
C {devices/lab_pin.sym} 3629 2070 0 1 {name=l620 lab=_123_}
C {devices/lab_pin.sym} 3989 2040 0 0 {name=l621 lab=wptr_0_}
C {devices/lab_pin.sym} 4069 2040 0 1 {name=l622 lab=_074_}
C {devices/lab_pin.sym} 4469 2040 0 0 {name=l623 lab=net2}
C {devices/lab_pin.sym} 4549 2040 0 1 {name=l624 lab=_075_}
C {devices/lab_pin.sym} 4949 2040 0 0 {name=l625 lab=net3}
C {devices/lab_pin.sym} 5029 2040 0 1 {name=l626 lab=_076_}
C {devices/lab_pin.sym} 5429 2040 0 0 {name=l627 lab=net33}
C {devices/lab_pin.sym} 5509 2040 0 1 {name=l628 lab=_077_}
C {devices/lab_pin.sym} 5909 2030 0 0 {name=l629 lab=net57}
C {devices/lab_pin.sym} 5909 2070 0 0 {name=l630 lab=net7}
C {devices/lab_pin.sym} 5909 2110 1 0 {name=l631 lab=_123_}
C {devices/lab_pin.sym} 5989 2050 0 1 {name=l632 lab=_018_}
C {devices/lab_pin.sym} 6389 2030 0 0 {name=l633 lab=net63}
C {devices/lab_pin.sym} 6389 2070 0 0 {name=l634 lab=net8}
C {devices/lab_pin.sym} 6389 2110 1 0 {name=l635 lab=_123_}
C {devices/lab_pin.sym} 6469 2050 0 1 {name=l636 lab=_019_}
C {devices/lab_pin.sym} 6869 2030 0 0 {name=l637 lab=net75}
C {devices/lab_pin.sym} 6869 2070 0 0 {name=l638 lab=net9}
C {devices/lab_pin.sym} 6869 2110 1 0 {name=l639 lab=_123_}
C {devices/lab_pin.sym} 6949 2050 0 1 {name=l640 lab=_020_}
C {devices/lab_pin.sym} 7349 2030 0 0 {name=l641 lab=net66}
C {devices/lab_pin.sym} 7349 2070 0 0 {name=l642 lab=net10}
C {devices/lab_pin.sym} 7349 2110 1 0 {name=l643 lab=_123_}
C {devices/lab_pin.sym} 7429 2050 0 1 {name=l644 lab=_021_}
C {devices/lab_pin.sym} 7829 2030 0 0 {name=l645 lab=net91}
C {devices/lab_pin.sym} 7829 2070 0 0 {name=l646 lab=net11}
C {devices/lab_pin.sym} 7829 2110 1 0 {name=l647 lab=_123_}
C {devices/lab_pin.sym} 7909 2050 0 1 {name=l648 lab=_022_}
C {devices/lab_pin.sym} 8309 2030 0 0 {name=l649 lab=net73}
C {devices/lab_pin.sym} 8309 2070 0 0 {name=l650 lab=net12}
C {devices/lab_pin.sym} 8309 2110 1 0 {name=l651 lab=_123_}
C {devices/lab_pin.sym} 8389 2050 0 1 {name=l652 lab=_023_}
C {devices/lab_pin.sym} 8789 2030 0 0 {name=l653 lab=net44}
C {devices/lab_pin.sym} 8789 2070 0 0 {name=l654 lab=net5}
C {devices/lab_pin.sym} 8789 2110 1 0 {name=l655 lab=_125_}
C {devices/lab_pin.sym} 8869 2050 0 1 {name=l656 lab=_024_}
C {devices/lab_pin.sym} 9269 2030 0 0 {name=l657 lab=net56}
C {devices/lab_pin.sym} 9269 2070 0 0 {name=l658 lab=net6}
C {devices/lab_pin.sym} 9269 2110 1 0 {name=l659 lab=_125_}
C {devices/lab_pin.sym} 9349 2050 0 1 {name=l660 lab=_025_}
C {devices/lab_pin.sym} 149 2330 0 0 {name=l661 lab=net79}
C {devices/lab_pin.sym} 149 2370 0 0 {name=l662 lab=net7}
C {devices/lab_pin.sym} 149 2410 1 0 {name=l663 lab=_125_}
C {devices/lab_pin.sym} 229 2350 0 1 {name=l664 lab=_026_}
C {devices/lab_pin.sym} 629 2330 0 0 {name=l665 lab=net95}
C {devices/lab_pin.sym} 629 2370 0 0 {name=l666 lab=net8}
C {devices/lab_pin.sym} 629 2410 1 0 {name=l667 lab=_125_}
C {devices/lab_pin.sym} 709 2350 0 1 {name=l668 lab=_027_}
C {devices/lab_pin.sym} 1109 2330 0 0 {name=l669 lab=net84}
C {devices/lab_pin.sym} 1109 2370 0 0 {name=l670 lab=net9}
C {devices/lab_pin.sym} 1109 2410 1 0 {name=l671 lab=_125_}
C {devices/lab_pin.sym} 1189 2350 0 1 {name=l672 lab=_028_}
C {devices/lab_pin.sym} 1589 2330 0 0 {name=l673 lab=net50}
C {devices/lab_pin.sym} 1589 2370 0 0 {name=l674 lab=net10}
C {devices/lab_pin.sym} 1589 2410 1 0 {name=l675 lab=_125_}
C {devices/lab_pin.sym} 1669 2350 0 1 {name=l676 lab=_029_}
C {devices/lab_pin.sym} 2069 2330 0 0 {name=l677 lab=net85}
C {devices/lab_pin.sym} 2069 2370 0 0 {name=l678 lab=net11}
C {devices/lab_pin.sym} 2069 2410 1 0 {name=l679 lab=_125_}
C {devices/lab_pin.sym} 2149 2350 0 1 {name=l680 lab=_030_}
C {devices/lab_pin.sym} 2549 2330 0 0 {name=l681 lab=net77}
C {devices/lab_pin.sym} 2549 2370 0 0 {name=l682 lab=net12}
C {devices/lab_pin.sym} 2549 2410 1 0 {name=l683 lab=_125_}
C {devices/lab_pin.sym} 2629 2350 0 1 {name=l684 lab=_031_}
C {devices/lab_pin.sym} 3029 2330 0 0 {name=l685 lab=net43}
C {devices/lab_pin.sym} 3029 2370 0 0 {name=l686 lab=net5}
C {devices/lab_pin.sym} 3029 2410 1 0 {name=l687 lab=_126_}
C {devices/lab_pin.sym} 3109 2350 0 1 {name=l688 lab=_032_}
C {devices/lab_pin.sym} 3509 2330 0 0 {name=l689 lab=net53}
C {devices/lab_pin.sym} 3509 2370 0 0 {name=l690 lab=net6}
C {devices/lab_pin.sym} 3509 2410 1 0 {name=l691 lab=_126_}
C {devices/lab_pin.sym} 3589 2350 0 1 {name=l692 lab=_033_}
C {devices/lab_pin.sym} 3989 2330 0 0 {name=l693 lab=net47}
C {devices/lab_pin.sym} 3989 2370 0 0 {name=l694 lab=net7}
C {devices/lab_pin.sym} 3989 2410 1 0 {name=l695 lab=_126_}
C {devices/lab_pin.sym} 4069 2350 0 1 {name=l696 lab=_034_}
C {devices/lab_pin.sym} 4469 2330 0 0 {name=l697 lab=net48}
C {devices/lab_pin.sym} 4469 2370 0 0 {name=l698 lab=net8}
C {devices/lab_pin.sym} 4469 2410 1 0 {name=l699 lab=_126_}
C {devices/lab_pin.sym} 4549 2350 0 1 {name=l700 lab=_035_}
C {devices/lab_pin.sym} 4949 2330 0 0 {name=l701 lab=net45}
C {devices/lab_pin.sym} 4949 2370 0 0 {name=l702 lab=net9}
C {devices/lab_pin.sym} 4949 2410 1 0 {name=l703 lab=_126_}
C {devices/lab_pin.sym} 5029 2350 0 1 {name=l704 lab=_036_}
C {devices/lab_pin.sym} 5429 2330 0 0 {name=l705 lab=net60}
C {devices/lab_pin.sym} 5429 2370 0 0 {name=l706 lab=net10}
C {devices/lab_pin.sym} 5429 2410 1 0 {name=l707 lab=_126_}
C {devices/lab_pin.sym} 5509 2350 0 1 {name=l708 lab=_037_}
C {devices/lab_pin.sym} 5909 2330 0 0 {name=l709 lab=net54}
C {devices/lab_pin.sym} 5909 2370 0 0 {name=l710 lab=net11}
C {devices/lab_pin.sym} 5909 2410 1 0 {name=l711 lab=_126_}
C {devices/lab_pin.sym} 5989 2350 0 1 {name=l712 lab=_038_}
C {devices/lab_pin.sym} 6389 2330 0 0 {name=l713 lab=net52}
C {devices/lab_pin.sym} 6389 2370 0 0 {name=l714 lab=net12}
C {devices/lab_pin.sym} 6389 2410 1 0 {name=l715 lab=_126_}
C {devices/lab_pin.sym} 6469 2350 0 1 {name=l716 lab=_039_}
C {devices/lab_pin.sym} 6869 2330 0 0 {name=l717 lab=net5}
C {devices/lab_pin.sym} 6869 2370 0 0 {name=l718 lab=net101}
C {devices/lab_pin.sym} 6869 2410 1 0 {name=l719 lab=_127_}
C {devices/lab_pin.sym} 6949 2350 0 1 {name=l720 lab=_040_}
C {devices/lab_pin.sym} 7349 2330 0 0 {name=l721 lab=net6}
C {devices/lab_pin.sym} 7349 2370 0 0 {name=l722 lab=net69}
C {devices/lab_pin.sym} 7349 2410 1 0 {name=l723 lab=_127_}
C {devices/lab_pin.sym} 7429 2350 0 1 {name=l724 lab=_041_}
C {devices/lab_pin.sym} 7829 2330 0 0 {name=l725 lab=net7}
C {devices/lab_pin.sym} 7829 2370 0 0 {name=l726 lab=net102}
C {devices/lab_pin.sym} 7829 2410 1 0 {name=l727 lab=_127_}
C {devices/lab_pin.sym} 7909 2350 0 1 {name=l728 lab=_042_}
C {devices/lab_pin.sym} 8309 2330 0 0 {name=l729 lab=net8}
C {devices/lab_pin.sym} 8309 2370 0 0 {name=l730 lab=net97}
C {devices/lab_pin.sym} 8309 2410 1 0 {name=l731 lab=_127_}
C {devices/lab_pin.sym} 8389 2350 0 1 {name=l732 lab=_043_}
C {devices/lab_pin.sym} 8789 2330 0 0 {name=l733 lab=net9}
C {devices/lab_pin.sym} 8789 2370 0 0 {name=l734 lab=net68}
C {devices/lab_pin.sym} 8789 2410 1 0 {name=l735 lab=_127_}
C {devices/lab_pin.sym} 8869 2350 0 1 {name=l736 lab=_044_}
C {devices/lab_pin.sym} 9269 2330 0 0 {name=l737 lab=net10}
C {devices/lab_pin.sym} 9269 2370 0 0 {name=l738 lab=net71}
C {devices/lab_pin.sym} 9269 2410 1 0 {name=l739 lab=_127_}
C {devices/lab_pin.sym} 9349 2350 0 1 {name=l740 lab=_045_}
C {devices/lab_pin.sym} 149 2630 0 0 {name=l741 lab=net11}
C {devices/lab_pin.sym} 149 2670 0 0 {name=l742 lab=net88}
C {devices/lab_pin.sym} 149 2710 1 0 {name=l743 lab=_127_}
C {devices/lab_pin.sym} 229 2650 0 1 {name=l744 lab=_046_}
C {devices/lab_pin.sym} 629 2630 0 0 {name=l745 lab=net12}
C {devices/lab_pin.sym} 629 2670 0 0 {name=l746 lab=net100}
C {devices/lab_pin.sym} 629 2710 1 0 {name=l747 lab=_127_}
C {devices/lab_pin.sym} 709 2650 0 1 {name=l748 lab=_047_}
C {devices/lab_pin.sym} 1109 2630 0 0 {name=l749 lab=net42}
C {devices/lab_pin.sym} 1109 2670 0 0 {name=l750 lab=net5}
C {devices/lab_pin.sym} 1109 2710 1 0 {name=l751 lab=_128_}
C {devices/lab_pin.sym} 1189 2650 0 1 {name=l752 lab=_048_}
C {devices/lab_pin.sym} 1589 2630 0 0 {name=l753 lab=net46}
C {devices/lab_pin.sym} 1589 2670 0 0 {name=l754 lab=net6}
C {devices/lab_pin.sym} 1589 2710 1 0 {name=l755 lab=_128_}
C {devices/lab_pin.sym} 1669 2650 0 1 {name=l756 lab=_049_}
C {devices/lab_pin.sym} 2069 2630 0 0 {name=l757 lab=net86}
C {devices/lab_pin.sym} 2069 2670 0 0 {name=l758 lab=net7}
C {devices/lab_pin.sym} 2069 2710 1 0 {name=l759 lab=_128_}
C {devices/lab_pin.sym} 2149 2650 0 1 {name=l760 lab=_050_}
C {devices/lab_pin.sym} 2549 2630 0 0 {name=l761 lab=net72}
C {devices/lab_pin.sym} 2549 2670 0 0 {name=l762 lab=net8}
C {devices/lab_pin.sym} 2549 2710 1 0 {name=l763 lab=_128_}
C {devices/lab_pin.sym} 2629 2650 0 1 {name=l764 lab=_051_}
C {devices/lab_pin.sym} 3029 2630 0 0 {name=l765 lab=net59}
C {devices/lab_pin.sym} 3029 2670 0 0 {name=l766 lab=net9}
C {devices/lab_pin.sym} 3029 2710 1 0 {name=l767 lab=_128_}
C {devices/lab_pin.sym} 3109 2650 0 1 {name=l768 lab=_052_}
C {devices/lab_pin.sym} 3509 2630 0 0 {name=l769 lab=net92}
C {devices/lab_pin.sym} 3509 2670 0 0 {name=l770 lab=net10}
C {devices/lab_pin.sym} 3509 2710 1 0 {name=l771 lab=_128_}
C {devices/lab_pin.sym} 3589 2650 0 1 {name=l772 lab=_053_}
C {devices/lab_pin.sym} 3989 2630 0 0 {name=l773 lab=net55}
C {devices/lab_pin.sym} 3989 2670 0 0 {name=l774 lab=net11}
C {devices/lab_pin.sym} 3989 2710 1 0 {name=l775 lab=_128_}
C {devices/lab_pin.sym} 4069 2650 0 1 {name=l776 lab=_054_}
C {devices/lab_pin.sym} 4469 2630 0 0 {name=l777 lab=net49}
C {devices/lab_pin.sym} 4469 2670 0 0 {name=l778 lab=net12}
C {devices/lab_pin.sym} 4469 2710 1 0 {name=l779 lab=_128_}
C {devices/lab_pin.sym} 4549 2650 0 1 {name=l780 lab=_055_}
C {devices/lab_pin.sym} 4949 2630 0 0 {name=l781 lab=net5}
C {devices/lab_pin.sym} 4949 2670 0 0 {name=l782 lab=net83}
C {devices/lab_pin.sym} 4949 2710 1 0 {name=l783 lab=_129_}
C {devices/lab_pin.sym} 5029 2650 0 1 {name=l784 lab=_056_}
C {devices/lab_pin.sym} 5429 2630 0 0 {name=l785 lab=net6}
C {devices/lab_pin.sym} 5429 2670 0 0 {name=l786 lab=net99}
C {devices/lab_pin.sym} 5429 2710 1 0 {name=l787 lab=_129_}
C {devices/lab_pin.sym} 5509 2650 0 1 {name=l788 lab=_057_}
C {devices/lab_pin.sym} 5909 2630 0 0 {name=l789 lab=net7}
C {devices/lab_pin.sym} 5909 2670 0 0 {name=l790 lab=net96}
C {devices/lab_pin.sym} 5909 2710 1 0 {name=l791 lab=_129_}
C {devices/lab_pin.sym} 5989 2650 0 1 {name=l792 lab=_058_}
C {devices/lab_pin.sym} 6389 2630 0 0 {name=l793 lab=net8}
C {devices/lab_pin.sym} 6389 2670 0 0 {name=l794 lab=net89}
C {devices/lab_pin.sym} 6389 2710 1 0 {name=l795 lab=_129_}
C {devices/lab_pin.sym} 6469 2650 0 1 {name=l796 lab=_059_}
C {devices/lab_pin.sym} 6869 2630 0 0 {name=l797 lab=net9}
C {devices/lab_pin.sym} 6869 2670 0 0 {name=l798 lab=net98}
C {devices/lab_pin.sym} 6869 2710 1 0 {name=l799 lab=_129_}
C {devices/lab_pin.sym} 6949 2650 0 1 {name=l800 lab=_060_}
C {devices/lab_pin.sym} 7349 2630 0 0 {name=l801 lab=net10}
C {devices/lab_pin.sym} 7349 2670 0 0 {name=l802 lab=net74}
C {devices/lab_pin.sym} 7349 2710 1 0 {name=l803 lab=_129_}
C {devices/lab_pin.sym} 7429 2650 0 1 {name=l804 lab=_061_}
C {devices/lab_pin.sym} 7829 2630 0 0 {name=l805 lab=net11}
C {devices/lab_pin.sym} 7829 2670 0 0 {name=l806 lab=net78}
C {devices/lab_pin.sym} 7829 2710 1 0 {name=l807 lab=_129_}
C {devices/lab_pin.sym} 7909 2650 0 1 {name=l808 lab=_062_}
C {devices/lab_pin.sym} 8309 2630 0 0 {name=l809 lab=net12}
C {devices/lab_pin.sym} 8309 2670 0 0 {name=l810 lab=net87}
C {devices/lab_pin.sym} 8309 2710 1 0 {name=l811 lab=_129_}
C {devices/lab_pin.sym} 8389 2650 0 1 {name=l812 lab=_063_}
C {devices/lab_pin.sym} 8789 2630 0 0 {name=l813 lab=_133_}
C {devices/lab_pin.sym} 8789 2670 0 0 {name=l814 lab=net29}
C {devices/lab_pin.sym} 8789 2710 1 0 {name=l815 lab=net13}
C {devices/lab_pin.sym} 8869 2650 0 1 {name=l816 lab=_064_}
C {devices/lab_pin.sym} 9269 2630 0 0 {name=l817 lab=mem_2__0_}
C {devices/lab_pin.sym} 9269 2670 0 0 {name=l818 lab=mem_3__0_}
C {devices/lab_pin.sym} 9269 2710 1 0 {name=l819 lab=net39}
C {devices/lab_pin.sym} 9349 2650 0 1 {name=l820 lab=_081_}
C {devices/lab_pin.sym} 149 2930 0 0 {name=l821 lab=mem_2__1_}
C {devices/lab_pin.sym} 149 2970 0 0 {name=l822 lab=mem_3__1_}
C {devices/lab_pin.sym} 149 3010 1 0 {name=l823 lab=net39}
C {devices/lab_pin.sym} 229 2950 0 1 {name=l824 lab=_086_}
C {devices/lab_pin.sym} 629 2930 0 0 {name=l825 lab=mem_2__2_}
C {devices/lab_pin.sym} 629 2970 0 0 {name=l826 lab=mem_3__2_}
C {devices/lab_pin.sym} 629 3010 1 0 {name=l827 lab=net37}
C {devices/lab_pin.sym} 709 2950 0 1 {name=l828 lab=_091_}
C {devices/lab_pin.sym} 1109 2930 0 0 {name=l829 lab=mem_2__3_}
C {devices/lab_pin.sym} 1109 2970 0 0 {name=l830 lab=mem_3__3_}
C {devices/lab_pin.sym} 1109 3010 1 0 {name=l831 lab=net37}
C {devices/lab_pin.sym} 1189 2950 0 1 {name=l832 lab=_096_}
C {devices/lab_pin.sym} 1589 2930 0 0 {name=l833 lab=mem_2__4_}
C {devices/lab_pin.sym} 1589 2970 0 0 {name=l834 lab=mem_3__4_}
C {devices/lab_pin.sym} 1589 3010 1 0 {name=l835 lab=net38}
C {devices/lab_pin.sym} 1669 2950 0 1 {name=l836 lab=_101_}
C {devices/lab_pin.sym} 2069 2930 0 0 {name=l837 lab=mem_2__5_}
C {devices/lab_pin.sym} 2069 2970 0 0 {name=l838 lab=mem_3__5_}
C {devices/lab_pin.sym} 2069 3010 1 0 {name=l839 lab=net40}
C {devices/lab_pin.sym} 2149 2950 0 1 {name=l840 lab=_106_}
C {devices/lab_pin.sym} 2549 2930 0 0 {name=l841 lab=mem_2__6_}
C {devices/lab_pin.sym} 2549 2970 0 0 {name=l842 lab=mem_3__6_}
C {devices/lab_pin.sym} 2549 3010 1 0 {name=l843 lab=net40}
C {devices/lab_pin.sym} 2629 2950 0 1 {name=l844 lab=_111_}
C {devices/lab_pin.sym} 3029 2930 0 0 {name=l845 lab=mem_2__7_}
C {devices/lab_pin.sym} 3029 2970 0 0 {name=l846 lab=mem_3__7_}
C {devices/lab_pin.sym} 3029 3010 1 0 {name=l847 lab=net38}
C {devices/lab_pin.sym} 3109 2950 0 1 {name=l848 lab=_116_}
C {devices/lab_pin.sym} 3509 2930 0 0 {name=l849 lab=net64}
C {devices/lab_pin.sym} 3509 2970 0 0 {name=l850 lab=net5}
C {devices/lab_pin.sym} 3509 3010 1 0 {name=l851 lab=net27}
C {devices/lab_pin.sym} 3589 2950 0 1 {name=l852 lab=_000_}
C {devices/lab_pin.sym} 3989 2930 0 0 {name=l853 lab=net76}
C {devices/lab_pin.sym} 3989 2970 0 0 {name=l854 lab=net6}
C {devices/lab_pin.sym} 3989 3010 1 0 {name=l855 lab=net27}
C {devices/lab_pin.sym} 4069 2950 0 1 {name=l856 lab=_001_}
C {devices/lab_pin.sym} 4469 2930 0 0 {name=l857 lab=net81}
C {devices/lab_pin.sym} 4469 2970 0 0 {name=l858 lab=net7}
C {devices/lab_pin.sym} 4469 3010 1 0 {name=l859 lab=net28}
C {devices/lab_pin.sym} 4549 2950 0 1 {name=l860 lab=_002_}
C {devices/lab_pin.sym} 4949 2930 0 0 {name=l861 lab=net90}
C {devices/lab_pin.sym} 4949 2970 0 0 {name=l862 lab=net8}
C {devices/lab_pin.sym} 4949 3010 1 0 {name=l863 lab=net28}
C {devices/lab_pin.sym} 5029 2950 0 1 {name=l864 lab=_003_}
C {devices/lab_pin.sym} 5429 2930 0 0 {name=l865 lab=net82}
C {devices/lab_pin.sym} 5429 2970 0 0 {name=l866 lab=net9}
C {devices/lab_pin.sym} 5429 3010 1 0 {name=l867 lab=net28}
C {devices/lab_pin.sym} 5509 2950 0 1 {name=l868 lab=_004_}
C {devices/lab_pin.sym} 5909 2930 0 0 {name=l869 lab=net80}
C {devices/lab_pin.sym} 5909 2970 0 0 {name=l870 lab=net10}
C {devices/lab_pin.sym} 5909 3010 1 0 {name=l871 lab=net27}
C {devices/lab_pin.sym} 5989 2950 0 1 {name=l872 lab=_005_}
C {devices/lab_pin.sym} 6389 2930 0 0 {name=l873 lab=net65}
C {devices/lab_pin.sym} 6389 2970 0 0 {name=l874 lab=net11}
C {devices/lab_pin.sym} 6389 3010 1 0 {name=l875 lab=_120_}
C {devices/lab_pin.sym} 6469 2950 0 1 {name=l876 lab=_006_}
C {devices/lab_pin.sym} 6869 2930 0 0 {name=l877 lab=net103}
C {devices/lab_pin.sym} 6869 2970 0 0 {name=l878 lab=net12}
C {devices/lab_pin.sym} 6869 3010 1 0 {name=l879 lab=_120_}
C {devices/lab_pin.sym} 6949 2950 0 1 {name=l880 lab=_007_}
C {devices/lab_pin.sym} 7349 2930 0 0 {name=l881 lab=net5}
C {devices/lab_pin.sym} 7349 2970 0 0 {name=l882 lab=net62}
C {devices/lab_pin.sym} 7349 3010 1 0 {name=l883 lab=_122_}
C {devices/lab_pin.sym} 7429 2950 0 1 {name=l884 lab=_008_}
C {devices/lab_pin.sym} 7829 2930 0 0 {name=l885 lab=net6}
C {devices/lab_pin.sym} 7829 2970 0 0 {name=l886 lab=net51}
C {devices/lab_pin.sym} 7829 3010 1 0 {name=l887 lab=_122_}
C {devices/lab_pin.sym} 7909 2950 0 1 {name=l888 lab=_009_}
C {devices/lab_pin.sym} 8309 2930 0 0 {name=l889 lab=net7}
C {devices/lab_pin.sym} 8309 2970 0 0 {name=l890 lab=net93}
C {devices/lab_pin.sym} 8309 3010 1 0 {name=l891 lab=_122_}
C {devices/lab_pin.sym} 8389 2950 0 1 {name=l892 lab=_010_}
C {devices/lab_pin.sym} 8789 2930 0 0 {name=l893 lab=net8}
C {devices/lab_pin.sym} 8789 2970 0 0 {name=l894 lab=net94}
C {devices/lab_pin.sym} 8789 3010 1 0 {name=l895 lab=_122_}
C {devices/lab_pin.sym} 8869 2950 0 1 {name=l896 lab=_011_}
C {devices/lab_pin.sym} 9269 2930 0 0 {name=l897 lab=net9}
C {devices/lab_pin.sym} 9269 2970 0 0 {name=l898 lab=net70}
C {devices/lab_pin.sym} 9269 3010 1 0 {name=l899 lab=_122_}
C {devices/lab_pin.sym} 9349 2950 0 1 {name=l900 lab=_012_}
C {devices/lab_pin.sym} 149 3230 0 0 {name=l901 lab=net10}
C {devices/lab_pin.sym} 149 3270 0 0 {name=l902 lab=net61}
C {devices/lab_pin.sym} 149 3310 1 0 {name=l903 lab=_122_}
C {devices/lab_pin.sym} 229 3250 0 1 {name=l904 lab=_013_}
C {devices/lab_pin.sym} 629 3230 0 0 {name=l905 lab=net11}
C {devices/lab_pin.sym} 629 3270 0 0 {name=l906 lab=net104}
C {devices/lab_pin.sym} 629 3310 1 0 {name=l907 lab=_122_}
C {devices/lab_pin.sym} 709 3250 0 1 {name=l908 lab=_014_}
C {devices/lab_pin.sym} 1109 3230 0 0 {name=l909 lab=net12}
C {devices/lab_pin.sym} 1109 3270 0 0 {name=l910 lab=net58}
C {devices/lab_pin.sym} 1109 3310 1 0 {name=l911 lab=_122_}
C {devices/lab_pin.sym} 1189 3250 0 1 {name=l912 lab=_015_}
C {devices/lab_pin.sym} 1589 3230 0 0 {name=l913 lab=net67}
C {devices/lab_pin.sym} 1589 3270 0 0 {name=l914 lab=net5}
C {devices/lab_pin.sym} 1589 3310 1 0 {name=l915 lab=_123_}
C {devices/lab_pin.sym} 1669 3250 0 1 {name=l916 lab=_016_}
C {devices/lab_pin.sym} 2069 3230 0 0 {name=l917 lab=net41}
C {devices/lab_pin.sym} 2069 3270 0 0 {name=l918 lab=net6}
C {devices/lab_pin.sym} 2069 3310 1 0 {name=l919 lab=_123_}
C {devices/lab_pin.sym} 2149 3250 0 1 {name=l920 lab=_017_}
C {devices/lab_pin.sym} 2549 3230 3 0 {name=l921 lab=mem_4__0_}
C {devices/lab_pin.sym} 2549 3270 0 0 {name=l922 lab=mem_5__0_}
C {devices/lab_pin.sym} 2549 3310 0 0 {name=l923 lab=mem_6__0_}
C {devices/lab_pin.sym} 2549 3350 1 0 {name=l924 lab=mem_7__0_}
C {devices/lab_pin.sym} 2549 3390 1 0 {name=l925 lab=net39}
C {devices/lab_pin.sym} 2549 3420 1 0 {name=l926 lab=net35}
C {devices/lab_pin.sym} 2629 3290 0 1 {name=l927 lab=_078_}
C {devices/lab_pin.sym} 3029 3230 3 0 {name=l928 lab=mem_4__1_}
C {devices/lab_pin.sym} 3029 3270 0 0 {name=l929 lab=mem_5__1_}
C {devices/lab_pin.sym} 3029 3310 0 0 {name=l930 lab=mem_6__1_}
C {devices/lab_pin.sym} 3029 3350 1 0 {name=l931 lab=mem_7__1_}
C {devices/lab_pin.sym} 3029 3390 1 0 {name=l932 lab=net39}
C {devices/lab_pin.sym} 3029 3420 1 0 {name=l933 lab=net35}
C {devices/lab_pin.sym} 3109 3290 0 1 {name=l934 lab=_083_}
C {devices/lab_pin.sym} 3509 3230 3 0 {name=l935 lab=mem_4__2_}
C {devices/lab_pin.sym} 3509 3270 0 0 {name=l936 lab=mem_5__2_}
C {devices/lab_pin.sym} 3509 3310 0 0 {name=l937 lab=mem_6__2_}
C {devices/lab_pin.sym} 3509 3350 1 0 {name=l938 lab=mem_7__2_}
C {devices/lab_pin.sym} 3509 3390 1 0 {name=l939 lab=net37}
C {devices/lab_pin.sym} 3509 3420 1 0 {name=l940 lab=net34}
C {devices/lab_pin.sym} 3589 3290 0 1 {name=l941 lab=_088_}
C {devices/lab_pin.sym} 3989 3230 3 0 {name=l942 lab=mem_4__3_}
C {devices/lab_pin.sym} 3989 3270 0 0 {name=l943 lab=mem_5__3_}
C {devices/lab_pin.sym} 3989 3310 0 0 {name=l944 lab=mem_6__3_}
C {devices/lab_pin.sym} 3989 3350 1 0 {name=l945 lab=mem_7__3_}
C {devices/lab_pin.sym} 3989 3390 1 0 {name=l946 lab=net37}
C {devices/lab_pin.sym} 3989 3420 1 0 {name=l947 lab=net34}
C {devices/lab_pin.sym} 4069 3290 0 1 {name=l948 lab=_093_}
C {devices/lab_pin.sym} 4469 3230 3 0 {name=l949 lab=mem_4__4_}
C {devices/lab_pin.sym} 4469 3270 0 0 {name=l950 lab=mem_5__4_}
C {devices/lab_pin.sym} 4469 3310 0 0 {name=l951 lab=mem_6__4_}
C {devices/lab_pin.sym} 4469 3350 1 0 {name=l952 lab=mem_7__4_}
C {devices/lab_pin.sym} 4469 3390 1 0 {name=l953 lab=net37}
C {devices/lab_pin.sym} 4469 3420 1 0 {name=l954 lab=net34}
C {devices/lab_pin.sym} 4549 3290 0 1 {name=l955 lab=_098_}
C {devices/lab_pin.sym} 4949 3230 3 0 {name=l956 lab=mem_4__5_}
C {devices/lab_pin.sym} 4949 3270 0 0 {name=l957 lab=mem_5__5_}
C {devices/lab_pin.sym} 4949 3310 0 0 {name=l958 lab=mem_6__5_}
C {devices/lab_pin.sym} 4949 3350 1 0 {name=l959 lab=mem_7__5_}
C {devices/lab_pin.sym} 4949 3390 1 0 {name=l960 lab=net39}
C {devices/lab_pin.sym} 4949 3420 1 0 {name=l961 lab=net35}
C {devices/lab_pin.sym} 5029 3290 0 1 {name=l962 lab=_103_}
C {devices/lab_pin.sym} 5429 3230 3 0 {name=l963 lab=mem_4__6_}
C {devices/lab_pin.sym} 5429 3270 0 0 {name=l964 lab=mem_5__6_}
C {devices/lab_pin.sym} 5429 3310 0 0 {name=l965 lab=mem_6__6_}
C {devices/lab_pin.sym} 5429 3350 1 0 {name=l966 lab=mem_7__6_}
C {devices/lab_pin.sym} 5429 3390 1 0 {name=l967 lab=net40}
C {devices/lab_pin.sym} 5429 3420 1 0 {name=l968 lab=net36}
C {devices/lab_pin.sym} 5509 3290 0 1 {name=l969 lab=_108_}
C {devices/lab_pin.sym} 5909 3230 3 0 {name=l970 lab=mem_4__7_}
C {devices/lab_pin.sym} 5909 3270 0 0 {name=l971 lab=mem_5__7_}
C {devices/lab_pin.sym} 5909 3310 0 0 {name=l972 lab=mem_6__7_}
C {devices/lab_pin.sym} 5909 3350 1 0 {name=l973 lab=mem_7__7_}
C {devices/lab_pin.sym} 5909 3390 1 0 {name=l974 lab=net38}
C {devices/lab_pin.sym} 5909 3420 1 0 {name=l975 lab=net34}
C {devices/lab_pin.sym} 5989 3290 0 1 {name=l976 lab=_113_}
C {devices/lab_pin.sym} 6389 3230 0 0 {name=l977 lab=wptr_2_}
C {devices/lab_pin.sym} 6389 3270 0 0 {name=l978 lab=_124_}
C {devices/lab_pin.sym} 6509 3250 0 1 {name=l979 lab=_129_}
C {devices/lab_pin.sym} 6869 3230 0 0 {name=l980 lab=mem_1__0_}
C {devices/lab_pin.sym} 6869 3270 0 0 {name=l981 lab=net39}
C {devices/lab_pin.sym} 6989 3250 0 1 {name=l982 lab=_079_}
C {devices/lab_pin.sym} 7349 3230 0 0 {name=l983 lab=mem_1__1_}
C {devices/lab_pin.sym} 7349 3270 0 0 {name=l984 lab=net39}
C {devices/lab_pin.sym} 7469 3250 0 1 {name=l985 lab=_084_}
C {devices/lab_pin.sym} 7829 3230 0 0 {name=l986 lab=mem_1__2_}
C {devices/lab_pin.sym} 7829 3270 0 0 {name=l987 lab=net37}
C {devices/lab_pin.sym} 7949 3250 0 1 {name=l988 lab=_089_}
C {devices/lab_pin.sym} 8309 3230 0 0 {name=l989 lab=mem_1__3_}
C {devices/lab_pin.sym} 8309 3270 0 0 {name=l990 lab=net37}
C {devices/lab_pin.sym} 8429 3250 0 1 {name=l991 lab=_094_}
C {devices/lab_pin.sym} 8789 3230 0 0 {name=l992 lab=mem_1__4_}
C {devices/lab_pin.sym} 8789 3270 0 0 {name=l993 lab=net37}
C {devices/lab_pin.sym} 8909 3250 0 1 {name=l994 lab=_099_}
C {devices/lab_pin.sym} 9269 3230 0 0 {name=l995 lab=mem_1__5_}
C {devices/lab_pin.sym} 9269 3270 0 0 {name=l996 lab=net39}
C {devices/lab_pin.sym} 9389 3250 0 1 {name=l997 lab=_104_}
C {devices/lab_pin.sym} 149 3530 0 0 {name=l998 lab=mem_1__6_}
C {devices/lab_pin.sym} 149 3570 0 0 {name=l999 lab=net40}
C {devices/lab_pin.sym} 269 3550 0 1 {name=l1000 lab=_109_}
C {devices/lab_pin.sym} 629 3530 0 0 {name=l1001 lab=mem_1__7_}
C {devices/lab_pin.sym} 629 3570 0 0 {name=l1002 lab=net38}
C {devices/lab_pin.sym} 749 3550 0 1 {name=l1003 lab=_114_}
C {devices/lab_pin.sym} 1109 3530 0 0 {name=l1004 lab=net1}
C {devices/lab_pin.sym} 1109 3570 0 0 {name=l1005 lab=net29}
C {devices/lab_pin.sym} 1229 3550 0 1 {name=l1006 lab=_133_}
C {devices/lab_pin.sym} 1589 3530 0 0 {name=l1007 lab=_137_}
C {devices/lab_pin.sym} 1589 3570 0 0 {name=l1008 lab=_138_}
C {devices/lab_pin.sym} 1709 3550 0 1 {name=l1009 lab=_139_}
C {devices/lab_pin.sym} 2069 3530 0 0 {name=l1010 lab=_121_}
C {devices/lab_pin.sym} 2069 3570 0 0 {name=l1011 lab=_148_}
C {devices/lab_pin.sym} 2189 3550 0 1 {name=l1012 lab=_068_}
C {devices/lab_pin.sym} 2549 3530 0 0 {name=l1013 lab=net1}
C {devices/lab_pin.sym} 2549 3570 0 0 {name=l1014 lab=_124_}
C {devices/lab_pin.sym} 2669 3550 0 1 {name=l1015 lab=_149_}
C {devices/lab_pin.sym} 3029 3530 0 0 {name=l1016 lab=net1}
C {devices/lab_pin.sym} 3029 3570 0 0 {name=l1017 lab=_151_}
C {devices/lab_pin.sym} 3149 3550 0 1 {name=l1018 lab=_152_}
C {devices/lab_pin.sym} 3509 3530 0 0 {name=l1019 lab=net1}
C {devices/lab_pin.sym} 3509 3570 0 0 {name=l1020 lab=_153_}
C {devices/lab_pin.sym} 3629 3550 0 1 {name=l1021 lab=_154_}
C {devices/lab_pin.sym} 3989 3530 0 0 {name=l1022 lab=wptr_0_}
C {devices/lab_pin.sym} 3989 3570 0 0 {name=l1023 lab=_118_}
C {devices/lab_pin.sym} 4109 3550 0 1 {name=l1024 lab=_119_}
C {devices/lab_pin.sym} 4469 3530 0 0 {name=l1025 lab=_074_}
C {devices/lab_pin.sym} 4469 3570 0 0 {name=l1026 lab=_118_}
C {devices/lab_pin.sym} 4589 3550 0 1 {name=l1027 lab=_121_}
C {devices/lab_pin.sym} 4949 3530 0 0 {name=l1028 lab=net14}
C {devices/lab_pin.sym} 4949 3570 0 0 {name=l1029 lab=net13}
C {devices/lab_pin.sym} 4949 3610 0 0 {name=l1030 lab=net15}
C {devices/lab_pin.sym} 4949 3650 0 0 {name=l1031 lab=net16}
C {devices/lab_pin.sym} 5069 3590 0 1 {name=l1032 lab=net17}
C {devices/lab_pin.sym} 5429 3530 0 0 {name=l1033 lab=wptr_0_}
C {devices/lab_pin.sym} 5429 3570 0 0 {name=l1034 lab=wptr_1_}
C {devices/lab_pin.sym} 5429 3610 0 0 {name=l1035 lab=wptr_2_}
C {devices/lab_pin.sym} 5429 3650 0 0 {name=l1036 lab=_118_}
C {devices/lab_pin.sym} 5549 3590 0 1 {name=l1037 lab=_120_}
C {devices/lab_pin.sym} 5909 3530 0 0 {name=l1038 lab=net14}
C {devices/lab_pin.sym} 5909 3570 0 0 {name=l1039 lab=net13}
C {devices/lab_pin.sym} 5909 3610 0 0 {name=l1040 lab=net15}
C {devices/lab_pin.sym} 5909 3650 0 0 {name=l1041 lab=net16}
C {devices/lab_pin.sym} 6029 3590 0 1 {name=l1042 lab=net18}
C {devices/lab_pin.sym} 6389 3530 0 0 {name=l1043 lab=net2}
C {devices/lab_pin.sym} 6389 3570 0 0 {name=l1044 lab=_076_}
C {devices/lab_pin.sym} 6389 3610 0 0 {name=l1045 lab=net14}
C {devices/lab_pin.sym} 6549 3570 0 1 {name=l1046 lab=_135_}
C {devices/lab_pin.sym} 6869 3530 0 0 {name=l1047 lab=net2}
C {devices/lab_pin.sym} 6869 3570 0 0 {name=l1048 lab=_076_}
C {devices/lab_pin.sym} 6869 3610 0 0 {name=l1049 lab=net15}
C {devices/lab_pin.sym} 7029 3570 0 1 {name=l1050 lab=_140_}
C {devices/lab_pin.sym} 7349 3530 0 0 {name=l1051 lab=_135_}
C {devices/lab_pin.sym} 7349 3570 0 0 {name=l1052 lab=_137_}
C {devices/lab_pin.sym} 7349 3610 0 0 {name=l1053 lab=_141_}
C {devices/lab_pin.sym} 7509 3570 0 1 {name=l1054 lab=_143_}
C {devices/lab_pin.sym} 7829 3530 0 0 {name=l1055 lab=wptr_1_}
C {devices/lab_pin.sym} 7829 3570 0 0 {name=l1056 lab=_121_}
C {devices/lab_pin.sym} 7829 3610 0 0 {name=l1057 lab=_149_}
C {devices/lab_pin.sym} 7989 3570 0 1 {name=l1058 lab=_069_}
C {devices/lab_pin.sym} 8309 3530 0 0 {name=l1059 lab=net40}
C {devices/lab_pin.sym} 8309 3570 0 0 {name=l1060 lab=_130_}
C {devices/lab_pin.sym} 8309 3610 0 0 {name=l1061 lab=_152_}
C {devices/lab_pin.sym} 8469 3570 0 1 {name=l1062 lab=_071_}
C {devices/lab_pin.sym} 8789 3530 0 0 {name=l1063 lab=net36}
C {devices/lab_pin.sym} 8789 3570 0 0 {name=l1064 lab=_151_}
C {devices/lab_pin.sym} 8789 3610 0 0 {name=l1065 lab=_154_}
C {devices/lab_pin.sym} 8949 3570 0 1 {name=l1066 lab=_072_}
C {devices/lab_pin.sym} 9269 3530 0 0 {name=l1067 lab=net33}
C {devices/lab_pin.sym} 9269 3570 0 0 {name=l1068 lab=_153_}
C {devices/lab_pin.sym} 9269 3610 0 0 {name=l1069 lab=_155_}
C {devices/lab_pin.sym} 9429 3570 0 1 {name=l1070 lab=_073_}
C {devices/lab_pin.sym} 149 3830 0 0 {name=l1071 lab=_077_}
C {devices/lab_pin.sym} 149 3870 0 0 {name=l1072 lab=_078_}
C {devices/lab_pin.sym} 149 3910 0 0 {name=l1073 lab=_082_}
C {devices/lab_pin.sym} 309 3870 0 1 {name=l1074 lab=net19}
C {devices/lab_pin.sym} 629 3830 0 0 {name=l1075 lab=_077_}
C {devices/lab_pin.sym} 629 3870 0 0 {name=l1076 lab=_083_}
C {devices/lab_pin.sym} 629 3910 0 0 {name=l1077 lab=_087_}
C {devices/lab_pin.sym} 789 3870 0 1 {name=l1078 lab=net20}
C {devices/lab_pin.sym} 1109 3830 0 0 {name=l1079 lab=_077_}
C {devices/lab_pin.sym} 1109 3870 0 0 {name=l1080 lab=_088_}
C {devices/lab_pin.sym} 1109 3910 0 0 {name=l1081 lab=_092_}
C {devices/lab_pin.sym} 1269 3870 0 1 {name=l1082 lab=net21}
C {devices/lab_pin.sym} 1589 3830 0 0 {name=l1083 lab=_077_}
C {devices/lab_pin.sym} 1589 3870 0 0 {name=l1084 lab=_093_}
C {devices/lab_pin.sym} 1589 3910 0 0 {name=l1085 lab=_097_}
C {devices/lab_pin.sym} 1749 3870 0 1 {name=l1086 lab=net22}
C {devices/lab_pin.sym} 2069 3830 0 0 {name=l1087 lab=_077_}
C {devices/lab_pin.sym} 2069 3870 0 0 {name=l1088 lab=_098_}
C {devices/lab_pin.sym} 2069 3910 0 0 {name=l1089 lab=_102_}
C {devices/lab_pin.sym} 2229 3870 0 1 {name=l1090 lab=net23}
C {devices/lab_pin.sym} 2549 3830 0 0 {name=l1091 lab=_077_}
C {devices/lab_pin.sym} 2549 3870 0 0 {name=l1092 lab=_103_}
C {devices/lab_pin.sym} 2549 3910 0 0 {name=l1093 lab=_107_}
C {devices/lab_pin.sym} 2709 3870 0 1 {name=l1094 lab=net24}
C {devices/lab_pin.sym} 3029 3830 0 0 {name=l1095 lab=_077_}
C {devices/lab_pin.sym} 3029 3870 0 0 {name=l1096 lab=_108_}
C {devices/lab_pin.sym} 3029 3910 0 0 {name=l1097 lab=_112_}
C {devices/lab_pin.sym} 3189 3870 0 1 {name=l1098 lab=net25}
C {devices/lab_pin.sym} 3509 3830 0 0 {name=l1099 lab=_077_}
C {devices/lab_pin.sym} 3509 3870 0 0 {name=l1100 lab=_113_}
C {devices/lab_pin.sym} 3509 3910 0 0 {name=l1101 lab=_117_}
C {devices/lab_pin.sym} 3669 3870 0 1 {name=l1102 lab=net26}
C {devices/lab_pin.sym} 3989 3830 0 0 {name=l1103 lab=net2}
C {devices/lab_pin.sym} 3989 3870 0 0 {name=l1104 lab=_076_}
C {devices/lab_pin.sym} 3989 3910 0 0 {name=l1105 lab=net14}
C {devices/lab_pin.sym} 4149 3870 0 1 {name=l1106 lab=_136_}
C {devices/lab_pin.sym} 4469 3830 0 0 {name=l1107 lab=_140_}
C {devices/lab_pin.sym} 4469 3870 0 0 {name=l1108 lab=_143_}
C {devices/lab_pin.sym} 4469 3910 0 0 {name=l1109 lab=_145_}
C {devices/lab_pin.sym} 4629 3870 0 1 {name=l1110 lab=_147_}
C {devices/lab_pin.sym} 4949 3830 0 0 {name=l1111 lab=net39}
C {devices/lab_pin.sym} 4949 3870 0 0 {name=l1112 lab=mem_0__0_}
C {devices/lab_pin.sym} 4949 3910 0 0 {name=l1113 lab=net35}
C {devices/lab_pin.sym} 5109 3870 0 1 {name=l1114 lab=_080_}
C {devices/lab_pin.sym} 5429 3830 0 0 {name=l1115 lab=net39}
C {devices/lab_pin.sym} 5429 3870 0 0 {name=l1116 lab=mem_0__1_}
C {devices/lab_pin.sym} 5429 3910 0 0 {name=l1117 lab=net35}
C {devices/lab_pin.sym} 5589 3870 0 1 {name=l1118 lab=_085_}
C {devices/lab_pin.sym} 5909 3830 0 0 {name=l1119 lab=net37}
C {devices/lab_pin.sym} 5909 3870 0 0 {name=l1120 lab=mem_0__2_}
C {devices/lab_pin.sym} 5909 3910 0 0 {name=l1121 lab=net34}
C {devices/lab_pin.sym} 6069 3870 0 1 {name=l1122 lab=_090_}
C {devices/lab_pin.sym} 6389 3830 0 0 {name=l1123 lab=net37}
C {devices/lab_pin.sym} 6389 3870 0 0 {name=l1124 lab=mem_0__3_}
C {devices/lab_pin.sym} 6389 3910 0 0 {name=l1125 lab=net34}
C {devices/lab_pin.sym} 6549 3870 0 1 {name=l1126 lab=_095_}
C {devices/lab_pin.sym} 6869 3830 0 0 {name=l1127 lab=net38}
C {devices/lab_pin.sym} 6869 3870 0 0 {name=l1128 lab=mem_0__4_}
C {devices/lab_pin.sym} 6869 3910 0 0 {name=l1129 lab=net34}
C {devices/lab_pin.sym} 7029 3870 0 1 {name=l1130 lab=_100_}
C {devices/lab_pin.sym} 7349 3830 0 0 {name=l1131 lab=net40}
C {devices/lab_pin.sym} 7349 3870 0 0 {name=l1132 lab=mem_0__5_}
C {devices/lab_pin.sym} 7349 3910 0 0 {name=l1133 lab=net35}
C {devices/lab_pin.sym} 7509 3870 0 1 {name=l1134 lab=_105_}
C {devices/lab_pin.sym} 7829 3830 0 0 {name=l1135 lab=net40}
C {devices/lab_pin.sym} 7829 3870 0 0 {name=l1136 lab=mem_0__6_}
C {devices/lab_pin.sym} 7829 3910 0 0 {name=l1137 lab=net36}
C {devices/lab_pin.sym} 7989 3870 0 1 {name=l1138 lab=_110_}
C {devices/lab_pin.sym} 8309 3830 0 0 {name=l1139 lab=net38}
C {devices/lab_pin.sym} 8309 3870 0 0 {name=l1140 lab=mem_0__7_}
C {devices/lab_pin.sym} 8309 3910 0 0 {name=l1141 lab=net36}
C {devices/lab_pin.sym} 8469 3870 0 1 {name=l1142 lab=_115_}
C {devices/lab_pin.sym} 8789 3830 0 0 {name=l1143 lab=net14}
C {devices/lab_pin.sym} 8789 3870 0 0 {name=l1144 lab=net13}
C {devices/lab_pin.sym} 8789 3910 0 0 {name=l1145 lab=net15}
C {devices/lab_pin.sym} 8789 3950 0 0 {name=l1146 lab=net16}
C {devices/lab_pin.sym} 8789 3990 0 0 {name=l1147 lab=net2}
C {devices/lab_pin.sym} 8949 3910 0 1 {name=l1148 lab=_130_}
C {devices/lab_pin.sym} 9269 3830 0 0 {name=l1149 lab=wptr_2_}
C {devices/lab_pin.sym} 9269 3870 0 0 {name=l1150 lab=_124_}
C {devices/lab_pin.sym} 9389 3850 0 1 {name=l1151 lab=_150_}
C {devices/lab_pin.sym} 149 4130 0 0 {name=l1152 lab=_135_}
C {devices/lab_pin.sym} 149 4170 0 0 {name=l1153 lab=_137_}
C {devices/lab_pin.sym} 149 4210 0 0 {name=l1154 lab=_141_}
C {devices/lab_pin.sym} 269 4170 0 1 {name=l1155 lab=_142_}
C {devices/lab_pin.sym} 629 4130 0 0 {name=l1156 lab=_140_}
C {devices/lab_pin.sym} 629 4170 0 0 {name=l1157 lab=_143_}
C {devices/lab_pin.sym} 629 4210 0 0 {name=l1158 lab=_145_}
C {devices/lab_pin.sym} 749 4170 0 1 {name=l1159 lab=_146_}
C {devices/lab_pin.sym} 1109 4130 0 0 {name=l1160 lab=_074_}
C {devices/lab_pin.sym} 1109 4170 0 0 {name=l1161 lab=wptr_1_}
C {devices/lab_pin.sym} 1109 4210 0 0 {name=l1162 lab=wptr_2_}
C {devices/lab_pin.sym} 1109 4250 0 0 {name=l1163 lab=_118_}
C {devices/lab_pin.sym} 1229 4190 0 1 {name=l1164 lab=_122_}
C {devices/lab_pin.sym} 1589 4130 0 0 {name=l1165 lab=_074_}
C {devices/lab_pin.sym} 1589 4170 0 0 {name=l1166 lab=_118_}
C {devices/lab_pin.sym} 1589 4210 0 0 {name=l1167 lab=wptr_1_}
C {devices/lab_pin.sym} 1589 4250 0 0 {name=l1168 lab=wptr_2_}
C {devices/lab_pin.sym} 1709 4190 0 1 {name=l1169 lab=_127_}
C {devices/lab_pin.sym} 2069 4130 0 0 {name=l1170 lab=net15}
C {devices/lab_pin.sym} 2069 4170 0 0 {name=l1171 lab=net30}
C {devices/lab_pin.sym} 2189 4150 0 1 {name=l1172 lab=_141_}
C {devices/lab_pin.sym} 2549 4130 0 0 {name=l1173 lab=net16}
C {devices/lab_pin.sym} 2549 4170 0 0 {name=l1174 lab=net31}
C {devices/lab_pin.sym} 2669 4150 0 1 {name=l1175 lab=_145_}
