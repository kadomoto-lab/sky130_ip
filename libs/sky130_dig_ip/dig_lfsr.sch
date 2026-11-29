v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_lfsr: gate-level schematic of its hardened layout (LibreLane final netlist, 513 logical cells; 425 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -339 -200 0 0 0.6 0.6 {}
T {sequential (95)} 0 -60 0 0 0.5 0.5 {}
T {buffers and clock tree (201)} 0 800 0 0 0.5 0.5 {}
T {logic (217)} 0 2160 0 0 0.5 0.5 {}
C {devices/ipin.sym} -339 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -339 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -339 80 0 0 {name=p3 lab=sel[1]}
C {devices/ipin.sym} -339 120 0 0 {name=p4 lab=sel[0]}
C {devices/ipin.sym} -339 160 0 0 {name=p5 lab=gen_en}
C {devices/ipin.sym} -339 200 0 0 {name=p6 lab=gen_init}
C {devices/ipin.sym} -339 240 0 0 {name=p7 lab=gen_inv}
C {devices/opin.sym} 10720 0 0 0 {name=p8 lab=gen_out}
C {devices/ipin.sym} -339 280 0 0 {name=p9 lab=chk_en}
C {devices/ipin.sym} -339 320 0 0 {name=p10 lab=chk_in}
C {devices/ipin.sym} -339 360 0 0 {name=p11 lab=chk_inv}
C {devices/ipin.sym} -339 400 0 0 {name=p12 lab=chk_clr}
C {devices/opin.sym} 10720 40 0 0 {name=p13 lab=chk_err}
C {devices/opin.sym} 10720 80 0 0 {name=p14 lab=chk_lock}
C {devices/opin.sym} 10720 120 0 0 {name=p15 lab=chk_err_cnt[15]}
C {devices/opin.sym} 10720 160 0 0 {name=p16 lab=chk_err_cnt[14]}
C {devices/opin.sym} 10720 200 0 0 {name=p17 lab=chk_err_cnt[13]}
C {devices/opin.sym} 10720 240 0 0 {name=p18 lab=chk_err_cnt[12]}
C {devices/opin.sym} 10720 280 0 0 {name=p19 lab=chk_err_cnt[11]}
C {devices/opin.sym} 10720 320 0 0 {name=p20 lab=chk_err_cnt[10]}
C {devices/opin.sym} 10720 360 0 0 {name=p21 lab=chk_err_cnt[9]}
C {devices/opin.sym} 10720 400 0 0 {name=p22 lab=chk_err_cnt[8]}
C {devices/opin.sym} 10720 440 0 0 {name=p23 lab=chk_err_cnt[7]}
C {devices/opin.sym} 10720 480 0 0 {name=p24 lab=chk_err_cnt[6]}
C {devices/opin.sym} 10720 520 0 0 {name=p25 lab=chk_err_cnt[5]}
C {devices/opin.sym} 10720 560 0 0 {name=p26 lab=chk_err_cnt[4]}
C {devices/opin.sym} 10720 600 0 0 {name=p27 lab=chk_err_cnt[3]}
C {devices/opin.sym} 10720 640 0 0 {name=p28 lab=chk_err_cnt[2]}
C {devices/opin.sym} 10720 680 0 0 {name=p29 lab=chk_err_cnt[1]}
C {devices/opin.sym} 10720 720 0 0 {name=p30 lab=chk_err_cnt[0]}
C {devices/iopin.sym} 10720 760 0 0 {name=p31 lab=VPWR}
C {devices/iopin.sym} 10720 800 0 0 {name=p32 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 239 30 0 0 {name=x_433_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 30 0 0 {name=x_434_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 30 0 0 {name=x_435_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 30 0 0 {name=x_436_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 30 0 0 {name=x_437_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 30 0 0 {name=x_438_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3119 30 0 0 {name=x_439_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3599 30 0 0 {name=x_440_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4079 30 0 0 {name=x_441_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4559 30 0 0 {name=x_442_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5039 30 0 0 {name=x_443_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5519 30 0 0 {name=x_444_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5999 30 0 0 {name=x_445_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6479 30 0 0 {name=x_446_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6959 30 0 0 {name=x_447_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7439 30 0 0 {name=x_448_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7919 30 0 0 {name=x_449_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8399 30 0 0 {name=x_450_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8879 30 0 0 {name=x_451_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9359 30 0 0 {name=x_452_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9839 30 0 0 {name=x_453_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10319 30 0 0 {name=x_454_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 239 170 0 0 {name=x_455_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 170 0 0 {name=x_456_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 170 0 0 {name=x_457_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 170 0 0 {name=x_458_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 170 0 0 {name=x_459_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 170 0 0 {name=x_460_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3119 170 0 0 {name=x_461_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3599 170 0 0 {name=x_462_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4079 170 0 0 {name=x_463_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4559 170 0 0 {name=x_464_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5039 170 0 0 {name=x_465_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5519 170 0 0 {name=x_466_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5999 170 0 0 {name=x_467_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6479 170 0 0 {name=x_468_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6959 170 0 0 {name=x_469_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7439 170 0 0 {name=x_470_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7919 170 0 0 {name=x_471_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8399 170 0 0 {name=x_472_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8879 170 0 0 {name=x_473_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9359 170 0 0 {name=x_474_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9839 170 0 0 {name=x_475_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10319 170 0 0 {name=x_476_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 239 310 0 0 {name=x_477_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 310 0 0 {name=x_478_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 310 0 0 {name=x_479_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 310 0 0 {name=x_511_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 310 0 0 {name=x_512_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 310 0 0 {name=x_513_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3119 310 0 0 {name=x_514_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3599 310 0 0 {name=x_515_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4079 310 0 0 {name=x_516_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4559 310 0 0 {name=x_517_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5039 310 0 0 {name=x_518_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5519 310 0 0 {name=x_519_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5999 310 0 0 {name=x_520_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6479 310 0 0 {name=x_521_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6959 310 0 0 {name=x_522_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7439 310 0 0 {name=x_523_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7919 310 0 0 {name=x_524_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8399 310 0 0 {name=x_525_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8879 310 0 0 {name=x_526_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9359 310 0 0 {name=x_527_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 9839 310 0 0 {name=x_480_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 10319 310 0 0 {name=x_481_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 239 450 0 0 {name=x_482_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 719 450 0 0 {name=x_483_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 1199 450 0 0 {name=x_484_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 1679 450 0 0 {name=x_485_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 2159 450 0 0 {name=x_486_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 2639 450 0 0 {name=x_487_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 3119 450 0 0 {name=x_488_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 3599 450 0 0 {name=x_489_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 4079 450 0 0 {name=x_490_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 4559 450 0 0 {name=x_491_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 5039 450 0 0 {name=x_492_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 5519 450 0 0 {name=x_493_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 5999 450 0 0 {name=x_494_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 6479 450 0 0 {name=x_495_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 6959 450 0 0 {name=x_496_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 7439 450 0 0 {name=x_497_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 7919 450 0 0 {name=x_498_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 8399 450 0 0 {name=x_499_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 8879 450 0 0 {name=x_500_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 9359 450 0 0 {name=x_501_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 9839 450 0 0 {name=x_502_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 10319 450 0 0 {name=x_503_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 239 590 0 0 {name=x_504_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 719 590 0 0 {name=x_505_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 1199 590 0 0 {name=x_506_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 1679 590 0 0 {name=x_507_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 2159 590 0 0 {name=x_508_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 2639 590 0 0 {name=x_509_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 3119 590 0 0 {name=x_510_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 189 880 0 0 {name=xfanout31 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 669 880 0 0 {name=xfanout32 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1149 880 0 0 {name=xfanout33 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1629 880 0 0 {name=xfanout34 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 2109 880 0 0 {name=xfanout35 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 2589 880 0 0 {name=xfanout36 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 3069 880 0 0 {name=xfanout37 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 3549 880 0 0 {name=xfanout38 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 4029 880 0 0 {name=xfanout39 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 4509 880 0 0 {name=xfanout40 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 4989 880 0 0 {name=xfanout41 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 5469 880 0 0 {name=xfanout42 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 5949 880 0 0 {name=xfanout43 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 6429 880 0 0 {name=xfanout44 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 6909 880 0 0 {name=xfanout45 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 7389 880 0 0 {name=xfanout46 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 7869 880 0 0 {name=xfanout47 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 8349 880 0 0 {name=xfanout48 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 8829 880 0 0 {name=xfanout49 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 9309 880 0 0 {name=xfanout50 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 9789 880 0 0 {name=xfanout51 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 10269 880 0 0 {name=xfanout52 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 189 1000 0 0 {name=xfanout53 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 669 1000 0 0 {name=xfanout54 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1149 1000 0 0 {name=xfanout55 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1629 1000 0 0 {name=xfanout56 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 2109 1000 0 0 {name=xfanout57 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 2589 1000 0 0 {name=xfanout58 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 3069 1000 0 0 {name=xfanout59 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 3549 1000 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 4029 1000 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 4509 1000 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 4989 1000 0 0 {name=xinput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 5469 1000 0 0 {name=xinput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 5949 1000 0 0 {name=xinput6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 6429 1000 0 0 {name=xinput7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 6909 1000 0 0 {name=xinput8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 7389 1000 0 0 {name=xinput9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 7869 1000 0 0 {name=xinput10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 8349 1000 0 0 {name=xmax_cap30 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 8829 1000 0 0 {name=xoutput11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 9309 1000 0 0 {name=xoutput12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 9789 1000 0 0 {name=xoutput13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 10269 1000 0 0 {name=xoutput14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 189 1120 0 0 {name=xoutput15 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 669 1120 0 0 {name=xoutput16 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1149 1120 0 0 {name=xoutput17 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1629 1120 0 0 {name=xoutput18 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 2109 1120 0 0 {name=xoutput19 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 2589 1120 0 0 {name=xoutput20 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 3069 1120 0 0 {name=xoutput21 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 3549 1120 0 0 {name=xoutput22 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 4029 1120 0 0 {name=xoutput23 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 4509 1120 0 0 {name=xoutput24 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 4989 1120 0 0 {name=xoutput25 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 5469 1120 0 0 {name=xoutput26 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 5949 1120 0 0 {name=xoutput27 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 6429 1120 0 0 {name=xoutput28 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 6909 1120 0 0 {name=xoutput29 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7389 1120 0 0 {name=xhold60 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7869 1120 0 0 {name=xhold61 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8349 1120 0 0 {name=xhold62 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8829 1120 0 0 {name=xhold63 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9309 1120 0 0 {name=xhold64 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9789 1120 0 0 {name=xhold65 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 10269 1120 0 0 {name=xhold66 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 189 1240 0 0 {name=xhold67 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 669 1240 0 0 {name=xhold68 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1149 1240 0 0 {name=xhold69 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1629 1240 0 0 {name=xhold70 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2109 1240 0 0 {name=xhold71 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2589 1240 0 0 {name=xhold72 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3069 1240 0 0 {name=xhold73 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3549 1240 0 0 {name=xhold74 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4029 1240 0 0 {name=xhold75 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4509 1240 0 0 {name=xhold76 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4989 1240 0 0 {name=xhold77 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5469 1240 0 0 {name=xhold78 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5949 1240 0 0 {name=xhold79 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6429 1240 0 0 {name=xhold80 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6909 1240 0 0 {name=xhold81 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7389 1240 0 0 {name=xhold82 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7869 1240 0 0 {name=xhold83 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8349 1240 0 0 {name=xhold84 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8829 1240 0 0 {name=xhold85 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9309 1240 0 0 {name=xhold86 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9789 1240 0 0 {name=xhold87 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 10269 1240 0 0 {name=xhold88 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 189 1360 0 0 {name=xhold89 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 669 1360 0 0 {name=xhold90 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1149 1360 0 0 {name=xhold91 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1629 1360 0 0 {name=xhold92 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2109 1360 0 0 {name=xhold93 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2589 1360 0 0 {name=xhold94 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3069 1360 0 0 {name=xhold95 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3549 1360 0 0 {name=xhold96 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4029 1360 0 0 {name=xhold97 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4509 1360 0 0 {name=xhold98 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4989 1360 0 0 {name=xhold99 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5469 1360 0 0 {name=xhold100 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5949 1360 0 0 {name=xhold101 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6429 1360 0 0 {name=xhold102 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6909 1360 0 0 {name=xhold103 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7389 1360 0 0 {name=xhold104 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7869 1360 0 0 {name=xhold105 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8349 1360 0 0 {name=xhold106 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8829 1360 0 0 {name=xhold107 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9309 1360 0 0 {name=xhold108 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9789 1360 0 0 {name=xhold109 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 10269 1360 0 0 {name=xhold110 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 189 1480 0 0 {name=xhold111 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 669 1480 0 0 {name=xhold112 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1149 1480 0 0 {name=xhold113 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1629 1480 0 0 {name=xhold114 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2109 1480 0 0 {name=xhold115 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2589 1480 0 0 {name=xhold116 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3069 1480 0 0 {name=xhold117 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3549 1480 0 0 {name=xhold118 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4029 1480 0 0 {name=xhold119 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4509 1480 0 0 {name=xhold120 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4989 1480 0 0 {name=xhold121 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5469 1480 0 0 {name=xhold122 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5949 1480 0 0 {name=xhold123 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6429 1480 0 0 {name=xhold124 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6909 1480 0 0 {name=xhold125 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7389 1480 0 0 {name=xhold126 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7869 1480 0 0 {name=xhold127 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8349 1480 0 0 {name=xhold128 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8829 1480 0 0 {name=xhold129 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9309 1480 0 0 {name=xhold130 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9789 1480 0 0 {name=xhold131 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 10269 1480 0 0 {name=xhold132 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 189 1600 0 0 {name=xhold133 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 669 1600 0 0 {name=xhold134 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1149 1600 0 0 {name=xhold135 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1629 1600 0 0 {name=xhold136 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2109 1600 0 0 {name=xhold137 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2589 1600 0 0 {name=xhold138 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3069 1600 0 0 {name=xhold139 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3549 1600 0 0 {name=xhold140 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4029 1600 0 0 {name=xhold141 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4509 1600 0 0 {name=xhold142 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4989 1600 0 0 {name=xhold143 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5469 1600 0 0 {name=xhold144 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5949 1600 0 0 {name=xhold145 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6429 1600 0 0 {name=xhold146 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6909 1600 0 0 {name=xhold147 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7389 1600 0 0 {name=xhold148 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7869 1600 0 0 {name=xhold149 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8349 1600 0 0 {name=xhold150 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8829 1600 0 0 {name=xhold151 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9309 1600 0 0 {name=xhold152 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9789 1600 0 0 {name=xhold153 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 10269 1600 0 0 {name=xhold154 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 189 1720 0 0 {name=xhold155 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 669 1720 0 0 {name=xhold156 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1149 1720 0 0 {name=xhold157 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1629 1720 0 0 {name=xhold158 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2109 1720 0 0 {name=xhold159 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2589 1720 0 0 {name=xhold160 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3069 1720 0 0 {name=xhold161 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3549 1720 0 0 {name=xhold162 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4029 1720 0 0 {name=xhold163 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4509 1720 0 0 {name=xhold164 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4989 1720 0 0 {name=xhold165 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5469 1720 0 0 {name=xhold166 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5949 1720 0 0 {name=xhold167 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6429 1720 0 0 {name=xhold168 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6909 1720 0 0 {name=xhold169 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7389 1720 0 0 {name=xhold170 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7869 1720 0 0 {name=xhold171 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8349 1720 0 0 {name=xhold172 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 8829 1720 0 0 {name=xclkload0 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 9309 1720 0 0 {name=xclkload1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 9789 1720 0 0 {name=xclkload2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 10269 1720 0 0 {name=xclkload3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 189 1840 0 0 {name=xclkload4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 669 1840 0 0 {name=xclkload5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1149 1840 0 0 {name=xclkload6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1629 1840 0 0 {name=xclkload7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 2109 1840 0 0 {name=xclkload8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 2589 1840 0 0 {name=xclkload9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 3069 1840 0 0 {name=xclkload10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 3549 1840 0 0 {name=xclkload11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 4029 1840 0 0 {name=xclkbuf_4_0_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 4509 1840 0 0 {name=xclkbuf_4_1_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 4989 1840 0 0 {name=xclkbuf_4_2_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 5469 1840 0 0 {name=xclkbuf_4_3_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 5949 1840 0 0 {name=xclkbuf_4_4_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 6429 1840 0 0 {name=xclkbuf_4_5_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 6909 1840 0 0 {name=xclkbuf_4_6_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 7389 1840 0 0 {name=xclkbuf_4_7_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 7869 1840 0 0 {name=xclkbuf_4_8_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 8349 1840 0 0 {name=xclkbuf_4_9_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 8829 1840 0 0 {name=xclkbuf_4_10_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 9309 1840 0 0 {name=xclkbuf_4_11_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 9789 1840 0 0 {name=xclkbuf_4_12_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 10269 1840 0 0 {name=xclkbuf_4_13_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 189 1960 0 0 {name=xclkbuf_4_14_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 669 1960 0 0 {name=xclkbuf_4_15_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 1149 1960 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21bo_2.sym} 229 2270 0 0 {name=x_239_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21bo_2.sym} 709 2270 0 0 {name=x_387_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21boi_2.sym} 1189 2270 0 0 {name=x_303_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 1669 2270 0 0 {name=x_237_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 2149 2270 0 0 {name=x_279_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 2629 2270 0 0 {name=x_370_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 3109 2270 0 0 {name=x_392_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 3589 2270 0 0 {name=x_234_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 4069 2270 0 0 {name=x_290_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 4549 2270 0 0 {name=x_291_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 5029 2270 0 0 {name=x_296_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 5509 2270 0 0 {name=x_297_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 5989 2270 0 0 {name=x_300_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 6469 2290 0 0 {name=x_253_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 6949 2290 0 0 {name=x_267_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 7429 2290 0 0 {name=x_276_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 7909 2290 0 0 {name=x_294_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 8389 2290 0 0 {name=x_394_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31oi_2.sym} 8869 2290 0 0 {name=x_327_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 9349 2310 0 0 {name=x_284_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 9829 2310 0 0 {name=x_302_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 10309 2310 0 0 {name=x_310_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 229 2570 0 0 {name=x_385_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 709 2570 0 0 {name=x_391_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 1189 2570 0 0 {name=x_393_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 1669 2570 0 0 {name=x_395_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 2149 2570 0 0 {name=x_397_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a41o_2.sym} 2629 2570 0 0 {name=x_306_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a41o_2.sym} 3109 2570 0 0 {name=x_330_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a41o_2.sym} 3589 2570 0 0 {name=x_369_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 4069 2550 0 0 {name=x_254_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211oi_2.sym} 4549 2550 0 0 {name=x_250_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 5029 2570 0 0 {name=x_232_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a311o_2.sym} 5509 2570 0 0 {name=x_238_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5969 2510 0 0 {name=x_259_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 6449 2510 0 0 {name=x_269_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 6929 2510 0 0 {name=x_274_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 7409 2510 0 0 {name=x_280_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 7889 2510 0 0 {name=x_281_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 8369 2510 0 0 {name=x_286_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 8849 2510 0 0 {name=x_287_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 9329 2510 0 0 {name=x_292_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 9809 2510 0 0 {name=x_298_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 10289 2510 0 0 {name=x_305_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 209 2770 0 0 {name=x_307_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 689 2770 0 0 {name=x_324_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 1169 2770 0 0 {name=x_362_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 1649 2770 0 0 {name=x_379_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 2129 2770 0 0 {name=x_384_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 2609 2770 0 0 {name=x_268_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 3089 2770 0 0 {name=x_277_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 3569 2770 0 0 {name=x_285_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 4049 2770 0 0 {name=x_295_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 4529 2770 0 0 {name=x_368_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 5009 2790 0 0 {name=x_246_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 5489 2790 0 0 {name=x_252_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 5969 2790 0 0 {name=x_265_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 6449 2790 0 0 {name=x_299_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 6929 2790 0 0 {name=x_323_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 7409 2790 0 0 {name=x_377_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 7889 2790 0 0 {name=x_398_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 8369 2790 0 0 {name=x_371_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 8849 2790 0 0 {name=x_374_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 9329 2790 0 0 {name=x_388_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 9809 2810 0 0 {name=x_243_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 10289 2810 0 0 {name=x_260_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 209 3070 0 0 {name=x_261_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 689 3070 0 0 {name=x_262_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 1169 3070 0 0 {name=x_263_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 1649 3070 0 0 {name=x_266_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 2129 3070 0 0 {name=x_275_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 2609 3070 0 0 {name=x_283_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 3089 3070 0 0 {name=x_293_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3549 3020 0 0 {name=x_216_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4029 3020 0 0 {name=x_217_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4509 3020 0 0 {name=x_218_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4989 3020 0 0 {name=x_219_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5469 3020 0 0 {name=x_244_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5949 3020 0 0 {name=x_258_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 3030 0 0 {name=x_273_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 3030 0 0 {name=x_309_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 3030 0 0 {name=x_331_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 3030 0 0 {name=x_332_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 3030 0 0 {name=x_333_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 3030 0 0 {name=x_334_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 3030 0 0 {name=x_335_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9789 3030 0 0 {name=x_336_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10269 3030 0 0 {name=x_337_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 3290 0 0 {name=x_338_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 3290 0 0 {name=x_339_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 3290 0 0 {name=x_340_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 3290 0 0 {name=x_341_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 3290 0 0 {name=x_342_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 3290 0 0 {name=x_343_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 3290 0 0 {name=x_344_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 3290 0 0 {name=x_345_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 3290 0 0 {name=x_346_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 3290 0 0 {name=x_347_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 3290 0 0 {name=x_348_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 3290 0 0 {name=x_349_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 3290 0 0 {name=x_350_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 3290 0 0 {name=x_351_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 3290 0 0 {name=x_352_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 3290 0 0 {name=x_353_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 3290 0 0 {name=x_354_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 3290 0 0 {name=x_355_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 3290 0 0 {name=x_356_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 3290 0 0 {name=x_357_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9789 3290 0 0 {name=x_358_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10269 3290 0 0 {name=x_359_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 3550 0 0 {name=x_360_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 3550 0 0 {name=x_361_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 3550 0 0 {name=x_372_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 3550 0 0 {name=x_375_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 3550 0 0 {name=x_378_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 3550 0 0 {name=x_382_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 3550 0 0 {name=x_389_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 3569 3550 0 0 {name=x_233_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 4049 3550 0 0 {name=x_236_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 4529 3550 0 0 {name=x_241_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5009 3550 0 0 {name=x_245_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5489 3550 0 0 {name=x_248_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5969 3550 0 0 {name=x_270_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 6449 3550 0 0 {name=x_278_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 6929 3550 0 0 {name=x_304_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 7409 3550 0 0 {name=x_322_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 7889 3550 0 0 {name=x_325_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 8369 3550 0 0 {name=x_328_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 8849 3550 0 0 {name=x_400_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 9329 3570 0 0 {name=x_242_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand4_2.sym} 9809 3590 0 0 {name=x_264_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 10289 3550 0 0 {name=x_272_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 209 3810 0 0 {name=x_288_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 689 3810 0 0 {name=x_289_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1169 3810 0 0 {name=x_301_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1649 3810 0 0 {name=x_308_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2129 3810 0 0 {name=x_326_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 2629 3850 0 0 {name=x_367_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 3109 3850 0 0 {name=x_381_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 3589 3850 0 0 {name=x_399_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 4069 3830 0 0 {name=x_235_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 4549 3830 0 0 {name=x_320_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 5029 3830 0 0 {name=x_386_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 5509 3830 0 0 {name=x_380_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 5989 3850 0 0 {name=x_402_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 6469 3850 0 0 {name=x_403_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 6949 3850 0 0 {name=x_404_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 7429 3850 0 0 {name=x_405_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 7909 3850 0 0 {name=x_406_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 8389 3850 0 0 {name=x_407_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 8869 3850 0 0 {name=x_408_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 9349 3850 0 0 {name=x_409_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 9829 3850 0 0 {name=x_410_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 10309 3850 0 0 {name=x_411_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 229 4110 0 0 {name=x_412_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 709 4110 0 0 {name=x_413_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 1189 4110 0 0 {name=x_414_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 1669 4110 0 0 {name=x_415_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 2149 4110 0 0 {name=x_416_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 2629 4110 0 0 {name=x_417_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 3109 4110 0 0 {name=x_418_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 3589 4110 0 0 {name=x_419_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 4069 4110 0 0 {name=x_420_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 4549 4110 0 0 {name=x_421_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 5029 4110 0 0 {name=x_422_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 5509 4110 0 0 {name=x_423_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 5989 4110 0 0 {name=x_424_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 6469 4110 0 0 {name=x_425_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 6949 4110 0 0 {name=x_426_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 7429 4110 0 0 {name=x_427_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 7909 4110 0 0 {name=x_428_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 8389 4110 0 0 {name=x_429_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 8869 4110 0 0 {name=x_430_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 9349 4110 0 0 {name=x_431_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 9829 4110 0 0 {name=x_432_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o31a_2.sym} 10309 4110 0 0 {name=x_315_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o31a_2.sym} 229 4370 0 0 {name=x_329_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o31a_2.sym} 709 4370 0 0 {name=x_366_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 1169 4330 0 0 {name=x_221_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 1649 4330 0 0 {name=x_226_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 2129 4330 0 0 {name=x_228_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 2609 4330 0 0 {name=x_247_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 3089 4330 0 0 {name=x_249_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 3569 4330 0 0 {name=x_364_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4049 4330 0 0 {name=x_373_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4529 4330 0 0 {name=x_376_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5009 4330 0 0 {name=x_383_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5489 4330 0 0 {name=x_390_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5969 4330 0 0 {name=x_396_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 6449 4330 0 0 {name=x_401_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 6929 4350 0 0 {name=x_225_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 7409 4350 0 0 {name=x_316_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 7889 4350 0 0 {name=x_321_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 8369 4350 0 0 {name=x_363_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 8849 4370 0 0 {name=x_220_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 9329 4370 0 0 {name=x_222_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 9809 4370 0 0 {name=x_223_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 10289 4370 0 0 {name=x_224_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 209 4630 0 0 {name=x_227_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 689 4630 0 0 {name=x_229_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 1169 4630 0 0 {name=x_230_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 1649 4630 0 0 {name=x_231_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 2129 4630 0 0 {name=x_311_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 2609 4630 0 0 {name=x_312_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 3089 4630 0 0 {name=x_313_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 3569 4630 0 0 {name=x_314_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 4049 4630 0 0 {name=x_317_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 4529 4630 0 0 {name=x_318_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 5009 4630 0 0 {name=x_319_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 5489 4630 0 0 {name=x_365_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 5969 4590 0 0 {name=x_255_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 6449 4590 0 0 {name=x_257_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 6929 4590 0 0 {name=x_282_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 7409 4590 0 0 {name=x_240_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 7889 4590 0 0 {name=x_251_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 8369 4590 0 0 {name=x_256_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 8849 4590 0 0 {name=x_271_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 149 10 0 0 {name=l1 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 149 30 0 0 {name=l2 lab=_017_}
C {devices/lab_pin.sym} 149 50 0 0 {name=l3 lab=net47}
C {devices/lab_pin.sym} 329 10 0 1 {name=l4 lab=net28}
C {devices/lab_pin.sym} 629 10 0 0 {name=l5 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 629 30 0 0 {name=l6 lab=_018_}
C {devices/lab_pin.sym} 629 50 0 0 {name=l7 lab=net45}
C {devices/lab_pin.sym} 809 10 0 1 {name=l8 lab=cstate_0_}
C {devices/lab_pin.sym} 1109 10 0 0 {name=l9 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 1109 30 0 0 {name=l10 lab=net77}
C {devices/lab_pin.sym} 1109 50 0 0 {name=l11 lab=net45}
C {devices/lab_pin.sym} 1289 10 0 1 {name=l12 lab=cstate_1_}
C {devices/lab_pin.sym} 1589 10 0 0 {name=l13 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 1589 30 0 0 {name=l14 lab=net67}
C {devices/lab_pin.sym} 1589 50 0 0 {name=l15 lab=net45}
C {devices/lab_pin.sym} 1769 10 0 1 {name=l16 lab=cstate_2_}
C {devices/lab_pin.sym} 2069 10 0 0 {name=l17 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 2069 30 0 0 {name=l18 lab=net97}
C {devices/lab_pin.sym} 2069 50 0 0 {name=l19 lab=net45}
C {devices/lab_pin.sym} 2249 10 0 1 {name=l20 lab=cstate_3_}
C {devices/lab_pin.sym} 2549 10 0 0 {name=l21 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 2549 30 0 0 {name=l22 lab=net92}
C {devices/lab_pin.sym} 2549 50 0 0 {name=l23 lab=net45}
C {devices/lab_pin.sym} 2729 10 0 1 {name=l24 lab=cstate_4_}
C {devices/lab_pin.sym} 3029 10 0 0 {name=l25 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 3029 30 0 0 {name=l26 lab=net95}
C {devices/lab_pin.sym} 3029 50 0 0 {name=l27 lab=net45}
C {devices/lab_pin.sym} 3209 10 0 1 {name=l28 lab=cstate_5_}
C {devices/lab_pin.sym} 3509 10 0 0 {name=l29 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 3509 30 0 0 {name=l30 lab=_024_}
C {devices/lab_pin.sym} 3509 50 0 0 {name=l31 lab=net45}
C {devices/lab_pin.sym} 3689 10 0 1 {name=l32 lab=cstate_6_}
C {devices/lab_pin.sym} 3989 10 0 0 {name=l33 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 3989 30 0 0 {name=l34 lab=net110}
C {devices/lab_pin.sym} 3989 50 0 0 {name=l35 lab=net46}
C {devices/lab_pin.sym} 4169 10 0 1 {name=l36 lab=cstate_7_}
C {devices/lab_pin.sym} 4469 10 0 0 {name=l37 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 4469 30 0 0 {name=l38 lab=_026_}
C {devices/lab_pin.sym} 4469 50 0 0 {name=l39 lab=net46}
C {devices/lab_pin.sym} 4649 10 0 1 {name=l40 lab=cstate_8_}
C {devices/lab_pin.sym} 4949 10 0 0 {name=l41 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 4949 30 0 0 {name=l42 lab=_027_}
C {devices/lab_pin.sym} 4949 50 0 0 {name=l43 lab=net49}
C {devices/lab_pin.sym} 5129 10 0 1 {name=l44 lab=cstate_9_}
C {devices/lab_pin.sym} 5429 10 0 0 {name=l45 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 5429 30 0 0 {name=l46 lab=net83}
C {devices/lab_pin.sym} 5429 50 0 0 {name=l47 lab=net49}
C {devices/lab_pin.sym} 5609 10 0 1 {name=l48 lab=cstate_10_}
C {devices/lab_pin.sym} 5909 10 0 0 {name=l49 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 5909 30 0 0 {name=l50 lab=net65}
C {devices/lab_pin.sym} 5909 50 0 0 {name=l51 lab=net49}
C {devices/lab_pin.sym} 6089 10 0 1 {name=l52 lab=cstate_11_}
C {devices/lab_pin.sym} 6389 10 0 0 {name=l53 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 6389 30 0 0 {name=l54 lab=net75}
C {devices/lab_pin.sym} 6389 50 0 0 {name=l55 lab=net49}
C {devices/lab_pin.sym} 6569 10 0 1 {name=l56 lab=cstate_12_}
C {devices/lab_pin.sym} 6869 10 0 0 {name=l57 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 6869 30 0 0 {name=l58 lab=net71}
C {devices/lab_pin.sym} 6869 50 0 0 {name=l59 lab=net49}
C {devices/lab_pin.sym} 7049 10 0 1 {name=l60 lab=cstate_13_}
C {devices/lab_pin.sym} 7349 10 0 0 {name=l61 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 7349 30 0 0 {name=l62 lab=net159}
C {devices/lab_pin.sym} 7349 50 0 0 {name=l63 lab=net46}
C {devices/lab_pin.sym} 7529 10 0 1 {name=l64 lab=cstate_14_}
C {devices/lab_pin.sym} 7829 10 0 0 {name=l65 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 7829 30 0 0 {name=l66 lab=net90}
C {devices/lab_pin.sym} 7829 50 0 0 {name=l67 lab=net46}
C {devices/lab_pin.sym} 8009 10 0 1 {name=l68 lab=cstate_15_}
C {devices/lab_pin.sym} 8309 10 0 0 {name=l69 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 8309 30 0 0 {name=l70 lab=_034_}
C {devices/lab_pin.sym} 8309 50 0 0 {name=l71 lab=net46}
C {devices/lab_pin.sym} 8489 10 0 1 {name=l72 lab=cstate_16_}
C {devices/lab_pin.sym} 8789 10 0 0 {name=l73 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 8789 30 0 0 {name=l74 lab=net105}
C {devices/lab_pin.sym} 8789 50 0 0 {name=l75 lab=net46}
C {devices/lab_pin.sym} 8969 10 0 1 {name=l76 lab=cstate_17_}
C {devices/lab_pin.sym} 9269 10 0 0 {name=l77 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 9269 30 0 0 {name=l78 lab=net102}
C {devices/lab_pin.sym} 9269 50 0 0 {name=l79 lab=net46}
C {devices/lab_pin.sym} 9449 10 0 1 {name=l80 lab=cstate_18_}
C {devices/lab_pin.sym} 9749 10 0 0 {name=l81 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 9749 30 0 0 {name=l82 lab=_037_}
C {devices/lab_pin.sym} 9749 50 0 0 {name=l83 lab=net46}
C {devices/lab_pin.sym} 9929 10 0 1 {name=l84 lab=cstate_19_}
C {devices/lab_pin.sym} 10229 10 0 0 {name=l85 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 10229 30 0 0 {name=l86 lab=net69}
C {devices/lab_pin.sym} 10229 50 0 0 {name=l87 lab=net49}
C {devices/lab_pin.sym} 10409 10 0 1 {name=l88 lab=cstate_20_}
C {devices/lab_pin.sym} 149 150 0 0 {name=l89 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 149 170 0 0 {name=l90 lab=net100}
C {devices/lab_pin.sym} 149 190 0 0 {name=l91 lab=net49}
C {devices/lab_pin.sym} 329 150 0 1 {name=l92 lab=cstate_21_}
C {devices/lab_pin.sym} 629 150 0 0 {name=l93 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 629 170 0 0 {name=l94 lab=net88}
C {devices/lab_pin.sym} 629 190 0 0 {name=l95 lab=net49}
C {devices/lab_pin.sym} 809 150 0 1 {name=l96 lab=cstate_22_}
C {devices/lab_pin.sym} 1109 150 0 0 {name=l97 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 1109 170 0 0 {name=l98 lab=_041_}
C {devices/lab_pin.sym} 1109 190 0 0 {name=l99 lab=net49}
C {devices/lab_pin.sym} 1289 150 0 1 {name=l100 lab=cstate_23_}
C {devices/lab_pin.sym} 1589 150 0 0 {name=l101 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 1589 170 0 0 {name=l102 lab=net86}
C {devices/lab_pin.sym} 1589 190 0 0 {name=l103 lab=net50}
C {devices/lab_pin.sym} 1769 150 0 1 {name=l104 lab=cstate_24_}
C {devices/lab_pin.sym} 2069 150 0 0 {name=l105 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 2069 170 0 0 {name=l106 lab=_043_}
C {devices/lab_pin.sym} 2069 190 0 0 {name=l107 lab=net50}
C {devices/lab_pin.sym} 2249 150 0 1 {name=l108 lab=cstate_25_}
C {devices/lab_pin.sym} 2549 150 0 0 {name=l109 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 2549 170 0 0 {name=l110 lab=net73}
C {devices/lab_pin.sym} 2549 190 0 0 {name=l111 lab=net51}
C {devices/lab_pin.sym} 2729 150 0 1 {name=l112 lab=cstate_26_}
C {devices/lab_pin.sym} 3029 150 0 0 {name=l113 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 3029 170 0 0 {name=l114 lab=net79}
C {devices/lab_pin.sym} 3029 190 0 0 {name=l115 lab=net51}
C {devices/lab_pin.sym} 3209 150 0 1 {name=l116 lab=cstate_27_}
C {devices/lab_pin.sym} 3509 150 0 0 {name=l117 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 3509 170 0 0 {name=l118 lab=net107}
C {devices/lab_pin.sym} 3509 190 0 0 {name=l119 lab=net51}
C {devices/lab_pin.sym} 3689 150 0 1 {name=l120 lab=cstate_28_}
C {devices/lab_pin.sym} 3989 150 0 0 {name=l121 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 3989 170 0 0 {name=l122 lab=_047_}
C {devices/lab_pin.sym} 3989 190 0 0 {name=l123 lab=net49}
C {devices/lab_pin.sym} 4169 150 0 1 {name=l124 lab=cstate_29_}
C {devices/lab_pin.sym} 4469 150 0 0 {name=l125 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 4469 170 0 0 {name=l126 lab=net81}
C {devices/lab_pin.sym} 4469 190 0 0 {name=l127 lab=net51}
C {devices/lab_pin.sym} 4649 150 0 1 {name=l128 lab=cstate_30_}
C {devices/lab_pin.sym} 4949 150 0 0 {name=l129 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 4949 170 0 0 {name=l130 lab=_049_}
C {devices/lab_pin.sym} 4949 190 0 0 {name=l131 lab=net48}
C {devices/lab_pin.sym} 5129 150 0 1 {name=l132 lab=run_0_}
C {devices/lab_pin.sym} 5429 150 0 0 {name=l133 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 5429 170 0 0 {name=l134 lab=_050_}
C {devices/lab_pin.sym} 5429 190 0 0 {name=l135 lab=net48}
C {devices/lab_pin.sym} 5609 150 0 1 {name=l136 lab=run_1_}
C {devices/lab_pin.sym} 5909 150 0 0 {name=l137 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 5909 170 0 0 {name=l138 lab=_051_}
C {devices/lab_pin.sym} 5909 190 0 0 {name=l139 lab=net48}
C {devices/lab_pin.sym} 6089 150 0 1 {name=l140 lab=run_2_}
C {devices/lab_pin.sym} 6389 150 0 0 {name=l141 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 6389 170 0 0 {name=l142 lab=_052_}
C {devices/lab_pin.sym} 6389 190 0 0 {name=l143 lab=net48}
C {devices/lab_pin.sym} 6569 150 0 1 {name=l144 lab=run_3_}
C {devices/lab_pin.sym} 6869 150 0 0 {name=l145 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 6869 170 0 0 {name=l146 lab=_053_}
C {devices/lab_pin.sym} 6869 190 0 0 {name=l147 lab=net47}
C {devices/lab_pin.sym} 7049 150 0 1 {name=l148 lab=run_4_}
C {devices/lab_pin.sym} 7349 150 0 0 {name=l149 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 7349 170 0 0 {name=l150 lab=_054_}
C {devices/lab_pin.sym} 7349 190 0 0 {name=l151 lab=net47}
C {devices/lab_pin.sym} 7529 150 0 1 {name=l152 lab=run_5_}
C {devices/lab_pin.sym} 7829 150 0 0 {name=l153 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 7829 170 0 0 {name=l154 lab=_055_}
C {devices/lab_pin.sym} 7829 190 0 0 {name=l155 lab=net47}
C {devices/lab_pin.sym} 8009 150 0 1 {name=l156 lab=bad_0_}
C {devices/lab_pin.sym} 8309 150 0 0 {name=l157 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 8309 170 0 0 {name=l158 lab=_056_}
C {devices/lab_pin.sym} 8309 190 0 0 {name=l159 lab=net47}
C {devices/lab_pin.sym} 8489 150 0 1 {name=l160 lab=bad_1_}
C {devices/lab_pin.sym} 8789 150 0 0 {name=l161 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 8789 170 0 0 {name=l162 lab=net61}
C {devices/lab_pin.sym} 8789 190 0 0 {name=l163 lab=net47}
C {devices/lab_pin.sym} 8969 150 0 1 {name=l164 lab=bad_2_}
C {devices/lab_pin.sym} 9269 150 0 0 {name=l165 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 9269 170 0 0 {name=l166 lab=_058_}
C {devices/lab_pin.sym} 9269 190 0 0 {name=l167 lab=net53}
C {devices/lab_pin.sym} 9449 150 0 1 {name=l168 lab=zrun_0_}
C {devices/lab_pin.sym} 9749 150 0 0 {name=l169 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 9749 170 0 0 {name=l170 lab=_059_}
C {devices/lab_pin.sym} 9749 190 0 0 {name=l171 lab=net53}
C {devices/lab_pin.sym} 9929 150 0 1 {name=l172 lab=zrun_1_}
C {devices/lab_pin.sym} 10229 150 0 0 {name=l173 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 10229 170 0 0 {name=l174 lab=_060_}
C {devices/lab_pin.sym} 10229 190 0 0 {name=l175 lab=net45}
C {devices/lab_pin.sym} 10409 150 0 1 {name=l176 lab=zrun_2_}
C {devices/lab_pin.sym} 149 290 0 0 {name=l177 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 149 310 0 0 {name=l178 lab=_061_}
C {devices/lab_pin.sym} 149 330 0 0 {name=l179 lab=net45}
C {devices/lab_pin.sym} 329 290 0 1 {name=l180 lab=zrun_3_}
C {devices/lab_pin.sym} 629 290 0 0 {name=l181 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 629 310 0 0 {name=l182 lab=_062_}
C {devices/lab_pin.sym} 629 330 0 0 {name=l183 lab=net45}
C {devices/lab_pin.sym} 809 290 0 1 {name=l184 lab=zrun_4_}
C {devices/lab_pin.sym} 1109 290 0 0 {name=l185 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 1109 310 0 0 {name=l186 lab=_063_}
C {devices/lab_pin.sym} 1109 330 0 0 {name=l187 lab=net46}
C {devices/lab_pin.sym} 1289 290 0 1 {name=l188 lab=zrun_5_}
C {devices/lab_pin.sym} 1589 290 0 0 {name=l189 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 1589 310 0 0 {name=l190 lab=_000_}
C {devices/lab_pin.sym} 1589 330 0 0 {name=l191 lab=net47}
C {devices/lab_pin.sym} 1769 290 0 1 {name=l192 lab=net11}
C {devices/lab_pin.sym} 2069 290 0 0 {name=l193 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 2069 310 0 0 {name=l194 lab=_001_}
C {devices/lab_pin.sym} 2069 330 0 0 {name=l195 lab=net47}
C {devices/lab_pin.sym} 2249 290 0 1 {name=l196 lab=net12}
C {devices/lab_pin.sym} 2549 290 0 0 {name=l197 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 2549 310 0 0 {name=l198 lab=_008_}
C {devices/lab_pin.sym} 2549 330 0 0 {name=l199 lab=net47}
C {devices/lab_pin.sym} 2729 290 0 1 {name=l200 lab=net19}
C {devices/lab_pin.sym} 3029 290 0 0 {name=l201 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 3029 310 0 0 {name=l202 lab=_009_}
C {devices/lab_pin.sym} 3029 330 0 0 {name=l203 lab=net48}
C {devices/lab_pin.sym} 3209 290 0 1 {name=l204 lab=net20}
C {devices/lab_pin.sym} 3509 290 0 0 {name=l205 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 3509 310 0 0 {name=l206 lab=_010_}
C {devices/lab_pin.sym} 3509 330 0 0 {name=l207 lab=net47}
C {devices/lab_pin.sym} 3689 290 0 1 {name=l208 lab=net21}
C {devices/lab_pin.sym} 3989 290 0 0 {name=l209 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 3989 310 0 0 {name=l210 lab=_011_}
C {devices/lab_pin.sym} 3989 330 0 0 {name=l211 lab=net48}
C {devices/lab_pin.sym} 4169 290 0 1 {name=l212 lab=net22}
C {devices/lab_pin.sym} 4469 290 0 0 {name=l213 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 4469 310 0 0 {name=l214 lab=_012_}
C {devices/lab_pin.sym} 4469 330 0 0 {name=l215 lab=net52}
C {devices/lab_pin.sym} 4649 290 0 1 {name=l216 lab=net23}
C {devices/lab_pin.sym} 4949 290 0 0 {name=l217 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 4949 310 0 0 {name=l218 lab=_013_}
C {devices/lab_pin.sym} 4949 330 0 0 {name=l219 lab=net52}
C {devices/lab_pin.sym} 5129 290 0 1 {name=l220 lab=net24}
C {devices/lab_pin.sym} 5429 290 0 0 {name=l221 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 5429 310 0 0 {name=l222 lab=_014_}
C {devices/lab_pin.sym} 5429 330 0 0 {name=l223 lab=net50}
C {devices/lab_pin.sym} 5609 290 0 1 {name=l224 lab=net25}
C {devices/lab_pin.sym} 5909 290 0 0 {name=l225 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 5909 310 0 0 {name=l226 lab=_015_}
C {devices/lab_pin.sym} 5909 330 0 0 {name=l227 lab=net50}
C {devices/lab_pin.sym} 6089 290 0 1 {name=l228 lab=net26}
C {devices/lab_pin.sym} 6389 290 0 0 {name=l229 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 6389 310 0 0 {name=l230 lab=_016_}
C {devices/lab_pin.sym} 6389 330 0 0 {name=l231 lab=net50}
C {devices/lab_pin.sym} 6569 290 0 1 {name=l232 lab=net27}
C {devices/lab_pin.sym} 6869 290 0 0 {name=l233 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 6869 310 0 0 {name=l234 lab=net120}
C {devices/lab_pin.sym} 6869 330 0 0 {name=l235 lab=net50}
C {devices/lab_pin.sym} 7049 290 0 1 {name=l236 lab=net13}
C {devices/lab_pin.sym} 7349 290 0 0 {name=l237 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 7349 310 0 0 {name=l238 lab=_003_}
C {devices/lab_pin.sym} 7349 330 0 0 {name=l239 lab=net50}
C {devices/lab_pin.sym} 7529 290 0 1 {name=l240 lab=net14}
C {devices/lab_pin.sym} 7829 290 0 0 {name=l241 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 7829 310 0 0 {name=l242 lab=net63}
C {devices/lab_pin.sym} 7829 330 0 0 {name=l243 lab=net50}
C {devices/lab_pin.sym} 8009 290 0 1 {name=l244 lab=net15}
C {devices/lab_pin.sym} 8309 290 0 0 {name=l245 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 8309 310 0 0 {name=l246 lab=_005_}
C {devices/lab_pin.sym} 8309 330 0 0 {name=l247 lab=net50}
C {devices/lab_pin.sym} 8489 290 0 1 {name=l248 lab=net16}
C {devices/lab_pin.sym} 8789 290 0 0 {name=l249 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 8789 310 0 0 {name=l250 lab=_006_}
C {devices/lab_pin.sym} 8789 330 0 0 {name=l251 lab=net51}
C {devices/lab_pin.sym} 8969 290 0 1 {name=l252 lab=net17}
C {devices/lab_pin.sym} 9269 290 0 0 {name=l253 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 9269 310 0 0 {name=l254 lab=net114}
C {devices/lab_pin.sym} 9269 330 0 0 {name=l255 lab=net50}
C {devices/lab_pin.sym} 9449 290 0 1 {name=l256 lab=net18}
C {devices/lab_pin.sym} 9749 290 0 0 {name=l257 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 9749 310 0 0 {name=l258 lab=_064_}
C {devices/lab_pin.sym} 9749 330 0 0 {name=l259 lab=net41}
C {devices/lab_pin.sym} 9929 290 0 1 {name=l260 lab=gstate_0_}
C {devices/lab_pin.sym} 10229 290 0 0 {name=l261 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 10229 310 0 0 {name=l262 lab=net136}
C {devices/lab_pin.sym} 10229 330 0 0 {name=l263 lab=net41}
C {devices/lab_pin.sym} 10409 290 0 1 {name=l264 lab=gstate_1_}
C {devices/lab_pin.sym} 149 430 0 0 {name=l265 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 149 450 0 0 {name=l266 lab=_066_}
C {devices/lab_pin.sym} 149 470 0 0 {name=l267 lab=net42}
C {devices/lab_pin.sym} 329 430 0 1 {name=l268 lab=gstate_2_}
C {devices/lab_pin.sym} 629 430 0 0 {name=l269 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 629 450 0 0 {name=l270 lab=net138}
C {devices/lab_pin.sym} 629 470 0 0 {name=l271 lab=net42}
C {devices/lab_pin.sym} 809 430 0 1 {name=l272 lab=gstate_3_}
C {devices/lab_pin.sym} 1109 430 0 0 {name=l273 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 1109 450 0 0 {name=l274 lab=_068_}
C {devices/lab_pin.sym} 1109 470 0 0 {name=l275 lab=net42}
C {devices/lab_pin.sym} 1289 430 0 1 {name=l276 lab=gstate_4_}
C {devices/lab_pin.sym} 1589 430 0 0 {name=l277 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 1589 450 0 0 {name=l278 lab=_069_}
C {devices/lab_pin.sym} 1589 470 0 0 {name=l279 lab=net42}
C {devices/lab_pin.sym} 1769 430 0 1 {name=l280 lab=gstate_5_}
C {devices/lab_pin.sym} 2069 430 0 0 {name=l281 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 2069 450 0 0 {name=l282 lab=_070_}
C {devices/lab_pin.sym} 2069 470 0 0 {name=l283 lab=net42}
C {devices/lab_pin.sym} 2249 430 0 1 {name=l284 lab=gstate_6_}
C {devices/lab_pin.sym} 2549 430 0 0 {name=l285 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 2549 450 0 0 {name=l286 lab=_071_}
C {devices/lab_pin.sym} 2549 470 0 0 {name=l287 lab=net41}
C {devices/lab_pin.sym} 2729 430 0 1 {name=l288 lab=gstate_7_}
C {devices/lab_pin.sym} 3029 430 0 0 {name=l289 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 3029 450 0 0 {name=l290 lab=net144}
C {devices/lab_pin.sym} 3029 470 0 0 {name=l291 lab=net41}
C {devices/lab_pin.sym} 3209 430 0 1 {name=l292 lab=gstate_8_}
C {devices/lab_pin.sym} 3509 430 0 0 {name=l293 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 3509 450 0 0 {name=l294 lab=net134}
C {devices/lab_pin.sym} 3509 470 0 0 {name=l295 lab=net41}
C {devices/lab_pin.sym} 3689 430 0 1 {name=l296 lab=gstate_9_}
C {devices/lab_pin.sym} 3989 430 0 0 {name=l297 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 3989 450 0 0 {name=l298 lab=_074_}
C {devices/lab_pin.sym} 3989 470 0 0 {name=l299 lab=net41}
C {devices/lab_pin.sym} 4169 430 0 1 {name=l300 lab=gstate_10_}
C {devices/lab_pin.sym} 4469 430 0 0 {name=l301 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 4469 450 0 0 {name=l302 lab=_075_}
C {devices/lab_pin.sym} 4469 470 0 0 {name=l303 lab=net41}
C {devices/lab_pin.sym} 4649 430 0 1 {name=l304 lab=gstate_11_}
C {devices/lab_pin.sym} 4949 430 0 0 {name=l305 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 4949 450 0 0 {name=l306 lab=_076_}
C {devices/lab_pin.sym} 4949 470 0 0 {name=l307 lab=net41}
C {devices/lab_pin.sym} 5129 430 0 1 {name=l308 lab=gstate_12_}
C {devices/lab_pin.sym} 5429 430 0 0 {name=l309 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 5429 450 0 0 {name=l310 lab=_077_}
C {devices/lab_pin.sym} 5429 470 0 0 {name=l311 lab=net41}
C {devices/lab_pin.sym} 5609 430 0 1 {name=l312 lab=gstate_13_}
C {devices/lab_pin.sym} 5909 430 0 0 {name=l313 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 5909 450 0 0 {name=l314 lab=net162}
C {devices/lab_pin.sym} 5909 470 0 0 {name=l315 lab=net41}
C {devices/lab_pin.sym} 6089 430 0 1 {name=l316 lab=gstate_14_}
C {devices/lab_pin.sym} 6389 430 0 0 {name=l317 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 6389 450 0 0 {name=l318 lab=net155}
C {devices/lab_pin.sym} 6389 470 0 0 {name=l319 lab=net43}
C {devices/lab_pin.sym} 6569 430 0 1 {name=l320 lab=gstate_15_}
C {devices/lab_pin.sym} 6869 430 0 0 {name=l321 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 6869 450 0 0 {name=l322 lab=net125}
C {devices/lab_pin.sym} 6869 470 0 0 {name=l323 lab=net43}
C {devices/lab_pin.sym} 7049 430 0 1 {name=l324 lab=gstate_16_}
C {devices/lab_pin.sym} 7349 430 0 0 {name=l325 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 7349 450 0 0 {name=l326 lab=_081_}
C {devices/lab_pin.sym} 7349 470 0 0 {name=l327 lab=net43}
C {devices/lab_pin.sym} 7529 430 0 1 {name=l328 lab=gstate_17_}
C {devices/lab_pin.sym} 7829 430 0 0 {name=l329 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 7829 450 0 0 {name=l330 lab=_082_}
C {devices/lab_pin.sym} 7829 470 0 0 {name=l331 lab=net43}
C {devices/lab_pin.sym} 8009 430 0 1 {name=l332 lab=gstate_18_}
C {devices/lab_pin.sym} 8309 430 0 0 {name=l333 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 8309 450 0 0 {name=l334 lab=_083_}
C {devices/lab_pin.sym} 8309 470 0 0 {name=l335 lab=net48}
C {devices/lab_pin.sym} 8489 430 0 1 {name=l336 lab=gstate_19_}
C {devices/lab_pin.sym} 8789 430 0 0 {name=l337 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 8789 450 0 0 {name=l338 lab=_084_}
C {devices/lab_pin.sym} 8789 470 0 0 {name=l339 lab=net43}
C {devices/lab_pin.sym} 8969 430 0 1 {name=l340 lab=gstate_20_}
C {devices/lab_pin.sym} 9269 430 0 0 {name=l341 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 9269 450 0 0 {name=l342 lab=_085_}
C {devices/lab_pin.sym} 9269 470 0 0 {name=l343 lab=net43}
C {devices/lab_pin.sym} 9449 430 0 1 {name=l344 lab=gstate_21_}
C {devices/lab_pin.sym} 9749 430 0 0 {name=l345 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 9749 450 0 0 {name=l346 lab=net132}
C {devices/lab_pin.sym} 9749 470 0 0 {name=l347 lab=net43}
C {devices/lab_pin.sym} 9929 430 0 1 {name=l348 lab=gstate_22_}
C {devices/lab_pin.sym} 10229 430 0 0 {name=l349 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 10229 450 0 0 {name=l350 lab=net130}
C {devices/lab_pin.sym} 10229 470 0 0 {name=l351 lab=net43}
C {devices/lab_pin.sym} 10409 430 0 1 {name=l352 lab=gstate_23_}
C {devices/lab_pin.sym} 149 570 0 0 {name=l353 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 149 590 0 0 {name=l354 lab=net123}
C {devices/lab_pin.sym} 149 610 0 0 {name=l355 lab=net43}
C {devices/lab_pin.sym} 329 570 0 1 {name=l356 lab=gstate_24_}
C {devices/lab_pin.sym} 629 570 0 0 {name=l357 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 629 590 0 0 {name=l358 lab=_089_}
C {devices/lab_pin.sym} 629 610 0 0 {name=l359 lab=net48}
C {devices/lab_pin.sym} 809 570 0 1 {name=l360 lab=gstate_25_}
C {devices/lab_pin.sym} 1109 570 0 0 {name=l361 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 1109 590 0 0 {name=l362 lab=_090_}
C {devices/lab_pin.sym} 1109 610 0 0 {name=l363 lab=net48}
C {devices/lab_pin.sym} 1289 570 0 1 {name=l364 lab=gstate_26_}
C {devices/lab_pin.sym} 1589 570 0 0 {name=l365 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 1589 590 0 0 {name=l366 lab=_091_}
C {devices/lab_pin.sym} 1589 610 0 0 {name=l367 lab=net48}
C {devices/lab_pin.sym} 1769 570 0 1 {name=l368 lab=gstate_27_}
C {devices/lab_pin.sym} 2069 570 0 0 {name=l369 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 2069 590 0 0 {name=l370 lab=_092_}
C {devices/lab_pin.sym} 2069 610 0 0 {name=l371 lab=net43}
C {devices/lab_pin.sym} 2249 570 0 1 {name=l372 lab=gstate_28_}
C {devices/lab_pin.sym} 2549 570 0 0 {name=l373 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 2549 590 0 0 {name=l374 lab=_093_}
C {devices/lab_pin.sym} 2549 610 0 0 {name=l375 lab=net44}
C {devices/lab_pin.sym} 2729 570 0 1 {name=l376 lab=gstate_29_}
C {devices/lab_pin.sym} 3029 570 0 0 {name=l377 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 3029 590 0 0 {name=l378 lab=_094_}
C {devices/lab_pin.sym} 3029 610 0 0 {name=l379 lab=net44}
C {devices/lab_pin.sym} 3209 570 0 1 {name=l380 lab=gstate_30_}
C {devices/lab_pin.sym} 149 880 0 0 {name=l381 lab=_215_}
C {devices/lab_pin.sym} 229 880 0 1 {name=l382 lab=net31}
C {devices/lab_pin.sym} 629 880 0 0 {name=l383 lab=_215_}
C {devices/lab_pin.sym} 709 880 0 1 {name=l384 lab=net32}
C {devices/lab_pin.sym} 1109 880 0 0 {name=l385 lab=_215_}
C {devices/lab_pin.sym} 1189 880 0 1 {name=l386 lab=net33}
C {devices/lab_pin.sym} 1589 880 0 0 {name=l387 lab=_215_}
C {devices/lab_pin.sym} 1669 880 0 1 {name=l388 lab=net34}
C {devices/lab_pin.sym} 2069 880 0 0 {name=l389 lab=_214_}
C {devices/lab_pin.sym} 2149 880 0 1 {name=l390 lab=net35}
C {devices/lab_pin.sym} 2549 880 0 0 {name=l391 lab=_214_}
C {devices/lab_pin.sym} 2629 880 0 1 {name=l392 lab=net36}
C {devices/lab_pin.sym} 3029 880 0 0 {name=l393 lab=_214_}
C {devices/lab_pin.sym} 3109 880 0 1 {name=l394 lab=net37}
C {devices/lab_pin.sym} 3509 880 0 0 {name=l395 lab=_214_}
C {devices/lab_pin.sym} 3589 880 0 1 {name=l396 lab=net38}
C {devices/lab_pin.sym} 3989 880 0 0 {name=l397 lab=_096_}
C {devices/lab_pin.sym} 4069 880 0 1 {name=l398 lab=net39}
C {devices/lab_pin.sym} 4469 880 0 0 {name=l399 lab=_096_}
C {devices/lab_pin.sym} 4549 880 0 1 {name=l400 lab=net40}
C {devices/lab_pin.sym} 4949 880 0 0 {name=l401 lab=net44}
C {devices/lab_pin.sym} 5029 880 0 1 {name=l402 lab=net41}
C {devices/lab_pin.sym} 5429 880 0 0 {name=l403 lab=net44}
C {devices/lab_pin.sym} 5509 880 0 1 {name=l404 lab=net42}
C {devices/lab_pin.sym} 5909 880 0 0 {name=l405 lab=net44}
C {devices/lab_pin.sym} 5989 880 0 1 {name=l406 lab=net43}
C {devices/lab_pin.sym} 6389 880 0 0 {name=l407 lab=net53}
C {devices/lab_pin.sym} 6469 880 0 1 {name=l408 lab=net44}
C {devices/lab_pin.sym} 6869 880 0 0 {name=l409 lab=net46}
C {devices/lab_pin.sym} 6949 880 0 1 {name=l410 lab=net45}
C {devices/lab_pin.sym} 7349 880 0 0 {name=l411 lab=net53}
C {devices/lab_pin.sym} 7429 880 0 1 {name=l412 lab=net46}
C {devices/lab_pin.sym} 7829 880 0 0 {name=l413 lab=net52}
C {devices/lab_pin.sym} 7909 880 0 1 {name=l414 lab=net47}
C {devices/lab_pin.sym} 8309 880 0 0 {name=l415 lab=net52}
C {devices/lab_pin.sym} 8389 880 0 1 {name=l416 lab=net48}
C {devices/lab_pin.sym} 8789 880 0 0 {name=l417 lab=net51}
C {devices/lab_pin.sym} 8869 880 0 1 {name=l418 lab=net49}
C {devices/lab_pin.sym} 9269 880 0 0 {name=l419 lab=net51}
C {devices/lab_pin.sym} 9349 880 0 1 {name=l420 lab=net50}
C {devices/lab_pin.sym} 9749 880 0 0 {name=l421 lab=net52}
C {devices/lab_pin.sym} 9829 880 0 1 {name=l422 lab=net51}
C {devices/lab_pin.sym} 10229 880 0 0 {name=l423 lab=net53}
C {devices/lab_pin.sym} 10309 880 0 1 {name=l424 lab=net52}
C {devices/lab_pin.sym} 149 1000 0 0 {name=l425 lab=net8}
C {devices/lab_pin.sym} 229 1000 0 1 {name=l426 lab=net53}
C {devices/lab_pin.sym} 629 1000 0 0 {name=l427 lab=net59}
C {devices/lab_pin.sym} 709 1000 0 1 {name=l428 lab=net54}
C {devices/lab_pin.sym} 1109 1000 0 0 {name=l429 lab=net59}
C {devices/lab_pin.sym} 1189 1000 0 1 {name=l430 lab=net55}
C {devices/lab_pin.sym} 1589 1000 0 0 {name=l431 lab=net59}
C {devices/lab_pin.sym} 1669 1000 0 1 {name=l432 lab=net56}
C {devices/lab_pin.sym} 2069 1000 0 0 {name=l433 lab=net58}
C {devices/lab_pin.sym} 2149 1000 0 1 {name=l434 lab=net57}
C {devices/lab_pin.sym} 2549 1000 0 0 {name=l435 lab=net59}
C {devices/lab_pin.sym} 2629 1000 0 1 {name=l436 lab=net58}
C {devices/lab_pin.sym} 3029 1000 0 0 {name=l437 lab=net2}
C {devices/lab_pin.sym} 3109 1000 0 1 {name=l438 lab=net59}
C {devices/lab_pin.sym} 3509 1000 0 0 {name=l439 lab=chk_clr}
C {devices/lab_pin.sym} 3589 1000 0 1 {name=l440 lab=net1}
C {devices/lab_pin.sym} 3989 1000 0 0 {name=l441 lab=chk_en}
C {devices/lab_pin.sym} 4069 1000 0 1 {name=l442 lab=net2}
C {devices/lab_pin.sym} 4469 1000 0 0 {name=l443 lab=chk_in}
C {devices/lab_pin.sym} 4549 1000 0 1 {name=l444 lab=net3}
C {devices/lab_pin.sym} 4949 1000 0 0 {name=l445 lab=chk_inv}
C {devices/lab_pin.sym} 5029 1000 0 1 {name=l446 lab=net4}
C {devices/lab_pin.sym} 5429 1000 0 0 {name=l447 lab=gen_en}
C {devices/lab_pin.sym} 5509 1000 0 1 {name=l448 lab=net5}
C {devices/lab_pin.sym} 5909 1000 0 0 {name=l449 lab=gen_init}
C {devices/lab_pin.sym} 5989 1000 0 1 {name=l450 lab=net6}
C {devices/lab_pin.sym} 6389 1000 0 0 {name=l451 lab=gen_inv}
C {devices/lab_pin.sym} 6469 1000 0 1 {name=l452 lab=net7}
C {devices/lab_pin.sym} 6869 1000 0 0 {name=l453 lab=rst_n}
C {devices/lab_pin.sym} 6949 1000 0 1 {name=l454 lab=net8}
C {devices/lab_pin.sym} 7349 1000 0 0 {name=l455 lab=sel[0]}
C {devices/lab_pin.sym} 7429 1000 0 1 {name=l456 lab=net9}
C {devices/lab_pin.sym} 7829 1000 0 0 {name=l457 lab=sel[1]}
C {devices/lab_pin.sym} 7909 1000 0 1 {name=l458 lab=net10}
C {devices/lab_pin.sym} 8309 1000 0 0 {name=l459 lab=_135_}
C {devices/lab_pin.sym} 8389 1000 0 1 {name=l460 lab=net30}
C {devices/lab_pin.sym} 8789 1000 0 0 {name=l461 lab=net11}
C {devices/lab_pin.sym} 8869 1000 0 1 {name=l462 lab=chk_err}
C {devices/lab_pin.sym} 9269 1000 0 0 {name=l463 lab=net12}
C {devices/lab_pin.sym} 9349 1000 0 1 {name=l464 lab=chk_err_cnt[0]}
C {devices/lab_pin.sym} 9749 1000 0 0 {name=l465 lab=net13}
C {devices/lab_pin.sym} 9829 1000 0 1 {name=l466 lab=chk_err_cnt[10]}
C {devices/lab_pin.sym} 10229 1000 0 0 {name=l467 lab=net14}
C {devices/lab_pin.sym} 10309 1000 0 1 {name=l468 lab=chk_err_cnt[11]}
C {devices/lab_pin.sym} 149 1120 0 0 {name=l469 lab=net15}
C {devices/lab_pin.sym} 229 1120 0 1 {name=l470 lab=chk_err_cnt[12]}
C {devices/lab_pin.sym} 629 1120 0 0 {name=l471 lab=net16}
C {devices/lab_pin.sym} 709 1120 0 1 {name=l472 lab=chk_err_cnt[13]}
C {devices/lab_pin.sym} 1109 1120 0 0 {name=l473 lab=net17}
C {devices/lab_pin.sym} 1189 1120 0 1 {name=l474 lab=chk_err_cnt[14]}
C {devices/lab_pin.sym} 1589 1120 0 0 {name=l475 lab=net18}
C {devices/lab_pin.sym} 1669 1120 0 1 {name=l476 lab=chk_err_cnt[15]}
C {devices/lab_pin.sym} 2069 1120 0 0 {name=l477 lab=net19}
C {devices/lab_pin.sym} 2149 1120 0 1 {name=l478 lab=chk_err_cnt[1]}
C {devices/lab_pin.sym} 2549 1120 0 0 {name=l479 lab=net20}
C {devices/lab_pin.sym} 2629 1120 0 1 {name=l480 lab=chk_err_cnt[2]}
C {devices/lab_pin.sym} 3029 1120 0 0 {name=l481 lab=net21}
C {devices/lab_pin.sym} 3109 1120 0 1 {name=l482 lab=chk_err_cnt[3]}
C {devices/lab_pin.sym} 3509 1120 0 0 {name=l483 lab=net22}
C {devices/lab_pin.sym} 3589 1120 0 1 {name=l484 lab=chk_err_cnt[4]}
C {devices/lab_pin.sym} 3989 1120 0 0 {name=l485 lab=net23}
C {devices/lab_pin.sym} 4069 1120 0 1 {name=l486 lab=chk_err_cnt[5]}
C {devices/lab_pin.sym} 4469 1120 0 0 {name=l487 lab=net24}
C {devices/lab_pin.sym} 4549 1120 0 1 {name=l488 lab=chk_err_cnt[6]}
C {devices/lab_pin.sym} 4949 1120 0 0 {name=l489 lab=net25}
C {devices/lab_pin.sym} 5029 1120 0 1 {name=l490 lab=chk_err_cnt[7]}
C {devices/lab_pin.sym} 5429 1120 0 0 {name=l491 lab=net26}
C {devices/lab_pin.sym} 5509 1120 0 1 {name=l492 lab=chk_err_cnt[8]}
C {devices/lab_pin.sym} 5909 1120 0 0 {name=l493 lab=net27}
C {devices/lab_pin.sym} 5989 1120 0 1 {name=l494 lab=chk_err_cnt[9]}
C {devices/lab_pin.sym} 6389 1120 0 0 {name=l495 lab=net28}
C {devices/lab_pin.sym} 6469 1120 0 1 {name=l496 lab=chk_lock}
C {devices/lab_pin.sym} 6869 1120 0 0 {name=l497 lab=net29}
C {devices/lab_pin.sym} 6949 1120 0 1 {name=l498 lab=gen_out}
C {devices/lab_pin.sym} 7349 1120 0 0 {name=l499 lab=bad_2_}
C {devices/lab_pin.sym} 7429 1120 0 1 {name=l500 lab=net60}
C {devices/lab_pin.sym} 7829 1120 0 0 {name=l501 lab=_057_}
C {devices/lab_pin.sym} 7909 1120 0 1 {name=l502 lab=net61}
C {devices/lab_pin.sym} 8309 1120 0 0 {name=l503 lab=net15}
C {devices/lab_pin.sym} 8389 1120 0 1 {name=l504 lab=net62}
C {devices/lab_pin.sym} 8789 1120 0 0 {name=l505 lab=_004_}
C {devices/lab_pin.sym} 8869 1120 0 1 {name=l506 lab=net63}
C {devices/lab_pin.sym} 9269 1120 0 0 {name=l507 lab=cstate_10_}
C {devices/lab_pin.sym} 9349 1120 0 1 {name=l508 lab=net64}
C {devices/lab_pin.sym} 9749 1120 0 0 {name=l509 lab=_029_}
C {devices/lab_pin.sym} 9829 1120 0 1 {name=l510 lab=net65}
C {devices/lab_pin.sym} 10229 1120 0 0 {name=l511 lab=cstate_1_}
C {devices/lab_pin.sym} 10309 1120 0 1 {name=l512 lab=net66}
C {devices/lab_pin.sym} 149 1240 0 0 {name=l513 lab=_020_}
C {devices/lab_pin.sym} 229 1240 0 1 {name=l514 lab=net67}
C {devices/lab_pin.sym} 629 1240 0 0 {name=l515 lab=cstate_19_}
C {devices/lab_pin.sym} 709 1240 0 1 {name=l516 lab=net68}
C {devices/lab_pin.sym} 1109 1240 0 0 {name=l517 lab=_038_}
C {devices/lab_pin.sym} 1189 1240 0 1 {name=l518 lab=net69}
C {devices/lab_pin.sym} 1589 1240 0 0 {name=l519 lab=cstate_12_}
C {devices/lab_pin.sym} 1669 1240 0 1 {name=l520 lab=net70}
C {devices/lab_pin.sym} 2069 1240 0 0 {name=l521 lab=_031_}
C {devices/lab_pin.sym} 2149 1240 0 1 {name=l522 lab=net71}
C {devices/lab_pin.sym} 2549 1240 0 0 {name=l523 lab=cstate_25_}
C {devices/lab_pin.sym} 2629 1240 0 1 {name=l524 lab=net72}
C {devices/lab_pin.sym} 3029 1240 0 0 {name=l525 lab=_044_}
C {devices/lab_pin.sym} 3109 1240 0 1 {name=l526 lab=net73}
C {devices/lab_pin.sym} 3509 1240 0 0 {name=l527 lab=cstate_11_}
C {devices/lab_pin.sym} 3589 1240 0 1 {name=l528 lab=net74}
C {devices/lab_pin.sym} 3989 1240 0 0 {name=l529 lab=_030_}
C {devices/lab_pin.sym} 4069 1240 0 1 {name=l530 lab=net75}
C {devices/lab_pin.sym} 4469 1240 0 0 {name=l531 lab=cstate_0_}
C {devices/lab_pin.sym} 4549 1240 0 1 {name=l532 lab=net76}
C {devices/lab_pin.sym} 4949 1240 0 0 {name=l533 lab=_019_}
C {devices/lab_pin.sym} 5029 1240 0 1 {name=l534 lab=net77}
C {devices/lab_pin.sym} 5429 1240 0 0 {name=l535 lab=cstate_26_}
C {devices/lab_pin.sym} 5509 1240 0 1 {name=l536 lab=net78}
C {devices/lab_pin.sym} 5909 1240 0 0 {name=l537 lab=_045_}
C {devices/lab_pin.sym} 5989 1240 0 1 {name=l538 lab=net79}
C {devices/lab_pin.sym} 6389 1240 0 0 {name=l539 lab=cstate_29_}
C {devices/lab_pin.sym} 6469 1240 0 1 {name=l540 lab=net80}
C {devices/lab_pin.sym} 6869 1240 0 0 {name=l541 lab=_048_}
C {devices/lab_pin.sym} 6949 1240 0 1 {name=l542 lab=net81}
C {devices/lab_pin.sym} 7349 1240 0 0 {name=l543 lab=cstate_9_}
C {devices/lab_pin.sym} 7429 1240 0 1 {name=l544 lab=net82}
C {devices/lab_pin.sym} 7829 1240 0 0 {name=l545 lab=_028_}
C {devices/lab_pin.sym} 7909 1240 0 1 {name=l546 lab=net83}
C {devices/lab_pin.sym} 8309 1240 0 0 {name=l547 lab=net26}
C {devices/lab_pin.sym} 8389 1240 0 1 {name=l548 lab=net84}
C {devices/lab_pin.sym} 8789 1240 0 0 {name=l549 lab=cstate_23_}
C {devices/lab_pin.sym} 8869 1240 0 1 {name=l550 lab=net85}
C {devices/lab_pin.sym} 9269 1240 0 0 {name=l551 lab=_042_}
C {devices/lab_pin.sym} 9349 1240 0 1 {name=l552 lab=net86}
C {devices/lab_pin.sym} 9749 1240 0 0 {name=l553 lab=net98}
C {devices/lab_pin.sym} 9829 1240 0 1 {name=l554 lab=net87}
C {devices/lab_pin.sym} 10229 1240 0 0 {name=l555 lab=_040_}
C {devices/lab_pin.sym} 10309 1240 0 1 {name=l556 lab=net88}
C {devices/lab_pin.sym} 149 1360 0 0 {name=l557 lab=cstate_15_}
C {devices/lab_pin.sym} 229 1360 0 1 {name=l558 lab=net89}
C {devices/lab_pin.sym} 629 1360 0 0 {name=l559 lab=_033_}
C {devices/lab_pin.sym} 709 1360 0 1 {name=l560 lab=net90}
C {devices/lab_pin.sym} 1109 1360 0 0 {name=l561 lab=cstate_4_}
C {devices/lab_pin.sym} 1189 1360 0 1 {name=l562 lab=net91}
C {devices/lab_pin.sym} 1589 1360 0 0 {name=l563 lab=_022_}
C {devices/lab_pin.sym} 1669 1360 0 1 {name=l564 lab=net92}
C {devices/lab_pin.sym} 2069 1360 0 0 {name=l565 lab=zrun_3_}
C {devices/lab_pin.sym} 2149 1360 0 1 {name=l566 lab=net93}
C {devices/lab_pin.sym} 2549 1360 0 0 {name=l567 lab=cstate_5_}
C {devices/lab_pin.sym} 2629 1360 0 1 {name=l568 lab=net94}
C {devices/lab_pin.sym} 3029 1360 0 0 {name=l569 lab=_023_}
C {devices/lab_pin.sym} 3109 1360 0 1 {name=l570 lab=net95}
C {devices/lab_pin.sym} 3509 1360 0 0 {name=l571 lab=cstate_3_}
C {devices/lab_pin.sym} 3589 1360 0 1 {name=l572 lab=net96}
C {devices/lab_pin.sym} 3989 1360 0 0 {name=l573 lab=_021_}
C {devices/lab_pin.sym} 4069 1360 0 1 {name=l574 lab=net97}
C {devices/lab_pin.sym} 4469 1360 0 0 {name=l575 lab=cstate_22_}
C {devices/lab_pin.sym} 4549 1360 0 1 {name=l576 lab=net98}
C {devices/lab_pin.sym} 4949 1360 0 0 {name=l577 lab=cstate_21_}
C {devices/lab_pin.sym} 5029 1360 0 1 {name=l578 lab=net99}
C {devices/lab_pin.sym} 5429 1360 0 0 {name=l579 lab=_039_}
C {devices/lab_pin.sym} 5509 1360 0 1 {name=l580 lab=net100}
C {devices/lab_pin.sym} 5909 1360 0 0 {name=l581 lab=cstate_18_}
C {devices/lab_pin.sym} 5989 1360 0 1 {name=l582 lab=net101}
C {devices/lab_pin.sym} 6389 1360 0 0 {name=l583 lab=_036_}
C {devices/lab_pin.sym} 6469 1360 0 1 {name=l584 lab=net102}
C {devices/lab_pin.sym} 6869 1360 0 0 {name=l585 lab=cstate_8_}
C {devices/lab_pin.sym} 6949 1360 0 1 {name=l586 lab=net103}
C {devices/lab_pin.sym} 7349 1360 0 0 {name=l587 lab=cstate_16_}
C {devices/lab_pin.sym} 7429 1360 0 1 {name=l588 lab=net104}
C {devices/lab_pin.sym} 7829 1360 0 0 {name=l589 lab=_035_}
C {devices/lab_pin.sym} 7909 1360 0 1 {name=l590 lab=net105}
C {devices/lab_pin.sym} 8309 1360 0 0 {name=l591 lab=cstate_28_}
C {devices/lab_pin.sym} 8389 1360 0 1 {name=l592 lab=net106}
C {devices/lab_pin.sym} 8789 1360 0 0 {name=l593 lab=_046_}
C {devices/lab_pin.sym} 8869 1360 0 1 {name=l594 lab=net107}
C {devices/lab_pin.sym} 9269 1360 0 0 {name=l595 lab=cstate_24_}
C {devices/lab_pin.sym} 9349 1360 0 1 {name=l596 lab=net108}
C {devices/lab_pin.sym} 9749 1360 0 0 {name=l597 lab=cstate_7_}
C {devices/lab_pin.sym} 9829 1360 0 1 {name=l598 lab=net109}
C {devices/lab_pin.sym} 10229 1360 0 0 {name=l599 lab=_025_}
C {devices/lab_pin.sym} 10309 1360 0 1 {name=l600 lab=net110}
C {devices/lab_pin.sym} 149 1480 0 0 {name=l601 lab=run_3_}
C {devices/lab_pin.sym} 229 1480 0 1 {name=l602 lab=net111}
C {devices/lab_pin.sym} 629 1480 0 0 {name=l603 lab=bad_1_}
C {devices/lab_pin.sym} 709 1480 0 1 {name=l604 lab=net112}
C {devices/lab_pin.sym} 1109 1480 0 0 {name=l605 lab=net18}
C {devices/lab_pin.sym} 1189 1480 0 1 {name=l606 lab=net113}
C {devices/lab_pin.sym} 1589 1480 0 0 {name=l607 lab=_007_}
C {devices/lab_pin.sym} 1669 1480 0 1 {name=l608 lab=net114}
C {devices/lab_pin.sym} 2069 1480 0 0 {name=l609 lab=zrun_5_}
C {devices/lab_pin.sym} 2149 1480 0 1 {name=l610 lab=net115}
C {devices/lab_pin.sym} 2549 1480 0 0 {name=l611 lab=run_2_}
C {devices/lab_pin.sym} 2629 1480 0 1 {name=l612 lab=net116}
C {devices/lab_pin.sym} 3029 1480 0 0 {name=l613 lab=cstate_6_}
C {devices/lab_pin.sym} 3109 1480 0 1 {name=l614 lab=net117}
C {devices/lab_pin.sym} 3509 1480 0 0 {name=l615 lab=run_4_}
C {devices/lab_pin.sym} 3589 1480 0 1 {name=l616 lab=net118}
C {devices/lab_pin.sym} 3989 1480 0 0 {name=l617 lab=net13}
C {devices/lab_pin.sym} 4069 1480 0 1 {name=l618 lab=net119}
C {devices/lab_pin.sym} 4469 1480 0 0 {name=l619 lab=_002_}
C {devices/lab_pin.sym} 4549 1480 0 1 {name=l620 lab=net120}
C {devices/lab_pin.sym} 4949 1480 0 0 {name=l621 lab=zrun_4_}
C {devices/lab_pin.sym} 5029 1480 0 1 {name=l622 lab=net121}
C {devices/lab_pin.sym} 5429 1480 0 0 {name=l623 lab=gstate_24_}
C {devices/lab_pin.sym} 5509 1480 0 1 {name=l624 lab=net122}
C {devices/lab_pin.sym} 5909 1480 0 0 {name=l625 lab=_088_}
C {devices/lab_pin.sym} 5989 1480 0 1 {name=l626 lab=net123}
C {devices/lab_pin.sym} 6389 1480 0 0 {name=l627 lab=gstate_16_}
C {devices/lab_pin.sym} 6469 1480 0 1 {name=l628 lab=net124}
C {devices/lab_pin.sym} 6869 1480 0 0 {name=l629 lab=_080_}
C {devices/lab_pin.sym} 6949 1480 0 1 {name=l630 lab=net125}
C {devices/lab_pin.sym} 7349 1480 0 0 {name=l631 lab=gstate_28_}
C {devices/lab_pin.sym} 7429 1480 0 1 {name=l632 lab=net126}
C {devices/lab_pin.sym} 7829 1480 0 0 {name=l633 lab=gstate_17_}
C {devices/lab_pin.sym} 7909 1480 0 1 {name=l634 lab=net127}
C {devices/lab_pin.sym} 8309 1480 0 0 {name=l635 lab=gstate_25_}
C {devices/lab_pin.sym} 8389 1480 0 1 {name=l636 lab=net128}
C {devices/lab_pin.sym} 8789 1480 0 0 {name=l637 lab=gstate_23_}
C {devices/lab_pin.sym} 8869 1480 0 1 {name=l638 lab=net129}
C {devices/lab_pin.sym} 9269 1480 0 0 {name=l639 lab=_087_}
C {devices/lab_pin.sym} 9349 1480 0 1 {name=l640 lab=net130}
C {devices/lab_pin.sym} 9749 1480 0 0 {name=l641 lab=gstate_22_}
C {devices/lab_pin.sym} 9829 1480 0 1 {name=l642 lab=net131}
C {devices/lab_pin.sym} 10229 1480 0 0 {name=l643 lab=_086_}
C {devices/lab_pin.sym} 10309 1480 0 1 {name=l644 lab=net132}
C {devices/lab_pin.sym} 149 1600 0 0 {name=l645 lab=gstate_9_}
C {devices/lab_pin.sym} 229 1600 0 1 {name=l646 lab=net133}
C {devices/lab_pin.sym} 629 1600 0 0 {name=l647 lab=_073_}
C {devices/lab_pin.sym} 709 1600 0 1 {name=l648 lab=net134}
C {devices/lab_pin.sym} 1109 1600 0 0 {name=l649 lab=gstate_1_}
C {devices/lab_pin.sym} 1189 1600 0 1 {name=l650 lab=net135}
C {devices/lab_pin.sym} 1589 1600 0 0 {name=l651 lab=_065_}
C {devices/lab_pin.sym} 1669 1600 0 1 {name=l652 lab=net136}
C {devices/lab_pin.sym} 2069 1600 0 0 {name=l653 lab=gstate_3_}
C {devices/lab_pin.sym} 2149 1600 0 1 {name=l654 lab=net137}
C {devices/lab_pin.sym} 2549 1600 0 0 {name=l655 lab=_067_}
C {devices/lab_pin.sym} 2629 1600 0 1 {name=l656 lab=net138}
C {devices/lab_pin.sym} 3029 1600 0 0 {name=l657 lab=gstate_20_}
C {devices/lab_pin.sym} 3109 1600 0 1 {name=l658 lab=net139}
C {devices/lab_pin.sym} 3509 1600 0 0 {name=l659 lab=gstate_18_}
C {devices/lab_pin.sym} 3589 1600 0 1 {name=l660 lab=net140}
C {devices/lab_pin.sym} 3989 1600 0 0 {name=l661 lab=bad_0_}
C {devices/lab_pin.sym} 4069 1600 0 1 {name=l662 lab=net141}
C {devices/lab_pin.sym} 4469 1600 0 0 {name=l663 lab=gstate_0_}
C {devices/lab_pin.sym} 4549 1600 0 1 {name=l664 lab=net142}
C {devices/lab_pin.sym} 4949 1600 0 0 {name=l665 lab=gstate_8_}
C {devices/lab_pin.sym} 5029 1600 0 1 {name=l666 lab=net143}
C {devices/lab_pin.sym} 5429 1600 0 0 {name=l667 lab=_072_}
C {devices/lab_pin.sym} 5509 1600 0 1 {name=l668 lab=net144}
C {devices/lab_pin.sym} 5909 1600 0 0 {name=l669 lab=gstate_2_}
C {devices/lab_pin.sym} 5989 1600 0 1 {name=l670 lab=net145}
C {devices/lab_pin.sym} 6389 1600 0 0 {name=l671 lab=gstate_4_}
C {devices/lab_pin.sym} 6469 1600 0 1 {name=l672 lab=net146}
C {devices/lab_pin.sym} 6869 1600 0 0 {name=l673 lab=gstate_19_}
C {devices/lab_pin.sym} 6949 1600 0 1 {name=l674 lab=net147}
C {devices/lab_pin.sym} 7349 1600 0 0 {name=l675 lab=gstate_21_}
C {devices/lab_pin.sym} 7429 1600 0 1 {name=l676 lab=net148}
C {devices/lab_pin.sym} 7829 1600 0 0 {name=l677 lab=gstate_29_}
C {devices/lab_pin.sym} 7909 1600 0 1 {name=l678 lab=net149}
C {devices/lab_pin.sym} 8309 1600 0 0 {name=l679 lab=gstate_26_}
C {devices/lab_pin.sym} 8389 1600 0 1 {name=l680 lab=net150}
C {devices/lab_pin.sym} 8789 1600 0 0 {name=l681 lab=gstate_7_}
C {devices/lab_pin.sym} 8869 1600 0 1 {name=l682 lab=net151}
C {devices/lab_pin.sym} 9269 1600 0 0 {name=l683 lab=gstate_10_}
C {devices/lab_pin.sym} 9349 1600 0 1 {name=l684 lab=net152}
C {devices/lab_pin.sym} 9749 1600 0 0 {name=l685 lab=gstate_12_}
C {devices/lab_pin.sym} 9829 1600 0 1 {name=l686 lab=net153}
C {devices/lab_pin.sym} 10229 1600 0 0 {name=l687 lab=gstate_15_}
C {devices/lab_pin.sym} 10309 1600 0 1 {name=l688 lab=net154}
C {devices/lab_pin.sym} 149 1720 0 0 {name=l689 lab=_079_}
C {devices/lab_pin.sym} 229 1720 0 1 {name=l690 lab=net155}
C {devices/lab_pin.sym} 629 1720 0 0 {name=l691 lab=gstate_30_}
C {devices/lab_pin.sym} 709 1720 0 1 {name=l692 lab=net156}
C {devices/lab_pin.sym} 1109 1720 0 0 {name=l693 lab=gstate_11_}
C {devices/lab_pin.sym} 1189 1720 0 1 {name=l694 lab=net157}
C {devices/lab_pin.sym} 1589 1720 0 0 {name=l695 lab=cstate_13_}
C {devices/lab_pin.sym} 1669 1720 0 1 {name=l696 lab=net158}
C {devices/lab_pin.sym} 2069 1720 0 0 {name=l697 lab=_032_}
C {devices/lab_pin.sym} 2149 1720 0 1 {name=l698 lab=net159}
C {devices/lab_pin.sym} 2549 1720 0 0 {name=l699 lab=zrun_2_}
C {devices/lab_pin.sym} 2629 1720 0 1 {name=l700 lab=net160}
C {devices/lab_pin.sym} 3029 1720 0 0 {name=l701 lab=gstate_14_}
C {devices/lab_pin.sym} 3109 1720 0 1 {name=l702 lab=net161}
C {devices/lab_pin.sym} 3509 1720 0 0 {name=l703 lab=_078_}
C {devices/lab_pin.sym} 3589 1720 0 1 {name=l704 lab=net162}
C {devices/lab_pin.sym} 3989 1720 0 0 {name=l705 lab=gstate_13_}
C {devices/lab_pin.sym} 4069 1720 0 1 {name=l706 lab=net163}
C {devices/lab_pin.sym} 4469 1720 0 0 {name=l707 lab=run_5_}
C {devices/lab_pin.sym} 4549 1720 0 1 {name=l708 lab=net164}
C {devices/lab_pin.sym} 4949 1720 0 0 {name=l709 lab=gstate_27_}
C {devices/lab_pin.sym} 5029 1720 0 1 {name=l710 lab=net165}
C {devices/lab_pin.sym} 5429 1720 0 0 {name=l711 lab=gstate_5_}
C {devices/lab_pin.sym} 5509 1720 0 1 {name=l712 lab=net166}
C {devices/lab_pin.sym} 5909 1720 0 0 {name=l713 lab=net28}
C {devices/lab_pin.sym} 5989 1720 0 1 {name=l714 lab=net167}
C {devices/lab_pin.sym} 6389 1720 0 0 {name=l715 lab=zrun_1_}
C {devices/lab_pin.sym} 6469 1720 0 1 {name=l716 lab=net168}
C {devices/lab_pin.sym} 6869 1720 0 0 {name=l717 lab=gstate_6_}
C {devices/lab_pin.sym} 6949 1720 0 1 {name=l718 lab=net169}
C {devices/lab_pin.sym} 7349 1720 0 0 {name=l719 lab=run_0_}
C {devices/lab_pin.sym} 7429 1720 0 1 {name=l720 lab=net170}
C {devices/lab_pin.sym} 7829 1720 0 0 {name=l721 lab=cstate_2_}
C {devices/lab_pin.sym} 7909 1720 0 1 {name=l722 lab=net171}
C {devices/lab_pin.sym} 8309 1720 0 0 {name=l723 lab=gstate_19_}
C {devices/lab_pin.sym} 8389 1720 0 1 {name=l724 lab=net172}
C {devices/lab_pin.sym} 8789 1720 0 0 {name=l725 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 8869 1720 0 1 {name=l726 lab=nc_clkload0_X}
C {devices/lab_pin.sym} 9269 1720 0 0 {name=l727 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 9349 1720 0 1 {name=l728 lab=nc_clkload1_X}
C {devices/lab_pin.sym} 9749 1720 0 0 {name=l729 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 9829 1720 0 1 {name=l730 lab=nc_clkload2_X}
C {devices/lab_pin.sym} 10229 1720 0 0 {name=l731 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 10309 1720 0 1 {name=l732 lab=nc_clkload3_X}
C {devices/lab_pin.sym} 149 1840 0 0 {name=l733 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 229 1840 0 1 {name=l734 lab=nc_clkload4_X}
C {devices/lab_pin.sym} 629 1840 0 0 {name=l735 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 709 1840 0 1 {name=l736 lab=nc_clkload5_X}
C {devices/lab_pin.sym} 1109 1840 0 0 {name=l737 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 1189 1840 0 1 {name=l738 lab=nc_clkload6_X}
C {devices/lab_pin.sym} 1589 1840 0 0 {name=l739 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 1669 1840 0 1 {name=l740 lab=nc_clkload7_X}
C {devices/lab_pin.sym} 2069 1840 0 0 {name=l741 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 2149 1840 0 1 {name=l742 lab=nc_clkload8_X}
C {devices/lab_pin.sym} 2549 1840 0 0 {name=l743 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 2629 1840 0 1 {name=l744 lab=nc_clkload9_X}
C {devices/lab_pin.sym} 3029 1840 0 0 {name=l745 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 3109 1840 0 1 {name=l746 lab=nc_clkload10_X}
C {devices/lab_pin.sym} 3509 1840 0 0 {name=l747 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 3589 1840 0 1 {name=l748 lab=nc_clkload11_X}
C {devices/lab_pin.sym} 3989 1840 0 0 {name=l749 lab=clknet_0_clk}
C {devices/lab_pin.sym} 4069 1840 0 1 {name=l750 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 4469 1840 0 0 {name=l751 lab=clknet_0_clk}
C {devices/lab_pin.sym} 4549 1840 0 1 {name=l752 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 4949 1840 0 0 {name=l753 lab=clknet_0_clk}
C {devices/lab_pin.sym} 5029 1840 0 1 {name=l754 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 5429 1840 0 0 {name=l755 lab=clknet_0_clk}
C {devices/lab_pin.sym} 5509 1840 0 1 {name=l756 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 5909 1840 0 0 {name=l757 lab=clknet_0_clk}
C {devices/lab_pin.sym} 5989 1840 0 1 {name=l758 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 6389 1840 0 0 {name=l759 lab=clknet_0_clk}
C {devices/lab_pin.sym} 6469 1840 0 1 {name=l760 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 6869 1840 0 0 {name=l761 lab=clknet_0_clk}
C {devices/lab_pin.sym} 6949 1840 0 1 {name=l762 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 7349 1840 0 0 {name=l763 lab=clknet_0_clk}
C {devices/lab_pin.sym} 7429 1840 0 1 {name=l764 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 7829 1840 0 0 {name=l765 lab=clknet_0_clk}
C {devices/lab_pin.sym} 7909 1840 0 1 {name=l766 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 8309 1840 0 0 {name=l767 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8389 1840 0 1 {name=l768 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 8789 1840 0 0 {name=l769 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8869 1840 0 1 {name=l770 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 9269 1840 0 0 {name=l771 lab=clknet_0_clk}
C {devices/lab_pin.sym} 9349 1840 0 1 {name=l772 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 9749 1840 0 0 {name=l773 lab=clknet_0_clk}
C {devices/lab_pin.sym} 9829 1840 0 1 {name=l774 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 10229 1840 0 0 {name=l775 lab=clknet_0_clk}
C {devices/lab_pin.sym} 10309 1840 0 1 {name=l776 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 149 1960 0 0 {name=l777 lab=clknet_0_clk}
C {devices/lab_pin.sym} 229 1960 0 1 {name=l778 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 629 1960 0 0 {name=l779 lab=clknet_0_clk}
C {devices/lab_pin.sym} 709 1960 0 1 {name=l780 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 1109 1960 0 0 {name=l781 lab=clk}
C {devices/lab_pin.sym} 1189 1960 0 1 {name=l782 lab=clknet_0_clk}
C {devices/lab_pin.sym} 149 2230 0 0 {name=l783 lab=_116_}
C {devices/lab_pin.sym} 149 2270 0 0 {name=l784 lab=_117_}
C {devices/lab_pin.sym} 149 2310 0 0 {name=l785 lab=_111_}
C {devices/lab_pin.sym} 309 2270 0 1 {name=l786 lab=_118_}
C {devices/lab_pin.sym} 629 2230 0 0 {name=l787 lab=_124_}
C {devices/lab_pin.sym} 629 2270 0 0 {name=l788 lab=_133_}
C {devices/lab_pin.sym} 629 2310 0 0 {name=l789 lab=net54}
C {devices/lab_pin.sym} 789 2270 0 1 {name=l790 lab=_207_}
C {devices/lab_pin.sym} 1109 2230 0 0 {name=l791 lab=net62}
C {devices/lab_pin.sym} 1109 2270 0 0 {name=l792 lab=_165_}
C {devices/lab_pin.sym} 1109 2310 0 0 {name=l793 lab=_167_}
C {devices/lab_pin.sym} 1269 2270 0 1 {name=l794 lab=_004_}
C {devices/lab_pin.sym} 1589 2230 0 0 {name=l795 lab=_100_}
C {devices/lab_pin.sym} 1589 2270 0 0 {name=l796 lab=_115_}
C {devices/lab_pin.sym} 1589 2310 0 0 {name=l797 lab=_095_}
C {devices/lab_pin.sym} 1749 2270 0 1 {name=l798 lab=_116_}
C {devices/lab_pin.sym} 2069 2230 0 0 {name=l799 lab=net39}
C {devices/lab_pin.sym} 2069 2270 0 0 {name=l800 lab=net22}
C {devices/lab_pin.sym} 2069 2310 0 0 {name=l801 lab=_149_}
C {devices/lab_pin.sym} 2229 2270 0 1 {name=l802 lab=_152_}
C {devices/lab_pin.sym} 2549 2230 0 0 {name=l803 lab=run_0_}
C {devices/lab_pin.sym} 2549 2270 0 0 {name=l804 lab=run_1_}
C {devices/lab_pin.sym} 2549 2310 0 0 {name=l805 lab=run_2_}
C {devices/lab_pin.sym} 2709 2270 0 1 {name=l806 lab=_197_}
C {devices/lab_pin.sym} 3029 2230 0 0 {name=l807 lab=zrun_1_}
C {devices/lab_pin.sym} 3029 2270 0 0 {name=l808 lab=zrun_0_}
C {devices/lab_pin.sym} 3029 2310 0 0 {name=l809 lab=zrun_2_}
C {devices/lab_pin.sym} 3189 2270 0 1 {name=l810 lab=_210_}
C {devices/lab_pin.sym} 3509 2230 0 0 {name=l811 lab=gstate_5_}
C {devices/lab_pin.sym} 3509 2270 0 0 {name=l812 lab=gstate_6_}
C {devices/lab_pin.sym} 3509 2310 0 0 {name=l813 lab=_105_}
C {devices/lab_pin.sym} 3669 2270 0 1 {name=l814 lab=_113_}
C {devices/lab_pin.sym} 3989 2230 0 0 {name=l815 lab=net39}
C {devices/lab_pin.sym} 3989 2270 0 0 {name=l816 lab=net84}
C {devices/lab_pin.sym} 3989 2310 0 0 {name=l817 lab=_157_}
C {devices/lab_pin.sym} 4149 2270 0 1 {name=l818 lab=_159_}
C {devices/lab_pin.sym} 4469 2230 0 0 {name=l819 lab=net84}
C {devices/lab_pin.sym} 4469 2270 0 0 {name=l820 lab=_157_}
C {devices/lab_pin.sym} 4469 2310 0 0 {name=l821 lab=_159_}
C {devices/lab_pin.sym} 4629 2270 0 1 {name=l822 lab=_015_}
C {devices/lab_pin.sym} 4949 2230 0 0 {name=l823 lab=net40}
C {devices/lab_pin.sym} 4949 2270 0 0 {name=l824 lab=net13}
C {devices/lab_pin.sym} 4949 2310 0 0 {name=l825 lab=_161_}
C {devices/lab_pin.sym} 5109 2270 0 1 {name=l826 lab=_163_}
C {devices/lab_pin.sym} 5429 2230 0 0 {name=l827 lab=net119}
C {devices/lab_pin.sym} 5429 2270 0 0 {name=l828 lab=_161_}
C {devices/lab_pin.sym} 5429 2310 0 0 {name=l829 lab=_163_}
C {devices/lab_pin.sym} 5589 2270 0 1 {name=l830 lab=_002_}
C {devices/lab_pin.sym} 5909 2230 0 0 {name=l831 lab=net119}
C {devices/lab_pin.sym} 5909 2270 0 0 {name=l832 lab=_161_}
C {devices/lab_pin.sym} 5909 2310 0 0 {name=l833 lab=_164_}
C {devices/lab_pin.sym} 6069 2270 0 1 {name=l834 lab=_166_}
C {devices/lab_pin.sym} 6389 2230 0 0 {name=l835 lab=_127_}
C {devices/lab_pin.sym} 6389 2270 0 0 {name=l836 lab=_128_}
C {devices/lab_pin.sym} 6389 2310 0 0 {name=l837 lab=_129_}
C {devices/lab_pin.sym} 6389 2350 0 0 {name=l838 lab=net9}
C {devices/lab_pin.sym} 6549 2290 0 1 {name=l839 lab=_131_}
C {devices/lab_pin.sym} 6869 2230 0 0 {name=l840 lab=net12}
C {devices/lab_pin.sym} 6869 2270 0 0 {name=l841 lab=net39}
C {devices/lab_pin.sym} 6869 2310 0 0 {name=l842 lab=_000_}
C {devices/lab_pin.sym} 6869 2350 0 0 {name=l843 lab=_142_}
C {devices/lab_pin.sym} 7029 2290 0 1 {name=l844 lab=_144_}
C {devices/lab_pin.sym} 7349 2230 0 0 {name=l845 lab=net20}
C {devices/lab_pin.sym} 7349 2270 0 0 {name=l846 lab=_143_}
C {devices/lab_pin.sym} 7349 2310 0 0 {name=l847 lab=_145_}
C {devices/lab_pin.sym} 7349 2350 0 0 {name=l848 lab=_148_}
C {devices/lab_pin.sym} 7509 2290 0 1 {name=l849 lab=_150_}
C {devices/lab_pin.sym} 7829 2230 0 0 {name=l850 lab=net26}
C {devices/lab_pin.sym} 7829 2270 0 0 {name=l851 lab=_154_}
C {devices/lab_pin.sym} 7829 2310 0 0 {name=l852 lab=_156_}
C {devices/lab_pin.sym} 7829 2350 0 0 {name=l853 lab=_160_}
C {devices/lab_pin.sym} 7989 2290 0 1 {name=l854 lab=_162_}
C {devices/lab_pin.sym} 8309 2230 0 0 {name=l855 lab=zrun_1_}
C {devices/lab_pin.sym} 8309 2270 0 0 {name=l856 lab=zrun_0_}
C {devices/lab_pin.sym} 8309 2310 0 0 {name=l857 lab=zrun_2_}
C {devices/lab_pin.sym} 8309 2350 0 0 {name=l858 lab=zrun_3_}
C {devices/lab_pin.sym} 8469 2290 0 1 {name=l859 lab=_211_}
C {devices/lab_pin.sym} 8789 2230 0 0 {name=l860 lab=net56}
C {devices/lab_pin.sym} 8789 2270 0 0 {name=l861 lab=_182_}
C {devices/lab_pin.sym} 8789 2310 0 0 {name=l862 lab=_187_}
C {devices/lab_pin.sym} 8789 2350 0 0 {name=l863 lab=_000_}
C {devices/lab_pin.sym} 8949 2290 0 1 {name=l864 lab=_188_}
C {devices/lab_pin.sym} 9269 2230 0 0 {name=l865 lab=net22}
C {devices/lab_pin.sym} 9269 2270 0 0 {name=l866 lab=_149_}
C {devices/lab_pin.sym} 9269 2310 0 0 {name=l867 lab=_153_}
C {devices/lab_pin.sym} 9269 2350 0 0 {name=l868 lab=net24}
C {devices/lab_pin.sym} 9269 2390 0 0 {name=l869 lab=net39}
C {devices/lab_pin.sym} 9429 2310 0 1 {name=l870 lab=_155_}
C {devices/lab_pin.sym} 9749 2230 0 0 {name=l871 lab=net13}
C {devices/lab_pin.sym} 9749 2270 0 0 {name=l872 lab=_161_}
C {devices/lab_pin.sym} 9749 2310 0 0 {name=l873 lab=_164_}
C {devices/lab_pin.sym} 9749 2350 0 0 {name=l874 lab=net15}
C {devices/lab_pin.sym} 9749 2390 0 0 {name=l875 lab=net40}
C {devices/lab_pin.sym} 9909 2310 0 1 {name=l876 lab=_167_}
C {devices/lab_pin.sym} 10229 2230 0 0 {name=l877 lab=net17}
C {devices/lab_pin.sym} 10229 2270 0 0 {name=l878 lab=_139_}
C {devices/lab_pin.sym} 10229 2310 0 0 {name=l879 lab=_161_}
C {devices/lab_pin.sym} 10229 2350 0 0 {name=l880 lab=net113}
C {devices/lab_pin.sym} 10229 2390 0 0 {name=l881 lab=net40}
C {devices/lab_pin.sym} 10389 2310 0 1 {name=l882 lab=_007_}
C {devices/lab_pin.sym} 149 2490 0 0 {name=l883 lab=_000_}
C {devices/lab_pin.sym} 149 2530 0 0 {name=l884 lab=_189_}
C {devices/lab_pin.sym} 149 2570 0 0 {name=l885 lab=_205_}
C {devices/lab_pin.sym} 149 2610 0 0 {name=l886 lab=_188_}
C {devices/lab_pin.sym} 149 2650 0 0 {name=l887 lab=net112}
C {devices/lab_pin.sym} 309 2570 0 1 {name=l888 lab=_056_}
C {devices/lab_pin.sym} 629 2490 0 0 {name=l889 lab=_119_}
C {devices/lab_pin.sym} 629 2530 0 0 {name=l890 lab=_208_}
C {devices/lab_pin.sym} 629 2570 0 0 {name=l891 lab=_209_}
C {devices/lab_pin.sym} 629 2610 0 0 {name=l892 lab=_207_}
C {devices/lab_pin.sym} 629 2650 0 0 {name=l893 lab=net168}
C {devices/lab_pin.sym} 789 2570 0 1 {name=l894 lab=_059_}
C {devices/lab_pin.sym} 1109 2490 0 0 {name=l895 lab=_120_}
C {devices/lab_pin.sym} 1109 2530 0 0 {name=l896 lab=_208_}
C {devices/lab_pin.sym} 1109 2570 0 0 {name=l897 lab=_210_}
C {devices/lab_pin.sym} 1109 2610 0 0 {name=l898 lab=_207_}
C {devices/lab_pin.sym} 1109 2650 0 0 {name=l899 lab=net160}
C {devices/lab_pin.sym} 1269 2570 0 1 {name=l900 lab=_060_}
C {devices/lab_pin.sym} 1589 2490 0 0 {name=l901 lab=_122_}
C {devices/lab_pin.sym} 1589 2530 0 0 {name=l902 lab=_208_}
C {devices/lab_pin.sym} 1589 2570 0 0 {name=l903 lab=_211_}
C {devices/lab_pin.sym} 1589 2610 0 0 {name=l904 lab=_207_}
C {devices/lab_pin.sym} 1589 2650 0 0 {name=l905 lab=net93}
C {devices/lab_pin.sym} 1749 2570 0 1 {name=l906 lab=_061_}
C {devices/lab_pin.sym} 2069 2490 0 0 {name=l907 lab=_123_}
C {devices/lab_pin.sym} 2069 2530 0 0 {name=l908 lab=_208_}
C {devices/lab_pin.sym} 2069 2570 0 0 {name=l909 lab=_212_}
C {devices/lab_pin.sym} 2069 2610 0 0 {name=l910 lab=_207_}
C {devices/lab_pin.sym} 2069 2650 0 0 {name=l911 lab=net121}
C {devices/lab_pin.sym} 2229 2570 0 1 {name=l912 lab=_062_}
C {devices/lab_pin.sym} 2549 2490 0 0 {name=l913 lab=net13}
C {devices/lab_pin.sym} 2549 2530 0 0 {name=l914 lab=net15}
C {devices/lab_pin.sym} 2549 2570 0 0 {name=l915 lab=_161_}
C {devices/lab_pin.sym} 2549 2610 0 0 {name=l916 lab=_164_}
C {devices/lab_pin.sym} 2549 2640 0 0 {name=l917 lab=_169_}
C {devices/lab_pin.sym} 2709 2570 0 1 {name=l918 lab=_170_}
C {devices/lab_pin.sym} 3029 2490 0 0 {name=l919 lab=net59}
C {devices/lab_pin.sym} 3029 2530 0 0 {name=l920 lab=_136_}
C {devices/lab_pin.sym} 3029 2570 0 0 {name=l921 lab=_182_}
C {devices/lab_pin.sym} 3029 2610 0 0 {name=l922 lab=_187_}
C {devices/lab_pin.sym} 3029 2640 0 0 {name=l923 lab=_190_}
C {devices/lab_pin.sym} 3189 2570 0 1 {name=l924 lab=_017_}
C {devices/lab_pin.sym} 3509 2490 0 0 {name=l925 lab=net56}
C {devices/lab_pin.sym} 3509 2530 0 0 {name=l926 lab=_183_}
C {devices/lab_pin.sym} 3509 2570 0 0 {name=l927 lab=_191_}
C {devices/lab_pin.sym} 3509 2610 0 0 {name=l928 lab=_193_}
C {devices/lab_pin.sym} 3509 2640 0 0 {name=l929 lab=_196_}
C {devices/lab_pin.sym} 3669 2570 0 1 {name=l930 lab=_050_}
C {devices/lab_pin.sym} 3989 2490 0 0 {name=l931 lab=_095_}
C {devices/lab_pin.sym} 3989 2530 0 0 {name=l932 lab=_131_}
C {devices/lab_pin.sym} 3989 2570 0 0 {name=l933 lab=_130_}
C {devices/lab_pin.sym} 3989 2610 0 0 {name=l934 lab=_124_}
C {devices/lab_pin.sym} 4149 2550 0 1 {name=l935 lab=_132_}
C {devices/lab_pin.sym} 4469 2490 0 0 {name=l936 lab=cstate_5_}
C {devices/lab_pin.sym} 4469 2530 0 0 {name=l937 lab=cstate_6_}
C {devices/lab_pin.sym} 4469 2570 0 0 {name=l938 lab=net10}
C {devices/lab_pin.sym} 4469 2610 0 0 {name=l939 lab=net9}
C {devices/lab_pin.sym} 4629 2550 0 1 {name=l940 lab=_128_}
C {devices/lab_pin.sym} 4949 2490 0 0 {name=l941 lab=net10}
C {devices/lab_pin.sym} 4949 2530 0 0 {name=l942 lab=_104_}
C {devices/lab_pin.sym} 4949 2570 0 0 {name=l943 lab=_105_}
C {devices/lab_pin.sym} 4949 2610 0 0 {name=l944 lab=_108_}
C {devices/lab_pin.sym} 4949 2650 0 0 {name=l945 lab=_110_}
C {devices/lab_pin.sym} 5109 2570 0 1 {name=l946 lab=_111_}
C {devices/lab_pin.sym} 5429 2490 0 0 {name=l947 lab=net9}
C {devices/lab_pin.sym} 5429 2530 0 0 {name=l948 lab=_107_}
C {devices/lab_pin.sym} 5429 2570 0 0 {name=l949 lab=_112_}
C {devices/lab_pin.sym} 5429 2610 0 0 {name=l950 lab=_114_}
C {devices/lab_pin.sym} 5429 2650 0 0 {name=l951 lab=net10}
C {devices/lab_pin.sym} 5589 2570 0 1 {name=l952 lab=_117_}
C {devices/lab_pin.sym} 5909 2490 0 0 {name=l953 lab=net56}
C {devices/lab_pin.sym} 5909 2530 0 0 {name=l954 lab=net30}
C {devices/lab_pin.sym} 6029 2510 0 1 {name=l955 lab=_000_}
C {devices/lab_pin.sym} 6389 2490 0 0 {name=l956 lab=net39}
C {devices/lab_pin.sym} 6389 2530 0 0 {name=l957 lab=net19}
C {devices/lab_pin.sym} 6509 2510 0 1 {name=l958 lab=_145_}
C {devices/lab_pin.sym} 6869 2490 0 0 {name=l959 lab=net39}
C {devices/lab_pin.sym} 6869 2530 0 0 {name=l960 lab=net21}
C {devices/lab_pin.sym} 6989 2510 0 1 {name=l961 lab=_148_}
C {devices/lab_pin.sym} 7349 2490 0 0 {name=l962 lab=_151_}
C {devices/lab_pin.sym} 7349 2530 0 0 {name=l963 lab=_152_}
C {devices/lab_pin.sym} 7469 2510 0 1 {name=l964 lab=_011_}
C {devices/lab_pin.sym} 7829 2490 0 0 {name=l965 lab=net39}
C {devices/lab_pin.sym} 7829 2530 0 0 {name=l966 lab=net23}
C {devices/lab_pin.sym} 7949 2510 0 1 {name=l967 lab=_153_}
C {devices/lab_pin.sym} 8309 2490 0 0 {name=l968 lab=net39}
C {devices/lab_pin.sym} 8309 2530 0 0 {name=l969 lab=net25}
C {devices/lab_pin.sym} 8429 2510 0 1 {name=l970 lab=_156_}
C {devices/lab_pin.sym} 8789 2490 0 0 {name=l971 lab=_154_}
C {devices/lab_pin.sym} 8789 2530 0 0 {name=l972 lab=_156_}
C {devices/lab_pin.sym} 8909 2510 0 1 {name=l973 lab=_157_}
C {devices/lab_pin.sym} 9269 2490 0 0 {name=l974 lab=net39}
C {devices/lab_pin.sym} 9269 2530 0 0 {name=l975 lab=net27}
C {devices/lab_pin.sym} 9389 2510 0 1 {name=l976 lab=_160_}
C {devices/lab_pin.sym} 9749 2490 0 0 {name=l977 lab=net40}
C {devices/lab_pin.sym} 9749 2530 0 0 {name=l978 lab=net14}
C {devices/lab_pin.sym} 9869 2510 0 1 {name=l979 lab=_164_}
C {devices/lab_pin.sym} 10229 2490 0 0 {name=l980 lab=net40}
C {devices/lab_pin.sym} 10229 2530 0 0 {name=l981 lab=net16}
C {devices/lab_pin.sym} 10349 2510 0 1 {name=l982 lab=_169_}
C {devices/lab_pin.sym} 149 2750 0 0 {name=l983 lab=_168_}
C {devices/lab_pin.sym} 149 2790 0 0 {name=l984 lab=_170_}
C {devices/lab_pin.sym} 269 2770 0 1 {name=l985 lab=_005_}
C {devices/lab_pin.sym} 629 2750 0 0 {name=l986 lab=run_3_}
C {devices/lab_pin.sym} 629 2790 0 0 {name=l987 lab=_184_}
C {devices/lab_pin.sym} 749 2770 0 1 {name=l988 lab=_185_}
C {devices/lab_pin.sym} 1109 2750 0 0 {name=l989 lab=_136_}
C {devices/lab_pin.sym} 1109 2790 0 0 {name=l990 lab=_182_}
C {devices/lab_pin.sym} 1229 2770 0 1 {name=l991 lab=_191_}
C {devices/lab_pin.sym} 1589 2750 0 0 {name=l992 lab=run_5_}
C {devices/lab_pin.sym} 1589 2790 0 0 {name=l993 lab=_186_}
C {devices/lab_pin.sym} 1709 2770 0 1 {name=l994 lab=_203_}
C {devices/lab_pin.sym} 2069 2750 0 0 {name=l995 lab=net30}
C {devices/lab_pin.sym} 2069 2790 0 0 {name=l996 lab=_189_}
C {devices/lab_pin.sym} 2189 2770 0 1 {name=l997 lab=_206_}
C {devices/lab_pin.sym} 2549 2750 0 0 {name=l998 lab=_143_}
C {devices/lab_pin.sym} 2549 2790 0 0 {name=l999 lab=_144_}
C {devices/lab_pin.sym} 2669 2770 0 1 {name=l1000 lab=_001_}
C {devices/lab_pin.sym} 3029 2750 0 0 {name=l1001 lab=_149_}
C {devices/lab_pin.sym} 3029 2790 0 0 {name=l1002 lab=_150_}
C {devices/lab_pin.sym} 3149 2770 0 1 {name=l1003 lab=_010_}
C {devices/lab_pin.sym} 3509 2750 0 0 {name=l1004 lab=_154_}
C {devices/lab_pin.sym} 3509 2790 0 0 {name=l1005 lab=_155_}
C {devices/lab_pin.sym} 3629 2770 0 1 {name=l1006 lab=_013_}
C {devices/lab_pin.sym} 3989 2750 0 0 {name=l1007 lab=_161_}
C {devices/lab_pin.sym} 3989 2790 0 0 {name=l1008 lab=_162_}
C {devices/lab_pin.sym} 4109 2770 0 1 {name=l1009 lab=_016_}
C {devices/lab_pin.sym} 4469 2750 0 0 {name=l1010 lab=net56}
C {devices/lab_pin.sym} 4469 2790 0 0 {name=l1011 lab=run_1_}
C {devices/lab_pin.sym} 4589 2770 0 1 {name=l1012 lab=_196_}
C {devices/lab_pin.sym} 4949 2750 0 0 {name=l1013 lab=zrun_4_}
C {devices/lab_pin.sym} 4949 2790 0 0 {name=l1014 lab=zrun_5_}
C {devices/lab_pin.sym} 4949 2830 0 0 {name=l1015 lab=_121_}
C {devices/lab_pin.sym} 5069 2790 0 1 {name=l1016 lab=_124_}
C {devices/lab_pin.sym} 5429 2750 0 0 {name=l1017 lab=net10}
C {devices/lab_pin.sym} 5429 2790 0 0 {name=l1018 lab=_125_}
C {devices/lab_pin.sym} 5429 2830 0 0 {name=l1019 lab=_126_}
C {devices/lab_pin.sym} 5549 2790 0 1 {name=l1020 lab=_130_}
C {devices/lab_pin.sym} 5909 2750 0 0 {name=l1021 lab=net39}
C {devices/lab_pin.sym} 5909 2790 0 0 {name=l1022 lab=net28}
C {devices/lab_pin.sym} 5909 2830 0 0 {name=l1023 lab=_141_}
C {devices/lab_pin.sym} 6029 2790 0 1 {name=l1024 lab=_142_}
C {devices/lab_pin.sym} 6389 2750 0 0 {name=l1025 lab=net13}
C {devices/lab_pin.sym} 6389 2790 0 0 {name=l1026 lab=_161_}
C {devices/lab_pin.sym} 6389 2830 0 0 {name=l1027 lab=_164_}
C {devices/lab_pin.sym} 6509 2790 0 1 {name=l1028 lab=_165_}
C {devices/lab_pin.sym} 6869 2750 0 0 {name=l1029 lab=run_0_}
C {devices/lab_pin.sym} 6869 2790 0 0 {name=l1030 lab=run_1_}
C {devices/lab_pin.sym} 6869 2830 0 0 {name=l1031 lab=run_2_}
C {devices/lab_pin.sym} 6989 2790 0 1 {name=l1032 lab=_184_}
C {devices/lab_pin.sym} 7349 2750 0 0 {name=l1033 lab=_186_}
C {devices/lab_pin.sym} 7349 2790 0 0 {name=l1034 lab=_191_}
C {devices/lab_pin.sym} 7349 2830 0 0 {name=l1035 lab=_201_}
C {devices/lab_pin.sym} 7469 2790 0 1 {name=l1036 lab=_202_}
C {devices/lab_pin.sym} 7829 2750 0 0 {name=l1037 lab=zrun_4_}
C {devices/lab_pin.sym} 7829 2790 0 0 {name=l1038 lab=net54}
C {devices/lab_pin.sym} 7829 2830 0 0 {name=l1039 lab=_121_}
C {devices/lab_pin.sym} 7949 2790 0 1 {name=l1040 lab=_213_}
C {devices/lab_pin.sym} 8309 2750 0 0 {name=l1041 lab=_184_}
C {devices/lab_pin.sym} 8309 2790 0 0 {name=l1042 lab=_191_}
C {devices/lab_pin.sym} 8309 2830 0 0 {name=l1043 lab=_197_}
C {devices/lab_pin.sym} 8429 2790 0 1 {name=l1044 lab=_198_}
C {devices/lab_pin.sym} 8789 2750 0 0 {name=l1045 lab=_185_}
C {devices/lab_pin.sym} 8789 2790 0 0 {name=l1046 lab=_191_}
C {devices/lab_pin.sym} 8789 2830 0 0 {name=l1047 lab=_199_}
C {devices/lab_pin.sym} 8909 2790 0 1 {name=l1048 lab=_200_}
C {devices/lab_pin.sym} 9269 2750 0 0 {name=l1049 lab=_124_}
C {devices/lab_pin.sym} 9269 2790 0 0 {name=l1050 lab=_133_}
C {devices/lab_pin.sym} 9269 2830 0 0 {name=l1051 lab=net55}
C {devices/lab_pin.sym} 9389 2790 0 1 {name=l1052 lab=_208_}
C {devices/lab_pin.sym} 9749 2750 0 0 {name=l1053 lab=zrun_1_}
C {devices/lab_pin.sym} 9749 2790 0 0 {name=l1054 lab=zrun_0_}
C {devices/lab_pin.sym} 9749 2830 0 0 {name=l1055 lab=zrun_2_}
C {devices/lab_pin.sym} 9749 2870 0 0 {name=l1056 lab=zrun_3_}
C {devices/lab_pin.sym} 9869 2810 0 1 {name=l1057 lab=_121_}
C {devices/lab_pin.sym} 10229 2750 0 0 {name=l1058 lab=net12}
C {devices/lab_pin.sym} 10229 2790 0 0 {name=l1059 lab=net19}
C {devices/lab_pin.sym} 10229 2830 0 0 {name=l1060 lab=net21}
C {devices/lab_pin.sym} 10229 2870 0 0 {name=l1061 lab=net20}
C {devices/lab_pin.sym} 10349 2810 0 1 {name=l1062 lab=_137_}
C {devices/lab_pin.sym} 149 3010 0 0 {name=l1063 lab=net23}
C {devices/lab_pin.sym} 149 3050 0 0 {name=l1064 lab=net22}
C {devices/lab_pin.sym} 149 3090 0 0 {name=l1065 lab=net24}
C {devices/lab_pin.sym} 149 3130 0 0 {name=l1066 lab=_137_}
C {devices/lab_pin.sym} 269 3070 0 1 {name=l1067 lab=_138_}
C {devices/lab_pin.sym} 629 3010 0 0 {name=l1068 lab=net13}
C {devices/lab_pin.sym} 629 3050 0 0 {name=l1069 lab=net14}
C {devices/lab_pin.sym} 629 3090 0 0 {name=l1070 lab=net15}
C {devices/lab_pin.sym} 629 3130 0 0 {name=l1071 lab=net16}
C {devices/lab_pin.sym} 749 3070 0 1 {name=l1072 lab=_139_}
C {devices/lab_pin.sym} 1109 3010 0 0 {name=l1073 lab=net25}
C {devices/lab_pin.sym} 1109 3050 0 0 {name=l1074 lab=net26}
C {devices/lab_pin.sym} 1109 3090 0 0 {name=l1075 lab=net17}
C {devices/lab_pin.sym} 1109 3130 0 0 {name=l1076 lab=_139_}
C {devices/lab_pin.sym} 1229 3070 0 1 {name=l1077 lab=_140_}
C {devices/lab_pin.sym} 1589 3010 0 0 {name=l1078 lab=net56}
C {devices/lab_pin.sym} 1589 3050 0 0 {name=l1079 lab=net12}
C {devices/lab_pin.sym} 1589 3090 0 0 {name=l1080 lab=net30}
C {devices/lab_pin.sym} 1589 3130 0 0 {name=l1081 lab=_142_}
C {devices/lab_pin.sym} 1709 3070 0 1 {name=l1082 lab=_143_}
C {devices/lab_pin.sym} 2069 3010 0 0 {name=l1083 lab=net20}
C {devices/lab_pin.sym} 2069 3050 0 0 {name=l1084 lab=_143_}
C {devices/lab_pin.sym} 2069 3090 0 0 {name=l1085 lab=_145_}
C {devices/lab_pin.sym} 2069 3130 0 0 {name=l1086 lab=_148_}
C {devices/lab_pin.sym} 2189 3070 0 1 {name=l1087 lab=_149_}
C {devices/lab_pin.sym} 2549 3010 0 0 {name=l1088 lab=net56}
C {devices/lab_pin.sym} 2549 3050 0 0 {name=l1089 lab=net30}
C {devices/lab_pin.sym} 2549 3090 0 0 {name=l1090 lab=_138_}
C {devices/lab_pin.sym} 2549 3130 0 0 {name=l1091 lab=_142_}
C {devices/lab_pin.sym} 2669 3070 0 1 {name=l1092 lab=_154_}
C {devices/lab_pin.sym} 3029 3010 0 0 {name=l1093 lab=net26}
C {devices/lab_pin.sym} 3029 3050 0 0 {name=l1094 lab=_154_}
C {devices/lab_pin.sym} 3029 3090 0 0 {name=l1095 lab=_156_}
C {devices/lab_pin.sym} 3029 3130 0 0 {name=l1096 lab=_160_}
C {devices/lab_pin.sym} 3149 3070 0 1 {name=l1097 lab=_161_}
C {devices/lab_pin.sym} 3509 3020 0 0 {name=l1098 lab=net10}
C {devices/lab_pin.sym} 3589 3020 0 1 {name=l1099 lab=_095_}
C {devices/lab_pin.sym} 3989 3020 0 0 {name=l1100 lab=net1}
C {devices/lab_pin.sym} 4069 3020 0 1 {name=l1101 lab=_096_}
C {devices/lab_pin.sym} 4469 3020 0 0 {name=l1102 lab=net20}
C {devices/lab_pin.sym} 4549 3020 0 1 {name=l1103 lab=_097_}
C {devices/lab_pin.sym} 4949 3020 0 0 {name=l1104 lab=net17}
C {devices/lab_pin.sym} 5029 3020 0 1 {name=l1105 lab=_098_}
C {devices/lab_pin.sym} 5429 3020 0 0 {name=l1106 lab=_121_}
C {devices/lab_pin.sym} 5509 3020 0 1 {name=l1107 lab=_122_}
C {devices/lab_pin.sym} 5909 3020 0 0 {name=l1108 lab=net30}
C {devices/lab_pin.sym} 5989 3020 0 1 {name=l1109 lab=_136_}
C {devices/lab_pin.sym} 6389 3010 0 0 {name=l1110 lab=_097_}
C {devices/lab_pin.sym} 6389 3050 0 0 {name=l1111 lab=_147_}
C {devices/lab_pin.sym} 6389 3090 1 0 {name=l1112 lab=_146_}
C {devices/lab_pin.sym} 6469 3030 0 1 {name=l1113 lab=_009_}
C {devices/lab_pin.sym} 6869 3010 0 0 {name=l1114 lab=_098_}
C {devices/lab_pin.sym} 6869 3050 0 0 {name=l1115 lab=_171_}
C {devices/lab_pin.sym} 6869 3090 1 0 {name=l1116 lab=_168_}
C {devices/lab_pin.sym} 6949 3030 0 1 {name=l1117 lab=_006_}
C {devices/lab_pin.sym} 7349 3010 0 0 {name=l1118 lab=net76}
C {devices/lab_pin.sym} 7349 3050 0 0 {name=l1119 lab=_134_}
C {devices/lab_pin.sym} 7349 3090 1 0 {name=l1120 lab=net54}
C {devices/lab_pin.sym} 7429 3030 0 1 {name=l1121 lab=_018_}
C {devices/lab_pin.sym} 7829 3010 0 0 {name=l1122 lab=net66}
C {devices/lab_pin.sym} 7829 3050 0 0 {name=l1123 lab=net76}
C {devices/lab_pin.sym} 7829 3090 1 0 {name=l1124 lab=net54}
C {devices/lab_pin.sym} 7909 3030 0 1 {name=l1125 lab=_019_}
C {devices/lab_pin.sym} 8309 3010 0 0 {name=l1126 lab=net171}
C {devices/lab_pin.sym} 8309 3050 0 0 {name=l1127 lab=net66}
C {devices/lab_pin.sym} 8309 3090 1 0 {name=l1128 lab=net54}
C {devices/lab_pin.sym} 8389 3030 0 1 {name=l1129 lab=_020_}
C {devices/lab_pin.sym} 8789 3010 0 0 {name=l1130 lab=net96}
C {devices/lab_pin.sym} 8789 3050 0 0 {name=l1131 lab=cstate_2_}
C {devices/lab_pin.sym} 8789 3090 1 0 {name=l1132 lab=net54}
C {devices/lab_pin.sym} 8869 3030 0 1 {name=l1133 lab=_021_}
C {devices/lab_pin.sym} 9269 3010 0 0 {name=l1134 lab=net91}
C {devices/lab_pin.sym} 9269 3050 0 0 {name=l1135 lab=cstate_3_}
C {devices/lab_pin.sym} 9269 3090 1 0 {name=l1136 lab=net54}
C {devices/lab_pin.sym} 9349 3030 0 1 {name=l1137 lab=_022_}
C {devices/lab_pin.sym} 9749 3010 0 0 {name=l1138 lab=net94}
C {devices/lab_pin.sym} 9749 3050 0 0 {name=l1139 lab=net91}
C {devices/lab_pin.sym} 9749 3090 1 0 {name=l1140 lab=net54}
C {devices/lab_pin.sym} 9829 3030 0 1 {name=l1141 lab=_023_}
C {devices/lab_pin.sym} 10229 3010 0 0 {name=l1142 lab=net117}
C {devices/lab_pin.sym} 10229 3050 0 0 {name=l1143 lab=net94}
C {devices/lab_pin.sym} 10229 3090 1 0 {name=l1144 lab=net54}
C {devices/lab_pin.sym} 10309 3030 0 1 {name=l1145 lab=_024_}
C {devices/lab_pin.sym} 149 3270 0 0 {name=l1146 lab=net109}
C {devices/lab_pin.sym} 149 3310 0 0 {name=l1147 lab=cstate_6_}
C {devices/lab_pin.sym} 149 3350 1 0 {name=l1148 lab=net55}
C {devices/lab_pin.sym} 229 3290 0 1 {name=l1149 lab=_025_}
C {devices/lab_pin.sym} 629 3270 0 0 {name=l1150 lab=net103}
C {devices/lab_pin.sym} 629 3310 0 0 {name=l1151 lab=net109}
C {devices/lab_pin.sym} 629 3350 1 0 {name=l1152 lab=net55}
C {devices/lab_pin.sym} 709 3290 0 1 {name=l1153 lab=_026_}
C {devices/lab_pin.sym} 1109 3270 0 0 {name=l1154 lab=net82}
C {devices/lab_pin.sym} 1109 3310 0 0 {name=l1155 lab=net103}
C {devices/lab_pin.sym} 1109 3350 1 0 {name=l1156 lab=net56}
C {devices/lab_pin.sym} 1189 3290 0 1 {name=l1157 lab=_027_}
C {devices/lab_pin.sym} 1589 3270 0 0 {name=l1158 lab=net64}
C {devices/lab_pin.sym} 1589 3310 0 0 {name=l1159 lab=net82}
C {devices/lab_pin.sym} 1589 3350 1 0 {name=l1160 lab=net56}
C {devices/lab_pin.sym} 1669 3290 0 1 {name=l1161 lab=_028_}
C {devices/lab_pin.sym} 2069 3270 0 0 {name=l1162 lab=cstate_11_}
C {devices/lab_pin.sym} 2069 3310 0 0 {name=l1163 lab=net64}
C {devices/lab_pin.sym} 2069 3350 1 0 {name=l1164 lab=net57}
C {devices/lab_pin.sym} 2149 3290 0 1 {name=l1165 lab=_029_}
C {devices/lab_pin.sym} 2549 3270 0 0 {name=l1166 lab=net70}
C {devices/lab_pin.sym} 2549 3310 0 0 {name=l1167 lab=net74}
C {devices/lab_pin.sym} 2549 3350 1 0 {name=l1168 lab=net57}
C {devices/lab_pin.sym} 2629 3290 0 1 {name=l1169 lab=_030_}
C {devices/lab_pin.sym} 3029 3270 0 0 {name=l1170 lab=cstate_13_}
C {devices/lab_pin.sym} 3029 3310 0 0 {name=l1171 lab=net70}
C {devices/lab_pin.sym} 3029 3350 1 0 {name=l1172 lab=net57}
C {devices/lab_pin.sym} 3109 3290 0 1 {name=l1173 lab=_031_}
C {devices/lab_pin.sym} 3509 3270 0 0 {name=l1174 lab=cstate_14_}
C {devices/lab_pin.sym} 3509 3310 0 0 {name=l1175 lab=net158}
C {devices/lab_pin.sym} 3509 3350 1 0 {name=l1176 lab=net55}
C {devices/lab_pin.sym} 3589 3290 0 1 {name=l1177 lab=_032_}
C {devices/lab_pin.sym} 3989 3270 0 0 {name=l1178 lab=net89}
C {devices/lab_pin.sym} 3989 3310 0 0 {name=l1179 lab=cstate_14_}
C {devices/lab_pin.sym} 3989 3350 1 0 {name=l1180 lab=net55}
C {devices/lab_pin.sym} 4069 3290 0 1 {name=l1181 lab=_033_}
C {devices/lab_pin.sym} 4469 3270 0 0 {name=l1182 lab=net104}
C {devices/lab_pin.sym} 4469 3310 0 0 {name=l1183 lab=net89}
C {devices/lab_pin.sym} 4469 3350 1 0 {name=l1184 lab=net55}
C {devices/lab_pin.sym} 4549 3290 0 1 {name=l1185 lab=_034_}
C {devices/lab_pin.sym} 4949 3270 0 0 {name=l1186 lab=cstate_17_}
C {devices/lab_pin.sym} 4949 3310 0 0 {name=l1187 lab=net104}
C {devices/lab_pin.sym} 4949 3350 1 0 {name=l1188 lab=net55}
C {devices/lab_pin.sym} 5029 3290 0 1 {name=l1189 lab=_035_}
C {devices/lab_pin.sym} 5429 3270 0 0 {name=l1190 lab=net101}
C {devices/lab_pin.sym} 5429 3310 0 0 {name=l1191 lab=cstate_17_}
C {devices/lab_pin.sym} 5429 3350 1 0 {name=l1192 lab=net55}
C {devices/lab_pin.sym} 5509 3290 0 1 {name=l1193 lab=_036_}
C {devices/lab_pin.sym} 5909 3270 0 0 {name=l1194 lab=net68}
C {devices/lab_pin.sym} 5909 3310 0 0 {name=l1195 lab=net101}
C {devices/lab_pin.sym} 5909 3350 1 0 {name=l1196 lab=net55}
C {devices/lab_pin.sym} 5989 3290 0 1 {name=l1197 lab=_037_}
C {devices/lab_pin.sym} 6389 3270 0 0 {name=l1198 lab=cstate_20_}
C {devices/lab_pin.sym} 6389 3310 0 0 {name=l1199 lab=net68}
C {devices/lab_pin.sym} 6389 3350 1 0 {name=l1200 lab=net57}
C {devices/lab_pin.sym} 6469 3290 0 1 {name=l1201 lab=_038_}
C {devices/lab_pin.sym} 6869 3270 0 0 {name=l1202 lab=net99}
C {devices/lab_pin.sym} 6869 3310 0 0 {name=l1203 lab=cstate_20_}
C {devices/lab_pin.sym} 6869 3350 1 0 {name=l1204 lab=net57}
C {devices/lab_pin.sym} 6949 3290 0 1 {name=l1205 lab=_039_}
C {devices/lab_pin.sym} 7349 3270 0 0 {name=l1206 lab=net87}
C {devices/lab_pin.sym} 7349 3310 0 0 {name=l1207 lab=cstate_21_}
C {devices/lab_pin.sym} 7349 3350 1 0 {name=l1208 lab=net57}
C {devices/lab_pin.sym} 7429 3290 0 1 {name=l1209 lab=_040_}
C {devices/lab_pin.sym} 7829 3270 0 0 {name=l1210 lab=net85}
C {devices/lab_pin.sym} 7829 3310 0 0 {name=l1211 lab=net87}
C {devices/lab_pin.sym} 7829 3350 1 0 {name=l1212 lab=net57}
C {devices/lab_pin.sym} 7909 3290 0 1 {name=l1213 lab=_041_}
C {devices/lab_pin.sym} 8309 3270 0 0 {name=l1214 lab=cstate_24_}
C {devices/lab_pin.sym} 8309 3310 0 0 {name=l1215 lab=net85}
C {devices/lab_pin.sym} 8309 3350 1 0 {name=l1216 lab=net58}
C {devices/lab_pin.sym} 8389 3290 0 1 {name=l1217 lab=_042_}
C {devices/lab_pin.sym} 8789 3270 0 0 {name=l1218 lab=net72}
C {devices/lab_pin.sym} 8789 3310 0 0 {name=l1219 lab=net108}
C {devices/lab_pin.sym} 8789 3350 1 0 {name=l1220 lab=net58}
C {devices/lab_pin.sym} 8869 3290 0 1 {name=l1221 lab=_043_}
C {devices/lab_pin.sym} 9269 3270 0 0 {name=l1222 lab=cstate_26_}
C {devices/lab_pin.sym} 9269 3310 0 0 {name=l1223 lab=net72}
C {devices/lab_pin.sym} 9269 3350 1 0 {name=l1224 lab=net58}
C {devices/lab_pin.sym} 9349 3290 0 1 {name=l1225 lab=_044_}
C {devices/lab_pin.sym} 9749 3270 0 0 {name=l1226 lab=cstate_27_}
C {devices/lab_pin.sym} 9749 3310 0 0 {name=l1227 lab=net78}
C {devices/lab_pin.sym} 9749 3350 1 0 {name=l1228 lab=net58}
C {devices/lab_pin.sym} 9829 3290 0 1 {name=l1229 lab=_045_}
C {devices/lab_pin.sym} 10229 3270 0 0 {name=l1230 lab=net106}
C {devices/lab_pin.sym} 10229 3310 0 0 {name=l1231 lab=cstate_27_}
C {devices/lab_pin.sym} 10229 3350 1 0 {name=l1232 lab=net57}
C {devices/lab_pin.sym} 10309 3290 0 1 {name=l1233 lab=_046_}
C {devices/lab_pin.sym} 149 3530 0 0 {name=l1234 lab=net80}
C {devices/lab_pin.sym} 149 3570 0 0 {name=l1235 lab=net106}
C {devices/lab_pin.sym} 149 3610 1 0 {name=l1236 lab=net57}
C {devices/lab_pin.sym} 229 3550 0 1 {name=l1237 lab=_047_}
C {devices/lab_pin.sym} 629 3530 0 0 {name=l1238 lab=cstate_30_}
C {devices/lab_pin.sym} 629 3570 0 0 {name=l1239 lab=net80}
C {devices/lab_pin.sym} 629 3610 1 0 {name=l1240 lab=net57}
C {devices/lab_pin.sym} 709 3550 0 1 {name=l1241 lab=_048_}
C {devices/lab_pin.sym} 1109 3530 0 0 {name=l1242 lab=net116}
C {devices/lab_pin.sym} 1109 3570 0 0 {name=l1243 lab=_198_}
C {devices/lab_pin.sym} 1109 3610 1 0 {name=l1244 lab=_195_}
C {devices/lab_pin.sym} 1189 3550 0 1 {name=l1245 lab=_051_}
C {devices/lab_pin.sym} 1589 3530 0 0 {name=l1246 lab=net111}
C {devices/lab_pin.sym} 1589 3570 0 0 {name=l1247 lab=_200_}
C {devices/lab_pin.sym} 1589 3610 1 0 {name=l1248 lab=_195_}
C {devices/lab_pin.sym} 1669 3550 0 1 {name=l1249 lab=_052_}
C {devices/lab_pin.sym} 2069 3530 0 0 {name=l1250 lab=net118}
C {devices/lab_pin.sym} 2069 3570 0 0 {name=l1251 lab=_202_}
C {devices/lab_pin.sym} 2069 3610 1 0 {name=l1252 lab=_195_}
C {devices/lab_pin.sym} 2149 3550 0 1 {name=l1253 lab=_053_}
C {devices/lab_pin.sym} 2549 3530 0 0 {name=l1254 lab=_000_}
C {devices/lab_pin.sym} 2549 3570 0 0 {name=l1255 lab=_188_}
C {devices/lab_pin.sym} 2549 3610 1 0 {name=l1256 lab=net141}
C {devices/lab_pin.sym} 2629 3550 0 1 {name=l1257 lab=_055_}
C {devices/lab_pin.sym} 3029 3530 0 0 {name=l1258 lab=_208_}
C {devices/lab_pin.sym} 3029 3570 0 0 {name=l1259 lab=_207_}
C {devices/lab_pin.sym} 3029 3610 1 0 {name=l1260 lab=zrun_0_}
C {devices/lab_pin.sym} 3109 3550 0 1 {name=l1261 lab=_058_}
C {devices/lab_pin.sym} 3509 3530 0 0 {name=l1262 lab=gstate_13_}
C {devices/lab_pin.sym} 3509 3570 0 0 {name=l1263 lab=gstate_14_}
C {devices/lab_pin.sym} 3629 3550 0 1 {name=l1264 lab=_112_}
C {devices/lab_pin.sym} 3989 3530 0 0 {name=l1265 lab=gstate_27_}
C {devices/lab_pin.sym} 3989 3570 0 0 {name=l1266 lab=gstate_30_}
C {devices/lab_pin.sym} 4109 3550 0 1 {name=l1267 lab=_115_}
C {devices/lab_pin.sym} 4469 3530 0 0 {name=l1268 lab=zrun_1_}
C {devices/lab_pin.sym} 4469 3570 0 0 {name=l1269 lab=zrun_0_}
C {devices/lab_pin.sym} 4589 3550 0 1 {name=l1270 lab=_119_}
C {devices/lab_pin.sym} 4949 3530 0 0 {name=l1271 lab=zrun_4_}
C {devices/lab_pin.sym} 4949 3570 0 0 {name=l1272 lab=_121_}
C {devices/lab_pin.sym} 5069 3550 0 1 {name=l1273 lab=_123_}
C {devices/lab_pin.sym} 5429 3530 0 0 {name=l1274 lab=cstate_27_}
C {devices/lab_pin.sym} 5429 3570 0 0 {name=l1275 lab=cstate_30_}
C {devices/lab_pin.sym} 5549 3550 0 1 {name=l1276 lab=_126_}
C {devices/lab_pin.sym} 5909 3530 0 0 {name=l1277 lab=_143_}
C {devices/lab_pin.sym} 5909 3570 0 0 {name=l1278 lab=_145_}
C {devices/lab_pin.sym} 6029 3550 0 1 {name=l1279 lab=_146_}
C {devices/lab_pin.sym} 6389 3530 0 0 {name=l1280 lab=net22}
C {devices/lab_pin.sym} 6389 3570 0 0 {name=l1281 lab=_149_}
C {devices/lab_pin.sym} 6509 3550 0 1 {name=l1282 lab=_151_}
C {devices/lab_pin.sym} 6869 3530 0 0 {name=l1283 lab=_139_}
C {devices/lab_pin.sym} 6869 3570 0 0 {name=l1284 lab=_161_}
C {devices/lab_pin.sym} 6989 3550 0 1 {name=l1285 lab=_168_}
C {devices/lab_pin.sym} 7349 3530 0 0 {name=l1286 lab=run_0_}
C {devices/lab_pin.sym} 7349 3570 0 0 {name=l1287 lab=run_1_}
C {devices/lab_pin.sym} 7469 3550 0 1 {name=l1288 lab=_183_}
C {devices/lab_pin.sym} 7829 3530 0 0 {name=l1289 lab=run_4_}
C {devices/lab_pin.sym} 7829 3570 0 0 {name=l1290 lab=_185_}
C {devices/lab_pin.sym} 7949 3550 0 1 {name=l1291 lab=_186_}
C {devices/lab_pin.sym} 8309 3530 0 0 {name=l1292 lab=bad_1_}
C {devices/lab_pin.sym} 8309 3570 0 0 {name=l1293 lab=bad_0_}
C {devices/lab_pin.sym} 8429 3550 0 1 {name=l1294 lab=_189_}
C {devices/lab_pin.sym} 8789 3530 0 0 {name=l1295 lab=net6}
C {devices/lab_pin.sym} 8789 3570 0 0 {name=l1296 lab=net5}
C {devices/lab_pin.sym} 8909 3550 0 1 {name=l1297 lab=_214_}
C {devices/lab_pin.sym} 9269 3530 0 0 {name=l1298 lab=zrun_1_}
C {devices/lab_pin.sym} 9269 3570 0 0 {name=l1299 lab=zrun_0_}
C {devices/lab_pin.sym} 9269 3610 0 0 {name=l1300 lab=zrun_2_}
C {devices/lab_pin.sym} 9389 3570 0 1 {name=l1301 lab=_120_}
C {devices/lab_pin.sym} 9749 3530 0 0 {name=l1302 lab=net27}
C {devices/lab_pin.sym} 9749 3570 0 0 {name=l1303 lab=net18}
C {devices/lab_pin.sym} 9749 3610 0 0 {name=l1304 lab=_138_}
C {devices/lab_pin.sym} 9749 3650 0 0 {name=l1305 lab=_140_}
C {devices/lab_pin.sym} 9869 3590 0 1 {name=l1306 lab=_141_}
C {devices/lab_pin.sym} 10229 3530 0 0 {name=l1307 lab=net1}
C {devices/lab_pin.sym} 10229 3570 0 0 {name=l1308 lab=_097_}
C {devices/lab_pin.sym} 10349 3550 0 1 {name=l1309 lab=_147_}
C {devices/lab_pin.sym} 149 3790 0 0 {name=l1310 lab=_154_}
C {devices/lab_pin.sym} 149 3830 0 0 {name=l1311 lab=_156_}
C {devices/lab_pin.sym} 269 3810 0 1 {name=l1312 lab=_158_}
C {devices/lab_pin.sym} 629 3790 0 0 {name=l1313 lab=_157_}
C {devices/lab_pin.sym} 629 3830 0 0 {name=l1314 lab=_158_}
C {devices/lab_pin.sym} 749 3810 0 1 {name=l1315 lab=_014_}
C {devices/lab_pin.sym} 1109 3790 0 0 {name=l1316 lab=_165_}
C {devices/lab_pin.sym} 1109 3830 0 0 {name=l1317 lab=_166_}
C {devices/lab_pin.sym} 1229 3810 0 1 {name=l1318 lab=_003_}
C {devices/lab_pin.sym} 1589 3790 0 0 {name=l1319 lab=net1}
C {devices/lab_pin.sym} 1589 3830 0 0 {name=l1320 lab=_098_}
C {devices/lab_pin.sym} 1709 3810 0 1 {name=l1321 lab=_171_}
C {devices/lab_pin.sym} 2069 3790 0 0 {name=l1322 lab=run_5_}
C {devices/lab_pin.sym} 2069 3830 0 0 {name=l1323 lab=_186_}
C {devices/lab_pin.sym} 2189 3810 0 1 {name=l1324 lab=_187_}
C {devices/lab_pin.sym} 2549 3790 0 0 {name=l1325 lab=net56}
C {devices/lab_pin.sym} 2549 3830 0 0 {name=l1326 lab=_192_}
C {devices/lab_pin.sym} 2549 3870 0 0 {name=l1327 lab=_195_}
C {devices/lab_pin.sym} 2549 3910 0 0 {name=l1328 lab=net170}
C {devices/lab_pin.sym} 2709 3850 0 1 {name=l1329 lab=_049_}
C {devices/lab_pin.sym} 3029 3790 0 0 {name=l1330 lab=_195_}
C {devices/lab_pin.sym} 3029 3830 0 0 {name=l1331 lab=_204_}
C {devices/lab_pin.sym} 3029 3870 0 0 {name=l1332 lab=net59}
C {devices/lab_pin.sym} 3029 3910 0 0 {name=l1333 lab=net164}
C {devices/lab_pin.sym} 3189 3850 0 1 {name=l1334 lab=_054_}
C {devices/lab_pin.sym} 3509 3790 0 0 {name=l1335 lab=net54}
C {devices/lab_pin.sym} 3509 3830 0 0 {name=l1336 lab=_134_}
C {devices/lab_pin.sym} 3509 3870 0 0 {name=l1337 lab=_213_}
C {devices/lab_pin.sym} 3509 3910 0 0 {name=l1338 lab=net115}
C {devices/lab_pin.sym} 3669 3850 0 1 {name=l1339 lab=_063_}
C {devices/lab_pin.sym} 3989 3790 0 0 {name=l1340 lab=gstate_5_}
C {devices/lab_pin.sym} 3989 3830 0 0 {name=l1341 lab=gstate_6_}
C {devices/lab_pin.sym} 3989 3870 0 0 {name=l1342 lab=_113_}
C {devices/lab_pin.sym} 4149 3830 0 1 {name=l1343 lab=_114_}
C {devices/lab_pin.sym} 4469 3790 0 0 {name=l1344 lab=_179_}
C {devices/lab_pin.sym} 4469 3830 0 0 {name=l1345 lab=_180_}
C {devices/lab_pin.sym} 4469 3870 0 0 {name=l1346 lab=_105_}
C {devices/lab_pin.sym} 4629 3830 0 1 {name=l1347 lab=_181_}
C {devices/lab_pin.sym} 4949 3790 0 0 {name=l1348 lab=_188_}
C {devices/lab_pin.sym} 4949 3830 0 0 {name=l1349 lab=_206_}
C {devices/lab_pin.sym} 4949 3870 0 0 {name=l1350 lab=net60}
C {devices/lab_pin.sym} 5109 3830 0 1 {name=l1351 lab=_057_}
C {devices/lab_pin.sym} 5429 3790 0 0 {name=l1352 lab=_187_}
C {devices/lab_pin.sym} 5429 3830 0 0 {name=l1353 lab=_203_}
C {devices/lab_pin.sym} 5429 3870 0 0 {name=l1354 lab=_191_}
C {devices/lab_pin.sym} 5589 3830 0 1 {name=l1355 lab=_204_}
C {devices/lab_pin.sym} 5909 3790 0 0 {name=l1356 lab=_118_}
C {devices/lab_pin.sym} 5909 3830 0 0 {name=l1357 lab=net35}
C {devices/lab_pin.sym} 5909 3870 0 0 {name=l1358 lab=net31}
C {devices/lab_pin.sym} 5909 3910 0 0 {name=l1359 lab=net142}
C {devices/lab_pin.sym} 6069 3850 0 1 {name=l1360 lab=_064_}
C {devices/lab_pin.sym} 6389 3790 0 0 {name=l1361 lab=gstate_0_}
C {devices/lab_pin.sym} 6389 3830 0 0 {name=l1362 lab=net36}
C {devices/lab_pin.sym} 6389 3870 0 0 {name=l1363 lab=net32}
C {devices/lab_pin.sym} 6389 3910 0 0 {name=l1364 lab=net135}
C {devices/lab_pin.sym} 6549 3850 0 1 {name=l1365 lab=_065_}
C {devices/lab_pin.sym} 6869 3790 0 0 {name=l1366 lab=net135}
C {devices/lab_pin.sym} 6869 3830 0 0 {name=l1367 lab=net36}
C {devices/lab_pin.sym} 6869 3870 0 0 {name=l1368 lab=net32}
C {devices/lab_pin.sym} 6869 3910 0 0 {name=l1369 lab=net145}
C {devices/lab_pin.sym} 7029 3850 0 1 {name=l1370 lab=_066_}
C {devices/lab_pin.sym} 7349 3790 0 0 {name=l1371 lab=gstate_2_}
C {devices/lab_pin.sym} 7349 3830 0 0 {name=l1372 lab=net36}
C {devices/lab_pin.sym} 7349 3870 0 0 {name=l1373 lab=net32}
C {devices/lab_pin.sym} 7349 3910 0 0 {name=l1374 lab=net137}
C {devices/lab_pin.sym} 7509 3850 0 1 {name=l1375 lab=_067_}
C {devices/lab_pin.sym} 7829 3790 0 0 {name=l1376 lab=net137}
C {devices/lab_pin.sym} 7829 3830 0 0 {name=l1377 lab=net36}
C {devices/lab_pin.sym} 7829 3870 0 0 {name=l1378 lab=net32}
C {devices/lab_pin.sym} 7829 3910 0 0 {name=l1379 lab=net146}
C {devices/lab_pin.sym} 7989 3850 0 1 {name=l1380 lab=_068_}
C {devices/lab_pin.sym} 8309 3790 0 0 {name=l1381 lab=net146}
C {devices/lab_pin.sym} 8309 3830 0 0 {name=l1382 lab=net36}
C {devices/lab_pin.sym} 8309 3870 0 0 {name=l1383 lab=net32}
C {devices/lab_pin.sym} 8309 3910 0 0 {name=l1384 lab=net166}
C {devices/lab_pin.sym} 8469 3850 0 1 {name=l1385 lab=_069_}
C {devices/lab_pin.sym} 8789 3790 0 0 {name=l1386 lab=net166}
C {devices/lab_pin.sym} 8789 3830 0 0 {name=l1387 lab=net36}
C {devices/lab_pin.sym} 8789 3870 0 0 {name=l1388 lab=net32}
C {devices/lab_pin.sym} 8789 3910 0 0 {name=l1389 lab=net169}
C {devices/lab_pin.sym} 8949 3850 0 1 {name=l1390 lab=_070_}
C {devices/lab_pin.sym} 9269 3790 0 0 {name=l1391 lab=gstate_6_}
C {devices/lab_pin.sym} 9269 3830 0 0 {name=l1392 lab=net35}
C {devices/lab_pin.sym} 9269 3870 0 0 {name=l1393 lab=net31}
C {devices/lab_pin.sym} 9269 3910 0 0 {name=l1394 lab=net151}
C {devices/lab_pin.sym} 9429 3850 0 1 {name=l1395 lab=_071_}
C {devices/lab_pin.sym} 9749 3790 0 0 {name=l1396 lab=gstate_7_}
C {devices/lab_pin.sym} 9749 3830 0 0 {name=l1397 lab=net35}
C {devices/lab_pin.sym} 9749 3870 0 0 {name=l1398 lab=net31}
C {devices/lab_pin.sym} 9749 3910 0 0 {name=l1399 lab=net143}
C {devices/lab_pin.sym} 9909 3850 0 1 {name=l1400 lab=_072_}
C {devices/lab_pin.sym} 10229 3790 0 0 {name=l1401 lab=gstate_8_}
C {devices/lab_pin.sym} 10229 3830 0 0 {name=l1402 lab=net35}
C {devices/lab_pin.sym} 10229 3870 0 0 {name=l1403 lab=net31}
C {devices/lab_pin.sym} 10229 3910 0 0 {name=l1404 lab=net133}
C {devices/lab_pin.sym} 10389 3850 0 1 {name=l1405 lab=_073_}
C {devices/lab_pin.sym} 149 4050 0 0 {name=l1406 lab=net133}
C {devices/lab_pin.sym} 149 4090 0 0 {name=l1407 lab=net35}
C {devices/lab_pin.sym} 149 4130 0 0 {name=l1408 lab=net31}
C {devices/lab_pin.sym} 149 4170 0 0 {name=l1409 lab=net152}
C {devices/lab_pin.sym} 309 4110 0 1 {name=l1410 lab=_074_}
C {devices/lab_pin.sym} 629 4050 0 0 {name=l1411 lab=net152}
C {devices/lab_pin.sym} 629 4090 0 0 {name=l1412 lab=net35}
C {devices/lab_pin.sym} 629 4130 0 0 {name=l1413 lab=net31}
C {devices/lab_pin.sym} 629 4170 0 0 {name=l1414 lab=net157}
C {devices/lab_pin.sym} 789 4110 0 1 {name=l1415 lab=_075_}
C {devices/lab_pin.sym} 1109 4050 0 0 {name=l1416 lab=gstate_11_}
C {devices/lab_pin.sym} 1109 4090 0 0 {name=l1417 lab=net35}
C {devices/lab_pin.sym} 1109 4130 0 0 {name=l1418 lab=net31}
C {devices/lab_pin.sym} 1109 4170 0 0 {name=l1419 lab=net153}
C {devices/lab_pin.sym} 1269 4110 0 1 {name=l1420 lab=_076_}
C {devices/lab_pin.sym} 1589 4050 0 0 {name=l1421 lab=net153}
C {devices/lab_pin.sym} 1589 4090 0 0 {name=l1422 lab=net35}
C {devices/lab_pin.sym} 1589 4130 0 0 {name=l1423 lab=net31}
C {devices/lab_pin.sym} 1589 4170 0 0 {name=l1424 lab=net163}
C {devices/lab_pin.sym} 1749 4110 0 1 {name=l1425 lab=_077_}
C {devices/lab_pin.sym} 2069 4050 0 0 {name=l1426 lab=gstate_13_}
C {devices/lab_pin.sym} 2069 4090 0 0 {name=l1427 lab=net35}
C {devices/lab_pin.sym} 2069 4130 0 0 {name=l1428 lab=net31}
C {devices/lab_pin.sym} 2069 4170 0 0 {name=l1429 lab=net161}
C {devices/lab_pin.sym} 2229 4110 0 1 {name=l1430 lab=_078_}
C {devices/lab_pin.sym} 2549 4050 0 0 {name=l1431 lab=gstate_14_}
C {devices/lab_pin.sym} 2549 4090 0 0 {name=l1432 lab=net35}
C {devices/lab_pin.sym} 2549 4130 0 0 {name=l1433 lab=net31}
C {devices/lab_pin.sym} 2549 4170 0 0 {name=l1434 lab=net154}
C {devices/lab_pin.sym} 2709 4110 0 1 {name=l1435 lab=_079_}
C {devices/lab_pin.sym} 3029 4050 0 0 {name=l1436 lab=gstate_15_}
C {devices/lab_pin.sym} 3029 4090 0 0 {name=l1437 lab=net37}
C {devices/lab_pin.sym} 3029 4130 0 0 {name=l1438 lab=net33}
C {devices/lab_pin.sym} 3029 4170 0 0 {name=l1439 lab=net124}
C {devices/lab_pin.sym} 3189 4110 0 1 {name=l1440 lab=_080_}
C {devices/lab_pin.sym} 3509 4050 0 0 {name=l1441 lab=net124}
C {devices/lab_pin.sym} 3509 4090 0 0 {name=l1442 lab=net37}
C {devices/lab_pin.sym} 3509 4130 0 0 {name=l1443 lab=net33}
C {devices/lab_pin.sym} 3509 4170 0 0 {name=l1444 lab=net127}
C {devices/lab_pin.sym} 3669 4110 0 1 {name=l1445 lab=_081_}
C {devices/lab_pin.sym} 3989 4050 0 0 {name=l1446 lab=net127}
C {devices/lab_pin.sym} 3989 4090 0 0 {name=l1447 lab=net37}
C {devices/lab_pin.sym} 3989 4130 0 0 {name=l1448 lab=net33}
C {devices/lab_pin.sym} 3989 4170 0 0 {name=l1449 lab=net140}
C {devices/lab_pin.sym} 4149 4110 0 1 {name=l1450 lab=_082_}
C {devices/lab_pin.sym} 4469 4050 0 0 {name=l1451 lab=net140}
C {devices/lab_pin.sym} 4469 4090 0 0 {name=l1452 lab=net37}
C {devices/lab_pin.sym} 4469 4130 0 0 {name=l1453 lab=net33}
C {devices/lab_pin.sym} 4469 4170 0 0 {name=l1454 lab=net147}
C {devices/lab_pin.sym} 4629 4110 0 1 {name=l1455 lab=_083_}
C {devices/lab_pin.sym} 4949 4050 0 0 {name=l1456 lab=net172}
C {devices/lab_pin.sym} 4949 4090 0 0 {name=l1457 lab=net37}
C {devices/lab_pin.sym} 4949 4130 0 0 {name=l1458 lab=net33}
C {devices/lab_pin.sym} 4949 4170 0 0 {name=l1459 lab=net139}
C {devices/lab_pin.sym} 5109 4110 0 1 {name=l1460 lab=_084_}
C {devices/lab_pin.sym} 5429 4050 0 0 {name=l1461 lab=net139}
C {devices/lab_pin.sym} 5429 4090 0 0 {name=l1462 lab=net37}
C {devices/lab_pin.sym} 5429 4130 0 0 {name=l1463 lab=net33}
C {devices/lab_pin.sym} 5429 4170 0 0 {name=l1464 lab=net148}
C {devices/lab_pin.sym} 5589 4110 0 1 {name=l1465 lab=_085_}
C {devices/lab_pin.sym} 5909 4050 0 0 {name=l1466 lab=gstate_21_}
C {devices/lab_pin.sym} 5909 4090 0 0 {name=l1467 lab=net37}
C {devices/lab_pin.sym} 5909 4130 0 0 {name=l1468 lab=net33}
C {devices/lab_pin.sym} 5909 4170 0 0 {name=l1469 lab=net131}
C {devices/lab_pin.sym} 6069 4110 0 1 {name=l1470 lab=_086_}
C {devices/lab_pin.sym} 6389 4050 0 0 {name=l1471 lab=gstate_22_}
C {devices/lab_pin.sym} 6389 4090 0 0 {name=l1472 lab=net37}
C {devices/lab_pin.sym} 6389 4130 0 0 {name=l1473 lab=net33}
C {devices/lab_pin.sym} 6389 4170 0 0 {name=l1474 lab=net129}
C {devices/lab_pin.sym} 6549 4110 0 1 {name=l1475 lab=_087_}
C {devices/lab_pin.sym} 6869 4050 0 0 {name=l1476 lab=gstate_23_}
C {devices/lab_pin.sym} 6869 4090 0 0 {name=l1477 lab=net37}
C {devices/lab_pin.sym} 6869 4130 0 0 {name=l1478 lab=net33}
C {devices/lab_pin.sym} 6869 4170 0 0 {name=l1479 lab=net122}
C {devices/lab_pin.sym} 7029 4110 0 1 {name=l1480 lab=_088_}
C {devices/lab_pin.sym} 7349 4050 0 0 {name=l1481 lab=net122}
C {devices/lab_pin.sym} 7349 4090 0 0 {name=l1482 lab=net37}
C {devices/lab_pin.sym} 7349 4130 0 0 {name=l1483 lab=net33}
C {devices/lab_pin.sym} 7349 4170 0 0 {name=l1484 lab=net128}
C {devices/lab_pin.sym} 7509 4110 0 1 {name=l1485 lab=_089_}
C {devices/lab_pin.sym} 7829 4050 0 0 {name=l1486 lab=net128}
C {devices/lab_pin.sym} 7829 4090 0 0 {name=l1487 lab=net38}
C {devices/lab_pin.sym} 7829 4130 0 0 {name=l1488 lab=net34}
C {devices/lab_pin.sym} 7829 4170 0 0 {name=l1489 lab=net150}
C {devices/lab_pin.sym} 7989 4110 0 1 {name=l1490 lab=_090_}
C {devices/lab_pin.sym} 8309 4050 0 0 {name=l1491 lab=net150}
C {devices/lab_pin.sym} 8309 4090 0 0 {name=l1492 lab=net38}
C {devices/lab_pin.sym} 8309 4130 0 0 {name=l1493 lab=net34}
C {devices/lab_pin.sym} 8309 4170 0 0 {name=l1494 lab=net165}
C {devices/lab_pin.sym} 8469 4110 0 1 {name=l1495 lab=_091_}
C {devices/lab_pin.sym} 8789 4050 0 0 {name=l1496 lab=gstate_27_}
C {devices/lab_pin.sym} 8789 4090 0 0 {name=l1497 lab=net38}
C {devices/lab_pin.sym} 8789 4130 0 0 {name=l1498 lab=net34}
C {devices/lab_pin.sym} 8789 4170 0 0 {name=l1499 lab=net126}
C {devices/lab_pin.sym} 8949 4110 0 1 {name=l1500 lab=_092_}
C {devices/lab_pin.sym} 9269 4050 0 0 {name=l1501 lab=net126}
C {devices/lab_pin.sym} 9269 4090 0 0 {name=l1502 lab=net38}
C {devices/lab_pin.sym} 9269 4130 0 0 {name=l1503 lab=net34}
C {devices/lab_pin.sym} 9269 4170 0 0 {name=l1504 lab=net149}
C {devices/lab_pin.sym} 9429 4110 0 1 {name=l1505 lab=_093_}
C {devices/lab_pin.sym} 9749 4050 0 0 {name=l1506 lab=net149}
C {devices/lab_pin.sym} 9749 4090 0 0 {name=l1507 lab=net38}
C {devices/lab_pin.sym} 9749 4130 0 0 {name=l1508 lab=net34}
C {devices/lab_pin.sym} 9749 4170 0 0 {name=l1509 lab=net156}
C {devices/lab_pin.sym} 9909 4110 0 1 {name=l1510 lab=_094_}
C {devices/lab_pin.sym} 10229 4050 0 0 {name=l1511 lab=_173_}
C {devices/lab_pin.sym} 10229 4090 0 0 {name=l1512 lab=_174_}
C {devices/lab_pin.sym} 10229 4130 0 0 {name=l1513 lab=_175_}
C {devices/lab_pin.sym} 10229 4170 0 0 {name=l1514 lab=net10}
C {devices/lab_pin.sym} 10389 4110 0 1 {name=l1515 lab=_176_}
C {devices/lab_pin.sym} 149 4310 0 0 {name=l1516 lab=net60}
C {devices/lab_pin.sym} 149 4350 0 0 {name=l1517 lab=_188_}
C {devices/lab_pin.sym} 149 4390 0 0 {name=l1518 lab=_189_}
C {devices/lab_pin.sym} 149 4430 0 0 {name=l1519 lab=net167}
C {devices/lab_pin.sym} 309 4370 0 1 {name=l1520 lab=_190_}
C {devices/lab_pin.sym} 629 4310 0 0 {name=l1521 lab=_192_}
C {devices/lab_pin.sym} 629 4350 0 0 {name=l1522 lab=_193_}
C {devices/lab_pin.sym} 629 4390 0 0 {name=l1523 lab=_194_}
C {devices/lab_pin.sym} 629 4430 0 0 {name=l1524 lab=net56}
C {devices/lab_pin.sym} 789 4370 0 1 {name=l1525 lab=_195_}
C {devices/lab_pin.sym} 1109 4310 0 0 {name=l1526 lab=gstate_27_}
C {devices/lab_pin.sym} 1109 4350 0 0 {name=l1527 lab=gstate_30_}
C {devices/lab_pin.sym} 1229 4330 0 1 {name=l1528 lab=_100_}
C {devices/lab_pin.sym} 1589 4310 0 0 {name=l1529 lab=net10}
C {devices/lab_pin.sym} 1589 4350 0 0 {name=l1530 lab=net9}
C {devices/lab_pin.sym} 1709 4330 0 1 {name=l1531 lab=_105_}
C {devices/lab_pin.sym} 2069 4310 0 0 {name=l1532 lab=gstate_13_}
C {devices/lab_pin.sym} 2069 4350 0 0 {name=l1533 lab=gstate_14_}
C {devices/lab_pin.sym} 2189 4330 0 1 {name=l1534 lab=_107_}
C {devices/lab_pin.sym} 2549 4310 0 0 {name=l1535 lab=cstate_27_}
C {devices/lab_pin.sym} 2549 4350 0 0 {name=l1536 lab=cstate_30_}
C {devices/lab_pin.sym} 2669 4330 0 1 {name=l1537 lab=_125_}
C {devices/lab_pin.sym} 3029 4310 0 0 {name=l1538 lab=cstate_5_}
C {devices/lab_pin.sym} 3029 4350 0 0 {name=l1539 lab=cstate_6_}
C {devices/lab_pin.sym} 3149 4330 0 1 {name=l1540 lab=_127_}
C {devices/lab_pin.sym} 3509 4310 0 0 {name=l1541 lab=run_0_}
C {devices/lab_pin.sym} 3509 4350 0 0 {name=l1542 lab=run_1_}
C {devices/lab_pin.sym} 3629 4330 0 1 {name=l1543 lab=_193_}
C {devices/lab_pin.sym} 3989 4310 0 0 {name=l1544 lab=run_3_}
C {devices/lab_pin.sym} 3989 4350 0 0 {name=l1545 lab=_184_}
C {devices/lab_pin.sym} 4109 4330 0 1 {name=l1546 lab=_199_}
C {devices/lab_pin.sym} 4469 4310 0 0 {name=l1547 lab=run_4_}
C {devices/lab_pin.sym} 4469 4350 0 0 {name=l1548 lab=_185_}
C {devices/lab_pin.sym} 4589 4330 0 1 {name=l1549 lab=_201_}
C {devices/lab_pin.sym} 4949 4310 0 0 {name=l1550 lab=bad_1_}
C {devices/lab_pin.sym} 4949 4350 0 0 {name=l1551 lab=bad_0_}
C {devices/lab_pin.sym} 5069 4330 0 1 {name=l1552 lab=_205_}
C {devices/lab_pin.sym} 5429 4310 0 0 {name=l1553 lab=zrun_1_}
C {devices/lab_pin.sym} 5429 4350 0 0 {name=l1554 lab=zrun_0_}
C {devices/lab_pin.sym} 5549 4330 0 1 {name=l1555 lab=_209_}
C {devices/lab_pin.sym} 5909 4310 0 0 {name=l1556 lab=zrun_4_}
C {devices/lab_pin.sym} 5909 4350 0 0 {name=l1557 lab=_121_}
C {devices/lab_pin.sym} 6029 4330 0 1 {name=l1558 lab=_212_}
C {devices/lab_pin.sym} 6389 4310 0 0 {name=l1559 lab=net6}
C {devices/lab_pin.sym} 6389 4350 0 0 {name=l1560 lab=net5}
C {devices/lab_pin.sym} 6509 4330 0 1 {name=l1561 lab=_215_}
C {devices/lab_pin.sym} 6869 4310 0 0 {name=l1562 lab=_101_}
C {devices/lab_pin.sym} 6869 4350 0 0 {name=l1563 lab=_102_}
C {devices/lab_pin.sym} 6869 4390 0 0 {name=l1564 lab=_103_}
C {devices/lab_pin.sym} 6989 4350 0 1 {name=l1565 lab=_104_}
C {devices/lab_pin.sym} 7349 4310 0 0 {name=l1566 lab=cstate_3_}
C {devices/lab_pin.sym} 7349 4350 0 0 {name=l1567 lab=cstate_2_}
C {devices/lab_pin.sym} 7349 4390 0 0 {name=l1568 lab=cstate_4_}
C {devices/lab_pin.sym} 7469 4350 0 1 {name=l1569 lab=_177_}
C {devices/lab_pin.sym} 7829 4310 0 0 {name=l1570 lab=_176_}
C {devices/lab_pin.sym} 7829 4350 0 0 {name=l1571 lab=_178_}
C {devices/lab_pin.sym} 7829 4390 0 0 {name=l1572 lab=_181_}
C {devices/lab_pin.sym} 7949 4350 0 1 {name=l1573 lab=_182_}
C {devices/lab_pin.sym} 8309 4310 0 0 {name=l1574 lab=run_0_}
C {devices/lab_pin.sym} 8309 4350 0 0 {name=l1575 lab=_135_}
C {devices/lab_pin.sym} 8309 4390 0 0 {name=l1576 lab=_182_}
C {devices/lab_pin.sym} 8429 4350 0 1 {name=l1577 lab=_192_}
C {devices/lab_pin.sym} 8789 4310 0 0 {name=l1578 lab=gstate_16_}
C {devices/lab_pin.sym} 8789 4350 0 0 {name=l1579 lab=gstate_19_}
C {devices/lab_pin.sym} 8789 4390 0 0 {name=l1580 lab=gstate_18_}
C {devices/lab_pin.sym} 8789 4430 0 0 {name=l1581 lab=gstate_21_}
C {devices/lab_pin.sym} 8909 4370 0 1 {name=l1582 lab=_099_}
C {devices/lab_pin.sym} 9269 4310 0 0 {name=l1583 lab=gstate_15_}
C {devices/lab_pin.sym} 9269 4350 0 0 {name=l1584 lab=gstate_17_}
C {devices/lab_pin.sym} 9269 4390 0 0 {name=l1585 lab=_099_}
C {devices/lab_pin.sym} 9269 4430 0 0 {name=l1586 lab=_100_}
C {devices/lab_pin.sym} 9389 4370 0 1 {name=l1587 lab=_101_}
C {devices/lab_pin.sym} 9749 4310 0 0 {name=l1588 lab=gstate_24_}
C {devices/lab_pin.sym} 9749 4350 0 0 {name=l1589 lab=gstate_26_}
C {devices/lab_pin.sym} 9749 4390 0 0 {name=l1590 lab=gstate_29_}
C {devices/lab_pin.sym} 9749 4430 0 0 {name=l1591 lab=gstate_28_}
C {devices/lab_pin.sym} 9869 4370 0 1 {name=l1592 lab=_102_}
C {devices/lab_pin.sym} 10229 4310 0 0 {name=l1593 lab=gstate_20_}
C {devices/lab_pin.sym} 10229 4350 0 0 {name=l1594 lab=gstate_23_}
C {devices/lab_pin.sym} 10229 4390 0 0 {name=l1595 lab=gstate_22_}
C {devices/lab_pin.sym} 10229 4430 0 0 {name=l1596 lab=gstate_25_}
C {devices/lab_pin.sym} 10349 4370 0 1 {name=l1597 lab=_103_}
C {devices/lab_pin.sym} 149 4570 0 0 {name=l1598 lab=gstate_8_}
C {devices/lab_pin.sym} 149 4610 0 0 {name=l1599 lab=gstate_11_}
C {devices/lab_pin.sym} 149 4650 0 0 {name=l1600 lab=gstate_10_}
C {devices/lab_pin.sym} 149 4690 0 0 {name=l1601 lab=gstate_12_}
C {devices/lab_pin.sym} 269 4630 0 1 {name=l1602 lab=_106_}
C {devices/lab_pin.sym} 629 4570 0 0 {name=l1603 lab=gstate_7_}
C {devices/lab_pin.sym} 629 4610 0 0 {name=l1604 lab=gstate_9_}
C {devices/lab_pin.sym} 629 4650 0 0 {name=l1605 lab=_106_}
C {devices/lab_pin.sym} 629 4690 0 0 {name=l1606 lab=_107_}
C {devices/lab_pin.sym} 749 4630 0 1 {name=l1607 lab=_108_}
C {devices/lab_pin.sym} 1109 4570 0 0 {name=l1608 lab=gstate_5_}
C {devices/lab_pin.sym} 1109 4610 0 0 {name=l1609 lab=gstate_6_}
C {devices/lab_pin.sym} 1109 4650 0 0 {name=l1610 lab=gstate_1_}
C {devices/lab_pin.sym} 1109 4690 0 0 {name=l1611 lab=gstate_0_}
C {devices/lab_pin.sym} 1229 4630 0 1 {name=l1612 lab=_109_}
C {devices/lab_pin.sym} 1589 4570 0 0 {name=l1613 lab=gstate_3_}
C {devices/lab_pin.sym} 1589 4610 0 0 {name=l1614 lab=gstate_2_}
C {devices/lab_pin.sym} 1589 4650 0 0 {name=l1615 lab=gstate_4_}
C {devices/lab_pin.sym} 1589 4690 0 0 {name=l1616 lab=_109_}
C {devices/lab_pin.sym} 1709 4630 0 1 {name=l1617 lab=_110_}
C {devices/lab_pin.sym} 2069 4570 0 0 {name=l1618 lab=cstate_16_}
C {devices/lab_pin.sym} 2069 4610 0 0 {name=l1619 lab=cstate_19_}
C {devices/lab_pin.sym} 2069 4650 0 0 {name=l1620 lab=cstate_18_}
C {devices/lab_pin.sym} 2069 4690 0 0 {name=l1621 lab=cstate_21_}
C {devices/lab_pin.sym} 2189 4630 0 1 {name=l1622 lab=_172_}
C {devices/lab_pin.sym} 2549 4570 0 0 {name=l1623 lab=cstate_15_}
C {devices/lab_pin.sym} 2549 4610 0 0 {name=l1624 lab=cstate_17_}
C {devices/lab_pin.sym} 2549 4650 0 0 {name=l1625 lab=_125_}
C {devices/lab_pin.sym} 2549 4690 0 0 {name=l1626 lab=_172_}
C {devices/lab_pin.sym} 2669 4630 0 1 {name=l1627 lab=_173_}
C {devices/lab_pin.sym} 3029 4570 0 0 {name=l1628 lab=cstate_20_}
C {devices/lab_pin.sym} 3029 4610 0 0 {name=l1629 lab=cstate_23_}
C {devices/lab_pin.sym} 3029 4650 0 0 {name=l1630 lab=cstate_22_}
C {devices/lab_pin.sym} 3029 4690 0 0 {name=l1631 lab=cstate_25_}
C {devices/lab_pin.sym} 3149 4630 0 1 {name=l1632 lab=_174_}
C {devices/lab_pin.sym} 3509 4570 0 0 {name=l1633 lab=cstate_24_}
C {devices/lab_pin.sym} 3509 4610 0 0 {name=l1634 lab=cstate_26_}
C {devices/lab_pin.sym} 3509 4650 0 0 {name=l1635 lab=cstate_29_}
C {devices/lab_pin.sym} 3509 4690 0 0 {name=l1636 lab=cstate_28_}
C {devices/lab_pin.sym} 3629 4630 0 1 {name=l1637 lab=_175_}
C {devices/lab_pin.sym} 3989 4570 0 0 {name=l1638 lab=cstate_1_}
C {devices/lab_pin.sym} 3989 4610 0 0 {name=l1639 lab=cstate_0_}
C {devices/lab_pin.sym} 3989 4650 0 0 {name=l1640 lab=_127_}
C {devices/lab_pin.sym} 3989 4690 0 0 {name=l1641 lab=_177_}
C {devices/lab_pin.sym} 4109 4630 0 1 {name=l1642 lab=_178_}
C {devices/lab_pin.sym} 4469 4570 0 0 {name=l1643 lab=cstate_8_}
C {devices/lab_pin.sym} 4469 4610 0 0 {name=l1644 lab=cstate_11_}
C {devices/lab_pin.sym} 4469 4650 0 0 {name=l1645 lab=cstate_10_}
C {devices/lab_pin.sym} 4469 4690 0 0 {name=l1646 lab=cstate_12_}
C {devices/lab_pin.sym} 4589 4630 0 1 {name=l1647 lab=_179_}
C {devices/lab_pin.sym} 4949 4570 0 0 {name=l1648 lab=cstate_13_}
C {devices/lab_pin.sym} 4949 4610 0 0 {name=l1649 lab=cstate_14_}
C {devices/lab_pin.sym} 4949 4650 0 0 {name=l1650 lab=cstate_7_}
C {devices/lab_pin.sym} 4949 4690 0 0 {name=l1651 lab=cstate_9_}
C {devices/lab_pin.sym} 5069 4630 0 1 {name=l1652 lab=_180_}
C {devices/lab_pin.sym} 5429 4570 0 0 {name=l1653 lab=run_2_}
C {devices/lab_pin.sym} 5429 4610 0 0 {name=l1654 lab=run_3_}
C {devices/lab_pin.sym} 5429 4650 0 0 {name=l1655 lab=run_4_}
C {devices/lab_pin.sym} 5429 4690 0 0 {name=l1656 lab=run_5_}
C {devices/lab_pin.sym} 5549 4630 0 1 {name=l1657 lab=_194_}
C {devices/lab_pin.sym} 5909 4570 0 0 {name=l1658 lab=net4}
C {devices/lab_pin.sym} 5909 4610 0 0 {name=l1659 lab=net3}
C {devices/lab_pin.sym} 6029 4590 0 1 {name=l1660 lab=_133_}
C {devices/lab_pin.sym} 6389 4570 0 0 {name=l1661 lab=_132_}
C {devices/lab_pin.sym} 6389 4610 0 0 {name=l1662 lab=_133_}
C {devices/lab_pin.sym} 6509 4590 0 1 {name=l1663 lab=_135_}
C {devices/lab_pin.sym} 6869 4570 0 0 {name=l1664 lab=_151_}
C {devices/lab_pin.sym} 6869 4610 0 0 {name=l1665 lab=_153_}
C {devices/lab_pin.sym} 6989 4590 0 1 {name=l1666 lab=_012_}
C {devices/lab_pin.sym} 7349 4570 0 0 {name=l1667 lab=net7}
C {devices/lab_pin.sym} 7349 4610 0 0 {name=l1668 lab=_118_}
C {devices/lab_pin.sym} 7469 4590 0 1 {name=l1669 lab=net29}
C {devices/lab_pin.sym} 7829 4570 0 0 {name=l1670 lab=cstate_13_}
C {devices/lab_pin.sym} 7829 4610 0 0 {name=l1671 lab=cstate_14_}
C {devices/lab_pin.sym} 7949 4590 0 1 {name=l1672 lab=_129_}
C {devices/lab_pin.sym} 8309 4570 0 0 {name=l1673 lab=net4}
C {devices/lab_pin.sym} 8309 4610 0 0 {name=l1674 lab=net3}
C {devices/lab_pin.sym} 8429 4590 0 1 {name=l1675 lab=_134_}
C {devices/lab_pin.sym} 8789 4570 0 0 {name=l1676 lab=_143_}
C {devices/lab_pin.sym} 8789 4610 0 0 {name=l1677 lab=_145_}
C {devices/lab_pin.sym} 8909 4590 0 1 {name=l1678 lab=_008_}
