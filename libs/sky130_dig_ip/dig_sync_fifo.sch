v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_sync_fifo: gate-level schematic of its hardened layout (LibreLane final netlist, 692 logical cells; 1014 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -339 -200 0 0 0.6 0.6 {}
T {sequential (143)} 0 -60 0 0 0.5 0.5 {}
T {buffers and clock tree (237)} 0 940 0 0 0.5 0.5 {}
T {logic (312)} 0 2300 0 0 0.5 0.5 {}
C {devices/ipin.sym} -339 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -339 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -339 80 0 0 {name=p3 lab=clr}
C {devices/ipin.sym} -339 120 0 0 {name=p4 lab=wr_en}
C {devices/ipin.sym} -339 160 0 0 {name=p5 lab=wdata[7]}
C {devices/ipin.sym} -339 200 0 0 {name=p6 lab=wdata[6]}
C {devices/ipin.sym} -339 240 0 0 {name=p7 lab=wdata[5]}
C {devices/ipin.sym} -339 280 0 0 {name=p8 lab=wdata[4]}
C {devices/ipin.sym} -339 320 0 0 {name=p9 lab=wdata[3]}
C {devices/ipin.sym} -339 360 0 0 {name=p10 lab=wdata[2]}
C {devices/ipin.sym} -339 400 0 0 {name=p11 lab=wdata[1]}
C {devices/ipin.sym} -339 440 0 0 {name=p12 lab=wdata[0]}
C {devices/ipin.sym} -339 480 0 0 {name=p13 lab=rd_en}
C {devices/opin.sym} 12160 0 0 0 {name=p14 lab=rdata[7]}
C {devices/opin.sym} 12160 40 0 0 {name=p15 lab=rdata[6]}
C {devices/opin.sym} 12160 80 0 0 {name=p16 lab=rdata[5]}
C {devices/opin.sym} 12160 120 0 0 {name=p17 lab=rdata[4]}
C {devices/opin.sym} 12160 160 0 0 {name=p18 lab=rdata[3]}
C {devices/opin.sym} 12160 200 0 0 {name=p19 lab=rdata[2]}
C {devices/opin.sym} 12160 240 0 0 {name=p20 lab=rdata[1]}
C {devices/opin.sym} 12160 280 0 0 {name=p21 lab=rdata[0]}
C {devices/opin.sym} 12160 320 0 0 {name=p22 lab=full}
C {devices/opin.sym} 12160 360 0 0 {name=p23 lab=empty}
C {devices/opin.sym} 12160 400 0 0 {name=p24 lab=count[4]}
C {devices/opin.sym} 12160 440 0 0 {name=p25 lab=count[3]}
C {devices/opin.sym} 12160 480 0 0 {name=p26 lab=count[2]}
C {devices/opin.sym} 12160 520 0 0 {name=p27 lab=count[1]}
C {devices/opin.sym} 12160 560 0 0 {name=p28 lab=count[0]}
C {devices/opin.sym} 12160 600 0 0 {name=p29 lab=overflow}
C {devices/opin.sym} 12160 640 0 0 {name=p30 lab=underflow}
C {devices/iopin.sym} 12160 680 0 0 {name=p31 lab=VPWR}
C {devices/iopin.sym} 12160 720 0 0 {name=p32 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 239 30 0 0 {name=x_742_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 30 0 0 {name=x_743_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 30 0 0 {name=x_744_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 30 0 0 {name=x_745_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 30 0 0 {name=x_746_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 30 0 0 {name=x_747_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3119 30 0 0 {name=x_748_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3599 30 0 0 {name=x_749_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4079 30 0 0 {name=x_750_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4559 30 0 0 {name=x_751_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5039 30 0 0 {name=x_752_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5519 30 0 0 {name=x_753_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5999 30 0 0 {name=x_754_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6479 30 0 0 {name=x_755_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6959 30 0 0 {name=x_756_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7439 20 0 0 {name=x_614_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7919 20 0 0 {name=x_615_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8399 20 0 0 {name=x_616_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8879 20 0 0 {name=x_617_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9359 20 0 0 {name=x_618_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9839 20 0 0 {name=x_619_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10319 20 0 0 {name=x_620_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10799 20 0 0 {name=x_621_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11279 20 0 0 {name=x_622_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11759 20 0 0 {name=x_623_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 239 160 0 0 {name=x_624_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 719 160 0 0 {name=x_625_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1199 160 0 0 {name=x_626_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1679 160 0 0 {name=x_627_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2159 160 0 0 {name=x_628_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2639 160 0 0 {name=x_629_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3119 160 0 0 {name=x_630_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3599 160 0 0 {name=x_631_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4079 160 0 0 {name=x_632_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4559 160 0 0 {name=x_633_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5039 160 0 0 {name=x_634_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5519 160 0 0 {name=x_635_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5999 160 0 0 {name=x_636_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6479 160 0 0 {name=x_637_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6959 160 0 0 {name=x_638_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7439 160 0 0 {name=x_639_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7919 160 0 0 {name=x_640_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8399 160 0 0 {name=x_641_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8879 160 0 0 {name=x_642_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9359 160 0 0 {name=x_643_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9839 160 0 0 {name=x_644_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10319 160 0 0 {name=x_645_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10799 160 0 0 {name=x_646_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11279 160 0 0 {name=x_647_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11759 160 0 0 {name=x_648_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 239 300 0 0 {name=x_649_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 719 300 0 0 {name=x_650_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1199 300 0 0 {name=x_651_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1679 300 0 0 {name=x_652_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2159 300 0 0 {name=x_653_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2639 300 0 0 {name=x_654_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3119 300 0 0 {name=x_655_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3599 300 0 0 {name=x_656_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4079 300 0 0 {name=x_657_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4559 300 0 0 {name=x_658_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5039 300 0 0 {name=x_659_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5519 300 0 0 {name=x_660_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5999 300 0 0 {name=x_661_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6479 300 0 0 {name=x_662_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6959 300 0 0 {name=x_663_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7439 300 0 0 {name=x_664_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7919 300 0 0 {name=x_665_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8399 300 0 0 {name=x_666_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8879 300 0 0 {name=x_667_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9359 300 0 0 {name=x_668_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9839 300 0 0 {name=x_669_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10319 300 0 0 {name=x_670_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10799 300 0 0 {name=x_671_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11279 300 0 0 {name=x_672_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11759 300 0 0 {name=x_673_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 239 440 0 0 {name=x_674_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 719 440 0 0 {name=x_675_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1199 440 0 0 {name=x_676_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1679 440 0 0 {name=x_677_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2159 440 0 0 {name=x_678_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2639 440 0 0 {name=x_679_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3119 440 0 0 {name=x_680_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3599 440 0 0 {name=x_681_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4079 440 0 0 {name=x_682_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4559 440 0 0 {name=x_683_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5039 440 0 0 {name=x_684_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5519 440 0 0 {name=x_685_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5999 440 0 0 {name=x_686_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6479 440 0 0 {name=x_687_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6959 440 0 0 {name=x_688_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7439 440 0 0 {name=x_689_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7919 440 0 0 {name=x_690_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8399 440 0 0 {name=x_691_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8879 440 0 0 {name=x_692_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9359 440 0 0 {name=x_693_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9839 440 0 0 {name=x_694_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10319 440 0 0 {name=x_695_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10799 440 0 0 {name=x_696_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11279 440 0 0 {name=x_697_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11759 440 0 0 {name=x_698_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 239 580 0 0 {name=x_699_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 719 580 0 0 {name=x_700_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1199 580 0 0 {name=x_701_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1679 580 0 0 {name=x_702_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2159 580 0 0 {name=x_703_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2639 580 0 0 {name=x_704_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3119 580 0 0 {name=x_705_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3599 580 0 0 {name=x_706_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4079 580 0 0 {name=x_707_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4559 580 0 0 {name=x_708_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5039 580 0 0 {name=x_709_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5519 580 0 0 {name=x_710_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5999 580 0 0 {name=x_711_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6479 580 0 0 {name=x_712_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6959 580 0 0 {name=x_713_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7439 580 0 0 {name=x_714_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7919 580 0 0 {name=x_715_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8399 580 0 0 {name=x_716_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8879 580 0 0 {name=x_717_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9359 580 0 0 {name=x_718_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9839 580 0 0 {name=x_719_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10319 580 0 0 {name=x_720_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10799 580 0 0 {name=x_721_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11279 580 0 0 {name=x_722_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11759 580 0 0 {name=x_723_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 239 720 0 0 {name=x_724_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 719 720 0 0 {name=x_725_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1199 720 0 0 {name=x_726_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1679 720 0 0 {name=x_727_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2159 720 0 0 {name=x_728_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2639 720 0 0 {name=x_729_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3119 720 0 0 {name=x_730_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3599 720 0 0 {name=x_731_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4079 720 0 0 {name=x_732_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4559 720 0 0 {name=x_733_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5039 720 0 0 {name=x_734_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5519 720 0 0 {name=x_735_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5999 720 0 0 {name=x_736_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6479 720 0 0 {name=x_737_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6959 720 0 0 {name=x_738_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7439 720 0 0 {name=x_739_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7919 720 0 0 {name=x_740_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8399 720 0 0 {name=x_741_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 189 1020 0 0 {name=xload_slew33 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 669 1020 0 0 {name=xload_slew38 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1149 1020 0 0 {name=xload_slew40 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1629 1020 0 0 {name=xload_slew54 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 2109 1020 0 0 {name=xload_slew77 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 2589 1020 0 0 {name=xload_slew52 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 3069 1020 0 0 {name=xload_slew75 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3549 1020 0 0 {name=xfanout57 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4029 1020 0 0 {name=xfanout60 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4509 1020 0 0 {name=xfanout61 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4989 1020 0 0 {name=xfanout70 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5469 1020 0 0 {name=xfanout72 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5949 1020 0 0 {name=xfanout78 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6429 1020 0 0 {name=xload_slew31 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6909 1020 0 0 {name=xload_slew45 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7389 1020 0 0 {name=xoutput13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7869 1020 0 0 {name=xoutput14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8349 1020 0 0 {name=xoutput15 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8829 1020 0 0 {name=xoutput16 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9309 1020 0 0 {name=xoutput17 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9789 1020 0 0 {name=xoutput18 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 10269 1020 0 0 {name=xoutput19 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 10749 1020 0 0 {name=xoutput20 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 11229 1020 0 0 {name=xoutput21 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 11709 1020 0 0 {name=xoutput22 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 189 1140 0 0 {name=xoutput23 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 669 1140 0 0 {name=xoutput24 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1149 1140 0 0 {name=xoutput25 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1629 1140 0 0 {name=xoutput26 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2109 1140 0 0 {name=xoutput27 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2589 1140 0 0 {name=xoutput28 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3069 1140 0 0 {name=xoutput29 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 3549 1140 0 0 {name=xclkload0 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4029 1140 0 0 {name=xclkload1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4509 1140 0 0 {name=xclkload2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4989 1140 0 0 {name=xclkload3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5469 1140 0 0 {name=xload_slew35 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5949 1140 0 0 {name=xload_slew56 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 6429 1140 0 0 {name=xwire42 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 6909 1140 0 0 {name=xwire47 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 7389 1140 0 0 {name=xwire49 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 7869 1140 0 0 {name=xwire83 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 8349 1140 0 0 {name=xclkbuf_4_0_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 8829 1140 0 0 {name=xclkbuf_4_1_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 9309 1140 0 0 {name=xclkbuf_4_2_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 9789 1140 0 0 {name=xclkbuf_4_3_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 10269 1140 0 0 {name=xclkbuf_4_4_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 10749 1140 0 0 {name=xclkbuf_4_5_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 11229 1140 0 0 {name=xclkbuf_4_6_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 11709 1140 0 0 {name=xclkbuf_4_7_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 189 1260 0 0 {name=xclkbuf_4_8_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 669 1260 0 0 {name=xclkbuf_4_9_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 1149 1260 0 0 {name=xclkbuf_4_10_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 1629 1260 0 0 {name=xclkbuf_4_11_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 2109 1260 0 0 {name=xclkbuf_4_12_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 2589 1260 0 0 {name=xclkbuf_4_13_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 3069 1260 0 0 {name=xclkbuf_4_14_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 3549 1260 0 0 {name=xclkbuf_4_15_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 4029 1260 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1260 0 0 {name=xfanout30 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1260 0 0 {name=xfanout32 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1260 0 0 {name=xfanout34 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1260 0 0 {name=xfanout36 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1260 0 0 {name=xfanout37 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1260 0 0 {name=xfanout39 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1260 0 0 {name=xfanout41 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1260 0 0 {name=xfanout43 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1260 0 0 {name=xfanout44 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1260 0 0 {name=xfanout46 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1260 0 0 {name=xfanout48 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9789 1260 0 0 {name=xfanout50 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10269 1260 0 0 {name=xfanout51 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10749 1260 0 0 {name=xfanout53 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11229 1260 0 0 {name=xfanout55 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11709 1260 0 0 {name=xfanout62 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1380 0 0 {name=xfanout63 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1380 0 0 {name=xfanout64 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1380 0 0 {name=xfanout65 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1380 0 0 {name=xfanout66 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1380 0 0 {name=xfanout67 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1380 0 0 {name=xfanout68 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1380 0 0 {name=xfanout69 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1380 0 0 {name=xfanout71 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1380 0 0 {name=xfanout73 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1380 0 0 {name=xfanout74 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1380 0 0 {name=xfanout76 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1380 0 0 {name=xfanout79 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1380 0 0 {name=xfanout80 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1380 0 0 {name=xfanout81 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1380 0 0 {name=xfanout82 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1380 0 0 {name=xhold84 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1380 0 0 {name=xhold85 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1380 0 0 {name=xhold86 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1380 0 0 {name=xhold87 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1380 0 0 {name=xhold88 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9789 1380 0 0 {name=xhold89 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10269 1380 0 0 {name=xhold90 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10749 1380 0 0 {name=xhold91 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11229 1380 0 0 {name=xhold92 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11709 1380 0 0 {name=xhold93 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1500 0 0 {name=xhold94 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1500 0 0 {name=xhold95 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1500 0 0 {name=xhold96 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1500 0 0 {name=xhold97 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1500 0 0 {name=xhold98 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1500 0 0 {name=xhold99 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1500 0 0 {name=xhold100 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1500 0 0 {name=xhold101 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1500 0 0 {name=xhold102 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1500 0 0 {name=xhold103 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1500 0 0 {name=xhold104 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1500 0 0 {name=xhold105 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1500 0 0 {name=xhold106 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1500 0 0 {name=xhold107 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1500 0 0 {name=xhold108 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1500 0 0 {name=xhold109 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1500 0 0 {name=xhold110 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1500 0 0 {name=xhold111 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1500 0 0 {name=xhold112 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1500 0 0 {name=xhold113 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9789 1500 0 0 {name=xhold114 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10269 1500 0 0 {name=xhold115 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10749 1500 0 0 {name=xhold116 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11229 1500 0 0 {name=xhold117 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11709 1500 0 0 {name=xhold118 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1620 0 0 {name=xhold119 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1620 0 0 {name=xhold120 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1620 0 0 {name=xhold121 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1620 0 0 {name=xhold122 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1620 0 0 {name=xhold123 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1620 0 0 {name=xhold124 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1620 0 0 {name=xhold125 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1620 0 0 {name=xhold126 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1620 0 0 {name=xhold127 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1620 0 0 {name=xhold128 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1620 0 0 {name=xhold129 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1620 0 0 {name=xhold130 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1620 0 0 {name=xhold131 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1620 0 0 {name=xhold132 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1620 0 0 {name=xhold133 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1620 0 0 {name=xhold134 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1620 0 0 {name=xhold135 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1620 0 0 {name=xhold136 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1620 0 0 {name=xhold137 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1620 0 0 {name=xhold138 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9789 1620 0 0 {name=xhold139 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10269 1620 0 0 {name=xhold140 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10749 1620 0 0 {name=xhold141 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11229 1620 0 0 {name=xhold142 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11709 1620 0 0 {name=xhold143 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1740 0 0 {name=xhold144 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1740 0 0 {name=xhold145 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1740 0 0 {name=xhold146 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1740 0 0 {name=xhold147 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1740 0 0 {name=xhold148 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1740 0 0 {name=xhold149 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1740 0 0 {name=xhold150 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1740 0 0 {name=xhold151 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1740 0 0 {name=xhold152 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1740 0 0 {name=xhold153 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1740 0 0 {name=xhold154 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1740 0 0 {name=xhold155 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1740 0 0 {name=xhold156 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1740 0 0 {name=xhold157 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1740 0 0 {name=xhold158 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1740 0 0 {name=xhold159 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1740 0 0 {name=xhold160 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1740 0 0 {name=xhold161 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1740 0 0 {name=xhold162 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1740 0 0 {name=xhold163 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9789 1740 0 0 {name=xhold164 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10269 1740 0 0 {name=xhold165 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10749 1740 0 0 {name=xhold166 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11229 1740 0 0 {name=xhold167 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11709 1740 0 0 {name=xhold168 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1860 0 0 {name=xhold169 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1860 0 0 {name=xhold170 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1860 0 0 {name=xhold171 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1860 0 0 {name=xhold172 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1860 0 0 {name=xhold173 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1860 0 0 {name=xhold174 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1860 0 0 {name=xhold175 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1860 0 0 {name=xhold176 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1860 0 0 {name=xhold177 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1860 0 0 {name=xhold178 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1860 0 0 {name=xhold179 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1860 0 0 {name=xhold180 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1860 0 0 {name=xhold181 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1860 0 0 {name=xhold182 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1860 0 0 {name=xhold183 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1860 0 0 {name=xhold184 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1860 0 0 {name=xhold185 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1860 0 0 {name=xhold186 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1860 0 0 {name=xhold187 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1860 0 0 {name=xhold188 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9789 1860 0 0 {name=xhold189 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10269 1860 0 0 {name=xhold190 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10749 1860 0 0 {name=xhold191 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11229 1860 0 0 {name=xhold192 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11709 1860 0 0 {name=xhold193 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1980 0 0 {name=xhold194 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1980 0 0 {name=xhold195 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1980 0 0 {name=xhold196 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1980 0 0 {name=xhold197 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1980 0 0 {name=xhold198 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1980 0 0 {name=xhold199 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1980 0 0 {name=xhold200 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1980 0 0 {name=xhold201 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1980 0 0 {name=xhold202 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1980 0 0 {name=xhold203 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1980 0 0 {name=xhold204 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1980 0 0 {name=xhold205 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1980 0 0 {name=xhold206 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1980 0 0 {name=xhold207 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1980 0 0 {name=xhold208 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1980 0 0 {name=xhold209 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1980 0 0 {name=xhold210 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1980 0 0 {name=xhold211 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1980 0 0 {name=xhold212 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1980 0 0 {name=xhold213 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9789 1980 0 0 {name=xhold214 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10269 1980 0 0 {name=xhold215 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10749 1980 0 0 {name=xhold216 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11229 1980 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11709 1980 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 2100 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 2100 0 0 {name=xinput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 2100 0 0 {name=xinput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 2100 0 0 {name=xinput6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 2100 0 0 {name=xinput7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 2100 0 0 {name=xinput8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 2100 0 0 {name=xinput9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 2100 0 0 {name=xinput10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 2100 0 0 {name=xinput11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 2100 0 0 {name=xinput12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 2100 0 0 {name=xwire59 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlymetal6s2s_1.sym} 5469 2100 0 0 {name=xmax_cap58 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 229 2410 0 0 {name=x_341_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 709 2410 0 0 {name=x_364_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 1189 2410 0 0 {name=x_383_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 1669 2410 0 0 {name=x_400_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 2149 2410 0 0 {name=x_579_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 2629 2410 0 0 {name=x_595_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 3109 2410 0 0 {name=x_600_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 3589 2410 0 0 {name=x_611_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 4069 2430 0 0 {name=x_578_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 4549 2430 0 0 {name=x_594_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 5029 2430 0 0 {name=x_610_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 5509 2430 0 0 {name=x_414_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 5989 2430 0 0 {name=x_591_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 6469 2430 0 0 {name=x_612_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 6949 2450 0 0 {name=x_585_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 7429 2450 0 0 {name=x_589_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 7909 2450 0 0 {name=x_606_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 8389 2430 0 0 {name=x_329_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 8869 2450 0 0 {name=x_376_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 9329 2390 0 0 {name=x_437_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 9809 2390 0 0 {name=x_580_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 10289 2390 0 0 {name=x_582_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 10769 2390 0 0 {name=x_607_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 11249 2390 0 0 {name=x_427_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 11729 2390 0 0 {name=x_457_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 209 2650 0 0 {name=x_576_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 689 2650 0 0 {name=x_604_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 1169 2670 0 0 {name=x_447_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 1649 2670 0 0 {name=x_476_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 2129 2670 0 0 {name=x_311_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 2609 2670 0 0 {name=x_426_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 3089 2670 0 0 {name=x_603_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3549 2640 0 0 {name=x_302_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4029 2640 0 0 {name=x_303_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4509 2640 0 0 {name=x_304_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4989 2640 0 0 {name=x_305_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5469 2640 0 0 {name=x_309_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5949 2640 0 0 {name=x_314_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6429 2640 0 0 {name=x_583_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 2650 0 0 {name=x_323_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 2650 0 0 {name=x_335_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 2650 0 0 {name=x_347_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 2650 0 0 {name=x_352_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 2650 0 0 {name=x_353_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 2650 0 0 {name=x_358_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9789 2650 0 0 {name=x_370_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10269 2650 0 0 {name=x_388_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10749 2650 0 0 {name=x_394_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11229 2650 0 0 {name=x_406_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11709 2650 0 0 {name=x_411_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 2910 0 0 {name=x_412_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 2910 0 0 {name=x_418_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 2910 0 0 {name=x_419_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 2910 0 0 {name=x_420_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 2910 0 0 {name=x_421_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 2910 0 0 {name=x_422_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 2910 0 0 {name=x_423_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 2910 0 0 {name=x_424_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 2910 0 0 {name=x_425_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 2910 0 0 {name=x_429_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 2910 0 0 {name=x_430_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 2910 0 0 {name=x_431_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 2910 0 0 {name=x_432_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 2910 0 0 {name=x_433_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 2910 0 0 {name=x_434_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 2910 0 0 {name=x_435_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 2910 0 0 {name=x_436_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 2910 0 0 {name=x_439_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 2910 0 0 {name=x_440_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 2910 0 0 {name=x_441_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9789 2910 0 0 {name=x_442_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10269 2910 0 0 {name=x_443_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10749 2910 0 0 {name=x_444_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11229 2910 0 0 {name=x_445_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11709 2910 0 0 {name=x_446_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 3170 0 0 {name=x_449_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 3170 0 0 {name=x_450_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 3170 0 0 {name=x_451_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 3170 0 0 {name=x_452_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 3170 0 0 {name=x_453_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 3170 0 0 {name=x_454_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 3170 0 0 {name=x_455_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 3170 0 0 {name=x_456_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 3170 0 0 {name=x_459_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 3170 0 0 {name=x_460_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 3170 0 0 {name=x_461_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 3170 0 0 {name=x_462_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 3170 0 0 {name=x_463_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 3170 0 0 {name=x_464_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 3170 0 0 {name=x_465_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 3170 0 0 {name=x_466_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 3170 0 0 {name=x_468_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 3170 0 0 {name=x_469_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 3170 0 0 {name=x_470_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 3170 0 0 {name=x_471_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9789 3170 0 0 {name=x_472_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10269 3170 0 0 {name=x_473_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10749 3170 0 0 {name=x_474_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11229 3170 0 0 {name=x_475_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11709 3170 0 0 {name=x_478_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 3430 0 0 {name=x_479_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 3430 0 0 {name=x_480_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 3430 0 0 {name=x_481_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 3430 0 0 {name=x_482_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 3430 0 0 {name=x_483_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 3430 0 0 {name=x_484_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 3430 0 0 {name=x_485_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 3430 0 0 {name=x_487_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 3430 0 0 {name=x_488_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 3430 0 0 {name=x_489_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 3430 0 0 {name=x_490_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 3430 0 0 {name=x_491_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 3430 0 0 {name=x_492_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 3430 0 0 {name=x_493_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 3430 0 0 {name=x_494_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 3430 0 0 {name=x_496_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 3430 0 0 {name=x_497_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 3430 0 0 {name=x_498_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 3430 0 0 {name=x_499_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 3430 0 0 {name=x_500_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9789 3430 0 0 {name=x_501_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10269 3430 0 0 {name=x_502_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10749 3430 0 0 {name=x_503_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11229 3430 0 0 {name=x_505_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11709 3430 0 0 {name=x_506_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 3690 0 0 {name=x_507_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 3690 0 0 {name=x_508_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 3690 0 0 {name=x_509_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 3690 0 0 {name=x_510_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 3690 0 0 {name=x_511_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 3690 0 0 {name=x_512_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 3690 0 0 {name=x_515_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 3690 0 0 {name=x_516_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 3690 0 0 {name=x_517_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 3690 0 0 {name=x_518_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 3690 0 0 {name=x_519_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 3690 0 0 {name=x_520_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 3690 0 0 {name=x_521_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 3690 0 0 {name=x_522_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 3690 0 0 {name=x_524_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 3690 0 0 {name=x_525_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 3690 0 0 {name=x_526_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 3690 0 0 {name=x_527_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 3690 0 0 {name=x_528_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 3690 0 0 {name=x_529_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9789 3690 0 0 {name=x_530_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10269 3690 0 0 {name=x_531_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10749 3690 0 0 {name=x_533_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11229 3690 0 0 {name=x_534_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11709 3690 0 0 {name=x_535_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 3950 0 0 {name=x_536_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 3950 0 0 {name=x_537_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 3950 0 0 {name=x_538_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 3950 0 0 {name=x_539_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 3950 0 0 {name=x_540_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 3950 0 0 {name=x_542_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 3950 0 0 {name=x_543_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 3950 0 0 {name=x_544_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 3950 0 0 {name=x_545_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 3950 0 0 {name=x_546_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 3950 0 0 {name=x_547_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 3950 0 0 {name=x_548_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 3950 0 0 {name=x_549_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 3950 0 0 {name=x_551_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 3950 0 0 {name=x_552_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 3950 0 0 {name=x_553_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 3950 0 0 {name=x_554_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 3950 0 0 {name=x_555_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 3950 0 0 {name=x_556_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 3950 0 0 {name=x_557_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9789 3950 0 0 {name=x_558_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10269 3950 0 0 {name=x_560_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10749 3950 0 0 {name=x_561_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11229 3950 0 0 {name=x_562_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11709 3950 0 0 {name=x_563_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 4210 0 0 {name=x_564_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 4210 0 0 {name=x_565_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 4210 0 0 {name=x_566_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 4210 0 0 {name=x_567_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 4210 0 0 {name=x_573_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 4210 0 0 {name=x_605_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 3089 4210 0 0 {name=x_308_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 3569 4210 0 0 {name=x_317_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 4049 4210 0 0 {name=x_428_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 4529 4210 0 0 {name=x_438_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5009 4210 0 0 {name=x_448_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5489 4210 0 0 {name=x_458_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5969 4210 0 0 {name=x_467_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 6449 4210 0 0 {name=x_477_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 6929 4210 0 0 {name=x_550_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 7409 4210 0 0 {name=x_559_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 7889 4210 0 0 {name=x_598_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 8369 4210 0 0 {name=x_316_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 8849 4210 0 0 {name=x_318_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 9329 4210 0 0 {name=x_486_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 9809 4210 0 0 {name=x_495_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 10289 4210 0 0 {name=x_504_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 10769 4210 0 0 {name=x_541_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 11249 4210 0 0 {name=x_310_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 11729 4210 0 0 {name=x_312_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 209 4470 0 0 {name=x_416_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 689 4470 0 0 {name=x_570_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1169 4470 0 0 {name=x_572_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1649 4470 0 0 {name=x_608_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2129 4470 0 0 {name=x_609_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2609 4470 0 0 {name=x_613_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3_2.sym} 3089 4490 0 0 {name=x_601_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor4_2.sym} 3569 4510 0 0 {name=x_306_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 4069 4490 0 0 {name=x_330_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 4549 4490 0 0 {name=x_375_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 5029 4490 0 0 {name=x_377_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 5509 4490 0 0 {name=x_413_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 5989 4490 0 0 {name=x_568_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 6469 4490 0 0 {name=x_571_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 6949 4490 0 0 {name=x_574_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 7429 4490 0 0 {name=x_590_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 7909 4490 0 0 {name=x_596_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 8389 4490 0 0 {name=x_588_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 8869 4490 0 0 {name=x_599_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 9349 4510 0 0 {name=x_319_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 9829 4510 0 0 {name=x_321_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 10309 4510 0 0 {name=x_324_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 10789 4510 0 0 {name=x_331_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 11269 4510 0 0 {name=x_333_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 11749 4510 0 0 {name=x_339_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 229 4770 0 0 {name=x_342_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 709 4770 0 0 {name=x_343_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 1189 4770 0 0 {name=x_345_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 1669 4770 0 0 {name=x_348_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 2149 4770 0 0 {name=x_350_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 2629 4770 0 0 {name=x_354_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 3109 4770 0 0 {name=x_356_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 3589 4770 0 0 {name=x_362_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 4069 4770 0 0 {name=x_365_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 4549 4770 0 0 {name=x_366_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 5029 4770 0 0 {name=x_368_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 5509 4770 0 0 {name=x_371_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 5989 4770 0 0 {name=x_381_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 6469 4770 0 0 {name=x_384_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 6949 4770 0 0 {name=x_386_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 7429 4770 0 0 {name=x_389_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 7909 4770 0 0 {name=x_390_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 8389 4770 0 0 {name=x_392_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 8869 4770 0 0 {name=x_398_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 9349 4770 0 0 {name=x_401_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 9829 4770 0 0 {name=x_402_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 10309 4770 0 0 {name=x_404_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 10789 4770 0 0 {name=x_407_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 11269 4770 0 0 {name=x_409_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 11749 4770 0 0 {name=x_328_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 229 5030 0 0 {name=x_338_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 709 5030 0 0 {name=x_361_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 1189 5030 0 0 {name=x_380_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 1669 5030 0 0 {name=x_397_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 2149 5050 0 0 {name=x_320_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 2629 5050 0 0 {name=x_322_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 3109 5050 0 0 {name=x_325_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 3589 5050 0 0 {name=x_327_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 4069 5050 0 0 {name=x_332_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 4549 5050 0 0 {name=x_334_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 5029 5050 0 0 {name=x_337_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 5509 5050 0 0 {name=x_340_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 5989 5050 0 0 {name=x_344_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 6469 5050 0 0 {name=x_346_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 6949 5050 0 0 {name=x_349_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 7429 5050 0 0 {name=x_351_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 7909 5050 0 0 {name=x_355_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 8389 5050 0 0 {name=x_357_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 8869 5050 0 0 {name=x_360_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 9349 5050 0 0 {name=x_363_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 9829 5050 0 0 {name=x_367_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 10309 5050 0 0 {name=x_369_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 10789 5050 0 0 {name=x_372_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 11269 5050 0 0 {name=x_374_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 11749 5050 0 0 {name=x_379_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 229 5310 0 0 {name=x_382_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 709 5310 0 0 {name=x_385_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 1189 5310 0 0 {name=x_387_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 1669 5310 0 0 {name=x_391_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 2149 5310 0 0 {name=x_393_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 2629 5310 0 0 {name=x_396_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 3109 5310 0 0 {name=x_399_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 3589 5310 0 0 {name=x_403_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 4069 5310 0 0 {name=x_405_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 4549 5310 0 0 {name=x_408_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 5029 5310 0 0 {name=x_410_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5489 5250 0 0 {name=x_315_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5969 5250 0 0 {name=x_326_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 6449 5250 0 0 {name=x_336_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 6929 5250 0 0 {name=x_359_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 7409 5250 0 0 {name=x_373_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 7889 5250 0 0 {name=x_378_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 8369 5250 0 0 {name=x_395_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 8849 5250 0 0 {name=x_569_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 9329 5250 0 0 {name=x_584_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 9809 5250 0 0 {name=x_602_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 10289 5270 0 0 {name=x_415_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 10769 5270 0 0 {name=x_417_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 11249 5270 0 0 {name=x_514_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 11729 5270 0 0 {name=x_575_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 209 5530 0 0 {name=x_587_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 689 5530 0 0 {name=x_313_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 1169 5530 0 0 {name=x_513_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 1649 5530 0 0 {name=x_523_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 2129 5530 0 0 {name=x_532_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 2609 5550 0 0 {name=x_307_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 3089 5550 0 0 {name=x_597_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 3569 5510 0 0 {name=x_592_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 4049 5510 0 0 {name=x_593_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 4529 5510 0 0 {name=x_577_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 5009 5510 0 0 {name=x_581_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 5489 5510 0 0 {name=x_586_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 149 10 0 0 {name=l1 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 149 30 0 0 {name=l2 lab=_130_}
C {devices/lab_pin.sym} 149 50 0 0 {name=l3 lab=net75}
C {devices/lab_pin.sym} 329 10 0 1 {name=l4 lab=net13}
C {devices/lab_pin.sym} 629 10 0 0 {name=l5 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 629 30 0 0 {name=l6 lab=_131_}
C {devices/lab_pin.sym} 629 50 0 0 {name=l7 lab=net75}
C {devices/lab_pin.sym} 809 10 0 1 {name=l8 lab=net14}
C {devices/lab_pin.sym} 1109 10 0 0 {name=l9 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 1109 30 0 0 {name=l10 lab=_132_}
C {devices/lab_pin.sym} 1109 50 0 0 {name=l11 lab=net75}
C {devices/lab_pin.sym} 1289 10 0 1 {name=l12 lab=net15}
C {devices/lab_pin.sym} 1589 10 0 0 {name=l13 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 1589 30 0 0 {name=l14 lab=_133_}
C {devices/lab_pin.sym} 1589 50 0 0 {name=l15 lab=net75}
C {devices/lab_pin.sym} 1769 10 0 1 {name=l16 lab=net16}
C {devices/lab_pin.sym} 2069 10 0 0 {name=l17 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 2069 30 0 0 {name=l18 lab=_134_}
C {devices/lab_pin.sym} 2069 50 0 0 {name=l19 lab=net75}
C {devices/lab_pin.sym} 2249 10 0 1 {name=l20 lab=net17}
C {devices/lab_pin.sym} 2549 10 0 0 {name=l21 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 2549 30 0 0 {name=l22 lab=_135_}
C {devices/lab_pin.sym} 2549 50 0 0 {name=l23 lab=net77}
C {devices/lab_pin.sym} 2729 10 0 1 {name=l24 lab=wptr_0_}
C {devices/lab_pin.sym} 3029 10 0 0 {name=l25 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 3029 30 0 0 {name=l26 lab=_136_}
C {devices/lab_pin.sym} 3029 50 0 0 {name=l27 lab=net77}
C {devices/lab_pin.sym} 3209 10 0 1 {name=l28 lab=wptr_1_}
C {devices/lab_pin.sym} 3509 10 0 0 {name=l29 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 3509 30 0 0 {name=l30 lab=_137_}
C {devices/lab_pin.sym} 3509 50 0 0 {name=l31 lab=net76}
C {devices/lab_pin.sym} 3689 10 0 1 {name=l32 lab=wptr_2_}
C {devices/lab_pin.sym} 3989 10 0 0 {name=l33 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 3989 30 0 0 {name=l34 lab=_138_}
C {devices/lab_pin.sym} 3989 50 0 0 {name=l35 lab=net76}
C {devices/lab_pin.sym} 4169 10 0 1 {name=l36 lab=wptr_3_}
C {devices/lab_pin.sym} 4469 10 0 0 {name=l37 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 4469 30 0 0 {name=l38 lab=_139_}
C {devices/lab_pin.sym} 4469 50 0 0 {name=l39 lab=net74}
C {devices/lab_pin.sym} 4649 10 0 1 {name=l40 lab=rptr_0_}
C {devices/lab_pin.sym} 4949 10 0 0 {name=l41 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 4949 30 0 0 {name=l42 lab=_140_}
C {devices/lab_pin.sym} 4949 50 0 0 {name=l43 lab=net74}
C {devices/lab_pin.sym} 5129 10 0 1 {name=l44 lab=rptr_1_}
C {devices/lab_pin.sym} 5429 10 0 0 {name=l45 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 5429 30 0 0 {name=l46 lab=_141_}
C {devices/lab_pin.sym} 5429 50 0 0 {name=l47 lab=net74}
C {devices/lab_pin.sym} 5609 10 0 1 {name=l48 lab=rptr_2_}
C {devices/lab_pin.sym} 5909 10 0 0 {name=l49 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 5909 30 0 0 {name=l50 lab=_142_}
C {devices/lab_pin.sym} 5909 50 0 0 {name=l51 lab=net74}
C {devices/lab_pin.sym} 6089 10 0 1 {name=l52 lab=rptr_3_}
C {devices/lab_pin.sym} 6389 10 0 0 {name=l53 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 6389 30 0 0 {name=l54 lab=_000_}
C {devices/lab_pin.sym} 6389 50 0 0 {name=l55 lab=net75}
C {devices/lab_pin.sym} 6569 10 0 1 {name=l56 lab=net20}
C {devices/lab_pin.sym} 6869 10 0 0 {name=l57 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 6869 30 0 0 {name=l58 lab=_001_}
C {devices/lab_pin.sym} 6869 50 0 0 {name=l59 lab=net77}
C {devices/lab_pin.sym} 7049 10 0 1 {name=l60 lab=net29}
C {devices/lab_pin.sym} 7349 10 0 0 {name=l61 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 7349 30 0 0 {name=l62 lab=_002_}
C {devices/lab_pin.sym} 7529 10 0 1 {name=l63 lab=mem_0__0_}
C {devices/lab_pin.sym} 7829 10 0 0 {name=l64 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 7829 30 0 0 {name=l65 lab=_003_}
C {devices/lab_pin.sym} 8009 10 0 1 {name=l66 lab=mem_0__1_}
C {devices/lab_pin.sym} 8309 10 0 0 {name=l67 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 8309 30 0 0 {name=l68 lab=_004_}
C {devices/lab_pin.sym} 8489 10 0 1 {name=l69 lab=mem_0__2_}
C {devices/lab_pin.sym} 8789 10 0 0 {name=l70 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 8789 30 0 0 {name=l71 lab=_005_}
C {devices/lab_pin.sym} 8969 10 0 1 {name=l72 lab=mem_0__3_}
C {devices/lab_pin.sym} 9269 10 0 0 {name=l73 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 9269 30 0 0 {name=l74 lab=_006_}
C {devices/lab_pin.sym} 9449 10 0 1 {name=l75 lab=mem_0__4_}
C {devices/lab_pin.sym} 9749 10 0 0 {name=l76 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 9749 30 0 0 {name=l77 lab=_007_}
C {devices/lab_pin.sym} 9929 10 0 1 {name=l78 lab=mem_0__5_}
C {devices/lab_pin.sym} 10229 10 0 0 {name=l79 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 10229 30 0 0 {name=l80 lab=_008_}
C {devices/lab_pin.sym} 10409 10 0 1 {name=l81 lab=mem_0__6_}
C {devices/lab_pin.sym} 10709 10 0 0 {name=l82 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 10709 30 0 0 {name=l83 lab=_009_}
C {devices/lab_pin.sym} 10889 10 0 1 {name=l84 lab=mem_0__7_}
C {devices/lab_pin.sym} 11189 10 0 0 {name=l85 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 11189 30 0 0 {name=l86 lab=_010_}
C {devices/lab_pin.sym} 11369 10 0 1 {name=l87 lab=mem_10__0_}
C {devices/lab_pin.sym} 11669 10 0 0 {name=l88 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 11669 30 0 0 {name=l89 lab=_011_}
C {devices/lab_pin.sym} 11849 10 0 1 {name=l90 lab=mem_10__1_}
C {devices/lab_pin.sym} 149 150 0 0 {name=l91 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 149 170 0 0 {name=l92 lab=_012_}
C {devices/lab_pin.sym} 329 150 0 1 {name=l93 lab=mem_10__2_}
C {devices/lab_pin.sym} 629 150 0 0 {name=l94 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 629 170 0 0 {name=l95 lab=_013_}
C {devices/lab_pin.sym} 809 150 0 1 {name=l96 lab=mem_10__3_}
C {devices/lab_pin.sym} 1109 150 0 0 {name=l97 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 1109 170 0 0 {name=l98 lab=_014_}
C {devices/lab_pin.sym} 1289 150 0 1 {name=l99 lab=mem_10__4_}
C {devices/lab_pin.sym} 1589 150 0 0 {name=l100 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 1589 170 0 0 {name=l101 lab=_015_}
C {devices/lab_pin.sym} 1769 150 0 1 {name=l102 lab=mem_10__5_}
C {devices/lab_pin.sym} 2069 150 0 0 {name=l103 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 2069 170 0 0 {name=l104 lab=_016_}
C {devices/lab_pin.sym} 2249 150 0 1 {name=l105 lab=mem_10__6_}
C {devices/lab_pin.sym} 2549 150 0 0 {name=l106 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 2549 170 0 0 {name=l107 lab=_017_}
C {devices/lab_pin.sym} 2729 150 0 1 {name=l108 lab=mem_10__7_}
C {devices/lab_pin.sym} 3029 150 0 0 {name=l109 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 3029 170 0 0 {name=l110 lab=_018_}
C {devices/lab_pin.sym} 3209 150 0 1 {name=l111 lab=mem_11__0_}
C {devices/lab_pin.sym} 3509 150 0 0 {name=l112 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 3509 170 0 0 {name=l113 lab=_019_}
C {devices/lab_pin.sym} 3689 150 0 1 {name=l114 lab=mem_11__1_}
C {devices/lab_pin.sym} 3989 150 0 0 {name=l115 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 3989 170 0 0 {name=l116 lab=_020_}
C {devices/lab_pin.sym} 4169 150 0 1 {name=l117 lab=mem_11__2_}
C {devices/lab_pin.sym} 4469 150 0 0 {name=l118 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 4469 170 0 0 {name=l119 lab=_021_}
C {devices/lab_pin.sym} 4649 150 0 1 {name=l120 lab=mem_11__3_}
C {devices/lab_pin.sym} 4949 150 0 0 {name=l121 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 4949 170 0 0 {name=l122 lab=_022_}
C {devices/lab_pin.sym} 5129 150 0 1 {name=l123 lab=mem_11__4_}
C {devices/lab_pin.sym} 5429 150 0 0 {name=l124 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 5429 170 0 0 {name=l125 lab=_023_}
C {devices/lab_pin.sym} 5609 150 0 1 {name=l126 lab=mem_11__5_}
C {devices/lab_pin.sym} 5909 150 0 0 {name=l127 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 5909 170 0 0 {name=l128 lab=_024_}
C {devices/lab_pin.sym} 6089 150 0 1 {name=l129 lab=mem_11__6_}
C {devices/lab_pin.sym} 6389 150 0 0 {name=l130 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 6389 170 0 0 {name=l131 lab=_025_}
C {devices/lab_pin.sym} 6569 150 0 1 {name=l132 lab=mem_11__7_}
C {devices/lab_pin.sym} 6869 150 0 0 {name=l133 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 6869 170 0 0 {name=l134 lab=_026_}
C {devices/lab_pin.sym} 7049 150 0 1 {name=l135 lab=mem_12__0_}
C {devices/lab_pin.sym} 7349 150 0 0 {name=l136 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 7349 170 0 0 {name=l137 lab=_027_}
C {devices/lab_pin.sym} 7529 150 0 1 {name=l138 lab=mem_12__1_}
C {devices/lab_pin.sym} 7829 150 0 0 {name=l139 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 7829 170 0 0 {name=l140 lab=_028_}
C {devices/lab_pin.sym} 8009 150 0 1 {name=l141 lab=mem_12__2_}
C {devices/lab_pin.sym} 8309 150 0 0 {name=l142 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 8309 170 0 0 {name=l143 lab=_029_}
C {devices/lab_pin.sym} 8489 150 0 1 {name=l144 lab=mem_12__3_}
C {devices/lab_pin.sym} 8789 150 0 0 {name=l145 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 8789 170 0 0 {name=l146 lab=_030_}
C {devices/lab_pin.sym} 8969 150 0 1 {name=l147 lab=mem_12__4_}
C {devices/lab_pin.sym} 9269 150 0 0 {name=l148 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 9269 170 0 0 {name=l149 lab=_031_}
C {devices/lab_pin.sym} 9449 150 0 1 {name=l150 lab=mem_12__5_}
C {devices/lab_pin.sym} 9749 150 0 0 {name=l151 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 9749 170 0 0 {name=l152 lab=_032_}
C {devices/lab_pin.sym} 9929 150 0 1 {name=l153 lab=mem_12__6_}
C {devices/lab_pin.sym} 10229 150 0 0 {name=l154 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 10229 170 0 0 {name=l155 lab=_033_}
C {devices/lab_pin.sym} 10409 150 0 1 {name=l156 lab=mem_12__7_}
C {devices/lab_pin.sym} 10709 150 0 0 {name=l157 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 10709 170 0 0 {name=l158 lab=_034_}
C {devices/lab_pin.sym} 10889 150 0 1 {name=l159 lab=mem_13__0_}
C {devices/lab_pin.sym} 11189 150 0 0 {name=l160 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 11189 170 0 0 {name=l161 lab=_035_}
C {devices/lab_pin.sym} 11369 150 0 1 {name=l162 lab=mem_13__1_}
C {devices/lab_pin.sym} 11669 150 0 0 {name=l163 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 11669 170 0 0 {name=l164 lab=_036_}
C {devices/lab_pin.sym} 11849 150 0 1 {name=l165 lab=mem_13__2_}
C {devices/lab_pin.sym} 149 290 0 0 {name=l166 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 149 310 0 0 {name=l167 lab=_037_}
C {devices/lab_pin.sym} 329 290 0 1 {name=l168 lab=mem_13__3_}
C {devices/lab_pin.sym} 629 290 0 0 {name=l169 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 629 310 0 0 {name=l170 lab=_038_}
C {devices/lab_pin.sym} 809 290 0 1 {name=l171 lab=mem_13__4_}
C {devices/lab_pin.sym} 1109 290 0 0 {name=l172 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 1109 310 0 0 {name=l173 lab=_039_}
C {devices/lab_pin.sym} 1289 290 0 1 {name=l174 lab=mem_13__5_}
C {devices/lab_pin.sym} 1589 290 0 0 {name=l175 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 1589 310 0 0 {name=l176 lab=_040_}
C {devices/lab_pin.sym} 1769 290 0 1 {name=l177 lab=mem_13__6_}
C {devices/lab_pin.sym} 2069 290 0 0 {name=l178 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 2069 310 0 0 {name=l179 lab=_041_}
C {devices/lab_pin.sym} 2249 290 0 1 {name=l180 lab=mem_13__7_}
C {devices/lab_pin.sym} 2549 290 0 0 {name=l181 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 2549 310 0 0 {name=l182 lab=_042_}
C {devices/lab_pin.sym} 2729 290 0 1 {name=l183 lab=mem_14__0_}
C {devices/lab_pin.sym} 3029 290 0 0 {name=l184 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 3029 310 0 0 {name=l185 lab=_043_}
C {devices/lab_pin.sym} 3209 290 0 1 {name=l186 lab=mem_14__1_}
C {devices/lab_pin.sym} 3509 290 0 0 {name=l187 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 3509 310 0 0 {name=l188 lab=_044_}
C {devices/lab_pin.sym} 3689 290 0 1 {name=l189 lab=mem_14__2_}
C {devices/lab_pin.sym} 3989 290 0 0 {name=l190 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 3989 310 0 0 {name=l191 lab=_045_}
C {devices/lab_pin.sym} 4169 290 0 1 {name=l192 lab=mem_14__3_}
C {devices/lab_pin.sym} 4469 290 0 0 {name=l193 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 4469 310 0 0 {name=l194 lab=_046_}
C {devices/lab_pin.sym} 4649 290 0 1 {name=l195 lab=mem_14__4_}
C {devices/lab_pin.sym} 4949 290 0 0 {name=l196 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 4949 310 0 0 {name=l197 lab=_047_}
C {devices/lab_pin.sym} 5129 290 0 1 {name=l198 lab=mem_14__5_}
C {devices/lab_pin.sym} 5429 290 0 0 {name=l199 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 5429 310 0 0 {name=l200 lab=_048_}
C {devices/lab_pin.sym} 5609 290 0 1 {name=l201 lab=mem_14__6_}
C {devices/lab_pin.sym} 5909 290 0 0 {name=l202 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 5909 310 0 0 {name=l203 lab=_049_}
C {devices/lab_pin.sym} 6089 290 0 1 {name=l204 lab=mem_14__7_}
C {devices/lab_pin.sym} 6389 290 0 0 {name=l205 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 6389 310 0 0 {name=l206 lab=_050_}
C {devices/lab_pin.sym} 6569 290 0 1 {name=l207 lab=mem_15__0_}
C {devices/lab_pin.sym} 6869 290 0 0 {name=l208 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 6869 310 0 0 {name=l209 lab=_051_}
C {devices/lab_pin.sym} 7049 290 0 1 {name=l210 lab=mem_15__1_}
C {devices/lab_pin.sym} 7349 290 0 0 {name=l211 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 7349 310 0 0 {name=l212 lab=_052_}
C {devices/lab_pin.sym} 7529 290 0 1 {name=l213 lab=mem_15__2_}
C {devices/lab_pin.sym} 7829 290 0 0 {name=l214 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 7829 310 0 0 {name=l215 lab=_053_}
C {devices/lab_pin.sym} 8009 290 0 1 {name=l216 lab=mem_15__3_}
C {devices/lab_pin.sym} 8309 290 0 0 {name=l217 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 8309 310 0 0 {name=l218 lab=_054_}
C {devices/lab_pin.sym} 8489 290 0 1 {name=l219 lab=mem_15__4_}
C {devices/lab_pin.sym} 8789 290 0 0 {name=l220 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 8789 310 0 0 {name=l221 lab=_055_}
C {devices/lab_pin.sym} 8969 290 0 1 {name=l222 lab=mem_15__5_}
C {devices/lab_pin.sym} 9269 290 0 0 {name=l223 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 9269 310 0 0 {name=l224 lab=_056_}
C {devices/lab_pin.sym} 9449 290 0 1 {name=l225 lab=mem_15__6_}
C {devices/lab_pin.sym} 9749 290 0 0 {name=l226 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 9749 310 0 0 {name=l227 lab=_057_}
C {devices/lab_pin.sym} 9929 290 0 1 {name=l228 lab=mem_15__7_}
C {devices/lab_pin.sym} 10229 290 0 0 {name=l229 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 10229 310 0 0 {name=l230 lab=_058_}
C {devices/lab_pin.sym} 10409 290 0 1 {name=l231 lab=mem_1__0_}
C {devices/lab_pin.sym} 10709 290 0 0 {name=l232 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 10709 310 0 0 {name=l233 lab=_059_}
C {devices/lab_pin.sym} 10889 290 0 1 {name=l234 lab=mem_1__1_}
C {devices/lab_pin.sym} 11189 290 0 0 {name=l235 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 11189 310 0 0 {name=l236 lab=_060_}
C {devices/lab_pin.sym} 11369 290 0 1 {name=l237 lab=mem_1__2_}
C {devices/lab_pin.sym} 11669 290 0 0 {name=l238 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 11669 310 0 0 {name=l239 lab=_061_}
C {devices/lab_pin.sym} 11849 290 0 1 {name=l240 lab=mem_1__3_}
C {devices/lab_pin.sym} 149 430 0 0 {name=l241 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 149 450 0 0 {name=l242 lab=_062_}
C {devices/lab_pin.sym} 329 430 0 1 {name=l243 lab=mem_1__4_}
C {devices/lab_pin.sym} 629 430 0 0 {name=l244 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 629 450 0 0 {name=l245 lab=_063_}
C {devices/lab_pin.sym} 809 430 0 1 {name=l246 lab=mem_1__5_}
C {devices/lab_pin.sym} 1109 430 0 0 {name=l247 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 1109 450 0 0 {name=l248 lab=_064_}
C {devices/lab_pin.sym} 1289 430 0 1 {name=l249 lab=mem_1__6_}
C {devices/lab_pin.sym} 1589 430 0 0 {name=l250 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 1589 450 0 0 {name=l251 lab=_065_}
C {devices/lab_pin.sym} 1769 430 0 1 {name=l252 lab=mem_1__7_}
C {devices/lab_pin.sym} 2069 430 0 0 {name=l253 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 2069 450 0 0 {name=l254 lab=_066_}
C {devices/lab_pin.sym} 2249 430 0 1 {name=l255 lab=mem_2__0_}
C {devices/lab_pin.sym} 2549 430 0 0 {name=l256 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 2549 450 0 0 {name=l257 lab=_067_}
C {devices/lab_pin.sym} 2729 430 0 1 {name=l258 lab=mem_2__1_}
C {devices/lab_pin.sym} 3029 430 0 0 {name=l259 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 3029 450 0 0 {name=l260 lab=_068_}
C {devices/lab_pin.sym} 3209 430 0 1 {name=l261 lab=mem_2__2_}
C {devices/lab_pin.sym} 3509 430 0 0 {name=l262 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 3509 450 0 0 {name=l263 lab=_069_}
C {devices/lab_pin.sym} 3689 430 0 1 {name=l264 lab=mem_2__3_}
C {devices/lab_pin.sym} 3989 430 0 0 {name=l265 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 3989 450 0 0 {name=l266 lab=_070_}
C {devices/lab_pin.sym} 4169 430 0 1 {name=l267 lab=mem_2__4_}
C {devices/lab_pin.sym} 4469 430 0 0 {name=l268 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 4469 450 0 0 {name=l269 lab=_071_}
C {devices/lab_pin.sym} 4649 430 0 1 {name=l270 lab=mem_2__5_}
C {devices/lab_pin.sym} 4949 430 0 0 {name=l271 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 4949 450 0 0 {name=l272 lab=_072_}
C {devices/lab_pin.sym} 5129 430 0 1 {name=l273 lab=mem_2__6_}
C {devices/lab_pin.sym} 5429 430 0 0 {name=l274 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 5429 450 0 0 {name=l275 lab=_073_}
C {devices/lab_pin.sym} 5609 430 0 1 {name=l276 lab=mem_2__7_}
C {devices/lab_pin.sym} 5909 430 0 0 {name=l277 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 5909 450 0 0 {name=l278 lab=_074_}
C {devices/lab_pin.sym} 6089 430 0 1 {name=l279 lab=mem_3__0_}
C {devices/lab_pin.sym} 6389 430 0 0 {name=l280 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 6389 450 0 0 {name=l281 lab=_075_}
C {devices/lab_pin.sym} 6569 430 0 1 {name=l282 lab=mem_3__1_}
C {devices/lab_pin.sym} 6869 430 0 0 {name=l283 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 6869 450 0 0 {name=l284 lab=_076_}
C {devices/lab_pin.sym} 7049 430 0 1 {name=l285 lab=mem_3__2_}
C {devices/lab_pin.sym} 7349 430 0 0 {name=l286 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 7349 450 0 0 {name=l287 lab=_077_}
C {devices/lab_pin.sym} 7529 430 0 1 {name=l288 lab=mem_3__3_}
C {devices/lab_pin.sym} 7829 430 0 0 {name=l289 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 7829 450 0 0 {name=l290 lab=_078_}
C {devices/lab_pin.sym} 8009 430 0 1 {name=l291 lab=mem_3__4_}
C {devices/lab_pin.sym} 8309 430 0 0 {name=l292 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 8309 450 0 0 {name=l293 lab=_079_}
C {devices/lab_pin.sym} 8489 430 0 1 {name=l294 lab=mem_3__5_}
C {devices/lab_pin.sym} 8789 430 0 0 {name=l295 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 8789 450 0 0 {name=l296 lab=_080_}
C {devices/lab_pin.sym} 8969 430 0 1 {name=l297 lab=mem_3__6_}
C {devices/lab_pin.sym} 9269 430 0 0 {name=l298 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 9269 450 0 0 {name=l299 lab=_081_}
C {devices/lab_pin.sym} 9449 430 0 1 {name=l300 lab=mem_3__7_}
C {devices/lab_pin.sym} 9749 430 0 0 {name=l301 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 9749 450 0 0 {name=l302 lab=_082_}
C {devices/lab_pin.sym} 9929 430 0 1 {name=l303 lab=mem_4__0_}
C {devices/lab_pin.sym} 10229 430 0 0 {name=l304 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 10229 450 0 0 {name=l305 lab=_083_}
C {devices/lab_pin.sym} 10409 430 0 1 {name=l306 lab=mem_4__1_}
C {devices/lab_pin.sym} 10709 430 0 0 {name=l307 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 10709 450 0 0 {name=l308 lab=_084_}
C {devices/lab_pin.sym} 10889 430 0 1 {name=l309 lab=mem_4__2_}
C {devices/lab_pin.sym} 11189 430 0 0 {name=l310 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 11189 450 0 0 {name=l311 lab=_085_}
C {devices/lab_pin.sym} 11369 430 0 1 {name=l312 lab=mem_4__3_}
C {devices/lab_pin.sym} 11669 430 0 0 {name=l313 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 11669 450 0 0 {name=l314 lab=_086_}
C {devices/lab_pin.sym} 11849 430 0 1 {name=l315 lab=mem_4__4_}
C {devices/lab_pin.sym} 149 570 0 0 {name=l316 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 149 590 0 0 {name=l317 lab=_087_}
C {devices/lab_pin.sym} 329 570 0 1 {name=l318 lab=mem_4__5_}
C {devices/lab_pin.sym} 629 570 0 0 {name=l319 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 629 590 0 0 {name=l320 lab=_088_}
C {devices/lab_pin.sym} 809 570 0 1 {name=l321 lab=mem_4__6_}
C {devices/lab_pin.sym} 1109 570 0 0 {name=l322 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 1109 590 0 0 {name=l323 lab=_089_}
C {devices/lab_pin.sym} 1289 570 0 1 {name=l324 lab=mem_4__7_}
C {devices/lab_pin.sym} 1589 570 0 0 {name=l325 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 1589 590 0 0 {name=l326 lab=_090_}
C {devices/lab_pin.sym} 1769 570 0 1 {name=l327 lab=mem_5__0_}
C {devices/lab_pin.sym} 2069 570 0 0 {name=l328 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 2069 590 0 0 {name=l329 lab=_091_}
C {devices/lab_pin.sym} 2249 570 0 1 {name=l330 lab=mem_5__1_}
C {devices/lab_pin.sym} 2549 570 0 0 {name=l331 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 2549 590 0 0 {name=l332 lab=_092_}
C {devices/lab_pin.sym} 2729 570 0 1 {name=l333 lab=mem_5__2_}
C {devices/lab_pin.sym} 3029 570 0 0 {name=l334 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 3029 590 0 0 {name=l335 lab=_093_}
C {devices/lab_pin.sym} 3209 570 0 1 {name=l336 lab=mem_5__3_}
C {devices/lab_pin.sym} 3509 570 0 0 {name=l337 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 3509 590 0 0 {name=l338 lab=_094_}
C {devices/lab_pin.sym} 3689 570 0 1 {name=l339 lab=mem_5__4_}
C {devices/lab_pin.sym} 3989 570 0 0 {name=l340 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 3989 590 0 0 {name=l341 lab=_095_}
C {devices/lab_pin.sym} 4169 570 0 1 {name=l342 lab=mem_5__5_}
C {devices/lab_pin.sym} 4469 570 0 0 {name=l343 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 4469 590 0 0 {name=l344 lab=_096_}
C {devices/lab_pin.sym} 4649 570 0 1 {name=l345 lab=mem_5__6_}
C {devices/lab_pin.sym} 4949 570 0 0 {name=l346 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 4949 590 0 0 {name=l347 lab=_097_}
C {devices/lab_pin.sym} 5129 570 0 1 {name=l348 lab=mem_5__7_}
C {devices/lab_pin.sym} 5429 570 0 0 {name=l349 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 5429 590 0 0 {name=l350 lab=_098_}
C {devices/lab_pin.sym} 5609 570 0 1 {name=l351 lab=mem_6__0_}
C {devices/lab_pin.sym} 5909 570 0 0 {name=l352 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 5909 590 0 0 {name=l353 lab=_099_}
C {devices/lab_pin.sym} 6089 570 0 1 {name=l354 lab=mem_6__1_}
C {devices/lab_pin.sym} 6389 570 0 0 {name=l355 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 6389 590 0 0 {name=l356 lab=_100_}
C {devices/lab_pin.sym} 6569 570 0 1 {name=l357 lab=mem_6__2_}
C {devices/lab_pin.sym} 6869 570 0 0 {name=l358 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 6869 590 0 0 {name=l359 lab=_101_}
C {devices/lab_pin.sym} 7049 570 0 1 {name=l360 lab=mem_6__3_}
C {devices/lab_pin.sym} 7349 570 0 0 {name=l361 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 7349 590 0 0 {name=l362 lab=_102_}
C {devices/lab_pin.sym} 7529 570 0 1 {name=l363 lab=mem_6__4_}
C {devices/lab_pin.sym} 7829 570 0 0 {name=l364 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 7829 590 0 0 {name=l365 lab=_103_}
C {devices/lab_pin.sym} 8009 570 0 1 {name=l366 lab=mem_6__5_}
C {devices/lab_pin.sym} 8309 570 0 0 {name=l367 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 8309 590 0 0 {name=l368 lab=_104_}
C {devices/lab_pin.sym} 8489 570 0 1 {name=l369 lab=mem_6__6_}
C {devices/lab_pin.sym} 8789 570 0 0 {name=l370 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 8789 590 0 0 {name=l371 lab=_105_}
C {devices/lab_pin.sym} 8969 570 0 1 {name=l372 lab=mem_6__7_}
C {devices/lab_pin.sym} 9269 570 0 0 {name=l373 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 9269 590 0 0 {name=l374 lab=_106_}
C {devices/lab_pin.sym} 9449 570 0 1 {name=l375 lab=mem_7__0_}
C {devices/lab_pin.sym} 9749 570 0 0 {name=l376 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 9749 590 0 0 {name=l377 lab=_107_}
C {devices/lab_pin.sym} 9929 570 0 1 {name=l378 lab=mem_7__1_}
C {devices/lab_pin.sym} 10229 570 0 0 {name=l379 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 10229 590 0 0 {name=l380 lab=_108_}
C {devices/lab_pin.sym} 10409 570 0 1 {name=l381 lab=mem_7__2_}
C {devices/lab_pin.sym} 10709 570 0 0 {name=l382 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 10709 590 0 0 {name=l383 lab=_109_}
C {devices/lab_pin.sym} 10889 570 0 1 {name=l384 lab=mem_7__3_}
C {devices/lab_pin.sym} 11189 570 0 0 {name=l385 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 11189 590 0 0 {name=l386 lab=_110_}
C {devices/lab_pin.sym} 11369 570 0 1 {name=l387 lab=mem_7__4_}
C {devices/lab_pin.sym} 11669 570 0 0 {name=l388 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 11669 590 0 0 {name=l389 lab=_111_}
C {devices/lab_pin.sym} 11849 570 0 1 {name=l390 lab=mem_7__5_}
C {devices/lab_pin.sym} 149 710 0 0 {name=l391 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 149 730 0 0 {name=l392 lab=_112_}
C {devices/lab_pin.sym} 329 710 0 1 {name=l393 lab=mem_7__6_}
C {devices/lab_pin.sym} 629 710 0 0 {name=l394 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 629 730 0 0 {name=l395 lab=_113_}
C {devices/lab_pin.sym} 809 710 0 1 {name=l396 lab=mem_7__7_}
C {devices/lab_pin.sym} 1109 710 0 0 {name=l397 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 1109 730 0 0 {name=l398 lab=_114_}
C {devices/lab_pin.sym} 1289 710 0 1 {name=l399 lab=mem_8__0_}
C {devices/lab_pin.sym} 1589 710 0 0 {name=l400 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 1589 730 0 0 {name=l401 lab=_115_}
C {devices/lab_pin.sym} 1769 710 0 1 {name=l402 lab=mem_8__1_}
C {devices/lab_pin.sym} 2069 710 0 0 {name=l403 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 2069 730 0 0 {name=l404 lab=_116_}
C {devices/lab_pin.sym} 2249 710 0 1 {name=l405 lab=mem_8__2_}
C {devices/lab_pin.sym} 2549 710 0 0 {name=l406 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 2549 730 0 0 {name=l407 lab=_117_}
C {devices/lab_pin.sym} 2729 710 0 1 {name=l408 lab=mem_8__3_}
C {devices/lab_pin.sym} 3029 710 0 0 {name=l409 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 3029 730 0 0 {name=l410 lab=_118_}
C {devices/lab_pin.sym} 3209 710 0 1 {name=l411 lab=mem_8__4_}
C {devices/lab_pin.sym} 3509 710 0 0 {name=l412 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 3509 730 0 0 {name=l413 lab=_119_}
C {devices/lab_pin.sym} 3689 710 0 1 {name=l414 lab=mem_8__5_}
C {devices/lab_pin.sym} 3989 710 0 0 {name=l415 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 3989 730 0 0 {name=l416 lab=_120_}
C {devices/lab_pin.sym} 4169 710 0 1 {name=l417 lab=mem_8__6_}
C {devices/lab_pin.sym} 4469 710 0 0 {name=l418 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 4469 730 0 0 {name=l419 lab=_121_}
C {devices/lab_pin.sym} 4649 710 0 1 {name=l420 lab=mem_8__7_}
C {devices/lab_pin.sym} 4949 710 0 0 {name=l421 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 4949 730 0 0 {name=l422 lab=_122_}
C {devices/lab_pin.sym} 5129 710 0 1 {name=l423 lab=mem_9__0_}
C {devices/lab_pin.sym} 5429 710 0 0 {name=l424 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 5429 730 0 0 {name=l425 lab=_123_}
C {devices/lab_pin.sym} 5609 710 0 1 {name=l426 lab=mem_9__1_}
C {devices/lab_pin.sym} 5909 710 0 0 {name=l427 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 5909 730 0 0 {name=l428 lab=_124_}
C {devices/lab_pin.sym} 6089 710 0 1 {name=l429 lab=mem_9__2_}
C {devices/lab_pin.sym} 6389 710 0 0 {name=l430 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 6389 730 0 0 {name=l431 lab=_125_}
C {devices/lab_pin.sym} 6569 710 0 1 {name=l432 lab=mem_9__3_}
C {devices/lab_pin.sym} 6869 710 0 0 {name=l433 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 6869 730 0 0 {name=l434 lab=_126_}
C {devices/lab_pin.sym} 7049 710 0 1 {name=l435 lab=mem_9__4_}
C {devices/lab_pin.sym} 7349 710 0 0 {name=l436 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 7349 730 0 0 {name=l437 lab=_127_}
C {devices/lab_pin.sym} 7529 710 0 1 {name=l438 lab=mem_9__5_}
C {devices/lab_pin.sym} 7829 710 0 0 {name=l439 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 7829 730 0 0 {name=l440 lab=_128_}
C {devices/lab_pin.sym} 8009 710 0 1 {name=l441 lab=mem_9__6_}
C {devices/lab_pin.sym} 8309 710 0 0 {name=l442 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 8309 730 0 0 {name=l443 lab=_129_}
C {devices/lab_pin.sym} 8489 710 0 1 {name=l444 lab=mem_9__7_}
C {devices/lab_pin.sym} 149 1020 0 0 {name=l445 lab=net32}
C {devices/lab_pin.sym} 229 1020 0 1 {name=l446 lab=net33}
C {devices/lab_pin.sym} 629 1020 0 0 {name=l447 lab=net37}
C {devices/lab_pin.sym} 709 1020 0 1 {name=l448 lab=net38}
C {devices/lab_pin.sym} 1109 1020 0 0 {name=l449 lab=net39}
C {devices/lab_pin.sym} 1189 1020 0 1 {name=l450 lab=net40}
C {devices/lab_pin.sym} 1589 1020 0 0 {name=l451 lab=net53}
C {devices/lab_pin.sym} 1669 1020 0 1 {name=l452 lab=net54}
C {devices/lab_pin.sym} 2069 1020 0 0 {name=l453 lab=net76}
C {devices/lab_pin.sym} 2149 1020 0 1 {name=l454 lab=net77}
C {devices/lab_pin.sym} 2549 1020 0 0 {name=l455 lab=net51}
C {devices/lab_pin.sym} 2629 1020 0 1 {name=l456 lab=net52}
C {devices/lab_pin.sym} 3029 1020 0 0 {name=l457 lab=net74}
C {devices/lab_pin.sym} 3109 1020 0 1 {name=l458 lab=net75}
C {devices/lab_pin.sym} 3509 1020 0 0 {name=l459 lab=_152_}
C {devices/lab_pin.sym} 3589 1020 0 1 {name=l460 lab=net57}
C {devices/lab_pin.sym} 3989 1020 0 0 {name=l461 lab=rptr_2_}
C {devices/lab_pin.sym} 4069 1020 0 1 {name=l462 lab=net60}
C {devices/lab_pin.sym} 4469 1020 0 0 {name=l463 lab=rptr_2_}
C {devices/lab_pin.sym} 4549 1020 0 1 {name=l464 lab=net61}
C {devices/lab_pin.sym} 4949 1020 0 0 {name=l465 lab=net5}
C {devices/lab_pin.sym} 5029 1020 0 1 {name=l466 lab=net70}
C {devices/lab_pin.sym} 5429 1020 0 0 {name=l467 lab=net4}
C {devices/lab_pin.sym} 5509 1020 0 1 {name=l468 lab=net72}
C {devices/lab_pin.sym} 5909 1020 0 0 {name=l469 lab=net11}
C {devices/lab_pin.sym} 5989 1020 0 1 {name=l470 lab=net78}
C {devices/lab_pin.sym} 6389 1020 0 0 {name=l471 lab=net30}
C {devices/lab_pin.sym} 6469 1020 0 1 {name=l472 lab=net31}
C {devices/lab_pin.sym} 6869 1020 0 0 {name=l473 lab=net44}
C {devices/lab_pin.sym} 6949 1020 0 1 {name=l474 lab=net45}
C {devices/lab_pin.sym} 7349 1020 0 0 {name=l475 lab=net13}
C {devices/lab_pin.sym} 7429 1020 0 1 {name=l476 lab=count[0]}
C {devices/lab_pin.sym} 7829 1020 0 0 {name=l477 lab=net14}
C {devices/lab_pin.sym} 7909 1020 0 1 {name=l478 lab=count[1]}
C {devices/lab_pin.sym} 8309 1020 0 0 {name=l479 lab=net15}
C {devices/lab_pin.sym} 8389 1020 0 1 {name=l480 lab=count[2]}
C {devices/lab_pin.sym} 8789 1020 0 0 {name=l481 lab=net16}
C {devices/lab_pin.sym} 8869 1020 0 1 {name=l482 lab=count[3]}
C {devices/lab_pin.sym} 9269 1020 0 0 {name=l483 lab=net17}
C {devices/lab_pin.sym} 9349 1020 0 1 {name=l484 lab=count[4]}
C {devices/lab_pin.sym} 9749 1020 0 0 {name=l485 lab=net18}
C {devices/lab_pin.sym} 9829 1020 0 1 {name=l486 lab=empty}
C {devices/lab_pin.sym} 10229 1020 0 0 {name=l487 lab=net19}
C {devices/lab_pin.sym} 10309 1020 0 1 {name=l488 lab=full}
C {devices/lab_pin.sym} 10709 1020 0 0 {name=l489 lab=net20}
C {devices/lab_pin.sym} 10789 1020 0 1 {name=l490 lab=overflow}
C {devices/lab_pin.sym} 11189 1020 0 0 {name=l491 lab=net21}
C {devices/lab_pin.sym} 11269 1020 0 1 {name=l492 lab=rdata[0]}
C {devices/lab_pin.sym} 11669 1020 0 0 {name=l493 lab=net22}
C {devices/lab_pin.sym} 11749 1020 0 1 {name=l494 lab=rdata[1]}
C {devices/lab_pin.sym} 149 1140 0 0 {name=l495 lab=net23}
C {devices/lab_pin.sym} 229 1140 0 1 {name=l496 lab=rdata[2]}
C {devices/lab_pin.sym} 629 1140 0 0 {name=l497 lab=net24}
C {devices/lab_pin.sym} 709 1140 0 1 {name=l498 lab=rdata[3]}
C {devices/lab_pin.sym} 1109 1140 0 0 {name=l499 lab=net25}
C {devices/lab_pin.sym} 1189 1140 0 1 {name=l500 lab=rdata[4]}
C {devices/lab_pin.sym} 1589 1140 0 0 {name=l501 lab=net26}
C {devices/lab_pin.sym} 1669 1140 0 1 {name=l502 lab=rdata[5]}
C {devices/lab_pin.sym} 2069 1140 0 0 {name=l503 lab=net27}
C {devices/lab_pin.sym} 2149 1140 0 1 {name=l504 lab=rdata[6]}
C {devices/lab_pin.sym} 2549 1140 0 0 {name=l505 lab=net28}
C {devices/lab_pin.sym} 2629 1140 0 1 {name=l506 lab=rdata[7]}
C {devices/lab_pin.sym} 3029 1140 0 0 {name=l507 lab=net29}
C {devices/lab_pin.sym} 3109 1140 0 1 {name=l508 lab=underflow}
C {devices/lab_pin.sym} 3509 1140 0 0 {name=l509 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 3589 1140 0 1 {name=l510 lab=nc_clkload0_X}
C {devices/lab_pin.sym} 3989 1140 0 0 {name=l511 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 4069 1140 0 1 {name=l512 lab=nc_clkload1_X}
C {devices/lab_pin.sym} 4469 1140 0 0 {name=l513 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 4549 1140 0 1 {name=l514 lab=nc_clkload2_X}
C {devices/lab_pin.sym} 4949 1140 0 0 {name=l515 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 5029 1140 0 1 {name=l516 lab=nc_clkload3_X}
C {devices/lab_pin.sym} 5429 1140 0 0 {name=l517 lab=net34}
C {devices/lab_pin.sym} 5509 1140 0 1 {name=l518 lab=net35}
C {devices/lab_pin.sym} 5909 1140 0 0 {name=l519 lab=net55}
C {devices/lab_pin.sym} 5989 1140 0 1 {name=l520 lab=net56}
C {devices/lab_pin.sym} 6389 1140 0 0 {name=l521 lab=net41}
C {devices/lab_pin.sym} 6469 1140 0 1 {name=l522 lab=net42}
C {devices/lab_pin.sym} 6869 1140 0 0 {name=l523 lab=net46}
C {devices/lab_pin.sym} 6949 1140 0 1 {name=l524 lab=net47}
C {devices/lab_pin.sym} 7349 1140 0 0 {name=l525 lab=net48}
C {devices/lab_pin.sym} 7429 1140 0 1 {name=l526 lab=net49}
C {devices/lab_pin.sym} 7829 1140 0 0 {name=l527 lab=net82}
C {devices/lab_pin.sym} 7909 1140 0 1 {name=l528 lab=net83}
C {devices/lab_pin.sym} 8309 1140 0 0 {name=l529 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8389 1140 0 1 {name=l530 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 8789 1140 0 0 {name=l531 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8869 1140 0 1 {name=l532 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 9269 1140 0 0 {name=l533 lab=clknet_0_clk}
C {devices/lab_pin.sym} 9349 1140 0 1 {name=l534 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 9749 1140 0 0 {name=l535 lab=clknet_0_clk}
C {devices/lab_pin.sym} 9829 1140 0 1 {name=l536 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 10229 1140 0 0 {name=l537 lab=clknet_0_clk}
C {devices/lab_pin.sym} 10309 1140 0 1 {name=l538 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 10709 1140 0 0 {name=l539 lab=clknet_0_clk}
C {devices/lab_pin.sym} 10789 1140 0 1 {name=l540 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 11189 1140 0 0 {name=l541 lab=clknet_0_clk}
C {devices/lab_pin.sym} 11269 1140 0 1 {name=l542 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 11669 1140 0 0 {name=l543 lab=clknet_0_clk}
C {devices/lab_pin.sym} 11749 1140 0 1 {name=l544 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 149 1260 0 0 {name=l545 lab=clknet_0_clk}
C {devices/lab_pin.sym} 229 1260 0 1 {name=l546 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 629 1260 0 0 {name=l547 lab=clknet_0_clk}
C {devices/lab_pin.sym} 709 1260 0 1 {name=l548 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 1109 1260 0 0 {name=l549 lab=clknet_0_clk}
C {devices/lab_pin.sym} 1189 1260 0 1 {name=l550 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 1589 1260 0 0 {name=l551 lab=clknet_0_clk}
C {devices/lab_pin.sym} 1669 1260 0 1 {name=l552 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 2069 1260 0 0 {name=l553 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2149 1260 0 1 {name=l554 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 2549 1260 0 0 {name=l555 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2629 1260 0 1 {name=l556 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 3029 1260 0 0 {name=l557 lab=clknet_0_clk}
C {devices/lab_pin.sym} 3109 1260 0 1 {name=l558 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 3509 1260 0 0 {name=l559 lab=clknet_0_clk}
C {devices/lab_pin.sym} 3589 1260 0 1 {name=l560 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 3989 1260 0 0 {name=l561 lab=clk}
C {devices/lab_pin.sym} 4069 1260 0 1 {name=l562 lab=clknet_0_clk}
C {devices/lab_pin.sym} 4469 1260 0 0 {name=l563 lab=net36}
C {devices/lab_pin.sym} 4549 1260 0 1 {name=l564 lab=net30}
C {devices/lab_pin.sym} 4949 1260 0 0 {name=l565 lab=net36}
C {devices/lab_pin.sym} 5029 1260 0 1 {name=l566 lab=net32}
C {devices/lab_pin.sym} 5429 1260 0 0 {name=l567 lab=net36}
C {devices/lab_pin.sym} 5509 1260 0 1 {name=l568 lab=net34}
C {devices/lab_pin.sym} 5909 1260 0 0 {name=l569 lab=_155_}
C {devices/lab_pin.sym} 5989 1260 0 1 {name=l570 lab=net36}
C {devices/lab_pin.sym} 6389 1260 0 0 {name=l571 lab=net39}
C {devices/lab_pin.sym} 6469 1260 0 1 {name=l572 lab=net37}
C {devices/lab_pin.sym} 6869 1260 0 0 {name=l573 lab=_154_}
C {devices/lab_pin.sym} 6949 1260 0 1 {name=l574 lab=net39}
C {devices/lab_pin.sym} 7349 1260 0 0 {name=l575 lab=_154_}
C {devices/lab_pin.sym} 7429 1260 0 1 {name=l576 lab=net41}
C {devices/lab_pin.sym} 7829 1260 0 0 {name=l577 lab=_154_}
C {devices/lab_pin.sym} 7909 1260 0 1 {name=l578 lab=net43}
C {devices/lab_pin.sym} 8309 1260 0 0 {name=l579 lab=net47}
C {devices/lab_pin.sym} 8389 1260 0 1 {name=l580 lab=net44}
C {devices/lab_pin.sym} 8789 1260 0 0 {name=l581 lab=net50}
C {devices/lab_pin.sym} 8869 1260 0 1 {name=l582 lab=net46}
C {devices/lab_pin.sym} 9269 1260 0 0 {name=l583 lab=net50}
C {devices/lab_pin.sym} 9349 1260 0 1 {name=l584 lab=net48}
C {devices/lab_pin.sym} 9749 1260 0 0 {name=l585 lab=_153_}
C {devices/lab_pin.sym} 9829 1260 0 1 {name=l586 lab=net50}
C {devices/lab_pin.sym} 10229 1260 0 0 {name=l587 lab=net57}
C {devices/lab_pin.sym} 10309 1260 0 1 {name=l588 lab=net51}
C {devices/lab_pin.sym} 10709 1260 0 0 {name=l589 lab=net57}
C {devices/lab_pin.sym} 10789 1260 0 1 {name=l590 lab=net53}
C {devices/lab_pin.sym} 11189 1260 0 0 {name=l591 lab=net57}
C {devices/lab_pin.sym} 11269 1260 0 1 {name=l592 lab=net55}
C {devices/lab_pin.sym} 11669 1260 0 0 {name=l593 lab=net9}
C {devices/lab_pin.sym} 11749 1260 0 1 {name=l594 lab=net62}
C {devices/lab_pin.sym} 149 1380 0 0 {name=l595 lab=net9}
C {devices/lab_pin.sym} 229 1380 0 1 {name=l596 lab=net63}
C {devices/lab_pin.sym} 629 1380 0 0 {name=l597 lab=net8}
C {devices/lab_pin.sym} 709 1380 0 1 {name=l598 lab=net64}
C {devices/lab_pin.sym} 1109 1380 0 0 {name=l599 lab=net8}
C {devices/lab_pin.sym} 1189 1380 0 1 {name=l600 lab=net65}
C {devices/lab_pin.sym} 1589 1380 0 0 {name=l601 lab=net7}
C {devices/lab_pin.sym} 1669 1380 0 1 {name=l602 lab=net66}
C {devices/lab_pin.sym} 2069 1380 0 0 {name=l603 lab=net7}
C {devices/lab_pin.sym} 2149 1380 0 1 {name=l604 lab=net67}
C {devices/lab_pin.sym} 2549 1380 0 0 {name=l605 lab=net69}
C {devices/lab_pin.sym} 2629 1380 0 1 {name=l606 lab=net68}
C {devices/lab_pin.sym} 3029 1380 0 0 {name=l607 lab=net6}
C {devices/lab_pin.sym} 3109 1380 0 1 {name=l608 lab=net69}
C {devices/lab_pin.sym} 3509 1380 0 0 {name=l609 lab=net5}
C {devices/lab_pin.sym} 3589 1380 0 1 {name=l610 lab=net71}
C {devices/lab_pin.sym} 3989 1380 0 0 {name=l611 lab=net4}
C {devices/lab_pin.sym} 4069 1380 0 1 {name=l612 lab=net73}
C {devices/lab_pin.sym} 4469 1380 0 0 {name=l613 lab=net77}
C {devices/lab_pin.sym} 4549 1380 0 1 {name=l614 lab=net74}
C {devices/lab_pin.sym} 4949 1380 0 0 {name=l615 lab=net3}
C {devices/lab_pin.sym} 5029 1380 0 1 {name=l616 lab=net76}
C {devices/lab_pin.sym} 5429 1380 0 0 {name=l617 lab=net11}
C {devices/lab_pin.sym} 5509 1380 0 1 {name=l618 lab=net79}
C {devices/lab_pin.sym} 5909 1380 0 0 {name=l619 lab=net10}
C {devices/lab_pin.sym} 5989 1380 0 1 {name=l620 lab=net80}
C {devices/lab_pin.sym} 6389 1380 0 0 {name=l621 lab=net10}
C {devices/lab_pin.sym} 6469 1380 0 1 {name=l622 lab=net81}
C {devices/lab_pin.sym} 6869 1380 0 0 {name=l623 lab=net1}
C {devices/lab_pin.sym} 6949 1380 0 1 {name=l624 lab=net82}
C {devices/lab_pin.sym} 7349 1380 0 0 {name=l625 lab=mem_2__0_}
C {devices/lab_pin.sym} 7429 1380 0 1 {name=l626 lab=net84}
C {devices/lab_pin.sym} 7829 1380 0 0 {name=l627 lab=mem_12__5_}
C {devices/lab_pin.sym} 7909 1380 0 1 {name=l628 lab=net85}
C {devices/lab_pin.sym} 8309 1380 0 0 {name=l629 lab=mem_4__6_}
C {devices/lab_pin.sym} 8389 1380 0 1 {name=l630 lab=net86}
C {devices/lab_pin.sym} 8789 1380 0 0 {name=l631 lab=mem_7__4_}
C {devices/lab_pin.sym} 8869 1380 0 1 {name=l632 lab=net87}
C {devices/lab_pin.sym} 9269 1380 0 0 {name=l633 lab=mem_4__1_}
C {devices/lab_pin.sym} 9349 1380 0 1 {name=l634 lab=net88}
C {devices/lab_pin.sym} 9749 1380 0 0 {name=l635 lab=mem_10__5_}
C {devices/lab_pin.sym} 9829 1380 0 1 {name=l636 lab=net89}
C {devices/lab_pin.sym} 10229 1380 0 0 {name=l637 lab=mem_0__3_}
C {devices/lab_pin.sym} 10309 1380 0 1 {name=l638 lab=net90}
C {devices/lab_pin.sym} 10709 1380 0 0 {name=l639 lab=mem_2__7_}
C {devices/lab_pin.sym} 10789 1380 0 1 {name=l640 lab=net91}
C {devices/lab_pin.sym} 11189 1380 0 0 {name=l641 lab=mem_12__3_}
C {devices/lab_pin.sym} 11269 1380 0 1 {name=l642 lab=net92}
C {devices/lab_pin.sym} 11669 1380 0 0 {name=l643 lab=mem_2__1_}
C {devices/lab_pin.sym} 11749 1380 0 1 {name=l644 lab=net93}
C {devices/lab_pin.sym} 149 1500 0 0 {name=l645 lab=mem_12__2_}
C {devices/lab_pin.sym} 229 1500 0 1 {name=l646 lab=net94}
C {devices/lab_pin.sym} 629 1500 0 0 {name=l647 lab=mem_8__5_}
C {devices/lab_pin.sym} 709 1500 0 1 {name=l648 lab=net95}
C {devices/lab_pin.sym} 1109 1500 0 0 {name=l649 lab=mem_8__7_}
C {devices/lab_pin.sym} 1189 1500 0 1 {name=l650 lab=net96}
C {devices/lab_pin.sym} 1589 1500 0 0 {name=l651 lab=mem_8__4_}
C {devices/lab_pin.sym} 1669 1500 0 1 {name=l652 lab=net97}
C {devices/lab_pin.sym} 2069 1500 0 0 {name=l653 lab=mem_0__1_}
C {devices/lab_pin.sym} 2149 1500 0 1 {name=l654 lab=net98}
C {devices/lab_pin.sym} 2549 1500 0 0 {name=l655 lab=mem_4__2_}
C {devices/lab_pin.sym} 2629 1500 0 1 {name=l656 lab=net99}
C {devices/lab_pin.sym} 3029 1500 0 0 {name=l657 lab=mem_13__1_}
C {devices/lab_pin.sym} 3109 1500 0 1 {name=l658 lab=net100}
C {devices/lab_pin.sym} 3509 1500 0 0 {name=l659 lab=mem_8__2_}
C {devices/lab_pin.sym} 3589 1500 0 1 {name=l660 lab=net101}
C {devices/lab_pin.sym} 3989 1500 0 0 {name=l661 lab=mem_13__4_}
C {devices/lab_pin.sym} 4069 1500 0 1 {name=l662 lab=net102}
C {devices/lab_pin.sym} 4469 1500 0 0 {name=l663 lab=mem_3__2_}
C {devices/lab_pin.sym} 4549 1500 0 1 {name=l664 lab=net103}
C {devices/lab_pin.sym} 4949 1500 0 0 {name=l665 lab=mem_12__6_}
C {devices/lab_pin.sym} 5029 1500 0 1 {name=l666 lab=net104}
C {devices/lab_pin.sym} 5429 1500 0 0 {name=l667 lab=mem_14__1_}
C {devices/lab_pin.sym} 5509 1500 0 1 {name=l668 lab=net105}
C {devices/lab_pin.sym} 5909 1500 0 0 {name=l669 lab=mem_4__4_}
C {devices/lab_pin.sym} 5989 1500 0 1 {name=l670 lab=net106}
C {devices/lab_pin.sym} 6389 1500 0 0 {name=l671 lab=mem_12__7_}
C {devices/lab_pin.sym} 6469 1500 0 1 {name=l672 lab=net107}
C {devices/lab_pin.sym} 6869 1500 0 0 {name=l673 lab=mem_5__2_}
C {devices/lab_pin.sym} 6949 1500 0 1 {name=l674 lab=net108}
C {devices/lab_pin.sym} 7349 1500 0 0 {name=l675 lab=mem_0__5_}
C {devices/lab_pin.sym} 7429 1500 0 1 {name=l676 lab=net109}
C {devices/lab_pin.sym} 7829 1500 0 0 {name=l677 lab=mem_7__1_}
C {devices/lab_pin.sym} 7909 1500 0 1 {name=l678 lab=net110}
C {devices/lab_pin.sym} 8309 1500 0 0 {name=l679 lab=mem_11__7_}
C {devices/lab_pin.sym} 8389 1500 0 1 {name=l680 lab=net111}
C {devices/lab_pin.sym} 8789 1500 0 0 {name=l681 lab=mem_11__2_}
C {devices/lab_pin.sym} 8869 1500 0 1 {name=l682 lab=net112}
C {devices/lab_pin.sym} 9269 1500 0 0 {name=l683 lab=mem_13__6_}
C {devices/lab_pin.sym} 9349 1500 0 1 {name=l684 lab=net113}
C {devices/lab_pin.sym} 9749 1500 0 0 {name=l685 lab=mem_5__0_}
C {devices/lab_pin.sym} 9829 1500 0 1 {name=l686 lab=net114}
C {devices/lab_pin.sym} 10229 1500 0 0 {name=l687 lab=mem_5__4_}
C {devices/lab_pin.sym} 10309 1500 0 1 {name=l688 lab=net115}
C {devices/lab_pin.sym} 10709 1500 0 0 {name=l689 lab=mem_14__2_}
C {devices/lab_pin.sym} 10789 1500 0 1 {name=l690 lab=net116}
C {devices/lab_pin.sym} 11189 1500 0 0 {name=l691 lab=mem_9__6_}
C {devices/lab_pin.sym} 11269 1500 0 1 {name=l692 lab=net117}
C {devices/lab_pin.sym} 11669 1500 0 0 {name=l693 lab=mem_5__3_}
C {devices/lab_pin.sym} 11749 1500 0 1 {name=l694 lab=net118}
C {devices/lab_pin.sym} 149 1620 0 0 {name=l695 lab=mem_3__3_}
C {devices/lab_pin.sym} 229 1620 0 1 {name=l696 lab=net119}
C {devices/lab_pin.sym} 629 1620 0 0 {name=l697 lab=mem_0__7_}
C {devices/lab_pin.sym} 709 1620 0 1 {name=l698 lab=net120}
C {devices/lab_pin.sym} 1109 1620 0 0 {name=l699 lab=mem_12__1_}
C {devices/lab_pin.sym} 1189 1620 0 1 {name=l700 lab=net121}
C {devices/lab_pin.sym} 1589 1620 0 0 {name=l701 lab=mem_10__2_}
C {devices/lab_pin.sym} 1669 1620 0 1 {name=l702 lab=net122}
C {devices/lab_pin.sym} 2069 1620 0 0 {name=l703 lab=mem_3__0_}
C {devices/lab_pin.sym} 2149 1620 0 1 {name=l704 lab=net123}
C {devices/lab_pin.sym} 2549 1620 0 0 {name=l705 lab=mem_1__6_}
C {devices/lab_pin.sym} 2629 1620 0 1 {name=l706 lab=net124}
C {devices/lab_pin.sym} 3029 1620 0 0 {name=l707 lab=mem_3__1_}
C {devices/lab_pin.sym} 3109 1620 0 1 {name=l708 lab=net125}
C {devices/lab_pin.sym} 3509 1620 0 0 {name=l709 lab=mem_15__5_}
C {devices/lab_pin.sym} 3589 1620 0 1 {name=l710 lab=net126}
C {devices/lab_pin.sym} 3989 1620 0 0 {name=l711 lab=mem_3__6_}
C {devices/lab_pin.sym} 4069 1620 0 1 {name=l712 lab=net127}
C {devices/lab_pin.sym} 4469 1620 0 0 {name=l713 lab=mem_7__6_}
C {devices/lab_pin.sym} 4549 1620 0 1 {name=l714 lab=net128}
C {devices/lab_pin.sym} 4949 1620 0 0 {name=l715 lab=mem_5__1_}
C {devices/lab_pin.sym} 5029 1620 0 1 {name=l716 lab=net129}
C {devices/lab_pin.sym} 5429 1620 0 0 {name=l717 lab=mem_6__6_}
C {devices/lab_pin.sym} 5509 1620 0 1 {name=l718 lab=net130}
C {devices/lab_pin.sym} 5909 1620 0 0 {name=l719 lab=mem_0__0_}
C {devices/lab_pin.sym} 5989 1620 0 1 {name=l720 lab=net131}
C {devices/lab_pin.sym} 6389 1620 0 0 {name=l721 lab=mem_5__5_}
C {devices/lab_pin.sym} 6469 1620 0 1 {name=l722 lab=net132}
C {devices/lab_pin.sym} 6869 1620 0 0 {name=l723 lab=mem_14__0_}
C {devices/lab_pin.sym} 6949 1620 0 1 {name=l724 lab=net133}
C {devices/lab_pin.sym} 7349 1620 0 0 {name=l725 lab=mem_11__5_}
C {devices/lab_pin.sym} 7429 1620 0 1 {name=l726 lab=net134}
C {devices/lab_pin.sym} 7829 1620 0 0 {name=l727 lab=mem_3__4_}
C {devices/lab_pin.sym} 7909 1620 0 1 {name=l728 lab=net135}
C {devices/lab_pin.sym} 8309 1620 0 0 {name=l729 lab=mem_13__5_}
C {devices/lab_pin.sym} 8389 1620 0 1 {name=l730 lab=net136}
C {devices/lab_pin.sym} 8789 1620 0 0 {name=l731 lab=mem_6__0_}
C {devices/lab_pin.sym} 8869 1620 0 1 {name=l732 lab=net137}
C {devices/lab_pin.sym} 9269 1620 0 0 {name=l733 lab=mem_5__6_}
C {devices/lab_pin.sym} 9349 1620 0 1 {name=l734 lab=net138}
C {devices/lab_pin.sym} 9749 1620 0 0 {name=l735 lab=mem_6__7_}
C {devices/lab_pin.sym} 9829 1620 0 1 {name=l736 lab=net139}
C {devices/lab_pin.sym} 10229 1620 0 0 {name=l737 lab=mem_7__3_}
C {devices/lab_pin.sym} 10309 1620 0 1 {name=l738 lab=net140}
C {devices/lab_pin.sym} 10709 1620 0 0 {name=l739 lab=mem_12__4_}
C {devices/lab_pin.sym} 10789 1620 0 1 {name=l740 lab=net141}
C {devices/lab_pin.sym} 11189 1620 0 0 {name=l741 lab=mem_0__6_}
C {devices/lab_pin.sym} 11269 1620 0 1 {name=l742 lab=net142}
C {devices/lab_pin.sym} 11669 1620 0 0 {name=l743 lab=mem_0__2_}
C {devices/lab_pin.sym} 11749 1620 0 1 {name=l744 lab=net143}
C {devices/lab_pin.sym} 149 1740 0 0 {name=l745 lab=mem_9__1_}
C {devices/lab_pin.sym} 229 1740 0 1 {name=l746 lab=net144}
C {devices/lab_pin.sym} 629 1740 0 0 {name=l747 lab=mem_12__0_}
C {devices/lab_pin.sym} 709 1740 0 1 {name=l748 lab=net145}
C {devices/lab_pin.sym} 1109 1740 0 0 {name=l749 lab=mem_6__3_}
C {devices/lab_pin.sym} 1189 1740 0 1 {name=l750 lab=net146}
C {devices/lab_pin.sym} 1589 1740 0 0 {name=l751 lab=mem_6__4_}
C {devices/lab_pin.sym} 1669 1740 0 1 {name=l752 lab=net147}
C {devices/lab_pin.sym} 2069 1740 0 0 {name=l753 lab=mem_3__5_}
C {devices/lab_pin.sym} 2149 1740 0 1 {name=l754 lab=net148}
C {devices/lab_pin.sym} 2549 1740 0 0 {name=l755 lab=mem_10__7_}
C {devices/lab_pin.sym} 2629 1740 0 1 {name=l756 lab=net149}
C {devices/lab_pin.sym} 3029 1740 0 0 {name=l757 lab=mem_2__3_}
C {devices/lab_pin.sym} 3109 1740 0 1 {name=l758 lab=net150}
C {devices/lab_pin.sym} 3509 1740 0 0 {name=l759 lab=mem_14__4_}
C {devices/lab_pin.sym} 3589 1740 0 1 {name=l760 lab=net151}
C {devices/lab_pin.sym} 3989 1740 0 0 {name=l761 lab=mem_11__4_}
C {devices/lab_pin.sym} 4069 1740 0 1 {name=l762 lab=net152}
C {devices/lab_pin.sym} 4469 1740 0 0 {name=l763 lab=mem_15__4_}
C {devices/lab_pin.sym} 4549 1740 0 1 {name=l764 lab=net153}
C {devices/lab_pin.sym} 4949 1740 0 0 {name=l765 lab=mem_0__4_}
C {devices/lab_pin.sym} 5029 1740 0 1 {name=l766 lab=net154}
C {devices/lab_pin.sym} 5429 1740 0 0 {name=l767 lab=mem_1__7_}
C {devices/lab_pin.sym} 5509 1740 0 1 {name=l768 lab=net155}
C {devices/lab_pin.sym} 5909 1740 0 0 {name=l769 lab=mem_10__0_}
C {devices/lab_pin.sym} 5989 1740 0 1 {name=l770 lab=net156}
C {devices/lab_pin.sym} 6389 1740 0 0 {name=l771 lab=mem_9__0_}
C {devices/lab_pin.sym} 6469 1740 0 1 {name=l772 lab=net157}
C {devices/lab_pin.sym} 6869 1740 0 0 {name=l773 lab=mem_7__0_}
C {devices/lab_pin.sym} 6949 1740 0 1 {name=l774 lab=net158}
C {devices/lab_pin.sym} 7349 1740 0 0 {name=l775 lab=mem_11__3_}
C {devices/lab_pin.sym} 7429 1740 0 1 {name=l776 lab=net159}
C {devices/lab_pin.sym} 7829 1740 0 0 {name=l777 lab=mem_8__1_}
C {devices/lab_pin.sym} 7909 1740 0 1 {name=l778 lab=net160}
C {devices/lab_pin.sym} 8309 1740 0 0 {name=l779 lab=mem_9__5_}
C {devices/lab_pin.sym} 8389 1740 0 1 {name=l780 lab=net161}
C {devices/lab_pin.sym} 8789 1740 0 0 {name=l781 lab=mem_10__3_}
C {devices/lab_pin.sym} 8869 1740 0 1 {name=l782 lab=net162}
C {devices/lab_pin.sym} 9269 1740 0 0 {name=l783 lab=mem_8__6_}
C {devices/lab_pin.sym} 9349 1740 0 1 {name=l784 lab=net163}
C {devices/lab_pin.sym} 9749 1740 0 0 {name=l785 lab=mem_13__3_}
C {devices/lab_pin.sym} 9829 1740 0 1 {name=l786 lab=net164}
C {devices/lab_pin.sym} 10229 1740 0 0 {name=l787 lab=mem_6__2_}
C {devices/lab_pin.sym} 10309 1740 0 1 {name=l788 lab=net165}
C {devices/lab_pin.sym} 10709 1740 0 0 {name=l789 lab=mem_8__3_}
C {devices/lab_pin.sym} 10789 1740 0 1 {name=l790 lab=net166}
C {devices/lab_pin.sym} 11189 1740 0 0 {name=l791 lab=mem_2__5_}
C {devices/lab_pin.sym} 11269 1740 0 1 {name=l792 lab=net167}
C {devices/lab_pin.sym} 11669 1740 0 0 {name=l793 lab=mem_1__3_}
C {devices/lab_pin.sym} 11749 1740 0 1 {name=l794 lab=net168}
C {devices/lab_pin.sym} 149 1860 0 0 {name=l795 lab=mem_9__4_}
C {devices/lab_pin.sym} 229 1860 0 1 {name=l796 lab=net169}
C {devices/lab_pin.sym} 629 1860 0 0 {name=l797 lab=mem_13__0_}
C {devices/lab_pin.sym} 709 1860 0 1 {name=l798 lab=net170}
C {devices/lab_pin.sym} 1109 1860 0 0 {name=l799 lab=mem_4__0_}
C {devices/lab_pin.sym} 1189 1860 0 1 {name=l800 lab=net171}
C {devices/lab_pin.sym} 1589 1860 0 0 {name=l801 lab=mem_10__4_}
C {devices/lab_pin.sym} 1669 1860 0 1 {name=l802 lab=net172}
C {devices/lab_pin.sym} 2069 1860 0 0 {name=l803 lab=mem_15__2_}
C {devices/lab_pin.sym} 2149 1860 0 1 {name=l804 lab=net173}
C {devices/lab_pin.sym} 2549 1860 0 0 {name=l805 lab=mem_6__5_}
C {devices/lab_pin.sym} 2629 1860 0 1 {name=l806 lab=net174}
C {devices/lab_pin.sym} 3029 1860 0 0 {name=l807 lab=mem_1__0_}
C {devices/lab_pin.sym} 3109 1860 0 1 {name=l808 lab=net175}
C {devices/lab_pin.sym} 3509 1860 0 0 {name=l809 lab=mem_7__2_}
C {devices/lab_pin.sym} 3589 1860 0 1 {name=l810 lab=net176}
C {devices/lab_pin.sym} 3989 1860 0 0 {name=l811 lab=mem_13__7_}
C {devices/lab_pin.sym} 4069 1860 0 1 {name=l812 lab=net177}
C {devices/lab_pin.sym} 4469 1860 0 0 {name=l813 lab=mem_4__3_}
C {devices/lab_pin.sym} 4549 1860 0 1 {name=l814 lab=net178}
C {devices/lab_pin.sym} 4949 1860 0 0 {name=l815 lab=mem_15__1_}
C {devices/lab_pin.sym} 5029 1860 0 1 {name=l816 lab=net179}
C {devices/lab_pin.sym} 5429 1860 0 0 {name=l817 lab=mem_1__2_}
C {devices/lab_pin.sym} 5509 1860 0 1 {name=l818 lab=net180}
C {devices/lab_pin.sym} 5909 1860 0 0 {name=l819 lab=mem_14__7_}
C {devices/lab_pin.sym} 5989 1860 0 1 {name=l820 lab=net181}
C {devices/lab_pin.sym} 6389 1860 0 0 {name=l821 lab=mem_4__7_}
C {devices/lab_pin.sym} 6469 1860 0 1 {name=l822 lab=net182}
C {devices/lab_pin.sym} 6869 1860 0 0 {name=l823 lab=mem_9__2_}
C {devices/lab_pin.sym} 6949 1860 0 1 {name=l824 lab=net183}
C {devices/lab_pin.sym} 7349 1860 0 0 {name=l825 lab=mem_2__2_}
C {devices/lab_pin.sym} 7429 1860 0 1 {name=l826 lab=net184}
C {devices/lab_pin.sym} 7829 1860 0 0 {name=l827 lab=mem_2__4_}
C {devices/lab_pin.sym} 7909 1860 0 1 {name=l828 lab=net185}
C {devices/lab_pin.sym} 8309 1860 0 0 {name=l829 lab=mem_8__0_}
C {devices/lab_pin.sym} 8389 1860 0 1 {name=l830 lab=net186}
C {devices/lab_pin.sym} 8789 1860 0 0 {name=l831 lab=mem_1__5_}
C {devices/lab_pin.sym} 8869 1860 0 1 {name=l832 lab=net187}
C {devices/lab_pin.sym} 9269 1860 0 0 {name=l833 lab=mem_14__6_}
C {devices/lab_pin.sym} 9349 1860 0 1 {name=l834 lab=net188}
C {devices/lab_pin.sym} 9749 1860 0 0 {name=l835 lab=mem_9__7_}
C {devices/lab_pin.sym} 9829 1860 0 1 {name=l836 lab=net189}
C {devices/lab_pin.sym} 10229 1860 0 0 {name=l837 lab=mem_7__5_}
C {devices/lab_pin.sym} 10309 1860 0 1 {name=l838 lab=net190}
C {devices/lab_pin.sym} 10709 1860 0 0 {name=l839 lab=mem_11__1_}
C {devices/lab_pin.sym} 10789 1860 0 1 {name=l840 lab=net191}
C {devices/lab_pin.sym} 11189 1860 0 0 {name=l841 lab=mem_11__0_}
C {devices/lab_pin.sym} 11269 1860 0 1 {name=l842 lab=net192}
C {devices/lab_pin.sym} 11669 1860 0 0 {name=l843 lab=mem_11__6_}
C {devices/lab_pin.sym} 11749 1860 0 1 {name=l844 lab=net193}
C {devices/lab_pin.sym} 149 1980 0 0 {name=l845 lab=mem_14__5_}
C {devices/lab_pin.sym} 229 1980 0 1 {name=l846 lab=net194}
C {devices/lab_pin.sym} 629 1980 0 0 {name=l847 lab=mem_1__4_}
C {devices/lab_pin.sym} 709 1980 0 1 {name=l848 lab=net195}
C {devices/lab_pin.sym} 1109 1980 0 0 {name=l849 lab=mem_6__1_}
C {devices/lab_pin.sym} 1189 1980 0 1 {name=l850 lab=net196}
C {devices/lab_pin.sym} 1589 1980 0 0 {name=l851 lab=mem_15__6_}
C {devices/lab_pin.sym} 1669 1980 0 1 {name=l852 lab=net197}
C {devices/lab_pin.sym} 2069 1980 0 0 {name=l853 lab=mem_13__2_}
C {devices/lab_pin.sym} 2149 1980 0 1 {name=l854 lab=net198}
C {devices/lab_pin.sym} 2549 1980 0 0 {name=l855 lab=mem_15__7_}
C {devices/lab_pin.sym} 2629 1980 0 1 {name=l856 lab=net199}
C {devices/lab_pin.sym} 3029 1980 0 0 {name=l857 lab=mem_15__0_}
C {devices/lab_pin.sym} 3109 1980 0 1 {name=l858 lab=net200}
C {devices/lab_pin.sym} 3509 1980 0 0 {name=l859 lab=mem_4__5_}
C {devices/lab_pin.sym} 3589 1980 0 1 {name=l860 lab=net201}
C {devices/lab_pin.sym} 3989 1980 0 0 {name=l861 lab=mem_7__7_}
C {devices/lab_pin.sym} 4069 1980 0 1 {name=l862 lab=net202}
C {devices/lab_pin.sym} 4469 1980 0 0 {name=l863 lab=mem_10__1_}
C {devices/lab_pin.sym} 4549 1980 0 1 {name=l864 lab=net203}
C {devices/lab_pin.sym} 4949 1980 0 0 {name=l865 lab=mem_15__3_}
C {devices/lab_pin.sym} 5029 1980 0 1 {name=l866 lab=net204}
C {devices/lab_pin.sym} 5429 1980 0 0 {name=l867 lab=mem_10__6_}
C {devices/lab_pin.sym} 5509 1980 0 1 {name=l868 lab=net205}
C {devices/lab_pin.sym} 5909 1980 0 0 {name=l869 lab=mem_14__3_}
C {devices/lab_pin.sym} 5989 1980 0 1 {name=l870 lab=net206}
C {devices/lab_pin.sym} 6389 1980 0 0 {name=l871 lab=mem_2__6_}
C {devices/lab_pin.sym} 6469 1980 0 1 {name=l872 lab=net207}
C {devices/lab_pin.sym} 6869 1980 0 0 {name=l873 lab=mem_3__7_}
C {devices/lab_pin.sym} 6949 1980 0 1 {name=l874 lab=net208}
C {devices/lab_pin.sym} 7349 1980 0 0 {name=l875 lab=mem_1__1_}
C {devices/lab_pin.sym} 7429 1980 0 1 {name=l876 lab=net209}
C {devices/lab_pin.sym} 7829 1980 0 0 {name=l877 lab=mem_5__7_}
C {devices/lab_pin.sym} 7909 1980 0 1 {name=l878 lab=net210}
C {devices/lab_pin.sym} 8309 1980 0 0 {name=l879 lab=mem_9__3_}
C {devices/lab_pin.sym} 8389 1980 0 1 {name=l880 lab=net211}
C {devices/lab_pin.sym} 8789 1980 0 0 {name=l881 lab=rptr_1_}
C {devices/lab_pin.sym} 8869 1980 0 1 {name=l882 lab=net212}
C {devices/lab_pin.sym} 9269 1980 0 0 {name=l883 lab=wptr_2_}
C {devices/lab_pin.sym} 9349 1980 0 1 {name=l884 lab=net213}
C {devices/lab_pin.sym} 9749 1980 0 0 {name=l885 lab=rptr_0_}
C {devices/lab_pin.sym} 9829 1980 0 1 {name=l886 lab=net214}
C {devices/lab_pin.sym} 10229 1980 0 0 {name=l887 lab=net14}
C {devices/lab_pin.sym} 10309 1980 0 1 {name=l888 lab=net215}
C {devices/lab_pin.sym} 10709 1980 0 0 {name=l889 lab=net16}
C {devices/lab_pin.sym} 10789 1980 0 1 {name=l890 lab=net216}
C {devices/lab_pin.sym} 11189 1980 0 0 {name=l891 lab=clr}
C {devices/lab_pin.sym} 11269 1980 0 1 {name=l892 lab=net1}
C {devices/lab_pin.sym} 11669 1980 0 0 {name=l893 lab=rd_en}
C {devices/lab_pin.sym} 11749 1980 0 1 {name=l894 lab=net2}
C {devices/lab_pin.sym} 149 2100 0 0 {name=l895 lab=rst_n}
C {devices/lab_pin.sym} 229 2100 0 1 {name=l896 lab=net3}
C {devices/lab_pin.sym} 629 2100 0 0 {name=l897 lab=wdata[0]}
C {devices/lab_pin.sym} 709 2100 0 1 {name=l898 lab=net4}
C {devices/lab_pin.sym} 1109 2100 0 0 {name=l899 lab=wdata[1]}
C {devices/lab_pin.sym} 1189 2100 0 1 {name=l900 lab=net5}
C {devices/lab_pin.sym} 1589 2100 0 0 {name=l901 lab=wdata[2]}
C {devices/lab_pin.sym} 1669 2100 0 1 {name=l902 lab=net6}
C {devices/lab_pin.sym} 2069 2100 0 0 {name=l903 lab=wdata[3]}
C {devices/lab_pin.sym} 2149 2100 0 1 {name=l904 lab=net7}
C {devices/lab_pin.sym} 2549 2100 0 0 {name=l905 lab=wdata[4]}
C {devices/lab_pin.sym} 2629 2100 0 1 {name=l906 lab=net8}
C {devices/lab_pin.sym} 3029 2100 0 0 {name=l907 lab=wdata[5]}
C {devices/lab_pin.sym} 3109 2100 0 1 {name=l908 lab=net9}
C {devices/lab_pin.sym} 3509 2100 0 0 {name=l909 lab=wdata[6]}
C {devices/lab_pin.sym} 3589 2100 0 1 {name=l910 lab=net10}
C {devices/lab_pin.sym} 3989 2100 0 0 {name=l911 lab=wdata[7]}
C {devices/lab_pin.sym} 4069 2100 0 1 {name=l912 lab=net11}
C {devices/lab_pin.sym} 4469 2100 0 0 {name=l913 lab=wr_en}
C {devices/lab_pin.sym} 4549 2100 0 1 {name=l914 lab=net12}
C {devices/lab_pin.sym} 4949 2100 0 0 {name=l915 lab=_147_}
C {devices/lab_pin.sym} 5029 2100 0 1 {name=l916 lab=net59}
C {devices/lab_pin.sym} 5429 2100 0 0 {name=l917 lab=net59}
C {devices/lab_pin.sym} 5509 2100 0 1 {name=l918 lab=net58}
C {devices/lab_pin.sym} 149 2370 0 0 {name=l919 lab=_175_}
C {devices/lab_pin.sym} 149 2410 0 0 {name=l920 lab=_176_}
C {devices/lab_pin.sym} 149 2450 0 0 {name=l921 lab=rptr_3_}
C {devices/lab_pin.sym} 309 2410 0 1 {name=l922 lab=_177_}
C {devices/lab_pin.sym} 629 2370 0 0 {name=l923 lab=_196_}
C {devices/lab_pin.sym} 629 2410 0 0 {name=l924 lab=_197_}
C {devices/lab_pin.sym} 629 2450 0 0 {name=l925 lab=rptr_3_}
C {devices/lab_pin.sym} 789 2410 0 1 {name=l926 lab=_198_}
C {devices/lab_pin.sym} 1109 2370 0 0 {name=l927 lab=_213_}
C {devices/lab_pin.sym} 1109 2410 0 0 {name=l928 lab=_214_}
C {devices/lab_pin.sym} 1109 2450 0 0 {name=l929 lab=_145_}
C {devices/lab_pin.sym} 1269 2410 0 1 {name=l930 lab=_215_}
C {devices/lab_pin.sym} 1589 2370 0 0 {name=l931 lab=_146_}
C {devices/lab_pin.sym} 1589 2410 0 0 {name=l932 lab=_230_}
C {devices/lab_pin.sym} 1589 2450 0 0 {name=l933 lab=rptr_3_}
C {devices/lab_pin.sym} 1749 2410 0 1 {name=l934 lab=_231_}
C {devices/lab_pin.sym} 2069 2370 0 0 {name=l935 lab=net13}
C {devices/lab_pin.sym} 2069 2410 0 0 {name=l936 lab=_275_}
C {devices/lab_pin.sym} 2069 2450 0 0 {name=l937 lab=_274_}
C {devices/lab_pin.sym} 2229 2410 0 1 {name=l938 lab=_278_}
C {devices/lab_pin.sym} 2549 2370 0 0 {name=l939 lab=wptr_0_}
C {devices/lab_pin.sym} 2549 2410 0 0 {name=l940 lab=_242_}
C {devices/lab_pin.sym} 2549 2450 0 0 {name=l941 lab=net82}
C {devices/lab_pin.sym} 2709 2410 0 1 {name=l942 lab=_291_}
C {devices/lab_pin.sym} 3029 2370 0 0 {name=l943 lab=_242_}
C {devices/lab_pin.sym} 3029 2410 0 0 {name=l944 lab=_250_}
C {devices/lab_pin.sym} 3029 2450 0 0 {name=l945 lab=net213}
C {devices/lab_pin.sym} 3189 2410 0 1 {name=l946 lab=_294_}
C {devices/lab_pin.sym} 3509 2370 0 0 {name=l947 lab=_269_}
C {devices/lab_pin.sym} 3509 2410 0 0 {name=l948 lab=_298_}
C {devices/lab_pin.sym} 3509 2450 0 0 {name=l949 lab=rptr_3_}
C {devices/lab_pin.sym} 3669 2410 0 1 {name=l950 lab=_300_}
C {devices/lab_pin.sym} 3989 2370 0 0 {name=l951 lab=net215}
C {devices/lab_pin.sym} 3989 2410 0 0 {name=l952 lab=_272_}
C {devices/lab_pin.sym} 3989 2450 0 0 {name=l953 lab=_273_}
C {devices/lab_pin.sym} 3989 2490 0 0 {name=l954 lab=_277_}
C {devices/lab_pin.sym} 4149 2430 0 1 {name=l955 lab=_131_}
C {devices/lab_pin.sym} 4469 2370 0 0 {name=l956 lab=net17}
C {devices/lab_pin.sym} 4469 2410 0 0 {name=l957 lab=_272_}
C {devices/lab_pin.sym} 4469 2450 0 0 {name=l958 lab=_273_}
C {devices/lab_pin.sym} 4469 2490 0 0 {name=l959 lab=_290_}
C {devices/lab_pin.sym} 4629 2430 0 1 {name=l960 lab=_134_}
C {devices/lab_pin.sym} 4949 2370 0 0 {name=l961 lab=net61}
C {devices/lab_pin.sym} 4949 2410 0 0 {name=l962 lab=_271_}
C {devices/lab_pin.sym} 4949 2450 0 0 {name=l963 lab=_296_}
C {devices/lab_pin.sym} 4949 2490 0 0 {name=l964 lab=_299_}
C {devices/lab_pin.sym} 5109 2430 0 1 {name=l965 lab=_141_}
C {devices/lab_pin.sym} 5429 2370 0 0 {name=l966 lab=net17}
C {devices/lab_pin.sym} 5429 2410 0 0 {name=l967 lab=_143_}
C {devices/lab_pin.sym} 5429 2450 0 0 {name=l968 lab=net59}
C {devices/lab_pin.sym} 5429 2490 0 0 {name=l969 lab=_144_}
C {devices/lab_pin.sym} 5589 2430 0 1 {name=l970 lab=_243_}
C {devices/lab_pin.sym} 5909 2370 0 0 {name=l971 lab=_278_}
C {devices/lab_pin.sym} 5909 2410 0 0 {name=l972 lab=_280_}
C {devices/lab_pin.sym} 5909 2450 0 0 {name=l973 lab=_284_}
C {devices/lab_pin.sym} 5909 2490 0 0 {name=l974 lab=_287_}
C {devices/lab_pin.sym} 6069 2430 0 1 {name=l975 lab=_288_}
C {devices/lab_pin.sym} 6389 2370 0 0 {name=l976 lab=rptr_3_}
C {devices/lab_pin.sym} 6389 2410 0 0 {name=l977 lab=_269_}
C {devices/lab_pin.sym} 6389 2450 0 0 {name=l978 lab=_298_}
C {devices/lab_pin.sym} 6389 2490 0 0 {name=l979 lab=net1}
C {devices/lab_pin.sym} 6549 2430 0 1 {name=l980 lab=_301_}
C {devices/lab_pin.sym} 6869 2370 0 0 {name=l981 lab=_273_}
C {devices/lab_pin.sym} 6869 2410 0 0 {name=l982 lab=_282_}
C {devices/lab_pin.sym} 6869 2450 0 0 {name=l983 lab=_283_}
C {devices/lab_pin.sym} 6869 2490 0 0 {name=l984 lab=_272_}
C {devices/lab_pin.sym} 6869 2530 0 0 {name=l985 lab=net15}
C {devices/lab_pin.sym} 7029 2450 0 1 {name=l986 lab=_132_}
C {devices/lab_pin.sym} 7349 2370 0 0 {name=l987 lab=_273_}
C {devices/lab_pin.sym} 7349 2410 0 0 {name=l988 lab=_285_}
C {devices/lab_pin.sym} 7349 2450 0 0 {name=l989 lab=_286_}
C {devices/lab_pin.sym} 7349 2490 0 0 {name=l990 lab=_272_}
C {devices/lab_pin.sym} 7349 2530 0 0 {name=l991 lab=net216}
C {devices/lab_pin.sym} 7509 2450 0 1 {name=l992 lab=_133_}
C {devices/lab_pin.sym} 7829 2370 0 0 {name=l993 lab=net57}
C {devices/lab_pin.sym} 7829 2410 0 0 {name=l994 lab=net43}
C {devices/lab_pin.sym} 7829 2450 0 0 {name=l995 lab=_296_}
C {devices/lab_pin.sym} 7829 2490 0 0 {name=l996 lab=_271_}
C {devices/lab_pin.sym} 7829 2530 0 0 {name=l997 lab=net212}
C {devices/lab_pin.sym} 7989 2450 0 1 {name=l998 lab=_140_}
C {devices/lab_pin.sym} 8309 2370 0 0 {name=l999 lab=net60}
C {devices/lab_pin.sym} 8309 2410 0 0 {name=l1000 lab=_162_}
C {devices/lab_pin.sym} 8309 2450 0 0 {name=l1001 lab=_165_}
C {devices/lab_pin.sym} 8309 2490 0 0 {name=l1002 lab=rptr_3_}
C {devices/lab_pin.sym} 8469 2430 0 1 {name=l1003 lab=_166_}
C {devices/lab_pin.sym} 8789 2370 0 0 {name=l1004 lab=_146_}
C {devices/lab_pin.sym} 8789 2410 0 0 {name=l1005 lab=_205_}
C {devices/lab_pin.sym} 8789 2450 0 0 {name=l1006 lab=_207_}
C {devices/lab_pin.sym} 8789 2490 0 0 {name=l1007 lab=_208_}
C {devices/lab_pin.sym} 8789 2530 0 0 {name=l1008 lab=rptr_3_}
C {devices/lab_pin.sym} 8949 2450 0 1 {name=l1009 lab=_209_}
C {devices/lab_pin.sym} 9269 2370 0 0 {name=l1010 lab=wptr_0_}
C {devices/lab_pin.sym} 9269 2410 0 0 {name=l1011 lab=wptr_1_}
C {devices/lab_pin.sym} 9389 2390 0 1 {name=l1012 lab=_250_}
C {devices/lab_pin.sym} 9749 2370 0 0 {name=l1013 lab=net15}
C {devices/lab_pin.sym} 9749 2410 0 0 {name=l1014 lab=_270_}
C {devices/lab_pin.sym} 9869 2390 0 1 {name=l1015 lab=_279_}
C {devices/lab_pin.sym} 10229 2370 0 0 {name=l1016 lab=_278_}
C {devices/lab_pin.sym} 10229 2410 0 0 {name=l1017 lab=_280_}
C {devices/lab_pin.sym} 10349 2390 0 1 {name=l1018 lab=_281_}
C {devices/lab_pin.sym} 10709 2370 0 0 {name=l1019 lab=_146_}
C {devices/lab_pin.sym} 10709 2410 0 0 {name=l1020 lab=net43}
C {devices/lab_pin.sym} 10829 2390 0 1 {name=l1021 lab=_297_}
C {devices/lab_pin.sym} 11189 2370 0 0 {name=l1022 lab=wptr_0_}
C {devices/lab_pin.sym} 11189 2410 0 0 {name=l1023 lab=wptr_1_}
C {devices/lab_pin.sym} 11309 2390 0 1 {name=l1024 lab=_248_}
C {devices/lab_pin.sym} 11669 2370 0 0 {name=l1025 lab=wptr_1_}
C {devices/lab_pin.sym} 11669 2410 0 0 {name=l1026 lab=wptr_0_}
C {devices/lab_pin.sym} 11789 2390 0 1 {name=l1027 lab=_254_}
C {devices/lab_pin.sym} 149 2630 0 0 {name=l1028 lab=_274_}
C {devices/lab_pin.sym} 149 2670 0 0 {name=l1029 lab=_275_}
C {devices/lab_pin.sym} 269 2650 0 1 {name=l1030 lab=_276_}
C {devices/lab_pin.sym} 629 2630 0 0 {name=l1031 lab=net83}
C {devices/lab_pin.sym} 629 2670 0 0 {name=l1032 lab=_269_}
C {devices/lab_pin.sym} 749 2650 0 1 {name=l1033 lab=_296_}
C {devices/lab_pin.sym} 1109 2630 0 0 {name=l1034 lab=wptr_2_}
C {devices/lab_pin.sym} 1109 2670 0 0 {name=l1035 lab=wptr_3_}
C {devices/lab_pin.sym} 1109 2710 0 0 {name=l1036 lab=_242_}
C {devices/lab_pin.sym} 1229 2670 0 1 {name=l1037 lab=_252_}
C {devices/lab_pin.sym} 1589 2630 0 0 {name=l1038 lab=wptr_2_}
C {devices/lab_pin.sym} 1589 2670 0 0 {name=l1039 lab=_242_}
C {devices/lab_pin.sym} 1589 2710 0 0 {name=l1040 lab=_250_}
C {devices/lab_pin.sym} 1709 2670 0 1 {name=l1041 lab=_257_}
C {devices/lab_pin.sym} 2069 2630 0 0 {name=l1042 lab=net83}
C {devices/lab_pin.sym} 2069 2670 0 0 {name=l1043 lab=net18}
C {devices/lab_pin.sym} 2069 2710 0 0 {name=l1044 lab=net2}
C {devices/lab_pin.sym} 2189 2670 0 1 {name=l1045 lab=_001_}
C {devices/lab_pin.sym} 2549 2630 0 0 {name=l1046 lab=wptr_2_}
C {devices/lab_pin.sym} 2549 2670 0 0 {name=l1047 lab=wptr_3_}
C {devices/lab_pin.sym} 2549 2710 0 0 {name=l1048 lab=_242_}
C {devices/lab_pin.sym} 2669 2670 0 1 {name=l1049 lab=_247_}
C {devices/lab_pin.sym} 3029 2630 0 0 {name=l1050 lab=net82}
C {devices/lab_pin.sym} 3029 2670 0 0 {name=l1051 lab=_258_}
C {devices/lab_pin.sym} 3029 2710 0 0 {name=l1052 lab=_295_}
C {devices/lab_pin.sym} 3149 2670 0 1 {name=l1053 lab=_138_}
C {devices/lab_pin.sym} 3509 2640 0 0 {name=l1054 lab=net2}
C {devices/lab_pin.sym} 3589 2640 0 1 {name=l1055 lab=_143_}
C {devices/lab_pin.sym} 3989 2640 0 0 {name=l1056 lab=net12}
C {devices/lab_pin.sym} 4069 2640 0 1 {name=l1057 lab=_144_}
C {devices/lab_pin.sym} 4469 2640 0 0 {name=l1058 lab=rptr_3_}
C {devices/lab_pin.sym} 4549 2640 0 1 {name=l1059 lab=_145_}
C {devices/lab_pin.sym} 4949 2640 0 0 {name=l1060 lab=net60}
C {devices/lab_pin.sym} 5029 2640 0 1 {name=l1061 lab=_146_}
C {devices/lab_pin.sym} 5429 2640 0 0 {name=l1062 lab=_149_}
C {devices/lab_pin.sym} 5509 2640 0 1 {name=l1063 lab=net19}
C {devices/lab_pin.sym} 5909 2640 0 0 {name=l1064 lab=_151_}
C {devices/lab_pin.sym} 5989 2640 0 1 {name=l1065 lab=_000_}
C {devices/lab_pin.sym} 6389 2640 0 0 {name=l1066 lab=_281_}
C {devices/lab_pin.sym} 6469 2640 0 1 {name=l1067 lab=_282_}
C {devices/lab_pin.sym} 6869 2630 0 0 {name=l1068 lab=_157_}
C {devices/lab_pin.sym} 6869 2670 0 0 {name=l1069 lab=_159_}
C {devices/lab_pin.sym} 6869 2710 1 0 {name=l1070 lab=net60}
C {devices/lab_pin.sym} 6949 2650 0 1 {name=l1071 lab=_160_}
C {devices/lab_pin.sym} 7349 2630 0 0 {name=l1072 lab=_168_}
C {devices/lab_pin.sym} 7349 2670 0 0 {name=l1073 lab=_170_}
C {devices/lab_pin.sym} 7349 2710 1 0 {name=l1074 lab=net60}
C {devices/lab_pin.sym} 7429 2650 0 1 {name=l1075 lab=_171_}
C {devices/lab_pin.sym} 7829 2630 0 0 {name=l1076 lab=_179_}
C {devices/lab_pin.sym} 7829 2670 0 0 {name=l1077 lab=_181_}
C {devices/lab_pin.sym} 7829 2710 1 0 {name=l1078 lab=_146_}
C {devices/lab_pin.sym} 7909 2650 0 1 {name=l1079 lab=_182_}
C {devices/lab_pin.sym} 8309 2630 0 0 {name=l1080 lab=_184_}
C {devices/lab_pin.sym} 8309 2670 0 0 {name=l1081 lab=_186_}
C {devices/lab_pin.sym} 8309 2710 1 0 {name=l1082 lab=net60}
C {devices/lab_pin.sym} 8389 2650 0 1 {name=l1083 lab=_187_}
C {devices/lab_pin.sym} 8789 2630 0 0 {name=l1084 lab=_182_}
C {devices/lab_pin.sym} 8789 2670 0 0 {name=l1085 lab=_187_}
C {devices/lab_pin.sym} 8789 2710 1 0 {name=l1086 lab=_145_}
C {devices/lab_pin.sym} 8869 2650 0 1 {name=l1087 lab=net23}
C {devices/lab_pin.sym} 9269 2630 0 0 {name=l1088 lab=_189_}
C {devices/lab_pin.sym} 9269 2670 0 0 {name=l1089 lab=_191_}
C {devices/lab_pin.sym} 9269 2710 1 0 {name=l1090 lab=net60}
C {devices/lab_pin.sym} 9349 2650 0 1 {name=l1091 lab=_192_}
C {devices/lab_pin.sym} 9749 2630 0 0 {name=l1092 lab=_200_}
C {devices/lab_pin.sym} 9749 2670 0 0 {name=l1093 lab=_202_}
C {devices/lab_pin.sym} 9749 2710 1 0 {name=l1094 lab=_146_}
C {devices/lab_pin.sym} 9829 2650 0 1 {name=l1095 lab=_203_}
C {devices/lab_pin.sym} 10229 2630 0 0 {name=l1096 lab=_217_}
C {devices/lab_pin.sym} 10229 2670 0 0 {name=l1097 lab=_219_}
C {devices/lab_pin.sym} 10229 2710 1 0 {name=l1098 lab=net61}
C {devices/lab_pin.sym} 10309 2650 0 1 {name=l1099 lab=_220_}
C {devices/lab_pin.sym} 10709 2630 0 0 {name=l1100 lab=_222_}
C {devices/lab_pin.sym} 10709 2670 0 0 {name=l1101 lab=_224_}
C {devices/lab_pin.sym} 10709 2710 1 0 {name=l1102 lab=net61}
C {devices/lab_pin.sym} 10789 2650 0 1 {name=l1103 lab=_225_}
C {devices/lab_pin.sym} 11189 2630 0 0 {name=l1104 lab=_233_}
C {devices/lab_pin.sym} 11189 2670 0 0 {name=l1105 lab=_235_}
C {devices/lab_pin.sym} 11189 2710 1 0 {name=l1106 lab=net61}
C {devices/lab_pin.sym} 11269 2650 0 1 {name=l1107 lab=_236_}
C {devices/lab_pin.sym} 11669 2630 0 0 {name=l1108 lab=_238_}
C {devices/lab_pin.sym} 11669 2670 0 0 {name=l1109 lab=_240_}
C {devices/lab_pin.sym} 11669 2710 1 0 {name=l1110 lab=net61}
C {devices/lab_pin.sym} 11749 2650 0 1 {name=l1111 lab=_241_}
C {devices/lab_pin.sym} 149 2890 0 0 {name=l1112 lab=_236_}
C {devices/lab_pin.sym} 149 2930 0 0 {name=l1113 lab=_241_}
C {devices/lab_pin.sym} 149 2970 1 0 {name=l1114 lab=_145_}
C {devices/lab_pin.sym} 229 2910 0 1 {name=l1115 lab=net28}
C {devices/lab_pin.sym} 629 2890 0 0 {name=l1116 lab=net72}
C {devices/lab_pin.sym} 629 2930 0 0 {name=l1117 lab=net131}
C {devices/lab_pin.sym} 629 2970 1 0 {name=l1118 lab=_246_}
C {devices/lab_pin.sym} 709 2910 0 1 {name=l1119 lab=_002_}
C {devices/lab_pin.sym} 1109 2890 0 0 {name=l1120 lab=net70}
C {devices/lab_pin.sym} 1109 2930 0 0 {name=l1121 lab=net98}
C {devices/lab_pin.sym} 1109 2970 1 0 {name=l1122 lab=_246_}
C {devices/lab_pin.sym} 1189 2910 0 1 {name=l1123 lab=_003_}
C {devices/lab_pin.sym} 1589 2890 0 0 {name=l1124 lab=net68}
C {devices/lab_pin.sym} 1589 2930 0 0 {name=l1125 lab=net143}
C {devices/lab_pin.sym} 1589 2970 1 0 {name=l1126 lab=_246_}
C {devices/lab_pin.sym} 1669 2910 0 1 {name=l1127 lab=_004_}
C {devices/lab_pin.sym} 2069 2890 0 0 {name=l1128 lab=net66}
C {devices/lab_pin.sym} 2069 2930 0 0 {name=l1129 lab=net90}
C {devices/lab_pin.sym} 2069 2970 1 0 {name=l1130 lab=_246_}
C {devices/lab_pin.sym} 2149 2910 0 1 {name=l1131 lab=_005_}
C {devices/lab_pin.sym} 2549 2890 0 0 {name=l1132 lab=net64}
C {devices/lab_pin.sym} 2549 2930 0 0 {name=l1133 lab=net154}
C {devices/lab_pin.sym} 2549 2970 1 0 {name=l1134 lab=_246_}
C {devices/lab_pin.sym} 2629 2910 0 1 {name=l1135 lab=_006_}
C {devices/lab_pin.sym} 3029 2890 0 0 {name=l1136 lab=net62}
C {devices/lab_pin.sym} 3029 2930 0 0 {name=l1137 lab=net109}
C {devices/lab_pin.sym} 3029 2970 1 0 {name=l1138 lab=_246_}
C {devices/lab_pin.sym} 3109 2910 0 1 {name=l1139 lab=_007_}
C {devices/lab_pin.sym} 3509 2890 0 0 {name=l1140 lab=net80}
C {devices/lab_pin.sym} 3509 2930 0 0 {name=l1141 lab=net142}
C {devices/lab_pin.sym} 3509 2970 1 0 {name=l1142 lab=_246_}
C {devices/lab_pin.sym} 3589 2910 0 1 {name=l1143 lab=_008_}
C {devices/lab_pin.sym} 3989 2890 0 0 {name=l1144 lab=net78}
C {devices/lab_pin.sym} 3989 2930 0 0 {name=l1145 lab=net120}
C {devices/lab_pin.sym} 3989 2970 1 0 {name=l1146 lab=_246_}
C {devices/lab_pin.sym} 4069 2910 0 1 {name=l1147 lab=_009_}
C {devices/lab_pin.sym} 4469 2890 0 0 {name=l1148 lab=net72}
C {devices/lab_pin.sym} 4469 2930 0 0 {name=l1149 lab=net156}
C {devices/lab_pin.sym} 4469 2970 1 0 {name=l1150 lab=_249_}
C {devices/lab_pin.sym} 4549 2910 0 1 {name=l1151 lab=_010_}
C {devices/lab_pin.sym} 4949 2890 0 0 {name=l1152 lab=net70}
C {devices/lab_pin.sym} 4949 2930 0 0 {name=l1153 lab=net203}
C {devices/lab_pin.sym} 4949 2970 1 0 {name=l1154 lab=_249_}
C {devices/lab_pin.sym} 5029 2910 0 1 {name=l1155 lab=_011_}
C {devices/lab_pin.sym} 5429 2890 0 0 {name=l1156 lab=net68}
C {devices/lab_pin.sym} 5429 2930 0 0 {name=l1157 lab=net122}
C {devices/lab_pin.sym} 5429 2970 1 0 {name=l1158 lab=_249_}
C {devices/lab_pin.sym} 5509 2910 0 1 {name=l1159 lab=_012_}
C {devices/lab_pin.sym} 5909 2890 0 0 {name=l1160 lab=net66}
C {devices/lab_pin.sym} 5909 2930 0 0 {name=l1161 lab=net162}
C {devices/lab_pin.sym} 5909 2970 1 0 {name=l1162 lab=_249_}
C {devices/lab_pin.sym} 5989 2910 0 1 {name=l1163 lab=_013_}
C {devices/lab_pin.sym} 6389 2890 0 0 {name=l1164 lab=net64}
C {devices/lab_pin.sym} 6389 2930 0 0 {name=l1165 lab=net172}
C {devices/lab_pin.sym} 6389 2970 1 0 {name=l1166 lab=_249_}
C {devices/lab_pin.sym} 6469 2910 0 1 {name=l1167 lab=_014_}
C {devices/lab_pin.sym} 6869 2890 0 0 {name=l1168 lab=net62}
C {devices/lab_pin.sym} 6869 2930 0 0 {name=l1169 lab=net89}
C {devices/lab_pin.sym} 6869 2970 1 0 {name=l1170 lab=_249_}
C {devices/lab_pin.sym} 6949 2910 0 1 {name=l1171 lab=_015_}
C {devices/lab_pin.sym} 7349 2890 0 0 {name=l1172 lab=net80}
C {devices/lab_pin.sym} 7349 2930 0 0 {name=l1173 lab=net205}
C {devices/lab_pin.sym} 7349 2970 1 0 {name=l1174 lab=_249_}
C {devices/lab_pin.sym} 7429 2910 0 1 {name=l1175 lab=_016_}
C {devices/lab_pin.sym} 7829 2890 0 0 {name=l1176 lab=net78}
C {devices/lab_pin.sym} 7829 2930 0 0 {name=l1177 lab=net149}
C {devices/lab_pin.sym} 7829 2970 1 0 {name=l1178 lab=_249_}
C {devices/lab_pin.sym} 7909 2910 0 1 {name=l1179 lab=_017_}
C {devices/lab_pin.sym} 8309 2890 0 0 {name=l1180 lab=net72}
C {devices/lab_pin.sym} 8309 2930 0 0 {name=l1181 lab=net192}
C {devices/lab_pin.sym} 8309 2970 1 0 {name=l1182 lab=_251_}
C {devices/lab_pin.sym} 8389 2910 0 1 {name=l1183 lab=_018_}
C {devices/lab_pin.sym} 8789 2890 0 0 {name=l1184 lab=net70}
C {devices/lab_pin.sym} 8789 2930 0 0 {name=l1185 lab=net191}
C {devices/lab_pin.sym} 8789 2970 1 0 {name=l1186 lab=_251_}
C {devices/lab_pin.sym} 8869 2910 0 1 {name=l1187 lab=_019_}
C {devices/lab_pin.sym} 9269 2890 0 0 {name=l1188 lab=net68}
C {devices/lab_pin.sym} 9269 2930 0 0 {name=l1189 lab=net112}
C {devices/lab_pin.sym} 9269 2970 1 0 {name=l1190 lab=_251_}
C {devices/lab_pin.sym} 9349 2910 0 1 {name=l1191 lab=_020_}
C {devices/lab_pin.sym} 9749 2890 0 0 {name=l1192 lab=net66}
C {devices/lab_pin.sym} 9749 2930 0 0 {name=l1193 lab=net159}
C {devices/lab_pin.sym} 9749 2970 1 0 {name=l1194 lab=_251_}
C {devices/lab_pin.sym} 9829 2910 0 1 {name=l1195 lab=_021_}
C {devices/lab_pin.sym} 10229 2890 0 0 {name=l1196 lab=net64}
C {devices/lab_pin.sym} 10229 2930 0 0 {name=l1197 lab=net152}
C {devices/lab_pin.sym} 10229 2970 1 0 {name=l1198 lab=_251_}
C {devices/lab_pin.sym} 10309 2910 0 1 {name=l1199 lab=_022_}
C {devices/lab_pin.sym} 10709 2890 0 0 {name=l1200 lab=net62}
C {devices/lab_pin.sym} 10709 2930 0 0 {name=l1201 lab=net134}
C {devices/lab_pin.sym} 10709 2970 1 0 {name=l1202 lab=_251_}
C {devices/lab_pin.sym} 10789 2910 0 1 {name=l1203 lab=_023_}
C {devices/lab_pin.sym} 11189 2890 0 0 {name=l1204 lab=net80}
C {devices/lab_pin.sym} 11189 2930 0 0 {name=l1205 lab=net193}
C {devices/lab_pin.sym} 11189 2970 1 0 {name=l1206 lab=_251_}
C {devices/lab_pin.sym} 11269 2910 0 1 {name=l1207 lab=_024_}
C {devices/lab_pin.sym} 11669 2890 0 0 {name=l1208 lab=net78}
C {devices/lab_pin.sym} 11669 2930 0 0 {name=l1209 lab=net111}
C {devices/lab_pin.sym} 11669 2970 1 0 {name=l1210 lab=_251_}
C {devices/lab_pin.sym} 11749 2910 0 1 {name=l1211 lab=_025_}
C {devices/lab_pin.sym} 149 3150 0 0 {name=l1212 lab=net72}
C {devices/lab_pin.sym} 149 3190 0 0 {name=l1213 lab=net145}
C {devices/lab_pin.sym} 149 3230 1 0 {name=l1214 lab=_253_}
C {devices/lab_pin.sym} 229 3170 0 1 {name=l1215 lab=_026_}
C {devices/lab_pin.sym} 629 3150 0 0 {name=l1216 lab=net70}
C {devices/lab_pin.sym} 629 3190 0 0 {name=l1217 lab=net121}
C {devices/lab_pin.sym} 629 3230 1 0 {name=l1218 lab=_253_}
C {devices/lab_pin.sym} 709 3170 0 1 {name=l1219 lab=_027_}
C {devices/lab_pin.sym} 1109 3150 0 0 {name=l1220 lab=net68}
C {devices/lab_pin.sym} 1109 3190 0 0 {name=l1221 lab=net94}
C {devices/lab_pin.sym} 1109 3230 1 0 {name=l1222 lab=_253_}
C {devices/lab_pin.sym} 1189 3170 0 1 {name=l1223 lab=_028_}
C {devices/lab_pin.sym} 1589 3150 0 0 {name=l1224 lab=net66}
C {devices/lab_pin.sym} 1589 3190 0 0 {name=l1225 lab=net92}
C {devices/lab_pin.sym} 1589 3230 1 0 {name=l1226 lab=_253_}
C {devices/lab_pin.sym} 1669 3170 0 1 {name=l1227 lab=_029_}
C {devices/lab_pin.sym} 2069 3150 0 0 {name=l1228 lab=net64}
C {devices/lab_pin.sym} 2069 3190 0 0 {name=l1229 lab=net141}
C {devices/lab_pin.sym} 2069 3230 1 0 {name=l1230 lab=_253_}
C {devices/lab_pin.sym} 2149 3170 0 1 {name=l1231 lab=_030_}
C {devices/lab_pin.sym} 2549 3150 0 0 {name=l1232 lab=net62}
C {devices/lab_pin.sym} 2549 3190 0 0 {name=l1233 lab=net85}
C {devices/lab_pin.sym} 2549 3230 1 0 {name=l1234 lab=_253_}
C {devices/lab_pin.sym} 2629 3170 0 1 {name=l1235 lab=_031_}
C {devices/lab_pin.sym} 3029 3150 0 0 {name=l1236 lab=net80}
C {devices/lab_pin.sym} 3029 3190 0 0 {name=l1237 lab=net104}
C {devices/lab_pin.sym} 3029 3230 1 0 {name=l1238 lab=_253_}
C {devices/lab_pin.sym} 3109 3170 0 1 {name=l1239 lab=_032_}
C {devices/lab_pin.sym} 3509 3150 0 0 {name=l1240 lab=net78}
C {devices/lab_pin.sym} 3509 3190 0 0 {name=l1241 lab=net107}
C {devices/lab_pin.sym} 3509 3230 1 0 {name=l1242 lab=_253_}
C {devices/lab_pin.sym} 3589 3170 0 1 {name=l1243 lab=_033_}
C {devices/lab_pin.sym} 3989 3150 0 0 {name=l1244 lab=net72}
C {devices/lab_pin.sym} 3989 3190 0 0 {name=l1245 lab=net170}
C {devices/lab_pin.sym} 3989 3230 1 0 {name=l1246 lab=_255_}
C {devices/lab_pin.sym} 4069 3170 0 1 {name=l1247 lab=_034_}
C {devices/lab_pin.sym} 4469 3150 0 0 {name=l1248 lab=net70}
C {devices/lab_pin.sym} 4469 3190 0 0 {name=l1249 lab=net100}
C {devices/lab_pin.sym} 4469 3230 1 0 {name=l1250 lab=_255_}
C {devices/lab_pin.sym} 4549 3170 0 1 {name=l1251 lab=_035_}
C {devices/lab_pin.sym} 4949 3150 0 0 {name=l1252 lab=net69}
C {devices/lab_pin.sym} 4949 3190 0 0 {name=l1253 lab=net198}
C {devices/lab_pin.sym} 4949 3230 1 0 {name=l1254 lab=_255_}
C {devices/lab_pin.sym} 5029 3170 0 1 {name=l1255 lab=_036_}
C {devices/lab_pin.sym} 5429 3150 0 0 {name=l1256 lab=net66}
C {devices/lab_pin.sym} 5429 3190 0 0 {name=l1257 lab=net164}
C {devices/lab_pin.sym} 5429 3230 1 0 {name=l1258 lab=_255_}
C {devices/lab_pin.sym} 5509 3170 0 1 {name=l1259 lab=_037_}
C {devices/lab_pin.sym} 5909 3150 0 0 {name=l1260 lab=net64}
C {devices/lab_pin.sym} 5909 3190 0 0 {name=l1261 lab=net102}
C {devices/lab_pin.sym} 5909 3230 1 0 {name=l1262 lab=_255_}
C {devices/lab_pin.sym} 5989 3170 0 1 {name=l1263 lab=_038_}
C {devices/lab_pin.sym} 6389 3150 0 0 {name=l1264 lab=net62}
C {devices/lab_pin.sym} 6389 3190 0 0 {name=l1265 lab=net136}
C {devices/lab_pin.sym} 6389 3230 1 0 {name=l1266 lab=_255_}
C {devices/lab_pin.sym} 6469 3170 0 1 {name=l1267 lab=_039_}
C {devices/lab_pin.sym} 6869 3150 0 0 {name=l1268 lab=net80}
C {devices/lab_pin.sym} 6869 3190 0 0 {name=l1269 lab=net113}
C {devices/lab_pin.sym} 6869 3230 1 0 {name=l1270 lab=_255_}
C {devices/lab_pin.sym} 6949 3170 0 1 {name=l1271 lab=_040_}
C {devices/lab_pin.sym} 7349 3150 0 0 {name=l1272 lab=net78}
C {devices/lab_pin.sym} 7349 3190 0 0 {name=l1273 lab=net177}
C {devices/lab_pin.sym} 7349 3230 1 0 {name=l1274 lab=_255_}
C {devices/lab_pin.sym} 7429 3170 0 1 {name=l1275 lab=_041_}
C {devices/lab_pin.sym} 7829 3150 0 0 {name=l1276 lab=net72}
C {devices/lab_pin.sym} 7829 3190 0 0 {name=l1277 lab=net133}
C {devices/lab_pin.sym} 7829 3230 1 0 {name=l1278 lab=_256_}
C {devices/lab_pin.sym} 7909 3170 0 1 {name=l1279 lab=_042_}
C {devices/lab_pin.sym} 8309 3150 0 0 {name=l1280 lab=net70}
C {devices/lab_pin.sym} 8309 3190 0 0 {name=l1281 lab=net105}
C {devices/lab_pin.sym} 8309 3230 1 0 {name=l1282 lab=_256_}
C {devices/lab_pin.sym} 8389 3170 0 1 {name=l1283 lab=_043_}
C {devices/lab_pin.sym} 8789 3150 0 0 {name=l1284 lab=net68}
C {devices/lab_pin.sym} 8789 3190 0 0 {name=l1285 lab=net116}
C {devices/lab_pin.sym} 8789 3230 1 0 {name=l1286 lab=_256_}
C {devices/lab_pin.sym} 8869 3170 0 1 {name=l1287 lab=_044_}
C {devices/lab_pin.sym} 9269 3150 0 0 {name=l1288 lab=net66}
C {devices/lab_pin.sym} 9269 3190 0 0 {name=l1289 lab=net206}
C {devices/lab_pin.sym} 9269 3230 1 0 {name=l1290 lab=_256_}
C {devices/lab_pin.sym} 9349 3170 0 1 {name=l1291 lab=_045_}
C {devices/lab_pin.sym} 9749 3150 0 0 {name=l1292 lab=net64}
C {devices/lab_pin.sym} 9749 3190 0 0 {name=l1293 lab=net151}
C {devices/lab_pin.sym} 9749 3230 1 0 {name=l1294 lab=_256_}
C {devices/lab_pin.sym} 9829 3170 0 1 {name=l1295 lab=_046_}
C {devices/lab_pin.sym} 10229 3150 0 0 {name=l1296 lab=net62}
C {devices/lab_pin.sym} 10229 3190 0 0 {name=l1297 lab=net194}
C {devices/lab_pin.sym} 10229 3230 1 0 {name=l1298 lab=_256_}
C {devices/lab_pin.sym} 10309 3170 0 1 {name=l1299 lab=_047_}
C {devices/lab_pin.sym} 10709 3150 0 0 {name=l1300 lab=net80}
C {devices/lab_pin.sym} 10709 3190 0 0 {name=l1301 lab=net188}
C {devices/lab_pin.sym} 10709 3230 1 0 {name=l1302 lab=_256_}
C {devices/lab_pin.sym} 10789 3170 0 1 {name=l1303 lab=_048_}
C {devices/lab_pin.sym} 11189 3150 0 0 {name=l1304 lab=net78}
C {devices/lab_pin.sym} 11189 3190 0 0 {name=l1305 lab=net181}
C {devices/lab_pin.sym} 11189 3230 1 0 {name=l1306 lab=_256_}
C {devices/lab_pin.sym} 11269 3170 0 1 {name=l1307 lab=_049_}
C {devices/lab_pin.sym} 11669 3150 0 0 {name=l1308 lab=net72}
C {devices/lab_pin.sym} 11669 3190 0 0 {name=l1309 lab=net200}
C {devices/lab_pin.sym} 11669 3230 1 0 {name=l1310 lab=_258_}
C {devices/lab_pin.sym} 11749 3170 0 1 {name=l1311 lab=_050_}
C {devices/lab_pin.sym} 149 3410 0 0 {name=l1312 lab=net70}
C {devices/lab_pin.sym} 149 3450 0 0 {name=l1313 lab=net179}
C {devices/lab_pin.sym} 149 3490 1 0 {name=l1314 lab=_258_}
C {devices/lab_pin.sym} 229 3430 0 1 {name=l1315 lab=_051_}
C {devices/lab_pin.sym} 629 3410 0 0 {name=l1316 lab=net68}
C {devices/lab_pin.sym} 629 3450 0 0 {name=l1317 lab=net173}
C {devices/lab_pin.sym} 629 3490 1 0 {name=l1318 lab=_258_}
C {devices/lab_pin.sym} 709 3430 0 1 {name=l1319 lab=_052_}
C {devices/lab_pin.sym} 1109 3410 0 0 {name=l1320 lab=net66}
C {devices/lab_pin.sym} 1109 3450 0 0 {name=l1321 lab=net204}
C {devices/lab_pin.sym} 1109 3490 1 0 {name=l1322 lab=_258_}
C {devices/lab_pin.sym} 1189 3430 0 1 {name=l1323 lab=_053_}
C {devices/lab_pin.sym} 1589 3410 0 0 {name=l1324 lab=net64}
C {devices/lab_pin.sym} 1589 3450 0 0 {name=l1325 lab=net153}
C {devices/lab_pin.sym} 1589 3490 1 0 {name=l1326 lab=_258_}
C {devices/lab_pin.sym} 1669 3430 0 1 {name=l1327 lab=_054_}
C {devices/lab_pin.sym} 2069 3410 0 0 {name=l1328 lab=net62}
C {devices/lab_pin.sym} 2069 3450 0 0 {name=l1329 lab=net126}
C {devices/lab_pin.sym} 2069 3490 1 0 {name=l1330 lab=_258_}
C {devices/lab_pin.sym} 2149 3430 0 1 {name=l1331 lab=_055_}
C {devices/lab_pin.sym} 2549 3410 0 0 {name=l1332 lab=net80}
C {devices/lab_pin.sym} 2549 3450 0 0 {name=l1333 lab=net197}
C {devices/lab_pin.sym} 2549 3490 1 0 {name=l1334 lab=_258_}
C {devices/lab_pin.sym} 2629 3430 0 1 {name=l1335 lab=_056_}
C {devices/lab_pin.sym} 3029 3410 0 0 {name=l1336 lab=net78}
C {devices/lab_pin.sym} 3029 3450 0 0 {name=l1337 lab=net199}
C {devices/lab_pin.sym} 3029 3490 1 0 {name=l1338 lab=_258_}
C {devices/lab_pin.sym} 3109 3430 0 1 {name=l1339 lab=_057_}
C {devices/lab_pin.sym} 3509 3410 0 0 {name=l1340 lab=net73}
C {devices/lab_pin.sym} 3509 3450 0 0 {name=l1341 lab=net175}
C {devices/lab_pin.sym} 3509 3490 1 0 {name=l1342 lab=_259_}
C {devices/lab_pin.sym} 3589 3430 0 1 {name=l1343 lab=_058_}
C {devices/lab_pin.sym} 3989 3410 0 0 {name=l1344 lab=net70}
C {devices/lab_pin.sym} 3989 3450 0 0 {name=l1345 lab=net209}
C {devices/lab_pin.sym} 3989 3490 1 0 {name=l1346 lab=_259_}
C {devices/lab_pin.sym} 4069 3430 0 1 {name=l1347 lab=_059_}
C {devices/lab_pin.sym} 4469 3410 0 0 {name=l1348 lab=net69}
C {devices/lab_pin.sym} 4469 3450 0 0 {name=l1349 lab=net180}
C {devices/lab_pin.sym} 4469 3490 1 0 {name=l1350 lab=_259_}
C {devices/lab_pin.sym} 4549 3430 0 1 {name=l1351 lab=_060_}
C {devices/lab_pin.sym} 4949 3410 0 0 {name=l1352 lab=net66}
C {devices/lab_pin.sym} 4949 3450 0 0 {name=l1353 lab=net168}
C {devices/lab_pin.sym} 4949 3490 1 0 {name=l1354 lab=_259_}
C {devices/lab_pin.sym} 5029 3430 0 1 {name=l1355 lab=_061_}
C {devices/lab_pin.sym} 5429 3410 0 0 {name=l1356 lab=net64}
C {devices/lab_pin.sym} 5429 3450 0 0 {name=l1357 lab=net195}
C {devices/lab_pin.sym} 5429 3490 1 0 {name=l1358 lab=_259_}
C {devices/lab_pin.sym} 5509 3430 0 1 {name=l1359 lab=_062_}
C {devices/lab_pin.sym} 5909 3410 0 0 {name=l1360 lab=net62}
C {devices/lab_pin.sym} 5909 3450 0 0 {name=l1361 lab=net187}
C {devices/lab_pin.sym} 5909 3490 1 0 {name=l1362 lab=_259_}
C {devices/lab_pin.sym} 5989 3430 0 1 {name=l1363 lab=_063_}
C {devices/lab_pin.sym} 6389 3410 0 0 {name=l1364 lab=net80}
C {devices/lab_pin.sym} 6389 3450 0 0 {name=l1365 lab=net124}
C {devices/lab_pin.sym} 6389 3490 1 0 {name=l1366 lab=_259_}
C {devices/lab_pin.sym} 6469 3430 0 1 {name=l1367 lab=_064_}
C {devices/lab_pin.sym} 6869 3410 0 0 {name=l1368 lab=net78}
C {devices/lab_pin.sym} 6869 3450 0 0 {name=l1369 lab=net155}
C {devices/lab_pin.sym} 6869 3490 1 0 {name=l1370 lab=_259_}
C {devices/lab_pin.sym} 6949 3430 0 1 {name=l1371 lab=_065_}
C {devices/lab_pin.sym} 7349 3410 0 0 {name=l1372 lab=net72}
C {devices/lab_pin.sym} 7349 3450 0 0 {name=l1373 lab=net84}
C {devices/lab_pin.sym} 7349 3490 1 0 {name=l1374 lab=_260_}
C {devices/lab_pin.sym} 7429 3430 0 1 {name=l1375 lab=_066_}
C {devices/lab_pin.sym} 7829 3410 0 0 {name=l1376 lab=net71}
C {devices/lab_pin.sym} 7829 3450 0 0 {name=l1377 lab=net93}
C {devices/lab_pin.sym} 7829 3490 1 0 {name=l1378 lab=_260_}
C {devices/lab_pin.sym} 7909 3430 0 1 {name=l1379 lab=_067_}
C {devices/lab_pin.sym} 8309 3410 0 0 {name=l1380 lab=net69}
C {devices/lab_pin.sym} 8309 3450 0 0 {name=l1381 lab=net184}
C {devices/lab_pin.sym} 8309 3490 1 0 {name=l1382 lab=_260_}
C {devices/lab_pin.sym} 8389 3430 0 1 {name=l1383 lab=_068_}
C {devices/lab_pin.sym} 8789 3410 0 0 {name=l1384 lab=net67}
C {devices/lab_pin.sym} 8789 3450 0 0 {name=l1385 lab=net150}
C {devices/lab_pin.sym} 8789 3490 1 0 {name=l1386 lab=_260_}
C {devices/lab_pin.sym} 8869 3430 0 1 {name=l1387 lab=_069_}
C {devices/lab_pin.sym} 9269 3410 0 0 {name=l1388 lab=net65}
C {devices/lab_pin.sym} 9269 3450 0 0 {name=l1389 lab=net185}
C {devices/lab_pin.sym} 9269 3490 1 0 {name=l1390 lab=_260_}
C {devices/lab_pin.sym} 9349 3430 0 1 {name=l1391 lab=_070_}
C {devices/lab_pin.sym} 9749 3410 0 0 {name=l1392 lab=net63}
C {devices/lab_pin.sym} 9749 3450 0 0 {name=l1393 lab=net167}
C {devices/lab_pin.sym} 9749 3490 1 0 {name=l1394 lab=_260_}
C {devices/lab_pin.sym} 9829 3430 0 1 {name=l1395 lab=_071_}
C {devices/lab_pin.sym} 10229 3410 0 0 {name=l1396 lab=net81}
C {devices/lab_pin.sym} 10229 3450 0 0 {name=l1397 lab=net207}
C {devices/lab_pin.sym} 10229 3490 1 0 {name=l1398 lab=_260_}
C {devices/lab_pin.sym} 10309 3430 0 1 {name=l1399 lab=_072_}
C {devices/lab_pin.sym} 10709 3410 0 0 {name=l1400 lab=net79}
C {devices/lab_pin.sym} 10709 3450 0 0 {name=l1401 lab=net91}
C {devices/lab_pin.sym} 10709 3490 1 0 {name=l1402 lab=_260_}
C {devices/lab_pin.sym} 10789 3430 0 1 {name=l1403 lab=_073_}
C {devices/lab_pin.sym} 11189 3410 0 0 {name=l1404 lab=net73}
C {devices/lab_pin.sym} 11189 3450 0 0 {name=l1405 lab=net123}
C {devices/lab_pin.sym} 11189 3490 1 0 {name=l1406 lab=_261_}
C {devices/lab_pin.sym} 11269 3430 0 1 {name=l1407 lab=_074_}
C {devices/lab_pin.sym} 11669 3410 0 0 {name=l1408 lab=net71}
C {devices/lab_pin.sym} 11669 3450 0 0 {name=l1409 lab=net125}
C {devices/lab_pin.sym} 11669 3490 1 0 {name=l1410 lab=_261_}
C {devices/lab_pin.sym} 11749 3430 0 1 {name=l1411 lab=_075_}
C {devices/lab_pin.sym} 149 3670 0 0 {name=l1412 lab=net69}
C {devices/lab_pin.sym} 149 3710 0 0 {name=l1413 lab=net103}
C {devices/lab_pin.sym} 149 3750 1 0 {name=l1414 lab=_261_}
C {devices/lab_pin.sym} 229 3690 0 1 {name=l1415 lab=_076_}
C {devices/lab_pin.sym} 629 3670 0 0 {name=l1416 lab=net67}
C {devices/lab_pin.sym} 629 3710 0 0 {name=l1417 lab=net119}
C {devices/lab_pin.sym} 629 3750 1 0 {name=l1418 lab=_261_}
C {devices/lab_pin.sym} 709 3690 0 1 {name=l1419 lab=_077_}
C {devices/lab_pin.sym} 1109 3670 0 0 {name=l1420 lab=net65}
C {devices/lab_pin.sym} 1109 3710 0 0 {name=l1421 lab=net135}
C {devices/lab_pin.sym} 1109 3750 1 0 {name=l1422 lab=_261_}
C {devices/lab_pin.sym} 1189 3690 0 1 {name=l1423 lab=_078_}
C {devices/lab_pin.sym} 1589 3670 0 0 {name=l1424 lab=net63}
C {devices/lab_pin.sym} 1589 3710 0 0 {name=l1425 lab=net148}
C {devices/lab_pin.sym} 1589 3750 1 0 {name=l1426 lab=_261_}
C {devices/lab_pin.sym} 1669 3690 0 1 {name=l1427 lab=_079_}
C {devices/lab_pin.sym} 2069 3670 0 0 {name=l1428 lab=net81}
C {devices/lab_pin.sym} 2069 3710 0 0 {name=l1429 lab=net127}
C {devices/lab_pin.sym} 2069 3750 1 0 {name=l1430 lab=_261_}
C {devices/lab_pin.sym} 2149 3690 0 1 {name=l1431 lab=_080_}
C {devices/lab_pin.sym} 2549 3670 0 0 {name=l1432 lab=net79}
C {devices/lab_pin.sym} 2549 3710 0 0 {name=l1433 lab=net208}
C {devices/lab_pin.sym} 2549 3750 1 0 {name=l1434 lab=_261_}
C {devices/lab_pin.sym} 2629 3690 0 1 {name=l1435 lab=_081_}
C {devices/lab_pin.sym} 3029 3670 0 0 {name=l1436 lab=net73}
C {devices/lab_pin.sym} 3029 3710 0 0 {name=l1437 lab=net171}
C {devices/lab_pin.sym} 3029 3750 1 0 {name=l1438 lab=_263_}
C {devices/lab_pin.sym} 3109 3690 0 1 {name=l1439 lab=_082_}
C {devices/lab_pin.sym} 3509 3670 0 0 {name=l1440 lab=net71}
C {devices/lab_pin.sym} 3509 3710 0 0 {name=l1441 lab=net88}
C {devices/lab_pin.sym} 3509 3750 1 0 {name=l1442 lab=_263_}
C {devices/lab_pin.sym} 3589 3690 0 1 {name=l1443 lab=_083_}
C {devices/lab_pin.sym} 3989 3670 0 0 {name=l1444 lab=net68}
C {devices/lab_pin.sym} 3989 3710 0 0 {name=l1445 lab=net99}
C {devices/lab_pin.sym} 3989 3750 1 0 {name=l1446 lab=_263_}
C {devices/lab_pin.sym} 4069 3690 0 1 {name=l1447 lab=_084_}
C {devices/lab_pin.sym} 4469 3670 0 0 {name=l1448 lab=net67}
C {devices/lab_pin.sym} 4469 3710 0 0 {name=l1449 lab=net178}
C {devices/lab_pin.sym} 4469 3750 1 0 {name=l1450 lab=_263_}
C {devices/lab_pin.sym} 4549 3690 0 1 {name=l1451 lab=_085_}
C {devices/lab_pin.sym} 4949 3670 0 0 {name=l1452 lab=net65}
C {devices/lab_pin.sym} 4949 3710 0 0 {name=l1453 lab=net106}
C {devices/lab_pin.sym} 4949 3750 1 0 {name=l1454 lab=_263_}
C {devices/lab_pin.sym} 5029 3690 0 1 {name=l1455 lab=_086_}
C {devices/lab_pin.sym} 5429 3670 0 0 {name=l1456 lab=net63}
C {devices/lab_pin.sym} 5429 3710 0 0 {name=l1457 lab=net201}
C {devices/lab_pin.sym} 5429 3750 1 0 {name=l1458 lab=_263_}
C {devices/lab_pin.sym} 5509 3690 0 1 {name=l1459 lab=_087_}
C {devices/lab_pin.sym} 5909 3670 0 0 {name=l1460 lab=net81}
C {devices/lab_pin.sym} 5909 3710 0 0 {name=l1461 lab=net86}
C {devices/lab_pin.sym} 5909 3750 1 0 {name=l1462 lab=_263_}
C {devices/lab_pin.sym} 5989 3690 0 1 {name=l1463 lab=_088_}
C {devices/lab_pin.sym} 6389 3670 0 0 {name=l1464 lab=net79}
C {devices/lab_pin.sym} 6389 3710 0 0 {name=l1465 lab=net182}
C {devices/lab_pin.sym} 6389 3750 1 0 {name=l1466 lab=_263_}
C {devices/lab_pin.sym} 6469 3690 0 1 {name=l1467 lab=_089_}
C {devices/lab_pin.sym} 6869 3670 0 0 {name=l1468 lab=net73}
C {devices/lab_pin.sym} 6869 3710 0 0 {name=l1469 lab=net114}
C {devices/lab_pin.sym} 6869 3750 1 0 {name=l1470 lab=_264_}
C {devices/lab_pin.sym} 6949 3690 0 1 {name=l1471 lab=_090_}
C {devices/lab_pin.sym} 7349 3670 0 0 {name=l1472 lab=net71}
C {devices/lab_pin.sym} 7349 3710 0 0 {name=l1473 lab=net129}
C {devices/lab_pin.sym} 7349 3750 1 0 {name=l1474 lab=_264_}
C {devices/lab_pin.sym} 7429 3690 0 1 {name=l1475 lab=_091_}
C {devices/lab_pin.sym} 7829 3670 0 0 {name=l1476 lab=net68}
C {devices/lab_pin.sym} 7829 3710 0 0 {name=l1477 lab=net108}
C {devices/lab_pin.sym} 7829 3750 1 0 {name=l1478 lab=_264_}
C {devices/lab_pin.sym} 7909 3690 0 1 {name=l1479 lab=_092_}
C {devices/lab_pin.sym} 8309 3670 0 0 {name=l1480 lab=net67}
C {devices/lab_pin.sym} 8309 3710 0 0 {name=l1481 lab=net118}
C {devices/lab_pin.sym} 8309 3750 1 0 {name=l1482 lab=_264_}
C {devices/lab_pin.sym} 8389 3690 0 1 {name=l1483 lab=_093_}
C {devices/lab_pin.sym} 8789 3670 0 0 {name=l1484 lab=net65}
C {devices/lab_pin.sym} 8789 3710 0 0 {name=l1485 lab=net115}
C {devices/lab_pin.sym} 8789 3750 1 0 {name=l1486 lab=_264_}
C {devices/lab_pin.sym} 8869 3690 0 1 {name=l1487 lab=_094_}
C {devices/lab_pin.sym} 9269 3670 0 0 {name=l1488 lab=net63}
C {devices/lab_pin.sym} 9269 3710 0 0 {name=l1489 lab=net132}
C {devices/lab_pin.sym} 9269 3750 1 0 {name=l1490 lab=_264_}
C {devices/lab_pin.sym} 9349 3690 0 1 {name=l1491 lab=_095_}
C {devices/lab_pin.sym} 9749 3670 0 0 {name=l1492 lab=net81}
C {devices/lab_pin.sym} 9749 3710 0 0 {name=l1493 lab=net138}
C {devices/lab_pin.sym} 9749 3750 1 0 {name=l1494 lab=_264_}
C {devices/lab_pin.sym} 9829 3690 0 1 {name=l1495 lab=_096_}
C {devices/lab_pin.sym} 10229 3670 0 0 {name=l1496 lab=net79}
C {devices/lab_pin.sym} 10229 3710 0 0 {name=l1497 lab=net210}
C {devices/lab_pin.sym} 10229 3750 1 0 {name=l1498 lab=_264_}
C {devices/lab_pin.sym} 10309 3690 0 1 {name=l1499 lab=_097_}
C {devices/lab_pin.sym} 10709 3670 0 0 {name=l1500 lab=net73}
C {devices/lab_pin.sym} 10709 3710 0 0 {name=l1501 lab=net137}
C {devices/lab_pin.sym} 10709 3750 1 0 {name=l1502 lab=_265_}
C {devices/lab_pin.sym} 10789 3690 0 1 {name=l1503 lab=_098_}
C {devices/lab_pin.sym} 11189 3670 0 0 {name=l1504 lab=net71}
C {devices/lab_pin.sym} 11189 3710 0 0 {name=l1505 lab=net196}
C {devices/lab_pin.sym} 11189 3750 1 0 {name=l1506 lab=_265_}
C {devices/lab_pin.sym} 11269 3690 0 1 {name=l1507 lab=_099_}
C {devices/lab_pin.sym} 11669 3670 0 0 {name=l1508 lab=net68}
C {devices/lab_pin.sym} 11669 3710 0 0 {name=l1509 lab=net165}
C {devices/lab_pin.sym} 11669 3750 1 0 {name=l1510 lab=_265_}
C {devices/lab_pin.sym} 11749 3690 0 1 {name=l1511 lab=_100_}
C {devices/lab_pin.sym} 149 3930 0 0 {name=l1512 lab=net67}
C {devices/lab_pin.sym} 149 3970 0 0 {name=l1513 lab=net146}
C {devices/lab_pin.sym} 149 4010 1 0 {name=l1514 lab=_265_}
C {devices/lab_pin.sym} 229 3950 0 1 {name=l1515 lab=_101_}
C {devices/lab_pin.sym} 629 3930 0 0 {name=l1516 lab=net65}
C {devices/lab_pin.sym} 629 3970 0 0 {name=l1517 lab=net147}
C {devices/lab_pin.sym} 629 4010 1 0 {name=l1518 lab=_265_}
C {devices/lab_pin.sym} 709 3950 0 1 {name=l1519 lab=_102_}
C {devices/lab_pin.sym} 1109 3930 0 0 {name=l1520 lab=net63}
C {devices/lab_pin.sym} 1109 3970 0 0 {name=l1521 lab=net174}
C {devices/lab_pin.sym} 1109 4010 1 0 {name=l1522 lab=_265_}
C {devices/lab_pin.sym} 1189 3950 0 1 {name=l1523 lab=_103_}
C {devices/lab_pin.sym} 1589 3930 0 0 {name=l1524 lab=net81}
C {devices/lab_pin.sym} 1589 3970 0 0 {name=l1525 lab=net130}
C {devices/lab_pin.sym} 1589 4010 1 0 {name=l1526 lab=_265_}
C {devices/lab_pin.sym} 1669 3950 0 1 {name=l1527 lab=_104_}
C {devices/lab_pin.sym} 2069 3930 0 0 {name=l1528 lab=net79}
C {devices/lab_pin.sym} 2069 3970 0 0 {name=l1529 lab=net139}
C {devices/lab_pin.sym} 2069 4010 1 0 {name=l1530 lab=_265_}
C {devices/lab_pin.sym} 2149 3950 0 1 {name=l1531 lab=_105_}
C {devices/lab_pin.sym} 2549 3930 0 0 {name=l1532 lab=net73}
C {devices/lab_pin.sym} 2549 3970 0 0 {name=l1533 lab=net158}
C {devices/lab_pin.sym} 2549 4010 1 0 {name=l1534 lab=_266_}
C {devices/lab_pin.sym} 2629 3950 0 1 {name=l1535 lab=_106_}
C {devices/lab_pin.sym} 3029 3930 0 0 {name=l1536 lab=net71}
C {devices/lab_pin.sym} 3029 3970 0 0 {name=l1537 lab=net110}
C {devices/lab_pin.sym} 3029 4010 1 0 {name=l1538 lab=_266_}
C {devices/lab_pin.sym} 3109 3950 0 1 {name=l1539 lab=_107_}
C {devices/lab_pin.sym} 3509 3930 0 0 {name=l1540 lab=net68}
C {devices/lab_pin.sym} 3509 3970 0 0 {name=l1541 lab=net176}
C {devices/lab_pin.sym} 3509 4010 1 0 {name=l1542 lab=_266_}
C {devices/lab_pin.sym} 3589 3950 0 1 {name=l1543 lab=_108_}
C {devices/lab_pin.sym} 3989 3930 0 0 {name=l1544 lab=net67}
C {devices/lab_pin.sym} 3989 3970 0 0 {name=l1545 lab=net140}
C {devices/lab_pin.sym} 3989 4010 1 0 {name=l1546 lab=_266_}
C {devices/lab_pin.sym} 4069 3950 0 1 {name=l1547 lab=_109_}
C {devices/lab_pin.sym} 4469 3930 0 0 {name=l1548 lab=net65}
C {devices/lab_pin.sym} 4469 3970 0 0 {name=l1549 lab=net87}
C {devices/lab_pin.sym} 4469 4010 1 0 {name=l1550 lab=_266_}
C {devices/lab_pin.sym} 4549 3950 0 1 {name=l1551 lab=_110_}
C {devices/lab_pin.sym} 4949 3930 0 0 {name=l1552 lab=net63}
C {devices/lab_pin.sym} 4949 3970 0 0 {name=l1553 lab=net190}
C {devices/lab_pin.sym} 4949 4010 1 0 {name=l1554 lab=_266_}
C {devices/lab_pin.sym} 5029 3950 0 1 {name=l1555 lab=_111_}
C {devices/lab_pin.sym} 5429 3930 0 0 {name=l1556 lab=net81}
C {devices/lab_pin.sym} 5429 3970 0 0 {name=l1557 lab=net128}
C {devices/lab_pin.sym} 5429 4010 1 0 {name=l1558 lab=_266_}
C {devices/lab_pin.sym} 5509 3950 0 1 {name=l1559 lab=_112_}
C {devices/lab_pin.sym} 5909 3930 0 0 {name=l1560 lab=net79}
C {devices/lab_pin.sym} 5909 3970 0 0 {name=l1561 lab=net202}
C {devices/lab_pin.sym} 5909 4010 1 0 {name=l1562 lab=_266_}
C {devices/lab_pin.sym} 5989 3950 0 1 {name=l1563 lab=_113_}
C {devices/lab_pin.sym} 6389 3930 0 0 {name=l1564 lab=net72}
C {devices/lab_pin.sym} 6389 3970 0 0 {name=l1565 lab=net186}
C {devices/lab_pin.sym} 6389 4010 1 0 {name=l1566 lab=_267_}
C {devices/lab_pin.sym} 6469 3950 0 1 {name=l1567 lab=_114_}
C {devices/lab_pin.sym} 6869 3930 0 0 {name=l1568 lab=net70}
C {devices/lab_pin.sym} 6869 3970 0 0 {name=l1569 lab=net160}
C {devices/lab_pin.sym} 6869 4010 1 0 {name=l1570 lab=_267_}
C {devices/lab_pin.sym} 6949 3950 0 1 {name=l1571 lab=_115_}
C {devices/lab_pin.sym} 7349 3930 0 0 {name=l1572 lab=net69}
C {devices/lab_pin.sym} 7349 3970 0 0 {name=l1573 lab=net101}
C {devices/lab_pin.sym} 7349 4010 1 0 {name=l1574 lab=_267_}
C {devices/lab_pin.sym} 7429 3950 0 1 {name=l1575 lab=_116_}
C {devices/lab_pin.sym} 7829 3930 0 0 {name=l1576 lab=net66}
C {devices/lab_pin.sym} 7829 3970 0 0 {name=l1577 lab=net166}
C {devices/lab_pin.sym} 7829 4010 1 0 {name=l1578 lab=_267_}
C {devices/lab_pin.sym} 7909 3950 0 1 {name=l1579 lab=_117_}
C {devices/lab_pin.sym} 8309 3930 0 0 {name=l1580 lab=net64}
C {devices/lab_pin.sym} 8309 3970 0 0 {name=l1581 lab=net97}
C {devices/lab_pin.sym} 8309 4010 1 0 {name=l1582 lab=_267_}
C {devices/lab_pin.sym} 8389 3950 0 1 {name=l1583 lab=_118_}
C {devices/lab_pin.sym} 8789 3930 0 0 {name=l1584 lab=net62}
C {devices/lab_pin.sym} 8789 3970 0 0 {name=l1585 lab=net95}
C {devices/lab_pin.sym} 8789 4010 1 0 {name=l1586 lab=_267_}
C {devices/lab_pin.sym} 8869 3950 0 1 {name=l1587 lab=_119_}
C {devices/lab_pin.sym} 9269 3930 0 0 {name=l1588 lab=net80}
C {devices/lab_pin.sym} 9269 3970 0 0 {name=l1589 lab=net163}
C {devices/lab_pin.sym} 9269 4010 1 0 {name=l1590 lab=_267_}
C {devices/lab_pin.sym} 9349 3950 0 1 {name=l1591 lab=_120_}
C {devices/lab_pin.sym} 9749 3930 0 0 {name=l1592 lab=net78}
C {devices/lab_pin.sym} 9749 3970 0 0 {name=l1593 lab=net96}
C {devices/lab_pin.sym} 9749 4010 1 0 {name=l1594 lab=_267_}
C {devices/lab_pin.sym} 9829 3950 0 1 {name=l1595 lab=_121_}
C {devices/lab_pin.sym} 10229 3930 0 0 {name=l1596 lab=net72}
C {devices/lab_pin.sym} 10229 3970 0 0 {name=l1597 lab=net157}
C {devices/lab_pin.sym} 10229 4010 1 0 {name=l1598 lab=_268_}
C {devices/lab_pin.sym} 10309 3950 0 1 {name=l1599 lab=_122_}
C {devices/lab_pin.sym} 10709 3930 0 0 {name=l1600 lab=net70}
C {devices/lab_pin.sym} 10709 3970 0 0 {name=l1601 lab=net144}
C {devices/lab_pin.sym} 10709 4010 1 0 {name=l1602 lab=_268_}
C {devices/lab_pin.sym} 10789 3950 0 1 {name=l1603 lab=_123_}
C {devices/lab_pin.sym} 11189 3930 0 0 {name=l1604 lab=net69}
C {devices/lab_pin.sym} 11189 3970 0 0 {name=l1605 lab=net183}
C {devices/lab_pin.sym} 11189 4010 1 0 {name=l1606 lab=_268_}
C {devices/lab_pin.sym} 11269 3950 0 1 {name=l1607 lab=_124_}
C {devices/lab_pin.sym} 11669 3930 0 0 {name=l1608 lab=net66}
C {devices/lab_pin.sym} 11669 3970 0 0 {name=l1609 lab=net211}
C {devices/lab_pin.sym} 11669 4010 1 0 {name=l1610 lab=_268_}
C {devices/lab_pin.sym} 11749 3950 0 1 {name=l1611 lab=_125_}
C {devices/lab_pin.sym} 149 4190 0 0 {name=l1612 lab=net64}
C {devices/lab_pin.sym} 149 4230 0 0 {name=l1613 lab=net169}
C {devices/lab_pin.sym} 149 4270 1 0 {name=l1614 lab=_268_}
C {devices/lab_pin.sym} 229 4210 0 1 {name=l1615 lab=_126_}
C {devices/lab_pin.sym} 629 4190 0 0 {name=l1616 lab=net62}
C {devices/lab_pin.sym} 629 4230 0 0 {name=l1617 lab=net161}
C {devices/lab_pin.sym} 629 4270 1 0 {name=l1618 lab=_268_}
C {devices/lab_pin.sym} 709 4210 0 1 {name=l1619 lab=_127_}
C {devices/lab_pin.sym} 1109 4190 0 0 {name=l1620 lab=net80}
C {devices/lab_pin.sym} 1109 4230 0 0 {name=l1621 lab=net117}
C {devices/lab_pin.sym} 1109 4270 1 0 {name=l1622 lab=_268_}
C {devices/lab_pin.sym} 1189 4210 0 1 {name=l1623 lab=_128_}
C {devices/lab_pin.sym} 1589 4190 0 0 {name=l1624 lab=net78}
C {devices/lab_pin.sym} 1589 4230 0 0 {name=l1625 lab=net189}
C {devices/lab_pin.sym} 1589 4270 1 0 {name=l1626 lab=_268_}
C {devices/lab_pin.sym} 1669 4210 0 1 {name=l1627 lab=_129_}
C {devices/lab_pin.sym} 2069 4190 0 0 {name=l1628 lab=_273_}
C {devices/lab_pin.sym} 2069 4230 0 0 {name=l1629 lab=_272_}
C {devices/lab_pin.sym} 2069 4270 1 0 {name=l1630 lab=net13}
C {devices/lab_pin.sym} 2149 4210 0 1 {name=l1631 lab=_130_}
C {devices/lab_pin.sym} 2549 4190 0 0 {name=l1632 lab=_296_}
C {devices/lab_pin.sym} 2549 4230 0 0 {name=l1633 lab=_271_}
C {devices/lab_pin.sym} 2549 4270 1 0 {name=l1634 lab=net214}
C {devices/lab_pin.sym} 2629 4210 0 1 {name=l1635 lab=_139_}
C {devices/lab_pin.sym} 3029 4190 0 0 {name=l1636 lab=net17}
C {devices/lab_pin.sym} 3029 4230 0 0 {name=l1637 lab=net58}
C {devices/lab_pin.sym} 3149 4210 0 1 {name=l1638 lab=_149_}
C {devices/lab_pin.sym} 3509 4190 0 0 {name=l1639 lab=rptr_0_}
C {devices/lab_pin.sym} 3509 4230 0 0 {name=l1640 lab=rptr_1_}
C {devices/lab_pin.sym} 3629 4210 0 1 {name=l1641 lab=_154_}
C {devices/lab_pin.sym} 3989 4190 0 0 {name=l1642 lab=_247_}
C {devices/lab_pin.sym} 3989 4230 0 0 {name=l1643 lab=_248_}
C {devices/lab_pin.sym} 4109 4210 0 1 {name=l1644 lab=_249_}
C {devices/lab_pin.sym} 4469 4190 0 0 {name=l1645 lab=_247_}
C {devices/lab_pin.sym} 4469 4230 0 0 {name=l1646 lab=_250_}
C {devices/lab_pin.sym} 4589 4210 0 1 {name=l1647 lab=_251_}
C {devices/lab_pin.sym} 4949 4190 0 0 {name=l1648 lab=_245_}
C {devices/lab_pin.sym} 4949 4230 0 0 {name=l1649 lab=_252_}
C {devices/lab_pin.sym} 5069 4210 0 1 {name=l1650 lab=_253_}
C {devices/lab_pin.sym} 5429 4190 0 0 {name=l1651 lab=_252_}
C {devices/lab_pin.sym} 5429 4230 0 0 {name=l1652 lab=_254_}
C {devices/lab_pin.sym} 5549 4210 0 1 {name=l1653 lab=_255_}
C {devices/lab_pin.sym} 5909 4190 0 0 {name=l1654 lab=_248_}
C {devices/lab_pin.sym} 5909 4230 0 0 {name=l1655 lab=_252_}
C {devices/lab_pin.sym} 6029 4210 0 1 {name=l1656 lab=_256_}
C {devices/lab_pin.sym} 6389 4190 0 0 {name=l1657 lab=wptr_3_}
C {devices/lab_pin.sym} 6389 4230 0 0 {name=l1658 lab=_257_}
C {devices/lab_pin.sym} 6509 4210 0 1 {name=l1659 lab=_258_}
C {devices/lab_pin.sym} 6869 4190 0 0 {name=l1660 lab=_245_}
C {devices/lab_pin.sym} 6869 4230 0 0 {name=l1661 lab=_247_}
C {devices/lab_pin.sym} 6989 4210 0 1 {name=l1662 lab=_267_}
C {devices/lab_pin.sym} 7349 4190 0 0 {name=l1663 lab=_247_}
C {devices/lab_pin.sym} 7349 4230 0 0 {name=l1664 lab=_254_}
C {devices/lab_pin.sym} 7469 4210 0 1 {name=l1665 lab=_268_}
C {devices/lab_pin.sym} 7829 4190 0 0 {name=l1666 lab=wptr_1_}
C {devices/lab_pin.sym} 7829 4230 0 0 {name=l1667 lab=_243_}
C {devices/lab_pin.sym} 7949 4210 0 1 {name=l1668 lab=_293_}
C {devices/lab_pin.sym} 8309 4190 0 0 {name=l1669 lab=rptr_0_}
C {devices/lab_pin.sym} 8309 4230 0 0 {name=l1670 lab=rptr_1_}
C {devices/lab_pin.sym} 8429 4210 0 1 {name=l1671 lab=_153_}
C {devices/lab_pin.sym} 8789 4190 0 0 {name=l1672 lab=rptr_1_}
C {devices/lab_pin.sym} 8789 4230 0 0 {name=l1673 lab=rptr_0_}
C {devices/lab_pin.sym} 8909 4210 0 1 {name=l1674 lab=_155_}
C {devices/lab_pin.sym} 9269 4190 0 0 {name=l1675 lab=_244_}
C {devices/lab_pin.sym} 9269 4230 0 0 {name=l1676 lab=_254_}
C {devices/lab_pin.sym} 9389 4210 0 1 {name=l1677 lab=_259_}
C {devices/lab_pin.sym} 9749 4190 0 0 {name=l1678 lab=_244_}
C {devices/lab_pin.sym} 9749 4230 0 0 {name=l1679 lab=_248_}
C {devices/lab_pin.sym} 9869 4210 0 1 {name=l1680 lab=_260_}
C {devices/lab_pin.sym} 10229 4190 0 0 {name=l1681 lab=_244_}
C {devices/lab_pin.sym} 10229 4230 0 0 {name=l1682 lab=_250_}
C {devices/lab_pin.sym} 10349 4210 0 1 {name=l1683 lab=_261_}
C {devices/lab_pin.sym} 10709 4190 0 0 {name=l1684 lab=wptr_3_}
C {devices/lab_pin.sym} 10709 4230 0 0 {name=l1685 lab=_257_}
C {devices/lab_pin.sym} 10829 4210 0 1 {name=l1686 lab=_266_}
C {devices/lab_pin.sym} 11189 4190 0 0 {name=l1687 lab=net17}
C {devices/lab_pin.sym} 11189 4230 0 0 {name=l1688 lab=_148_}
C {devices/lab_pin.sym} 11309 4210 0 1 {name=l1689 lab=net18}
C {devices/lab_pin.sym} 11669 4190 0 0 {name=l1690 lab=_144_}
C {devices/lab_pin.sym} 11669 4230 0 0 {name=l1691 lab=net83}
C {devices/lab_pin.sym} 11789 4210 0 1 {name=l1692 lab=_150_}
C {devices/lab_pin.sym} 149 4450 0 0 {name=l1693 lab=wptr_0_}
C {devices/lab_pin.sym} 149 4490 0 0 {name=l1694 lab=wptr_1_}
C {devices/lab_pin.sym} 269 4470 0 1 {name=l1695 lab=_245_}
C {devices/lab_pin.sym} 629 4450 0 0 {name=l1696 lab=net83}
C {devices/lab_pin.sym} 629 4490 0 0 {name=l1697 lab=_269_}
C {devices/lab_pin.sym} 749 4470 0 1 {name=l1698 lab=_271_}
C {devices/lab_pin.sym} 1109 4450 0 0 {name=l1699 lab=net83}
C {devices/lab_pin.sym} 1109 4490 0 0 {name=l1700 lab=_272_}
C {devices/lab_pin.sym} 1229 4470 0 1 {name=l1701 lab=_273_}
C {devices/lab_pin.sym} 1589 4450 0 0 {name=l1702 lab=_146_}
C {devices/lab_pin.sym} 1589 4490 0 0 {name=l1703 lab=net43}
C {devices/lab_pin.sym} 1709 4470 0 1 {name=l1704 lab=_298_}
C {devices/lab_pin.sym} 2069 4450 0 0 {name=l1705 lab=_297_}
C {devices/lab_pin.sym} 2069 4490 0 0 {name=l1706 lab=_298_}
C {devices/lab_pin.sym} 2189 4470 0 1 {name=l1707 lab=_299_}
C {devices/lab_pin.sym} 2549 4450 0 0 {name=l1708 lab=_300_}
C {devices/lab_pin.sym} 2549 4490 0 0 {name=l1709 lab=_301_}
C {devices/lab_pin.sym} 2669 4470 0 1 {name=l1710 lab=_142_}
C {devices/lab_pin.sym} 3029 4450 0 0 {name=l1711 lab=net82}
C {devices/lab_pin.sym} 3029 4490 0 0 {name=l1712 lab=_257_}
C {devices/lab_pin.sym} 3029 4530 0 0 {name=l1713 lab=_294_}
C {devices/lab_pin.sym} 3149 4490 0 1 {name=l1714 lab=_137_}
C {devices/lab_pin.sym} 3509 4450 0 0 {name=l1715 lab=net13}
C {devices/lab_pin.sym} 3509 4490 0 0 {name=l1716 lab=net14}
C {devices/lab_pin.sym} 3509 4530 0 0 {name=l1717 lab=net16}
C {devices/lab_pin.sym} 3509 4570 0 0 {name=l1718 lab=net15}
C {devices/lab_pin.sym} 3629 4510 0 1 {name=l1719 lab=_147_}
C {devices/lab_pin.sym} 3989 4450 0 0 {name=l1720 lab=_145_}
C {devices/lab_pin.sym} 3989 4490 0 0 {name=l1721 lab=_160_}
C {devices/lab_pin.sym} 3989 4530 0 0 {name=l1722 lab=_166_}
C {devices/lab_pin.sym} 4149 4490 0 1 {name=l1723 lab=net21}
C {devices/lab_pin.sym} 4469 4450 0 0 {name=l1724 lab=mem_4__4_}
C {devices/lab_pin.sym} 4469 4490 0 0 {name=l1725 lab=net54}
C {devices/lab_pin.sym} 4469 4530 0 0 {name=l1726 lab=net60}
C {devices/lab_pin.sym} 4629 4490 0 1 {name=l1727 lab=_208_}
C {devices/lab_pin.sym} 4949 4450 0 0 {name=l1728 lab=_145_}
C {devices/lab_pin.sym} 4949 4490 0 0 {name=l1729 lab=_203_}
C {devices/lab_pin.sym} 4949 4530 0 0 {name=l1730 lab=_209_}
C {devices/lab_pin.sym} 5109 4490 0 1 {name=l1731 lab=net25}
C {devices/lab_pin.sym} 5429 4450 0 0 {name=l1732 lab=net2}
C {devices/lab_pin.sym} 5429 4490 0 0 {name=l1733 lab=_149_}
C {devices/lab_pin.sym} 5429 4530 0 0 {name=l1734 lab=net12}
C {devices/lab_pin.sym} 5589 4490 0 1 {name=l1735 lab=_242_}
C {devices/lab_pin.sym} 5909 4450 0 0 {name=l1736 lab=net17}
C {devices/lab_pin.sym} 5909 4490 0 0 {name=l1737 lab=_148_}
C {devices/lab_pin.sym} 5909 4530 0 0 {name=l1738 lab=net2}
C {devices/lab_pin.sym} 6069 4490 0 1 {name=l1739 lab=_269_}
C {devices/lab_pin.sym} 6389 4450 0 0 {name=l1740 lab=_150_}
C {devices/lab_pin.sym} 6389 4490 0 0 {name=l1741 lab=_271_}
C {devices/lab_pin.sym} 6389 4530 0 0 {name=l1742 lab=_270_}
C {devices/lab_pin.sym} 6549 4490 0 1 {name=l1743 lab=_272_}
C {devices/lab_pin.sym} 6869 4450 0 0 {name=l1744 lab=_243_}
C {devices/lab_pin.sym} 6869 4490 0 0 {name=l1745 lab=_269_}
C {devices/lab_pin.sym} 6869 4530 0 0 {name=l1746 lab=net14}
C {devices/lab_pin.sym} 7029 4490 0 1 {name=l1747 lab=_274_}
C {devices/lab_pin.sym} 7349 4450 0 0 {name=l1748 lab=net16}
C {devices/lab_pin.sym} 7349 4490 0 0 {name=l1749 lab=net15}
C {devices/lab_pin.sym} 7349 4530 0 0 {name=l1750 lab=_270_}
C {devices/lab_pin.sym} 7509 4490 0 1 {name=l1751 lab=_287_}
C {devices/lab_pin.sym} 7829 4450 0 0 {name=l1752 lab=wptr_0_}
C {devices/lab_pin.sym} 7829 4490 0 0 {name=l1753 lab=_242_}
C {devices/lab_pin.sym} 7829 4530 0 0 {name=l1754 lab=_291_}
C {devices/lab_pin.sym} 7989 4490 0 1 {name=l1755 lab=_135_}
C {devices/lab_pin.sym} 8309 4450 0 0 {name=l1756 lab=_279_}
C {devices/lab_pin.sym} 8309 4490 0 0 {name=l1757 lab=_281_}
C {devices/lab_pin.sym} 8309 4530 0 0 {name=l1758 lab=_284_}
C {devices/lab_pin.sym} 8469 4490 0 1 {name=l1759 lab=_286_}
C {devices/lab_pin.sym} 8789 4450 0 0 {name=l1760 lab=net82}
C {devices/lab_pin.sym} 8789 4490 0 0 {name=l1761 lab=_293_}
C {devices/lab_pin.sym} 8789 4530 0 0 {name=l1762 lab=_292_}
C {devices/lab_pin.sym} 8949 4490 0 1 {name=l1763 lab=_136_}
C {devices/lab_pin.sym} 9269 4450 0 0 {name=l1764 lab=mem_8__0_}
C {devices/lab_pin.sym} 9269 4490 0 0 {name=l1765 lab=net52}
C {devices/lab_pin.sym} 9269 4530 0 0 {name=l1766 lab=net44}
C {devices/lab_pin.sym} 9269 4570 0 0 {name=l1767 lab=mem_10__0_}
C {devices/lab_pin.sym} 9429 4510 0 1 {name=l1768 lab=_156_}
C {devices/lab_pin.sym} 9749 4450 0 0 {name=l1769 lab=mem_12__0_}
C {devices/lab_pin.sym} 9749 4490 0 0 {name=l1770 lab=net52}
C {devices/lab_pin.sym} 9749 4530 0 0 {name=l1771 lab=net30}
C {devices/lab_pin.sym} 9749 4570 0 0 {name=l1772 lab=mem_13__0_}
C {devices/lab_pin.sym} 9909 4510 0 1 {name=l1773 lab=_158_}
C {devices/lab_pin.sym} 10229 4450 0 0 {name=l1774 lab=mem_4__0_}
C {devices/lab_pin.sym} 10229 4490 0 0 {name=l1775 lab=net51}
C {devices/lab_pin.sym} 10229 4530 0 0 {name=l1776 lab=net47}
C {devices/lab_pin.sym} 10229 4570 0 0 {name=l1777 lab=mem_6__0_}
C {devices/lab_pin.sym} 10389 4510 0 1 {name=l1778 lab=_161_}
C {devices/lab_pin.sym} 10709 4450 0 0 {name=l1779 lab=mem_8__1_}
C {devices/lab_pin.sym} 10709 4490 0 0 {name=l1780 lab=net52}
C {devices/lab_pin.sym} 10709 4530 0 0 {name=l1781 lab=net31}
C {devices/lab_pin.sym} 10709 4570 0 0 {name=l1782 lab=mem_9__1_}
C {devices/lab_pin.sym} 10869 4510 0 1 {name=l1783 lab=_167_}
C {devices/lab_pin.sym} 11189 4450 0 0 {name=l1784 lab=mem_12__1_}
C {devices/lab_pin.sym} 11189 4490 0 0 {name=l1785 lab=net52}
C {devices/lab_pin.sym} 11189 4530 0 0 {name=l1786 lab=net31}
C {devices/lab_pin.sym} 11189 4570 0 0 {name=l1787 lab=mem_13__1_}
C {devices/lab_pin.sym} 11349 4510 0 1 {name=l1788 lab=_169_}
C {devices/lab_pin.sym} 11669 4450 0 0 {name=l1789 lab=mem_2__1_}
C {devices/lab_pin.sym} 11669 4490 0 0 {name=l1790 lab=net47}
C {devices/lab_pin.sym} 11669 4530 0 0 {name=l1791 lab=net40}
C {devices/lab_pin.sym} 11669 4570 0 0 {name=l1792 lab=mem_3__1_}
C {devices/lab_pin.sym} 11829 4510 0 1 {name=l1793 lab=_175_}
C {devices/lab_pin.sym} 149 4710 0 0 {name=l1794 lab=_145_}
C {devices/lab_pin.sym} 149 4750 0 0 {name=l1795 lab=_171_}
C {devices/lab_pin.sym} 149 4790 0 0 {name=l1796 lab=_174_}
C {devices/lab_pin.sym} 149 4830 0 0 {name=l1797 lab=_177_}
C {devices/lab_pin.sym} 309 4770 0 1 {name=l1798 lab=net22}
C {devices/lab_pin.sym} 629 4710 0 0 {name=l1799 lab=mem_12__2_}
C {devices/lab_pin.sym} 629 4750 0 0 {name=l1800 lab=net51}
C {devices/lab_pin.sym} 629 4790 0 0 {name=l1801 lab=net30}
C {devices/lab_pin.sym} 629 4830 0 0 {name=l1802 lab=mem_13__2_}
C {devices/lab_pin.sym} 789 4770 0 1 {name=l1803 lab=_178_}
C {devices/lab_pin.sym} 1109 4710 0 0 {name=l1804 lab=mem_8__2_}
C {devices/lab_pin.sym} 1109 4750 0 0 {name=l1805 lab=net52}
C {devices/lab_pin.sym} 1109 4790 0 0 {name=l1806 lab=net31}
C {devices/lab_pin.sym} 1109 4830 0 0 {name=l1807 lab=mem_9__2_}
C {devices/lab_pin.sym} 1269 4770 0 1 {name=l1808 lab=_180_}
C {devices/lab_pin.sym} 1589 4710 0 0 {name=l1809 lab=mem_3__2_}
C {devices/lab_pin.sym} 1589 4750 0 0 {name=l1810 lab=net38}
C {devices/lab_pin.sym} 1589 4790 0 0 {name=l1811 lab=net33}
C {devices/lab_pin.sym} 1589 4830 0 0 {name=l1812 lab=mem_1__2_}
C {devices/lab_pin.sym} 1749 4770 0 1 {name=l1813 lab=_183_}
C {devices/lab_pin.sym} 2069 4710 0 0 {name=l1814 lab=mem_4__2_}
C {devices/lab_pin.sym} 2069 4750 0 0 {name=l1815 lab=net54}
C {devices/lab_pin.sym} 2069 4790 0 0 {name=l1816 lab=net47}
C {devices/lab_pin.sym} 2069 4830 0 0 {name=l1817 lab=mem_6__2_}
C {devices/lab_pin.sym} 2229 4770 0 1 {name=l1818 lab=_185_}
C {devices/lab_pin.sym} 2549 4710 0 0 {name=l1819 lab=mem_8__3_}
C {devices/lab_pin.sym} 2549 4750 0 0 {name=l1820 lab=net51}
C {devices/lab_pin.sym} 2549 4790 0 0 {name=l1821 lab=net30}
C {devices/lab_pin.sym} 2549 4830 0 0 {name=l1822 lab=mem_9__3_}
C {devices/lab_pin.sym} 2709 4770 0 1 {name=l1823 lab=_188_}
C {devices/lab_pin.sym} 3029 4710 0 0 {name=l1824 lab=mem_12__3_}
C {devices/lab_pin.sym} 3029 4750 0 0 {name=l1825 lab=net52}
C {devices/lab_pin.sym} 3029 4790 0 0 {name=l1826 lab=net31}
C {devices/lab_pin.sym} 3029 4830 0 0 {name=l1827 lab=mem_13__3_}
C {devices/lab_pin.sym} 3189 4770 0 1 {name=l1828 lab=_190_}
C {devices/lab_pin.sym} 3509 4710 0 0 {name=l1829 lab=mem_6__3_}
C {devices/lab_pin.sym} 3509 4750 0 0 {name=l1830 lab=net47}
C {devices/lab_pin.sym} 3509 4790 0 0 {name=l1831 lab=net40}
C {devices/lab_pin.sym} 3509 4830 0 0 {name=l1832 lab=mem_7__3_}
C {devices/lab_pin.sym} 3669 4770 0 1 {name=l1833 lab=_196_}
C {devices/lab_pin.sym} 3989 4710 0 0 {name=l1834 lab=_145_}
C {devices/lab_pin.sym} 3989 4750 0 0 {name=l1835 lab=_192_}
C {devices/lab_pin.sym} 3989 4790 0 0 {name=l1836 lab=_195_}
C {devices/lab_pin.sym} 3989 4830 0 0 {name=l1837 lab=_198_}
C {devices/lab_pin.sym} 4149 4770 0 1 {name=l1838 lab=net24}
C {devices/lab_pin.sym} 4469 4710 0 0 {name=l1839 lab=mem_12__4_}
C {devices/lab_pin.sym} 4469 4750 0 0 {name=l1840 lab=net56}
C {devices/lab_pin.sym} 4469 4790 0 0 {name=l1841 lab=net35}
C {devices/lab_pin.sym} 4469 4830 0 0 {name=l1842 lab=mem_13__4_}
C {devices/lab_pin.sym} 4629 4770 0 1 {name=l1843 lab=_199_}
C {devices/lab_pin.sym} 4949 4710 0 0 {name=l1844 lab=mem_8__4_}
C {devices/lab_pin.sym} 4949 4750 0 0 {name=l1845 lab=net52}
C {devices/lab_pin.sym} 4949 4790 0 0 {name=l1846 lab=net31}
C {devices/lab_pin.sym} 4949 4830 0 0 {name=l1847 lab=mem_9__4_}
C {devices/lab_pin.sym} 5109 4770 0 1 {name=l1848 lab=_201_}
C {devices/lab_pin.sym} 5429 4710 0 0 {name=l1849 lab=mem_0__4_}
C {devices/lab_pin.sym} 5429 4750 0 0 {name=l1850 lab=net54}
C {devices/lab_pin.sym} 5429 4790 0 0 {name=l1851 lab=net33}
C {devices/lab_pin.sym} 5429 4830 0 0 {name=l1852 lab=mem_1__4_}
C {devices/lab_pin.sym} 5589 4770 0 1 {name=l1853 lab=_204_}
C {devices/lab_pin.sym} 5909 4710 0 0 {name=l1854 lab=mem_10__5_}
C {devices/lab_pin.sym} 5909 4750 0 0 {name=l1855 lab=net48}
C {devices/lab_pin.sym} 5909 4790 0 0 {name=l1856 lab=net39}
C {devices/lab_pin.sym} 5909 4830 0 0 {name=l1857 lab=mem_11__5_}
C {devices/lab_pin.sym} 6069 4770 0 1 {name=l1858 lab=_213_}
C {devices/lab_pin.sym} 6389 4710 0 0 {name=l1859 lab=mem_0__5_}
C {devices/lab_pin.sym} 6389 4750 0 0 {name=l1860 lab=net55}
C {devices/lab_pin.sym} 6389 4790 0 0 {name=l1861 lab=net34}
C {devices/lab_pin.sym} 6389 4830 0 0 {name=l1862 lab=mem_1__5_}
C {devices/lab_pin.sym} 6549 4770 0 1 {name=l1863 lab=_216_}
C {devices/lab_pin.sym} 6869 4710 0 0 {name=l1864 lab=mem_4__5_}
C {devices/lab_pin.sym} 6869 4750 0 0 {name=l1865 lab=net55}
C {devices/lab_pin.sym} 6869 4790 0 0 {name=l1866 lab=net48}
C {devices/lab_pin.sym} 6869 4830 0 0 {name=l1867 lab=mem_6__5_}
C {devices/lab_pin.sym} 7029 4770 0 1 {name=l1868 lab=_218_}
C {devices/lab_pin.sym} 7349 4710 0 0 {name=l1869 lab=_212_}
C {devices/lab_pin.sym} 7349 4750 0 0 {name=l1870 lab=_215_}
C {devices/lab_pin.sym} 7349 4790 0 0 {name=l1871 lab=_220_}
C {devices/lab_pin.sym} 7349 4830 0 0 {name=l1872 lab=rptr_3_}
C {devices/lab_pin.sym} 7509 4770 0 1 {name=l1873 lab=net26}
C {devices/lab_pin.sym} 7829 4710 0 0 {name=l1874 lab=mem_8__6_}
C {devices/lab_pin.sym} 7829 4750 0 0 {name=l1875 lab=net56}
C {devices/lab_pin.sym} 7829 4790 0 0 {name=l1876 lab=net35}
C {devices/lab_pin.sym} 7829 4830 0 0 {name=l1877 lab=mem_9__6_}
C {devices/lab_pin.sym} 7989 4770 0 1 {name=l1878 lab=_221_}
C {devices/lab_pin.sym} 8309 4710 0 0 {name=l1879 lab=mem_12__6_}
C {devices/lab_pin.sym} 8309 4750 0 0 {name=l1880 lab=net56}
C {devices/lab_pin.sym} 8309 4790 0 0 {name=l1881 lab=net35}
C {devices/lab_pin.sym} 8309 4830 0 0 {name=l1882 lab=mem_13__6_}
C {devices/lab_pin.sym} 8469 4770 0 1 {name=l1883 lab=_223_}
C {devices/lab_pin.sym} 8789 4710 0 0 {name=l1884 lab=mem_0__6_}
C {devices/lab_pin.sym} 8789 4750 0 0 {name=l1885 lab=net57}
C {devices/lab_pin.sym} 8789 4790 0 0 {name=l1886 lab=net36}
C {devices/lab_pin.sym} 8789 4830 0 0 {name=l1887 lab=mem_1__6_}
C {devices/lab_pin.sym} 8949 4770 0 1 {name=l1888 lab=_229_}
C {devices/lab_pin.sym} 9269 4710 0 0 {name=l1889 lab=_145_}
C {devices/lab_pin.sym} 9269 4750 0 0 {name=l1890 lab=_225_}
C {devices/lab_pin.sym} 9269 4790 0 0 {name=l1891 lab=_228_}
C {devices/lab_pin.sym} 9269 4830 0 0 {name=l1892 lab=_231_}
C {devices/lab_pin.sym} 9429 4770 0 1 {name=l1893 lab=net27}
C {devices/lab_pin.sym} 9749 4710 0 0 {name=l1894 lab=mem_8__7_}
C {devices/lab_pin.sym} 9749 4750 0 0 {name=l1895 lab=net56}
C {devices/lab_pin.sym} 9749 4790 0 0 {name=l1896 lab=net49}
C {devices/lab_pin.sym} 9749 4830 0 0 {name=l1897 lab=mem_10__7_}
C {devices/lab_pin.sym} 9909 4770 0 1 {name=l1898 lab=_232_}
C {devices/lab_pin.sym} 10229 4710 0 0 {name=l1899 lab=mem_12__7_}
C {devices/lab_pin.sym} 10229 4750 0 0 {name=l1900 lab=net56}
C {devices/lab_pin.sym} 10229 4790 0 0 {name=l1901 lab=net35}
C {devices/lab_pin.sym} 10229 4830 0 0 {name=l1902 lab=mem_13__7_}
C {devices/lab_pin.sym} 10389 4770 0 1 {name=l1903 lab=_234_}
C {devices/lab_pin.sym} 10709 4710 0 0 {name=l1904 lab=mem_0__7_}
C {devices/lab_pin.sym} 10709 4750 0 0 {name=l1905 lab=net55}
C {devices/lab_pin.sym} 10709 4790 0 0 {name=l1906 lab=net35}
C {devices/lab_pin.sym} 10709 4830 0 0 {name=l1907 lab=mem_1__7_}
C {devices/lab_pin.sym} 10869 4770 0 1 {name=l1908 lab=_237_}
C {devices/lab_pin.sym} 11189 4710 0 0 {name=l1909 lab=mem_4__7_}
C {devices/lab_pin.sym} 11189 4750 0 0 {name=l1910 lab=net57}
C {devices/lab_pin.sym} 11189 4790 0 0 {name=l1911 lab=net43}
C {devices/lab_pin.sym} 11189 4830 0 0 {name=l1912 lab=mem_7__7_}
C {devices/lab_pin.sym} 11349 4770 0 1 {name=l1913 lab=_239_}
C {devices/lab_pin.sym} 11669 4710 0 0 {name=l1914 lab=mem_3__0_}
C {devices/lab_pin.sym} 11669 4750 0 0 {name=l1915 lab=net40}
C {devices/lab_pin.sym} 11669 4790 0 0 {name=l1916 lab=_164_}
C {devices/lab_pin.sym} 11669 4830 0 0 {name=l1917 lab=_146_}
C {devices/lab_pin.sym} 11829 4770 0 1 {name=l1918 lab=_165_}
C {devices/lab_pin.sym} 149 4970 0 0 {name=l1919 lab=mem_7__1_}
C {devices/lab_pin.sym} 149 5010 0 0 {name=l1920 lab=net40}
C {devices/lab_pin.sym} 149 5050 0 0 {name=l1921 lab=_172_}
C {devices/lab_pin.sym} 149 5090 0 0 {name=l1922 lab=_173_}
C {devices/lab_pin.sym} 309 5030 0 1 {name=l1923 lab=_174_}
C {devices/lab_pin.sym} 629 4970 0 0 {name=l1924 lab=mem_3__3_}
C {devices/lab_pin.sym} 629 5010 0 0 {name=l1925 lab=net40}
C {devices/lab_pin.sym} 629 5050 0 0 {name=l1926 lab=_193_}
C {devices/lab_pin.sym} 629 5090 0 0 {name=l1927 lab=_194_}
C {devices/lab_pin.sym} 789 5030 0 1 {name=l1928 lab=_195_}
C {devices/lab_pin.sym} 1109 4970 0 0 {name=l1929 lab=mem_15__5_}
C {devices/lab_pin.sym} 1109 5010 0 0 {name=l1930 lab=net42}
C {devices/lab_pin.sym} 1109 5050 0 0 {name=l1931 lab=_210_}
C {devices/lab_pin.sym} 1109 5090 0 0 {name=l1932 lab=_211_}
C {devices/lab_pin.sym} 1269 5030 0 1 {name=l1933 lab=_212_}
C {devices/lab_pin.sym} 1589 4970 0 0 {name=l1934 lab=mem_5__6_}
C {devices/lab_pin.sym} 1589 5010 0 0 {name=l1935 lab=net36}
C {devices/lab_pin.sym} 1589 5050 0 0 {name=l1936 lab=_226_}
C {devices/lab_pin.sym} 1589 5090 0 0 {name=l1937 lab=_227_}
C {devices/lab_pin.sym} 1749 5030 0 1 {name=l1938 lab=_228_}
C {devices/lab_pin.sym} 2069 4970 0 0 {name=l1939 lab=mem_11__0_}
C {devices/lab_pin.sym} 2069 5010 0 0 {name=l1940 lab=net37}
C {devices/lab_pin.sym} 2069 5050 0 0 {name=l1941 lab=net30}
C {devices/lab_pin.sym} 2069 5090 0 0 {name=l1942 lab=mem_9__0_}
C {devices/lab_pin.sym} 2069 5130 0 0 {name=l1943 lab=_156_}
C {devices/lab_pin.sym} 2229 5050 0 1 {name=l1944 lab=_157_}
C {devices/lab_pin.sym} 2549 4970 0 0 {name=l1945 lab=mem_14__0_}
C {devices/lab_pin.sym} 2549 5010 0 0 {name=l1946 lab=net45}
C {devices/lab_pin.sym} 2549 5050 0 0 {name=l1947 lab=net38}
C {devices/lab_pin.sym} 2549 5090 0 0 {name=l1948 lab=mem_15__0_}
C {devices/lab_pin.sym} 2549 5130 0 0 {name=l1949 lab=_158_}
C {devices/lab_pin.sym} 2709 5050 0 1 {name=l1950 lab=_159_}
C {devices/lab_pin.sym} 3029 4970 0 0 {name=l1951 lab=mem_7__0_}
C {devices/lab_pin.sym} 3029 5010 0 0 {name=l1952 lab=net40}
C {devices/lab_pin.sym} 3029 5050 0 0 {name=l1953 lab=net30}
C {devices/lab_pin.sym} 3029 5090 0 0 {name=l1954 lab=mem_5__0_}
C {devices/lab_pin.sym} 3029 5130 0 0 {name=l1955 lab=_161_}
C {devices/lab_pin.sym} 3189 5050 0 1 {name=l1956 lab=_162_}
C {devices/lab_pin.sym} 3509 4970 0 0 {name=l1957 lab=mem_0__0_}
C {devices/lab_pin.sym} 3509 5010 0 0 {name=l1958 lab=net54}
C {devices/lab_pin.sym} 3509 5050 0 0 {name=l1959 lab=net33}
C {devices/lab_pin.sym} 3509 5090 0 0 {name=l1960 lab=mem_1__0_}
C {devices/lab_pin.sym} 3509 5130 0 0 {name=l1961 lab=_163_}
C {devices/lab_pin.sym} 3669 5050 0 1 {name=l1962 lab=_164_}
C {devices/lab_pin.sym} 3989 4970 0 0 {name=l1963 lab=mem_10__1_}
C {devices/lab_pin.sym} 3989 5010 0 0 {name=l1964 lab=net44}
C {devices/lab_pin.sym} 3989 5050 0 0 {name=l1965 lab=net38}
C {devices/lab_pin.sym} 3989 5090 0 0 {name=l1966 lab=mem_11__1_}
C {devices/lab_pin.sym} 3989 5130 0 0 {name=l1967 lab=_167_}
C {devices/lab_pin.sym} 4149 5050 0 1 {name=l1968 lab=_168_}
C {devices/lab_pin.sym} 4469 4970 0 0 {name=l1969 lab=mem_14__1_}
C {devices/lab_pin.sym} 4469 5010 0 0 {name=l1970 lab=net45}
C {devices/lab_pin.sym} 4469 5050 0 0 {name=l1971 lab=net38}
C {devices/lab_pin.sym} 4469 5090 0 0 {name=l1972 lab=mem_15__1_}
C {devices/lab_pin.sym} 4469 5130 0 0 {name=l1973 lab=_169_}
C {devices/lab_pin.sym} 4629 5050 0 1 {name=l1974 lab=_170_}
C {devices/lab_pin.sym} 4949 4970 0 0 {name=l1975 lab=mem_6__1_}
C {devices/lab_pin.sym} 4949 5010 0 0 {name=l1976 lab=net47}
C {devices/lab_pin.sym} 4949 5050 0 0 {name=l1977 lab=net32}
C {devices/lab_pin.sym} 4949 5090 0 0 {name=l1978 lab=mem_5__1_}
C {devices/lab_pin.sym} 4949 5130 0 0 {name=l1979 lab=net60}
C {devices/lab_pin.sym} 5109 5050 0 1 {name=l1980 lab=_173_}
C {devices/lab_pin.sym} 5429 4970 0 0 {name=l1981 lab=mem_0__1_}
C {devices/lab_pin.sym} 5429 5010 0 0 {name=l1982 lab=net54}
C {devices/lab_pin.sym} 5429 5050 0 0 {name=l1983 lab=net33}
C {devices/lab_pin.sym} 5429 5090 0 0 {name=l1984 lab=mem_1__1_}
C {devices/lab_pin.sym} 5429 5130 0 0 {name=l1985 lab=_146_}
C {devices/lab_pin.sym} 5589 5050 0 1 {name=l1986 lab=_176_}
C {devices/lab_pin.sym} 5909 4970 0 0 {name=l1987 lab=mem_14__2_}
C {devices/lab_pin.sym} 5909 5010 0 0 {name=l1988 lab=net45}
C {devices/lab_pin.sym} 5909 5050 0 0 {name=l1989 lab=net37}
C {devices/lab_pin.sym} 5909 5090 0 0 {name=l1990 lab=mem_15__2_}
C {devices/lab_pin.sym} 5909 5130 0 0 {name=l1991 lab=_178_}
C {devices/lab_pin.sym} 6069 5050 0 1 {name=l1992 lab=_179_}
C {devices/lab_pin.sym} 6389 4970 0 0 {name=l1993 lab=mem_10__2_}
C {devices/lab_pin.sym} 6389 5010 0 0 {name=l1994 lab=net44}
C {devices/lab_pin.sym} 6389 5050 0 0 {name=l1995 lab=net37}
C {devices/lab_pin.sym} 6389 5090 0 0 {name=l1996 lab=mem_11__2_}
C {devices/lab_pin.sym} 6389 5130 0 0 {name=l1997 lab=_180_}
C {devices/lab_pin.sym} 6549 5050 0 1 {name=l1998 lab=_181_}
C {devices/lab_pin.sym} 6869 4970 0 0 {name=l1999 lab=mem_0__2_}
C {devices/lab_pin.sym} 6869 5010 0 0 {name=l2000 lab=net54}
C {devices/lab_pin.sym} 6869 5050 0 0 {name=l2001 lab=net44}
C {devices/lab_pin.sym} 6869 5090 0 0 {name=l2002 lab=mem_2__2_}
C {devices/lab_pin.sym} 6869 5130 0 0 {name=l2003 lab=_183_}
C {devices/lab_pin.sym} 7029 5050 0 1 {name=l2004 lab=_184_}
C {devices/lab_pin.sym} 7349 4970 0 0 {name=l2005 lab=mem_7__2_}
C {devices/lab_pin.sym} 7349 5010 0 0 {name=l2006 lab=net37}
C {devices/lab_pin.sym} 7349 5050 0 0 {name=l2007 lab=net33}
C {devices/lab_pin.sym} 7349 5090 0 0 {name=l2008 lab=mem_5__2_}
C {devices/lab_pin.sym} 7349 5130 0 0 {name=l2009 lab=_185_}
C {devices/lab_pin.sym} 7509 5050 0 1 {name=l2010 lab=_186_}
C {devices/lab_pin.sym} 7829 4970 0 0 {name=l2011 lab=mem_10__3_}
C {devices/lab_pin.sym} 7829 5010 0 0 {name=l2012 lab=net45}
C {devices/lab_pin.sym} 7829 5050 0 0 {name=l2013 lab=net38}
C {devices/lab_pin.sym} 7829 5090 0 0 {name=l2014 lab=mem_11__3_}
C {devices/lab_pin.sym} 7829 5130 0 0 {name=l2015 lab=_188_}
C {devices/lab_pin.sym} 7989 5050 0 1 {name=l2016 lab=_189_}
C {devices/lab_pin.sym} 8309 4970 0 0 {name=l2017 lab=mem_14__3_}
C {devices/lab_pin.sym} 8309 5010 0 0 {name=l2018 lab=net45}
C {devices/lab_pin.sym} 8309 5050 0 0 {name=l2019 lab=net38}
C {devices/lab_pin.sym} 8309 5090 0 0 {name=l2020 lab=mem_15__3_}
C {devices/lab_pin.sym} 8309 5130 0 0 {name=l2021 lab=_190_}
C {devices/lab_pin.sym} 8469 5050 0 1 {name=l2022 lab=_191_}
C {devices/lab_pin.sym} 8789 4970 0 0 {name=l2023 lab=mem_2__3_}
C {devices/lab_pin.sym} 8789 5010 0 0 {name=l2024 lab=net47}
C {devices/lab_pin.sym} 8789 5050 0 0 {name=l2025 lab=net33}
C {devices/lab_pin.sym} 8789 5090 0 0 {name=l2026 lab=mem_1__3_}
C {devices/lab_pin.sym} 8789 5130 0 0 {name=l2027 lab=_146_}
C {devices/lab_pin.sym} 8949 5050 0 1 {name=l2028 lab=_194_}
C {devices/lab_pin.sym} 9269 4970 0 0 {name=l2029 lab=mem_4__3_}
C {devices/lab_pin.sym} 9269 5010 0 0 {name=l2030 lab=net53}
C {devices/lab_pin.sym} 9269 5050 0 0 {name=l2031 lab=net32}
C {devices/lab_pin.sym} 9269 5090 0 0 {name=l2032 lab=mem_5__3_}
C {devices/lab_pin.sym} 9269 5130 0 0 {name=l2033 lab=net60}
C {devices/lab_pin.sym} 9429 5050 0 1 {name=l2034 lab=_197_}
C {devices/lab_pin.sym} 9749 4970 0 0 {name=l2035 lab=mem_14__4_}
C {devices/lab_pin.sym} 9749 5010 0 0 {name=l2036 lab=net49}
C {devices/lab_pin.sym} 9749 5050 0 0 {name=l2037 lab=net42}
C {devices/lab_pin.sym} 9749 5090 0 0 {name=l2038 lab=mem_15__4_}
C {devices/lab_pin.sym} 9749 5130 0 0 {name=l2039 lab=_199_}
C {devices/lab_pin.sym} 9909 5050 0 1 {name=l2040 lab=_200_}
C {devices/lab_pin.sym} 10229 4970 0 0 {name=l2041 lab=mem_10__4_}
C {devices/lab_pin.sym} 10229 5010 0 0 {name=l2042 lab=net46}
C {devices/lab_pin.sym} 10229 5050 0 0 {name=l2043 lab=net39}
C {devices/lab_pin.sym} 10229 5090 0 0 {name=l2044 lab=mem_11__4_}
C {devices/lab_pin.sym} 10229 5130 0 0 {name=l2045 lab=_201_}
C {devices/lab_pin.sym} 10389 5050 0 1 {name=l2046 lab=_202_}
C {devices/lab_pin.sym} 10709 4970 0 0 {name=l2047 lab=mem_2__4_}
C {devices/lab_pin.sym} 10709 5010 0 0 {name=l2048 lab=net46}
C {devices/lab_pin.sym} 10709 5050 0 0 {name=l2049 lab=net39}
C {devices/lab_pin.sym} 10709 5090 0 0 {name=l2050 lab=mem_3__4_}
C {devices/lab_pin.sym} 10709 5130 0 0 {name=l2051 lab=_204_}
C {devices/lab_pin.sym} 10869 5050 0 1 {name=l2052 lab=_205_}
C {devices/lab_pin.sym} 11189 4970 0 0 {name=l2053 lab=mem_6__4_}
C {devices/lab_pin.sym} 11189 5010 0 0 {name=l2054 lab=net46}
C {devices/lab_pin.sym} 11189 5050 0 0 {name=l2055 lab=net32}
C {devices/lab_pin.sym} 11189 5090 0 0 {name=l2056 lab=mem_5__4_}
C {devices/lab_pin.sym} 11189 5130 0 0 {name=l2057 lab=_206_}
C {devices/lab_pin.sym} 11349 5050 0 1 {name=l2058 lab=_207_}
C {devices/lab_pin.sym} 11669 4970 0 0 {name=l2059 lab=mem_14__5_}
C {devices/lab_pin.sym} 11669 5010 0 0 {name=l2060 lab=net49}
C {devices/lab_pin.sym} 11669 5050 0 0 {name=l2061 lab=net35}
C {devices/lab_pin.sym} 11669 5090 0 0 {name=l2062 lab=mem_13__5_}
C {devices/lab_pin.sym} 11669 5130 0 0 {name=l2063 lab=net60}
C {devices/lab_pin.sym} 11829 5050 0 1 {name=l2064 lab=_211_}
C {devices/lab_pin.sym} 149 5230 0 0 {name=l2065 lab=mem_8__5_}
C {devices/lab_pin.sym} 149 5270 0 0 {name=l2066 lab=net56}
C {devices/lab_pin.sym} 149 5310 0 0 {name=l2067 lab=net34}
C {devices/lab_pin.sym} 149 5350 0 0 {name=l2068 lab=mem_9__5_}
C {devices/lab_pin.sym} 149 5390 0 0 {name=l2069 lab=_146_}
C {devices/lab_pin.sym} 309 5310 0 1 {name=l2070 lab=_214_}
C {devices/lab_pin.sym} 629 5230 0 0 {name=l2071 lab=mem_2__5_}
C {devices/lab_pin.sym} 629 5270 0 0 {name=l2072 lab=net48}
C {devices/lab_pin.sym} 629 5310 0 0 {name=l2073 lab=net41}
C {devices/lab_pin.sym} 629 5350 0 0 {name=l2074 lab=mem_3__5_}
C {devices/lab_pin.sym} 629 5390 0 0 {name=l2075 lab=_216_}
C {devices/lab_pin.sym} 789 5310 0 1 {name=l2076 lab=_217_}
C {devices/lab_pin.sym} 1109 5230 0 0 {name=l2077 lab=mem_7__5_}
C {devices/lab_pin.sym} 1109 5270 0 0 {name=l2078 lab=net41}
C {devices/lab_pin.sym} 1109 5310 0 0 {name=l2079 lab=net34}
C {devices/lab_pin.sym} 1109 5350 0 0 {name=l2080 lab=mem_5__5_}
C {devices/lab_pin.sym} 1109 5390 0 0 {name=l2081 lab=_218_}
C {devices/lab_pin.sym} 1269 5310 0 1 {name=l2082 lab=_219_}
C {devices/lab_pin.sym} 1589 5230 0 0 {name=l2083 lab=mem_10__6_}
C {devices/lab_pin.sym} 1589 5270 0 0 {name=l2084 lab=net49}
C {devices/lab_pin.sym} 1589 5310 0 0 {name=l2085 lab=net42}
C {devices/lab_pin.sym} 1589 5350 0 0 {name=l2086 lab=mem_11__6_}
C {devices/lab_pin.sym} 1589 5390 0 0 {name=l2087 lab=_221_}
C {devices/lab_pin.sym} 1749 5310 0 1 {name=l2088 lab=_222_}
C {devices/lab_pin.sym} 2069 5230 0 0 {name=l2089 lab=mem_14__6_}
C {devices/lab_pin.sym} 2069 5270 0 0 {name=l2090 lab=net49}
C {devices/lab_pin.sym} 2069 5310 0 0 {name=l2091 lab=net42}
C {devices/lab_pin.sym} 2069 5350 0 0 {name=l2092 lab=mem_15__6_}
C {devices/lab_pin.sym} 2069 5390 0 0 {name=l2093 lab=_223_}
C {devices/lab_pin.sym} 2229 5310 0 1 {name=l2094 lab=_224_}
C {devices/lab_pin.sym} 2549 5230 0 0 {name=l2095 lab=mem_6__6_}
C {devices/lab_pin.sym} 2549 5270 0 0 {name=l2096 lab=net50}
C {devices/lab_pin.sym} 2549 5310 0 0 {name=l2097 lab=net41}
C {devices/lab_pin.sym} 2549 5350 0 0 {name=l2098 lab=mem_7__6_}
C {devices/lab_pin.sym} 2549 5390 0 0 {name=l2099 lab=net61}
C {devices/lab_pin.sym} 2709 5310 0 1 {name=l2100 lab=_227_}
C {devices/lab_pin.sym} 3029 5230 0 0 {name=l2101 lab=mem_2__6_}
C {devices/lab_pin.sym} 3029 5270 0 0 {name=l2102 lab=net50}
C {devices/lab_pin.sym} 3029 5310 0 0 {name=l2103 lab=net43}
C {devices/lab_pin.sym} 3029 5350 0 0 {name=l2104 lab=mem_3__6_}
C {devices/lab_pin.sym} 3029 5390 0 0 {name=l2105 lab=_229_}
C {devices/lab_pin.sym} 3189 5310 0 1 {name=l2106 lab=_230_}
C {devices/lab_pin.sym} 3509 5230 0 0 {name=l2107 lab=mem_11__7_}
C {devices/lab_pin.sym} 3509 5270 0 0 {name=l2108 lab=net42}
C {devices/lab_pin.sym} 3509 5310 0 0 {name=l2109 lab=net35}
C {devices/lab_pin.sym} 3509 5350 0 0 {name=l2110 lab=mem_9__7_}
C {devices/lab_pin.sym} 3509 5390 0 0 {name=l2111 lab=_232_}
C {devices/lab_pin.sym} 3669 5310 0 1 {name=l2112 lab=_233_}
C {devices/lab_pin.sym} 3989 5230 0 0 {name=l2113 lab=mem_14__7_}
C {devices/lab_pin.sym} 3989 5270 0 0 {name=l2114 lab=net49}
C {devices/lab_pin.sym} 3989 5310 0 0 {name=l2115 lab=net42}
C {devices/lab_pin.sym} 3989 5350 0 0 {name=l2116 lab=mem_15__7_}
C {devices/lab_pin.sym} 3989 5390 0 0 {name=l2117 lab=_234_}
C {devices/lab_pin.sym} 4149 5310 0 1 {name=l2118 lab=_235_}
C {devices/lab_pin.sym} 4469 5230 0 0 {name=l2119 lab=mem_2__7_}
C {devices/lab_pin.sym} 4469 5270 0 0 {name=l2120 lab=net49}
C {devices/lab_pin.sym} 4469 5310 0 0 {name=l2121 lab=net42}
C {devices/lab_pin.sym} 4469 5350 0 0 {name=l2122 lab=mem_3__7_}
C {devices/lab_pin.sym} 4469 5390 0 0 {name=l2123 lab=_237_}
C {devices/lab_pin.sym} 4629 5310 0 1 {name=l2124 lab=_238_}
C {devices/lab_pin.sym} 4949 5230 0 0 {name=l2125 lab=mem_6__7_}
C {devices/lab_pin.sym} 4949 5270 0 0 {name=l2126 lab=net50}
C {devices/lab_pin.sym} 4949 5310 0 0 {name=l2127 lab=net36}
C {devices/lab_pin.sym} 4949 5350 0 0 {name=l2128 lab=mem_5__7_}
C {devices/lab_pin.sym} 4949 5390 0 0 {name=l2129 lab=_239_}
C {devices/lab_pin.sym} 5109 5310 0 1 {name=l2130 lab=_240_}
C {devices/lab_pin.sym} 5429 5230 0 0 {name=l2131 lab=rptr_0_}
C {devices/lab_pin.sym} 5429 5270 0 0 {name=l2132 lab=rptr_1_}
C {devices/lab_pin.sym} 5549 5250 0 1 {name=l2133 lab=_152_}
C {devices/lab_pin.sym} 5909 5230 0 0 {name=l2134 lab=mem_2__0_}
C {devices/lab_pin.sym} 5909 5270 0 0 {name=l2135 lab=net44}
C {devices/lab_pin.sym} 6029 5250 0 1 {name=l2136 lab=_163_}
C {devices/lab_pin.sym} 6389 5230 0 0 {name=l2137 lab=mem_4__1_}
C {devices/lab_pin.sym} 6389 5270 0 0 {name=l2138 lab=net53}
C {devices/lab_pin.sym} 6509 5250 0 1 {name=l2139 lab=_172_}
C {devices/lab_pin.sym} 6869 5230 0 0 {name=l2140 lab=mem_0__3_}
C {devices/lab_pin.sym} 6869 5270 0 0 {name=l2141 lab=net54}
C {devices/lab_pin.sym} 6989 5250 0 1 {name=l2142 lab=_193_}
C {devices/lab_pin.sym} 7349 5230 0 0 {name=l2143 lab=mem_7__4_}
C {devices/lab_pin.sym} 7349 5270 0 0 {name=l2144 lab=_154_}
C {devices/lab_pin.sym} 7469 5250 0 1 {name=l2145 lab=_206_}
C {devices/lab_pin.sym} 7829 5230 0 0 {name=l2146 lab=mem_12__5_}
C {devices/lab_pin.sym} 7829 5270 0 0 {name=l2147 lab=net56}
C {devices/lab_pin.sym} 7949 5250 0 1 {name=l2148 lab=_210_}
C {devices/lab_pin.sym} 8309 5230 0 0 {name=l2149 lab=mem_4__6_}
C {devices/lab_pin.sym} 8309 5270 0 0 {name=l2150 lab=net57}
C {devices/lab_pin.sym} 8429 5250 0 1 {name=l2151 lab=_226_}
C {devices/lab_pin.sym} 8789 5230 0 0 {name=l2152 lab=_243_}
C {devices/lab_pin.sym} 8789 5270 0 0 {name=l2153 lab=_269_}
C {devices/lab_pin.sym} 8909 5250 0 1 {name=l2154 lab=_270_}
C {devices/lab_pin.sym} 9269 5230 0 0 {name=l2155 lab=_278_}
C {devices/lab_pin.sym} 9269 5270 0 0 {name=l2156 lab=_280_}
C {devices/lab_pin.sym} 9389 5250 0 1 {name=l2157 lab=_283_}
C {devices/lab_pin.sym} 9749 5230 0 0 {name=l2158 lab=wptr_3_}
C {devices/lab_pin.sym} 9749 5270 0 0 {name=l2159 lab=_257_}
C {devices/lab_pin.sym} 9869 5250 0 1 {name=l2160 lab=_295_}
C {devices/lab_pin.sym} 10229 5230 0 0 {name=l2161 lab=wptr_2_}
C {devices/lab_pin.sym} 10229 5270 0 0 {name=l2162 lab=wptr_3_}
C {devices/lab_pin.sym} 10229 5310 0 0 {name=l2163 lab=_243_}
C {devices/lab_pin.sym} 10349 5270 0 1 {name=l2164 lab=_244_}
C {devices/lab_pin.sym} 10709 5230 0 0 {name=l2165 lab=wptr_0_}
C {devices/lab_pin.sym} 10709 5270 0 0 {name=l2166 lab=wptr_1_}
C {devices/lab_pin.sym} 10709 5310 0 0 {name=l2167 lab=_244_}
C {devices/lab_pin.sym} 10829 5270 0 1 {name=l2168 lab=_246_}
C {devices/lab_pin.sym} 11189 5230 0 0 {name=l2169 lab=wptr_0_}
C {devices/lab_pin.sym} 11189 5270 0 0 {name=l2170 lab=wptr_1_}
C {devices/lab_pin.sym} 11189 5310 0 0 {name=l2171 lab=_262_}
C {devices/lab_pin.sym} 11309 5270 0 1 {name=l2172 lab=_263_}
C {devices/lab_pin.sym} 11669 5230 0 0 {name=l2173 lab=net14}
C {devices/lab_pin.sym} 11669 5270 0 0 {name=l2174 lab=_243_}
C {devices/lab_pin.sym} 11669 5310 0 0 {name=l2175 lab=_269_}
C {devices/lab_pin.sym} 11789 5270 0 1 {name=l2176 lab=_275_}
C {devices/lab_pin.sym} 149 5490 0 0 {name=l2177 lab=_279_}
C {devices/lab_pin.sym} 149 5530 0 0 {name=l2178 lab=_281_}
C {devices/lab_pin.sym} 149 5570 0 0 {name=l2179 lab=_284_}
C {devices/lab_pin.sym} 269 5530 0 1 {name=l2180 lab=_285_}
C {devices/lab_pin.sym} 629 5490 0 0 {name=l2181 lab=net2}
C {devices/lab_pin.sym} 629 5530 0 0 {name=l2182 lab=_149_}
C {devices/lab_pin.sym} 629 5570 0 0 {name=l2183 lab=_150_}
C {devices/lab_pin.sym} 749 5530 0 1 {name=l2184 lab=_151_}
C {devices/lab_pin.sym} 1109 5490 0 0 {name=l2185 lab=wptr_3_}
C {devices/lab_pin.sym} 1109 5530 0 0 {name=l2186 lab=_243_}
C {devices/lab_pin.sym} 1109 5570 0 0 {name=l2187 lab=wptr_2_}
C {devices/lab_pin.sym} 1229 5530 0 1 {name=l2188 lab=_262_}
C {devices/lab_pin.sym} 1589 5490 0 0 {name=l2189 lab=wptr_1_}
C {devices/lab_pin.sym} 1589 5530 0 0 {name=l2190 lab=_262_}
C {devices/lab_pin.sym} 1589 5570 0 0 {name=l2191 lab=wptr_0_}
C {devices/lab_pin.sym} 1709 5530 0 1 {name=l2192 lab=_264_}
C {devices/lab_pin.sym} 2069 5490 0 0 {name=l2193 lab=_262_}
C {devices/lab_pin.sym} 2069 5530 0 0 {name=l2194 lab=wptr_0_}
C {devices/lab_pin.sym} 2069 5570 0 0 {name=l2195 lab=wptr_1_}
C {devices/lab_pin.sym} 2189 5530 0 1 {name=l2196 lab=_265_}
C {devices/lab_pin.sym} 2549 5490 0 0 {name=l2197 lab=net13}
C {devices/lab_pin.sym} 2549 5530 0 0 {name=l2198 lab=net14}
C {devices/lab_pin.sym} 2549 5570 0 0 {name=l2199 lab=net16}
C {devices/lab_pin.sym} 2549 5610 0 0 {name=l2200 lab=net15}
C {devices/lab_pin.sym} 2669 5550 0 1 {name=l2201 lab=_148_}
C {devices/lab_pin.sym} 3029 5490 0 0 {name=l2202 lab=net83}
C {devices/lab_pin.sym} 3029 5530 0 0 {name=l2203 lab=_243_}
C {devices/lab_pin.sym} 3029 5570 0 0 {name=l2204 lab=_245_}
C {devices/lab_pin.sym} 3029 5610 0 0 {name=l2205 lab=_250_}
C {devices/lab_pin.sym} 3149 5550 0 1 {name=l2206 lab=_292_}
C {devices/lab_pin.sym} 3509 5490 0 0 {name=l2207 lab=net17}
C {devices/lab_pin.sym} 3509 5530 0 0 {name=l2208 lab=_270_}
C {devices/lab_pin.sym} 3629 5510 0 1 {name=l2209 lab=_289_}
C {devices/lab_pin.sym} 3989 5490 0 0 {name=l2210 lab=_288_}
C {devices/lab_pin.sym} 3989 5530 0 0 {name=l2211 lab=_289_}
C {devices/lab_pin.sym} 4109 5510 0 1 {name=l2212 lab=_290_}
C {devices/lab_pin.sym} 4469 5490 0 0 {name=l2213 lab=net13}
C {devices/lab_pin.sym} 4469 5530 0 0 {name=l2214 lab=_276_}
C {devices/lab_pin.sym} 4589 5510 0 1 {name=l2215 lab=_277_}
C {devices/lab_pin.sym} 4949 5490 0 0 {name=l2216 lab=net15}
C {devices/lab_pin.sym} 4949 5530 0 0 {name=l2217 lab=_270_}
C {devices/lab_pin.sym} 5069 5510 0 1 {name=l2218 lab=_280_}
C {devices/lab_pin.sym} 5429 5490 0 0 {name=l2219 lab=net16}
C {devices/lab_pin.sym} 5429 5530 0 0 {name=l2220 lab=_270_}
C {devices/lab_pin.sym} 5549 5510 0 1 {name=l2221 lab=_284_}
