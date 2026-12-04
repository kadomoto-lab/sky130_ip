v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_async_fifo: gate-level schematic of its hardened layout (LibreLane final netlist, 767 logical cells; 816 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -374 -200 0 0 0.6 0.6 {}
T {sequential (166)} 0 -60 0 0 0.5 0.5 {}
T {buffers and clock tree (282)} 0 1080 0 0 0.5 0.5 {}
T {logic (319)} 0 2560 0 0 0.5 0.5 {}
C {devices/ipin.sym} -374 0 0 0 {name=p1 lab=wclk}
C {devices/ipin.sym} -374 40 0 0 {name=p2 lab=wrst_n}
C {devices/ipin.sym} -374 80 0 0 {name=p3 lab=winc}
C {devices/ipin.sym} -374 120 0 0 {name=p4 lab=wdata[7]}
C {devices/ipin.sym} -374 160 0 0 {name=p5 lab=wdata[6]}
C {devices/ipin.sym} -374 200 0 0 {name=p6 lab=wdata[5]}
C {devices/ipin.sym} -374 240 0 0 {name=p7 lab=wdata[4]}
C {devices/ipin.sym} -374 280 0 0 {name=p8 lab=wdata[3]}
C {devices/ipin.sym} -374 320 0 0 {name=p9 lab=wdata[2]}
C {devices/ipin.sym} -374 360 0 0 {name=p10 lab=wdata[1]}
C {devices/ipin.sym} -374 400 0 0 {name=p11 lab=wdata[0]}
C {devices/opin.sym} 14740 0 0 0 {name=p12 lab=wfull}
C {devices/opin.sym} 14740 40 0 0 {name=p13 lab=wlevel[4]}
C {devices/opin.sym} 14740 80 0 0 {name=p14 lab=wlevel[3]}
C {devices/opin.sym} 14740 120 0 0 {name=p15 lab=wlevel[2]}
C {devices/opin.sym} 14740 160 0 0 {name=p16 lab=wlevel[1]}
C {devices/opin.sym} 14740 200 0 0 {name=p17 lab=wlevel[0]}
C {devices/ipin.sym} -374 440 0 0 {name=p18 lab=rclk}
C {devices/ipin.sym} -374 480 0 0 {name=p19 lab=rrst_n}
C {devices/ipin.sym} -374 520 0 0 {name=p20 lab=rinc}
C {devices/opin.sym} 14740 240 0 0 {name=p21 lab=rdata[7]}
C {devices/opin.sym} 14740 280 0 0 {name=p22 lab=rdata[6]}
C {devices/opin.sym} 14740 320 0 0 {name=p23 lab=rdata[5]}
C {devices/opin.sym} 14740 360 0 0 {name=p24 lab=rdata[4]}
C {devices/opin.sym} 14740 400 0 0 {name=p25 lab=rdata[3]}
C {devices/opin.sym} 14740 440 0 0 {name=p26 lab=rdata[2]}
C {devices/opin.sym} 14740 480 0 0 {name=p27 lab=rdata[1]}
C {devices/opin.sym} 14740 520 0 0 {name=p28 lab=rdata[0]}
C {devices/opin.sym} 14740 560 0 0 {name=p29 lab=rempty}
C {devices/opin.sym} 14740 600 0 0 {name=p30 lab=rlevel[4]}
C {devices/opin.sym} 14740 640 0 0 {name=p31 lab=rlevel[3]}
C {devices/opin.sym} 14740 680 0 0 {name=p32 lab=rlevel[2]}
C {devices/opin.sym} 14740 720 0 0 {name=p33 lab=rlevel[1]}
C {devices/opin.sym} 14740 760 0 0 {name=p34 lab=rlevel[0]}
C {devices/iopin.sym} 14740 800 0 0 {name=p35 lab=VPWR}
C {devices/iopin.sym} 14740 840 0 0 {name=p36 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 274 30 0 0 {name=x_728_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 814 30 0 0 {name=x_729_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1354 30 0 0 {name=x_730_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1894 30 0 0 {name=x_731_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2434 30 0 0 {name=x_732_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2974 30 0 0 {name=x_733_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3514 30 0 0 {name=x_734_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4054 30 0 0 {name=x_735_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4594 30 0 0 {name=x_736_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5134 30 0 0 {name=x_737_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5674 30 0 0 {name=x_738_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6214 30 0 0 {name=x_739_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6754 30 0 0 {name=x_740_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7294 30 0 0 {name=x_741_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7834 30 0 0 {name=x_742_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8374 30 0 0 {name=x_743_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8914 30 0 0 {name=x_744_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9454 30 0 0 {name=x_745_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9994 30 0 0 {name=x_746_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10534 30 0 0 {name=x_747_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 11074 30 0 0 {name=x_748_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 11614 30 0 0 {name=x_749_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 12154 30 0 0 {name=x_750_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 12694 30 0 0 {name=x_751_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 13234 30 0 0 {name=x_752_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 13774 30 0 0 {name=x_753_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 14314 30 0 0 {name=x_754_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 274 170 0 0 {name=x_755_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 814 170 0 0 {name=x_756_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1354 170 0 0 {name=x_757_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1894 170 0 0 {name=x_758_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2434 170 0 0 {name=x_759_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2974 170 0 0 {name=x_760_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3514 170 0 0 {name=x_761_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4054 170 0 0 {name=x_762_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4594 170 0 0 {name=x_763_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5134 170 0 0 {name=x_764_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5674 170 0 0 {name=x_765_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6214 160 0 0 {name=x_600_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6754 160 0 0 {name=x_601_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7294 160 0 0 {name=x_602_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7834 160 0 0 {name=x_603_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8374 160 0 0 {name=x_604_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8914 160 0 0 {name=x_605_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9454 160 0 0 {name=x_606_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9994 160 0 0 {name=x_607_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10534 160 0 0 {name=x_608_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11074 160 0 0 {name=x_609_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11614 160 0 0 {name=x_610_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12154 160 0 0 {name=x_611_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12694 160 0 0 {name=x_612_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13234 160 0 0 {name=x_613_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13774 160 0 0 {name=x_614_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14314 160 0 0 {name=x_615_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 274 300 0 0 {name=x_616_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 814 300 0 0 {name=x_617_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1354 300 0 0 {name=x_618_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1894 300 0 0 {name=x_619_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2434 300 0 0 {name=x_620_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2974 300 0 0 {name=x_621_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3514 300 0 0 {name=x_622_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4054 300 0 0 {name=x_623_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4594 300 0 0 {name=x_624_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5134 300 0 0 {name=x_625_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5674 300 0 0 {name=x_626_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6214 300 0 0 {name=x_627_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6754 300 0 0 {name=x_628_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7294 300 0 0 {name=x_629_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7834 300 0 0 {name=x_630_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8374 300 0 0 {name=x_631_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8914 300 0 0 {name=x_632_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9454 300 0 0 {name=x_633_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9994 300 0 0 {name=x_634_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10534 300 0 0 {name=x_635_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11074 300 0 0 {name=x_636_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11614 300 0 0 {name=x_637_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12154 300 0 0 {name=x_638_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12694 300 0 0 {name=x_639_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13234 300 0 0 {name=x_640_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13774 300 0 0 {name=x_641_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14314 300 0 0 {name=x_642_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 274 440 0 0 {name=x_643_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 814 440 0 0 {name=x_644_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1354 440 0 0 {name=x_645_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1894 440 0 0 {name=x_646_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2434 440 0 0 {name=x_647_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2974 440 0 0 {name=x_648_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3514 440 0 0 {name=x_649_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4054 440 0 0 {name=x_650_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4594 440 0 0 {name=x_651_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5134 440 0 0 {name=x_652_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5674 440 0 0 {name=x_653_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6214 440 0 0 {name=x_654_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6754 440 0 0 {name=x_655_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7294 440 0 0 {name=x_656_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7834 440 0 0 {name=x_657_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8374 440 0 0 {name=x_658_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8914 440 0 0 {name=x_659_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9454 440 0 0 {name=x_660_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9994 440 0 0 {name=x_661_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10534 440 0 0 {name=x_662_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11074 440 0 0 {name=x_663_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11614 440 0 0 {name=x_664_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12154 440 0 0 {name=x_665_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12694 440 0 0 {name=x_666_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13234 440 0 0 {name=x_667_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13774 440 0 0 {name=x_668_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14314 440 0 0 {name=x_669_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 274 580 0 0 {name=x_670_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 814 580 0 0 {name=x_671_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1354 580 0 0 {name=x_672_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1894 580 0 0 {name=x_673_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2434 580 0 0 {name=x_674_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2974 580 0 0 {name=x_675_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3514 580 0 0 {name=x_676_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4054 580 0 0 {name=x_677_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4594 580 0 0 {name=x_678_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5134 580 0 0 {name=x_679_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5674 580 0 0 {name=x_680_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6214 580 0 0 {name=x_681_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6754 580 0 0 {name=x_682_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7294 580 0 0 {name=x_683_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7834 580 0 0 {name=x_684_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8374 580 0 0 {name=x_685_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8914 580 0 0 {name=x_686_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9454 580 0 0 {name=x_687_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9994 580 0 0 {name=x_688_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10534 580 0 0 {name=x_689_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11074 580 0 0 {name=x_690_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11614 580 0 0 {name=x_691_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12154 580 0 0 {name=x_692_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12694 580 0 0 {name=x_693_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13234 580 0 0 {name=x_694_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13774 580 0 0 {name=x_695_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14314 580 0 0 {name=x_696_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 274 720 0 0 {name=x_697_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 814 720 0 0 {name=x_698_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1354 720 0 0 {name=x_699_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1894 720 0 0 {name=x_700_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2434 720 0 0 {name=x_701_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2974 720 0 0 {name=x_702_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3514 720 0 0 {name=x_703_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4054 720 0 0 {name=x_704_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4594 720 0 0 {name=x_705_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5134 720 0 0 {name=x_706_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5674 720 0 0 {name=x_707_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6214 720 0 0 {name=x_708_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6754 720 0 0 {name=x_709_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7294 720 0 0 {name=x_710_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7834 720 0 0 {name=x_711_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8374 720 0 0 {name=x_712_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8914 720 0 0 {name=x_713_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9454 720 0 0 {name=x_714_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9994 720 0 0 {name=x_715_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10534 720 0 0 {name=x_716_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11074 720 0 0 {name=x_717_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11614 720 0 0 {name=x_718_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12154 720 0 0 {name=x_719_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12694 720 0 0 {name=x_720_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13234 720 0 0 {name=x_721_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13774 720 0 0 {name=x_722_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14314 720 0 0 {name=x_723_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 274 860 0 0 {name=x_724_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 814 860 0 0 {name=x_725_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1354 860 0 0 {name=x_726_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1894 860 0 0 {name=x_727_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 224 1160 0 0 {name=xload_slew43 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 764 1160 0 0 {name=xload_slew44 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 1304 1160 0 0 {name=xload_slew46 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 1844 1160 0 0 {name=xload_slew50 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 2384 1160 0 0 {name=xload_slew51 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_6.sym} 2924 1160 0 0 {name=xload_slew47 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3464 1160 0 0 {name=xfanout34 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4004 1160 0 0 {name=xfanout35 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4544 1160 0 0 {name=xfanout36 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5084 1160 0 0 {name=xfanout37 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5624 1160 0 0 {name=xfanout38 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6164 1160 0 0 {name=xfanout40 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6704 1160 0 0 {name=xfanout66 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7244 1160 0 0 {name=xfanout67 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7784 1160 0 0 {name=xfanout68 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8324 1160 0 0 {name=xfanout69 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8864 1160 0 0 {name=xoutput13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9404 1160 0 0 {name=xoutput14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9944 1160 0 0 {name=xoutput15 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 10484 1160 0 0 {name=xoutput16 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 11024 1160 0 0 {name=xoutput17 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 11564 1160 0 0 {name=xoutput18 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 12104 1160 0 0 {name=xoutput19 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 12644 1160 0 0 {name=xoutput20 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 13184 1160 0 0 {name=xoutput21 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 13724 1160 0 0 {name=xoutput22 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 14264 1160 0 0 {name=xoutput23 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 224 1280 0 0 {name=xoutput24 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 764 1280 0 0 {name=xoutput25 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1304 1280 0 0 {name=xoutput26 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1844 1280 0 0 {name=xoutput27 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2384 1280 0 0 {name=xoutput28 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2924 1280 0 0 {name=xoutput29 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3464 1280 0 0 {name=xoutput30 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4004 1280 0 0 {name=xoutput31 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4544 1280 0 0 {name=xoutput32 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5084 1280 0 0 {name=xclkload0 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5624 1280 0 0 {name=xclkload1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 6164 1280 0 0 {name=xclkload2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 6704 1280 0 0 {name=xclkload3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 7244 1280 0 0 {name=xclkload4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 7784 1280 0 0 {name=xclkload5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 8324 1280 0 0 {name=xclkload6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 8864 1280 0 0 {name=xclkload7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 9404 1280 0 0 {name=xclkload8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 9944 1280 0 0 {name=xclkload9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 10484 1280 0 0 {name=xclkload10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 11024 1280 0 0 {name=xclkload11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 11564 1280 0 0 {name=xclkload12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 12104 1280 0 0 {name=xclkload13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 12644 1280 0 0 {name=xmax_cap33 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 13184 1280 0 0 {name=xclkbuf_4_0_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 13724 1280 0 0 {name=xclkbuf_4_1_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 14264 1280 0 0 {name=xclkbuf_4_2_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 224 1400 0 0 {name=xclkbuf_4_3_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 764 1400 0 0 {name=xclkbuf_4_4_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 1304 1400 0 0 {name=xclkbuf_4_5_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 1844 1400 0 0 {name=xclkbuf_4_6_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 2384 1400 0 0 {name=xclkbuf_4_7_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 2924 1400 0 0 {name=xclkbuf_4_8_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 3464 1400 0 0 {name=xclkbuf_4_9_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 4004 1400 0 0 {name=xclkbuf_4_10_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 4544 1400 0 0 {name=xclkbuf_4_11_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 5084 1400 0 0 {name=xclkbuf_4_12_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 5624 1400 0 0 {name=xclkbuf_4_13_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 6164 1400 0 0 {name=xclkbuf_4_14_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 6704 1400 0 0 {name=xclkbuf_4_15_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 7244 1400 0 0 {name=xclkbuf_0_rclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 7784 1400 0 0 {name=xclkbuf_0_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 8324 1400 0 0 {name=xclkbuf_2_0__f_rclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 8864 1400 0 0 {name=xclkbuf_2_1__f_rclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 9404 1400 0 0 {name=xclkbuf_2_2__f_rclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 9944 1400 0 0 {name=xclkbuf_2_3__f_rclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 10484 1400 0 0 {name=xclkbuf_5_0__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 11024 1400 0 0 {name=xclkbuf_5_1__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 11564 1400 0 0 {name=xclkbuf_5_2__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 12104 1400 0 0 {name=xclkbuf_5_3__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 12644 1400 0 0 {name=xclkbuf_5_4__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 13184 1400 0 0 {name=xclkbuf_5_5__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 13724 1400 0 0 {name=xclkbuf_5_6__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 14264 1400 0 0 {name=xclkbuf_5_7__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 224 1520 0 0 {name=xclkbuf_5_8__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 764 1520 0 0 {name=xclkbuf_5_9__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 1304 1520 0 0 {name=xclkbuf_5_10__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 1844 1520 0 0 {name=xclkbuf_5_11__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 2384 1520 0 0 {name=xclkbuf_5_12__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 2924 1520 0 0 {name=xclkbuf_5_13__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 3464 1520 0 0 {name=xclkbuf_5_14__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 4004 1520 0 0 {name=xclkbuf_5_15__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 4544 1520 0 0 {name=xclkbuf_5_16__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 5084 1520 0 0 {name=xclkbuf_5_17__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 5624 1520 0 0 {name=xclkbuf_5_18__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 6164 1520 0 0 {name=xclkbuf_5_19__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 6704 1520 0 0 {name=xclkbuf_5_20__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 7244 1520 0 0 {name=xclkbuf_5_21__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 7784 1520 0 0 {name=xclkbuf_5_22__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 8324 1520 0 0 {name=xclkbuf_5_23__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 8864 1520 0 0 {name=xclkbuf_5_24__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 9404 1520 0 0 {name=xclkbuf_5_25__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 9944 1520 0 0 {name=xclkbuf_5_26__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 10484 1520 0 0 {name=xclkbuf_5_27__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 11024 1520 0 0 {name=xclkbuf_5_28__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 11564 1520 0 0 {name=xclkbuf_5_29__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 12104 1520 0 0 {name=xclkbuf_5_30__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 12644 1520 0 0 {name=xclkbuf_5_31__f_wclk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13184 1520 0 0 {name=xfanout39 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13724 1520 0 0 {name=xfanout41 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14264 1520 0 0 {name=xfanout42 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 224 1640 0 0 {name=xfanout45 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 764 1640 0 0 {name=xfanout48 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1304 1640 0 0 {name=xfanout49 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1844 1640 0 0 {name=xfanout52 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2384 1640 0 0 {name=xfanout53 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2924 1640 0 0 {name=xfanout54 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3464 1640 0 0 {name=xfanout55 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4004 1640 0 0 {name=xfanout56 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4544 1640 0 0 {name=xfanout57 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5084 1640 0 0 {name=xfanout58 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5624 1640 0 0 {name=xfanout59 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6164 1640 0 0 {name=xfanout60 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6704 1640 0 0 {name=xfanout61 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7244 1640 0 0 {name=xfanout62 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7784 1640 0 0 {name=xfanout63 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8324 1640 0 0 {name=xfanout64 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8864 1640 0 0 {name=xfanout65 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9404 1640 0 0 {name=xfanout70 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9944 1640 0 0 {name=xfanout71 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10484 1640 0 0 {name=xhold72 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11024 1640 0 0 {name=xhold73 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11564 1640 0 0 {name=xhold74 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12104 1640 0 0 {name=xhold75 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12644 1640 0 0 {name=xhold76 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13184 1640 0 0 {name=xhold77 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13724 1640 0 0 {name=xhold78 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14264 1640 0 0 {name=xhold79 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 224 1760 0 0 {name=xhold80 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 764 1760 0 0 {name=xhold81 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1304 1760 0 0 {name=xhold82 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1844 1760 0 0 {name=xhold83 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2384 1760 0 0 {name=xhold84 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2924 1760 0 0 {name=xhold85 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3464 1760 0 0 {name=xhold86 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4004 1760 0 0 {name=xhold87 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4544 1760 0 0 {name=xhold88 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5084 1760 0 0 {name=xhold89 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5624 1760 0 0 {name=xhold90 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6164 1760 0 0 {name=xhold91 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6704 1760 0 0 {name=xhold92 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7244 1760 0 0 {name=xhold93 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7784 1760 0 0 {name=xhold94 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8324 1760 0 0 {name=xhold95 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8864 1760 0 0 {name=xhold96 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9404 1760 0 0 {name=xhold97 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9944 1760 0 0 {name=xhold98 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10484 1760 0 0 {name=xhold99 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11024 1760 0 0 {name=xhold100 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11564 1760 0 0 {name=xhold101 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12104 1760 0 0 {name=xhold102 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12644 1760 0 0 {name=xhold103 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13184 1760 0 0 {name=xhold104 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13724 1760 0 0 {name=xhold105 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14264 1760 0 0 {name=xhold106 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 224 1880 0 0 {name=xhold107 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 764 1880 0 0 {name=xhold108 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1304 1880 0 0 {name=xhold109 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1844 1880 0 0 {name=xhold110 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2384 1880 0 0 {name=xhold111 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2924 1880 0 0 {name=xhold112 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3464 1880 0 0 {name=xhold113 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4004 1880 0 0 {name=xhold114 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4544 1880 0 0 {name=xhold115 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5084 1880 0 0 {name=xhold116 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5624 1880 0 0 {name=xhold117 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6164 1880 0 0 {name=xhold118 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6704 1880 0 0 {name=xhold119 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7244 1880 0 0 {name=xhold120 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7784 1880 0 0 {name=xhold121 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8324 1880 0 0 {name=xhold122 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8864 1880 0 0 {name=xhold123 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9404 1880 0 0 {name=xhold124 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9944 1880 0 0 {name=xhold125 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10484 1880 0 0 {name=xhold126 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11024 1880 0 0 {name=xhold127 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11564 1880 0 0 {name=xhold128 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12104 1880 0 0 {name=xhold129 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12644 1880 0 0 {name=xhold130 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13184 1880 0 0 {name=xhold131 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13724 1880 0 0 {name=xhold132 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14264 1880 0 0 {name=xhold133 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 224 2000 0 0 {name=xhold134 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 764 2000 0 0 {name=xhold135 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1304 2000 0 0 {name=xhold136 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1844 2000 0 0 {name=xhold137 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2384 2000 0 0 {name=xhold138 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2924 2000 0 0 {name=xhold139 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3464 2000 0 0 {name=xhold140 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4004 2000 0 0 {name=xhold141 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4544 2000 0 0 {name=xhold142 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5084 2000 0 0 {name=xhold143 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5624 2000 0 0 {name=xhold144 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6164 2000 0 0 {name=xhold145 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6704 2000 0 0 {name=xhold146 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7244 2000 0 0 {name=xhold147 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7784 2000 0 0 {name=xhold148 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8324 2000 0 0 {name=xhold149 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8864 2000 0 0 {name=xhold150 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9404 2000 0 0 {name=xhold151 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9944 2000 0 0 {name=xhold152 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10484 2000 0 0 {name=xhold153 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11024 2000 0 0 {name=xhold154 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11564 2000 0 0 {name=xhold155 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12104 2000 0 0 {name=xhold156 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12644 2000 0 0 {name=xhold157 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13184 2000 0 0 {name=xhold158 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13724 2000 0 0 {name=xhold159 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14264 2000 0 0 {name=xhold160 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 224 2120 0 0 {name=xhold161 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 764 2120 0 0 {name=xhold162 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1304 2120 0 0 {name=xhold163 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1844 2120 0 0 {name=xhold164 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2384 2120 0 0 {name=xhold165 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2924 2120 0 0 {name=xhold166 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3464 2120 0 0 {name=xhold167 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4004 2120 0 0 {name=xhold168 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4544 2120 0 0 {name=xhold169 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5084 2120 0 0 {name=xhold170 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5624 2120 0 0 {name=xhold171 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6164 2120 0 0 {name=xhold172 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6704 2120 0 0 {name=xhold173 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7244 2120 0 0 {name=xhold174 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7784 2120 0 0 {name=xhold175 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8324 2120 0 0 {name=xhold176 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8864 2120 0 0 {name=xhold177 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9404 2120 0 0 {name=xhold178 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9944 2120 0 0 {name=xhold179 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10484 2120 0 0 {name=xhold180 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11024 2120 0 0 {name=xhold181 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11564 2120 0 0 {name=xhold182 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12104 2120 0 0 {name=xhold183 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12644 2120 0 0 {name=xhold184 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13184 2120 0 0 {name=xhold185 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13724 2120 0 0 {name=xhold186 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14264 2120 0 0 {name=xhold187 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 224 2240 0 0 {name=xhold188 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 764 2240 0 0 {name=xhold189 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1304 2240 0 0 {name=xhold190 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1844 2240 0 0 {name=xhold191 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2384 2240 0 0 {name=xhold192 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2924 2240 0 0 {name=xhold193 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3464 2240 0 0 {name=xhold194 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4004 2240 0 0 {name=xhold195 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4544 2240 0 0 {name=xhold196 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5084 2240 0 0 {name=xhold197 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5624 2240 0 0 {name=xhold198 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6164 2240 0 0 {name=xhold199 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6704 2240 0 0 {name=xhold200 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7244 2240 0 0 {name=xhold201 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7784 2240 0 0 {name=xhold202 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8324 2240 0 0 {name=xhold203 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8864 2240 0 0 {name=xhold204 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9404 2240 0 0 {name=xhold205 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9944 2240 0 0 {name=xhold206 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10484 2240 0 0 {name=xhold207 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11024 2240 0 0 {name=xhold208 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11564 2240 0 0 {name=xhold209 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12104 2240 0 0 {name=xhold210 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12644 2240 0 0 {name=xhold211 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13184 2240 0 0 {name=xhold212 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13724 2240 0 0 {name=xhold213 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14264 2240 0 0 {name=xhold214 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 224 2360 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 764 2360 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1304 2360 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1844 2360 0 0 {name=xinput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2384 2360 0 0 {name=xinput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2924 2360 0 0 {name=xinput6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3464 2360 0 0 {name=xinput7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4004 2360 0 0 {name=xinput8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4544 2360 0 0 {name=xinput9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5084 2360 0 0 {name=xinput10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5624 2360 0 0 {name=xinput11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6164 2360 0 0 {name=xinput12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 264 2670 0 0 {name=x_362_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 804 2670 0 0 {name=x_374_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 1344 2670 0 0 {name=x_380_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 1884 2670 0 0 {name=x_325_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2424 2690 0 0 {name=x_396_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2964 2690 0 0 {name=x_404_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 3504 2690 0 0 {name=x_412_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 4044 2690 0 0 {name=x_420_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 4584 2690 0 0 {name=x_428_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 5124 2690 0 0 {name=x_436_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 5664 2690 0 0 {name=x_444_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 6204 2690 0 0 {name=x_452_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 6744 2690 0 0 {name=x_369_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 7284 2690 0 0 {name=x_387_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 7824 2710 0 0 {name=x_305_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 8364 2710 0 0 {name=x_315_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 8884 2650 0 0 {name=x_300_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 9424 2650 0 0 {name=x_310_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 9964 2650 0 0 {name=x_322_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 10504 2650 0 0 {name=x_332_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 11044 2650 0 0 {name=x_339_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 11584 2650 0 0 {name=x_342_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 12124 2650 0 0 {name=x_350_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 12664 2650 0 0 {name=x_364_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 13204 2650 0 0 {name=x_346_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 13744 2650 0 0 {name=x_363_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 14284 2650 0 0 {name=x_366_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 244 2950 0 0 {name=x_375_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 784 2950 0 0 {name=x_381_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 1324 2950 0 0 {name=x_455_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 1864 2950 0 0 {name=x_465_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 2404 2950 0 0 {name=x_582_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 2944 2970 0 0 {name=x_321_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 3484 2970 0 0 {name=x_328_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 4024 2970 0 0 {name=x_361_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 4564 2970 0 0 {name=x_373_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 5104 2970 0 0 {name=x_379_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 5644 2970 0 0 {name=x_464_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 6184 2990 0 0 {name=x_484_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 6724 2990 0 0 {name=x_547_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7244 2940 0 0 {name=x_281_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7784 2940 0 0 {name=x_282_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8324 2940 0 0 {name=x_283_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8864 2940 0 0 {name=x_284_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 9404 2940 0 0 {name=x_285_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 9944 2940 0 0 {name=x_286_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 10484 2940 0 0 {name=x_287_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 11024 2940 0 0 {name=x_288_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 11564 2940 0 0 {name=x_289_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 12104 2940 0 0 {name=x_308_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 12644 2940 0 0 {name=x_320_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13184 2950 0 0 {name=x_353_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13724 2950 0 0 {name=x_395_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14264 2950 0 0 {name=x_403_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 224 3250 0 0 {name=x_411_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 764 3250 0 0 {name=x_419_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1304 3250 0 0 {name=x_427_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1844 3250 0 0 {name=x_435_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2384 3250 0 0 {name=x_443_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2924 3250 0 0 {name=x_451_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3464 3250 0 0 {name=x_456_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4004 3250 0 0 {name=x_457_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4544 3250 0 0 {name=x_458_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5084 3250 0 0 {name=x_459_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5624 3250 0 0 {name=x_460_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6164 3250 0 0 {name=x_461_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6704 3250 0 0 {name=x_462_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7244 3250 0 0 {name=x_463_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7784 3250 0 0 {name=x_467_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8324 3250 0 0 {name=x_468_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8864 3250 0 0 {name=x_469_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9404 3250 0 0 {name=x_470_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9944 3250 0 0 {name=x_471_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10484 3250 0 0 {name=x_472_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11024 3250 0 0 {name=x_473_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11564 3250 0 0 {name=x_474_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12104 3250 0 0 {name=x_476_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12644 3250 0 0 {name=x_477_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13184 3250 0 0 {name=x_478_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13724 3250 0 0 {name=x_479_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14264 3250 0 0 {name=x_480_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 224 3550 0 0 {name=x_481_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 764 3550 0 0 {name=x_482_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1304 3550 0 0 {name=x_483_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1844 3550 0 0 {name=x_485_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2384 3550 0 0 {name=x_486_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2924 3550 0 0 {name=x_487_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3464 3550 0 0 {name=x_488_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4004 3550 0 0 {name=x_489_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4544 3550 0 0 {name=x_490_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5084 3550 0 0 {name=x_491_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5624 3550 0 0 {name=x_492_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6164 3550 0 0 {name=x_495_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6704 3550 0 0 {name=x_496_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7244 3550 0 0 {name=x_497_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7784 3550 0 0 {name=x_498_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8324 3550 0 0 {name=x_499_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8864 3550 0 0 {name=x_500_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9404 3550 0 0 {name=x_501_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9944 3550 0 0 {name=x_502_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10484 3550 0 0 {name=x_504_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11024 3550 0 0 {name=x_505_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11564 3550 0 0 {name=x_506_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12104 3550 0 0 {name=x_507_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12644 3550 0 0 {name=x_508_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13184 3550 0 0 {name=x_509_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13724 3550 0 0 {name=x_510_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14264 3550 0 0 {name=x_511_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 224 3850 0 0 {name=x_512_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 764 3850 0 0 {name=x_513_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1304 3850 0 0 {name=x_514_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1844 3850 0 0 {name=x_515_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2384 3850 0 0 {name=x_516_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2924 3850 0 0 {name=x_517_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3464 3850 0 0 {name=x_518_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4004 3850 0 0 {name=x_519_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4544 3850 0 0 {name=x_521_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5084 3850 0 0 {name=x_522_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5624 3850 0 0 {name=x_523_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6164 3850 0 0 {name=x_524_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6704 3850 0 0 {name=x_525_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7244 3850 0 0 {name=x_526_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7784 3850 0 0 {name=x_527_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8324 3850 0 0 {name=x_528_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8864 3850 0 0 {name=x_530_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9404 3850 0 0 {name=x_531_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9944 3850 0 0 {name=x_532_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10484 3850 0 0 {name=x_533_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11024 3850 0 0 {name=x_534_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11564 3850 0 0 {name=x_535_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12104 3850 0 0 {name=x_536_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12644 3850 0 0 {name=x_537_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13184 3850 0 0 {name=x_539_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13724 3850 0 0 {name=x_540_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14264 3850 0 0 {name=x_541_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 224 4150 0 0 {name=x_542_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 764 4150 0 0 {name=x_543_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1304 4150 0 0 {name=x_544_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1844 4150 0 0 {name=x_545_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2384 4150 0 0 {name=x_546_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2924 4150 0 0 {name=x_548_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3464 4150 0 0 {name=x_549_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4004 4150 0 0 {name=x_550_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4544 4150 0 0 {name=x_551_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5084 4150 0 0 {name=x_552_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5624 4150 0 0 {name=x_553_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6164 4150 0 0 {name=x_554_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6704 4150 0 0 {name=x_555_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7244 4150 0 0 {name=x_557_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7784 4150 0 0 {name=x_558_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8324 4150 0 0 {name=x_559_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8864 4150 0 0 {name=x_560_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9404 4150 0 0 {name=x_561_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9944 4150 0 0 {name=x_562_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10484 4150 0 0 {name=x_563_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11024 4150 0 0 {name=x_564_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11564 4150 0 0 {name=x_566_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12104 4150 0 0 {name=x_567_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12644 4150 0 0 {name=x_568_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13184 4150 0 0 {name=x_569_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13724 4150 0 0 {name=x_570_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14264 4150 0 0 {name=x_571_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 224 4450 0 0 {name=x_572_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 764 4450 0 0 {name=x_573_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1304 4450 0 0 {name=x_574_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1844 4450 0 0 {name=x_575_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2384 4450 0 0 {name=x_576_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2924 4450 0 0 {name=x_577_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3464 4450 0 0 {name=x_578_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4004 4450 0 0 {name=x_579_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4544 4450 0 0 {name=x_580_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5084 4450 0 0 {name=x_581_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5624 4450 0 0 {name=x_583_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6164 4450 0 0 {name=x_584_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6704 4450 0 0 {name=x_585_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7244 4450 0 0 {name=x_586_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7784 4450 0 0 {name=x_587_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8324 4450 0 0 {name=x_588_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8864 4450 0 0 {name=x_589_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9404 4450 0 0 {name=x_590_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9944 4450 0 0 {name=x_592_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10484 4450 0 0 {name=x_593_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11024 4450 0 0 {name=x_594_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11564 4450 0 0 {name=x_595_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12104 4450 0 0 {name=x_596_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12644 4450 0 0 {name=x_597_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13184 4450 0 0 {name=x_598_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13724 4450 0 0 {name=x_599_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 14264 4490 0 0 {name=x_389_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 224 4790 0 0 {name=x_390_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 764 4790 0 0 {name=x_393_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 1304 4790 0 0 {name=x_394_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 1844 4790 0 0 {name=x_397_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 2384 4790 0 0 {name=x_399_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 2924 4790 0 0 {name=x_401_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 3464 4790 0 0 {name=x_402_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 4004 4790 0 0 {name=x_405_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 4544 4790 0 0 {name=x_407_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 5084 4790 0 0 {name=x_409_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 5624 4790 0 0 {name=x_410_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 6164 4790 0 0 {name=x_413_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 6704 4790 0 0 {name=x_415_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 7244 4790 0 0 {name=x_417_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 7784 4790 0 0 {name=x_418_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 8324 4790 0 0 {name=x_421_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 8864 4790 0 0 {name=x_423_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 9404 4790 0 0 {name=x_425_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 9944 4790 0 0 {name=x_426_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 10484 4790 0 0 {name=x_429_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 11024 4790 0 0 {name=x_431_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 11564 4790 0 0 {name=x_433_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 12104 4790 0 0 {name=x_434_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 12644 4790 0 0 {name=x_437_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 13184 4790 0 0 {name=x_439_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 13724 4790 0 0 {name=x_441_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 14264 4790 0 0 {name=x_442_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 224 5090 0 0 {name=x_445_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 764 5090 0 0 {name=x_447_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 1304 5090 0 0 {name=x_449_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 1844 5090 0 0 {name=x_450_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 2404 5050 0 0 {name=x_311_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 2944 5050 0 0 {name=x_347_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 3484 5050 0 0 {name=x_351_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 4024 5050 0 0 {name=x_359_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 4564 5050 0 0 {name=x_360_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5104 5050 0 0 {name=x_367_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5644 5050 0 0 {name=x_377_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 6184 5050 0 0 {name=x_378_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 6724 5050 0 0 {name=x_383_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 7264 5050 0 0 {name=x_385_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 7804 5050 0 0 {name=x_466_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 8344 5050 0 0 {name=x_475_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 8884 5050 0 0 {name=x_494_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 9424 5050 0 0 {name=x_503_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 9964 5050 0 0 {name=x_520_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 10504 5050 0 0 {name=x_529_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 11044 5050 0 0 {name=x_538_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 11584 5050 0 0 {name=x_556_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 12124 5050 0 0 {name=x_565_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 12664 5050 0 0 {name=x_591_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 13204 5050 0 0 {name=x_354_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 13744 5050 0 0 {name=x_384_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3b_2.sym} 14284 5070 0 0 {name=x_319_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 244 5350 0 0 {name=x_299_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 784 5350 0 0 {name=x_312_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1324 5350 0 0 {name=x_313_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1864 5350 0 0 {name=x_323_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2404 5350 0 0 {name=x_324_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2944 5350 0 0 {name=x_326_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3484 5350 0 0 {name=x_329_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4024 5350 0 0 {name=x_330_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4564 5350 0 0 {name=x_333_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 5104 5350 0 0 {name=x_334_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 5644 5350 0 0 {name=x_338_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 6184 5350 0 0 {name=x_340_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 6724 5350 0 0 {name=x_343_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 7264 5350 0 0 {name=x_344_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 7804 5350 0 0 {name=x_382_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 8344 5350 0 0 {name=x_454_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 8884 5350 0 0 {name=x_493_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 9444 5370 0 0 {name=x_392_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 9984 5370 0 0 {name=x_400_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 10524 5370 0 0 {name=x_408_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 11064 5370 0 0 {name=x_416_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 11604 5370 0 0 {name=x_424_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 12144 5370 0 0 {name=x_432_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 12684 5370 0 0 {name=x_440_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 13224 5370 0 0 {name=x_448_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21bai_2.sym} 13764 5370 0 0 {name=x_356_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22ai_2.sym} 14304 5390 0 0 {name=x_306_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o41a_2.sym} 264 5710 0 0 {name=x_309_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 804 5710 0 0 {name=x_318_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 1324 5650 0 0 {name=x_301_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 1864 5650 0 0 {name=x_358_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 2404 5650 0 0 {name=x_365_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 2944 5650 0 0 {name=x_371_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 3484 5650 0 0 {name=x_376_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4024 5650 0 0 {name=x_391_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4564 5650 0 0 {name=x_398_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5104 5650 0 0 {name=x_406_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5644 5650 0 0 {name=x_414_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 6184 5650 0 0 {name=x_422_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 6724 5650 0 0 {name=x_430_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 7264 5650 0 0 {name=x_438_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 7804 5650 0 0 {name=x_446_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 8344 5670 0 0 {name=x_453_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 8884 5690 0 0 {name=x_307_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 9424 5650 0 0 {name=x_290_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 9964 5650 0 0 {name=x_292_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 10504 5650 0 0 {name=x_293_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 11044 5650 0 0 {name=x_294_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 11584 5650 0 0 {name=x_295_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 12124 5650 0 0 {name=x_297_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 12664 5650 0 0 {name=x_298_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 13204 5650 0 0 {name=x_303_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 13744 5650 0 0 {name=x_316_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 14284 5650 0 0 {name=x_317_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 244 5950 0 0 {name=x_327_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 784 5950 0 0 {name=x_331_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 1324 5950 0 0 {name=x_335_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 1864 5950 0 0 {name=x_337_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 2404 5950 0 0 {name=x_341_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 2944 5950 0 0 {name=x_345_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 3484 5950 0 0 {name=x_349_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 4024 5950 0 0 {name=x_352_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 4564 5950 0 0 {name=x_370_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 5104 5950 0 0 {name=x_372_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 5644 5950 0 0 {name=x_386_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 6184 5950 0 0 {name=x_388_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 6724 5950 0 0 {name=x_291_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 7264 5950 0 0 {name=x_296_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 7804 5950 0 0 {name=x_302_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 8344 5950 0 0 {name=x_304_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 8884 5950 0 0 {name=x_314_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 9424 5950 0 0 {name=x_336_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 9964 5950 0 0 {name=x_348_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 10504 5950 0 0 {name=x_355_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 11044 5950 0 0 {name=x_357_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 11584 5950 0 0 {name=x_368_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 184 10 0 0 {name=l1 lab=clknet_2_3__leaf_rclk}
C {devices/lab_pin.sym} 184 30 0 0 {name=l2 lab=rbin_n_0_}
C {devices/lab_pin.sym} 184 50 0 0 {name=l3 lab=net67}
C {devices/lab_pin.sym} 364 10 0 1 {name=l4 lab=rbin_0_}
C {devices/lab_pin.sym} 724 10 0 0 {name=l5 lab=clknet_2_3__leaf_rclk}
C {devices/lab_pin.sym} 724 30 0 0 {name=l6 lab=rbin_n_1_}
C {devices/lab_pin.sym} 724 50 0 0 {name=l7 lab=net67}
C {devices/lab_pin.sym} 904 10 0 1 {name=l8 lab=rbin_1_}
C {devices/lab_pin.sym} 1264 10 0 0 {name=l9 lab=clknet_2_2__leaf_rclk}
C {devices/lab_pin.sym} 1264 30 0 0 {name=l10 lab=rbin_n_2_}
C {devices/lab_pin.sym} 1264 50 0 0 {name=l11 lab=net67}
C {devices/lab_pin.sym} 1444 10 0 1 {name=l12 lab=rbin_2_}
C {devices/lab_pin.sym} 1804 10 0 0 {name=l13 lab=clknet_2_2__leaf_rclk}
C {devices/lab_pin.sym} 1804 30 0 0 {name=l14 lab=rbin_n_3_}
C {devices/lab_pin.sym} 1804 50 0 0 {name=l15 lab=net66}
C {devices/lab_pin.sym} 1984 10 0 1 {name=l16 lab=rbin_3_}
C {devices/lab_pin.sym} 2344 10 0 0 {name=l17 lab=clknet_2_2__leaf_rclk}
C {devices/lab_pin.sym} 2344 30 0 0 {name=l18 lab=rbin_n_4_}
C {devices/lab_pin.sym} 2344 50 0 0 {name=l19 lab=net66}
C {devices/lab_pin.sym} 2524 10 0 1 {name=l20 lab=rbin_4_}
C {devices/lab_pin.sym} 2884 10 0 0 {name=l21 lab=clknet_2_3__leaf_rclk}
C {devices/lab_pin.sym} 2884 30 0 0 {name=l22 lab=rgray_n_0_}
C {devices/lab_pin.sym} 2884 50 0 0 {name=l23 lab=net67}
C {devices/lab_pin.sym} 3064 10 0 1 {name=l24 lab=rgray_0_}
C {devices/lab_pin.sym} 3424 10 0 0 {name=l25 lab=clknet_2_3__leaf_rclk}
C {devices/lab_pin.sym} 3424 30 0 0 {name=l26 lab=rgray_n_1_}
C {devices/lab_pin.sym} 3424 50 0 0 {name=l27 lab=net67}
C {devices/lab_pin.sym} 3604 10 0 1 {name=l28 lab=rgray_1_}
C {devices/lab_pin.sym} 3964 10 0 0 {name=l29 lab=clknet_2_2__leaf_rclk}
C {devices/lab_pin.sym} 3964 30 0 0 {name=l30 lab=rgray_n_2_}
C {devices/lab_pin.sym} 3964 50 0 0 {name=l31 lab=net67}
C {devices/lab_pin.sym} 4144 10 0 1 {name=l32 lab=rgray_2_}
C {devices/lab_pin.sym} 4504 10 0 0 {name=l33 lab=clknet_2_2__leaf_rclk}
C {devices/lab_pin.sym} 4504 30 0 0 {name=l34 lab=rgray_n_3_}
C {devices/lab_pin.sym} 4504 50 0 0 {name=l35 lab=net66}
C {devices/lab_pin.sym} 4684 10 0 1 {name=l36 lab=rgray_3_}
C {devices/lab_pin.sym} 5044 10 0 0 {name=l37 lab=clknet_5_22__leaf_wclk}
C {devices/lab_pin.sym} 5044 30 0 0 {name=l38 lab=wbin_n_0_}
C {devices/lab_pin.sym} 5044 50 0 0 {name=l39 lab=net69}
C {devices/lab_pin.sym} 5224 10 0 1 {name=l40 lab=wbin_0_}
C {devices/lab_pin.sym} 5584 10 0 0 {name=l41 lab=clknet_5_22__leaf_wclk}
C {devices/lab_pin.sym} 5584 30 0 0 {name=l42 lab=wbin_n_1_}
C {devices/lab_pin.sym} 5584 50 0 0 {name=l43 lab=net69}
C {devices/lab_pin.sym} 5764 10 0 1 {name=l44 lab=wbin_1_}
C {devices/lab_pin.sym} 6124 10 0 0 {name=l45 lab=clknet_5_23__leaf_wclk}
C {devices/lab_pin.sym} 6124 30 0 0 {name=l46 lab=wbin_n_2_}
C {devices/lab_pin.sym} 6124 50 0 0 {name=l47 lab=net69}
C {devices/lab_pin.sym} 6304 10 0 1 {name=l48 lab=wbin_2_}
C {devices/lab_pin.sym} 6664 10 0 0 {name=l49 lab=clknet_5_23__leaf_wclk}
C {devices/lab_pin.sym} 6664 30 0 0 {name=l50 lab=wbin_n_3_}
C {devices/lab_pin.sym} 6664 50 0 0 {name=l51 lab=net68}
C {devices/lab_pin.sym} 6844 10 0 1 {name=l52 lab=wbin_3_}
C {devices/lab_pin.sym} 7204 10 0 0 {name=l53 lab=clknet_5_29__leaf_wclk}
C {devices/lab_pin.sym} 7204 30 0 0 {name=l54 lab=wbin_n_4_}
C {devices/lab_pin.sym} 7204 50 0 0 {name=l55 lab=net68}
C {devices/lab_pin.sym} 7384 10 0 1 {name=l56 lab=u_w2r_d_4_}
C {devices/lab_pin.sym} 7744 10 0 0 {name=l57 lab=clknet_5_22__leaf_wclk}
C {devices/lab_pin.sym} 7744 30 0 0 {name=l58 lab=wgray_n_0_}
C {devices/lab_pin.sym} 7744 50 0 0 {name=l59 lab=net69}
C {devices/lab_pin.sym} 7924 10 0 1 {name=l60 lab=u_w2r_d_0_}
C {devices/lab_pin.sym} 8284 10 0 0 {name=l61 lab=clknet_5_23__leaf_wclk}
C {devices/lab_pin.sym} 8284 30 0 0 {name=l62 lab=wgray_n_1_}
C {devices/lab_pin.sym} 8284 50 0 0 {name=l63 lab=net69}
C {devices/lab_pin.sym} 8464 10 0 1 {name=l64 lab=u_w2r_d_1_}
C {devices/lab_pin.sym} 8824 10 0 0 {name=l65 lab=clknet_5_23__leaf_wclk}
C {devices/lab_pin.sym} 8824 30 0 0 {name=l66 lab=wgray_n_2_}
C {devices/lab_pin.sym} 8824 50 0 0 {name=l67 lab=net69}
C {devices/lab_pin.sym} 9004 10 0 1 {name=l68 lab=u_w2r_d_2_}
C {devices/lab_pin.sym} 9364 10 0 0 {name=l69 lab=clknet_5_29__leaf_wclk}
C {devices/lab_pin.sym} 9364 30 0 0 {name=l70 lab=wgray_n_3_}
C {devices/lab_pin.sym} 9364 50 0 0 {name=l71 lab=net68}
C {devices/lab_pin.sym} 9544 10 0 1 {name=l72 lab=u_w2r_d_3_}
C {devices/lab_pin.sym} 9904 10 0 0 {name=l73 lab=clknet_5_29__leaf_wclk}
C {devices/lab_pin.sym} 9904 30 0 0 {name=l74 lab=net73}
C {devices/lab_pin.sym} 9904 50 0 0 {name=l75 lab=net68}
C {devices/lab_pin.sym} 10084 10 0 1 {name=l76 lab=rgray_w_0_}
C {devices/lab_pin.sym} 10444 10 0 0 {name=l77 lab=clknet_5_31__leaf_wclk}
C {devices/lab_pin.sym} 10444 30 0 0 {name=l78 lab=net78}
C {devices/lab_pin.sym} 10444 50 0 0 {name=l79 lab=net68}
C {devices/lab_pin.sym} 10624 10 0 1 {name=l80 lab=rgray_w_1_}
C {devices/lab_pin.sym} 10984 10 0 0 {name=l81 lab=clknet_5_31__leaf_wclk}
C {devices/lab_pin.sym} 10984 30 0 0 {name=l82 lab=net76}
C {devices/lab_pin.sym} 10984 50 0 0 {name=l83 lab=net68}
C {devices/lab_pin.sym} 11164 10 0 1 {name=l84 lab=rgray_w_2_}
C {devices/lab_pin.sym} 11524 10 0 0 {name=l85 lab=clknet_5_29__leaf_wclk}
C {devices/lab_pin.sym} 11524 30 0 0 {name=l86 lab=net74}
C {devices/lab_pin.sym} 11524 50 0 0 {name=l87 lab=net68}
C {devices/lab_pin.sym} 11704 10 0 1 {name=l88 lab=rgray_w_3_}
C {devices/lab_pin.sym} 12064 10 0 0 {name=l89 lab=clknet_5_30__leaf_wclk}
C {devices/lab_pin.sym} 12064 30 0 0 {name=l90 lab=net72}
C {devices/lab_pin.sym} 12064 50 0 0 {name=l91 lab=net68}
C {devices/lab_pin.sym} 12244 10 0 1 {name=l92 lab=rbin_w_4_}
C {devices/lab_pin.sym} 12604 10 0 0 {name=l93 lab=clknet_5_31__leaf_wclk}
C {devices/lab_pin.sym} 12604 30 0 0 {name=l94 lab=rgray_0_}
C {devices/lab_pin.sym} 12604 50 0 0 {name=l95 lab=net68}
C {devices/lab_pin.sym} 12784 10 0 1 {name=l96 lab=u_r2w_meta_0_}
C {devices/lab_pin.sym} 13144 10 0 0 {name=l97 lab=clknet_5_31__leaf_wclk}
C {devices/lab_pin.sym} 13144 30 0 0 {name=l98 lab=rgray_1_}
C {devices/lab_pin.sym} 13144 50 0 0 {name=l99 lab=net68}
C {devices/lab_pin.sym} 13324 10 0 1 {name=l100 lab=u_r2w_meta_1_}
C {devices/lab_pin.sym} 13684 10 0 0 {name=l101 lab=clknet_5_30__leaf_wclk}
C {devices/lab_pin.sym} 13684 30 0 0 {name=l102 lab=rgray_2_}
C {devices/lab_pin.sym} 13684 50 0 0 {name=l103 lab=net69}
C {devices/lab_pin.sym} 13864 10 0 1 {name=l104 lab=u_r2w_meta_2_}
C {devices/lab_pin.sym} 14224 10 0 0 {name=l105 lab=clknet_5_28__leaf_wclk}
C {devices/lab_pin.sym} 14224 30 0 0 {name=l106 lab=rgray_3_}
C {devices/lab_pin.sym} 14224 50 0 0 {name=l107 lab=net69}
C {devices/lab_pin.sym} 14404 10 0 1 {name=l108 lab=u_r2w_meta_3_}
C {devices/lab_pin.sym} 184 150 0 0 {name=l109 lab=clknet_5_28__leaf_wclk}
C {devices/lab_pin.sym} 184 170 0 0 {name=l110 lab=rbin_4_}
C {devices/lab_pin.sym} 184 190 0 0 {name=l111 lab=net69}
C {devices/lab_pin.sym} 364 150 0 1 {name=l112 lab=u_r2w_meta_4_}
C {devices/lab_pin.sym} 724 150 0 0 {name=l113 lab=clknet_2_1__leaf_rclk}
C {devices/lab_pin.sym} 724 170 0 0 {name=l114 lab=net79}
C {devices/lab_pin.sym} 724 190 0 0 {name=l115 lab=net66}
C {devices/lab_pin.sym} 904 150 0 1 {name=l116 lab=u_w2r_q_0_}
C {devices/lab_pin.sym} 1264 150 0 0 {name=l117 lab=clknet_2_1__leaf_rclk}
C {devices/lab_pin.sym} 1264 170 0 0 {name=l118 lab=net75}
C {devices/lab_pin.sym} 1264 190 0 0 {name=l119 lab=net66}
C {devices/lab_pin.sym} 1444 150 0 1 {name=l120 lab=u_w2r_q_1_}
C {devices/lab_pin.sym} 1804 150 0 0 {name=l121 lab=clknet_2_1__leaf_rclk}
C {devices/lab_pin.sym} 1804 170 0 0 {name=l122 lab=net81}
C {devices/lab_pin.sym} 1804 190 0 0 {name=l123 lab=net66}
C {devices/lab_pin.sym} 1984 150 0 1 {name=l124 lab=u_w2r_q_2_}
C {devices/lab_pin.sym} 2344 150 0 0 {name=l125 lab=clknet_2_0__leaf_rclk}
C {devices/lab_pin.sym} 2344 170 0 0 {name=l126 lab=net77}
C {devices/lab_pin.sym} 2344 190 0 0 {name=l127 lab=net66}
C {devices/lab_pin.sym} 2524 150 0 1 {name=l128 lab=u_w2r_q_3_}
C {devices/lab_pin.sym} 2884 150 0 0 {name=l129 lab=clknet_2_0__leaf_rclk}
C {devices/lab_pin.sym} 2884 170 0 0 {name=l130 lab=net80}
C {devices/lab_pin.sym} 2884 190 0 0 {name=l131 lab=net66}
C {devices/lab_pin.sym} 3064 150 0 1 {name=l132 lab=u_w2r_q_4_}
C {devices/lab_pin.sym} 3424 150 0 0 {name=l133 lab=clknet_2_1__leaf_rclk}
C {devices/lab_pin.sym} 3424 170 0 0 {name=l134 lab=u_w2r_d_0_}
C {devices/lab_pin.sym} 3424 190 0 0 {name=l135 lab=net67}
C {devices/lab_pin.sym} 3604 150 0 1 {name=l136 lab=u_w2r_meta_0_}
C {devices/lab_pin.sym} 3964 150 0 0 {name=l137 lab=clknet_2_0__leaf_rclk}
C {devices/lab_pin.sym} 3964 170 0 0 {name=l138 lab=u_w2r_d_1_}
C {devices/lab_pin.sym} 3964 190 0 0 {name=l139 lab=net67}
C {devices/lab_pin.sym} 4144 150 0 1 {name=l140 lab=u_w2r_meta_1_}
C {devices/lab_pin.sym} 4504 150 0 0 {name=l141 lab=clknet_2_1__leaf_rclk}
C {devices/lab_pin.sym} 4504 170 0 0 {name=l142 lab=u_w2r_d_2_}
C {devices/lab_pin.sym} 4504 190 0 0 {name=l143 lab=net67}
C {devices/lab_pin.sym} 4684 150 0 1 {name=l144 lab=u_w2r_meta_2_}
C {devices/lab_pin.sym} 5044 150 0 0 {name=l145 lab=clknet_2_0__leaf_rclk}
C {devices/lab_pin.sym} 5044 170 0 0 {name=l146 lab=u_w2r_d_3_}
C {devices/lab_pin.sym} 5044 190 0 0 {name=l147 lab=net66}
C {devices/lab_pin.sym} 5224 150 0 1 {name=l148 lab=u_w2r_meta_3_}
C {devices/lab_pin.sym} 5584 150 0 0 {name=l149 lab=clknet_2_0__leaf_rclk}
C {devices/lab_pin.sym} 5584 170 0 0 {name=l150 lab=u_w2r_d_4_}
C {devices/lab_pin.sym} 5584 190 0 0 {name=l151 lab=net66}
C {devices/lab_pin.sym} 5764 150 0 1 {name=l152 lab=u_w2r_meta_4_}
C {devices/lab_pin.sym} 6124 150 0 0 {name=l153 lab=clknet_5_7__leaf_wclk}
C {devices/lab_pin.sym} 6124 170 0 0 {name=l154 lab=_000_}
C {devices/lab_pin.sym} 6304 150 0 1 {name=l155 lab=mem_0__0_}
C {devices/lab_pin.sym} 6664 150 0 0 {name=l156 lab=clknet_5_7__leaf_wclk}
C {devices/lab_pin.sym} 6664 170 0 0 {name=l157 lab=_001_}
C {devices/lab_pin.sym} 6844 150 0 1 {name=l158 lab=mem_0__1_}
C {devices/lab_pin.sym} 7204 150 0 0 {name=l159 lab=clknet_5_6__leaf_wclk}
C {devices/lab_pin.sym} 7204 170 0 0 {name=l160 lab=_002_}
C {devices/lab_pin.sym} 7384 150 0 1 {name=l161 lab=mem_0__2_}
C {devices/lab_pin.sym} 7744 150 0 0 {name=l162 lab=clknet_5_3__leaf_wclk}
C {devices/lab_pin.sym} 7744 170 0 0 {name=l163 lab=_003_}
C {devices/lab_pin.sym} 7924 150 0 1 {name=l164 lab=mem_0__3_}
C {devices/lab_pin.sym} 8284 150 0 0 {name=l165 lab=clknet_5_9__leaf_wclk}
C {devices/lab_pin.sym} 8284 170 0 0 {name=l166 lab=_004_}
C {devices/lab_pin.sym} 8464 150 0 1 {name=l167 lab=mem_0__4_}
C {devices/lab_pin.sym} 8824 150 0 0 {name=l168 lab=clknet_5_10__leaf_wclk}
C {devices/lab_pin.sym} 8824 170 0 0 {name=l169 lab=_005_}
C {devices/lab_pin.sym} 9004 150 0 1 {name=l170 lab=mem_0__5_}
C {devices/lab_pin.sym} 9364 150 0 0 {name=l171 lab=clknet_5_14__leaf_wclk}
C {devices/lab_pin.sym} 9364 170 0 0 {name=l172 lab=_006_}
C {devices/lab_pin.sym} 9544 150 0 1 {name=l173 lab=mem_0__6_}
C {devices/lab_pin.sym} 9904 150 0 0 {name=l174 lab=clknet_5_13__leaf_wclk}
C {devices/lab_pin.sym} 9904 170 0 0 {name=l175 lab=_007_}
C {devices/lab_pin.sym} 10084 150 0 1 {name=l176 lab=mem_0__7_}
C {devices/lab_pin.sym} 10444 150 0 0 {name=l177 lab=clknet_5_30__leaf_wclk}
C {devices/lab_pin.sym} 10444 170 0 0 {name=l178 lab=_008_}
C {devices/lab_pin.sym} 10624 150 0 1 {name=l179 lab=mem_10__0_}
C {devices/lab_pin.sym} 10984 150 0 0 {name=l180 lab=clknet_5_24__leaf_wclk}
C {devices/lab_pin.sym} 10984 170 0 0 {name=l181 lab=_009_}
C {devices/lab_pin.sym} 11164 150 0 1 {name=l182 lab=mem_10__1_}
C {devices/lab_pin.sym} 11524 150 0 0 {name=l183 lab=clknet_5_25__leaf_wclk}
C {devices/lab_pin.sym} 11524 170 0 0 {name=l184 lab=_010_}
C {devices/lab_pin.sym} 11704 150 0 1 {name=l185 lab=mem_10__2_}
C {devices/lab_pin.sym} 12064 150 0 0 {name=l186 lab=clknet_5_26__leaf_wclk}
C {devices/lab_pin.sym} 12064 170 0 0 {name=l187 lab=_011_}
C {devices/lab_pin.sym} 12244 150 0 1 {name=l188 lab=mem_10__3_}
C {devices/lab_pin.sym} 12604 150 0 0 {name=l189 lab=clknet_5_12__leaf_wclk}
C {devices/lab_pin.sym} 12604 170 0 0 {name=l190 lab=_012_}
C {devices/lab_pin.sym} 12784 150 0 1 {name=l191 lab=mem_10__4_}
C {devices/lab_pin.sym} 13144 150 0 0 {name=l192 lab=clknet_5_13__leaf_wclk}
C {devices/lab_pin.sym} 13144 170 0 0 {name=l193 lab=_013_}
C {devices/lab_pin.sym} 13324 150 0 1 {name=l194 lab=mem_10__5_}
C {devices/lab_pin.sym} 13684 150 0 0 {name=l195 lab=clknet_5_14__leaf_wclk}
C {devices/lab_pin.sym} 13684 170 0 0 {name=l196 lab=_014_}
C {devices/lab_pin.sym} 13864 150 0 1 {name=l197 lab=mem_10__6_}
C {devices/lab_pin.sym} 14224 150 0 0 {name=l198 lab=clknet_5_27__leaf_wclk}
C {devices/lab_pin.sym} 14224 170 0 0 {name=l199 lab=_015_}
C {devices/lab_pin.sym} 14404 150 0 1 {name=l200 lab=mem_10__7_}
C {devices/lab_pin.sym} 184 290 0 0 {name=l201 lab=clknet_5_24__leaf_wclk}
C {devices/lab_pin.sym} 184 310 0 0 {name=l202 lab=_016_}
C {devices/lab_pin.sym} 364 290 0 1 {name=l203 lab=mem_11__0_}
C {devices/lab_pin.sym} 724 290 0 0 {name=l204 lab=clknet_5_25__leaf_wclk}
C {devices/lab_pin.sym} 724 310 0 0 {name=l205 lab=_017_}
C {devices/lab_pin.sym} 904 290 0 1 {name=l206 lab=mem_11__1_}
C {devices/lab_pin.sym} 1264 290 0 0 {name=l207 lab=clknet_5_25__leaf_wclk}
C {devices/lab_pin.sym} 1264 310 0 0 {name=l208 lab=_018_}
C {devices/lab_pin.sym} 1444 290 0 1 {name=l209 lab=mem_11__2_}
C {devices/lab_pin.sym} 1804 290 0 0 {name=l210 lab=clknet_5_27__leaf_wclk}
C {devices/lab_pin.sym} 1804 310 0 0 {name=l211 lab=_019_}
C {devices/lab_pin.sym} 1984 290 0 1 {name=l212 lab=mem_11__3_}
C {devices/lab_pin.sym} 2344 290 0 0 {name=l213 lab=clknet_5_15__leaf_wclk}
C {devices/lab_pin.sym} 2344 310 0 0 {name=l214 lab=_020_}
C {devices/lab_pin.sym} 2524 290 0 1 {name=l215 lab=mem_11__4_}
C {devices/lab_pin.sym} 2884 290 0 0 {name=l216 lab=clknet_5_15__leaf_wclk}
C {devices/lab_pin.sym} 2884 310 0 0 {name=l217 lab=_021_}
C {devices/lab_pin.sym} 3064 290 0 1 {name=l218 lab=mem_11__5_}
C {devices/lab_pin.sym} 3424 290 0 0 {name=l219 lab=clknet_5_14__leaf_wclk}
C {devices/lab_pin.sym} 3424 310 0 0 {name=l220 lab=_022_}
C {devices/lab_pin.sym} 3604 290 0 1 {name=l221 lab=mem_11__6_}
C {devices/lab_pin.sym} 3964 290 0 0 {name=l222 lab=clknet_5_26__leaf_wclk}
C {devices/lab_pin.sym} 3964 310 0 0 {name=l223 lab=_023_}
C {devices/lab_pin.sym} 4144 290 0 1 {name=l224 lab=mem_11__7_}
C {devices/lab_pin.sym} 4504 290 0 0 {name=l225 lab=clknet_5_21__leaf_wclk}
C {devices/lab_pin.sym} 4504 310 0 0 {name=l226 lab=_024_}
C {devices/lab_pin.sym} 4684 290 0 1 {name=l227 lab=mem_12__0_}
C {devices/lab_pin.sym} 5044 290 0 0 {name=l228 lab=clknet_5_17__leaf_wclk}
C {devices/lab_pin.sym} 5044 310 0 0 {name=l229 lab=_025_}
C {devices/lab_pin.sym} 5224 290 0 1 {name=l230 lab=mem_12__1_}
C {devices/lab_pin.sym} 5584 290 0 0 {name=l231 lab=clknet_5_16__leaf_wclk}
C {devices/lab_pin.sym} 5584 310 0 0 {name=l232 lab=_026_}
C {devices/lab_pin.sym} 5764 290 0 1 {name=l233 lab=mem_12__2_}
C {devices/lab_pin.sym} 6124 290 0 0 {name=l234 lab=clknet_5_21__leaf_wclk}
C {devices/lab_pin.sym} 6124 310 0 0 {name=l235 lab=_027_}
C {devices/lab_pin.sym} 6304 290 0 1 {name=l236 lab=mem_12__3_}
C {devices/lab_pin.sym} 6664 290 0 0 {name=l237 lab=clknet_5_16__leaf_wclk}
C {devices/lab_pin.sym} 6664 310 0 0 {name=l238 lab=_028_}
C {devices/lab_pin.sym} 6844 290 0 1 {name=l239 lab=mem_12__4_}
C {devices/lab_pin.sym} 7204 290 0 0 {name=l240 lab=clknet_5_19__leaf_wclk}
C {devices/lab_pin.sym} 7204 310 0 0 {name=l241 lab=_029_}
C {devices/lab_pin.sym} 7384 290 0 1 {name=l242 lab=mem_12__5_}
C {devices/lab_pin.sym} 7744 290 0 0 {name=l243 lab=clknet_5_18__leaf_wclk}
C {devices/lab_pin.sym} 7744 310 0 0 {name=l244 lab=_030_}
C {devices/lab_pin.sym} 7924 290 0 1 {name=l245 lab=mem_12__6_}
C {devices/lab_pin.sym} 8284 290 0 0 {name=l246 lab=clknet_5_22__leaf_wclk}
C {devices/lab_pin.sym} 8284 310 0 0 {name=l247 lab=_031_}
C {devices/lab_pin.sym} 8464 290 0 1 {name=l248 lab=mem_12__7_}
C {devices/lab_pin.sym} 8824 290 0 0 {name=l249 lab=clknet_5_21__leaf_wclk}
C {devices/lab_pin.sym} 8824 310 0 0 {name=l250 lab=_032_}
C {devices/lab_pin.sym} 9004 290 0 1 {name=l251 lab=mem_13__0_}
C {devices/lab_pin.sym} 9364 290 0 0 {name=l252 lab=clknet_5_17__leaf_wclk}
C {devices/lab_pin.sym} 9364 310 0 0 {name=l253 lab=_033_}
C {devices/lab_pin.sym} 9544 290 0 1 {name=l254 lab=mem_13__1_}
C {devices/lab_pin.sym} 9904 290 0 0 {name=l255 lab=clknet_5_16__leaf_wclk}
C {devices/lab_pin.sym} 9904 310 0 0 {name=l256 lab=_034_}
C {devices/lab_pin.sym} 10084 290 0 1 {name=l257 lab=mem_13__2_}
C {devices/lab_pin.sym} 10444 290 0 0 {name=l258 lab=clknet_5_20__leaf_wclk}
C {devices/lab_pin.sym} 10444 310 0 0 {name=l259 lab=_035_}
C {devices/lab_pin.sym} 10624 290 0 1 {name=l260 lab=mem_13__3_}
C {devices/lab_pin.sym} 10984 290 0 0 {name=l261 lab=clknet_5_16__leaf_wclk}
C {devices/lab_pin.sym} 10984 310 0 0 {name=l262 lab=_036_}
C {devices/lab_pin.sym} 11164 290 0 1 {name=l263 lab=mem_13__4_}
C {devices/lab_pin.sym} 11524 290 0 0 {name=l264 lab=clknet_5_19__leaf_wclk}
C {devices/lab_pin.sym} 11524 310 0 0 {name=l265 lab=_037_}
C {devices/lab_pin.sym} 11704 290 0 1 {name=l266 lab=mem_13__5_}
C {devices/lab_pin.sym} 12064 290 0 0 {name=l267 lab=clknet_5_17__leaf_wclk}
C {devices/lab_pin.sym} 12064 310 0 0 {name=l268 lab=_038_}
C {devices/lab_pin.sym} 12244 290 0 1 {name=l269 lab=mem_13__6_}
C {devices/lab_pin.sym} 12604 290 0 0 {name=l270 lab=clknet_5_22__leaf_wclk}
C {devices/lab_pin.sym} 12604 310 0 0 {name=l271 lab=_039_}
C {devices/lab_pin.sym} 12784 290 0 1 {name=l272 lab=mem_13__7_}
C {devices/lab_pin.sym} 13144 290 0 0 {name=l273 lab=clknet_5_20__leaf_wclk}
C {devices/lab_pin.sym} 13144 310 0 0 {name=l274 lab=_040_}
C {devices/lab_pin.sym} 13324 290 0 1 {name=l275 lab=mem_14__0_}
C {devices/lab_pin.sym} 13684 290 0 0 {name=l276 lab=clknet_5_5__leaf_wclk}
C {devices/lab_pin.sym} 13684 310 0 0 {name=l277 lab=_041_}
C {devices/lab_pin.sym} 13864 290 0 1 {name=l278 lab=mem_14__1_}
C {devices/lab_pin.sym} 14224 290 0 0 {name=l279 lab=clknet_5_5__leaf_wclk}
C {devices/lab_pin.sym} 14224 310 0 0 {name=l280 lab=_042_}
C {devices/lab_pin.sym} 14404 290 0 1 {name=l281 lab=mem_14__2_}
C {devices/lab_pin.sym} 184 430 0 0 {name=l282 lab=clknet_5_20__leaf_wclk}
C {devices/lab_pin.sym} 184 450 0 0 {name=l283 lab=_043_}
C {devices/lab_pin.sym} 364 430 0 1 {name=l284 lab=mem_14__3_}
C {devices/lab_pin.sym} 724 430 0 0 {name=l285 lab=clknet_5_16__leaf_wclk}
C {devices/lab_pin.sym} 724 450 0 0 {name=l286 lab=_044_}
C {devices/lab_pin.sym} 904 430 0 1 {name=l287 lab=mem_14__4_}
C {devices/lab_pin.sym} 1264 430 0 0 {name=l288 lab=clknet_5_19__leaf_wclk}
C {devices/lab_pin.sym} 1264 450 0 0 {name=l289 lab=_045_}
C {devices/lab_pin.sym} 1444 430 0 1 {name=l290 lab=mem_14__5_}
C {devices/lab_pin.sym} 1804 430 0 0 {name=l291 lab=clknet_5_18__leaf_wclk}
C {devices/lab_pin.sym} 1804 450 0 0 {name=l292 lab=_046_}
C {devices/lab_pin.sym} 1984 430 0 1 {name=l293 lab=mem_14__6_}
C {devices/lab_pin.sym} 2344 430 0 0 {name=l294 lab=clknet_5_20__leaf_wclk}
C {devices/lab_pin.sym} 2344 450 0 0 {name=l295 lab=_047_}
C {devices/lab_pin.sym} 2524 430 0 1 {name=l296 lab=mem_14__7_}
C {devices/lab_pin.sym} 2884 430 0 0 {name=l297 lab=clknet_5_21__leaf_wclk}
C {devices/lab_pin.sym} 2884 450 0 0 {name=l298 lab=_048_}
C {devices/lab_pin.sym} 3064 430 0 1 {name=l299 lab=mem_15__0_}
C {devices/lab_pin.sym} 3424 430 0 0 {name=l300 lab=clknet_5_17__leaf_wclk}
C {devices/lab_pin.sym} 3424 450 0 0 {name=l301 lab=_049_}
C {devices/lab_pin.sym} 3604 430 0 1 {name=l302 lab=mem_15__1_}
C {devices/lab_pin.sym} 3964 430 0 0 {name=l303 lab=clknet_5_5__leaf_wclk}
C {devices/lab_pin.sym} 3964 450 0 0 {name=l304 lab=_050_}
C {devices/lab_pin.sym} 4144 430 0 1 {name=l305 lab=mem_15__2_}
C {devices/lab_pin.sym} 4504 430 0 0 {name=l306 lab=clknet_5_20__leaf_wclk}
C {devices/lab_pin.sym} 4504 450 0 0 {name=l307 lab=_051_}
C {devices/lab_pin.sym} 4684 430 0 1 {name=l308 lab=mem_15__3_}
C {devices/lab_pin.sym} 5044 430 0 0 {name=l309 lab=clknet_5_18__leaf_wclk}
C {devices/lab_pin.sym} 5044 450 0 0 {name=l310 lab=_052_}
C {devices/lab_pin.sym} 5224 430 0 1 {name=l311 lab=mem_15__4_}
C {devices/lab_pin.sym} 5584 430 0 0 {name=l312 lab=clknet_5_19__leaf_wclk}
C {devices/lab_pin.sym} 5584 450 0 0 {name=l313 lab=_053_}
C {devices/lab_pin.sym} 5764 430 0 1 {name=l314 lab=mem_15__5_}
C {devices/lab_pin.sym} 6124 430 0 0 {name=l315 lab=clknet_5_18__leaf_wclk}
C {devices/lab_pin.sym} 6124 450 0 0 {name=l316 lab=_054_}
C {devices/lab_pin.sym} 6304 430 0 1 {name=l317 lab=mem_15__6_}
C {devices/lab_pin.sym} 6664 430 0 0 {name=l318 lab=clknet_5_17__leaf_wclk}
C {devices/lab_pin.sym} 6664 450 0 0 {name=l319 lab=_055_}
C {devices/lab_pin.sym} 6844 430 0 1 {name=l320 lab=mem_15__7_}
C {devices/lab_pin.sym} 7204 430 0 0 {name=l321 lab=clknet_5_18__leaf_wclk}
C {devices/lab_pin.sym} 7204 450 0 0 {name=l322 lab=_056_}
C {devices/lab_pin.sym} 7384 430 0 1 {name=l323 lab=mem_1__0_}
C {devices/lab_pin.sym} 7744 430 0 0 {name=l324 lab=clknet_5_2__leaf_wclk}
C {devices/lab_pin.sym} 7744 450 0 0 {name=l325 lab=_057_}
C {devices/lab_pin.sym} 7924 430 0 1 {name=l326 lab=mem_1__1_}
C {devices/lab_pin.sym} 8284 430 0 0 {name=l327 lab=clknet_5_24__leaf_wclk}
C {devices/lab_pin.sym} 8284 450 0 0 {name=l328 lab=_058_}
C {devices/lab_pin.sym} 8464 430 0 1 {name=l329 lab=mem_1__2_}
C {devices/lab_pin.sym} 8824 430 0 0 {name=l330 lab=clknet_5_3__leaf_wclk}
C {devices/lab_pin.sym} 8824 450 0 0 {name=l331 lab=_059_}
C {devices/lab_pin.sym} 9004 430 0 1 {name=l332 lab=mem_1__3_}
C {devices/lab_pin.sym} 9364 430 0 0 {name=l333 lab=clknet_5_11__leaf_wclk}
C {devices/lab_pin.sym} 9364 450 0 0 {name=l334 lab=_060_}
C {devices/lab_pin.sym} 9544 430 0 1 {name=l335 lab=mem_1__4_}
C {devices/lab_pin.sym} 9904 430 0 0 {name=l336 lab=clknet_5_10__leaf_wclk}
C {devices/lab_pin.sym} 9904 450 0 0 {name=l337 lab=_061_}
C {devices/lab_pin.sym} 10084 430 0 1 {name=l338 lab=mem_1__5_}
C {devices/lab_pin.sym} 10444 430 0 0 {name=l339 lab=clknet_5_14__leaf_wclk}
C {devices/lab_pin.sym} 10444 450 0 0 {name=l340 lab=_062_}
C {devices/lab_pin.sym} 10624 430 0 1 {name=l341 lab=mem_1__6_}
C {devices/lab_pin.sym} 10984 430 0 0 {name=l342 lab=clknet_5_14__leaf_wclk}
C {devices/lab_pin.sym} 10984 450 0 0 {name=l343 lab=_063_}
C {devices/lab_pin.sym} 11164 430 0 1 {name=l344 lab=mem_1__7_}
C {devices/lab_pin.sym} 11524 430 0 0 {name=l345 lab=clknet_5_7__leaf_wclk}
C {devices/lab_pin.sym} 11524 450 0 0 {name=l346 lab=_064_}
C {devices/lab_pin.sym} 11704 430 0 1 {name=l347 lab=mem_2__0_}
C {devices/lab_pin.sym} 12064 430 0 0 {name=l348 lab=clknet_5_0__leaf_wclk}
C {devices/lab_pin.sym} 12064 450 0 0 {name=l349 lab=_065_}
C {devices/lab_pin.sym} 12244 430 0 1 {name=l350 lab=mem_2__1_}
C {devices/lab_pin.sym} 12604 430 0 0 {name=l351 lab=clknet_5_3__leaf_wclk}
C {devices/lab_pin.sym} 12604 450 0 0 {name=l352 lab=_066_}
C {devices/lab_pin.sym} 12784 430 0 1 {name=l353 lab=mem_2__2_}
C {devices/lab_pin.sym} 13144 430 0 0 {name=l354 lab=clknet_5_2__leaf_wclk}
C {devices/lab_pin.sym} 13144 450 0 0 {name=l355 lab=_067_}
C {devices/lab_pin.sym} 13324 430 0 1 {name=l356 lab=mem_2__3_}
C {devices/lab_pin.sym} 13684 430 0 0 {name=l357 lab=clknet_5_8__leaf_wclk}
C {devices/lab_pin.sym} 13684 450 0 0 {name=l358 lab=_068_}
C {devices/lab_pin.sym} 13864 430 0 1 {name=l359 lab=mem_2__4_}
C {devices/lab_pin.sym} 14224 430 0 0 {name=l360 lab=clknet_5_10__leaf_wclk}
C {devices/lab_pin.sym} 14224 450 0 0 {name=l361 lab=_069_}
C {devices/lab_pin.sym} 14404 430 0 1 {name=l362 lab=mem_2__5_}
C {devices/lab_pin.sym} 184 570 0 0 {name=l363 lab=clknet_5_11__leaf_wclk}
C {devices/lab_pin.sym} 184 590 0 0 {name=l364 lab=_070_}
C {devices/lab_pin.sym} 364 570 0 1 {name=l365 lab=mem_2__6_}
C {devices/lab_pin.sym} 724 570 0 0 {name=l366 lab=clknet_5_11__leaf_wclk}
C {devices/lab_pin.sym} 724 590 0 0 {name=l367 lab=_071_}
C {devices/lab_pin.sym} 904 570 0 1 {name=l368 lab=mem_2__7_}
C {devices/lab_pin.sym} 1264 570 0 0 {name=l369 lab=clknet_5_6__leaf_wclk}
C {devices/lab_pin.sym} 1264 590 0 0 {name=l370 lab=_072_}
C {devices/lab_pin.sym} 1444 570 0 1 {name=l371 lab=mem_3__0_}
C {devices/lab_pin.sym} 1804 570 0 0 {name=l372 lab=clknet_5_2__leaf_wclk}
C {devices/lab_pin.sym} 1804 590 0 0 {name=l373 lab=_073_}
C {devices/lab_pin.sym} 1984 570 0 1 {name=l374 lab=mem_3__1_}
C {devices/lab_pin.sym} 2344 570 0 0 {name=l375 lab=clknet_5_6__leaf_wclk}
C {devices/lab_pin.sym} 2344 590 0 0 {name=l376 lab=_074_}
C {devices/lab_pin.sym} 2524 570 0 1 {name=l377 lab=mem_3__2_}
C {devices/lab_pin.sym} 2884 570 0 0 {name=l378 lab=clknet_5_2__leaf_wclk}
C {devices/lab_pin.sym} 2884 590 0 0 {name=l379 lab=_075_}
C {devices/lab_pin.sym} 3064 570 0 1 {name=l380 lab=mem_3__3_}
C {devices/lab_pin.sym} 3424 570 0 0 {name=l381 lab=clknet_5_8__leaf_wclk}
C {devices/lab_pin.sym} 3424 590 0 0 {name=l382 lab=_076_}
C {devices/lab_pin.sym} 3604 570 0 1 {name=l383 lab=mem_3__4_}
C {devices/lab_pin.sym} 3964 570 0 0 {name=l384 lab=clknet_5_10__leaf_wclk}
C {devices/lab_pin.sym} 3964 590 0 0 {name=l385 lab=_077_}
C {devices/lab_pin.sym} 4144 570 0 1 {name=l386 lab=mem_3__5_}
C {devices/lab_pin.sym} 4504 570 0 0 {name=l387 lab=clknet_5_10__leaf_wclk}
C {devices/lab_pin.sym} 4504 590 0 0 {name=l388 lab=_078_}
C {devices/lab_pin.sym} 4684 570 0 1 {name=l389 lab=mem_3__6_}
C {devices/lab_pin.sym} 5044 570 0 0 {name=l390 lab=clknet_5_11__leaf_wclk}
C {devices/lab_pin.sym} 5044 590 0 0 {name=l391 lab=_079_}
C {devices/lab_pin.sym} 5224 570 0 1 {name=l392 lab=mem_3__7_}
C {devices/lab_pin.sym} 5584 570 0 0 {name=l393 lab=clknet_5_4__leaf_wclk}
C {devices/lab_pin.sym} 5584 590 0 0 {name=l394 lab=_080_}
C {devices/lab_pin.sym} 5764 570 0 1 {name=l395 lab=mem_4__0_}
C {devices/lab_pin.sym} 6124 570 0 0 {name=l396 lab=clknet_5_1__leaf_wclk}
C {devices/lab_pin.sym} 6124 590 0 0 {name=l397 lab=_081_}
C {devices/lab_pin.sym} 6304 570 0 1 {name=l398 lab=mem_4__1_}
C {devices/lab_pin.sym} 6664 570 0 0 {name=l399 lab=clknet_5_5__leaf_wclk}
C {devices/lab_pin.sym} 6664 590 0 0 {name=l400 lab=_082_}
C {devices/lab_pin.sym} 6844 570 0 1 {name=l401 lab=mem_4__2_}
C {devices/lab_pin.sym} 7204 570 0 0 {name=l402 lab=clknet_5_1__leaf_wclk}
C {devices/lab_pin.sym} 7204 590 0 0 {name=l403 lab=_083_}
C {devices/lab_pin.sym} 7384 570 0 1 {name=l404 lab=mem_4__3_}
C {devices/lab_pin.sym} 7744 570 0 0 {name=l405 lab=clknet_5_3__leaf_wclk}
C {devices/lab_pin.sym} 7744 590 0 0 {name=l406 lab=_084_}
C {devices/lab_pin.sym} 7924 570 0 1 {name=l407 lab=mem_4__4_}
C {devices/lab_pin.sym} 8284 570 0 0 {name=l408 lab=clknet_5_9__leaf_wclk}
C {devices/lab_pin.sym} 8284 590 0 0 {name=l409 lab=_085_}
C {devices/lab_pin.sym} 8464 570 0 1 {name=l410 lab=mem_4__5_}
C {devices/lab_pin.sym} 8824 570 0 0 {name=l411 lab=clknet_5_12__leaf_wclk}
C {devices/lab_pin.sym} 8824 590 0 0 {name=l412 lab=_086_}
C {devices/lab_pin.sym} 9004 570 0 1 {name=l413 lab=mem_4__6_}
C {devices/lab_pin.sym} 9364 570 0 0 {name=l414 lab=clknet_5_13__leaf_wclk}
C {devices/lab_pin.sym} 9364 590 0 0 {name=l415 lab=_087_}
C {devices/lab_pin.sym} 9544 570 0 1 {name=l416 lab=mem_4__7_}
C {devices/lab_pin.sym} 9904 570 0 0 {name=l417 lab=clknet_5_7__leaf_wclk}
C {devices/lab_pin.sym} 9904 590 0 0 {name=l418 lab=_088_}
C {devices/lab_pin.sym} 10084 570 0 1 {name=l419 lab=mem_5__0_}
C {devices/lab_pin.sym} 10444 570 0 0 {name=l420 lab=clknet_5_1__leaf_wclk}
C {devices/lab_pin.sym} 10444 590 0 0 {name=l421 lab=_089_}
C {devices/lab_pin.sym} 10624 570 0 1 {name=l422 lab=mem_5__1_}
C {devices/lab_pin.sym} 10984 570 0 0 {name=l423 lab=clknet_5_4__leaf_wclk}
C {devices/lab_pin.sym} 10984 590 0 0 {name=l424 lab=_090_}
C {devices/lab_pin.sym} 11164 570 0 1 {name=l425 lab=mem_5__2_}
C {devices/lab_pin.sym} 11524 570 0 0 {name=l426 lab=clknet_5_1__leaf_wclk}
C {devices/lab_pin.sym} 11524 590 0 0 {name=l427 lab=_091_}
C {devices/lab_pin.sym} 11704 570 0 1 {name=l428 lab=mem_5__3_}
C {devices/lab_pin.sym} 12064 570 0 0 {name=l429 lab=clknet_5_9__leaf_wclk}
C {devices/lab_pin.sym} 12064 590 0 0 {name=l430 lab=_092_}
C {devices/lab_pin.sym} 12244 570 0 1 {name=l431 lab=mem_5__4_}
C {devices/lab_pin.sym} 12604 570 0 0 {name=l432 lab=clknet_5_9__leaf_wclk}
C {devices/lab_pin.sym} 12604 590 0 0 {name=l433 lab=_093_}
C {devices/lab_pin.sym} 12784 570 0 1 {name=l434 lab=mem_5__5_}
C {devices/lab_pin.sym} 13144 570 0 0 {name=l435 lab=clknet_5_12__leaf_wclk}
C {devices/lab_pin.sym} 13144 590 0 0 {name=l436 lab=_094_}
C {devices/lab_pin.sym} 13324 570 0 1 {name=l437 lab=mem_5__6_}
C {devices/lab_pin.sym} 13684 570 0 0 {name=l438 lab=clknet_5_12__leaf_wclk}
C {devices/lab_pin.sym} 13684 590 0 0 {name=l439 lab=_095_}
C {devices/lab_pin.sym} 13864 570 0 1 {name=l440 lab=mem_5__7_}
C {devices/lab_pin.sym} 14224 570 0 0 {name=l441 lab=clknet_5_4__leaf_wclk}
C {devices/lab_pin.sym} 14224 590 0 0 {name=l442 lab=_096_}
C {devices/lab_pin.sym} 14404 570 0 1 {name=l443 lab=mem_6__0_}
C {devices/lab_pin.sym} 184 710 0 0 {name=l444 lab=clknet_5_0__leaf_wclk}
C {devices/lab_pin.sym} 184 730 0 0 {name=l445 lab=_097_}
C {devices/lab_pin.sym} 364 710 0 1 {name=l446 lab=mem_6__1_}
C {devices/lab_pin.sym} 724 710 0 0 {name=l447 lab=clknet_5_1__leaf_wclk}
C {devices/lab_pin.sym} 724 730 0 0 {name=l448 lab=_098_}
C {devices/lab_pin.sym} 904 710 0 1 {name=l449 lab=mem_6__2_}
C {devices/lab_pin.sym} 1264 710 0 0 {name=l450 lab=clknet_5_0__leaf_wclk}
C {devices/lab_pin.sym} 1264 730 0 0 {name=l451 lab=_099_}
C {devices/lab_pin.sym} 1444 710 0 1 {name=l452 lab=mem_6__3_}
C {devices/lab_pin.sym} 1804 710 0 0 {name=l453 lab=clknet_5_8__leaf_wclk}
C {devices/lab_pin.sym} 1804 730 0 0 {name=l454 lab=_100_}
C {devices/lab_pin.sym} 1984 710 0 1 {name=l455 lab=mem_6__4_}
C {devices/lab_pin.sym} 2344 710 0 0 {name=l456 lab=clknet_5_8__leaf_wclk}
C {devices/lab_pin.sym} 2344 730 0 0 {name=l457 lab=_101_}
C {devices/lab_pin.sym} 2524 710 0 1 {name=l458 lab=mem_6__5_}
C {devices/lab_pin.sym} 2884 710 0 0 {name=l459 lab=clknet_5_6__leaf_wclk}
C {devices/lab_pin.sym} 2884 730 0 0 {name=l460 lab=_102_}
C {devices/lab_pin.sym} 3064 710 0 1 {name=l461 lab=mem_6__6_}
C {devices/lab_pin.sym} 3424 710 0 0 {name=l462 lab=clknet_5_9__leaf_wclk}
C {devices/lab_pin.sym} 3424 730 0 0 {name=l463 lab=_103_}
C {devices/lab_pin.sym} 3604 710 0 1 {name=l464 lab=mem_6__7_}
C {devices/lab_pin.sym} 3964 710 0 0 {name=l465 lab=clknet_5_4__leaf_wclk}
C {devices/lab_pin.sym} 3964 730 0 0 {name=l466 lab=_104_}
C {devices/lab_pin.sym} 4144 710 0 1 {name=l467 lab=mem_7__0_}
C {devices/lab_pin.sym} 4504 710 0 0 {name=l468 lab=clknet_5_0__leaf_wclk}
C {devices/lab_pin.sym} 4504 730 0 0 {name=l469 lab=_105_}
C {devices/lab_pin.sym} 4684 710 0 1 {name=l470 lab=mem_7__1_}
C {devices/lab_pin.sym} 5044 710 0 0 {name=l471 lab=clknet_5_4__leaf_wclk}
C {devices/lab_pin.sym} 5044 730 0 0 {name=l472 lab=_106_}
C {devices/lab_pin.sym} 5224 710 0 1 {name=l473 lab=mem_7__2_}
C {devices/lab_pin.sym} 5584 710 0 0 {name=l474 lab=clknet_5_0__leaf_wclk}
C {devices/lab_pin.sym} 5584 730 0 0 {name=l475 lab=_107_}
C {devices/lab_pin.sym} 5764 710 0 1 {name=l476 lab=mem_7__3_}
C {devices/lab_pin.sym} 6124 710 0 0 {name=l477 lab=clknet_5_2__leaf_wclk}
C {devices/lab_pin.sym} 6124 730 0 0 {name=l478 lab=_108_}
C {devices/lab_pin.sym} 6304 710 0 1 {name=l479 lab=mem_7__4_}
C {devices/lab_pin.sym} 6664 710 0 0 {name=l480 lab=clknet_5_8__leaf_wclk}
C {devices/lab_pin.sym} 6664 730 0 0 {name=l481 lab=_109_}
C {devices/lab_pin.sym} 6844 710 0 1 {name=l482 lab=mem_7__5_}
C {devices/lab_pin.sym} 7204 710 0 0 {name=l483 lab=clknet_5_6__leaf_wclk}
C {devices/lab_pin.sym} 7204 730 0 0 {name=l484 lab=_110_}
C {devices/lab_pin.sym} 7384 710 0 1 {name=l485 lab=mem_7__6_}
C {devices/lab_pin.sym} 7744 710 0 0 {name=l486 lab=clknet_5_12__leaf_wclk}
C {devices/lab_pin.sym} 7744 730 0 0 {name=l487 lab=_111_}
C {devices/lab_pin.sym} 7924 710 0 1 {name=l488 lab=mem_7__7_}
C {devices/lab_pin.sym} 8284 710 0 0 {name=l489 lab=clknet_5_28__leaf_wclk}
C {devices/lab_pin.sym} 8284 730 0 0 {name=l490 lab=_112_}
C {devices/lab_pin.sym} 8464 710 0 1 {name=l491 lab=mem_8__0_}
C {devices/lab_pin.sym} 8824 710 0 0 {name=l492 lab=clknet_5_28__leaf_wclk}
C {devices/lab_pin.sym} 8824 730 0 0 {name=l493 lab=_113_}
C {devices/lab_pin.sym} 9004 710 0 1 {name=l494 lab=mem_8__1_}
C {devices/lab_pin.sym} 9364 710 0 0 {name=l495 lab=clknet_5_24__leaf_wclk}
C {devices/lab_pin.sym} 9364 730 0 0 {name=l496 lab=_114_}
C {devices/lab_pin.sym} 9544 710 0 1 {name=l497 lab=mem_8__2_}
C {devices/lab_pin.sym} 9904 710 0 0 {name=l498 lab=clknet_5_30__leaf_wclk}
C {devices/lab_pin.sym} 9904 730 0 0 {name=l499 lab=_115_}
C {devices/lab_pin.sym} 10084 710 0 1 {name=l500 lab=mem_8__3_}
C {devices/lab_pin.sym} 10444 710 0 0 {name=l501 lab=clknet_5_26__leaf_wclk}
C {devices/lab_pin.sym} 10444 730 0 0 {name=l502 lab=_116_}
C {devices/lab_pin.sym} 10624 710 0 1 {name=l503 lab=mem_8__4_}
C {devices/lab_pin.sym} 10984 710 0 0 {name=l504 lab=clknet_5_26__leaf_wclk}
C {devices/lab_pin.sym} 10984 730 0 0 {name=l505 lab=_117_}
C {devices/lab_pin.sym} 11164 710 0 1 {name=l506 lab=mem_8__5_}
C {devices/lab_pin.sym} 11524 710 0 0 {name=l507 lab=clknet_5_15__leaf_wclk}
C {devices/lab_pin.sym} 11524 730 0 0 {name=l508 lab=_118_}
C {devices/lab_pin.sym} 11704 710 0 1 {name=l509 lab=mem_8__6_}
C {devices/lab_pin.sym} 12064 710 0 0 {name=l510 lab=clknet_5_27__leaf_wclk}
C {devices/lab_pin.sym} 12064 730 0 0 {name=l511 lab=_119_}
C {devices/lab_pin.sym} 12244 710 0 1 {name=l512 lab=mem_8__7_}
C {devices/lab_pin.sym} 12604 710 0 0 {name=l513 lab=clknet_5_30__leaf_wclk}
C {devices/lab_pin.sym} 12604 730 0 0 {name=l514 lab=_120_}
C {devices/lab_pin.sym} 12784 710 0 1 {name=l515 lab=mem_9__0_}
C {devices/lab_pin.sym} 13144 710 0 0 {name=l516 lab=clknet_5_24__leaf_wclk}
C {devices/lab_pin.sym} 13144 730 0 0 {name=l517 lab=_121_}
C {devices/lab_pin.sym} 13324 710 0 1 {name=l518 lab=mem_9__1_}
C {devices/lab_pin.sym} 13684 710 0 0 {name=l519 lab=clknet_5_25__leaf_wclk}
C {devices/lab_pin.sym} 13684 730 0 0 {name=l520 lab=_122_}
C {devices/lab_pin.sym} 13864 710 0 1 {name=l521 lab=mem_9__2_}
C {devices/lab_pin.sym} 14224 710 0 0 {name=l522 lab=clknet_5_28__leaf_wclk}
C {devices/lab_pin.sym} 14224 730 0 0 {name=l523 lab=_123_}
C {devices/lab_pin.sym} 14404 710 0 1 {name=l524 lab=mem_9__3_}
C {devices/lab_pin.sym} 184 850 0 0 {name=l525 lab=clknet_5_13__leaf_wclk}
C {devices/lab_pin.sym} 184 870 0 0 {name=l526 lab=_124_}
C {devices/lab_pin.sym} 364 850 0 1 {name=l527 lab=mem_9__4_}
C {devices/lab_pin.sym} 724 850 0 0 {name=l528 lab=clknet_5_26__leaf_wclk}
C {devices/lab_pin.sym} 724 870 0 0 {name=l529 lab=_125_}
C {devices/lab_pin.sym} 904 850 0 1 {name=l530 lab=mem_9__5_}
C {devices/lab_pin.sym} 1264 850 0 0 {name=l531 lab=clknet_5_15__leaf_wclk}
C {devices/lab_pin.sym} 1264 870 0 0 {name=l532 lab=_126_}
C {devices/lab_pin.sym} 1444 850 0 1 {name=l533 lab=mem_9__6_}
C {devices/lab_pin.sym} 1804 850 0 0 {name=l534 lab=clknet_5_27__leaf_wclk}
C {devices/lab_pin.sym} 1804 870 0 0 {name=l535 lab=_127_}
C {devices/lab_pin.sym} 1984 850 0 1 {name=l536 lab=mem_9__7_}
C {devices/lab_pin.sym} 184 1160 0 0 {name=l537 lab=net44}
C {devices/lab_pin.sym} 264 1160 0 1 {name=l538 lab=net43}
C {devices/lab_pin.sym} 724 1160 0 0 {name=l539 lab=net42}
C {devices/lab_pin.sym} 804 1160 0 1 {name=l540 lab=net44}
C {devices/lab_pin.sym} 1264 1160 0 0 {name=l541 lab=net47}
C {devices/lab_pin.sym} 1344 1160 0 1 {name=l542 lab=net46}
C {devices/lab_pin.sym} 1804 1160 0 0 {name=l543 lab=net51}
C {devices/lab_pin.sym} 1884 1160 0 1 {name=l544 lab=net50}
C {devices/lab_pin.sym} 2344 1160 0 0 {name=l545 lab=net49}
C {devices/lab_pin.sym} 2424 1160 0 1 {name=l546 lab=net51}
C {devices/lab_pin.sym} 2884 1160 0 0 {name=l547 lab=net45}
C {devices/lab_pin.sym} 2964 1160 0 1 {name=l548 lab=net47}
C {devices/lab_pin.sym} 3424 1160 0 0 {name=l549 lab=rbin_3_}
C {devices/lab_pin.sym} 3504 1160 0 1 {name=l550 lab=net34}
C {devices/lab_pin.sym} 3964 1160 0 0 {name=l551 lab=net36}
C {devices/lab_pin.sym} 4044 1160 0 1 {name=l552 lab=net35}
C {devices/lab_pin.sym} 4504 1160 0 0 {name=l553 lab=rbin_2_}
C {devices/lab_pin.sym} 4584 1160 0 1 {name=l554 lab=net36}
C {devices/lab_pin.sym} 5044 1160 0 0 {name=l555 lab=net39}
C {devices/lab_pin.sym} 5124 1160 0 1 {name=l556 lab=net37}
C {devices/lab_pin.sym} 5584 1160 0 0 {name=l557 lab=net39}
C {devices/lab_pin.sym} 5664 1160 0 1 {name=l558 lab=net38}
C {devices/lab_pin.sym} 6124 1160 0 0 {name=l559 lab=rbin_1_}
C {devices/lab_pin.sym} 6204 1160 0 1 {name=l560 lab=net40}
C {devices/lab_pin.sym} 6664 1160 0 0 {name=l561 lab=net67}
C {devices/lab_pin.sym} 6744 1160 0 1 {name=l562 lab=net66}
C {devices/lab_pin.sym} 7204 1160 0 0 {name=l563 lab=net2}
C {devices/lab_pin.sym} 7284 1160 0 1 {name=l564 lab=net67}
C {devices/lab_pin.sym} 7744 1160 0 0 {name=l565 lab=net69}
C {devices/lab_pin.sym} 7824 1160 0 1 {name=l566 lab=net68}
C {devices/lab_pin.sym} 8284 1160 0 0 {name=l567 lab=net12}
C {devices/lab_pin.sym} 8364 1160 0 1 {name=l568 lab=net69}
C {devices/lab_pin.sym} 8824 1160 0 0 {name=l569 lab=net13}
C {devices/lab_pin.sym} 8904 1160 0 1 {name=l570 lab=rdata[0]}
C {devices/lab_pin.sym} 9364 1160 0 0 {name=l571 lab=net14}
C {devices/lab_pin.sym} 9444 1160 0 1 {name=l572 lab=rdata[1]}
C {devices/lab_pin.sym} 9904 1160 0 0 {name=l573 lab=net15}
C {devices/lab_pin.sym} 9984 1160 0 1 {name=l574 lab=rdata[2]}
C {devices/lab_pin.sym} 10444 1160 0 0 {name=l575 lab=net16}
C {devices/lab_pin.sym} 10524 1160 0 1 {name=l576 lab=rdata[3]}
C {devices/lab_pin.sym} 10984 1160 0 0 {name=l577 lab=net17}
C {devices/lab_pin.sym} 11064 1160 0 1 {name=l578 lab=rdata[4]}
C {devices/lab_pin.sym} 11524 1160 0 0 {name=l579 lab=net18}
C {devices/lab_pin.sym} 11604 1160 0 1 {name=l580 lab=rdata[5]}
C {devices/lab_pin.sym} 12064 1160 0 0 {name=l581 lab=net19}
C {devices/lab_pin.sym} 12144 1160 0 1 {name=l582 lab=rdata[6]}
C {devices/lab_pin.sym} 12604 1160 0 0 {name=l583 lab=net20}
C {devices/lab_pin.sym} 12684 1160 0 1 {name=l584 lab=rdata[7]}
C {devices/lab_pin.sym} 13144 1160 0 0 {name=l585 lab=net21}
C {devices/lab_pin.sym} 13224 1160 0 1 {name=l586 lab=rempty}
C {devices/lab_pin.sym} 13684 1160 0 0 {name=l587 lab=net22}
C {devices/lab_pin.sym} 13764 1160 0 1 {name=l588 lab=rlevel[0]}
C {devices/lab_pin.sym} 14224 1160 0 0 {name=l589 lab=net23}
C {devices/lab_pin.sym} 14304 1160 0 1 {name=l590 lab=rlevel[1]}
C {devices/lab_pin.sym} 184 1280 0 0 {name=l591 lab=net24}
C {devices/lab_pin.sym} 264 1280 0 1 {name=l592 lab=rlevel[2]}
C {devices/lab_pin.sym} 724 1280 0 0 {name=l593 lab=net25}
C {devices/lab_pin.sym} 804 1280 0 1 {name=l594 lab=rlevel[3]}
C {devices/lab_pin.sym} 1264 1280 0 0 {name=l595 lab=net26}
C {devices/lab_pin.sym} 1344 1280 0 1 {name=l596 lab=rlevel[4]}
C {devices/lab_pin.sym} 1804 1280 0 0 {name=l597 lab=net27}
C {devices/lab_pin.sym} 1884 1280 0 1 {name=l598 lab=wfull}
C {devices/lab_pin.sym} 2344 1280 0 0 {name=l599 lab=net28}
C {devices/lab_pin.sym} 2424 1280 0 1 {name=l600 lab=wlevel[0]}
C {devices/lab_pin.sym} 2884 1280 0 0 {name=l601 lab=net29}
C {devices/lab_pin.sym} 2964 1280 0 1 {name=l602 lab=wlevel[1]}
C {devices/lab_pin.sym} 3424 1280 0 0 {name=l603 lab=net30}
C {devices/lab_pin.sym} 3504 1280 0 1 {name=l604 lab=wlevel[2]}
C {devices/lab_pin.sym} 3964 1280 0 0 {name=l605 lab=net31}
C {devices/lab_pin.sym} 4044 1280 0 1 {name=l606 lab=wlevel[3]}
C {devices/lab_pin.sym} 4504 1280 0 0 {name=l607 lab=net32}
C {devices/lab_pin.sym} 4584 1280 0 1 {name=l608 lab=wlevel[4]}
C {devices/lab_pin.sym} 5044 1280 0 0 {name=l609 lab=clknet_5_3__leaf_wclk}
C {devices/lab_pin.sym} 5124 1280 0 1 {name=l610 lab=nc_clkload0_X}
C {devices/lab_pin.sym} 5584 1280 0 0 {name=l611 lab=clknet_5_5__leaf_wclk}
C {devices/lab_pin.sym} 5664 1280 0 1 {name=l612 lab=nc_clkload1_X}
C {devices/lab_pin.sym} 6124 1280 0 0 {name=l613 lab=clknet_5_7__leaf_wclk}
C {devices/lab_pin.sym} 6204 1280 0 1 {name=l614 lab=nc_clkload2_X}
C {devices/lab_pin.sym} 6664 1280 0 0 {name=l615 lab=clknet_5_11__leaf_wclk}
C {devices/lab_pin.sym} 6744 1280 0 1 {name=l616 lab=nc_clkload3_X}
C {devices/lab_pin.sym} 7204 1280 0 0 {name=l617 lab=clknet_5_13__leaf_wclk}
C {devices/lab_pin.sym} 7284 1280 0 1 {name=l618 lab=nc_clkload4_X}
C {devices/lab_pin.sym} 7744 1280 0 0 {name=l619 lab=clknet_5_15__leaf_wclk}
C {devices/lab_pin.sym} 7824 1280 0 1 {name=l620 lab=nc_clkload5_X}
C {devices/lab_pin.sym} 8284 1280 0 0 {name=l621 lab=clknet_5_19__leaf_wclk}
C {devices/lab_pin.sym} 8364 1280 0 1 {name=l622 lab=nc_clkload6_X}
C {devices/lab_pin.sym} 8824 1280 0 0 {name=l623 lab=clknet_5_21__leaf_wclk}
C {devices/lab_pin.sym} 8904 1280 0 1 {name=l624 lab=nc_clkload7_X}
C {devices/lab_pin.sym} 9364 1280 0 0 {name=l625 lab=clknet_5_23__leaf_wclk}
C {devices/lab_pin.sym} 9444 1280 0 1 {name=l626 lab=nc_clkload8_X}
C {devices/lab_pin.sym} 9904 1280 0 0 {name=l627 lab=clknet_5_25__leaf_wclk}
C {devices/lab_pin.sym} 9984 1280 0 1 {name=l628 lab=nc_clkload9_X}
C {devices/lab_pin.sym} 10444 1280 0 0 {name=l629 lab=clknet_5_27__leaf_wclk}
C {devices/lab_pin.sym} 10524 1280 0 1 {name=l630 lab=nc_clkload10_X}
C {devices/lab_pin.sym} 10984 1280 0 0 {name=l631 lab=clknet_5_29__leaf_wclk}
C {devices/lab_pin.sym} 11064 1280 0 1 {name=l632 lab=nc_clkload11_X}
C {devices/lab_pin.sym} 11524 1280 0 0 {name=l633 lab=clknet_5_31__leaf_wclk}
C {devices/lab_pin.sym} 11604 1280 0 1 {name=l634 lab=nc_clkload12_X}
C {devices/lab_pin.sym} 12064 1280 0 0 {name=l635 lab=clknet_2_3__leaf_rclk}
C {devices/lab_pin.sym} 12144 1280 0 1 {name=l636 lab=nc_clkload13_X}
C {devices/lab_pin.sym} 12604 1280 0 0 {name=l637 lab=_171_}
C {devices/lab_pin.sym} 12684 1280 0 1 {name=l638 lab=net33}
C {devices/lab_pin.sym} 13144 1280 0 0 {name=l639 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 13224 1280 0 1 {name=l640 lab=clknet_4_0_0_wclk}
C {devices/lab_pin.sym} 13684 1280 0 0 {name=l641 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 13764 1280 0 1 {name=l642 lab=clknet_4_1_0_wclk}
C {devices/lab_pin.sym} 14224 1280 0 0 {name=l643 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 14304 1280 0 1 {name=l644 lab=clknet_4_2_0_wclk}
C {devices/lab_pin.sym} 184 1400 0 0 {name=l645 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 264 1400 0 1 {name=l646 lab=clknet_4_3_0_wclk}
C {devices/lab_pin.sym} 724 1400 0 0 {name=l647 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 804 1400 0 1 {name=l648 lab=clknet_4_4_0_wclk}
C {devices/lab_pin.sym} 1264 1400 0 0 {name=l649 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 1344 1400 0 1 {name=l650 lab=clknet_4_5_0_wclk}
C {devices/lab_pin.sym} 1804 1400 0 0 {name=l651 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 1884 1400 0 1 {name=l652 lab=clknet_4_6_0_wclk}
C {devices/lab_pin.sym} 2344 1400 0 0 {name=l653 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 2424 1400 0 1 {name=l654 lab=clknet_4_7_0_wclk}
C {devices/lab_pin.sym} 2884 1400 0 0 {name=l655 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 2964 1400 0 1 {name=l656 lab=clknet_4_8_0_wclk}
C {devices/lab_pin.sym} 3424 1400 0 0 {name=l657 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 3504 1400 0 1 {name=l658 lab=clknet_4_9_0_wclk}
C {devices/lab_pin.sym} 3964 1400 0 0 {name=l659 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 4044 1400 0 1 {name=l660 lab=clknet_4_10_0_wclk}
C {devices/lab_pin.sym} 4504 1400 0 0 {name=l661 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 4584 1400 0 1 {name=l662 lab=clknet_4_11_0_wclk}
C {devices/lab_pin.sym} 5044 1400 0 0 {name=l663 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 5124 1400 0 1 {name=l664 lab=clknet_4_12_0_wclk}
C {devices/lab_pin.sym} 5584 1400 0 0 {name=l665 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 5664 1400 0 1 {name=l666 lab=clknet_4_13_0_wclk}
C {devices/lab_pin.sym} 6124 1400 0 0 {name=l667 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 6204 1400 0 1 {name=l668 lab=clknet_4_14_0_wclk}
C {devices/lab_pin.sym} 6664 1400 0 0 {name=l669 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 6744 1400 0 1 {name=l670 lab=clknet_4_15_0_wclk}
C {devices/lab_pin.sym} 7204 1400 0 0 {name=l671 lab=rclk}
C {devices/lab_pin.sym} 7284 1400 0 1 {name=l672 lab=clknet_0_rclk}
C {devices/lab_pin.sym} 7744 1400 0 0 {name=l673 lab=wclk}
C {devices/lab_pin.sym} 7824 1400 0 1 {name=l674 lab=clknet_0_wclk}
C {devices/lab_pin.sym} 8284 1400 0 0 {name=l675 lab=clknet_0_rclk}
C {devices/lab_pin.sym} 8364 1400 0 1 {name=l676 lab=clknet_2_0__leaf_rclk}
C {devices/lab_pin.sym} 8824 1400 0 0 {name=l677 lab=clknet_0_rclk}
C {devices/lab_pin.sym} 8904 1400 0 1 {name=l678 lab=clknet_2_1__leaf_rclk}
C {devices/lab_pin.sym} 9364 1400 0 0 {name=l679 lab=clknet_0_rclk}
C {devices/lab_pin.sym} 9444 1400 0 1 {name=l680 lab=clknet_2_2__leaf_rclk}
C {devices/lab_pin.sym} 9904 1400 0 0 {name=l681 lab=clknet_0_rclk}
C {devices/lab_pin.sym} 9984 1400 0 1 {name=l682 lab=clknet_2_3__leaf_rclk}
C {devices/lab_pin.sym} 10444 1400 0 0 {name=l683 lab=clknet_4_0_0_wclk}
C {devices/lab_pin.sym} 10524 1400 0 1 {name=l684 lab=clknet_5_0__leaf_wclk}
C {devices/lab_pin.sym} 10984 1400 0 0 {name=l685 lab=clknet_4_0_0_wclk}
C {devices/lab_pin.sym} 11064 1400 0 1 {name=l686 lab=clknet_5_1__leaf_wclk}
C {devices/lab_pin.sym} 11524 1400 0 0 {name=l687 lab=clknet_4_1_0_wclk}
C {devices/lab_pin.sym} 11604 1400 0 1 {name=l688 lab=clknet_5_2__leaf_wclk}
C {devices/lab_pin.sym} 12064 1400 0 0 {name=l689 lab=clknet_4_1_0_wclk}
C {devices/lab_pin.sym} 12144 1400 0 1 {name=l690 lab=clknet_5_3__leaf_wclk}
C {devices/lab_pin.sym} 12604 1400 0 0 {name=l691 lab=clknet_4_2_0_wclk}
C {devices/lab_pin.sym} 12684 1400 0 1 {name=l692 lab=clknet_5_4__leaf_wclk}
C {devices/lab_pin.sym} 13144 1400 0 0 {name=l693 lab=clknet_4_2_0_wclk}
C {devices/lab_pin.sym} 13224 1400 0 1 {name=l694 lab=clknet_5_5__leaf_wclk}
C {devices/lab_pin.sym} 13684 1400 0 0 {name=l695 lab=clknet_4_3_0_wclk}
C {devices/lab_pin.sym} 13764 1400 0 1 {name=l696 lab=clknet_5_6__leaf_wclk}
C {devices/lab_pin.sym} 14224 1400 0 0 {name=l697 lab=clknet_4_3_0_wclk}
C {devices/lab_pin.sym} 14304 1400 0 1 {name=l698 lab=clknet_5_7__leaf_wclk}
C {devices/lab_pin.sym} 184 1520 0 0 {name=l699 lab=clknet_4_4_0_wclk}
C {devices/lab_pin.sym} 264 1520 0 1 {name=l700 lab=clknet_5_8__leaf_wclk}
C {devices/lab_pin.sym} 724 1520 0 0 {name=l701 lab=clknet_4_4_0_wclk}
C {devices/lab_pin.sym} 804 1520 0 1 {name=l702 lab=clknet_5_9__leaf_wclk}
C {devices/lab_pin.sym} 1264 1520 0 0 {name=l703 lab=clknet_4_5_0_wclk}
C {devices/lab_pin.sym} 1344 1520 0 1 {name=l704 lab=clknet_5_10__leaf_wclk}
C {devices/lab_pin.sym} 1804 1520 0 0 {name=l705 lab=clknet_4_5_0_wclk}
C {devices/lab_pin.sym} 1884 1520 0 1 {name=l706 lab=clknet_5_11__leaf_wclk}
C {devices/lab_pin.sym} 2344 1520 0 0 {name=l707 lab=clknet_4_6_0_wclk}
C {devices/lab_pin.sym} 2424 1520 0 1 {name=l708 lab=clknet_5_12__leaf_wclk}
C {devices/lab_pin.sym} 2884 1520 0 0 {name=l709 lab=clknet_4_6_0_wclk}
C {devices/lab_pin.sym} 2964 1520 0 1 {name=l710 lab=clknet_5_13__leaf_wclk}
C {devices/lab_pin.sym} 3424 1520 0 0 {name=l711 lab=clknet_4_7_0_wclk}
C {devices/lab_pin.sym} 3504 1520 0 1 {name=l712 lab=clknet_5_14__leaf_wclk}
C {devices/lab_pin.sym} 3964 1520 0 0 {name=l713 lab=clknet_4_7_0_wclk}
C {devices/lab_pin.sym} 4044 1520 0 1 {name=l714 lab=clknet_5_15__leaf_wclk}
C {devices/lab_pin.sym} 4504 1520 0 0 {name=l715 lab=clknet_4_8_0_wclk}
C {devices/lab_pin.sym} 4584 1520 0 1 {name=l716 lab=clknet_5_16__leaf_wclk}
C {devices/lab_pin.sym} 5044 1520 0 0 {name=l717 lab=clknet_4_8_0_wclk}
C {devices/lab_pin.sym} 5124 1520 0 1 {name=l718 lab=clknet_5_17__leaf_wclk}
C {devices/lab_pin.sym} 5584 1520 0 0 {name=l719 lab=clknet_4_9_0_wclk}
C {devices/lab_pin.sym} 5664 1520 0 1 {name=l720 lab=clknet_5_18__leaf_wclk}
C {devices/lab_pin.sym} 6124 1520 0 0 {name=l721 lab=clknet_4_9_0_wclk}
C {devices/lab_pin.sym} 6204 1520 0 1 {name=l722 lab=clknet_5_19__leaf_wclk}
C {devices/lab_pin.sym} 6664 1520 0 0 {name=l723 lab=clknet_4_10_0_wclk}
C {devices/lab_pin.sym} 6744 1520 0 1 {name=l724 lab=clknet_5_20__leaf_wclk}
C {devices/lab_pin.sym} 7204 1520 0 0 {name=l725 lab=clknet_4_10_0_wclk}
C {devices/lab_pin.sym} 7284 1520 0 1 {name=l726 lab=clknet_5_21__leaf_wclk}
C {devices/lab_pin.sym} 7744 1520 0 0 {name=l727 lab=clknet_4_11_0_wclk}
C {devices/lab_pin.sym} 7824 1520 0 1 {name=l728 lab=clknet_5_22__leaf_wclk}
C {devices/lab_pin.sym} 8284 1520 0 0 {name=l729 lab=clknet_4_11_0_wclk}
C {devices/lab_pin.sym} 8364 1520 0 1 {name=l730 lab=clknet_5_23__leaf_wclk}
C {devices/lab_pin.sym} 8824 1520 0 0 {name=l731 lab=clknet_4_12_0_wclk}
C {devices/lab_pin.sym} 8904 1520 0 1 {name=l732 lab=clknet_5_24__leaf_wclk}
C {devices/lab_pin.sym} 9364 1520 0 0 {name=l733 lab=clknet_4_12_0_wclk}
C {devices/lab_pin.sym} 9444 1520 0 1 {name=l734 lab=clknet_5_25__leaf_wclk}
C {devices/lab_pin.sym} 9904 1520 0 0 {name=l735 lab=clknet_4_13_0_wclk}
C {devices/lab_pin.sym} 9984 1520 0 1 {name=l736 lab=clknet_5_26__leaf_wclk}
C {devices/lab_pin.sym} 10444 1520 0 0 {name=l737 lab=clknet_4_13_0_wclk}
C {devices/lab_pin.sym} 10524 1520 0 1 {name=l738 lab=clknet_5_27__leaf_wclk}
C {devices/lab_pin.sym} 10984 1520 0 0 {name=l739 lab=clknet_4_14_0_wclk}
C {devices/lab_pin.sym} 11064 1520 0 1 {name=l740 lab=clknet_5_28__leaf_wclk}
C {devices/lab_pin.sym} 11524 1520 0 0 {name=l741 lab=clknet_4_14_0_wclk}
C {devices/lab_pin.sym} 11604 1520 0 1 {name=l742 lab=clknet_5_29__leaf_wclk}
C {devices/lab_pin.sym} 12064 1520 0 0 {name=l743 lab=clknet_4_15_0_wclk}
C {devices/lab_pin.sym} 12144 1520 0 1 {name=l744 lab=clknet_5_30__leaf_wclk}
C {devices/lab_pin.sym} 12604 1520 0 0 {name=l745 lab=clknet_4_15_0_wclk}
C {devices/lab_pin.sym} 12684 1520 0 1 {name=l746 lab=clknet_5_31__leaf_wclk}
C {devices/lab_pin.sym} 13144 1520 0 0 {name=l747 lab=rbin_1_}
C {devices/lab_pin.sym} 13224 1520 0 1 {name=l748 lab=net39}
C {devices/lab_pin.sym} 13684 1520 0 0 {name=l749 lab=rbin_1_}
C {devices/lab_pin.sym} 13764 1520 0 1 {name=l750 lab=net41}
C {devices/lab_pin.sym} 14224 1520 0 0 {name=l751 lab=net48}
C {devices/lab_pin.sym} 14304 1520 0 1 {name=l752 lab=net42}
C {devices/lab_pin.sym} 184 1640 0 0 {name=l753 lab=net48}
C {devices/lab_pin.sym} 264 1640 0 1 {name=l754 lab=net45}
C {devices/lab_pin.sym} 724 1640 0 0 {name=l755 lab=rbin_0_}
C {devices/lab_pin.sym} 804 1640 0 1 {name=l756 lab=net48}
C {devices/lab_pin.sym} 1264 1640 0 0 {name=l757 lab=rbin_0_}
C {devices/lab_pin.sym} 1344 1640 0 1 {name=l758 lab=net49}
C {devices/lab_pin.sym} 1804 1640 0 0 {name=l759 lab=net9}
C {devices/lab_pin.sym} 1884 1640 0 1 {name=l760 lab=net52}
C {devices/lab_pin.sym} 2344 1640 0 0 {name=l761 lab=net9}
C {devices/lab_pin.sym} 2424 1640 0 1 {name=l762 lab=net53}
C {devices/lab_pin.sym} 2884 1640 0 0 {name=l763 lab=net55}
C {devices/lab_pin.sym} 2964 1640 0 1 {name=l764 lab=net54}
C {devices/lab_pin.sym} 3424 1640 0 0 {name=l765 lab=net8}
C {devices/lab_pin.sym} 3504 1640 0 1 {name=l766 lab=net55}
C {devices/lab_pin.sym} 3964 1640 0 0 {name=l767 lab=net57}
C {devices/lab_pin.sym} 4044 1640 0 1 {name=l768 lab=net56}
C {devices/lab_pin.sym} 4504 1640 0 0 {name=l769 lab=net7}
C {devices/lab_pin.sym} 4584 1640 0 1 {name=l770 lab=net57}
C {devices/lab_pin.sym} 5044 1640 0 0 {name=l771 lab=net6}
C {devices/lab_pin.sym} 5124 1640 0 1 {name=l772 lab=net58}
C {devices/lab_pin.sym} 5584 1640 0 0 {name=l773 lab=net6}
C {devices/lab_pin.sym} 5664 1640 0 1 {name=l774 lab=net59}
C {devices/lab_pin.sym} 6124 1640 0 0 {name=l775 lab=net5}
C {devices/lab_pin.sym} 6204 1640 0 1 {name=l776 lab=net60}
C {devices/lab_pin.sym} 6664 1640 0 0 {name=l777 lab=net5}
C {devices/lab_pin.sym} 6744 1640 0 1 {name=l778 lab=net61}
C {devices/lab_pin.sym} 7204 1640 0 0 {name=l779 lab=net4}
C {devices/lab_pin.sym} 7284 1640 0 1 {name=l780 lab=net62}
C {devices/lab_pin.sym} 7744 1640 0 0 {name=l781 lab=net4}
C {devices/lab_pin.sym} 7824 1640 0 1 {name=l782 lab=net63}
C {devices/lab_pin.sym} 8284 1640 0 0 {name=l783 lab=net3}
C {devices/lab_pin.sym} 8364 1640 0 1 {name=l784 lab=net64}
C {devices/lab_pin.sym} 8824 1640 0 0 {name=l785 lab=net3}
C {devices/lab_pin.sym} 8904 1640 0 1 {name=l786 lab=net65}
C {devices/lab_pin.sym} 9364 1640 0 0 {name=l787 lab=net71}
C {devices/lab_pin.sym} 9444 1640 0 1 {name=l788 lab=net70}
C {devices/lab_pin.sym} 9904 1640 0 0 {name=l789 lab=net10}
C {devices/lab_pin.sym} 9984 1640 0 1 {name=l790 lab=net71}
C {devices/lab_pin.sym} 10444 1640 0 0 {name=l791 lab=u_r2w_meta_4_}
C {devices/lab_pin.sym} 10524 1640 0 1 {name=l792 lab=net72}
C {devices/lab_pin.sym} 10984 1640 0 0 {name=l793 lab=u_r2w_meta_0_}
C {devices/lab_pin.sym} 11064 1640 0 1 {name=l794 lab=net73}
C {devices/lab_pin.sym} 11524 1640 0 0 {name=l795 lab=u_r2w_meta_3_}
C {devices/lab_pin.sym} 11604 1640 0 1 {name=l796 lab=net74}
C {devices/lab_pin.sym} 12064 1640 0 0 {name=l797 lab=u_w2r_meta_1_}
C {devices/lab_pin.sym} 12144 1640 0 1 {name=l798 lab=net75}
C {devices/lab_pin.sym} 12604 1640 0 0 {name=l799 lab=u_r2w_meta_2_}
C {devices/lab_pin.sym} 12684 1640 0 1 {name=l800 lab=net76}
C {devices/lab_pin.sym} 13144 1640 0 0 {name=l801 lab=u_w2r_meta_3_}
C {devices/lab_pin.sym} 13224 1640 0 1 {name=l802 lab=net77}
C {devices/lab_pin.sym} 13684 1640 0 0 {name=l803 lab=u_r2w_meta_1_}
C {devices/lab_pin.sym} 13764 1640 0 1 {name=l804 lab=net78}
C {devices/lab_pin.sym} 14224 1640 0 0 {name=l805 lab=u_w2r_meta_0_}
C {devices/lab_pin.sym} 14304 1640 0 1 {name=l806 lab=net79}
C {devices/lab_pin.sym} 184 1760 0 0 {name=l807 lab=u_w2r_meta_4_}
C {devices/lab_pin.sym} 264 1760 0 1 {name=l808 lab=net80}
C {devices/lab_pin.sym} 724 1760 0 0 {name=l809 lab=u_w2r_meta_2_}
C {devices/lab_pin.sym} 804 1760 0 1 {name=l810 lab=net81}
C {devices/lab_pin.sym} 1264 1760 0 0 {name=l811 lab=mem_4__2_}
C {devices/lab_pin.sym} 1344 1760 0 1 {name=l812 lab=net82}
C {devices/lab_pin.sym} 1804 1760 0 0 {name=l813 lab=mem_4__4_}
C {devices/lab_pin.sym} 1884 1760 0 1 {name=l814 lab=net83}
C {devices/lab_pin.sym} 2344 1760 0 0 {name=l815 lab=mem_0__0_}
C {devices/lab_pin.sym} 2424 1760 0 1 {name=l816 lab=net84}
C {devices/lab_pin.sym} 2884 1760 0 0 {name=l817 lab=mem_4__3_}
C {devices/lab_pin.sym} 2964 1760 0 1 {name=l818 lab=net85}
C {devices/lab_pin.sym} 3424 1760 0 0 {name=l819 lab=mem_0__3_}
C {devices/lab_pin.sym} 3504 1760 0 1 {name=l820 lab=net86}
C {devices/lab_pin.sym} 3964 1760 0 0 {name=l821 lab=mem_0__2_}
C {devices/lab_pin.sym} 4044 1760 0 1 {name=l822 lab=net87}
C {devices/lab_pin.sym} 4504 1760 0 0 {name=l823 lab=mem_8__5_}
C {devices/lab_pin.sym} 4584 1760 0 1 {name=l824 lab=net88}
C {devices/lab_pin.sym} 5044 1760 0 0 {name=l825 lab=mem_4__1_}
C {devices/lab_pin.sym} 5124 1760 0 1 {name=l826 lab=net89}
C {devices/lab_pin.sym} 5584 1760 0 0 {name=l827 lab=mem_4__0_}
C {devices/lab_pin.sym} 5664 1760 0 1 {name=l828 lab=net90}
C {devices/lab_pin.sym} 6124 1760 0 0 {name=l829 lab=mem_12__2_}
C {devices/lab_pin.sym} 6204 1760 0 1 {name=l830 lab=net91}
C {devices/lab_pin.sym} 6664 1760 0 0 {name=l831 lab=mem_4__6_}
C {devices/lab_pin.sym} 6744 1760 0 1 {name=l832 lab=net92}
C {devices/lab_pin.sym} 7204 1760 0 0 {name=l833 lab=mem_8__1_}
C {devices/lab_pin.sym} 7284 1760 0 1 {name=l834 lab=net93}
C {devices/lab_pin.sym} 7744 1760 0 0 {name=l835 lab=mem_8__7_}
C {devices/lab_pin.sym} 7824 1760 0 1 {name=l836 lab=net94}
C {devices/lab_pin.sym} 8284 1760 0 0 {name=l837 lab=mem_0__5_}
C {devices/lab_pin.sym} 8364 1760 0 1 {name=l838 lab=net95}
C {devices/lab_pin.sym} 8824 1760 0 0 {name=l839 lab=mem_12__4_}
C {devices/lab_pin.sym} 8904 1760 0 1 {name=l840 lab=net96}
C {devices/lab_pin.sym} 9364 1760 0 0 {name=l841 lab=mem_4__7_}
C {devices/lab_pin.sym} 9444 1760 0 1 {name=l842 lab=net97}
C {devices/lab_pin.sym} 9904 1760 0 0 {name=l843 lab=mem_12__1_}
C {devices/lab_pin.sym} 9984 1760 0 1 {name=l844 lab=net98}
C {devices/lab_pin.sym} 10444 1760 0 0 {name=l845 lab=mem_7__7_}
C {devices/lab_pin.sym} 10524 1760 0 1 {name=l846 lab=net99}
C {devices/lab_pin.sym} 10984 1760 0 0 {name=l847 lab=mem_8__4_}
C {devices/lab_pin.sym} 11064 1760 0 1 {name=l848 lab=net100}
C {devices/lab_pin.sym} 11524 1760 0 0 {name=l849 lab=mem_12__6_}
C {devices/lab_pin.sym} 11604 1760 0 1 {name=l850 lab=net101}
C {devices/lab_pin.sym} 12064 1760 0 0 {name=l851 lab=mem_0__1_}
C {devices/lab_pin.sym} 12144 1760 0 1 {name=l852 lab=net102}
C {devices/lab_pin.sym} 12604 1760 0 0 {name=l853 lab=mem_8__2_}
C {devices/lab_pin.sym} 12684 1760 0 1 {name=l854 lab=net103}
C {devices/lab_pin.sym} 13144 1760 0 0 {name=l855 lab=mem_14__6_}
C {devices/lab_pin.sym} 13224 1760 0 1 {name=l856 lab=net104}
C {devices/lab_pin.sym} 13684 1760 0 0 {name=l857 lab=mem_2__4_}
C {devices/lab_pin.sym} 13764 1760 0 1 {name=l858 lab=net105}
C {devices/lab_pin.sym} 14224 1760 0 0 {name=l859 lab=mem_7__4_}
C {devices/lab_pin.sym} 14304 1760 0 1 {name=l860 lab=net106}
C {devices/lab_pin.sym} 184 1880 0 0 {name=l861 lab=mem_4__5_}
C {devices/lab_pin.sym} 264 1880 0 1 {name=l862 lab=net107}
C {devices/lab_pin.sym} 724 1880 0 0 {name=l863 lab=mem_10__5_}
C {devices/lab_pin.sym} 804 1880 0 1 {name=l864 lab=net108}
C {devices/lab_pin.sym} 1264 1880 0 0 {name=l865 lab=mem_14__5_}
C {devices/lab_pin.sym} 1344 1880 0 1 {name=l866 lab=net109}
C {devices/lab_pin.sym} 1804 1880 0 0 {name=l867 lab=mem_2__5_}
C {devices/lab_pin.sym} 1884 1880 0 1 {name=l868 lab=net110}
C {devices/lab_pin.sym} 2344 1880 0 0 {name=l869 lab=mem_6__6_}
C {devices/lab_pin.sym} 2424 1880 0 1 {name=l870 lab=net111}
C {devices/lab_pin.sym} 2884 1880 0 0 {name=l871 lab=mem_8__3_}
C {devices/lab_pin.sym} 2964 1880 0 1 {name=l872 lab=net112}
C {devices/lab_pin.sym} 3424 1880 0 0 {name=l873 lab=mem_13__5_}
C {devices/lab_pin.sym} 3504 1880 0 1 {name=l874 lab=net113}
C {devices/lab_pin.sym} 3964 1880 0 0 {name=l875 lab=mem_3__6_}
C {devices/lab_pin.sym} 4044 1880 0 1 {name=l876 lab=net114}
C {devices/lab_pin.sym} 4504 1880 0 0 {name=l877 lab=mem_12__7_}
C {devices/lab_pin.sym} 4584 1880 0 1 {name=l878 lab=net115}
C {devices/lab_pin.sym} 5044 1880 0 0 {name=l879 lab=mem_0__6_}
C {devices/lab_pin.sym} 5124 1880 0 1 {name=l880 lab=net116}
C {devices/lab_pin.sym} 5584 1880 0 0 {name=l881 lab=mem_7__2_}
C {devices/lab_pin.sym} 5664 1880 0 1 {name=l882 lab=net117}
C {devices/lab_pin.sym} 6124 1880 0 0 {name=l883 lab=mem_10__4_}
C {devices/lab_pin.sym} 6204 1880 0 1 {name=l884 lab=net118}
C {devices/lab_pin.sym} 6664 1880 0 0 {name=l885 lab=mem_11__3_}
C {devices/lab_pin.sym} 6744 1880 0 1 {name=l886 lab=net119}
C {devices/lab_pin.sym} 7204 1880 0 0 {name=l887 lab=mem_0__4_}
C {devices/lab_pin.sym} 7284 1880 0 1 {name=l888 lab=net120}
C {devices/lab_pin.sym} 7744 1880 0 0 {name=l889 lab=mem_5__1_}
C {devices/lab_pin.sym} 7824 1880 0 1 {name=l890 lab=net121}
C {devices/lab_pin.sym} 8284 1880 0 0 {name=l891 lab=mem_1__2_}
C {devices/lab_pin.sym} 8364 1880 0 1 {name=l892 lab=net122}
C {devices/lab_pin.sym} 8824 1880 0 0 {name=l893 lab=mem_11__1_}
C {devices/lab_pin.sym} 8904 1880 0 1 {name=l894 lab=net123}
C {devices/lab_pin.sym} 9364 1880 0 0 {name=l895 lab=mem_15__2_}
C {devices/lab_pin.sym} 9444 1880 0 1 {name=l896 lab=net124}
C {devices/lab_pin.sym} 9904 1880 0 0 {name=l897 lab=mem_1__7_}
C {devices/lab_pin.sym} 9984 1880 0 1 {name=l898 lab=net125}
C {devices/lab_pin.sym} 10444 1880 0 0 {name=l899 lab=mem_13__2_}
C {devices/lab_pin.sym} 10524 1880 0 1 {name=l900 lab=net126}
C {devices/lab_pin.sym} 10984 1880 0 0 {name=l901 lab=mem_9__7_}
C {devices/lab_pin.sym} 11064 1880 0 1 {name=l902 lab=net127}
C {devices/lab_pin.sym} 11524 1880 0 0 {name=l903 lab=mem_12__0_}
C {devices/lab_pin.sym} 11604 1880 0 1 {name=l904 lab=net128}
C {devices/lab_pin.sym} 12064 1880 0 0 {name=l905 lab=mem_3__5_}
C {devices/lab_pin.sym} 12144 1880 0 1 {name=l906 lab=net129}
C {devices/lab_pin.sym} 12604 1880 0 0 {name=l907 lab=mem_10__3_}
C {devices/lab_pin.sym} 12684 1880 0 1 {name=l908 lab=net130}
C {devices/lab_pin.sym} 13144 1880 0 0 {name=l909 lab=mem_7__6_}
C {devices/lab_pin.sym} 13224 1880 0 1 {name=l910 lab=net131}
C {devices/lab_pin.sym} 13684 1880 0 0 {name=l911 lab=mem_2__1_}
C {devices/lab_pin.sym} 13764 1880 0 1 {name=l912 lab=net132}
C {devices/lab_pin.sym} 14224 1880 0 0 {name=l913 lab=mem_15__5_}
C {devices/lab_pin.sym} 14304 1880 0 1 {name=l914 lab=net133}
C {devices/lab_pin.sym} 184 2000 0 0 {name=l915 lab=mem_8__0_}
C {devices/lab_pin.sym} 264 2000 0 1 {name=l916 lab=net134}
C {devices/lab_pin.sym} 724 2000 0 0 {name=l917 lab=mem_10__1_}
C {devices/lab_pin.sym} 804 2000 0 1 {name=l918 lab=net135}
C {devices/lab_pin.sym} 1264 2000 0 0 {name=l919 lab=mem_5__6_}
C {devices/lab_pin.sym} 1344 2000 0 1 {name=l920 lab=net136}
C {devices/lab_pin.sym} 1804 2000 0 0 {name=l921 lab=mem_15__1_}
C {devices/lab_pin.sym} 1884 2000 0 1 {name=l922 lab=net137}
C {devices/lab_pin.sym} 2344 2000 0 0 {name=l923 lab=mem_6__5_}
C {devices/lab_pin.sym} 2424 2000 0 1 {name=l924 lab=net138}
C {devices/lab_pin.sym} 2884 2000 0 0 {name=l925 lab=mem_0__7_}
C {devices/lab_pin.sym} 2964 2000 0 1 {name=l926 lab=net139}
C {devices/lab_pin.sym} 3424 2000 0 0 {name=l927 lab=mem_8__6_}
C {devices/lab_pin.sym} 3504 2000 0 1 {name=l928 lab=net140}
C {devices/lab_pin.sym} 3964 2000 0 0 {name=l929 lab=mem_15__7_}
C {devices/lab_pin.sym} 4044 2000 0 1 {name=l930 lab=net141}
C {devices/lab_pin.sym} 4504 2000 0 0 {name=l931 lab=mem_3__0_}
C {devices/lab_pin.sym} 4584 2000 0 1 {name=l932 lab=net142}
C {devices/lab_pin.sym} 5044 2000 0 0 {name=l933 lab=mem_15__4_}
C {devices/lab_pin.sym} 5124 2000 0 1 {name=l934 lab=net143}
C {devices/lab_pin.sym} 5584 2000 0 0 {name=l935 lab=mem_2__2_}
C {devices/lab_pin.sym} 5664 2000 0 1 {name=l936 lab=net144}
C {devices/lab_pin.sym} 6124 2000 0 0 {name=l937 lab=mem_10__7_}
C {devices/lab_pin.sym} 6204 2000 0 1 {name=l938 lab=net145}
C {devices/lab_pin.sym} 6664 2000 0 0 {name=l939 lab=mem_10__6_}
C {devices/lab_pin.sym} 6744 2000 0 1 {name=l940 lab=net146}
C {devices/lab_pin.sym} 7204 2000 0 0 {name=l941 lab=mem_14__2_}
C {devices/lab_pin.sym} 7284 2000 0 1 {name=l942 lab=net147}
C {devices/lab_pin.sym} 7744 2000 0 0 {name=l943 lab=mem_7__5_}
C {devices/lab_pin.sym} 7824 2000 0 1 {name=l944 lab=net148}
C {devices/lab_pin.sym} 8284 2000 0 0 {name=l945 lab=mem_1__0_}
C {devices/lab_pin.sym} 8364 2000 0 1 {name=l946 lab=net149}
C {devices/lab_pin.sym} 8824 2000 0 0 {name=l947 lab=mem_15__3_}
C {devices/lab_pin.sym} 8904 2000 0 1 {name=l948 lab=net150}
C {devices/lab_pin.sym} 9364 2000 0 0 {name=l949 lab=mem_9__3_}
C {devices/lab_pin.sym} 9444 2000 0 1 {name=l950 lab=net151}
C {devices/lab_pin.sym} 9904 2000 0 0 {name=l951 lab=mem_10__2_}
C {devices/lab_pin.sym} 9984 2000 0 1 {name=l952 lab=net152}
C {devices/lab_pin.sym} 10444 2000 0 0 {name=l953 lab=mem_9__0_}
C {devices/lab_pin.sym} 10524 2000 0 1 {name=l954 lab=net153}
C {devices/lab_pin.sym} 10984 2000 0 0 {name=l955 lab=mem_9__5_}
C {devices/lab_pin.sym} 11064 2000 0 1 {name=l956 lab=net154}
C {devices/lab_pin.sym} 11524 2000 0 0 {name=l957 lab=mem_13__1_}
C {devices/lab_pin.sym} 11604 2000 0 1 {name=l958 lab=net155}
C {devices/lab_pin.sym} 12064 2000 0 0 {name=l959 lab=mem_11__5_}
C {devices/lab_pin.sym} 12144 2000 0 1 {name=l960 lab=net156}
C {devices/lab_pin.sym} 12604 2000 0 0 {name=l961 lab=mem_12__3_}
C {devices/lab_pin.sym} 12684 2000 0 1 {name=l962 lab=net157}
C {devices/lab_pin.sym} 13144 2000 0 0 {name=l963 lab=mem_15__6_}
C {devices/lab_pin.sym} 13224 2000 0 1 {name=l964 lab=net158}
C {devices/lab_pin.sym} 13684 2000 0 0 {name=l965 lab=mem_3__3_}
C {devices/lab_pin.sym} 13764 2000 0 1 {name=l966 lab=net159}
C {devices/lab_pin.sym} 14224 2000 0 0 {name=l967 lab=mem_3__7_}
C {devices/lab_pin.sym} 14304 2000 0 1 {name=l968 lab=net160}
C {devices/lab_pin.sym} 184 2120 0 0 {name=l969 lab=mem_11__7_}
C {devices/lab_pin.sym} 264 2120 0 1 {name=l970 lab=net161}
C {devices/lab_pin.sym} 724 2120 0 0 {name=l971 lab=mem_11__0_}
C {devices/lab_pin.sym} 804 2120 0 1 {name=l972 lab=net162}
C {devices/lab_pin.sym} 1264 2120 0 0 {name=l973 lab=mem_11__2_}
C {devices/lab_pin.sym} 1344 2120 0 1 {name=l974 lab=net163}
C {devices/lab_pin.sym} 1804 2120 0 0 {name=l975 lab=mem_11__6_}
C {devices/lab_pin.sym} 1884 2120 0 1 {name=l976 lab=net164}
C {devices/lab_pin.sym} 2344 2120 0 0 {name=l977 lab=mem_6__1_}
C {devices/lab_pin.sym} 2424 2120 0 1 {name=l978 lab=net165}
C {devices/lab_pin.sym} 2884 2120 0 0 {name=l979 lab=mem_7__1_}
C {devices/lab_pin.sym} 2964 2120 0 1 {name=l980 lab=net166}
C {devices/lab_pin.sym} 3424 2120 0 0 {name=l981 lab=mem_14__4_}
C {devices/lab_pin.sym} 3504 2120 0 1 {name=l982 lab=net167}
C {devices/lab_pin.sym} 3964 2120 0 0 {name=l983 lab=mem_15__0_}
C {devices/lab_pin.sym} 4044 2120 0 1 {name=l984 lab=net168}
C {devices/lab_pin.sym} 4504 2120 0 0 {name=l985 lab=mem_13__7_}
C {devices/lab_pin.sym} 4584 2120 0 1 {name=l986 lab=net169}
C {devices/lab_pin.sym} 5044 2120 0 0 {name=l987 lab=mem_3__4_}
C {devices/lab_pin.sym} 5124 2120 0 1 {name=l988 lab=net170}
C {devices/lab_pin.sym} 5584 2120 0 0 {name=l989 lab=mem_2__7_}
C {devices/lab_pin.sym} 5664 2120 0 1 {name=l990 lab=net171}
C {devices/lab_pin.sym} 6124 2120 0 0 {name=l991 lab=mem_5__7_}
C {devices/lab_pin.sym} 6204 2120 0 1 {name=l992 lab=net172}
C {devices/lab_pin.sym} 6664 2120 0 0 {name=l993 lab=mem_6__7_}
C {devices/lab_pin.sym} 6744 2120 0 1 {name=l994 lab=net173}
C {devices/lab_pin.sym} 7204 2120 0 0 {name=l995 lab=mem_1__1_}
C {devices/lab_pin.sym} 7284 2120 0 1 {name=l996 lab=net174}
C {devices/lab_pin.sym} 7744 2120 0 0 {name=l997 lab=mem_1__5_}
C {devices/lab_pin.sym} 7824 2120 0 1 {name=l998 lab=net175}
C {devices/lab_pin.sym} 8284 2120 0 0 {name=l999 lab=mem_5__0_}
C {devices/lab_pin.sym} 8364 2120 0 1 {name=l1000 lab=net176}
C {devices/lab_pin.sym} 8824 2120 0 0 {name=l1001 lab=mem_9__1_}
C {devices/lab_pin.sym} 8904 2120 0 1 {name=l1002 lab=net177}
C {devices/lab_pin.sym} 9364 2120 0 0 {name=l1003 lab=mem_1__6_}
C {devices/lab_pin.sym} 9444 2120 0 1 {name=l1004 lab=net178}
C {devices/lab_pin.sym} 9904 2120 0 0 {name=l1005 lab=mem_14__3_}
C {devices/lab_pin.sym} 9984 2120 0 1 {name=l1006 lab=net179}
C {devices/lab_pin.sym} 10444 2120 0 0 {name=l1007 lab=mem_6__4_}
C {devices/lab_pin.sym} 10524 2120 0 1 {name=l1008 lab=net180}
C {devices/lab_pin.sym} 10984 2120 0 0 {name=l1009 lab=mem_13__0_}
C {devices/lab_pin.sym} 11064 2120 0 1 {name=l1010 lab=net181}
C {devices/lab_pin.sym} 11524 2120 0 0 {name=l1011 lab=mem_5__2_}
C {devices/lab_pin.sym} 11604 2120 0 1 {name=l1012 lab=net182}
C {devices/lab_pin.sym} 12064 2120 0 0 {name=l1013 lab=mem_3__2_}
C {devices/lab_pin.sym} 12144 2120 0 1 {name=l1014 lab=net183}
C {devices/lab_pin.sym} 12604 2120 0 0 {name=l1015 lab=mem_7__3_}
C {devices/lab_pin.sym} 12684 2120 0 1 {name=l1016 lab=net184}
C {devices/lab_pin.sym} 13144 2120 0 0 {name=l1017 lab=mem_5__3_}
C {devices/lab_pin.sym} 13224 2120 0 1 {name=l1018 lab=net185}
C {devices/lab_pin.sym} 13684 2120 0 0 {name=l1019 lab=mem_14__1_}
C {devices/lab_pin.sym} 13764 2120 0 1 {name=l1020 lab=net186}
C {devices/lab_pin.sym} 14224 2120 0 0 {name=l1021 lab=mem_13__3_}
C {devices/lab_pin.sym} 14304 2120 0 1 {name=l1022 lab=net187}
C {devices/lab_pin.sym} 184 2240 0 0 {name=l1023 lab=mem_6__0_}
C {devices/lab_pin.sym} 264 2240 0 1 {name=l1024 lab=net188}
C {devices/lab_pin.sym} 724 2240 0 0 {name=l1025 lab=mem_11__4_}
C {devices/lab_pin.sym} 804 2240 0 1 {name=l1026 lab=net189}
C {devices/lab_pin.sym} 1264 2240 0 0 {name=l1027 lab=mem_12__5_}
C {devices/lab_pin.sym} 1344 2240 0 1 {name=l1028 lab=net190}
C {devices/lab_pin.sym} 1804 2240 0 0 {name=l1029 lab=mem_14__7_}
C {devices/lab_pin.sym} 1884 2240 0 1 {name=l1030 lab=net191}
C {devices/lab_pin.sym} 2344 2240 0 0 {name=l1031 lab=mem_14__0_}
C {devices/lab_pin.sym} 2424 2240 0 1 {name=l1032 lab=net192}
C {devices/lab_pin.sym} 2884 2240 0 0 {name=l1033 lab=mem_1__3_}
C {devices/lab_pin.sym} 2964 2240 0 1 {name=l1034 lab=net193}
C {devices/lab_pin.sym} 3424 2240 0 0 {name=l1035 lab=mem_2__6_}
C {devices/lab_pin.sym} 3504 2240 0 1 {name=l1036 lab=net194}
C {devices/lab_pin.sym} 3964 2240 0 0 {name=l1037 lab=mem_7__0_}
C {devices/lab_pin.sym} 4044 2240 0 1 {name=l1038 lab=net195}
C {devices/lab_pin.sym} 4504 2240 0 0 {name=l1039 lab=mem_9__6_}
C {devices/lab_pin.sym} 4584 2240 0 1 {name=l1040 lab=net196}
C {devices/lab_pin.sym} 5044 2240 0 0 {name=l1041 lab=mem_2__0_}
C {devices/lab_pin.sym} 5124 2240 0 1 {name=l1042 lab=net197}
C {devices/lab_pin.sym} 5584 2240 0 0 {name=l1043 lab=mem_9__4_}
C {devices/lab_pin.sym} 5664 2240 0 1 {name=l1044 lab=net198}
C {devices/lab_pin.sym} 6124 2240 0 0 {name=l1045 lab=mem_5__4_}
C {devices/lab_pin.sym} 6204 2240 0 1 {name=l1046 lab=net199}
C {devices/lab_pin.sym} 6664 2240 0 0 {name=l1047 lab=mem_3__1_}
C {devices/lab_pin.sym} 6744 2240 0 1 {name=l1048 lab=net200}
C {devices/lab_pin.sym} 7204 2240 0 0 {name=l1049 lab=mem_6__3_}
C {devices/lab_pin.sym} 7284 2240 0 1 {name=l1050 lab=net201}
C {devices/lab_pin.sym} 7744 2240 0 0 {name=l1051 lab=mem_5__5_}
C {devices/lab_pin.sym} 7824 2240 0 1 {name=l1052 lab=net202}
C {devices/lab_pin.sym} 8284 2240 0 0 {name=l1053 lab=mem_1__4_}
C {devices/lab_pin.sym} 8364 2240 0 1 {name=l1054 lab=net203}
C {devices/lab_pin.sym} 8824 2240 0 0 {name=l1055 lab=mem_10__0_}
C {devices/lab_pin.sym} 8904 2240 0 1 {name=l1056 lab=net204}
C {devices/lab_pin.sym} 9364 2240 0 0 {name=l1057 lab=mem_6__2_}
C {devices/lab_pin.sym} 9444 2240 0 1 {name=l1058 lab=net205}
C {devices/lab_pin.sym} 9904 2240 0 0 {name=l1059 lab=mem_13__4_}
C {devices/lab_pin.sym} 9984 2240 0 1 {name=l1060 lab=net206}
C {devices/lab_pin.sym} 10444 2240 0 0 {name=l1061 lab=mem_2__3_}
C {devices/lab_pin.sym} 10524 2240 0 1 {name=l1062 lab=net207}
C {devices/lab_pin.sym} 10984 2240 0 0 {name=l1063 lab=mem_9__2_}
C {devices/lab_pin.sym} 11064 2240 0 1 {name=l1064 lab=net208}
C {devices/lab_pin.sym} 11524 2240 0 0 {name=l1065 lab=mem_13__6_}
C {devices/lab_pin.sym} 11604 2240 0 1 {name=l1066 lab=net209}
C {devices/lab_pin.sym} 12064 2240 0 0 {name=l1067 lab=wbin_1_}
C {devices/lab_pin.sym} 12144 2240 0 1 {name=l1068 lab=net210}
C {devices/lab_pin.sym} 12604 2240 0 0 {name=l1069 lab=u_w2r_d_4_}
C {devices/lab_pin.sym} 12684 2240 0 1 {name=l1070 lab=net211}
C {devices/lab_pin.sym} 13144 2240 0 0 {name=l1071 lab=rbin_4_}
C {devices/lab_pin.sym} 13224 2240 0 1 {name=l1072 lab=net212}
C {devices/lab_pin.sym} 13684 2240 0 0 {name=l1073 lab=wbin_2_}
C {devices/lab_pin.sym} 13764 2240 0 1 {name=l1074 lab=net213}
C {devices/lab_pin.sym} 14224 2240 0 0 {name=l1075 lab=wbin_0_}
C {devices/lab_pin.sym} 14304 2240 0 1 {name=l1076 lab=net214}
C {devices/lab_pin.sym} 184 2360 0 0 {name=l1077 lab=rinc}
C {devices/lab_pin.sym} 264 2360 0 1 {name=l1078 lab=net1}
C {devices/lab_pin.sym} 724 2360 0 0 {name=l1079 lab=rrst_n}
C {devices/lab_pin.sym} 804 2360 0 1 {name=l1080 lab=net2}
C {devices/lab_pin.sym} 1264 2360 0 0 {name=l1081 lab=wdata[0]}
C {devices/lab_pin.sym} 1344 2360 0 1 {name=l1082 lab=net3}
C {devices/lab_pin.sym} 1804 2360 0 0 {name=l1083 lab=wdata[1]}
C {devices/lab_pin.sym} 1884 2360 0 1 {name=l1084 lab=net4}
C {devices/lab_pin.sym} 2344 2360 0 0 {name=l1085 lab=wdata[2]}
C {devices/lab_pin.sym} 2424 2360 0 1 {name=l1086 lab=net5}
C {devices/lab_pin.sym} 2884 2360 0 0 {name=l1087 lab=wdata[3]}
C {devices/lab_pin.sym} 2964 2360 0 1 {name=l1088 lab=net6}
C {devices/lab_pin.sym} 3424 2360 0 0 {name=l1089 lab=wdata[4]}
C {devices/lab_pin.sym} 3504 2360 0 1 {name=l1090 lab=net7}
C {devices/lab_pin.sym} 3964 2360 0 0 {name=l1091 lab=wdata[5]}
C {devices/lab_pin.sym} 4044 2360 0 1 {name=l1092 lab=net8}
C {devices/lab_pin.sym} 4504 2360 0 0 {name=l1093 lab=wdata[6]}
C {devices/lab_pin.sym} 4584 2360 0 1 {name=l1094 lab=net9}
C {devices/lab_pin.sym} 5044 2360 0 0 {name=l1095 lab=wdata[7]}
C {devices/lab_pin.sym} 5124 2360 0 1 {name=l1096 lab=net10}
C {devices/lab_pin.sym} 5584 2360 0 0 {name=l1097 lab=winc}
C {devices/lab_pin.sym} 5664 2360 0 1 {name=l1098 lab=net11}
C {devices/lab_pin.sym} 6124 2360 0 0 {name=l1099 lab=wrst_n}
C {devices/lab_pin.sym} 6204 2360 0 1 {name=l1100 lab=net12}
C {devices/lab_pin.sym} 184 2630 0 0 {name=l1101 lab=_179_}
C {devices/lab_pin.sym} 184 2670 0 0 {name=l1102 lab=_181_}
C {devices/lab_pin.sym} 184 2710 0 0 {name=l1103 lab=_184_}
C {devices/lab_pin.sym} 344 2670 0 1 {name=l1104 lab=_186_}
C {devices/lab_pin.sym} 724 2630 0 0 {name=l1105 lab=_128_}
C {devices/lab_pin.sym} 724 2670 0 0 {name=l1106 lab=_140_}
C {devices/lab_pin.sym} 724 2710 0 0 {name=l1107 lab=_193_}
C {devices/lab_pin.sym} 884 2670 0 1 {name=l1108 lab=_195_}
C {devices/lab_pin.sym} 1264 2630 0 0 {name=l1109 lab=_192_}
C {devices/lab_pin.sym} 1264 2670 0 0 {name=l1110 lab=_195_}
C {devices/lab_pin.sym} 1264 2710 0 0 {name=l1111 lab=_198_}
C {devices/lab_pin.sym} 1424 2670 0 1 {name=l1112 lab=_200_}
C {devices/lab_pin.sym} 1804 2630 0 0 {name=l1113 lab=net1}
C {devices/lab_pin.sym} 1804 2670 0 0 {name=l1114 lab=_162_}
C {devices/lab_pin.sym} 1804 2710 0 0 {name=l1115 lab=net51}
C {devices/lab_pin.sym} 1964 2670 0 1 {name=l1116 lab=_166_}
C {devices/lab_pin.sym} 2344 2630 0 0 {name=l1117 lab=_208_}
C {devices/lab_pin.sym} 2344 2670 0 0 {name=l1118 lab=_209_}
C {devices/lab_pin.sym} 2344 2710 0 0 {name=l1119 lab=_212_}
C {devices/lab_pin.sym} 2344 2750 0 0 {name=l1120 lab=_135_}
C {devices/lab_pin.sym} 2504 2690 0 1 {name=l1121 lab=net13}
C {devices/lab_pin.sym} 2884 2630 0 0 {name=l1122 lab=_214_}
C {devices/lab_pin.sym} 2884 2670 0 0 {name=l1123 lab=_216_}
C {devices/lab_pin.sym} 2884 2710 0 0 {name=l1124 lab=_219_}
C {devices/lab_pin.sym} 2884 2750 0 0 {name=l1125 lab=_135_}
C {devices/lab_pin.sym} 3044 2690 0 1 {name=l1126 lab=net14}
C {devices/lab_pin.sym} 3424 2630 0 0 {name=l1127 lab=_221_}
C {devices/lab_pin.sym} 3424 2670 0 0 {name=l1128 lab=_223_}
C {devices/lab_pin.sym} 3424 2710 0 0 {name=l1129 lab=_226_}
C {devices/lab_pin.sym} 3424 2750 0 0 {name=l1130 lab=_135_}
C {devices/lab_pin.sym} 3584 2690 0 1 {name=l1131 lab=net15}
C {devices/lab_pin.sym} 3964 2630 0 0 {name=l1132 lab=_228_}
C {devices/lab_pin.sym} 3964 2670 0 0 {name=l1133 lab=_230_}
C {devices/lab_pin.sym} 3964 2710 0 0 {name=l1134 lab=_233_}
C {devices/lab_pin.sym} 3964 2750 0 0 {name=l1135 lab=_135_}
C {devices/lab_pin.sym} 4124 2690 0 1 {name=l1136 lab=net16}
C {devices/lab_pin.sym} 4504 2630 0 0 {name=l1137 lab=_235_}
C {devices/lab_pin.sym} 4504 2670 0 0 {name=l1138 lab=_237_}
C {devices/lab_pin.sym} 4504 2710 0 0 {name=l1139 lab=_240_}
C {devices/lab_pin.sym} 4504 2750 0 0 {name=l1140 lab=_135_}
C {devices/lab_pin.sym} 4664 2690 0 1 {name=l1141 lab=net17}
C {devices/lab_pin.sym} 5044 2630 0 0 {name=l1142 lab=_242_}
C {devices/lab_pin.sym} 5044 2670 0 0 {name=l1143 lab=_244_}
C {devices/lab_pin.sym} 5044 2710 0 0 {name=l1144 lab=_247_}
C {devices/lab_pin.sym} 5044 2750 0 0 {name=l1145 lab=_135_}
C {devices/lab_pin.sym} 5204 2690 0 1 {name=l1146 lab=net18}
C {devices/lab_pin.sym} 5584 2630 0 0 {name=l1147 lab=_249_}
C {devices/lab_pin.sym} 5584 2670 0 0 {name=l1148 lab=_251_}
C {devices/lab_pin.sym} 5584 2710 0 0 {name=l1149 lab=_254_}
C {devices/lab_pin.sym} 5584 2750 0 0 {name=l1150 lab=_135_}
C {devices/lab_pin.sym} 5744 2690 0 1 {name=l1151 lab=net19}
C {devices/lab_pin.sym} 6124 2630 0 0 {name=l1152 lab=_256_}
C {devices/lab_pin.sym} 6124 2670 0 0 {name=l1153 lab=_258_}
C {devices/lab_pin.sym} 6124 2710 0 0 {name=l1154 lab=_261_}
C {devices/lab_pin.sym} 6124 2750 0 0 {name=l1155 lab=_135_}
C {devices/lab_pin.sym} 6284 2690 0 1 {name=l1156 lab=net20}
C {devices/lab_pin.sym} 6664 2630 0 0 {name=l1157 lab=_182_}
C {devices/lab_pin.sym} 6664 2670 0 0 {name=l1158 lab=_186_}
C {devices/lab_pin.sym} 6664 2710 0 0 {name=l1159 lab=_188_}
C {devices/lab_pin.sym} 6664 2750 0 0 {name=l1160 lab=_187_}
C {devices/lab_pin.sym} 6824 2690 0 1 {name=l1161 lab=_191_}
C {devices/lab_pin.sym} 7204 2630 0 0 {name=l1162 lab=_197_}
C {devices/lab_pin.sym} 7204 2670 0 0 {name=l1163 lab=_200_}
C {devices/lab_pin.sym} 7204 2710 0 0 {name=l1164 lab=_202_}
C {devices/lab_pin.sym} 7204 2750 0 0 {name=l1165 lab=_201_}
C {devices/lab_pin.sym} 7364 2690 0 1 {name=l1166 lab=_205_}
C {devices/lab_pin.sym} 7744 2630 0 0 {name=l1167 lab=_129_}
C {devices/lab_pin.sym} 7744 2670 0 0 {name=l1168 lab=u_w2r_d_0_}
C {devices/lab_pin.sym} 7744 2710 0 0 {name=l1169 lab=u_w2r_d_3_}
C {devices/lab_pin.sym} 7744 2750 0 0 {name=l1170 lab=rgray_w_3_}
C {devices/lab_pin.sym} 7744 2790 0 0 {name=l1171 lab=_149_}
C {devices/lab_pin.sym} 7904 2710 0 1 {name=l1172 lab=_150_}
C {devices/lab_pin.sym} 8284 2630 0 0 {name=l1173 lab=_130_}
C {devices/lab_pin.sym} 8284 2670 0 0 {name=l1174 lab=rgray_0_}
C {devices/lab_pin.sym} 8284 2710 0 0 {name=l1175 lab=_133_}
C {devices/lab_pin.sym} 8284 2750 0 0 {name=l1176 lab=u_w2r_q_1_}
C {devices/lab_pin.sym} 8284 2790 0 0 {name=l1177 lab=_157_}
C {devices/lab_pin.sym} 8444 2710 0 1 {name=l1178 lab=_158_}
C {devices/lab_pin.sym} 8824 2630 0 0 {name=l1179 lab=_131_}
C {devices/lab_pin.sym} 8824 2670 0 0 {name=l1180 lab=_144_}
C {devices/lab_pin.sym} 8944 2650 0 1 {name=l1181 lab=_146_}
C {devices/lab_pin.sym} 9364 2630 0 0 {name=l1182 lab=wbin_0_}
C {devices/lab_pin.sym} 9364 2670 0 0 {name=l1183 lab=_153_}
C {devices/lab_pin.sym} 9484 2650 0 1 {name=l1184 lab=_154_}
C {devices/lab_pin.sym} 9904 2630 0 0 {name=l1185 lab=net40}
C {devices/lab_pin.sym} 9904 2670 0 0 {name=l1186 lab=_163_}
C {devices/lab_pin.sym} 10024 2650 0 1 {name=l1187 lab=_164_}
C {devices/lab_pin.sym} 10444 2630 0 0 {name=l1188 lab=net34}
C {devices/lab_pin.sym} 10444 2670 0 0 {name=l1189 lab=_167_}
C {devices/lab_pin.sym} 10564 2650 0 1 {name=l1190 lab=_169_}
C {devices/lab_pin.sym} 10984 2630 0 0 {name=l1191 lab=_136_}
C {devices/lab_pin.sym} 10984 2670 0 0 {name=l1192 lab=_155_}
C {devices/lab_pin.sym} 11104 2650 0 1 {name=l1193 lab=_172_}
C {devices/lab_pin.sym} 11524 2630 0 0 {name=l1194 lab=wbin_2_}
C {devices/lab_pin.sym} 11524 2670 0 0 {name=l1195 lab=net33}
C {devices/lab_pin.sym} 11644 2650 0 1 {name=l1196 lab=_173_}
C {devices/lab_pin.sym} 12064 2630 0 0 {name=l1197 lab=wbin_2_}
C {devices/lab_pin.sym} 12064 2670 0 0 {name=l1198 lab=wbin_3_}
C {devices/lab_pin.sym} 12184 2650 0 1 {name=l1199 lab=_177_}
C {devices/lab_pin.sym} 12604 2630 0 0 {name=l1200 lab=net34}
C {devices/lab_pin.sym} 12604 2670 0 0 {name=l1201 lab=_141_}
C {devices/lab_pin.sym} 12724 2650 0 1 {name=l1202 lab=_187_}
C {devices/lab_pin.sym} 13144 2630 0 0 {name=l1203 lab=wbin_3_}
C {devices/lab_pin.sym} 13144 2670 0 0 {name=l1204 lab=wbin_2_}
C {devices/lab_pin.sym} 13264 2650 0 1 {name=l1205 lab=_175_}
C {devices/lab_pin.sym} 13684 2630 0 0 {name=l1206 lab=_185_}
C {devices/lab_pin.sym} 13684 2670 0 0 {name=l1207 lab=_186_}
C {devices/lab_pin.sym} 13804 2650 0 1 {name=l1208 lab=net24}
C {devices/lab_pin.sym} 14224 2630 0 0 {name=l1209 lab=_187_}
C {devices/lab_pin.sym} 14224 2670 0 0 {name=l1210 lab=_188_}
C {devices/lab_pin.sym} 14344 2650 0 1 {name=l1211 lab=_189_}
C {devices/lab_pin.sym} 184 2930 0 0 {name=l1212 lab=_194_}
C {devices/lab_pin.sym} 184 2970 0 0 {name=l1213 lab=_195_}
C {devices/lab_pin.sym} 304 2950 0 1 {name=l1214 lab=net29}
C {devices/lab_pin.sym} 724 2930 0 0 {name=l1215 lab=_199_}
C {devices/lab_pin.sym} 724 2970 0 0 {name=l1216 lab=_200_}
C {devices/lab_pin.sym} 844 2950 0 1 {name=l1217 lab=net30}
C {devices/lab_pin.sym} 1264 2930 0 0 {name=l1218 lab=_262_}
C {devices/lab_pin.sym} 1264 2970 0 0 {name=l1219 lab=_263_}
C {devices/lab_pin.sym} 1384 2950 0 1 {name=l1220 lab=_264_}
C {devices/lab_pin.sym} 1804 2930 0 0 {name=l1221 lab=wbin_2_}
C {devices/lab_pin.sym} 1804 2970 0 0 {name=l1222 lab=wbin_3_}
C {devices/lab_pin.sym} 1924 2950 0 1 {name=l1223 lab=_266_}
C {devices/lab_pin.sym} 2344 2930 0 0 {name=l1224 lab=_262_}
C {devices/lab_pin.sym} 2344 2970 0 0 {name=l1225 lab=_266_}
C {devices/lab_pin.sym} 2464 2950 0 1 {name=l1226 lab=_279_}
C {devices/lab_pin.sym} 2884 2930 0 0 {name=l1227 lab=net51}
C {devices/lab_pin.sym} 2884 2970 0 0 {name=l1228 lab=net1}
C {devices/lab_pin.sym} 2884 3010 0 0 {name=l1229 lab=_162_}
C {devices/lab_pin.sym} 3004 2970 0 1 {name=l1230 lab=_163_}
C {devices/lab_pin.sym} 3424 2930 0 0 {name=l1231 lab=net40}
C {devices/lab_pin.sym} 3424 2970 0 0 {name=l1232 lab=net35}
C {devices/lab_pin.sym} 3424 3010 0 0 {name=l1233 lab=_163_}
C {devices/lab_pin.sym} 3544 2970 0 1 {name=l1234 lab=_167_}
C {devices/lab_pin.sym} 3964 2930 0 0 {name=l1235 lab=_179_}
C {devices/lab_pin.sym} 3964 2970 0 0 {name=l1236 lab=_181_}
C {devices/lab_pin.sym} 3964 3010 0 0 {name=l1237 lab=_184_}
C {devices/lab_pin.sym} 4084 2970 0 1 {name=l1238 lab=_185_}
C {devices/lab_pin.sym} 4504 2930 0 0 {name=l1239 lab=_128_}
C {devices/lab_pin.sym} 4504 2970 0 0 {name=l1240 lab=_140_}
C {devices/lab_pin.sym} 4504 3010 0 0 {name=l1241 lab=_193_}
C {devices/lab_pin.sym} 4624 2970 0 1 {name=l1242 lab=_194_}
C {devices/lab_pin.sym} 5044 2930 0 0 {name=l1243 lab=_192_}
C {devices/lab_pin.sym} 5044 2970 0 0 {name=l1244 lab=_195_}
C {devices/lab_pin.sym} 5044 3010 0 0 {name=l1245 lab=_198_}
C {devices/lab_pin.sym} 5164 2970 0 1 {name=l1246 lab=_199_}
C {devices/lab_pin.sym} 5584 2930 0 0 {name=l1247 lab=_128_}
C {devices/lab_pin.sym} 5584 2970 0 0 {name=l1248 lab=wbin_1_}
C {devices/lab_pin.sym} 5584 3010 0 0 {name=l1249 lab=_153_}
C {devices/lab_pin.sym} 5704 2970 0 1 {name=l1250 lab=_265_}
C {devices/lab_pin.sym} 6124 2930 0 0 {name=l1251 lab=_128_}
C {devices/lab_pin.sym} 6124 2970 0 0 {name=l1252 lab=_136_}
C {devices/lab_pin.sym} 6124 3010 0 0 {name=l1253 lab=_153_}
C {devices/lab_pin.sym} 6124 3050 0 0 {name=l1254 lab=_177_}
C {devices/lab_pin.sym} 6244 2990 0 1 {name=l1255 lab=_269_}
C {devices/lab_pin.sym} 6664 2930 0 0 {name=l1256 lab=_128_}
C {devices/lab_pin.sym} 6664 2970 0 0 {name=l1257 lab=_136_}
C {devices/lab_pin.sym} 6664 3010 0 0 {name=l1258 lab=_153_}
C {devices/lab_pin.sym} 6664 3050 0 0 {name=l1259 lab=_175_}
C {devices/lab_pin.sym} 6784 2990 0 1 {name=l1260 lab=_276_}
C {devices/lab_pin.sym} 7204 2940 0 0 {name=l1261 lab=wbin_0_}
C {devices/lab_pin.sym} 7284 2940 0 1 {name=l1262 lab=_128_}
C {devices/lab_pin.sym} 7744 2940 0 0 {name=l1263 lab=rgray_w_0_}
C {devices/lab_pin.sym} 7824 2940 0 1 {name=l1264 lab=_129_}
C {devices/lab_pin.sym} 8284 2940 0 0 {name=l1265 lab=u_w2r_q_0_}
C {devices/lab_pin.sym} 8364 2940 0 1 {name=l1266 lab=_130_}
C {devices/lab_pin.sym} 8824 2940 0 0 {name=l1267 lab=net49}
C {devices/lab_pin.sym} 8904 2940 0 1 {name=l1268 lab=_131_}
C {devices/lab_pin.sym} 9364 2940 0 0 {name=l1269 lab=u_w2r_d_4_}
C {devices/lab_pin.sym} 9444 2940 0 1 {name=l1270 lab=_132_}
C {devices/lab_pin.sym} 9904 2940 0 0 {name=l1271 lab=rgray_1_}
C {devices/lab_pin.sym} 9984 2940 0 1 {name=l1272 lab=_133_}
C {devices/lab_pin.sym} 10444 2940 0 0 {name=l1273 lab=net35}
C {devices/lab_pin.sym} 10524 2940 0 1 {name=l1274 lab=_134_}
C {devices/lab_pin.sym} 10984 2940 0 0 {name=l1275 lab=net34}
C {devices/lab_pin.sym} 11064 2940 0 1 {name=l1276 lab=_135_}
C {devices/lab_pin.sym} 11524 2940 0 0 {name=l1277 lab=wbin_1_}
C {devices/lab_pin.sym} 11604 2940 0 1 {name=l1278 lab=_136_}
C {devices/lab_pin.sym} 12064 2940 0 0 {name=l1279 lab=_152_}
C {devices/lab_pin.sym} 12144 2940 0 1 {name=l1280 lab=net27}
C {devices/lab_pin.sym} 12604 2940 0 0 {name=l1281 lab=_162_}
C {devices/lab_pin.sym} 12684 2940 0 1 {name=l1282 lab=net21}
C {devices/lab_pin.sym} 13144 2930 0 0 {name=l1283 lab=wbin_n_4_}
C {devices/lab_pin.sym} 13144 2970 0 0 {name=l1284 lab=_132_}
C {devices/lab_pin.sym} 13144 3010 1 0 {name=l1285 lab=wbin_n_3_}
C {devices/lab_pin.sym} 13224 2950 0 1 {name=l1286 lab=wgray_n_3_}
C {devices/lab_pin.sym} 13684 2930 0 0 {name=l1287 lab=_210_}
C {devices/lab_pin.sym} 13684 2970 0 0 {name=l1288 lab=_211_}
C {devices/lab_pin.sym} 13684 3010 1 0 {name=l1289 lab=net36}
C {devices/lab_pin.sym} 13764 2950 0 1 {name=l1290 lab=_212_}
C {devices/lab_pin.sym} 14224 2930 0 0 {name=l1291 lab=_217_}
C {devices/lab_pin.sym} 14224 2970 0 0 {name=l1292 lab=_218_}
C {devices/lab_pin.sym} 14224 3010 1 0 {name=l1293 lab=net36}
C {devices/lab_pin.sym} 14304 2950 0 1 {name=l1294 lab=_219_}
C {devices/lab_pin.sym} 184 3230 0 0 {name=l1295 lab=_224_}
C {devices/lab_pin.sym} 184 3270 0 0 {name=l1296 lab=_225_}
C {devices/lab_pin.sym} 184 3310 1 0 {name=l1297 lab=net36}
C {devices/lab_pin.sym} 264 3250 0 1 {name=l1298 lab=_226_}
C {devices/lab_pin.sym} 724 3230 0 0 {name=l1299 lab=_231_}
C {devices/lab_pin.sym} 724 3270 0 0 {name=l1300 lab=_232_}
C {devices/lab_pin.sym} 724 3310 1 0 {name=l1301 lab=net36}
C {devices/lab_pin.sym} 804 3250 0 1 {name=l1302 lab=_233_}
C {devices/lab_pin.sym} 1264 3230 0 0 {name=l1303 lab=_238_}
C {devices/lab_pin.sym} 1264 3270 0 0 {name=l1304 lab=_239_}
C {devices/lab_pin.sym} 1264 3310 1 0 {name=l1305 lab=net36}
C {devices/lab_pin.sym} 1344 3250 0 1 {name=l1306 lab=_240_}
C {devices/lab_pin.sym} 1804 3230 0 0 {name=l1307 lab=_245_}
C {devices/lab_pin.sym} 1804 3270 0 0 {name=l1308 lab=_246_}
C {devices/lab_pin.sym} 1804 3310 1 0 {name=l1309 lab=net36}
C {devices/lab_pin.sym} 1884 3250 0 1 {name=l1310 lab=_247_}
C {devices/lab_pin.sym} 2344 3230 0 0 {name=l1311 lab=_252_}
C {devices/lab_pin.sym} 2344 3270 0 0 {name=l1312 lab=_253_}
C {devices/lab_pin.sym} 2344 3310 1 0 {name=l1313 lab=net36}
C {devices/lab_pin.sym} 2424 3250 0 1 {name=l1314 lab=_254_}
C {devices/lab_pin.sym} 2884 3230 0 0 {name=l1315 lab=_259_}
C {devices/lab_pin.sym} 2884 3270 0 0 {name=l1316 lab=_260_}
C {devices/lab_pin.sym} 2884 3310 1 0 {name=l1317 lab=net36}
C {devices/lab_pin.sym} 2964 3250 0 1 {name=l1318 lab=_261_}
C {devices/lab_pin.sym} 3424 3230 0 0 {name=l1319 lab=net84}
C {devices/lab_pin.sym} 3424 3270 0 0 {name=l1320 lab=net64}
C {devices/lab_pin.sym} 3424 3310 1 0 {name=l1321 lab=_264_}
C {devices/lab_pin.sym} 3504 3250 0 1 {name=l1322 lab=_000_}
C {devices/lab_pin.sym} 3964 3230 0 0 {name=l1323 lab=net102}
C {devices/lab_pin.sym} 3964 3270 0 0 {name=l1324 lab=net62}
C {devices/lab_pin.sym} 3964 3310 1 0 {name=l1325 lab=_264_}
C {devices/lab_pin.sym} 4044 3250 0 1 {name=l1326 lab=_001_}
C {devices/lab_pin.sym} 4504 3230 0 0 {name=l1327 lab=net87}
C {devices/lab_pin.sym} 4504 3270 0 0 {name=l1328 lab=net60}
C {devices/lab_pin.sym} 4504 3310 1 0 {name=l1329 lab=_264_}
C {devices/lab_pin.sym} 4584 3250 0 1 {name=l1330 lab=_002_}
C {devices/lab_pin.sym} 5044 3230 0 0 {name=l1331 lab=net86}
C {devices/lab_pin.sym} 5044 3270 0 0 {name=l1332 lab=net58}
C {devices/lab_pin.sym} 5044 3310 1 0 {name=l1333 lab=_264_}
C {devices/lab_pin.sym} 5124 3250 0 1 {name=l1334 lab=_003_}
C {devices/lab_pin.sym} 5584 3230 0 0 {name=l1335 lab=net120}
C {devices/lab_pin.sym} 5584 3270 0 0 {name=l1336 lab=net56}
C {devices/lab_pin.sym} 5584 3310 1 0 {name=l1337 lab=_264_}
C {devices/lab_pin.sym} 5664 3250 0 1 {name=l1338 lab=_004_}
C {devices/lab_pin.sym} 6124 3230 0 0 {name=l1339 lab=net95}
C {devices/lab_pin.sym} 6124 3270 0 0 {name=l1340 lab=net54}
C {devices/lab_pin.sym} 6124 3310 1 0 {name=l1341 lab=_264_}
C {devices/lab_pin.sym} 6204 3250 0 1 {name=l1342 lab=_005_}
C {devices/lab_pin.sym} 6664 3230 0 0 {name=l1343 lab=net116}
C {devices/lab_pin.sym} 6664 3270 0 0 {name=l1344 lab=net52}
C {devices/lab_pin.sym} 6664 3310 1 0 {name=l1345 lab=_264_}
C {devices/lab_pin.sym} 6744 3250 0 1 {name=l1346 lab=_006_}
C {devices/lab_pin.sym} 7204 3230 0 0 {name=l1347 lab=net139}
C {devices/lab_pin.sym} 7204 3270 0 0 {name=l1348 lab=net70}
C {devices/lab_pin.sym} 7204 3310 1 0 {name=l1349 lab=_264_}
C {devices/lab_pin.sym} 7284 3250 0 1 {name=l1350 lab=_007_}
C {devices/lab_pin.sym} 7744 3230 0 0 {name=l1351 lab=net64}
C {devices/lab_pin.sym} 7744 3270 0 0 {name=l1352 lab=net204}
C {devices/lab_pin.sym} 7744 3310 1 0 {name=l1353 lab=_267_}
C {devices/lab_pin.sym} 7824 3250 0 1 {name=l1354 lab=_008_}
C {devices/lab_pin.sym} 8284 3230 0 0 {name=l1355 lab=net62}
C {devices/lab_pin.sym} 8284 3270 0 0 {name=l1356 lab=net135}
C {devices/lab_pin.sym} 8284 3310 1 0 {name=l1357 lab=_267_}
C {devices/lab_pin.sym} 8364 3250 0 1 {name=l1358 lab=_009_}
C {devices/lab_pin.sym} 8824 3230 0 0 {name=l1359 lab=net60}
C {devices/lab_pin.sym} 8824 3270 0 0 {name=l1360 lab=net152}
C {devices/lab_pin.sym} 8824 3310 1 0 {name=l1361 lab=_267_}
C {devices/lab_pin.sym} 8904 3250 0 1 {name=l1362 lab=_010_}
C {devices/lab_pin.sym} 9364 3230 0 0 {name=l1363 lab=net58}
C {devices/lab_pin.sym} 9364 3270 0 0 {name=l1364 lab=net130}
C {devices/lab_pin.sym} 9364 3310 1 0 {name=l1365 lab=_267_}
C {devices/lab_pin.sym} 9444 3250 0 1 {name=l1366 lab=_011_}
C {devices/lab_pin.sym} 9904 3230 0 0 {name=l1367 lab=net56}
C {devices/lab_pin.sym} 9904 3270 0 0 {name=l1368 lab=net118}
C {devices/lab_pin.sym} 9904 3310 1 0 {name=l1369 lab=_267_}
C {devices/lab_pin.sym} 9984 3250 0 1 {name=l1370 lab=_012_}
C {devices/lab_pin.sym} 10444 3230 0 0 {name=l1371 lab=net54}
C {devices/lab_pin.sym} 10444 3270 0 0 {name=l1372 lab=net108}
C {devices/lab_pin.sym} 10444 3310 1 0 {name=l1373 lab=_267_}
C {devices/lab_pin.sym} 10524 3250 0 1 {name=l1374 lab=_013_}
C {devices/lab_pin.sym} 10984 3230 0 0 {name=l1375 lab=net52}
C {devices/lab_pin.sym} 10984 3270 0 0 {name=l1376 lab=net146}
C {devices/lab_pin.sym} 10984 3310 1 0 {name=l1377 lab=_267_}
C {devices/lab_pin.sym} 11064 3250 0 1 {name=l1378 lab=_014_}
C {devices/lab_pin.sym} 11524 3230 0 0 {name=l1379 lab=net70}
C {devices/lab_pin.sym} 11524 3270 0 0 {name=l1380 lab=net145}
C {devices/lab_pin.sym} 11524 3310 1 0 {name=l1381 lab=_267_}
C {devices/lab_pin.sym} 11604 3250 0 1 {name=l1382 lab=_015_}
C {devices/lab_pin.sym} 12064 3230 0 0 {name=l1383 lab=net64}
C {devices/lab_pin.sym} 12064 3270 0 0 {name=l1384 lab=net162}
C {devices/lab_pin.sym} 12064 3310 1 0 {name=l1385 lab=_268_}
C {devices/lab_pin.sym} 12144 3250 0 1 {name=l1386 lab=_016_}
C {devices/lab_pin.sym} 12604 3230 0 0 {name=l1387 lab=net62}
C {devices/lab_pin.sym} 12604 3270 0 0 {name=l1388 lab=net123}
C {devices/lab_pin.sym} 12604 3310 1 0 {name=l1389 lab=_268_}
C {devices/lab_pin.sym} 12684 3250 0 1 {name=l1390 lab=_017_}
C {devices/lab_pin.sym} 13144 3230 0 0 {name=l1391 lab=net61}
C {devices/lab_pin.sym} 13144 3270 0 0 {name=l1392 lab=net163}
C {devices/lab_pin.sym} 13144 3310 1 0 {name=l1393 lab=_268_}
C {devices/lab_pin.sym} 13224 3250 0 1 {name=l1394 lab=_018_}
C {devices/lab_pin.sym} 13684 3230 0 0 {name=l1395 lab=net58}
C {devices/lab_pin.sym} 13684 3270 0 0 {name=l1396 lab=net119}
C {devices/lab_pin.sym} 13684 3310 1 0 {name=l1397 lab=_268_}
C {devices/lab_pin.sym} 13764 3250 0 1 {name=l1398 lab=_019_}
C {devices/lab_pin.sym} 14224 3230 0 0 {name=l1399 lab=net56}
C {devices/lab_pin.sym} 14224 3270 0 0 {name=l1400 lab=net189}
C {devices/lab_pin.sym} 14224 3310 1 0 {name=l1401 lab=_268_}
C {devices/lab_pin.sym} 14304 3250 0 1 {name=l1402 lab=_020_}
C {devices/lab_pin.sym} 184 3530 0 0 {name=l1403 lab=net54}
C {devices/lab_pin.sym} 184 3570 0 0 {name=l1404 lab=net156}
C {devices/lab_pin.sym} 184 3610 1 0 {name=l1405 lab=_268_}
C {devices/lab_pin.sym} 264 3550 0 1 {name=l1406 lab=_021_}
C {devices/lab_pin.sym} 724 3530 0 0 {name=l1407 lab=net52}
C {devices/lab_pin.sym} 724 3570 0 0 {name=l1408 lab=net164}
C {devices/lab_pin.sym} 724 3610 1 0 {name=l1409 lab=_268_}
C {devices/lab_pin.sym} 804 3550 0 1 {name=l1410 lab=_022_}
C {devices/lab_pin.sym} 1264 3530 0 0 {name=l1411 lab=net70}
C {devices/lab_pin.sym} 1264 3570 0 0 {name=l1412 lab=net161}
C {devices/lab_pin.sym} 1264 3610 1 0 {name=l1413 lab=_268_}
C {devices/lab_pin.sym} 1344 3550 0 1 {name=l1414 lab=_023_}
C {devices/lab_pin.sym} 1804 3530 0 0 {name=l1415 lab=net128}
C {devices/lab_pin.sym} 1804 3570 0 0 {name=l1416 lab=net65}
C {devices/lab_pin.sym} 1804 3610 1 0 {name=l1417 lab=_269_}
C {devices/lab_pin.sym} 1884 3550 0 1 {name=l1418 lab=_024_}
C {devices/lab_pin.sym} 2344 3530 0 0 {name=l1419 lab=net98}
C {devices/lab_pin.sym} 2344 3570 0 0 {name=l1420 lab=net63}
C {devices/lab_pin.sym} 2344 3610 1 0 {name=l1421 lab=_269_}
C {devices/lab_pin.sym} 2424 3550 0 1 {name=l1422 lab=_025_}
C {devices/lab_pin.sym} 2884 3530 0 0 {name=l1423 lab=net91}
C {devices/lab_pin.sym} 2884 3570 0 0 {name=l1424 lab=net60}
C {devices/lab_pin.sym} 2884 3610 1 0 {name=l1425 lab=_269_}
C {devices/lab_pin.sym} 2964 3550 0 1 {name=l1426 lab=_026_}
C {devices/lab_pin.sym} 3424 3530 0 0 {name=l1427 lab=net157}
C {devices/lab_pin.sym} 3424 3570 0 0 {name=l1428 lab=net59}
C {devices/lab_pin.sym} 3424 3610 1 0 {name=l1429 lab=_269_}
C {devices/lab_pin.sym} 3504 3550 0 1 {name=l1430 lab=_027_}
C {devices/lab_pin.sym} 3964 3530 0 0 {name=l1431 lab=net96}
C {devices/lab_pin.sym} 3964 3570 0 0 {name=l1432 lab=net57}
C {devices/lab_pin.sym} 3964 3610 1 0 {name=l1433 lab=_269_}
C {devices/lab_pin.sym} 4044 3550 0 1 {name=l1434 lab=_028_}
C {devices/lab_pin.sym} 4504 3530 0 0 {name=l1435 lab=net190}
C {devices/lab_pin.sym} 4504 3570 0 0 {name=l1436 lab=net55}
C {devices/lab_pin.sym} 4504 3610 1 0 {name=l1437 lab=_269_}
C {devices/lab_pin.sym} 4584 3550 0 1 {name=l1438 lab=_029_}
C {devices/lab_pin.sym} 5044 3530 0 0 {name=l1439 lab=net101}
C {devices/lab_pin.sym} 5044 3570 0 0 {name=l1440 lab=net52}
C {devices/lab_pin.sym} 5044 3610 1 0 {name=l1441 lab=_269_}
C {devices/lab_pin.sym} 5124 3550 0 1 {name=l1442 lab=_030_}
C {devices/lab_pin.sym} 5584 3530 0 0 {name=l1443 lab=net115}
C {devices/lab_pin.sym} 5584 3570 0 0 {name=l1444 lab=net71}
C {devices/lab_pin.sym} 5584 3610 1 0 {name=l1445 lab=_269_}
C {devices/lab_pin.sym} 5664 3550 0 1 {name=l1446 lab=_031_}
C {devices/lab_pin.sym} 6124 3530 0 0 {name=l1447 lab=net65}
C {devices/lab_pin.sym} 6124 3570 0 0 {name=l1448 lab=net181}
C {devices/lab_pin.sym} 6124 3610 1 0 {name=l1449 lab=_271_}
C {devices/lab_pin.sym} 6204 3550 0 1 {name=l1450 lab=_032_}
C {devices/lab_pin.sym} 6664 3530 0 0 {name=l1451 lab=net63}
C {devices/lab_pin.sym} 6664 3570 0 0 {name=l1452 lab=net155}
C {devices/lab_pin.sym} 6664 3610 1 0 {name=l1453 lab=_271_}
C {devices/lab_pin.sym} 6744 3550 0 1 {name=l1454 lab=_033_}
C {devices/lab_pin.sym} 7204 3530 0 0 {name=l1455 lab=net60}
C {devices/lab_pin.sym} 7204 3570 0 0 {name=l1456 lab=net126}
C {devices/lab_pin.sym} 7204 3610 1 0 {name=l1457 lab=_271_}
C {devices/lab_pin.sym} 7284 3550 0 1 {name=l1458 lab=_034_}
C {devices/lab_pin.sym} 7744 3530 0 0 {name=l1459 lab=net59}
C {devices/lab_pin.sym} 7744 3570 0 0 {name=l1460 lab=net187}
C {devices/lab_pin.sym} 7744 3610 1 0 {name=l1461 lab=_271_}
C {devices/lab_pin.sym} 7824 3550 0 1 {name=l1462 lab=_035_}
C {devices/lab_pin.sym} 8284 3530 0 0 {name=l1463 lab=net57}
C {devices/lab_pin.sym} 8284 3570 0 0 {name=l1464 lab=net206}
C {devices/lab_pin.sym} 8284 3610 1 0 {name=l1465 lab=_271_}
C {devices/lab_pin.sym} 8364 3550 0 1 {name=l1466 lab=_036_}
C {devices/lab_pin.sym} 8824 3530 0 0 {name=l1467 lab=net55}
C {devices/lab_pin.sym} 8824 3570 0 0 {name=l1468 lab=net113}
C {devices/lab_pin.sym} 8824 3610 1 0 {name=l1469 lab=_271_}
C {devices/lab_pin.sym} 8904 3550 0 1 {name=l1470 lab=_037_}
C {devices/lab_pin.sym} 9364 3530 0 0 {name=l1471 lab=net52}
C {devices/lab_pin.sym} 9364 3570 0 0 {name=l1472 lab=net209}
C {devices/lab_pin.sym} 9364 3610 1 0 {name=l1473 lab=_271_}
C {devices/lab_pin.sym} 9444 3550 0 1 {name=l1474 lab=_038_}
C {devices/lab_pin.sym} 9904 3530 0 0 {name=l1475 lab=net71}
C {devices/lab_pin.sym} 9904 3570 0 0 {name=l1476 lab=net169}
C {devices/lab_pin.sym} 9904 3610 1 0 {name=l1477 lab=_271_}
C {devices/lab_pin.sym} 9984 3550 0 1 {name=l1478 lab=_039_}
C {devices/lab_pin.sym} 10444 3530 0 0 {name=l1479 lab=net65}
C {devices/lab_pin.sym} 10444 3570 0 0 {name=l1480 lab=net192}
C {devices/lab_pin.sym} 10444 3610 1 0 {name=l1481 lab=_272_}
C {devices/lab_pin.sym} 10524 3550 0 1 {name=l1482 lab=_040_}
C {devices/lab_pin.sym} 10984 3530 0 0 {name=l1483 lab=net63}
C {devices/lab_pin.sym} 10984 3570 0 0 {name=l1484 lab=net186}
C {devices/lab_pin.sym} 10984 3610 1 0 {name=l1485 lab=_272_}
C {devices/lab_pin.sym} 11064 3550 0 1 {name=l1486 lab=_041_}
C {devices/lab_pin.sym} 11524 3530 0 0 {name=l1487 lab=net60}
C {devices/lab_pin.sym} 11524 3570 0 0 {name=l1488 lab=net147}
C {devices/lab_pin.sym} 11524 3610 1 0 {name=l1489 lab=_272_}
C {devices/lab_pin.sym} 11604 3550 0 1 {name=l1490 lab=_042_}
C {devices/lab_pin.sym} 12064 3530 0 0 {name=l1491 lab=net59}
C {devices/lab_pin.sym} 12064 3570 0 0 {name=l1492 lab=net179}
C {devices/lab_pin.sym} 12064 3610 1 0 {name=l1493 lab=_272_}
C {devices/lab_pin.sym} 12144 3550 0 1 {name=l1494 lab=_043_}
C {devices/lab_pin.sym} 12604 3530 0 0 {name=l1495 lab=net57}
C {devices/lab_pin.sym} 12604 3570 0 0 {name=l1496 lab=net167}
C {devices/lab_pin.sym} 12604 3610 1 0 {name=l1497 lab=_272_}
C {devices/lab_pin.sym} 12684 3550 0 1 {name=l1498 lab=_044_}
C {devices/lab_pin.sym} 13144 3530 0 0 {name=l1499 lab=net55}
C {devices/lab_pin.sym} 13144 3570 0 0 {name=l1500 lab=net109}
C {devices/lab_pin.sym} 13144 3610 1 0 {name=l1501 lab=_272_}
C {devices/lab_pin.sym} 13224 3550 0 1 {name=l1502 lab=_045_}
C {devices/lab_pin.sym} 13684 3530 0 0 {name=l1503 lab=net52}
C {devices/lab_pin.sym} 13684 3570 0 0 {name=l1504 lab=net104}
C {devices/lab_pin.sym} 13684 3610 1 0 {name=l1505 lab=_272_}
C {devices/lab_pin.sym} 13764 3550 0 1 {name=l1506 lab=_046_}
C {devices/lab_pin.sym} 14224 3530 0 0 {name=l1507 lab=net71}
C {devices/lab_pin.sym} 14224 3570 0 0 {name=l1508 lab=net191}
C {devices/lab_pin.sym} 14224 3610 1 0 {name=l1509 lab=_272_}
C {devices/lab_pin.sym} 14304 3550 0 1 {name=l1510 lab=_047_}
C {devices/lab_pin.sym} 184 3830 0 0 {name=l1511 lab=net65}
C {devices/lab_pin.sym} 184 3870 0 0 {name=l1512 lab=net168}
C {devices/lab_pin.sym} 184 3910 1 0 {name=l1513 lab=_178_}
C {devices/lab_pin.sym} 264 3850 0 1 {name=l1514 lab=_048_}
C {devices/lab_pin.sym} 724 3830 0 0 {name=l1515 lab=net63}
C {devices/lab_pin.sym} 724 3870 0 0 {name=l1516 lab=net137}
C {devices/lab_pin.sym} 724 3910 1 0 {name=l1517 lab=_178_}
C {devices/lab_pin.sym} 804 3850 0 1 {name=l1518 lab=_049_}
C {devices/lab_pin.sym} 1264 3830 0 0 {name=l1519 lab=net60}
C {devices/lab_pin.sym} 1264 3870 0 0 {name=l1520 lab=net124}
C {devices/lab_pin.sym} 1264 3910 1 0 {name=l1521 lab=_178_}
C {devices/lab_pin.sym} 1344 3850 0 1 {name=l1522 lab=_050_}
C {devices/lab_pin.sym} 1804 3830 0 0 {name=l1523 lab=net59}
C {devices/lab_pin.sym} 1804 3870 0 0 {name=l1524 lab=net150}
C {devices/lab_pin.sym} 1804 3910 1 0 {name=l1525 lab=_178_}
C {devices/lab_pin.sym} 1884 3850 0 1 {name=l1526 lab=_051_}
C {devices/lab_pin.sym} 2344 3830 0 0 {name=l1527 lab=net57}
C {devices/lab_pin.sym} 2344 3870 0 0 {name=l1528 lab=net143}
C {devices/lab_pin.sym} 2344 3910 1 0 {name=l1529 lab=_178_}
C {devices/lab_pin.sym} 2424 3850 0 1 {name=l1530 lab=_052_}
C {devices/lab_pin.sym} 2884 3830 0 0 {name=l1531 lab=net55}
C {devices/lab_pin.sym} 2884 3870 0 0 {name=l1532 lab=net133}
C {devices/lab_pin.sym} 2884 3910 1 0 {name=l1533 lab=_178_}
C {devices/lab_pin.sym} 2964 3850 0 1 {name=l1534 lab=_053_}
C {devices/lab_pin.sym} 3424 3830 0 0 {name=l1535 lab=net52}
C {devices/lab_pin.sym} 3424 3870 0 0 {name=l1536 lab=net158}
C {devices/lab_pin.sym} 3424 3910 1 0 {name=l1537 lab=_178_}
C {devices/lab_pin.sym} 3504 3850 0 1 {name=l1538 lab=_054_}
C {devices/lab_pin.sym} 3964 3830 0 0 {name=l1539 lab=net71}
C {devices/lab_pin.sym} 3964 3870 0 0 {name=l1540 lab=net141}
C {devices/lab_pin.sym} 3964 3910 1 0 {name=l1541 lab=_178_}
C {devices/lab_pin.sym} 4044 3850 0 1 {name=l1542 lab=_055_}
C {devices/lab_pin.sym} 4504 3830 0 0 {name=l1543 lab=net64}
C {devices/lab_pin.sym} 4504 3870 0 0 {name=l1544 lab=net149}
C {devices/lab_pin.sym} 4504 3910 1 0 {name=l1545 lab=_273_}
C {devices/lab_pin.sym} 4584 3850 0 1 {name=l1546 lab=_056_}
C {devices/lab_pin.sym} 5044 3830 0 0 {name=l1547 lab=net62}
C {devices/lab_pin.sym} 5044 3870 0 0 {name=l1548 lab=net174}
C {devices/lab_pin.sym} 5044 3910 1 0 {name=l1549 lab=_273_}
C {devices/lab_pin.sym} 5124 3850 0 1 {name=l1550 lab=_057_}
C {devices/lab_pin.sym} 5584 3830 0 0 {name=l1551 lab=net61}
C {devices/lab_pin.sym} 5584 3870 0 0 {name=l1552 lab=net122}
C {devices/lab_pin.sym} 5584 3910 1 0 {name=l1553 lab=_273_}
C {devices/lab_pin.sym} 5664 3850 0 1 {name=l1554 lab=_058_}
C {devices/lab_pin.sym} 6124 3830 0 0 {name=l1555 lab=net58}
C {devices/lab_pin.sym} 6124 3870 0 0 {name=l1556 lab=net193}
C {devices/lab_pin.sym} 6124 3910 1 0 {name=l1557 lab=_273_}
C {devices/lab_pin.sym} 6204 3850 0 1 {name=l1558 lab=_059_}
C {devices/lab_pin.sym} 6664 3830 0 0 {name=l1559 lab=net56}
C {devices/lab_pin.sym} 6664 3870 0 0 {name=l1560 lab=net203}
C {devices/lab_pin.sym} 6664 3910 1 0 {name=l1561 lab=_273_}
C {devices/lab_pin.sym} 6744 3850 0 1 {name=l1562 lab=_060_}
C {devices/lab_pin.sym} 7204 3830 0 0 {name=l1563 lab=net54}
C {devices/lab_pin.sym} 7204 3870 0 0 {name=l1564 lab=net175}
C {devices/lab_pin.sym} 7204 3910 1 0 {name=l1565 lab=_273_}
C {devices/lab_pin.sym} 7284 3850 0 1 {name=l1566 lab=_061_}
C {devices/lab_pin.sym} 7744 3830 0 0 {name=l1567 lab=net52}
C {devices/lab_pin.sym} 7744 3870 0 0 {name=l1568 lab=net178}
C {devices/lab_pin.sym} 7744 3910 1 0 {name=l1569 lab=_273_}
C {devices/lab_pin.sym} 7824 3850 0 1 {name=l1570 lab=_062_}
C {devices/lab_pin.sym} 8284 3830 0 0 {name=l1571 lab=net70}
C {devices/lab_pin.sym} 8284 3870 0 0 {name=l1572 lab=net125}
C {devices/lab_pin.sym} 8284 3910 1 0 {name=l1573 lab=_273_}
C {devices/lab_pin.sym} 8364 3850 0 1 {name=l1574 lab=_063_}
C {devices/lab_pin.sym} 8824 3830 0 0 {name=l1575 lab=net64}
C {devices/lab_pin.sym} 8824 3870 0 0 {name=l1576 lab=net197}
C {devices/lab_pin.sym} 8824 3910 1 0 {name=l1577 lab=_274_}
C {devices/lab_pin.sym} 8904 3850 0 1 {name=l1578 lab=_064_}
C {devices/lab_pin.sym} 9364 3830 0 0 {name=l1579 lab=net62}
C {devices/lab_pin.sym} 9364 3870 0 0 {name=l1580 lab=net132}
C {devices/lab_pin.sym} 9364 3910 1 0 {name=l1581 lab=_274_}
C {devices/lab_pin.sym} 9444 3850 0 1 {name=l1582 lab=_065_}
C {devices/lab_pin.sym} 9904 3830 0 0 {name=l1583 lab=net61}
C {devices/lab_pin.sym} 9904 3870 0 0 {name=l1584 lab=net144}
C {devices/lab_pin.sym} 9904 3910 1 0 {name=l1585 lab=_274_}
C {devices/lab_pin.sym} 9984 3850 0 1 {name=l1586 lab=_066_}
C {devices/lab_pin.sym} 10444 3830 0 0 {name=l1587 lab=net58}
C {devices/lab_pin.sym} 10444 3870 0 0 {name=l1588 lab=net207}
C {devices/lab_pin.sym} 10444 3910 1 0 {name=l1589 lab=_274_}
C {devices/lab_pin.sym} 10524 3850 0 1 {name=l1590 lab=_067_}
C {devices/lab_pin.sym} 10984 3830 0 0 {name=l1591 lab=net56}
C {devices/lab_pin.sym} 10984 3870 0 0 {name=l1592 lab=net105}
C {devices/lab_pin.sym} 10984 3910 1 0 {name=l1593 lab=_274_}
C {devices/lab_pin.sym} 11064 3850 0 1 {name=l1594 lab=_068_}
C {devices/lab_pin.sym} 11524 3830 0 0 {name=l1595 lab=net54}
C {devices/lab_pin.sym} 11524 3870 0 0 {name=l1596 lab=net110}
C {devices/lab_pin.sym} 11524 3910 1 0 {name=l1597 lab=_274_}
C {devices/lab_pin.sym} 11604 3850 0 1 {name=l1598 lab=_069_}
C {devices/lab_pin.sym} 12064 3830 0 0 {name=l1599 lab=net53}
C {devices/lab_pin.sym} 12064 3870 0 0 {name=l1600 lab=net194}
C {devices/lab_pin.sym} 12064 3910 1 0 {name=l1601 lab=_274_}
C {devices/lab_pin.sym} 12144 3850 0 1 {name=l1602 lab=_070_}
C {devices/lab_pin.sym} 12604 3830 0 0 {name=l1603 lab=net70}
C {devices/lab_pin.sym} 12604 3870 0 0 {name=l1604 lab=net171}
C {devices/lab_pin.sym} 12604 3910 1 0 {name=l1605 lab=_274_}
C {devices/lab_pin.sym} 12684 3850 0 1 {name=l1606 lab=_071_}
C {devices/lab_pin.sym} 13144 3830 0 0 {name=l1607 lab=net64}
C {devices/lab_pin.sym} 13144 3870 0 0 {name=l1608 lab=net142}
C {devices/lab_pin.sym} 13144 3910 1 0 {name=l1609 lab=_275_}
C {devices/lab_pin.sym} 13224 3850 0 1 {name=l1610 lab=_072_}
C {devices/lab_pin.sym} 13684 3830 0 0 {name=l1611 lab=net62}
C {devices/lab_pin.sym} 13684 3870 0 0 {name=l1612 lab=net200}
C {devices/lab_pin.sym} 13684 3910 1 0 {name=l1613 lab=_275_}
C {devices/lab_pin.sym} 13764 3850 0 1 {name=l1614 lab=_073_}
C {devices/lab_pin.sym} 14224 3830 0 0 {name=l1615 lab=net61}
C {devices/lab_pin.sym} 14224 3870 0 0 {name=l1616 lab=net183}
C {devices/lab_pin.sym} 14224 3910 1 0 {name=l1617 lab=_275_}
C {devices/lab_pin.sym} 14304 3850 0 1 {name=l1618 lab=_074_}
C {devices/lab_pin.sym} 184 4130 0 0 {name=l1619 lab=net58}
C {devices/lab_pin.sym} 184 4170 0 0 {name=l1620 lab=net159}
C {devices/lab_pin.sym} 184 4210 1 0 {name=l1621 lab=_275_}
C {devices/lab_pin.sym} 264 4150 0 1 {name=l1622 lab=_075_}
C {devices/lab_pin.sym} 724 4130 0 0 {name=l1623 lab=net56}
C {devices/lab_pin.sym} 724 4170 0 0 {name=l1624 lab=net170}
C {devices/lab_pin.sym} 724 4210 1 0 {name=l1625 lab=_275_}
C {devices/lab_pin.sym} 804 4150 0 1 {name=l1626 lab=_076_}
C {devices/lab_pin.sym} 1264 4130 0 0 {name=l1627 lab=net54}
C {devices/lab_pin.sym} 1264 4170 0 0 {name=l1628 lab=net129}
C {devices/lab_pin.sym} 1264 4210 1 0 {name=l1629 lab=_275_}
C {devices/lab_pin.sym} 1344 4150 0 1 {name=l1630 lab=_077_}
C {devices/lab_pin.sym} 1804 4130 0 0 {name=l1631 lab=net53}
C {devices/lab_pin.sym} 1804 4170 0 0 {name=l1632 lab=net114}
C {devices/lab_pin.sym} 1804 4210 1 0 {name=l1633 lab=_275_}
C {devices/lab_pin.sym} 1884 4150 0 1 {name=l1634 lab=_078_}
C {devices/lab_pin.sym} 2344 4130 0 0 {name=l1635 lab=net70}
C {devices/lab_pin.sym} 2344 4170 0 0 {name=l1636 lab=net160}
C {devices/lab_pin.sym} 2344 4210 1 0 {name=l1637 lab=_275_}
C {devices/lab_pin.sym} 2424 4150 0 1 {name=l1638 lab=_079_}
C {devices/lab_pin.sym} 2884 4130 0 0 {name=l1639 lab=net90}
C {devices/lab_pin.sym} 2884 4170 0 0 {name=l1640 lab=net64}
C {devices/lab_pin.sym} 2884 4210 1 0 {name=l1641 lab=_276_}
C {devices/lab_pin.sym} 2964 4150 0 1 {name=l1642 lab=_080_}
C {devices/lab_pin.sym} 3424 4130 0 0 {name=l1643 lab=net89}
C {devices/lab_pin.sym} 3424 4170 0 0 {name=l1644 lab=net62}
C {devices/lab_pin.sym} 3424 4210 1 0 {name=l1645 lab=_276_}
C {devices/lab_pin.sym} 3504 4150 0 1 {name=l1646 lab=_081_}
C {devices/lab_pin.sym} 3964 4130 0 0 {name=l1647 lab=net82}
C {devices/lab_pin.sym} 3964 4170 0 0 {name=l1648 lab=net60}
C {devices/lab_pin.sym} 3964 4210 1 0 {name=l1649 lab=_276_}
C {devices/lab_pin.sym} 4044 4150 0 1 {name=l1650 lab=_082_}
C {devices/lab_pin.sym} 4504 4130 0 0 {name=l1651 lab=net85}
C {devices/lab_pin.sym} 4504 4170 0 0 {name=l1652 lab=net58}
C {devices/lab_pin.sym} 4504 4210 1 0 {name=l1653 lab=_276_}
C {devices/lab_pin.sym} 4584 4150 0 1 {name=l1654 lab=_083_}
C {devices/lab_pin.sym} 5044 4130 0 0 {name=l1655 lab=net83}
C {devices/lab_pin.sym} 5044 4170 0 0 {name=l1656 lab=net56}
C {devices/lab_pin.sym} 5044 4210 1 0 {name=l1657 lab=_276_}
C {devices/lab_pin.sym} 5124 4150 0 1 {name=l1658 lab=_084_}
C {devices/lab_pin.sym} 5584 4130 0 0 {name=l1659 lab=net107}
C {devices/lab_pin.sym} 5584 4170 0 0 {name=l1660 lab=net54}
C {devices/lab_pin.sym} 5584 4210 1 0 {name=l1661 lab=_276_}
C {devices/lab_pin.sym} 5664 4150 0 1 {name=l1662 lab=_085_}
C {devices/lab_pin.sym} 6124 4130 0 0 {name=l1663 lab=net92}
C {devices/lab_pin.sym} 6124 4170 0 0 {name=l1664 lab=net53}
C {devices/lab_pin.sym} 6124 4210 1 0 {name=l1665 lab=_276_}
C {devices/lab_pin.sym} 6204 4150 0 1 {name=l1666 lab=_086_}
C {devices/lab_pin.sym} 6664 4130 0 0 {name=l1667 lab=net97}
C {devices/lab_pin.sym} 6664 4170 0 0 {name=l1668 lab=net70}
C {devices/lab_pin.sym} 6664 4210 1 0 {name=l1669 lab=_276_}
C {devices/lab_pin.sym} 6744 4150 0 1 {name=l1670 lab=_087_}
C {devices/lab_pin.sym} 7204 4130 0 0 {name=l1671 lab=net64}
C {devices/lab_pin.sym} 7204 4170 0 0 {name=l1672 lab=net176}
C {devices/lab_pin.sym} 7204 4210 1 0 {name=l1673 lab=_277_}
C {devices/lab_pin.sym} 7284 4150 0 1 {name=l1674 lab=_088_}
C {devices/lab_pin.sym} 7744 4130 0 0 {name=l1675 lab=net62}
C {devices/lab_pin.sym} 7744 4170 0 0 {name=l1676 lab=net121}
C {devices/lab_pin.sym} 7744 4210 1 0 {name=l1677 lab=_277_}
C {devices/lab_pin.sym} 7824 4150 0 1 {name=l1678 lab=_089_}
C {devices/lab_pin.sym} 8284 4130 0 0 {name=l1679 lab=net60}
C {devices/lab_pin.sym} 8284 4170 0 0 {name=l1680 lab=net182}
C {devices/lab_pin.sym} 8284 4210 1 0 {name=l1681 lab=_277_}
C {devices/lab_pin.sym} 8364 4150 0 1 {name=l1682 lab=_090_}
C {devices/lab_pin.sym} 8824 4130 0 0 {name=l1683 lab=net58}
C {devices/lab_pin.sym} 8824 4170 0 0 {name=l1684 lab=net185}
C {devices/lab_pin.sym} 8824 4210 1 0 {name=l1685 lab=_277_}
C {devices/lab_pin.sym} 8904 4150 0 1 {name=l1686 lab=_091_}
C {devices/lab_pin.sym} 9364 4130 0 0 {name=l1687 lab=net56}
C {devices/lab_pin.sym} 9364 4170 0 0 {name=l1688 lab=net199}
C {devices/lab_pin.sym} 9364 4210 1 0 {name=l1689 lab=_277_}
C {devices/lab_pin.sym} 9444 4150 0 1 {name=l1690 lab=_092_}
C {devices/lab_pin.sym} 9904 4130 0 0 {name=l1691 lab=net54}
C {devices/lab_pin.sym} 9904 4170 0 0 {name=l1692 lab=net202}
C {devices/lab_pin.sym} 9904 4210 1 0 {name=l1693 lab=_277_}
C {devices/lab_pin.sym} 9984 4150 0 1 {name=l1694 lab=_093_}
C {devices/lab_pin.sym} 10444 4130 0 0 {name=l1695 lab=net52}
C {devices/lab_pin.sym} 10444 4170 0 0 {name=l1696 lab=net136}
C {devices/lab_pin.sym} 10444 4210 1 0 {name=l1697 lab=_277_}
C {devices/lab_pin.sym} 10524 4150 0 1 {name=l1698 lab=_094_}
C {devices/lab_pin.sym} 10984 4130 0 0 {name=l1699 lab=net70}
C {devices/lab_pin.sym} 10984 4170 0 0 {name=l1700 lab=net172}
C {devices/lab_pin.sym} 10984 4210 1 0 {name=l1701 lab=_277_}
C {devices/lab_pin.sym} 11064 4150 0 1 {name=l1702 lab=_095_}
C {devices/lab_pin.sym} 11524 4130 0 0 {name=l1703 lab=net64}
C {devices/lab_pin.sym} 11524 4170 0 0 {name=l1704 lab=net188}
C {devices/lab_pin.sym} 11524 4210 1 0 {name=l1705 lab=_278_}
C {devices/lab_pin.sym} 11604 4150 0 1 {name=l1706 lab=_096_}
C {devices/lab_pin.sym} 12064 4130 0 0 {name=l1707 lab=net62}
C {devices/lab_pin.sym} 12064 4170 0 0 {name=l1708 lab=net165}
C {devices/lab_pin.sym} 12064 4210 1 0 {name=l1709 lab=_278_}
C {devices/lab_pin.sym} 12144 4150 0 1 {name=l1710 lab=_097_}
C {devices/lab_pin.sym} 12604 4130 0 0 {name=l1711 lab=net60}
C {devices/lab_pin.sym} 12604 4170 0 0 {name=l1712 lab=net205}
C {devices/lab_pin.sym} 12604 4210 1 0 {name=l1713 lab=_278_}
C {devices/lab_pin.sym} 12684 4150 0 1 {name=l1714 lab=_098_}
C {devices/lab_pin.sym} 13144 4130 0 0 {name=l1715 lab=net58}
C {devices/lab_pin.sym} 13144 4170 0 0 {name=l1716 lab=net201}
C {devices/lab_pin.sym} 13144 4210 1 0 {name=l1717 lab=_278_}
C {devices/lab_pin.sym} 13224 4150 0 1 {name=l1718 lab=_099_}
C {devices/lab_pin.sym} 13684 4130 0 0 {name=l1719 lab=net56}
C {devices/lab_pin.sym} 13684 4170 0 0 {name=l1720 lab=net180}
C {devices/lab_pin.sym} 13684 4210 1 0 {name=l1721 lab=_278_}
C {devices/lab_pin.sym} 13764 4150 0 1 {name=l1722 lab=_100_}
C {devices/lab_pin.sym} 14224 4130 0 0 {name=l1723 lab=net54}
C {devices/lab_pin.sym} 14224 4170 0 0 {name=l1724 lab=net138}
C {devices/lab_pin.sym} 14224 4210 1 0 {name=l1725 lab=_278_}
C {devices/lab_pin.sym} 14304 4150 0 1 {name=l1726 lab=_101_}
C {devices/lab_pin.sym} 184 4430 0 0 {name=l1727 lab=net52}
C {devices/lab_pin.sym} 184 4470 0 0 {name=l1728 lab=net111}
C {devices/lab_pin.sym} 184 4510 1 0 {name=l1729 lab=_278_}
C {devices/lab_pin.sym} 264 4450 0 1 {name=l1730 lab=_102_}
C {devices/lab_pin.sym} 724 4430 0 0 {name=l1731 lab=net70}
C {devices/lab_pin.sym} 724 4470 0 0 {name=l1732 lab=net173}
C {devices/lab_pin.sym} 724 4510 1 0 {name=l1733 lab=_278_}
C {devices/lab_pin.sym} 804 4450 0 1 {name=l1734 lab=_103_}
C {devices/lab_pin.sym} 1264 4430 0 0 {name=l1735 lab=net64}
C {devices/lab_pin.sym} 1264 4470 0 0 {name=l1736 lab=net195}
C {devices/lab_pin.sym} 1264 4510 1 0 {name=l1737 lab=_176_}
C {devices/lab_pin.sym} 1344 4450 0 1 {name=l1738 lab=_104_}
C {devices/lab_pin.sym} 1804 4430 0 0 {name=l1739 lab=net62}
C {devices/lab_pin.sym} 1804 4470 0 0 {name=l1740 lab=net166}
C {devices/lab_pin.sym} 1804 4510 1 0 {name=l1741 lab=_176_}
C {devices/lab_pin.sym} 1884 4450 0 1 {name=l1742 lab=_105_}
C {devices/lab_pin.sym} 2344 4430 0 0 {name=l1743 lab=net60}
C {devices/lab_pin.sym} 2344 4470 0 0 {name=l1744 lab=net117}
C {devices/lab_pin.sym} 2344 4510 1 0 {name=l1745 lab=_176_}
C {devices/lab_pin.sym} 2424 4450 0 1 {name=l1746 lab=_106_}
C {devices/lab_pin.sym} 2884 4430 0 0 {name=l1747 lab=net58}
C {devices/lab_pin.sym} 2884 4470 0 0 {name=l1748 lab=net184}
C {devices/lab_pin.sym} 2884 4510 1 0 {name=l1749 lab=_176_}
C {devices/lab_pin.sym} 2964 4450 0 1 {name=l1750 lab=_107_}
C {devices/lab_pin.sym} 3424 4430 0 0 {name=l1751 lab=net56}
C {devices/lab_pin.sym} 3424 4470 0 0 {name=l1752 lab=net106}
C {devices/lab_pin.sym} 3424 4510 1 0 {name=l1753 lab=_176_}
C {devices/lab_pin.sym} 3504 4450 0 1 {name=l1754 lab=_108_}
C {devices/lab_pin.sym} 3964 4430 0 0 {name=l1755 lab=net54}
C {devices/lab_pin.sym} 3964 4470 0 0 {name=l1756 lab=net148}
C {devices/lab_pin.sym} 3964 4510 1 0 {name=l1757 lab=_176_}
C {devices/lab_pin.sym} 4044 4450 0 1 {name=l1758 lab=_109_}
C {devices/lab_pin.sym} 4504 4430 0 0 {name=l1759 lab=net53}
C {devices/lab_pin.sym} 4504 4470 0 0 {name=l1760 lab=net131}
C {devices/lab_pin.sym} 4504 4510 1 0 {name=l1761 lab=_176_}
C {devices/lab_pin.sym} 4584 4450 0 1 {name=l1762 lab=_110_}
C {devices/lab_pin.sym} 5044 4430 0 0 {name=l1763 lab=net70}
C {devices/lab_pin.sym} 5044 4470 0 0 {name=l1764 lab=net99}
C {devices/lab_pin.sym} 5044 4510 1 0 {name=l1765 lab=_176_}
C {devices/lab_pin.sym} 5124 4450 0 1 {name=l1766 lab=_111_}
C {devices/lab_pin.sym} 5584 4430 0 0 {name=l1767 lab=net134}
C {devices/lab_pin.sym} 5584 4470 0 0 {name=l1768 lab=net65}
C {devices/lab_pin.sym} 5584 4510 1 0 {name=l1769 lab=_279_}
C {devices/lab_pin.sym} 5664 4450 0 1 {name=l1770 lab=_112_}
C {devices/lab_pin.sym} 6124 4430 0 0 {name=l1771 lab=net93}
C {devices/lab_pin.sym} 6124 4470 0 0 {name=l1772 lab=net63}
C {devices/lab_pin.sym} 6124 4510 1 0 {name=l1773 lab=_279_}
C {devices/lab_pin.sym} 6204 4450 0 1 {name=l1774 lab=_113_}
C {devices/lab_pin.sym} 6664 4430 0 0 {name=l1775 lab=net103}
C {devices/lab_pin.sym} 6664 4470 0 0 {name=l1776 lab=net61}
C {devices/lab_pin.sym} 6664 4510 1 0 {name=l1777 lab=_279_}
C {devices/lab_pin.sym} 6744 4450 0 1 {name=l1778 lab=_114_}
C {devices/lab_pin.sym} 7204 4430 0 0 {name=l1779 lab=net112}
C {devices/lab_pin.sym} 7204 4470 0 0 {name=l1780 lab=net59}
C {devices/lab_pin.sym} 7204 4510 1 0 {name=l1781 lab=_279_}
C {devices/lab_pin.sym} 7284 4450 0 1 {name=l1782 lab=_115_}
C {devices/lab_pin.sym} 7744 4430 0 0 {name=l1783 lab=net100}
C {devices/lab_pin.sym} 7744 4470 0 0 {name=l1784 lab=net57}
C {devices/lab_pin.sym} 7744 4510 1 0 {name=l1785 lab=_279_}
C {devices/lab_pin.sym} 7824 4450 0 1 {name=l1786 lab=_116_}
C {devices/lab_pin.sym} 8284 4430 0 0 {name=l1787 lab=net88}
C {devices/lab_pin.sym} 8284 4470 0 0 {name=l1788 lab=net55}
C {devices/lab_pin.sym} 8284 4510 1 0 {name=l1789 lab=_279_}
C {devices/lab_pin.sym} 8364 4450 0 1 {name=l1790 lab=_117_}
C {devices/lab_pin.sym} 8824 4430 0 0 {name=l1791 lab=net140}
C {devices/lab_pin.sym} 8824 4470 0 0 {name=l1792 lab=net53}
C {devices/lab_pin.sym} 8824 4510 1 0 {name=l1793 lab=_279_}
C {devices/lab_pin.sym} 8904 4450 0 1 {name=l1794 lab=_118_}
C {devices/lab_pin.sym} 9364 4430 0 0 {name=l1795 lab=net94}
C {devices/lab_pin.sym} 9364 4470 0 0 {name=l1796 lab=net71}
C {devices/lab_pin.sym} 9364 4510 1 0 {name=l1797 lab=_279_}
C {devices/lab_pin.sym} 9444 4450 0 1 {name=l1798 lab=_119_}
C {devices/lab_pin.sym} 9904 4430 0 0 {name=l1799 lab=net65}
C {devices/lab_pin.sym} 9904 4470 0 0 {name=l1800 lab=net153}
C {devices/lab_pin.sym} 9904 4510 1 0 {name=l1801 lab=_280_}
C {devices/lab_pin.sym} 9984 4450 0 1 {name=l1802 lab=_120_}
C {devices/lab_pin.sym} 10444 4430 0 0 {name=l1803 lab=net63}
C {devices/lab_pin.sym} 10444 4470 0 0 {name=l1804 lab=net177}
C {devices/lab_pin.sym} 10444 4510 1 0 {name=l1805 lab=_280_}
C {devices/lab_pin.sym} 10524 4450 0 1 {name=l1806 lab=_121_}
C {devices/lab_pin.sym} 10984 4430 0 0 {name=l1807 lab=net61}
C {devices/lab_pin.sym} 10984 4470 0 0 {name=l1808 lab=net208}
C {devices/lab_pin.sym} 10984 4510 1 0 {name=l1809 lab=_280_}
C {devices/lab_pin.sym} 11064 4450 0 1 {name=l1810 lab=_122_}
C {devices/lab_pin.sym} 11524 4430 0 0 {name=l1811 lab=net59}
C {devices/lab_pin.sym} 11524 4470 0 0 {name=l1812 lab=net151}
C {devices/lab_pin.sym} 11524 4510 1 0 {name=l1813 lab=_280_}
C {devices/lab_pin.sym} 11604 4450 0 1 {name=l1814 lab=_123_}
C {devices/lab_pin.sym} 12064 4430 0 0 {name=l1815 lab=net57}
C {devices/lab_pin.sym} 12064 4470 0 0 {name=l1816 lab=net198}
C {devices/lab_pin.sym} 12064 4510 1 0 {name=l1817 lab=_280_}
C {devices/lab_pin.sym} 12144 4450 0 1 {name=l1818 lab=_124_}
C {devices/lab_pin.sym} 12604 4430 0 0 {name=l1819 lab=net55}
C {devices/lab_pin.sym} 12604 4470 0 0 {name=l1820 lab=net154}
C {devices/lab_pin.sym} 12604 4510 1 0 {name=l1821 lab=_280_}
C {devices/lab_pin.sym} 12684 4450 0 1 {name=l1822 lab=_125_}
C {devices/lab_pin.sym} 13144 4430 0 0 {name=l1823 lab=net53}
C {devices/lab_pin.sym} 13144 4470 0 0 {name=l1824 lab=net196}
C {devices/lab_pin.sym} 13144 4510 1 0 {name=l1825 lab=_280_}
C {devices/lab_pin.sym} 13224 4450 0 1 {name=l1826 lab=_126_}
C {devices/lab_pin.sym} 13684 4430 0 0 {name=l1827 lab=net71}
C {devices/lab_pin.sym} 13684 4470 0 0 {name=l1828 lab=net127}
C {devices/lab_pin.sym} 13684 4510 1 0 {name=l1829 lab=_280_}
C {devices/lab_pin.sym} 13764 4450 0 1 {name=l1830 lab=_127_}
C {devices/lab_pin.sym} 14224 4430 3 0 {name=l1831 lab=mem_8__0_}
C {devices/lab_pin.sym} 14224 4470 0 0 {name=l1832 lab=mem_9__0_}
C {devices/lab_pin.sym} 14224 4510 0 0 {name=l1833 lab=mem_10__0_}
C {devices/lab_pin.sym} 14224 4550 1 0 {name=l1834 lab=mem_11__0_}
C {devices/lab_pin.sym} 14224 4590 1 0 {name=l1835 lab=net51}
C {devices/lab_pin.sym} 14224 4620 1 0 {name=l1836 lab=net41}
C {devices/lab_pin.sym} 14304 4490 0 1 {name=l1837 lab=_206_}
C {devices/lab_pin.sym} 184 4730 3 0 {name=l1838 lab=mem_12__0_}
C {devices/lab_pin.sym} 184 4770 0 0 {name=l1839 lab=mem_13__0_}
C {devices/lab_pin.sym} 184 4810 0 0 {name=l1840 lab=mem_14__0_}
C {devices/lab_pin.sym} 184 4850 1 0 {name=l1841 lab=mem_15__0_}
C {devices/lab_pin.sym} 184 4890 1 0 {name=l1842 lab=net50}
C {devices/lab_pin.sym} 184 4920 1 0 {name=l1843 lab=net40}
C {devices/lab_pin.sym} 264 4790 0 1 {name=l1844 lab=_207_}
C {devices/lab_pin.sym} 724 4730 3 0 {name=l1845 lab=mem_0__0_}
C {devices/lab_pin.sym} 724 4770 0 0 {name=l1846 lab=mem_1__0_}
C {devices/lab_pin.sym} 724 4810 0 0 {name=l1847 lab=mem_2__0_}
C {devices/lab_pin.sym} 724 4850 1 0 {name=l1848 lab=mem_3__0_}
C {devices/lab_pin.sym} 724 4890 1 0 {name=l1849 lab=net44}
C {devices/lab_pin.sym} 724 4920 1 0 {name=l1850 lab=net37}
C {devices/lab_pin.sym} 804 4790 0 1 {name=l1851 lab=_210_}
C {devices/lab_pin.sym} 1264 4730 3 0 {name=l1852 lab=mem_4__0_}
C {devices/lab_pin.sym} 1264 4770 0 0 {name=l1853 lab=mem_5__0_}
C {devices/lab_pin.sym} 1264 4810 0 0 {name=l1854 lab=mem_6__0_}
C {devices/lab_pin.sym} 1264 4850 1 0 {name=l1855 lab=mem_7__0_}
C {devices/lab_pin.sym} 1264 4890 1 0 {name=l1856 lab=net44}
C {devices/lab_pin.sym} 1264 4920 1 0 {name=l1857 lab=net37}
C {devices/lab_pin.sym} 1344 4790 0 1 {name=l1858 lab=_211_}
C {devices/lab_pin.sym} 1804 4730 3 0 {name=l1859 lab=mem_8__1_}
C {devices/lab_pin.sym} 1804 4770 0 0 {name=l1860 lab=mem_9__1_}
C {devices/lab_pin.sym} 1804 4810 0 0 {name=l1861 lab=mem_10__1_}
C {devices/lab_pin.sym} 1804 4850 1 0 {name=l1862 lab=mem_11__1_}
C {devices/lab_pin.sym} 1804 4890 1 0 {name=l1863 lab=net42}
C {devices/lab_pin.sym} 1804 4920 1 0 {name=l1864 lab=net37}
C {devices/lab_pin.sym} 1884 4790 0 1 {name=l1865 lab=_213_}
C {devices/lab_pin.sym} 2344 4730 3 0 {name=l1866 lab=mem_12__1_}
C {devices/lab_pin.sym} 2344 4770 0 0 {name=l1867 lab=mem_13__1_}
C {devices/lab_pin.sym} 2344 4810 0 0 {name=l1868 lab=mem_14__1_}
C {devices/lab_pin.sym} 2344 4850 1 0 {name=l1869 lab=mem_15__1_}
C {devices/lab_pin.sym} 2344 4890 1 0 {name=l1870 lab=net50}
C {devices/lab_pin.sym} 2344 4920 1 0 {name=l1871 lab=net40}
C {devices/lab_pin.sym} 2424 4790 0 1 {name=l1872 lab=_215_}
C {devices/lab_pin.sym} 2884 4730 3 0 {name=l1873 lab=mem_0__1_}
C {devices/lab_pin.sym} 2884 4770 0 0 {name=l1874 lab=mem_1__1_}
C {devices/lab_pin.sym} 2884 4810 0 0 {name=l1875 lab=mem_2__1_}
C {devices/lab_pin.sym} 2884 4850 1 0 {name=l1876 lab=mem_3__1_}
C {devices/lab_pin.sym} 2884 4890 1 0 {name=l1877 lab=net43}
C {devices/lab_pin.sym} 2884 4920 1 0 {name=l1878 lab=net37}
C {devices/lab_pin.sym} 2964 4790 0 1 {name=l1879 lab=_217_}
C {devices/lab_pin.sym} 3424 4730 3 0 {name=l1880 lab=mem_4__1_}
C {devices/lab_pin.sym} 3424 4770 0 0 {name=l1881 lab=mem_5__1_}
C {devices/lab_pin.sym} 3424 4810 0 0 {name=l1882 lab=mem_6__1_}
C {devices/lab_pin.sym} 3424 4850 1 0 {name=l1883 lab=mem_7__1_}
C {devices/lab_pin.sym} 3424 4890 1 0 {name=l1884 lab=net43}
C {devices/lab_pin.sym} 3424 4920 1 0 {name=l1885 lab=net37}
C {devices/lab_pin.sym} 3504 4790 0 1 {name=l1886 lab=_218_}
C {devices/lab_pin.sym} 3964 4730 3 0 {name=l1887 lab=mem_8__2_}
C {devices/lab_pin.sym} 3964 4770 0 0 {name=l1888 lab=mem_9__2_}
C {devices/lab_pin.sym} 3964 4810 0 0 {name=l1889 lab=mem_10__2_}
C {devices/lab_pin.sym} 3964 4850 1 0 {name=l1890 lab=mem_11__2_}
C {devices/lab_pin.sym} 3964 4890 1 0 {name=l1891 lab=net45}
C {devices/lab_pin.sym} 3964 4920 1 0 {name=l1892 lab=net38}
C {devices/lab_pin.sym} 4044 4790 0 1 {name=l1893 lab=_220_}
C {devices/lab_pin.sym} 4504 4730 3 0 {name=l1894 lab=mem_12__2_}
C {devices/lab_pin.sym} 4504 4770 0 0 {name=l1895 lab=mem_13__2_}
C {devices/lab_pin.sym} 4504 4810 0 0 {name=l1896 lab=mem_14__2_}
C {devices/lab_pin.sym} 4504 4850 1 0 {name=l1897 lab=mem_15__2_}
C {devices/lab_pin.sym} 4504 4890 1 0 {name=l1898 lab=net42}
C {devices/lab_pin.sym} 4504 4920 1 0 {name=l1899 lab=net37}
C {devices/lab_pin.sym} 4584 4790 0 1 {name=l1900 lab=_222_}
C {devices/lab_pin.sym} 5044 4730 3 0 {name=l1901 lab=mem_0__2_}
C {devices/lab_pin.sym} 5044 4770 0 0 {name=l1902 lab=mem_1__2_}
C {devices/lab_pin.sym} 5044 4810 0 0 {name=l1903 lab=mem_2__2_}
C {devices/lab_pin.sym} 5044 4850 1 0 {name=l1904 lab=mem_3__2_}
C {devices/lab_pin.sym} 5044 4890 1 0 {name=l1905 lab=net44}
C {devices/lab_pin.sym} 5044 4920 1 0 {name=l1906 lab=net37}
C {devices/lab_pin.sym} 5124 4790 0 1 {name=l1907 lab=_224_}
C {devices/lab_pin.sym} 5584 4730 3 0 {name=l1908 lab=mem_4__2_}
C {devices/lab_pin.sym} 5584 4770 0 0 {name=l1909 lab=mem_5__2_}
C {devices/lab_pin.sym} 5584 4810 0 0 {name=l1910 lab=mem_6__2_}
C {devices/lab_pin.sym} 5584 4850 1 0 {name=l1911 lab=mem_7__2_}
C {devices/lab_pin.sym} 5584 4890 1 0 {name=l1912 lab=net44}
C {devices/lab_pin.sym} 5584 4920 1 0 {name=l1913 lab=net37}
C {devices/lab_pin.sym} 5664 4790 0 1 {name=l1914 lab=_225_}
C {devices/lab_pin.sym} 6124 4730 3 0 {name=l1915 lab=mem_12__3_}
C {devices/lab_pin.sym} 6124 4770 0 0 {name=l1916 lab=mem_13__3_}
C {devices/lab_pin.sym} 6124 4810 0 0 {name=l1917 lab=mem_14__3_}
C {devices/lab_pin.sym} 6124 4850 1 0 {name=l1918 lab=mem_15__3_}
C {devices/lab_pin.sym} 6124 4890 1 0 {name=l1919 lab=net50}
C {devices/lab_pin.sym} 6124 4920 1 0 {name=l1920 lab=net40}
C {devices/lab_pin.sym} 6204 4790 0 1 {name=l1921 lab=_227_}
C {devices/lab_pin.sym} 6664 4730 3 0 {name=l1922 lab=mem_8__3_}
C {devices/lab_pin.sym} 6664 4770 0 0 {name=l1923 lab=mem_9__3_}
C {devices/lab_pin.sym} 6664 4810 0 0 {name=l1924 lab=mem_10__3_}
C {devices/lab_pin.sym} 6664 4850 1 0 {name=l1925 lab=mem_11__3_}
C {devices/lab_pin.sym} 6664 4890 1 0 {name=l1926 lab=net51}
C {devices/lab_pin.sym} 6664 4920 1 0 {name=l1927 lab=net41}
C {devices/lab_pin.sym} 6744 4790 0 1 {name=l1928 lab=_229_}
C {devices/lab_pin.sym} 7204 4730 3 0 {name=l1929 lab=mem_0__3_}
C {devices/lab_pin.sym} 7204 4770 0 0 {name=l1930 lab=mem_1__3_}
C {devices/lab_pin.sym} 7204 4810 0 0 {name=l1931 lab=mem_2__3_}
C {devices/lab_pin.sym} 7204 4850 1 0 {name=l1932 lab=mem_3__3_}
C {devices/lab_pin.sym} 7204 4890 1 0 {name=l1933 lab=net43}
C {devices/lab_pin.sym} 7204 4920 1 0 {name=l1934 lab=net37}
C {devices/lab_pin.sym} 7284 4790 0 1 {name=l1935 lab=_231_}
C {devices/lab_pin.sym} 7744 4730 3 0 {name=l1936 lab=mem_4__3_}
C {devices/lab_pin.sym} 7744 4770 0 0 {name=l1937 lab=mem_5__3_}
C {devices/lab_pin.sym} 7744 4810 0 0 {name=l1938 lab=mem_6__3_}
C {devices/lab_pin.sym} 7744 4850 1 0 {name=l1939 lab=mem_7__3_}
C {devices/lab_pin.sym} 7744 4890 1 0 {name=l1940 lab=net43}
C {devices/lab_pin.sym} 7744 4920 1 0 {name=l1941 lab=net37}
C {devices/lab_pin.sym} 7824 4790 0 1 {name=l1942 lab=_232_}
C {devices/lab_pin.sym} 8284 4730 3 0 {name=l1943 lab=mem_12__4_}
C {devices/lab_pin.sym} 8284 4770 0 0 {name=l1944 lab=mem_13__4_}
C {devices/lab_pin.sym} 8284 4810 0 0 {name=l1945 lab=mem_14__4_}
C {devices/lab_pin.sym} 8284 4850 1 0 {name=l1946 lab=mem_15__4_}
C {devices/lab_pin.sym} 8284 4890 1 0 {name=l1947 lab=net48}
C {devices/lab_pin.sym} 8284 4920 1 0 {name=l1948 lab=net39}
C {devices/lab_pin.sym} 8364 4790 0 1 {name=l1949 lab=_234_}
C {devices/lab_pin.sym} 8824 4730 3 0 {name=l1950 lab=mem_8__4_}
C {devices/lab_pin.sym} 8824 4770 0 0 {name=l1951 lab=mem_9__4_}
C {devices/lab_pin.sym} 8824 4810 0 0 {name=l1952 lab=mem_10__4_}
C {devices/lab_pin.sym} 8824 4850 1 0 {name=l1953 lab=mem_11__4_}
C {devices/lab_pin.sym} 8824 4890 1 0 {name=l1954 lab=net45}
C {devices/lab_pin.sym} 8824 4920 1 0 {name=l1955 lab=net38}
C {devices/lab_pin.sym} 8904 4790 0 1 {name=l1956 lab=_236_}
C {devices/lab_pin.sym} 9364 4730 3 0 {name=l1957 lab=mem_0__4_}
C {devices/lab_pin.sym} 9364 4770 0 0 {name=l1958 lab=mem_1__4_}
C {devices/lab_pin.sym} 9364 4810 0 0 {name=l1959 lab=mem_2__4_}
C {devices/lab_pin.sym} 9364 4850 1 0 {name=l1960 lab=mem_3__4_}
C {devices/lab_pin.sym} 9364 4890 1 0 {name=l1961 lab=net46}
C {devices/lab_pin.sym} 9364 4920 1 0 {name=l1962 lab=net38}
C {devices/lab_pin.sym} 9444 4790 0 1 {name=l1963 lab=_238_}
C {devices/lab_pin.sym} 9904 4730 3 0 {name=l1964 lab=mem_4__4_}
C {devices/lab_pin.sym} 9904 4770 0 0 {name=l1965 lab=mem_5__4_}
C {devices/lab_pin.sym} 9904 4810 0 0 {name=l1966 lab=mem_6__4_}
C {devices/lab_pin.sym} 9904 4850 1 0 {name=l1967 lab=mem_7__4_}
C {devices/lab_pin.sym} 9904 4890 1 0 {name=l1968 lab=net46}
C {devices/lab_pin.sym} 9904 4920 1 0 {name=l1969 lab=net38}
C {devices/lab_pin.sym} 9984 4790 0 1 {name=l1970 lab=_239_}
C {devices/lab_pin.sym} 10444 4730 3 0 {name=l1971 lab=mem_12__5_}
C {devices/lab_pin.sym} 10444 4770 0 0 {name=l1972 lab=mem_13__5_}
C {devices/lab_pin.sym} 10444 4810 0 0 {name=l1973 lab=mem_14__5_}
C {devices/lab_pin.sym} 10444 4850 1 0 {name=l1974 lab=mem_15__5_}
C {devices/lab_pin.sym} 10444 4890 1 0 {name=l1975 lab=net51}
C {devices/lab_pin.sym} 10444 4920 1 0 {name=l1976 lab=net40}
C {devices/lab_pin.sym} 10524 4790 0 1 {name=l1977 lab=_241_}
C {devices/lab_pin.sym} 10984 4730 3 0 {name=l1978 lab=mem_8__5_}
C {devices/lab_pin.sym} 10984 4770 0 0 {name=l1979 lab=mem_9__5_}
C {devices/lab_pin.sym} 10984 4810 0 0 {name=l1980 lab=mem_10__5_}
C {devices/lab_pin.sym} 10984 4850 1 0 {name=l1981 lab=mem_11__5_}
C {devices/lab_pin.sym} 10984 4890 1 0 {name=l1982 lab=rbin_0_}
C {devices/lab_pin.sym} 10984 4920 1 0 {name=l1983 lab=net41}
C {devices/lab_pin.sym} 11064 4790 0 1 {name=l1984 lab=_243_}
C {devices/lab_pin.sym} 11524 4730 3 0 {name=l1985 lab=mem_0__5_}
C {devices/lab_pin.sym} 11524 4770 0 0 {name=l1986 lab=mem_1__5_}
C {devices/lab_pin.sym} 11524 4810 0 0 {name=l1987 lab=mem_2__5_}
C {devices/lab_pin.sym} 11524 4850 1 0 {name=l1988 lab=mem_3__5_}
C {devices/lab_pin.sym} 11524 4890 1 0 {name=l1989 lab=net46}
C {devices/lab_pin.sym} 11524 4920 1 0 {name=l1990 lab=net38}
C {devices/lab_pin.sym} 11604 4790 0 1 {name=l1991 lab=_245_}
C {devices/lab_pin.sym} 12064 4730 3 0 {name=l1992 lab=mem_4__5_}
C {devices/lab_pin.sym} 12064 4770 0 0 {name=l1993 lab=mem_5__5_}
C {devices/lab_pin.sym} 12064 4810 0 0 {name=l1994 lab=mem_6__5_}
C {devices/lab_pin.sym} 12064 4850 1 0 {name=l1995 lab=mem_7__5_}
C {devices/lab_pin.sym} 12064 4890 1 0 {name=l1996 lab=net46}
C {devices/lab_pin.sym} 12064 4920 1 0 {name=l1997 lab=net38}
C {devices/lab_pin.sym} 12144 4790 0 1 {name=l1998 lab=_246_}
C {devices/lab_pin.sym} 12604 4730 3 0 {name=l1999 lab=mem_12__6_}
C {devices/lab_pin.sym} 12604 4770 0 0 {name=l2000 lab=mem_13__6_}
C {devices/lab_pin.sym} 12604 4810 0 0 {name=l2001 lab=mem_14__6_}
C {devices/lab_pin.sym} 12604 4850 1 0 {name=l2002 lab=mem_15__6_}
C {devices/lab_pin.sym} 12604 4890 1 0 {name=l2003 lab=net48}
C {devices/lab_pin.sym} 12604 4920 1 0 {name=l2004 lab=net39}
C {devices/lab_pin.sym} 12684 4790 0 1 {name=l2005 lab=_248_}
C {devices/lab_pin.sym} 13144 4730 3 0 {name=l2006 lab=mem_8__6_}
C {devices/lab_pin.sym} 13144 4770 0 0 {name=l2007 lab=mem_9__6_}
C {devices/lab_pin.sym} 13144 4810 0 0 {name=l2008 lab=mem_10__6_}
C {devices/lab_pin.sym} 13144 4850 1 0 {name=l2009 lab=mem_11__6_}
C {devices/lab_pin.sym} 13144 4890 1 0 {name=l2010 lab=net45}
C {devices/lab_pin.sym} 13144 4920 1 0 {name=l2011 lab=net38}
C {devices/lab_pin.sym} 13224 4790 0 1 {name=l2012 lab=_250_}
C {devices/lab_pin.sym} 13684 4730 3 0 {name=l2013 lab=mem_0__6_}
C {devices/lab_pin.sym} 13684 4770 0 0 {name=l2014 lab=mem_1__6_}
C {devices/lab_pin.sym} 13684 4810 0 0 {name=l2015 lab=mem_2__6_}
C {devices/lab_pin.sym} 13684 4850 1 0 {name=l2016 lab=mem_3__6_}
C {devices/lab_pin.sym} 13684 4890 1 0 {name=l2017 lab=net47}
C {devices/lab_pin.sym} 13684 4920 1 0 {name=l2018 lab=net38}
C {devices/lab_pin.sym} 13764 4790 0 1 {name=l2019 lab=_252_}
C {devices/lab_pin.sym} 14224 4730 3 0 {name=l2020 lab=mem_4__6_}
C {devices/lab_pin.sym} 14224 4770 0 0 {name=l2021 lab=mem_5__6_}
C {devices/lab_pin.sym} 14224 4810 0 0 {name=l2022 lab=mem_6__6_}
C {devices/lab_pin.sym} 14224 4850 1 0 {name=l2023 lab=mem_7__6_}
C {devices/lab_pin.sym} 14224 4890 1 0 {name=l2024 lab=net47}
C {devices/lab_pin.sym} 14224 4920 1 0 {name=l2025 lab=net38}
C {devices/lab_pin.sym} 14304 4790 0 1 {name=l2026 lab=_253_}
C {devices/lab_pin.sym} 184 5030 3 0 {name=l2027 lab=mem_12__7_}
C {devices/lab_pin.sym} 184 5070 0 0 {name=l2028 lab=mem_13__7_}
C {devices/lab_pin.sym} 184 5110 0 0 {name=l2029 lab=mem_14__7_}
C {devices/lab_pin.sym} 184 5150 1 0 {name=l2030 lab=mem_15__7_}
C {devices/lab_pin.sym} 184 5190 1 0 {name=l2031 lab=net50}
C {devices/lab_pin.sym} 184 5220 1 0 {name=l2032 lab=net40}
C {devices/lab_pin.sym} 264 5090 0 1 {name=l2033 lab=_255_}
C {devices/lab_pin.sym} 724 5030 3 0 {name=l2034 lab=mem_8__7_}
C {devices/lab_pin.sym} 724 5070 0 0 {name=l2035 lab=mem_9__7_}
C {devices/lab_pin.sym} 724 5110 0 0 {name=l2036 lab=mem_10__7_}
C {devices/lab_pin.sym} 724 5150 1 0 {name=l2037 lab=mem_11__7_}
C {devices/lab_pin.sym} 724 5190 1 0 {name=l2038 lab=rbin_0_}
C {devices/lab_pin.sym} 724 5220 1 0 {name=l2039 lab=net41}
C {devices/lab_pin.sym} 804 5090 0 1 {name=l2040 lab=_257_}
C {devices/lab_pin.sym} 1264 5030 3 0 {name=l2041 lab=mem_0__7_}
C {devices/lab_pin.sym} 1264 5070 0 0 {name=l2042 lab=mem_1__7_}
C {devices/lab_pin.sym} 1264 5110 0 0 {name=l2043 lab=mem_2__7_}
C {devices/lab_pin.sym} 1264 5150 1 0 {name=l2044 lab=mem_3__7_}
C {devices/lab_pin.sym} 1264 5190 1 0 {name=l2045 lab=net48}
C {devices/lab_pin.sym} 1264 5220 1 0 {name=l2046 lab=net39}
C {devices/lab_pin.sym} 1344 5090 0 1 {name=l2047 lab=_259_}
C {devices/lab_pin.sym} 1804 5030 3 0 {name=l2048 lab=mem_4__7_}
C {devices/lab_pin.sym} 1804 5070 0 0 {name=l2049 lab=mem_5__7_}
C {devices/lab_pin.sym} 1804 5110 0 0 {name=l2050 lab=mem_6__7_}
C {devices/lab_pin.sym} 1804 5150 1 0 {name=l2051 lab=mem_7__7_}
C {devices/lab_pin.sym} 1804 5190 1 0 {name=l2052 lab=net47}
C {devices/lab_pin.sym} 1804 5220 1 0 {name=l2053 lab=net38}
C {devices/lab_pin.sym} 1884 5090 0 1 {name=l2054 lab=_260_}
C {devices/lab_pin.sym} 2344 5030 0 0 {name=l2055 lab=wbin_0_}
C {devices/lab_pin.sym} 2344 5070 0 0 {name=l2056 lab=_153_}
C {devices/lab_pin.sym} 2464 5050 0 1 {name=l2057 lab=_155_}
C {devices/lab_pin.sym} 2884 5030 0 0 {name=l2058 lab=net33}
C {devices/lab_pin.sym} 2884 5070 0 0 {name=l2059 lab=_175_}
C {devices/lab_pin.sym} 3004 5050 0 1 {name=l2060 lab=_176_}
C {devices/lab_pin.sym} 3424 5030 0 0 {name=l2061 lab=_171_}
C {devices/lab_pin.sym} 3424 5070 0 0 {name=l2062 lab=_177_}
C {devices/lab_pin.sym} 3544 5050 0 1 {name=l2063 lab=_178_}
C {devices/lab_pin.sym} 3964 5030 0 0 {name=l2064 lab=net35}
C {devices/lab_pin.sym} 3964 5070 0 0 {name=l2065 lab=_142_}
C {devices/lab_pin.sym} 4084 5050 0 1 {name=l2066 lab=_183_}
C {devices/lab_pin.sym} 4504 5030 0 0 {name=l2067 lab=_182_}
C {devices/lab_pin.sym} 4504 5070 0 0 {name=l2068 lab=_183_}
C {devices/lab_pin.sym} 4624 5050 0 1 {name=l2069 lab=_184_}
C {devices/lab_pin.sym} 5044 5030 0 0 {name=l2070 lab=_182_}
C {devices/lab_pin.sym} 5044 5070 0 0 {name=l2071 lab=_186_}
C {devices/lab_pin.sym} 5164 5050 0 1 {name=l2072 lab=_190_}
C {devices/lab_pin.sym} 5584 5030 0 0 {name=l2073 lab=wbin_2_}
C {devices/lab_pin.sym} 5584 5070 0 0 {name=l2074 lab=_138_}
C {devices/lab_pin.sym} 5704 5050 0 1 {name=l2075 lab=_197_}
C {devices/lab_pin.sym} 6124 5030 0 0 {name=l2076 lab=_196_}
C {devices/lab_pin.sym} 6124 5070 0 0 {name=l2077 lab=_197_}
C {devices/lab_pin.sym} 6244 5050 0 1 {name=l2078 lab=_198_}
C {devices/lab_pin.sym} 6664 5030 0 0 {name=l2079 lab=wbin_3_}
C {devices/lab_pin.sym} 6664 5070 0 0 {name=l2080 lab=_137_}
C {devices/lab_pin.sym} 6784 5050 0 1 {name=l2081 lab=_202_}
C {devices/lab_pin.sym} 7204 5030 0 0 {name=l2082 lab=_197_}
C {devices/lab_pin.sym} 7204 5070 0 0 {name=l2083 lab=_200_}
C {devices/lab_pin.sym} 7324 5050 0 1 {name=l2084 lab=_204_}
C {devices/lab_pin.sym} 7744 5030 0 0 {name=l2085 lab=_265_}
C {devices/lab_pin.sym} 7744 5070 0 0 {name=l2086 lab=_266_}
C {devices/lab_pin.sym} 7864 5050 0 1 {name=l2087 lab=_267_}
C {devices/lab_pin.sym} 8284 5030 0 0 {name=l2088 lab=net33}
C {devices/lab_pin.sym} 8284 5070 0 0 {name=l2089 lab=_266_}
C {devices/lab_pin.sym} 8404 5050 0 1 {name=l2090 lab=_268_}
C {devices/lab_pin.sym} 8824 5030 0 0 {name=l2091 lab=_177_}
C {devices/lab_pin.sym} 8824 5070 0 0 {name=l2092 lab=_270_}
C {devices/lab_pin.sym} 8944 5050 0 1 {name=l2093 lab=_271_}
C {devices/lab_pin.sym} 9364 5030 0 0 {name=l2094 lab=_177_}
C {devices/lab_pin.sym} 9364 5070 0 0 {name=l2095 lab=_265_}
C {devices/lab_pin.sym} 9484 5050 0 1 {name=l2096 lab=_272_}
C {devices/lab_pin.sym} 9904 5030 0 0 {name=l2097 lab=_263_}
C {devices/lab_pin.sym} 9904 5070 0 0 {name=l2098 lab=_270_}
C {devices/lab_pin.sym} 10024 5050 0 1 {name=l2099 lab=_273_}
C {devices/lab_pin.sym} 10444 5030 0 0 {name=l2100 lab=_263_}
C {devices/lab_pin.sym} 10444 5070 0 0 {name=l2101 lab=_265_}
C {devices/lab_pin.sym} 10564 5050 0 1 {name=l2102 lab=_274_}
C {devices/lab_pin.sym} 10984 5030 0 0 {name=l2103 lab=net33}
C {devices/lab_pin.sym} 10984 5070 0 0 {name=l2104 lab=_263_}
C {devices/lab_pin.sym} 11104 5050 0 1 {name=l2105 lab=_275_}
C {devices/lab_pin.sym} 11524 5030 0 0 {name=l2106 lab=_175_}
C {devices/lab_pin.sym} 11524 5070 0 0 {name=l2107 lab=_270_}
C {devices/lab_pin.sym} 11644 5050 0 1 {name=l2108 lab=_277_}
C {devices/lab_pin.sym} 12064 5030 0 0 {name=l2109 lab=_175_}
C {devices/lab_pin.sym} 12064 5070 0 0 {name=l2110 lab=_265_}
C {devices/lab_pin.sym} 12184 5050 0 1 {name=l2111 lab=_278_}
C {devices/lab_pin.sym} 12604 5030 0 0 {name=l2112 lab=_266_}
C {devices/lab_pin.sym} 12604 5070 0 0 {name=l2113 lab=_270_}
C {devices/lab_pin.sym} 12724 5050 0 1 {name=l2114 lab=_280_}
C {devices/lab_pin.sym} 13144 5030 0 0 {name=l2115 lab=net40}
C {devices/lab_pin.sym} 13144 5070 0 0 {name=l2116 lab=_143_}
C {devices/lab_pin.sym} 13264 5050 0 1 {name=l2117 lab=_179_}
C {devices/lab_pin.sym} 13684 5030 0 0 {name=l2118 lab=_201_}
C {devices/lab_pin.sym} 13684 5070 0 0 {name=l2119 lab=_202_}
C {devices/lab_pin.sym} 13804 5050 0 1 {name=l2120 lab=_203_}
C {devices/lab_pin.sym} 14224 5030 0 0 {name=l2121 lab=_158_}
C {devices/lab_pin.sym} 14224 5070 0 0 {name=l2122 lab=_159_}
C {devices/lab_pin.sym} 14224 5110 0 0 {name=l2123 lab=_161_}
C {devices/lab_pin.sym} 14344 5070 0 1 {name=l2124 lab=_162_}
C {devices/lab_pin.sym} 184 5330 0 0 {name=l2125 lab=_131_}
C {devices/lab_pin.sym} 184 5370 0 0 {name=l2126 lab=_144_}
C {devices/lab_pin.sym} 304 5350 0 1 {name=l2127 lab=_145_}
C {devices/lab_pin.sym} 724 5330 0 0 {name=l2128 lab=net214}
C {devices/lab_pin.sym} 724 5370 0 0 {name=l2129 lab=_153_}
C {devices/lab_pin.sym} 844 5350 0 1 {name=l2130 lab=_156_}
C {devices/lab_pin.sym} 1264 5330 0 0 {name=l2131 lab=_154_}
C {devices/lab_pin.sym} 1264 5370 0 0 {name=l2132 lab=_156_}
C {devices/lab_pin.sym} 1384 5350 0 1 {name=l2133 lab=wbin_n_0_}
C {devices/lab_pin.sym} 1804 5330 0 0 {name=l2134 lab=net40}
C {devices/lab_pin.sym} 1804 5370 0 0 {name=l2135 lab=_163_}
C {devices/lab_pin.sym} 1924 5350 0 1 {name=l2136 lab=_165_}
C {devices/lab_pin.sym} 2344 5330 0 0 {name=l2137 lab=_164_}
C {devices/lab_pin.sym} 2344 5370 0 0 {name=l2138 lab=_165_}
C {devices/lab_pin.sym} 2464 5350 0 1 {name=l2139 lab=rbin_n_1_}
C {devices/lab_pin.sym} 2884 5330 0 0 {name=l2140 lab=_163_}
C {devices/lab_pin.sym} 2884 5370 0 0 {name=l2141 lab=_166_}
C {devices/lab_pin.sym} 3004 5350 0 1 {name=l2142 lab=rbin_n_0_}
C {devices/lab_pin.sym} 3424 5330 0 0 {name=l2143 lab=net35}
C {devices/lab_pin.sym} 3424 5370 0 0 {name=l2144 lab=_164_}
C {devices/lab_pin.sym} 3544 5350 0 1 {name=l2145 lab=_168_}
C {devices/lab_pin.sym} 3964 5330 0 0 {name=l2146 lab=_167_}
C {devices/lab_pin.sym} 3964 5370 0 0 {name=l2147 lab=_168_}
C {devices/lab_pin.sym} 4084 5350 0 1 {name=l2148 lab=rbin_n_2_}
C {devices/lab_pin.sym} 4504 5330 0 0 {name=l2149 lab=net34}
C {devices/lab_pin.sym} 4504 5370 0 0 {name=l2150 lab=_167_}
C {devices/lab_pin.sym} 4624 5350 0 1 {name=l2151 lab=_170_}
C {devices/lab_pin.sym} 5044 5330 0 0 {name=l2152 lab=_169_}
C {devices/lab_pin.sym} 5044 5370 0 0 {name=l2153 lab=_170_}
C {devices/lab_pin.sym} 5164 5350 0 1 {name=l2154 lab=rbin_n_3_}
C {devices/lab_pin.sym} 5584 5330 0 0 {name=l2155 lab=_136_}
C {devices/lab_pin.sym} 5584 5370 0 0 {name=l2156 lab=_155_}
C {devices/lab_pin.sym} 5704 5350 0 1 {name=l2157 lab=_171_}
C {devices/lab_pin.sym} 6124 5330 0 0 {name=l2158 lab=_171_}
C {devices/lab_pin.sym} 6124 5370 0 0 {name=l2159 lab=_172_}
C {devices/lab_pin.sym} 6244 5350 0 1 {name=l2160 lab=wbin_n_1_}
C {devices/lab_pin.sym} 6664 5330 0 0 {name=l2161 lab=wbin_2_}
C {devices/lab_pin.sym} 6664 5370 0 0 {name=l2162 lab=net33}
C {devices/lab_pin.sym} 6784 5350 0 1 {name=l2163 lab=_174_}
C {devices/lab_pin.sym} 7204 5330 0 0 {name=l2164 lab=_173_}
C {devices/lab_pin.sym} 7204 5370 0 0 {name=l2165 lab=_174_}
C {devices/lab_pin.sym} 7324 5350 0 1 {name=l2166 lab=wbin_n_2_}
C {devices/lab_pin.sym} 7744 5330 0 0 {name=l2167 lab=wbin_3_}
C {devices/lab_pin.sym} 7744 5370 0 0 {name=l2168 lab=_137_}
C {devices/lab_pin.sym} 7864 5350 0 1 {name=l2169 lab=_201_}
C {devices/lab_pin.sym} 8284 5330 0 0 {name=l2170 lab=wbin_2_}
C {devices/lab_pin.sym} 8284 5370 0 0 {name=l2171 lab=wbin_3_}
C {devices/lab_pin.sym} 8404 5350 0 1 {name=l2172 lab=_263_}
C {devices/lab_pin.sym} 8824 5330 0 0 {name=l2173 lab=wbin_1_}
C {devices/lab_pin.sym} 8824 5370 0 0 {name=l2174 lab=_155_}
C {devices/lab_pin.sym} 8944 5350 0 1 {name=l2175 lab=_270_}
C {devices/lab_pin.sym} 9364 5330 0 0 {name=l2176 lab=net35}
C {devices/lab_pin.sym} 9364 5370 0 0 {name=l2177 lab=_206_}
C {devices/lab_pin.sym} 9364 5410 0 0 {name=l2178 lab=net34}
C {devices/lab_pin.sym} 9524 5370 0 1 {name=l2179 lab=_209_}
C {devices/lab_pin.sym} 9904 5330 0 0 {name=l2180 lab=_134_}
C {devices/lab_pin.sym} 9904 5370 0 0 {name=l2181 lab=_215_}
C {devices/lab_pin.sym} 9904 5410 0 0 {name=l2182 lab=net34}
C {devices/lab_pin.sym} 10064 5370 0 1 {name=l2183 lab=_216_}
C {devices/lab_pin.sym} 10444 5330 0 0 {name=l2184 lab=_134_}
C {devices/lab_pin.sym} 10444 5370 0 0 {name=l2185 lab=_222_}
C {devices/lab_pin.sym} 10444 5410 0 0 {name=l2186 lab=net34}
C {devices/lab_pin.sym} 10604 5370 0 1 {name=l2187 lab=_223_}
C {devices/lab_pin.sym} 10984 5330 0 0 {name=l2188 lab=net35}
C {devices/lab_pin.sym} 10984 5370 0 0 {name=l2189 lab=_229_}
C {devices/lab_pin.sym} 10984 5410 0 0 {name=l2190 lab=net34}
C {devices/lab_pin.sym} 11144 5370 0 1 {name=l2191 lab=_230_}
C {devices/lab_pin.sym} 11524 5330 0 0 {name=l2192 lab=net35}
C {devices/lab_pin.sym} 11524 5370 0 0 {name=l2193 lab=_236_}
C {devices/lab_pin.sym} 11524 5410 0 0 {name=l2194 lab=net34}
C {devices/lab_pin.sym} 11684 5370 0 1 {name=l2195 lab=_237_}
C {devices/lab_pin.sym} 12064 5330 0 0 {name=l2196 lab=rbin_2_}
C {devices/lab_pin.sym} 12064 5370 0 0 {name=l2197 lab=_243_}
C {devices/lab_pin.sym} 12064 5410 0 0 {name=l2198 lab=rbin_3_}
C {devices/lab_pin.sym} 12224 5370 0 1 {name=l2199 lab=_244_}
C {devices/lab_pin.sym} 12604 5330 0 0 {name=l2200 lab=rbin_2_}
C {devices/lab_pin.sym} 12604 5370 0 0 {name=l2201 lab=_250_}
C {devices/lab_pin.sym} 12604 5410 0 0 {name=l2202 lab=rbin_3_}
C {devices/lab_pin.sym} 12764 5370 0 1 {name=l2203 lab=_251_}
C {devices/lab_pin.sym} 13144 5330 0 0 {name=l2204 lab=rbin_2_}
C {devices/lab_pin.sym} 13144 5370 0 0 {name=l2205 lab=_257_}
C {devices/lab_pin.sym} 13144 5410 0 0 {name=l2206 lab=rbin_3_}
C {devices/lab_pin.sym} 13304 5370 0 1 {name=l2207 lab=_258_}
C {devices/lab_pin.sym} 13684 5330 0 0 {name=l2208 lab=_131_}
C {devices/lab_pin.sym} 13684 5370 0 0 {name=l2209 lab=_144_}
C {devices/lab_pin.sym} 13684 5410 0 0 {name=l2210 lab=_180_}
C {devices/lab_pin.sym} 13844 5370 0 1 {name=l2211 lab=_181_}
C {devices/lab_pin.sym} 14224 5330 0 0 {name=l2212 lab=_129_}
C {devices/lab_pin.sym} 14224 5370 0 0 {name=l2213 lab=u_w2r_d_0_}
C {devices/lab_pin.sym} 14224 5410 0 0 {name=l2214 lab=u_w2r_d_3_}
C {devices/lab_pin.sym} 14224 5450 0 0 {name=l2215 lab=rgray_w_3_}
C {devices/lab_pin.sym} 14384 5390 0 1 {name=l2216 lab=_151_}
C {devices/lab_pin.sym} 184 5630 0 0 {name=l2217 lab=_147_}
C {devices/lab_pin.sym} 184 5670 0 0 {name=l2218 lab=_148_}
C {devices/lab_pin.sym} 184 5710 0 0 {name=l2219 lab=_150_}
C {devices/lab_pin.sym} 184 5750 0 0 {name=l2220 lab=_151_}
C {devices/lab_pin.sym} 184 5790 0 0 {name=l2221 lab=net11}
C {devices/lab_pin.sym} 344 5710 0 1 {name=l2222 lab=_153_}
C {devices/lab_pin.sym} 724 5630 0 0 {name=l2223 lab=_130_}
C {devices/lab_pin.sym} 724 5670 0 0 {name=l2224 lab=rgray_0_}
C {devices/lab_pin.sym} 724 5710 0 0 {name=l2225 lab=_133_}
C {devices/lab_pin.sym} 724 5750 0 0 {name=l2226 lab=u_w2r_q_1_}
C {devices/lab_pin.sym} 724 5790 0 0 {name=l2227 lab=_160_}
C {devices/lab_pin.sym} 884 5710 0 1 {name=l2228 lab=_161_}
C {devices/lab_pin.sym} 1264 5630 0 0 {name=l2229 lab=_145_}
C {devices/lab_pin.sym} 1264 5670 0 0 {name=l2230 lab=_146_}
C {devices/lab_pin.sym} 1384 5650 0 1 {name=l2231 lab=net22}
C {devices/lab_pin.sym} 1804 5630 0 0 {name=l2232 lab=net35}
C {devices/lab_pin.sym} 1804 5670 0 0 {name=l2233 lab=_142_}
C {devices/lab_pin.sym} 1924 5650 0 1 {name=l2234 lab=_182_}
C {devices/lab_pin.sym} 2344 5630 0 0 {name=l2235 lab=rbin_3_}
C {devices/lab_pin.sym} 2344 5670 0 0 {name=l2236 lab=_141_}
C {devices/lab_pin.sym} 2464 5650 0 1 {name=l2237 lab=_188_}
C {devices/lab_pin.sym} 2884 5630 0 0 {name=l2238 lab=_136_}
C {devices/lab_pin.sym} 2884 5670 0 0 {name=l2239 lab=_139_}
C {devices/lab_pin.sym} 3004 5650 0 1 {name=l2240 lab=_192_}
C {devices/lab_pin.sym} 3424 5630 0 0 {name=l2241 lab=wbin_2_}
C {devices/lab_pin.sym} 3424 5670 0 0 {name=l2242 lab=_138_}
C {devices/lab_pin.sym} 3544 5650 0 1 {name=l2243 lab=_196_}
C {devices/lab_pin.sym} 3964 5630 0 0 {name=l2244 lab=_134_}
C {devices/lab_pin.sym} 3964 5670 0 0 {name=l2245 lab=_207_}
C {devices/lab_pin.sym} 4084 5650 0 1 {name=l2246 lab=_208_}
C {devices/lab_pin.sym} 4504 5630 0 0 {name=l2247 lab=net35}
C {devices/lab_pin.sym} 4504 5670 0 0 {name=l2248 lab=_213_}
C {devices/lab_pin.sym} 4624 5650 0 1 {name=l2249 lab=_214_}
C {devices/lab_pin.sym} 5044 5630 0 0 {name=l2250 lab=net36}
C {devices/lab_pin.sym} 5044 5670 0 0 {name=l2251 lab=_220_}
C {devices/lab_pin.sym} 5164 5650 0 1 {name=l2252 lab=_221_}
C {devices/lab_pin.sym} 5584 5630 0 0 {name=l2253 lab=_134_}
C {devices/lab_pin.sym} 5584 5670 0 0 {name=l2254 lab=_227_}
C {devices/lab_pin.sym} 5704 5650 0 1 {name=l2255 lab=_228_}
C {devices/lab_pin.sym} 6124 5630 0 0 {name=l2256 lab=_134_}
C {devices/lab_pin.sym} 6124 5670 0 0 {name=l2257 lab=_234_}
C {devices/lab_pin.sym} 6244 5650 0 1 {name=l2258 lab=_235_}
C {devices/lab_pin.sym} 6664 5630 0 0 {name=l2259 lab=_134_}
C {devices/lab_pin.sym} 6664 5670 0 0 {name=l2260 lab=_241_}
C {devices/lab_pin.sym} 6784 5650 0 1 {name=l2261 lab=_242_}
C {devices/lab_pin.sym} 7204 5630 0 0 {name=l2262 lab=_134_}
C {devices/lab_pin.sym} 7204 5670 0 0 {name=l2263 lab=_248_}
C {devices/lab_pin.sym} 7324 5650 0 1 {name=l2264 lab=_249_}
C {devices/lab_pin.sym} 7744 5630 0 0 {name=l2265 lab=_134_}
C {devices/lab_pin.sym} 7744 5670 0 0 {name=l2266 lab=_255_}
C {devices/lab_pin.sym} 7864 5650 0 1 {name=l2267 lab=_256_}
C {devices/lab_pin.sym} 8284 5630 0 0 {name=l2268 lab=wbin_0_}
C {devices/lab_pin.sym} 8284 5670 0 0 {name=l2269 lab=wbin_1_}
C {devices/lab_pin.sym} 8284 5710 0 0 {name=l2270 lab=_153_}
C {devices/lab_pin.sym} 8404 5670 0 1 {name=l2271 lab=_262_}
C {devices/lab_pin.sym} 8824 5630 0 0 {name=l2272 lab=_147_}
C {devices/lab_pin.sym} 8824 5670 0 0 {name=l2273 lab=_148_}
C {devices/lab_pin.sym} 8824 5710 0 0 {name=l2274 lab=_150_}
C {devices/lab_pin.sym} 8824 5750 0 0 {name=l2275 lab=_151_}
C {devices/lab_pin.sym} 8944 5690 0 1 {name=l2276 lab=_152_}
C {devices/lab_pin.sym} 9364 5630 0 0 {name=l2277 lab=rgray_w_3_}
C {devices/lab_pin.sym} 9364 5670 0 0 {name=l2278 lab=rbin_w_4_}
C {devices/lab_pin.sym} 9484 5650 0 1 {name=l2279 lab=_137_}
C {devices/lab_pin.sym} 9904 5630 0 0 {name=l2280 lab=rgray_w_1_}
C {devices/lab_pin.sym} 9904 5670 0 0 {name=l2281 lab=_138_}
C {devices/lab_pin.sym} 10024 5650 0 1 {name=l2282 lab=_139_}
C {devices/lab_pin.sym} 10444 5630 0 0 {name=l2283 lab=_129_}
C {devices/lab_pin.sym} 10444 5670 0 0 {name=l2284 lab=_139_}
C {devices/lab_pin.sym} 10564 5650 0 1 {name=l2285 lab=_140_}
C {devices/lab_pin.sym} 10984 5630 0 0 {name=l2286 lab=_128_}
C {devices/lab_pin.sym} 10984 5670 0 0 {name=l2287 lab=_140_}
C {devices/lab_pin.sym} 11104 5650 0 1 {name=l2288 lab=net28}
C {devices/lab_pin.sym} 11524 5630 0 0 {name=l2289 lab=u_w2r_q_4_}
C {devices/lab_pin.sym} 11524 5670 0 0 {name=l2290 lab=u_w2r_q_3_}
C {devices/lab_pin.sym} 11644 5650 0 1 {name=l2291 lab=_141_}
C {devices/lab_pin.sym} 12064 5630 0 0 {name=l2292 lab=u_w2r_q_1_}
C {devices/lab_pin.sym} 12064 5670 0 0 {name=l2293 lab=_142_}
C {devices/lab_pin.sym} 12184 5650 0 1 {name=l2294 lab=_143_}
C {devices/lab_pin.sym} 12604 5630 0 0 {name=l2295 lab=_130_}
C {devices/lab_pin.sym} 12604 5670 0 0 {name=l2296 lab=_143_}
C {devices/lab_pin.sym} 12724 5650 0 1 {name=l2297 lab=_144_}
C {devices/lab_pin.sym} 13144 5630 0 0 {name=l2298 lab=rbin_w_4_}
C {devices/lab_pin.sym} 13144 5670 0 0 {name=l2299 lab=u_w2r_d_4_}
C {devices/lab_pin.sym} 13264 5650 0 1 {name=l2300 lab=_148_}
C {devices/lab_pin.sym} 13684 5630 0 0 {name=l2301 lab=u_w2r_q_4_}
C {devices/lab_pin.sym} 13684 5670 0 0 {name=l2302 lab=rbin_4_}
C {devices/lab_pin.sym} 13804 5650 0 1 {name=l2303 lab=_159_}
C {devices/lab_pin.sym} 14224 5630 0 0 {name=l2304 lab=u_w2r_q_3_}
C {devices/lab_pin.sym} 14224 5670 0 0 {name=l2305 lab=rgray_3_}
C {devices/lab_pin.sym} 14344 5650 0 1 {name=l2306 lab=_160_}
C {devices/lab_pin.sym} 184 5930 0 0 {name=l2307 lab=net40}
C {devices/lab_pin.sym} 184 5970 0 0 {name=l2308 lab=_166_}
C {devices/lab_pin.sym} 304 5950 0 1 {name=l2309 lab=rgray_n_0_}
C {devices/lab_pin.sym} 724 5930 0 0 {name=l2310 lab=net35}
C {devices/lab_pin.sym} 724 5970 0 0 {name=l2311 lab=_165_}
C {devices/lab_pin.sym} 844 5950 0 1 {name=l2312 lab=rgray_n_1_}
C {devices/lab_pin.sym} 1264 5930 0 0 {name=l2313 lab=net34}
C {devices/lab_pin.sym} 1264 5970 0 0 {name=l2314 lab=_168_}
C {devices/lab_pin.sym} 1384 5950 0 1 {name=l2315 lab=rgray_n_2_}
C {devices/lab_pin.sym} 1804 5930 0 0 {name=l2316 lab=net212}
C {devices/lab_pin.sym} 1804 5970 0 0 {name=l2317 lab=_170_}
C {devices/lab_pin.sym} 1924 5950 0 1 {name=l2318 lab=rgray_n_3_}
C {devices/lab_pin.sym} 2344 5930 0 0 {name=l2319 lab=net210}
C {devices/lab_pin.sym} 2344 5970 0 0 {name=l2320 lab=_156_}
C {devices/lab_pin.sym} 2464 5950 0 1 {name=l2321 lab=wgray_n_0_}
C {devices/lab_pin.sym} 2884 5930 0 0 {name=l2322 lab=net213}
C {devices/lab_pin.sym} 2884 5970 0 0 {name=l2323 lab=_172_}
C {devices/lab_pin.sym} 3004 5950 0 1 {name=l2324 lab=wgray_n_1_}
C {devices/lab_pin.sym} 3424 5930 0 0 {name=l2325 lab=wbin_3_}
C {devices/lab_pin.sym} 3424 5970 0 0 {name=l2326 lab=_174_}
C {devices/lab_pin.sym} 3544 5950 0 1 {name=l2327 lab=wgray_n_2_}
C {devices/lab_pin.sym} 3964 5930 0 0 {name=l2328 lab=net211}
C {devices/lab_pin.sym} 3964 5970 0 0 {name=l2329 lab=_178_}
C {devices/lab_pin.sym} 4084 5950 0 1 {name=l2330 lab=wbin_n_4_}
C {devices/lab_pin.sym} 4504 5930 0 0 {name=l2331 lab=_159_}
C {devices/lab_pin.sym} 4504 5970 0 0 {name=l2332 lab=_191_}
C {devices/lab_pin.sym} 4624 5950 0 1 {name=l2333 lab=net26}
C {devices/lab_pin.sym} 5044 5930 0 0 {name=l2334 lab=_136_}
C {devices/lab_pin.sym} 5044 5970 0 0 {name=l2335 lab=_139_}
C {devices/lab_pin.sym} 5164 5950 0 1 {name=l2336 lab=_193_}
C {devices/lab_pin.sym} 5584 5930 0 0 {name=l2337 lab=_203_}
C {devices/lab_pin.sym} 5584 5970 0 0 {name=l2338 lab=_204_}
C {devices/lab_pin.sym} 5704 5950 0 1 {name=l2339 lab=net31}
C {devices/lab_pin.sym} 6124 5930 0 0 {name=l2340 lab=_148_}
C {devices/lab_pin.sym} 6124 5970 0 0 {name=l2341 lab=_205_}
C {devices/lab_pin.sym} 6244 5950 0 1 {name=l2342 lab=net32}
C {devices/lab_pin.sym} 6664 5930 0 0 {name=l2343 lab=rgray_w_2_}
C {devices/lab_pin.sym} 6664 5970 0 0 {name=l2344 lab=_137_}
C {devices/lab_pin.sym} 6784 5950 0 1 {name=l2345 lab=_138_}
C {devices/lab_pin.sym} 7204 5930 0 0 {name=l2346 lab=u_w2r_q_2_}
C {devices/lab_pin.sym} 7204 5970 0 0 {name=l2347 lab=_141_}
C {devices/lab_pin.sym} 7324 5950 0 1 {name=l2348 lab=_142_}
C {devices/lab_pin.sym} 7744 5930 0 0 {name=l2349 lab=rgray_w_2_}
C {devices/lab_pin.sym} 7744 5970 0 0 {name=l2350 lab=u_w2r_d_2_}
C {devices/lab_pin.sym} 7864 5950 0 1 {name=l2351 lab=_147_}
C {devices/lab_pin.sym} 8284 5930 0 0 {name=l2352 lab=rgray_w_1_}
C {devices/lab_pin.sym} 8284 5970 0 0 {name=l2353 lab=u_w2r_d_1_}
C {devices/lab_pin.sym} 8404 5950 0 1 {name=l2354 lab=_149_}
C {devices/lab_pin.sym} 8824 5930 0 0 {name=l2355 lab=u_w2r_q_2_}
C {devices/lab_pin.sym} 8824 5970 0 0 {name=l2356 lab=rgray_2_}
C {devices/lab_pin.sym} 8944 5950 0 1 {name=l2357 lab=_157_}
C {devices/lab_pin.sym} 9364 5930 0 0 {name=l2358 lab=net212}
C {devices/lab_pin.sym} 9364 5970 0 0 {name=l2359 lab=_169_}
C {devices/lab_pin.sym} 9484 5950 0 1 {name=l2360 lab=rbin_n_4_}
C {devices/lab_pin.sym} 9904 5930 0 0 {name=l2361 lab=wbin_3_}
C {devices/lab_pin.sym} 9904 5970 0 0 {name=l2362 lab=_173_}
C {devices/lab_pin.sym} 10024 5950 0 1 {name=l2363 lab=wbin_n_3_}
C {devices/lab_pin.sym} 10444 5930 0 0 {name=l2364 lab=net41}
C {devices/lab_pin.sym} 10444 5970 0 0 {name=l2365 lab=_143_}
C {devices/lab_pin.sym} 10564 5950 0 1 {name=l2366 lab=_180_}
C {devices/lab_pin.sym} 10984 5930 0 0 {name=l2367 lab=_145_}
C {devices/lab_pin.sym} 10984 5970 0 0 {name=l2368 lab=_180_}
C {devices/lab_pin.sym} 11104 5950 0 1 {name=l2369 lab=net23}
C {devices/lab_pin.sym} 11524 5930 0 0 {name=l2370 lab=_189_}
C {devices/lab_pin.sym} 11524 5970 0 0 {name=l2371 lab=_190_}
C {devices/lab_pin.sym} 11644 5950 0 1 {name=l2372 lab=net25}
