v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_apb_i2c_master: gate-level schematic of its hardened layout (LibreLane final netlist, 632 logical cells; 1166 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -339 -200 0 0 0.6 0.6 {}
T {sequential (94)} 0 -60 0 0 0.5 0.5 {}
T {tie (18)} 0 660 0 0 0.5 0.5 {}
T {buffers and clock tree (202)} 0 960 0 0 0.5 0.5 {}
T {logic (318)} 0 2200 0 0 0.5 0.5 {}
C {devices/ipin.sym} -339 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -339 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -339 80 0 0 {name=p3 lab=psel}
C {devices/ipin.sym} -339 120 0 0 {name=p4 lab=penable}
C {devices/ipin.sym} -339 160 0 0 {name=p5 lab=pwrite}
C {devices/ipin.sym} -339 200 0 0 {name=p6 lab=paddr[11]}
C {devices/ipin.sym} -339 240 0 0 {name=p7 lab=paddr[10]}
C {devices/ipin.sym} -339 280 0 0 {name=p8 lab=paddr[9]}
C {devices/ipin.sym} -339 320 0 0 {name=p9 lab=paddr[8]}
C {devices/ipin.sym} -339 360 0 0 {name=p10 lab=paddr[7]}
C {devices/ipin.sym} -339 400 0 0 {name=p11 lab=paddr[6]}
C {devices/ipin.sym} -339 440 0 0 {name=p12 lab=paddr[5]}
C {devices/ipin.sym} -339 480 0 0 {name=p13 lab=paddr[4]}
C {devices/ipin.sym} -339 520 0 0 {name=p14 lab=paddr[3]}
C {devices/ipin.sym} -339 560 0 0 {name=p15 lab=paddr[2]}
C {devices/ipin.sym} -339 600 0 0 {name=p16 lab=paddr[1]}
C {devices/ipin.sym} -339 640 0 0 {name=p17 lab=paddr[0]}
C {devices/ipin.sym} -339 680 0 0 {name=p18 lab=pwdata[31]}
C {devices/ipin.sym} -339 720 0 0 {name=p19 lab=pwdata[30]}
C {devices/ipin.sym} -339 760 0 0 {name=p20 lab=pwdata[29]}
C {devices/ipin.sym} -339 800 0 0 {name=p21 lab=pwdata[28]}
C {devices/ipin.sym} -339 840 0 0 {name=p22 lab=pwdata[27]}
C {devices/ipin.sym} -339 880 0 0 {name=p23 lab=pwdata[26]}
C {devices/ipin.sym} -339 920 0 0 {name=p24 lab=pwdata[25]}
C {devices/ipin.sym} -339 960 0 0 {name=p25 lab=pwdata[24]}
C {devices/ipin.sym} -339 1000 0 0 {name=p26 lab=pwdata[23]}
C {devices/ipin.sym} -339 1040 0 0 {name=p27 lab=pwdata[22]}
C {devices/ipin.sym} -339 1080 0 0 {name=p28 lab=pwdata[21]}
C {devices/ipin.sym} -339 1120 0 0 {name=p29 lab=pwdata[20]}
C {devices/ipin.sym} -339 1160 0 0 {name=p30 lab=pwdata[19]}
C {devices/ipin.sym} -339 1200 0 0 {name=p31 lab=pwdata[18]}
C {devices/ipin.sym} -339 1240 0 0 {name=p32 lab=pwdata[17]}
C {devices/ipin.sym} -339 1280 0 0 {name=p33 lab=pwdata[16]}
C {devices/ipin.sym} -339 1320 0 0 {name=p34 lab=pwdata[15]}
C {devices/ipin.sym} -339 1360 0 0 {name=p35 lab=pwdata[14]}
C {devices/ipin.sym} -339 1400 0 0 {name=p36 lab=pwdata[13]}
C {devices/ipin.sym} -339 1440 0 0 {name=p37 lab=pwdata[12]}
C {devices/ipin.sym} -339 1480 0 0 {name=p38 lab=pwdata[11]}
C {devices/ipin.sym} -339 1520 0 0 {name=p39 lab=pwdata[10]}
C {devices/ipin.sym} -339 1560 0 0 {name=p40 lab=pwdata[9]}
C {devices/ipin.sym} -339 1600 0 0 {name=p41 lab=pwdata[8]}
C {devices/ipin.sym} -339 1640 0 0 {name=p42 lab=pwdata[7]}
C {devices/ipin.sym} -339 1680 0 0 {name=p43 lab=pwdata[6]}
C {devices/ipin.sym} -339 1720 0 0 {name=p44 lab=pwdata[5]}
C {devices/ipin.sym} -339 1760 0 0 {name=p45 lab=pwdata[4]}
C {devices/ipin.sym} -339 1800 0 0 {name=p46 lab=pwdata[3]}
C {devices/ipin.sym} -339 1840 0 0 {name=p47 lab=pwdata[2]}
C {devices/ipin.sym} -339 1880 0 0 {name=p48 lab=pwdata[1]}
C {devices/ipin.sym} -339 1920 0 0 {name=p49 lab=pwdata[0]}
C {devices/opin.sym} 11680 0 0 0 {name=p50 lab=prdata[31]}
C {devices/opin.sym} 11680 40 0 0 {name=p51 lab=prdata[30]}
C {devices/opin.sym} 11680 80 0 0 {name=p52 lab=prdata[29]}
C {devices/opin.sym} 11680 120 0 0 {name=p53 lab=prdata[28]}
C {devices/opin.sym} 11680 160 0 0 {name=p54 lab=prdata[27]}
C {devices/opin.sym} 11680 200 0 0 {name=p55 lab=prdata[26]}
C {devices/opin.sym} 11680 240 0 0 {name=p56 lab=prdata[25]}
C {devices/opin.sym} 11680 280 0 0 {name=p57 lab=prdata[24]}
C {devices/opin.sym} 11680 320 0 0 {name=p58 lab=prdata[23]}
C {devices/opin.sym} 11680 360 0 0 {name=p59 lab=prdata[22]}
C {devices/opin.sym} 11680 400 0 0 {name=p60 lab=prdata[21]}
C {devices/opin.sym} 11680 440 0 0 {name=p61 lab=prdata[20]}
C {devices/opin.sym} 11680 480 0 0 {name=p62 lab=prdata[19]}
C {devices/opin.sym} 11680 520 0 0 {name=p63 lab=prdata[18]}
C {devices/opin.sym} 11680 560 0 0 {name=p64 lab=prdata[17]}
C {devices/opin.sym} 11680 600 0 0 {name=p65 lab=prdata[16]}
C {devices/opin.sym} 11680 640 0 0 {name=p66 lab=prdata[15]}
C {devices/opin.sym} 11680 680 0 0 {name=p67 lab=prdata[14]}
C {devices/opin.sym} 11680 720 0 0 {name=p68 lab=prdata[13]}
C {devices/opin.sym} 11680 760 0 0 {name=p69 lab=prdata[12]}
C {devices/opin.sym} 11680 800 0 0 {name=p70 lab=prdata[11]}
C {devices/opin.sym} 11680 840 0 0 {name=p71 lab=prdata[10]}
C {devices/opin.sym} 11680 880 0 0 {name=p72 lab=prdata[9]}
C {devices/opin.sym} 11680 920 0 0 {name=p73 lab=prdata[8]}
C {devices/opin.sym} 11680 960 0 0 {name=p74 lab=prdata[7]}
C {devices/opin.sym} 11680 1000 0 0 {name=p75 lab=prdata[6]}
C {devices/opin.sym} 11680 1040 0 0 {name=p76 lab=prdata[5]}
C {devices/opin.sym} 11680 1080 0 0 {name=p77 lab=prdata[4]}
C {devices/opin.sym} 11680 1120 0 0 {name=p78 lab=prdata[3]}
C {devices/opin.sym} 11680 1160 0 0 {name=p79 lab=prdata[2]}
C {devices/opin.sym} 11680 1200 0 0 {name=p80 lab=prdata[1]}
C {devices/opin.sym} 11680 1240 0 0 {name=p81 lab=prdata[0]}
C {devices/opin.sym} 11680 1280 0 0 {name=p82 lab=pready}
C {devices/opin.sym} 11680 1320 0 0 {name=p83 lab=pslverr}
C {devices/opin.sym} 11680 1360 0 0 {name=p84 lab=irq}
C {devices/ipin.sym} -339 1960 0 0 {name=p85 lab=scl_i}
C {devices/opin.sym} 11680 1400 0 0 {name=p86 lab=scl_o_en}
C {devices/ipin.sym} -339 2000 0 0 {name=p87 lab=sda_i}
C {devices/opin.sym} 11680 1440 0 0 {name=p88 lab=sda_o_en}
C {devices/iopin.sym} 11680 1480 0 0 {name=p89 lab=VPWR}
C {devices/iopin.sym} 11680 1520 0 0 {name=p90 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 239 30 0 0 {name=x_619_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 30 0 0 {name=x_620_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 30 0 0 {name=x_621_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 30 0 0 {name=x_622_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 30 0 0 {name=x_623_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 30 0 0 {name=x_624_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3119 30 0 0 {name=x_625_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3599 30 0 0 {name=x_626_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4079 30 0 0 {name=x_627_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4559 30 0 0 {name=x_628_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5039 30 0 0 {name=x_629_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5519 30 0 0 {name=x_630_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5999 30 0 0 {name=x_631_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6479 30 0 0 {name=x_632_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6959 30 0 0 {name=x_633_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7439 30 0 0 {name=x_634_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7919 30 0 0 {name=x_635_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8399 30 0 0 {name=x_636_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8879 30 0 0 {name=x_637_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9359 30 0 0 {name=x_638_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9839 30 0 0 {name=x_639_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10319 30 0 0 {name=x_640_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10799 30 0 0 {name=x_641_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 11279 30 0 0 {name=x_642_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 239 170 0 0 {name=x_643_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 170 0 0 {name=x_644_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 170 0 0 {name=x_645_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 170 0 0 {name=x_646_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 170 0 0 {name=x_647_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 170 0 0 {name=x_648_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3119 170 0 0 {name=x_649_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3599 170 0 0 {name=x_652_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4079 170 0 0 {name=x_653_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4559 170 0 0 {name=x_659_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5039 170 0 0 {name=x_660_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5519 170 0 0 {name=x_661_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5999 170 0 0 {name=x_662_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6479 170 0 0 {name=x_663_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6959 170 0 0 {name=x_664_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7439 170 0 0 {name=x_665_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7919 170 0 0 {name=x_666_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8399 170 0 0 {name=x_667_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8879 170 0 0 {name=x_668_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9359 170 0 0 {name=x_669_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9839 170 0 0 {name=x_670_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10319 170 0 0 {name=x_671_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10799 170 0 0 {name=x_672_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 11279 170 0 0 {name=x_673_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 239 310 0 0 {name=x_674_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 310 0 0 {name=x_675_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 310 0 0 {name=x_676_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 310 0 0 {name=x_677_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 310 0 0 {name=x_678_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 310 0 0 {name=x_679_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3119 310 0 0 {name=x_681_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3599 310 0 0 {name=x_682_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4079 310 0 0 {name=x_683_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4559 310 0 0 {name=x_684_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5039 310 0 0 {name=x_685_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5519 310 0 0 {name=x_686_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5999 310 0 0 {name=x_689_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6479 310 0 0 {name=x_690_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6959 310 0 0 {name=x_691_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7439 310 0 0 {name=x_692_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7919 310 0 0 {name=x_693_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8399 310 0 0 {name=x_694_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8879 310 0 0 {name=x_695_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9359 310 0 0 {name=x_696_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9839 310 0 0 {name=x_697_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10319 310 0 0 {name=x_698_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10799 310 0 0 {name=x_699_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 11279 310 0 0 {name=x_700_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 239 450 0 0 {name=x_701_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 719 450 0 0 {name=x_702_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1199 450 0 0 {name=x_703_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1679 450 0 0 {name=x_704_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2159 450 0 0 {name=x_705_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2639 450 0 0 {name=x_706_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3119 450 0 0 {name=x_707_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3599 450 0 0 {name=x_710_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4079 450 0 0 {name=x_711_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4559 450 0 0 {name=x_712_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 5039 450 0 0 {name=x_650_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 5519 450 0 0 {name=x_651_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 5999 450 0 0 {name=x_654_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 6479 450 0 0 {name=x_655_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 6959 450 0 0 {name=x_656_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 7439 450 0 0 {name=x_657_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 7919 450 0 0 {name=x_658_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 8399 450 0 0 {name=x_680_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 8879 450 0 0 {name=x_687_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 9359 450 0 0 {name=x_688_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 9839 450 0 0 {name=x_708_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 10319 450 0 0 {name=x_709_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 159 750 0 0 {name=xdig_apb_i2c_master VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 639 750 0 0 {name=xdig_apb_i2c_master_102 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 1119 750 0 0 {name=xdig_apb_i2c_master_103 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 1599 750 0 0 {name=xdig_apb_i2c_master_104 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 2079 750 0 0 {name=xdig_apb_i2c_master_105 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 2559 750 0 0 {name=xdig_apb_i2c_master_106 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 3039 750 0 0 {name=xdig_apb_i2c_master_107 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 3519 750 0 0 {name=xdig_apb_i2c_master_108 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 3999 750 0 0 {name=xdig_apb_i2c_master_109 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 4479 750 0 0 {name=xdig_apb_i2c_master_110 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 4959 750 0 0 {name=xdig_apb_i2c_master_111 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 5439 750 0 0 {name=xdig_apb_i2c_master_112 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 5919 750 0 0 {name=xdig_apb_i2c_master_113 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 6399 750 0 0 {name=xdig_apb_i2c_master_114 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 6879 750 0 0 {name=xdig_apb_i2c_master_115 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 7359 750 0 0 {name=xdig_apb_i2c_master_116 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 7839 750 0 0 {name=xdig_apb_i2c_master_117 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 8319 750 0 0 {name=xdig_apb_i2c_master_118 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 189 1040 0 0 {name=xfanout53 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 669 1040 0 0 {name=xinput13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 1149 1040 0 0 {name=xinput20 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 1629 1040 0 0 {name=xinput22 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_1.sym} 2109 1040 0 0 {name=xmax_cap58 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 2589 1040 0 0 {name=xfanout56 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 3069 1040 0 0 {name=xinput21 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 3549 1040 0 0 {name=xload_slew83 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 4029 1040 0 0 {name=xload_slew85 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 4509 1040 0 0 {name=xload_slew87 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 4989 1040 0 0 {name=xmax_cap52 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 5469 1040 0 0 {name=xoutput33 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 5949 1040 0 0 {name=xoutput34 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 6429 1040 0 0 {name=xoutput35 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 6909 1040 0 0 {name=xoutput36 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 7389 1040 0 0 {name=xoutput37 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 7869 1040 0 0 {name=xoutput38 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 8349 1040 0 0 {name=xoutput39 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 8829 1040 0 0 {name=xoutput40 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 9309 1040 0 0 {name=xoutput41 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 9789 1040 0 0 {name=xoutput42 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 10269 1040 0 0 {name=xoutput43 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 10749 1040 0 0 {name=xoutput44 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 11229 1040 0 0 {name=xoutput45 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 189 1160 0 0 {name=xoutput46 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 669 1160 0 0 {name=xoutput47 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1149 1160 0 0 {name=xoutput48 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1629 1160 0 0 {name=xoutput49 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 2109 1160 0 0 {name=xoutput50 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 2589 1160 0 0 {name=xoutput51 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 3069 1160 0 0 {name=xwire55 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 3549 1160 0 0 {name=xwire94 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_1.sym} 4029 1160 0 0 {name=xmax_cap71 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4509 1160 0 0 {name=xload_slew64 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4989 1160 0 0 {name=xload_slew73 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5469 1160 0 0 {name=xload_slew75 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5949 1160 0 0 {name=xload_slew76 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6429 1160 0 0 {name=xload_slew78 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6909 1160 0 0 {name=xload_slew80 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7389 1160 0 0 {name=xload_slew89 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7869 1160 0 0 {name=xload_slew92 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8349 1160 0 0 {name=xload_slew96 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8829 1160 0 0 {name=xload_slew98 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9309 1160 0 0 {name=xmax_cap59 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9789 1160 0 0 {name=xmax_cap60 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 10269 1160 0 0 {name=xmax_cap61 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 10749 1160 0 0 {name=xmax_cap65 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 11229 1160 0 0 {name=xmax_cap99 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 189 1280 0 0 {name=xwire100 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 669 1280 0 0 {name=xwire101 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1149 1280 0 0 {name=xclkload0 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1629 1280 0 0 {name=xclkload1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 2109 1280 0 0 {name=xclkload2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 2589 1280 0 0 {name=xclkload3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 3069 1280 0 0 {name=xclkload4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 3549 1280 0 0 {name=xclkload5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4029 1280 0 0 {name=xclkload6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4509 1280 0 0 {name=xclkload7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 4989 1280 0 0 {name=xclkload8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5469 1280 0 0 {name=xclkload9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 5949 1280 0 0 {name=xclkload10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 6429 1280 0 0 {name=xclkload11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 6909 1280 0 0 {name=xclkload12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 7389 1280 0 0 {name=xclkload13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 7869 1280 0 0 {name=xclkload14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 8349 1280 0 0 {name=xclkbuf_4_0_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 8829 1280 0 0 {name=xclkbuf_4_1_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 9309 1280 0 0 {name=xclkbuf_4_2_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 9789 1280 0 0 {name=xclkbuf_4_3_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 10269 1280 0 0 {name=xclkbuf_4_4_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 10749 1280 0 0 {name=xclkbuf_4_5_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 11229 1280 0 0 {name=xclkbuf_4_6_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 189 1400 0 0 {name=xclkbuf_4_7_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 669 1400 0 0 {name=xclkbuf_4_8_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 1149 1400 0 0 {name=xclkbuf_4_9_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 1629 1400 0 0 {name=xclkbuf_4_10_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 2109 1400 0 0 {name=xclkbuf_4_11_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 2589 1400 0 0 {name=xclkbuf_4_12_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 3069 1400 0 0 {name=xclkbuf_4_13_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 3549 1400 0 0 {name=xclkbuf_4_14_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 4029 1400 0 0 {name=xclkbuf_4_15_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 4509 1400 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 4989 1400 0 0 {name=xfanout54 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 5469 1400 0 0 {name=xfanout57 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 5949 1400 0 0 {name=xfanout62 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 6429 1400 0 0 {name=xfanout63 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 6909 1400 0 0 {name=xfanout72 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 7389 1400 0 0 {name=xfanout74 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 7869 1400 0 0 {name=xfanout77 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 8349 1400 0 0 {name=xfanout79 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 8829 1400 0 0 {name=xfanout81 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 9309 1400 0 0 {name=xfanout82 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 9789 1400 0 0 {name=xfanout84 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 10269 1400 0 0 {name=xfanout86 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 10749 1400 0 0 {name=xfanout88 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 11229 1400 0 0 {name=xfanout90 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 189 1520 0 0 {name=xfanout91 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 669 1520 0 0 {name=xfanout93 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 1149 1520 0 0 {name=xfanout95 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 1629 1520 0 0 {name=xfanout97 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 2109 1520 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 2589 1520 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 3069 1520 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 3549 1520 0 0 {name=xinput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 4029 1520 0 0 {name=xinput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 4509 1520 0 0 {name=xinput6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 4989 1520 0 0 {name=xinput7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 5469 1520 0 0 {name=xinput8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 5949 1520 0 0 {name=xinput9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 6429 1520 0 0 {name=xinput10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 6909 1520 0 0 {name=xinput11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 7389 1520 0 0 {name=xinput12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 7869 1520 0 0 {name=xinput14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 8349 1520 0 0 {name=xinput15 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 8829 1520 0 0 {name=xinput16 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 9309 1520 0 0 {name=xinput17 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 9789 1520 0 0 {name=xinput18 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 10269 1520 0 0 {name=xinput19 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 10749 1520 0 0 {name=xinput23 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 11229 1520 0 0 {name=xinput24 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 189 1640 0 0 {name=xinput25 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 669 1640 0 0 {name=xinput26 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 1149 1640 0 0 {name=xinput27 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 1629 1640 0 0 {name=xinput28 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 2109 1640 0 0 {name=xinput29 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 2589 1640 0 0 {name=xinput30 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 3069 1640 0 0 {name=xinput31 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 3549 1640 0 0 {name=xinput32 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 4029 1640 0 0 {name=xmax_cap66 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 4509 1640 0 0 {name=xmax_cap67 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 4989 1640 0 0 {name=xmax_cap69 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 5469 1640 0 0 {name=xmax_cap70 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkdlybuf4s25_1.sym} 5949 1640 0 0 {name=xwire68 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1640 0 0 {name=xhold119 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1640 0 0 {name=xhold120 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1640 0 0 {name=xhold121 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1640 0 0 {name=xhold122 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1640 0 0 {name=xhold123 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1640 0 0 {name=xhold124 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1640 0 0 {name=xhold125 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9789 1640 0 0 {name=xhold126 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10269 1640 0 0 {name=xhold127 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10749 1640 0 0 {name=xhold128 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11229 1640 0 0 {name=xhold129 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1760 0 0 {name=xhold130 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1760 0 0 {name=xhold131 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1760 0 0 {name=xhold132 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1760 0 0 {name=xhold133 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1760 0 0 {name=xhold134 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1760 0 0 {name=xhold135 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1760 0 0 {name=xhold136 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1760 0 0 {name=xhold137 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1760 0 0 {name=xhold138 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1760 0 0 {name=xhold139 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1760 0 0 {name=xhold140 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1760 0 0 {name=xhold141 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1760 0 0 {name=xhold142 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1760 0 0 {name=xhold143 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1760 0 0 {name=xhold144 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1760 0 0 {name=xhold145 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1760 0 0 {name=xhold146 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1760 0 0 {name=xhold147 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1760 0 0 {name=xhold148 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1760 0 0 {name=xhold149 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9789 1760 0 0 {name=xhold150 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10269 1760 0 0 {name=xhold151 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10749 1760 0 0 {name=xhold152 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11229 1760 0 0 {name=xhold153 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 1880 0 0 {name=xhold154 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 1880 0 0 {name=xhold155 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 1880 0 0 {name=xhold156 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 1880 0 0 {name=xhold157 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 1880 0 0 {name=xhold158 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 1880 0 0 {name=xhold159 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 1880 0 0 {name=xhold160 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 1880 0 0 {name=xhold161 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 1880 0 0 {name=xhold162 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 1880 0 0 {name=xhold163 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4989 1880 0 0 {name=xhold164 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5469 1880 0 0 {name=xhold165 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5949 1880 0 0 {name=xhold166 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6429 1880 0 0 {name=xhold167 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6909 1880 0 0 {name=xhold168 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7389 1880 0 0 {name=xhold169 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7869 1880 0 0 {name=xhold170 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8349 1880 0 0 {name=xhold171 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8829 1880 0 0 {name=xhold172 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9309 1880 0 0 {name=xhold173 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9789 1880 0 0 {name=xhold174 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10269 1880 0 0 {name=xhold175 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10749 1880 0 0 {name=xhold176 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11229 1880 0 0 {name=xhold177 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 189 2000 0 0 {name=xhold178 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 669 2000 0 0 {name=xhold179 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1149 2000 0 0 {name=xhold180 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1629 2000 0 0 {name=xhold181 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2109 2000 0 0 {name=xhold182 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2589 2000 0 0 {name=xhold183 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3069 2000 0 0 {name=xhold184 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3549 2000 0 0 {name=xhold185 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4029 2000 0 0 {name=xhold186 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4509 2000 0 0 {name=xhold187 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 229 2330 0 0 {name=x_352_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 709 2330 0 0 {name=x_421_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21bo_2.sym} 1189 2310 0 0 {name=x_357_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21bo_2.sym} 1669 2310 0 0 {name=x_520_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21bo_2.sym} 2149 2310 0 0 {name=x_548_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21bo_2.sym} 2629 2310 0 0 {name=x_580_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21boi_2.sym} 3109 2310 0 0 {name=x_478_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 3589 2310 0 0 {name=x_334_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 4069 2310 0 0 {name=x_423_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 4549 2310 0 0 {name=x_440_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 5029 2310 0 0 {name=x_500_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 5509 2310 0 0 {name=x_504_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 5989 2310 0 0 {name=x_506_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 6469 2310 0 0 {name=x_359_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 6949 2310 0 0 {name=x_360_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 7429 2310 0 0 {name=x_368_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 7909 2310 0 0 {name=x_406_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 8389 2310 0 0 {name=x_408_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 8869 2310 0 0 {name=x_413_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 9349 2310 0 0 {name=x_418_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 9829 2310 0 0 {name=x_432_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 10309 2310 0 0 {name=x_468_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 10789 2310 0 0 {name=x_550_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 11269 2310 0 0 {name=x_553_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 229 2570 0 0 {name=x_607_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_4.sym} 709 2570 0 0 {name=x_364_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_4.sym} 1189 2570 0 0 {name=x_559_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 1669 2590 0 0 {name=x_399_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2149 2590 0 0 {name=x_425_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2629 2590 0 0 {name=x_483_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 3109 2590 0 0 {name=x_488_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 3589 2590 0 0 {name=x_490_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 4069 2590 0 0 {name=x_491_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 4549 2590 0 0 {name=x_493_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 5029 2590 0 0 {name=x_494_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 5509 2590 0 0 {name=x_496_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 5989 2590 0 0 {name=x_497_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 6469 2590 0 0 {name=x_499_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 6949 2590 0 0 {name=x_503_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 7429 2590 0 0 {name=x_505_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 7909 2590 0 0 {name=x_540_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 8389 2590 0 0 {name=x_544_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 8869 2590 0 0 {name=x_609_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 9349 2590 0 0 {name=x_358_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 9829 2590 0 0 {name=x_529_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 10309 2590 0 0 {name=x_530_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 10789 2590 0 0 {name=x_552_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 11269 2590 0 0 {name=x_606_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31oi_2.sym} 229 2850 0 0 {name=x_556_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 709 2870 0 0 {name=x_403_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 1189 2870 0 0 {name=x_424_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 1669 2870 0 0 {name=x_541_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 2149 2850 0 0 {name=x_344_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 2629 2850 0 0 {name=x_379_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 3109 2850 0 0 {name=x_398_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 3589 2850 0 0 {name=x_404_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 4069 2850 0 0 {name=x_489_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 4549 2850 0 0 {name=x_492_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 5029 2850 0 0 {name=x_515_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211oi_2.sym} 5509 2850 0 0 {name=x_431_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 5989 2870 0 0 {name=x_346_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 6469 2870 0 0 {name=x_380_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 6949 2870 0 0 {name=x_502_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a311o_2.sym} 7429 2870 0 0 {name=x_409_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2111o_2.sym} 7909 2870 0 0 {name=x_545_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 8369 2810 0 0 {name=x_326_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 8849 2810 0 0 {name=x_327_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 9329 2810 0 0 {name=x_337_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 9809 2810 0 0 {name=x_338_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 10289 2810 0 0 {name=x_341_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 10769 2810 0 0 {name=x_395_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 11249 2810 0 0 {name=x_415_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 209 3070 0 0 {name=x_420_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 689 3070 0 0 {name=x_460_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 1169 3070 0 0 {name=x_469_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 1649 3070 0 0 {name=x_501_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 2129 3070 0 0 {name=x_507_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 2609 3070 0 0 {name=x_508_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 3089 3070 0 0 {name=x_509_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 3569 3070 0 0 {name=x_510_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 4049 3070 0 0 {name=x_511_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 4529 3070 0 0 {name=x_512_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5009 3070 0 0 {name=x_513_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5489 3070 0 0 {name=x_514_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5969 3070 0 0 {name=x_546_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 6449 3070 0 0 {name=x_329_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 6929 3070 0 0 {name=x_330_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 7409 3070 0 0 {name=x_343_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 7889 3070 0 0 {name=x_347_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 8369 3070 0 0 {name=x_435_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 8849 3090 0 0 {name=x_386_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 9329 3090 0 0 {name=x_387_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 9809 3090 0 0 {name=x_397_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 10289 3090 0 0 {name=x_400_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 10769 3090 0 0 {name=x_438_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 11249 3090 0 0 {name=x_439_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 209 3350 0 0 {name=x_447_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 689 3350 0 0 {name=x_456_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 1169 3350 0 0 {name=x_457_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 1649 3350 0 0 {name=x_465_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 2129 3350 0 0 {name=x_466_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 2609 3350 0 0 {name=x_473_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 3089 3350 0 0 {name=x_477_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 3569 3350 0 0 {name=x_519_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 4049 3350 0 0 {name=x_538_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 4529 3350 0 0 {name=x_542_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 5009 3350 0 0 {name=x_441_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 5489 3350 0 0 {name=x_444_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 5969 3350 0 0 {name=x_450_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 6449 3350 0 0 {name=x_453_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 6929 3350 0 0 {name=x_459_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 7409 3350 0 0 {name=x_462_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 7889 3350 0 0 {name=x_471_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 8369 3350 0 0 {name=x_474_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 8849 3350 0 0 {name=x_582_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 9329 3350 0 0 {name=x_584_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 9809 3370 0 0 {name=x_442_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 10289 3370 0 0 {name=x_451_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 10769 3370 0 0 {name=x_518_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 11249 3370 0 0 {name=x_536_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4b_2.sym} 209 3630 0 0 {name=x_351_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4b_2.sym} 689 3630 0 0 {name=x_356_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4b_2.sym} 1169 3630 0 0 {name=x_382_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4b_2.sym} 1649 3630 0 0 {name=x_429_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2109 3580 0 0 {name=x_301_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2589 3580 0 0 {name=x_302_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3069 3580 0 0 {name=x_303_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3549 3580 0 0 {name=x_304_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4029 3580 0 0 {name=x_305_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4509 3580 0 0 {name=x_306_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4989 3580 0 0 {name=x_307_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5469 3580 0 0 {name=x_308_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5949 3580 0 0 {name=x_309_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6429 3580 0 0 {name=x_310_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6909 3580 0 0 {name=x_311_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7389 3580 0 0 {name=x_312_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7869 3580 0 0 {name=x_313_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8349 3580 0 0 {name=x_314_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8829 3580 0 0 {name=x_315_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 9309 3580 0 0 {name=x_316_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 9789 3580 0 0 {name=x_317_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 10269 3580 0 0 {name=x_318_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 10749 3580 0 0 {name=x_319_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 11229 3580 0 0 {name=x_320_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 189 3840 0 0 {name=x_371_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 669 3840 0 0 {name=x_373_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1149 3840 0 0 {name=x_393_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1629 3840 0 0 {name=x_517_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 3850 0 0 {name=x_428_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 3850 0 0 {name=x_521_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 3850 0 0 {name=x_522_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 3850 0 0 {name=x_523_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 3850 0 0 {name=x_524_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 3850 0 0 {name=x_525_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 3850 0 0 {name=x_526_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 3850 0 0 {name=x_527_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 3850 0 0 {name=x_528_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 3850 0 0 {name=x_537_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 3850 0 0 {name=x_551_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 3850 0 0 {name=x_555_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 3850 0 0 {name=x_558_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 3850 0 0 {name=x_560_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 3850 0 0 {name=x_561_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 3850 0 0 {name=x_562_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9789 3850 0 0 {name=x_563_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10269 3850 0 0 {name=x_564_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10749 3850 0 0 {name=x_565_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11229 3850 0 0 {name=x_566_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 4110 0 0 {name=x_567_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 4110 0 0 {name=x_568_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 4110 0 0 {name=x_569_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 4110 0 0 {name=x_570_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 4110 0 0 {name=x_571_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 4110 0 0 {name=x_572_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 4110 0 0 {name=x_573_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 4110 0 0 {name=x_574_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 4110 0 0 {name=x_575_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 4110 0 0 {name=x_576_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 4110 0 0 {name=x_577_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 4110 0 0 {name=x_578_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 4110 0 0 {name=x_581_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 4110 0 0 {name=x_583_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 4110 0 0 {name=x_585_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 4110 0 0 {name=x_587_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 4110 0 0 {name=x_588_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8349 4110 0 0 {name=x_589_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8829 4110 0 0 {name=x_590_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9309 4110 0 0 {name=x_591_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9789 4110 0 0 {name=x_592_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10269 4110 0 0 {name=x_593_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10749 4110 0 0 {name=x_594_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11229 4110 0 0 {name=x_595_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 189 4370 0 0 {name=x_596_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 669 4370 0 0 {name=x_597_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1149 4370 0 0 {name=x_598_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1629 4370 0 0 {name=x_599_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2109 4370 0 0 {name=x_600_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2589 4370 0 0 {name=x_601_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3069 4370 0 0 {name=x_602_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3549 4370 0 0 {name=x_604_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4029 4370 0 0 {name=x_605_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4509 4370 0 0 {name=x_611_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4989 4370 0 0 {name=x_612_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5469 4370 0 0 {name=x_613_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5949 4370 0 0 {name=x_614_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6429 4370 0 0 {name=x_615_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6909 4370 0 0 {name=x_616_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7389 4370 0 0 {name=x_617_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7869 4370 0 0 {name=x_618_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 8369 4370 0 0 {name=x_361_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 8849 4370 0 0 {name=x_367_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 9329 4370 0 0 {name=x_376_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 9809 4370 0 0 {name=x_391_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 10289 4370 0 0 {name=x_396_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 10769 4370 0 0 {name=x_436_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 11249 4370 0 0 {name=x_445_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 209 4630 0 0 {name=x_449_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 689 4630 0 0 {name=x_454_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 1169 4630 0 0 {name=x_458_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 1649 4630 0 0 {name=x_463_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 2129 4630 0 0 {name=x_476_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 2609 4630 0 0 {name=x_534_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 3089 4630 0 0 {name=x_539_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 3569 4630 0 0 {name=x_586_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 4049 4630 0 0 {name=x_610_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 4529 4630 0 0 {name=x_348_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 5009 4630 0 0 {name=x_349_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 5489 4630 0 0 {name=x_350_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 5969 4630 0 0 {name=x_353_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 6449 4630 0 0 {name=x_355_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 6929 4630 0 0 {name=x_390_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 7409 4650 0 0 {name=x_375_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 7889 4650 0 0 {name=x_608_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 8369 4630 0 0 {name=x_322_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 8849 4630 0 0 {name=x_394_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 9329 4630 0 0 {name=x_412_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 9809 4630 0 0 {name=x_417_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 10289 4630 0 0 {name=x_422_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 10769 4630 0 0 {name=x_427_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 11249 4630 0 0 {name=x_433_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 209 4890 0 0 {name=x_448_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 689 4890 0 0 {name=x_480_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1169 4890 0 0 {name=x_482_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1649 4890 0 0 {name=x_485_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2129 4890 0 0 {name=x_486_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2609 4890 0 0 {name=x_516_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3089 4890 0 0 {name=x_533_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3569 4890 0 0 {name=x_535_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4049 4890 0 0 {name=x_543_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4529 4890 0 0 {name=x_554_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 5009 4890 0 0 {name=x_603_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3_2.sym} 5489 4910 0 0 {name=x_383_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3_2.sym} 5969 4910 0 0 {name=x_434_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3_4.sym} 6449 4910 0 0 {name=x_324_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3b_2.sym} 6929 4910 0 0 {name=x_372_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor4_4.sym} 7409 4930 0 0 {name=x_487_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 7909 4930 0 0 {name=x_370_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 8389 4910 0 0 {name=x_354_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 8869 4910 0 0 {name=x_366_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 9349 4910 0 0 {name=x_405_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 9829 4910 0 0 {name=x_410_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 10309 4910 0 0 {name=x_414_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 10789 4910 0 0 {name=x_419_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 11269 4910 0 0 {name=x_532_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 229 5170 0 0 {name=x_549_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 709 5170 0 0 {name=x_332_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 1189 5170 0 0 {name=x_401_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21bai_2.sym} 1669 5170 0 0 {name=x_369_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 2149 5190 0 0 {name=x_325_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 2629 5190 0 0 {name=x_333_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 3109 5190 0 0 {name=x_336_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 3589 5190 0 0 {name=x_340_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 4069 5190 0 0 {name=x_345_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 4549 5190 0 0 {name=x_377_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o32a_2.sym} 5029 5210 0 0 {name=x_342_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o32a_2.sym} 5509 5210 0 0 {name=x_381_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o41a_2.sym} 5989 5210 0 0 {name=x_363_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o41a_2.sym} 6469 5210 0 0 {name=x_531_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 6949 5190 0 0 {name=x_402_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 7429 5190 0 0 {name=x_557_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 7889 5150 0 0 {name=x_321_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 8369 5150 0 0 {name=x_331_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 8849 5150 0 0 {name=x_362_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 9329 5150 0 0 {name=x_365_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 9809 5150 0 0 {name=x_378_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 10289 5150 0 0 {name=x_426_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 10769 5150 0 0 {name=x_437_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 11249 5150 0 0 {name=x_443_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 209 5410 0 0 {name=x_446_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 689 5410 0 0 {name=x_452_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 1169 5410 0 0 {name=x_455_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 1649 5410 0 0 {name=x_461_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 2129 5410 0 0 {name=x_464_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 2609 5410 0 0 {name=x_470_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 3089 5410 0 0 {name=x_472_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 3569 5410 0 0 {name=x_475_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4049 5410 0 0 {name=x_495_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4529 5410 0 0 {name=x_498_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 5009 5430 0 0 {name=x_389_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 5489 5430 0 0 {name=x_479_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 5969 5430 0 0 {name=x_484_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 6449 5430 0 0 {name=x_323_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 6929 5430 0 0 {name=x_328_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 7409 5430 0 0 {name=x_339_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 7889 5430 0 0 {name=x_579_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 8369 5450 0 0 {name=x_374_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 8849 5450 0 0 {name=x_384_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 9329 5450 0 0 {name=x_385_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 9809 5450 0 0 {name=x_392_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 10289 5450 0 0 {name=x_407_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 10769 5450 0 0 {name=x_430_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 11249 5450 0 0 {name=x_467_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 209 5710 0 0 {name=x_335_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 689 5710 0 0 {name=x_388_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 1169 5710 0 0 {name=x_481_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 1649 5710 0 0 {name=x_547_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 2129 5670 0 0 {name=x_411_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 2609 5670 0 0 {name=x_416_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 149 10 0 0 {name=l1 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 149 30 0 0 {name=l2 lab=net131}
C {devices/lab_pin.sym} 149 50 0 0 {name=l3 lab=net88}
C {devices/lab_pin.sym} 329 10 0 1 {name=l4 lab=rx_data_0_}
C {devices/lab_pin.sym} 629 10 0 0 {name=l5 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 629 30 0 0 {name=l6 lab=_030_}
C {devices/lab_pin.sym} 629 50 0 0 {name=l7 lab=net88}
C {devices/lab_pin.sym} 809 10 0 1 {name=l8 lab=rx_data_1_}
C {devices/lab_pin.sym} 1109 10 0 0 {name=l9 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 1109 30 0 0 {name=l10 lab=net134}
C {devices/lab_pin.sym} 1109 50 0 0 {name=l11 lab=net89}
C {devices/lab_pin.sym} 1289 10 0 1 {name=l12 lab=rx_data_2_}
C {devices/lab_pin.sym} 1589 10 0 0 {name=l13 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 1589 30 0 0 {name=l14 lab=net142}
C {devices/lab_pin.sym} 1589 50 0 0 {name=l15 lab=net89}
C {devices/lab_pin.sym} 1769 10 0 1 {name=l16 lab=rx_data_3_}
C {devices/lab_pin.sym} 2069 10 0 0 {name=l17 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 2069 30 0 0 {name=l18 lab=net127}
C {devices/lab_pin.sym} 2069 50 0 0 {name=l19 lab=net92}
C {devices/lab_pin.sym} 2249 10 0 1 {name=l20 lab=rx_data_4_}
C {devices/lab_pin.sym} 2549 10 0 0 {name=l21 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 2549 30 0 0 {name=l22 lab=net124}
C {devices/lab_pin.sym} 2549 50 0 0 {name=l23 lab=net92}
C {devices/lab_pin.sym} 2729 10 0 1 {name=l24 lab=rx_data_5_}
C {devices/lab_pin.sym} 3029 10 0 0 {name=l25 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 3029 30 0 0 {name=l26 lab=net129}
C {devices/lab_pin.sym} 3029 50 0 0 {name=l27 lab=net92}
C {devices/lab_pin.sym} 3209 10 0 1 {name=l28 lab=rx_data_6_}
C {devices/lab_pin.sym} 3509 10 0 0 {name=l29 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 3509 30 0 0 {name=l30 lab=net136}
C {devices/lab_pin.sym} 3509 50 0 0 {name=l31 lab=net79}
C {devices/lab_pin.sym} 3689 10 0 1 {name=l32 lab=rx_data_7_}
C {devices/lab_pin.sym} 3989 10 0 0 {name=l33 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 3989 30 0 0 {name=l34 lab=_037_}
C {devices/lab_pin.sym} 3989 50 0 0 {name=l35 lab=net95}
C {devices/lab_pin.sym} 4169 10 0 1 {name=l36 lab=busy}
C {devices/lab_pin.sym} 4469 10 0 0 {name=l37 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 4469 30 0 0 {name=l38 lab=_038_}
C {devices/lab_pin.sym} 4469 50 0 0 {name=l39 lab=net93}
C {devices/lab_pin.sym} 4649 10 0 1 {name=l40 lab=arb_lost}
C {devices/lab_pin.sym} 4949 10 0 0 {name=l41 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 4949 30 0 0 {name=l42 lab=_039_}
C {devices/lab_pin.sym} 4949 50 0 0 {name=l43 lab=net94}
C {devices/lab_pin.sym} 5129 10 0 1 {name=l44 lab=rx_nack}
C {devices/lab_pin.sym} 5429 10 0 0 {name=l45 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 5429 30 0 0 {name=l46 lab=_040_}
C {devices/lab_pin.sym} 5429 50 0 0 {name=l47 lab=net94}
C {devices/lab_pin.sym} 5609 10 0 1 {name=l48 lab=u_core_phase_0_}
C {devices/lab_pin.sym} 5909 10 0 0 {name=l49 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 5909 30 0 0 {name=l50 lab=_041_}
C {devices/lab_pin.sym} 5909 50 0 0 {name=l51 lab=net96}
C {devices/lab_pin.sym} 6089 10 0 1 {name=l52 lab=u_core_phase_1_}
C {devices/lab_pin.sym} 6389 10 0 0 {name=l53 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 6389 30 0 0 {name=l54 lab=_042_}
C {devices/lab_pin.sym} 6389 50 0 0 {name=l55 lab=net94}
C {devices/lab_pin.sym} 6569 10 0 1 {name=l56 lab=u_core_phase_2_}
C {devices/lab_pin.sym} 6869 10 0 0 {name=l57 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 6869 30 0 0 {name=l58 lab=_043_}
C {devices/lab_pin.sym} 6869 50 0 0 {name=l59 lab=net87}
C {devices/lab_pin.sym} 7049 10 0 1 {name=l60 lab=u_core_bitn_0_}
C {devices/lab_pin.sym} 7349 10 0 0 {name=l61 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 7349 30 0 0 {name=l62 lab=_044_}
C {devices/lab_pin.sym} 7349 50 0 0 {name=l63 lab=net87}
C {devices/lab_pin.sym} 7529 10 0 1 {name=l64 lab=u_core_bitn_1_}
C {devices/lab_pin.sym} 7829 10 0 0 {name=l65 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 7829 30 0 0 {name=l66 lab=_045_}
C {devices/lab_pin.sym} 7829 50 0 0 {name=l67 lab=net87}
C {devices/lab_pin.sym} 8009 10 0 1 {name=l68 lab=u_core_bitn_2_}
C {devices/lab_pin.sym} 8309 10 0 0 {name=l69 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 8309 30 0 0 {name=l70 lab=_046_}
C {devices/lab_pin.sym} 8309 50 0 0 {name=l71 lab=net96}
C {devices/lab_pin.sym} 8489 10 0 1 {name=l72 lab=u_core_bitn_3_}
C {devices/lab_pin.sym} 8789 10 0 0 {name=l73 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 8789 30 0 0 {name=l74 lab=_047_}
C {devices/lab_pin.sym} 8789 50 0 0 {name=l75 lab=net88}
C {devices/lab_pin.sym} 8969 10 0 1 {name=l76 lab=u_core_sr_0_}
C {devices/lab_pin.sym} 9269 10 0 0 {name=l77 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 9269 30 0 0 {name=l78 lab=_048_}
C {devices/lab_pin.sym} 9269 50 0 0 {name=l79 lab=net89}
C {devices/lab_pin.sym} 9449 10 0 1 {name=l80 lab=u_core_sr_1_}
C {devices/lab_pin.sym} 9749 10 0 0 {name=l81 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 9749 30 0 0 {name=l82 lab=_049_}
C {devices/lab_pin.sym} 9749 50 0 0 {name=l83 lab=net89}
C {devices/lab_pin.sym} 9929 10 0 1 {name=l84 lab=u_core_sr_2_}
C {devices/lab_pin.sym} 10229 10 0 0 {name=l85 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 10229 30 0 0 {name=l86 lab=_050_}
C {devices/lab_pin.sym} 10229 50 0 0 {name=l87 lab=net88}
C {devices/lab_pin.sym} 10409 10 0 1 {name=l88 lab=u_core_sr_3_}
C {devices/lab_pin.sym} 10709 10 0 0 {name=l89 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 10709 30 0 0 {name=l90 lab=_051_}
C {devices/lab_pin.sym} 10709 50 0 0 {name=l91 lab=net92}
C {devices/lab_pin.sym} 10889 10 0 1 {name=l92 lab=u_core_sr_4_}
C {devices/lab_pin.sym} 11189 10 0 0 {name=l93 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 11189 30 0 0 {name=l94 lab=_052_}
C {devices/lab_pin.sym} 11189 50 0 0 {name=l95 lab=net92}
C {devices/lab_pin.sym} 11369 10 0 1 {name=l96 lab=u_core_sr_5_}
C {devices/lab_pin.sym} 149 150 0 0 {name=l97 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 149 170 0 0 {name=l98 lab=_053_}
C {devices/lab_pin.sym} 149 190 0 0 {name=l99 lab=net91}
C {devices/lab_pin.sym} 329 150 0 1 {name=l100 lab=u_core_sr_6_}
C {devices/lab_pin.sym} 629 150 0 0 {name=l101 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 629 170 0 0 {name=l102 lab=_054_}
C {devices/lab_pin.sym} 629 190 0 0 {name=l103 lab=net91}
C {devices/lab_pin.sym} 809 150 0 1 {name=l104 lab=u_core_sr_7_}
C {devices/lab_pin.sym} 1109 150 0 0 {name=l105 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 1109 170 0 0 {name=l106 lab=_055_}
C {devices/lab_pin.sym} 1109 190 0 0 {name=l107 lab=net94}
C {devices/lab_pin.sym} 1289 150 0 1 {name=l108 lab=u_core_rbit}
C {devices/lab_pin.sym} 1589 150 0 0 {name=l109 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 1589 170 0 0 {name=l110 lab=_056_}
C {devices/lab_pin.sym} 1589 190 0 0 {name=l111 lab=net95}
C {devices/lab_pin.sym} 1769 150 0 1 {name=l112 lab=u_core_f_stop}
C {devices/lab_pin.sym} 2069 150 0 0 {name=l113 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 2069 170 0 0 {name=l114 lab=_057_}
C {devices/lab_pin.sym} 2069 190 0 0 {name=l115 lab=net86}
C {devices/lab_pin.sym} 2249 150 0 1 {name=l116 lab=u_core_f_write}
C {devices/lab_pin.sym} 2549 150 0 0 {name=l117 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 2549 170 0 0 {name=l118 lab=_058_}
C {devices/lab_pin.sym} 2549 190 0 0 {name=l119 lab=net95}
C {devices/lab_pin.sym} 2729 150 0 1 {name=l120 lab=u_core_f_read}
C {devices/lab_pin.sym} 3029 150 0 0 {name=l121 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 3029 170 0 0 {name=l122 lab=_059_}
C {devices/lab_pin.sym} 3029 190 0 0 {name=l123 lab=net86}
C {devices/lab_pin.sym} 3209 150 0 1 {name=l124 lab=u_core_f_nack}
C {devices/lab_pin.sym} 3509 150 0 0 {name=l125 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 3509 170 0 0 {name=l126 lab=_062_}
C {devices/lab_pin.sym} 3509 190 0 0 {name=l127 lab=net79}
C {devices/lab_pin.sym} 3689 150 0 1 {name=l128 lab=prescale_0_}
C {devices/lab_pin.sym} 3989 150 0 0 {name=l129 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 3989 170 0 0 {name=l130 lab=_063_}
C {devices/lab_pin.sym} 3989 190 0 0 {name=l131 lab=net81}
C {devices/lab_pin.sym} 4169 150 0 1 {name=l132 lab=prescale_1_}
C {devices/lab_pin.sym} 4469 150 0 0 {name=l133 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 4469 170 0 0 {name=l134 lab=_069_}
C {devices/lab_pin.sym} 4469 190 0 0 {name=l135 lab=net78}
C {devices/lab_pin.sym} 4649 150 0 1 {name=l136 lab=prescale_7_}
C {devices/lab_pin.sym} 4949 150 0 0 {name=l137 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 4949 170 0 0 {name=l138 lab=_070_}
C {devices/lab_pin.sym} 4949 190 0 0 {name=l139 lab=net78}
C {devices/lab_pin.sym} 5129 150 0 1 {name=l140 lab=prescale_8_}
C {devices/lab_pin.sym} 5429 150 0 0 {name=l141 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 5429 170 0 0 {name=l142 lab=_071_}
C {devices/lab_pin.sym} 5429 190 0 0 {name=l143 lab=net78}
C {devices/lab_pin.sym} 5609 150 0 1 {name=l144 lab=prescale_9_}
C {devices/lab_pin.sym} 5909 150 0 0 {name=l145 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 5909 170 0 0 {name=l146 lab=_072_}
C {devices/lab_pin.sym} 5909 190 0 0 {name=l147 lab=net84}
C {devices/lab_pin.sym} 6089 150 0 1 {name=l148 lab=prescale_10_}
C {devices/lab_pin.sym} 6389 150 0 0 {name=l149 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 6389 170 0 0 {name=l150 lab=_073_}
C {devices/lab_pin.sym} 6389 190 0 0 {name=l151 lab=net84}
C {devices/lab_pin.sym} 6569 150 0 1 {name=l152 lab=prescale_11_}
C {devices/lab_pin.sym} 6869 150 0 0 {name=l153 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 6869 170 0 0 {name=l154 lab=_074_}
C {devices/lab_pin.sym} 6869 190 0 0 {name=l155 lab=net84}
C {devices/lab_pin.sym} 7049 150 0 1 {name=l156 lab=prescale_12_}
C {devices/lab_pin.sym} 7349 150 0 0 {name=l157 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 7349 170 0 0 {name=l158 lab=_075_}
C {devices/lab_pin.sym} 7349 190 0 0 {name=l159 lab=net85}
C {devices/lab_pin.sym} 7529 150 0 1 {name=l160 lab=prescale_13_}
C {devices/lab_pin.sym} 7829 150 0 0 {name=l161 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 7829 170 0 0 {name=l162 lab=_076_}
C {devices/lab_pin.sym} 7829 190 0 0 {name=l163 lab=net84}
C {devices/lab_pin.sym} 8009 150 0 1 {name=l164 lab=prescale_14_}
C {devices/lab_pin.sym} 8309 150 0 0 {name=l165 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 8309 170 0 0 {name=l166 lab=_077_}
C {devices/lab_pin.sym} 8309 190 0 0 {name=l167 lab=net85}
C {devices/lab_pin.sym} 8489 150 0 1 {name=l168 lab=prescale_15_}
C {devices/lab_pin.sym} 8789 150 0 0 {name=l169 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 8789 170 0 0 {name=l170 lab=_078_}
C {devices/lab_pin.sym} 8789 190 0 0 {name=l171 lab=net91}
C {devices/lab_pin.sym} 8969 150 0 1 {name=l172 lab=en}
C {devices/lab_pin.sym} 9269 150 0 0 {name=l173 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 9269 170 0 0 {name=l174 lab=_079_}
C {devices/lab_pin.sym} 9269 190 0 0 {name=l175 lab=net90}
C {devices/lab_pin.sym} 9449 150 0 1 {name=l176 lab=irq_en}
C {devices/lab_pin.sym} 9749 150 0 0 {name=l177 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 9749 170 0 0 {name=l178 lab=_080_}
C {devices/lab_pin.sym} 9749 190 0 0 {name=l179 lab=net90}
C {devices/lab_pin.sym} 9929 150 0 1 {name=l180 lab=done_flag}
C {devices/lab_pin.sym} 10229 150 0 0 {name=l181 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 10229 170 0 0 {name=l182 lab=net148}
C {devices/lab_pin.sym} 10229 190 0 0 {name=l183 lab=net90}
C {devices/lab_pin.sym} 10409 150 0 1 {name=l184 lab=al_flag}
C {devices/lab_pin.sym} 10709 150 0 0 {name=l185 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 10709 170 0 0 {name=l186 lab=_082_}
C {devices/lab_pin.sym} 10709 190 0 0 {name=l187 lab=net90}
C {devices/lab_pin.sym} 10889 150 0 1 {name=l188 lab=txdata_0_}
C {devices/lab_pin.sym} 11189 150 0 0 {name=l189 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 11189 170 0 0 {name=l190 lab=_083_}
C {devices/lab_pin.sym} 11189 190 0 0 {name=l191 lab=net90}
C {devices/lab_pin.sym} 11369 150 0 1 {name=l192 lab=txdata_1_}
C {devices/lab_pin.sym} 149 290 0 0 {name=l193 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 149 310 0 0 {name=l194 lab=_084_}
C {devices/lab_pin.sym} 149 330 0 0 {name=l195 lab=net89}
C {devices/lab_pin.sym} 329 290 0 1 {name=l196 lab=txdata_2_}
C {devices/lab_pin.sym} 629 290 0 0 {name=l197 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 629 310 0 0 {name=l198 lab=_085_}
C {devices/lab_pin.sym} 629 330 0 0 {name=l199 lab=net88}
C {devices/lab_pin.sym} 809 290 0 1 {name=l200 lab=txdata_3_}
C {devices/lab_pin.sym} 1109 290 0 0 {name=l201 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 1109 310 0 0 {name=l202 lab=_086_}
C {devices/lab_pin.sym} 1109 330 0 0 {name=l203 lab=net91}
C {devices/lab_pin.sym} 1289 290 0 1 {name=l204 lab=txdata_4_}
C {devices/lab_pin.sym} 1589 290 0 0 {name=l205 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 1589 310 0 0 {name=l206 lab=_087_}
C {devices/lab_pin.sym} 1589 330 0 0 {name=l207 lab=net80}
C {devices/lab_pin.sym} 1769 290 0 1 {name=l208 lab=txdata_5_}
C {devices/lab_pin.sym} 2069 290 0 0 {name=l209 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 2069 310 0 0 {name=l210 lab=_088_}
C {devices/lab_pin.sym} 2069 330 0 0 {name=l211 lab=net80}
C {devices/lab_pin.sym} 2249 290 0 1 {name=l212 lab=txdata_6_}
C {devices/lab_pin.sym} 2549 290 0 0 {name=l213 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 2549 310 0 0 {name=l214 lab=_089_}
C {devices/lab_pin.sym} 2549 330 0 0 {name=l215 lab=net81}
C {devices/lab_pin.sym} 2729 290 0 1 {name=l216 lab=txdata_7_}
C {devices/lab_pin.sym} 3029 290 0 0 {name=l217 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 3029 310 0 0 {name=l218 lab=_001_}
C {devices/lab_pin.sym} 3029 330 0 0 {name=l219 lab=net96}
C {devices/lab_pin.sym} 3209 290 0 1 {name=l220 lab=u_core_state_1_}
C {devices/lab_pin.sym} 3509 290 0 0 {name=l221 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 3509 310 0 0 {name=l222 lab=_002_}
C {devices/lab_pin.sym} 3509 330 0 0 {name=l223 lab=net93}
C {devices/lab_pin.sym} 3689 290 0 1 {name=l224 lab=u_core_state_2_}
C {devices/lab_pin.sym} 3989 290 0 0 {name=l225 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 3989 310 0 0 {name=l226 lab=_003_}
C {devices/lab_pin.sym} 3989 330 0 0 {name=l227 lab=net94}
C {devices/lab_pin.sym} 4169 290 0 1 {name=l228 lab=u_core_state_3_}
C {devices/lab_pin.sym} 4469 290 0 0 {name=l229 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 4469 310 0 0 {name=l230 lab=_021_}
C {devices/lab_pin.sym} 4469 330 0 0 {name=l231 lab=net87}
C {devices/lab_pin.sym} 4649 290 0 1 {name=l232 lab=u_core_scl_cnt_0_}
C {devices/lab_pin.sym} 4949 290 0 0 {name=l233 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 4949 310 0 0 {name=l234 lab=_022_}
C {devices/lab_pin.sym} 4949 330 0 0 {name=l235 lab=net83}
C {devices/lab_pin.sym} 5129 290 0 1 {name=l236 lab=u_core_scl_cnt_1_}
C {devices/lab_pin.sym} 5429 290 0 0 {name=l237 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 5429 310 0 0 {name=l238 lab=_023_}
C {devices/lab_pin.sym} 5429 330 0 0 {name=l239 lab=net83}
C {devices/lab_pin.sym} 5609 290 0 1 {name=l240 lab=u_core_scl_cnt_2_}
C {devices/lab_pin.sym} 5909 290 0 0 {name=l241 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 5909 310 0 0 {name=l242 lab=_004_}
C {devices/lab_pin.sym} 5909 330 0 0 {name=l243 lab=net80}
C {devices/lab_pin.sym} 6089 290 0 1 {name=l244 lab=u_core_cnt_0_}
C {devices/lab_pin.sym} 6389 290 0 0 {name=l245 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 6389 310 0 0 {name=l246 lab=_011_}
C {devices/lab_pin.sym} 6389 330 0 0 {name=l247 lab=net80}
C {devices/lab_pin.sym} 6569 290 0 1 {name=l248 lab=u_core_cnt_1_}
C {devices/lab_pin.sym} 6869 290 0 0 {name=l249 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 6869 310 0 0 {name=l250 lab=_012_}
C {devices/lab_pin.sym} 6869 330 0 0 {name=l251 lab=net79}
C {devices/lab_pin.sym} 7049 290 0 1 {name=l252 lab=u_core_cnt_2_}
C {devices/lab_pin.sym} 7349 290 0 0 {name=l253 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 7349 310 0 0 {name=l254 lab=_013_}
C {devices/lab_pin.sym} 7349 330 0 0 {name=l255 lab=net77}
C {devices/lab_pin.sym} 7529 290 0 1 {name=l256 lab=u_core_cnt_3_}
C {devices/lab_pin.sym} 7829 290 0 0 {name=l257 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 7829 310 0 0 {name=l258 lab=_014_}
C {devices/lab_pin.sym} 7829 330 0 0 {name=l259 lab=net77}
C {devices/lab_pin.sym} 8009 290 0 1 {name=l260 lab=u_core_cnt_4_}
C {devices/lab_pin.sym} 8309 290 0 0 {name=l261 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 8309 310 0 0 {name=l262 lab=_015_}
C {devices/lab_pin.sym} 8309 330 0 0 {name=l263 lab=net77}
C {devices/lab_pin.sym} 8489 290 0 1 {name=l264 lab=u_core_cnt_5_}
C {devices/lab_pin.sym} 8789 290 0 0 {name=l265 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 8789 310 0 0 {name=l266 lab=_016_}
C {devices/lab_pin.sym} 8789 330 0 0 {name=l267 lab=net77}
C {devices/lab_pin.sym} 8969 290 0 1 {name=l268 lab=u_core_cnt_6_}
C {devices/lab_pin.sym} 9269 290 0 0 {name=l269 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 9269 310 0 0 {name=l270 lab=_017_}
C {devices/lab_pin.sym} 9269 330 0 0 {name=l271 lab=net78}
C {devices/lab_pin.sym} 9449 290 0 1 {name=l272 lab=u_core_cnt_7_}
C {devices/lab_pin.sym} 9749 290 0 0 {name=l273 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 9749 310 0 0 {name=l274 lab=_018_}
C {devices/lab_pin.sym} 9749 330 0 0 {name=l275 lab=net81}
C {devices/lab_pin.sym} 9929 290 0 1 {name=l276 lab=u_core_cnt_8_}
C {devices/lab_pin.sym} 10229 290 0 0 {name=l277 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 10229 310 0 0 {name=l278 lab=_019_}
C {devices/lab_pin.sym} 10229 330 0 0 {name=l279 lab=net81}
C {devices/lab_pin.sym} 10409 290 0 1 {name=l280 lab=u_core_cnt_9_}
C {devices/lab_pin.sym} 10709 290 0 0 {name=l281 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 10709 310 0 0 {name=l282 lab=_005_}
C {devices/lab_pin.sym} 10709 330 0 0 {name=l283 lab=net86}
C {devices/lab_pin.sym} 10889 290 0 1 {name=l284 lab=u_core_cnt_10_}
C {devices/lab_pin.sym} 11189 290 0 0 {name=l285 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 11189 310 0 0 {name=l286 lab=_006_}
C {devices/lab_pin.sym} 11189 330 0 0 {name=l287 lab=net87}
C {devices/lab_pin.sym} 11369 290 0 1 {name=l288 lab=u_core_cnt_11_}
C {devices/lab_pin.sym} 149 430 0 0 {name=l289 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 149 450 0 0 {name=l290 lab=_007_}
C {devices/lab_pin.sym} 149 470 0 0 {name=l291 lab=net97}
C {devices/lab_pin.sym} 329 430 0 1 {name=l292 lab=u_core_cnt_12_}
C {devices/lab_pin.sym} 629 430 0 0 {name=l293 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 629 450 0 0 {name=l294 lab=_008_}
C {devices/lab_pin.sym} 629 470 0 0 {name=l295 lab=net83}
C {devices/lab_pin.sym} 809 430 0 1 {name=l296 lab=u_core_cnt_13_}
C {devices/lab_pin.sym} 1109 430 0 0 {name=l297 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 1109 450 0 0 {name=l298 lab=_009_}
C {devices/lab_pin.sym} 1109 470 0 0 {name=l299 lab=net85}
C {devices/lab_pin.sym} 1289 430 0 1 {name=l300 lab=u_core_cnt_14_}
C {devices/lab_pin.sym} 1589 430 0 0 {name=l301 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 1589 450 0 0 {name=l302 lab=net163}
C {devices/lab_pin.sym} 1589 470 0 0 {name=l303 lab=net83}
C {devices/lab_pin.sym} 1769 430 0 1 {name=l304 lab=u_core_cnt_15_}
C {devices/lab_pin.sym} 2069 430 0 0 {name=l305 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 2069 450 0 0 {name=l306 lab=_025_}
C {devices/lab_pin.sym} 2069 470 0 0 {name=l307 lab=net85}
C {devices/lab_pin.sym} 2249 430 0 1 {name=l308 lab=u_core_sda_cnt_0_}
C {devices/lab_pin.sym} 2549 430 0 0 {name=l309 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 2549 450 0 0 {name=l310 lab=net159}
C {devices/lab_pin.sym} 2549 470 0 0 {name=l311 lab=net82}
C {devices/lab_pin.sym} 2729 430 0 1 {name=l312 lab=u_core_sda_cnt_1_}
C {devices/lab_pin.sym} 3029 430 0 0 {name=l313 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 3029 450 0 0 {name=l314 lab=_027_}
C {devices/lab_pin.sym} 3029 470 0 0 {name=l315 lab=net82}
C {devices/lab_pin.sym} 3209 430 0 1 {name=l316 lab=u_core_sda_cnt_2_}
C {devices/lab_pin.sym} 3509 430 0 0 {name=l317 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 3509 450 0 0 {name=l318 lab=_020_}
C {devices/lab_pin.sym} 3509 470 0 0 {name=l319 lab=net93}
C {devices/lab_pin.sym} 3689 430 0 1 {name=l320 lab=done}
C {devices/lab_pin.sym} 3989 430 0 0 {name=l321 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 3989 450 0 0 {name=l322 lab=_028_}
C {devices/lab_pin.sym} 3989 470 0 0 {name=l323 lab=net94}
C {devices/lab_pin.sym} 4169 430 0 1 {name=l324 lab=net51}
C {devices/lab_pin.sym} 4469 430 0 0 {name=l325 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 4469 450 0 0 {name=l326 lab=_024_}
C {devices/lab_pin.sym} 4469 470 0 0 {name=l327 lab=net96}
C {devices/lab_pin.sym} 4649 430 0 1 {name=l328 lab=net50}
C {devices/lab_pin.sym} 4949 430 0 0 {name=l329 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 4949 450 0 0 {name=l330 lab=_060_}
C {devices/lab_pin.sym} 4949 470 0 0 {name=l331 lab=net87}
C {devices/lab_pin.sym} 5129 430 0 1 {name=l332 lab=u_core_scl_s}
C {devices/lab_pin.sym} 5429 430 0 0 {name=l333 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 5429 450 0 0 {name=l334 lab=_061_}
C {devices/lab_pin.sym} 5429 470 0 0 {name=l335 lab=net83}
C {devices/lab_pin.sym} 5609 430 0 1 {name=l336 lab=u_core_sda_s}
C {devices/lab_pin.sym} 5909 430 0 0 {name=l337 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 5909 450 0 0 {name=l338 lab=_064_}
C {devices/lab_pin.sym} 5909 470 0 0 {name=l339 lab=net80}
C {devices/lab_pin.sym} 6089 430 0 1 {name=l340 lab=prescale_2_}
C {devices/lab_pin.sym} 6389 430 0 0 {name=l341 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 6389 450 0 0 {name=l342 lab=_065_}
C {devices/lab_pin.sym} 6389 470 0 0 {name=l343 lab=net78}
C {devices/lab_pin.sym} 6569 430 0 1 {name=l344 lab=prescale_3_}
C {devices/lab_pin.sym} 6869 430 0 0 {name=l345 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 6869 450 0 0 {name=l346 lab=_066_}
C {devices/lab_pin.sym} 6869 470 0 0 {name=l347 lab=net79}
C {devices/lab_pin.sym} 7049 430 0 1 {name=l348 lab=prescale_4_}
C {devices/lab_pin.sym} 7349 430 0 0 {name=l349 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 7349 450 0 0 {name=l350 lab=_067_}
C {devices/lab_pin.sym} 7349 470 0 0 {name=l351 lab=net80}
C {devices/lab_pin.sym} 7529 430 0 1 {name=l352 lab=prescale_5_}
C {devices/lab_pin.sym} 7829 430 0 0 {name=l353 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 7829 450 0 0 {name=l354 lab=_068_}
C {devices/lab_pin.sym} 7829 470 0 0 {name=l355 lab=net77}
C {devices/lab_pin.sym} 8009 430 0 1 {name=l356 lab=prescale_6_}
C {devices/lab_pin.sym} 8309 430 0 0 {name=l357 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 8309 450 0 0 {name=l358 lab=_000_}
C {devices/lab_pin.sym} 8309 470 0 0 {name=l359 lab=net93}
C {devices/lab_pin.sym} 8489 430 0 1 {name=l360 lab=u_core_state_0_}
C {devices/lab_pin.sym} 8789 430 0 0 {name=l361 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 8789 450 0 0 {name=l362 lab=net32}
C {devices/lab_pin.sym} 8789 470 0 0 {name=l363 lab=net82}
C {devices/lab_pin.sym} 8969 430 0 1 {name=l364 lab=u_core_sda_q_0_}
C {devices/lab_pin.sym} 9269 430 0 0 {name=l365 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 9269 450 0 0 {name=l366 lab=net119}
C {devices/lab_pin.sym} 9269 470 0 0 {name=l367 lab=net83}
C {devices/lab_pin.sym} 9449 430 0 1 {name=l368 lab=u_core_sda_q_1_}
C {devices/lab_pin.sym} 9749 430 0 0 {name=l369 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 9749 450 0 0 {name=l370 lab=net31}
C {devices/lab_pin.sym} 9749 470 0 0 {name=l371 lab=net82}
C {devices/lab_pin.sym} 9929 430 0 1 {name=l372 lab=u_core_scl_q_0_}
C {devices/lab_pin.sym} 10229 430 0 0 {name=l373 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 10229 450 0 0 {name=l374 lab=net120}
C {devices/lab_pin.sym} 10229 470 0 0 {name=l375 lab=net85}
C {devices/lab_pin.sym} 10409 430 0 1 {name=l376 lab=u_core_scl_q_1_}
C {devices/lab_pin.sym} 219 730 0 1 {name=l377 lab=nc_dig_apb_i2c_master_HI}
C {devices/lab_pin.sym} 219 770 0 1 {name=l378 lab=prdata[16]}
C {devices/lab_pin.sym} 699 730 0 1 {name=l379 lab=nc_dig_apb_i2c_master_102_HI}
C {devices/lab_pin.sym} 699 770 0 1 {name=l380 lab=prdata[17]}
C {devices/lab_pin.sym} 1179 730 0 1 {name=l381 lab=nc_dig_apb_i2c_master_103_HI}
C {devices/lab_pin.sym} 1179 770 0 1 {name=l382 lab=prdata[18]}
C {devices/lab_pin.sym} 1659 730 0 1 {name=l383 lab=nc_dig_apb_i2c_master_104_HI}
C {devices/lab_pin.sym} 1659 770 0 1 {name=l384 lab=prdata[19]}
C {devices/lab_pin.sym} 2139 730 0 1 {name=l385 lab=nc_dig_apb_i2c_master_105_HI}
C {devices/lab_pin.sym} 2139 770 0 1 {name=l386 lab=prdata[20]}
C {devices/lab_pin.sym} 2619 730 0 1 {name=l387 lab=nc_dig_apb_i2c_master_106_HI}
C {devices/lab_pin.sym} 2619 770 0 1 {name=l388 lab=prdata[21]}
C {devices/lab_pin.sym} 3099 730 0 1 {name=l389 lab=nc_dig_apb_i2c_master_107_HI}
C {devices/lab_pin.sym} 3099 770 0 1 {name=l390 lab=prdata[22]}
C {devices/lab_pin.sym} 3579 730 0 1 {name=l391 lab=nc_dig_apb_i2c_master_108_HI}
C {devices/lab_pin.sym} 3579 770 0 1 {name=l392 lab=prdata[23]}
C {devices/lab_pin.sym} 4059 730 0 1 {name=l393 lab=nc_dig_apb_i2c_master_109_HI}
C {devices/lab_pin.sym} 4059 770 0 1 {name=l394 lab=prdata[24]}
C {devices/lab_pin.sym} 4539 730 0 1 {name=l395 lab=nc_dig_apb_i2c_master_110_HI}
C {devices/lab_pin.sym} 4539 770 0 1 {name=l396 lab=prdata[25]}
C {devices/lab_pin.sym} 5019 730 0 1 {name=l397 lab=nc_dig_apb_i2c_master_111_HI}
C {devices/lab_pin.sym} 5019 770 0 1 {name=l398 lab=prdata[26]}
C {devices/lab_pin.sym} 5499 730 0 1 {name=l399 lab=nc_dig_apb_i2c_master_112_HI}
C {devices/lab_pin.sym} 5499 770 0 1 {name=l400 lab=prdata[27]}
C {devices/lab_pin.sym} 5979 730 0 1 {name=l401 lab=nc_dig_apb_i2c_master_113_HI}
C {devices/lab_pin.sym} 5979 770 0 1 {name=l402 lab=prdata[28]}
C {devices/lab_pin.sym} 6459 730 0 1 {name=l403 lab=nc_dig_apb_i2c_master_114_HI}
C {devices/lab_pin.sym} 6459 770 0 1 {name=l404 lab=prdata[29]}
C {devices/lab_pin.sym} 6939 730 0 1 {name=l405 lab=nc_dig_apb_i2c_master_115_HI}
C {devices/lab_pin.sym} 6939 770 0 1 {name=l406 lab=prdata[30]}
C {devices/lab_pin.sym} 7419 730 0 1 {name=l407 lab=nc_dig_apb_i2c_master_116_HI}
C {devices/lab_pin.sym} 7419 770 0 1 {name=l408 lab=prdata[31]}
C {devices/lab_pin.sym} 7899 730 0 1 {name=l409 lab=nc_dig_apb_i2c_master_117_HI}
C {devices/lab_pin.sym} 7899 770 0 1 {name=l410 lab=pslverr}
C {devices/lab_pin.sym} 8379 730 0 1 {name=l411 lab=pready}
C {devices/lab_pin.sym} 8379 770 0 1 {name=l412 lab=nc_dig_apb_i2c_master_118_LO}
C {devices/lab_pin.sym} 149 1040 0 0 {name=l413 lab=_209_}
C {devices/lab_pin.sym} 229 1040 0 1 {name=l414 lab=net53}
C {devices/lab_pin.sym} 629 1040 0 0 {name=l415 lab=pwdata[0]}
C {devices/lab_pin.sym} 709 1040 0 1 {name=l416 lab=net13}
C {devices/lab_pin.sym} 1109 1040 0 0 {name=l417 lab=pwdata[1]}
C {devices/lab_pin.sym} 1189 1040 0 1 {name=l418 lab=net20}
C {devices/lab_pin.sym} 1589 1040 0 0 {name=l419 lab=pwdata[3]}
C {devices/lab_pin.sym} 1669 1040 0 1 {name=l420 lab=net22}
C {devices/lab_pin.sym} 2069 1040 0 0 {name=l421 lab=net59}
C {devices/lab_pin.sym} 2149 1040 0 1 {name=l422 lab=net58}
C {devices/lab_pin.sym} 2549 1040 0 0 {name=l423 lab=_296_}
C {devices/lab_pin.sym} 2629 1040 0 1 {name=l424 lab=net56}
C {devices/lab_pin.sym} 3029 1040 0 0 {name=l425 lab=pwdata[2]}
C {devices/lab_pin.sym} 3109 1040 0 1 {name=l426 lab=net21}
C {devices/lab_pin.sym} 3509 1040 0 0 {name=l427 lab=net82}
C {devices/lab_pin.sym} 3589 1040 0 1 {name=l428 lab=net83}
C {devices/lab_pin.sym} 3989 1040 0 0 {name=l429 lab=net84}
C {devices/lab_pin.sym} 4069 1040 0 1 {name=l430 lab=net85}
C {devices/lab_pin.sym} 4469 1040 0 0 {name=l431 lab=net86}
C {devices/lab_pin.sym} 4549 1040 0 1 {name=l432 lab=net87}
C {devices/lab_pin.sym} 4949 1040 0 0 {name=l433 lab=_284_}
C {devices/lab_pin.sym} 5029 1040 0 1 {name=l434 lab=net52}
C {devices/lab_pin.sym} 5429 1040 0 0 {name=l435 lab=net33}
C {devices/lab_pin.sym} 5509 1040 0 1 {name=l436 lab=irq}
C {devices/lab_pin.sym} 5909 1040 0 0 {name=l437 lab=net34}
C {devices/lab_pin.sym} 5989 1040 0 1 {name=l438 lab=prdata[0]}
C {devices/lab_pin.sym} 6389 1040 0 0 {name=l439 lab=net35}
C {devices/lab_pin.sym} 6469 1040 0 1 {name=l440 lab=prdata[10]}
C {devices/lab_pin.sym} 6869 1040 0 0 {name=l441 lab=net36}
C {devices/lab_pin.sym} 6949 1040 0 1 {name=l442 lab=prdata[11]}
C {devices/lab_pin.sym} 7349 1040 0 0 {name=l443 lab=net37}
C {devices/lab_pin.sym} 7429 1040 0 1 {name=l444 lab=prdata[12]}
C {devices/lab_pin.sym} 7829 1040 0 0 {name=l445 lab=net38}
C {devices/lab_pin.sym} 7909 1040 0 1 {name=l446 lab=prdata[13]}
C {devices/lab_pin.sym} 8309 1040 0 0 {name=l447 lab=net39}
C {devices/lab_pin.sym} 8389 1040 0 1 {name=l448 lab=prdata[14]}
C {devices/lab_pin.sym} 8789 1040 0 0 {name=l449 lab=net40}
C {devices/lab_pin.sym} 8869 1040 0 1 {name=l450 lab=prdata[15]}
C {devices/lab_pin.sym} 9269 1040 0 0 {name=l451 lab=net41}
C {devices/lab_pin.sym} 9349 1040 0 1 {name=l452 lab=prdata[1]}
C {devices/lab_pin.sym} 9749 1040 0 0 {name=l453 lab=net42}
C {devices/lab_pin.sym} 9829 1040 0 1 {name=l454 lab=prdata[2]}
C {devices/lab_pin.sym} 10229 1040 0 0 {name=l455 lab=net43}
C {devices/lab_pin.sym} 10309 1040 0 1 {name=l456 lab=prdata[3]}
C {devices/lab_pin.sym} 10709 1040 0 0 {name=l457 lab=net44}
C {devices/lab_pin.sym} 10789 1040 0 1 {name=l458 lab=prdata[4]}
C {devices/lab_pin.sym} 11189 1040 0 0 {name=l459 lab=net45}
C {devices/lab_pin.sym} 11269 1040 0 1 {name=l460 lab=prdata[5]}
C {devices/lab_pin.sym} 149 1160 0 0 {name=l461 lab=net46}
C {devices/lab_pin.sym} 229 1160 0 1 {name=l462 lab=prdata[6]}
C {devices/lab_pin.sym} 629 1160 0 0 {name=l463 lab=net47}
C {devices/lab_pin.sym} 709 1160 0 1 {name=l464 lab=prdata[7]}
C {devices/lab_pin.sym} 1109 1160 0 0 {name=l465 lab=net48}
C {devices/lab_pin.sym} 1189 1160 0 1 {name=l466 lab=prdata[8]}
C {devices/lab_pin.sym} 1589 1160 0 0 {name=l467 lab=net49}
C {devices/lab_pin.sym} 1669 1160 0 1 {name=l468 lab=prdata[9]}
C {devices/lab_pin.sym} 2069 1160 0 0 {name=l469 lab=net50}
C {devices/lab_pin.sym} 2149 1160 0 1 {name=l470 lab=scl_o_en}
C {devices/lab_pin.sym} 2549 1160 0 0 {name=l471 lab=net51}
C {devices/lab_pin.sym} 2629 1160 0 1 {name=l472 lab=sda_o_en}
C {devices/lab_pin.sym} 3029 1160 0 0 {name=l473 lab=_153_}
C {devices/lab_pin.sym} 3109 1160 0 1 {name=l474 lab=net55}
C {devices/lab_pin.sym} 3509 1160 0 0 {name=l475 lab=net93}
C {devices/lab_pin.sym} 3589 1160 0 1 {name=l476 lab=net94}
C {devices/lab_pin.sym} 3989 1160 0 0 {name=l477 lab=_246_}
C {devices/lab_pin.sym} 4069 1160 0 1 {name=l478 lab=net71}
C {devices/lab_pin.sym} 4469 1160 0 0 {name=l479 lab=net63}
C {devices/lab_pin.sym} 4549 1160 0 1 {name=l480 lab=net64}
C {devices/lab_pin.sym} 4949 1160 0 0 {name=l481 lab=net72}
C {devices/lab_pin.sym} 5029 1160 0 1 {name=l482 lab=net73}
C {devices/lab_pin.sym} 5429 1160 0 0 {name=l483 lab=net76}
C {devices/lab_pin.sym} 5509 1160 0 1 {name=l484 lab=net75}
C {devices/lab_pin.sym} 5909 1160 0 0 {name=l485 lab=net74}
C {devices/lab_pin.sym} 5989 1160 0 1 {name=l486 lab=net76}
C {devices/lab_pin.sym} 6389 1160 0 0 {name=l487 lab=net77}
C {devices/lab_pin.sym} 6469 1160 0 1 {name=l488 lab=net78}
C {devices/lab_pin.sym} 6869 1160 0 0 {name=l489 lab=net79}
C {devices/lab_pin.sym} 6949 1160 0 1 {name=l490 lab=net80}
C {devices/lab_pin.sym} 7349 1160 0 0 {name=l491 lab=net88}
C {devices/lab_pin.sym} 7429 1160 0 1 {name=l492 lab=net89}
C {devices/lab_pin.sym} 7829 1160 0 0 {name=l493 lab=net91}
C {devices/lab_pin.sym} 7909 1160 0 1 {name=l494 lab=net92}
C {devices/lab_pin.sym} 8309 1160 0 0 {name=l495 lab=net95}
C {devices/lab_pin.sym} 8389 1160 0 1 {name=l496 lab=net96}
C {devices/lab_pin.sym} 8789 1160 0 0 {name=l497 lab=net97}
C {devices/lab_pin.sym} 8869 1160 0 1 {name=l498 lab=net98}
C {devices/lab_pin.sym} 9269 1160 0 0 {name=l499 lab=_113_}
C {devices/lab_pin.sym} 9349 1160 0 1 {name=l500 lab=net59}
C {devices/lab_pin.sym} 9749 1160 0 0 {name=l501 lab=_244_}
C {devices/lab_pin.sym} 9829 1160 0 1 {name=l502 lab=net60}
C {devices/lab_pin.sym} 10229 1160 0 0 {name=l503 lab=_241_}
C {devices/lab_pin.sym} 10309 1160 0 1 {name=l504 lab=net61}
C {devices/lab_pin.sym} 10709 1160 0 0 {name=l505 lab=_111_}
C {devices/lab_pin.sym} 10789 1160 0 1 {name=l506 lab=net65}
C {devices/lab_pin.sym} 11189 1160 0 0 {name=l507 lab=net22}
C {devices/lab_pin.sym} 11269 1160 0 1 {name=l508 lab=net99}
C {devices/lab_pin.sym} 149 1280 0 0 {name=l509 lab=net20}
C {devices/lab_pin.sym} 229 1280 0 1 {name=l510 lab=net100}
C {devices/lab_pin.sym} 629 1280 0 0 {name=l511 lab=net13}
C {devices/lab_pin.sym} 709 1280 0 1 {name=l512 lab=net101}
C {devices/lab_pin.sym} 1109 1280 0 0 {name=l513 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 1189 1280 0 1 {name=l514 lab=nc_clkload0_X}
C {devices/lab_pin.sym} 1589 1280 0 0 {name=l515 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 1669 1280 0 1 {name=l516 lab=nc_clkload1_X}
C {devices/lab_pin.sym} 2069 1280 0 0 {name=l517 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 2149 1280 0 1 {name=l518 lab=nc_clkload2_X}
C {devices/lab_pin.sym} 2549 1280 0 0 {name=l519 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 2629 1280 0 1 {name=l520 lab=nc_clkload3_X}
C {devices/lab_pin.sym} 3029 1280 0 0 {name=l521 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 3109 1280 0 1 {name=l522 lab=nc_clkload4_X}
C {devices/lab_pin.sym} 3509 1280 0 0 {name=l523 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 3589 1280 0 1 {name=l524 lab=nc_clkload5_X}
C {devices/lab_pin.sym} 3989 1280 0 0 {name=l525 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 4069 1280 0 1 {name=l526 lab=nc_clkload6_X}
C {devices/lab_pin.sym} 4469 1280 0 0 {name=l527 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 4549 1280 0 1 {name=l528 lab=nc_clkload7_X}
C {devices/lab_pin.sym} 4949 1280 0 0 {name=l529 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 5029 1280 0 1 {name=l530 lab=nc_clkload8_X}
C {devices/lab_pin.sym} 5429 1280 0 0 {name=l531 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 5509 1280 0 1 {name=l532 lab=nc_clkload9_X}
C {devices/lab_pin.sym} 5909 1280 0 0 {name=l533 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 5989 1280 0 1 {name=l534 lab=nc_clkload10_X}
C {devices/lab_pin.sym} 6389 1280 0 0 {name=l535 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 6469 1280 0 1 {name=l536 lab=nc_clkload11_X}
C {devices/lab_pin.sym} 6869 1280 0 0 {name=l537 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 6949 1280 0 1 {name=l538 lab=nc_clkload12_X}
C {devices/lab_pin.sym} 7349 1280 0 0 {name=l539 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 7429 1280 0 1 {name=l540 lab=nc_clkload13_X}
C {devices/lab_pin.sym} 7829 1280 0 0 {name=l541 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 7909 1280 0 1 {name=l542 lab=nc_clkload14_X}
C {devices/lab_pin.sym} 8309 1280 0 0 {name=l543 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8389 1280 0 1 {name=l544 lab=clknet_4_0_0_clk}
C {devices/lab_pin.sym} 8789 1280 0 0 {name=l545 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8869 1280 0 1 {name=l546 lab=clknet_4_1_0_clk}
C {devices/lab_pin.sym} 9269 1280 0 0 {name=l547 lab=clknet_0_clk}
C {devices/lab_pin.sym} 9349 1280 0 1 {name=l548 lab=clknet_4_2_0_clk}
C {devices/lab_pin.sym} 9749 1280 0 0 {name=l549 lab=clknet_0_clk}
C {devices/lab_pin.sym} 9829 1280 0 1 {name=l550 lab=clknet_4_3_0_clk}
C {devices/lab_pin.sym} 10229 1280 0 0 {name=l551 lab=clknet_0_clk}
C {devices/lab_pin.sym} 10309 1280 0 1 {name=l552 lab=clknet_4_4_0_clk}
C {devices/lab_pin.sym} 10709 1280 0 0 {name=l553 lab=clknet_0_clk}
C {devices/lab_pin.sym} 10789 1280 0 1 {name=l554 lab=clknet_4_5_0_clk}
C {devices/lab_pin.sym} 11189 1280 0 0 {name=l555 lab=clknet_0_clk}
C {devices/lab_pin.sym} 11269 1280 0 1 {name=l556 lab=clknet_4_6_0_clk}
C {devices/lab_pin.sym} 149 1400 0 0 {name=l557 lab=clknet_0_clk}
C {devices/lab_pin.sym} 229 1400 0 1 {name=l558 lab=clknet_4_7_0_clk}
C {devices/lab_pin.sym} 629 1400 0 0 {name=l559 lab=clknet_0_clk}
C {devices/lab_pin.sym} 709 1400 0 1 {name=l560 lab=clknet_4_8_0_clk}
C {devices/lab_pin.sym} 1109 1400 0 0 {name=l561 lab=clknet_0_clk}
C {devices/lab_pin.sym} 1189 1400 0 1 {name=l562 lab=clknet_4_9_0_clk}
C {devices/lab_pin.sym} 1589 1400 0 0 {name=l563 lab=clknet_0_clk}
C {devices/lab_pin.sym} 1669 1400 0 1 {name=l564 lab=clknet_4_10_0_clk}
C {devices/lab_pin.sym} 2069 1400 0 0 {name=l565 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2149 1400 0 1 {name=l566 lab=clknet_4_11_0_clk}
C {devices/lab_pin.sym} 2549 1400 0 0 {name=l567 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2629 1400 0 1 {name=l568 lab=clknet_4_12_0_clk}
C {devices/lab_pin.sym} 3029 1400 0 0 {name=l569 lab=clknet_0_clk}
C {devices/lab_pin.sym} 3109 1400 0 1 {name=l570 lab=clknet_4_13_0_clk}
C {devices/lab_pin.sym} 3509 1400 0 0 {name=l571 lab=clknet_0_clk}
C {devices/lab_pin.sym} 3589 1400 0 1 {name=l572 lab=clknet_4_14_0_clk}
C {devices/lab_pin.sym} 3989 1400 0 0 {name=l573 lab=clknet_0_clk}
C {devices/lab_pin.sym} 4069 1400 0 1 {name=l574 lab=clknet_4_15_0_clk}
C {devices/lab_pin.sym} 4469 1400 0 0 {name=l575 lab=clk}
C {devices/lab_pin.sym} 4549 1400 0 1 {name=l576 lab=clknet_0_clk}
C {devices/lab_pin.sym} 4949 1400 0 0 {name=l577 lab=_209_}
C {devices/lab_pin.sym} 5029 1400 0 1 {name=l578 lab=net54}
C {devices/lab_pin.sym} 5429 1400 0 0 {name=l579 lab=_296_}
C {devices/lab_pin.sym} 5509 1400 0 1 {name=l580 lab=net57}
C {devices/lab_pin.sym} 5909 1400 0 0 {name=l581 lab=net63}
C {devices/lab_pin.sym} 5989 1400 0 1 {name=l582 lab=net62}
C {devices/lab_pin.sym} 6389 1400 0 0 {name=l583 lab=_239_}
C {devices/lab_pin.sym} 6469 1400 0 1 {name=l584 lab=net63}
C {devices/lab_pin.sym} 6869 1400 0 0 {name=l585 lab=net76}
C {devices/lab_pin.sym} 6949 1400 0 1 {name=l586 lab=net72}
C {devices/lab_pin.sym} 7349 1400 0 0 {name=l587 lab=u_core_state_0_}
C {devices/lab_pin.sym} 7429 1400 0 1 {name=l588 lab=net74}
C {devices/lab_pin.sym} 7829 1400 0 0 {name=l589 lab=net81}
C {devices/lab_pin.sym} 7909 1400 0 1 {name=l590 lab=net77}
C {devices/lab_pin.sym} 8309 1400 0 0 {name=l591 lab=net81}
C {devices/lab_pin.sym} 8389 1400 0 1 {name=l592 lab=net79}
C {devices/lab_pin.sym} 8789 1400 0 0 {name=l593 lab=net97}
C {devices/lab_pin.sym} 8869 1400 0 1 {name=l594 lab=net81}
C {devices/lab_pin.sym} 9269 1400 0 0 {name=l595 lab=net85}
C {devices/lab_pin.sym} 9349 1400 0 1 {name=l596 lab=net82}
C {devices/lab_pin.sym} 9749 1400 0 0 {name=l597 lab=net86}
C {devices/lab_pin.sym} 9829 1400 0 1 {name=l598 lab=net84}
C {devices/lab_pin.sym} 10229 1400 0 0 {name=l599 lab=net97}
C {devices/lab_pin.sym} 10309 1400 0 1 {name=l600 lab=net86}
C {devices/lab_pin.sym} 10709 1400 0 0 {name=l601 lab=net98}
C {devices/lab_pin.sym} 10789 1400 0 1 {name=l602 lab=net88}
C {devices/lab_pin.sym} 11189 1400 0 0 {name=l603 lab=net91}
C {devices/lab_pin.sym} 11269 1400 0 1 {name=l604 lab=net90}
C {devices/lab_pin.sym} 149 1520 0 0 {name=l605 lab=net98}
C {devices/lab_pin.sym} 229 1520 0 1 {name=l606 lab=net91}
C {devices/lab_pin.sym} 629 1520 0 0 {name=l607 lab=net95}
C {devices/lab_pin.sym} 709 1520 0 1 {name=l608 lab=net93}
C {devices/lab_pin.sym} 1109 1520 0 0 {name=l609 lab=net98}
C {devices/lab_pin.sym} 1189 1520 0 1 {name=l610 lab=net95}
C {devices/lab_pin.sym} 1589 1520 0 0 {name=l611 lab=net30}
C {devices/lab_pin.sym} 1669 1520 0 1 {name=l612 lab=net97}
C {devices/lab_pin.sym} 2069 1520 0 0 {name=l613 lab=paddr[10]}
C {devices/lab_pin.sym} 2149 1520 0 1 {name=l614 lab=net1}
C {devices/lab_pin.sym} 2549 1520 0 0 {name=l615 lab=paddr[11]}
C {devices/lab_pin.sym} 2629 1520 0 1 {name=l616 lab=net2}
C {devices/lab_pin.sym} 3029 1520 0 0 {name=l617 lab=paddr[2]}
C {devices/lab_pin.sym} 3109 1520 0 1 {name=l618 lab=net3}
C {devices/lab_pin.sym} 3509 1520 0 0 {name=l619 lab=paddr[3]}
C {devices/lab_pin.sym} 3589 1520 0 1 {name=l620 lab=net4}
C {devices/lab_pin.sym} 3989 1520 0 0 {name=l621 lab=paddr[4]}
C {devices/lab_pin.sym} 4069 1520 0 1 {name=l622 lab=net5}
C {devices/lab_pin.sym} 4469 1520 0 0 {name=l623 lab=paddr[5]}
C {devices/lab_pin.sym} 4549 1520 0 1 {name=l624 lab=net6}
C {devices/lab_pin.sym} 4949 1520 0 0 {name=l625 lab=paddr[6]}
C {devices/lab_pin.sym} 5029 1520 0 1 {name=l626 lab=net7}
C {devices/lab_pin.sym} 5429 1520 0 0 {name=l627 lab=paddr[7]}
C {devices/lab_pin.sym} 5509 1520 0 1 {name=l628 lab=net8}
C {devices/lab_pin.sym} 5909 1520 0 0 {name=l629 lab=paddr[8]}
C {devices/lab_pin.sym} 5989 1520 0 1 {name=l630 lab=net9}
C {devices/lab_pin.sym} 6389 1520 0 0 {name=l631 lab=paddr[9]}
C {devices/lab_pin.sym} 6469 1520 0 1 {name=l632 lab=net10}
C {devices/lab_pin.sym} 6869 1520 0 0 {name=l633 lab=penable}
C {devices/lab_pin.sym} 6949 1520 0 1 {name=l634 lab=net11}
C {devices/lab_pin.sym} 7349 1520 0 0 {name=l635 lab=psel}
C {devices/lab_pin.sym} 7429 1520 0 1 {name=l636 lab=net12}
C {devices/lab_pin.sym} 7829 1520 0 0 {name=l637 lab=pwdata[10]}
C {devices/lab_pin.sym} 7909 1520 0 1 {name=l638 lab=net14}
C {devices/lab_pin.sym} 8309 1520 0 0 {name=l639 lab=pwdata[11]}
C {devices/lab_pin.sym} 8389 1520 0 1 {name=l640 lab=net15}
C {devices/lab_pin.sym} 8789 1520 0 0 {name=l641 lab=pwdata[12]}
C {devices/lab_pin.sym} 8869 1520 0 1 {name=l642 lab=net16}
C {devices/lab_pin.sym} 9269 1520 0 0 {name=l643 lab=pwdata[13]}
C {devices/lab_pin.sym} 9349 1520 0 1 {name=l644 lab=net17}
C {devices/lab_pin.sym} 9749 1520 0 0 {name=l645 lab=pwdata[14]}
C {devices/lab_pin.sym} 9829 1520 0 1 {name=l646 lab=net18}
C {devices/lab_pin.sym} 10229 1520 0 0 {name=l647 lab=pwdata[15]}
C {devices/lab_pin.sym} 10309 1520 0 1 {name=l648 lab=net19}
C {devices/lab_pin.sym} 10709 1520 0 0 {name=l649 lab=pwdata[4]}
C {devices/lab_pin.sym} 10789 1520 0 1 {name=l650 lab=net23}
C {devices/lab_pin.sym} 11189 1520 0 0 {name=l651 lab=pwdata[5]}
C {devices/lab_pin.sym} 11269 1520 0 1 {name=l652 lab=net24}
C {devices/lab_pin.sym} 149 1640 0 0 {name=l653 lab=pwdata[6]}
C {devices/lab_pin.sym} 229 1640 0 1 {name=l654 lab=net25}
C {devices/lab_pin.sym} 629 1640 0 0 {name=l655 lab=pwdata[7]}
C {devices/lab_pin.sym} 709 1640 0 1 {name=l656 lab=net26}
C {devices/lab_pin.sym} 1109 1640 0 0 {name=l657 lab=pwdata[8]}
C {devices/lab_pin.sym} 1189 1640 0 1 {name=l658 lab=net27}
C {devices/lab_pin.sym} 1589 1640 0 0 {name=l659 lab=pwdata[9]}
C {devices/lab_pin.sym} 1669 1640 0 1 {name=l660 lab=net28}
C {devices/lab_pin.sym} 2069 1640 0 0 {name=l661 lab=pwrite}
C {devices/lab_pin.sym} 2149 1640 0 1 {name=l662 lab=net29}
C {devices/lab_pin.sym} 2549 1640 0 0 {name=l663 lab=rst_n}
C {devices/lab_pin.sym} 2629 1640 0 1 {name=l664 lab=net30}
C {devices/lab_pin.sym} 3029 1640 0 0 {name=l665 lab=scl_i}
C {devices/lab_pin.sym} 3109 1640 0 1 {name=l666 lab=net31}
C {devices/lab_pin.sym} 3509 1640 0 0 {name=l667 lab=sda_i}
C {devices/lab_pin.sym} 3589 1640 0 1 {name=l668 lab=net32}
C {devices/lab_pin.sym} 3989 1640 0 0 {name=l669 lab=net67}
C {devices/lab_pin.sym} 4069 1640 0 1 {name=l670 lab=net66}
C {devices/lab_pin.sym} 4469 1640 0 0 {name=l671 lab=net68}
C {devices/lab_pin.sym} 4549 1640 0 1 {name=l672 lab=net67}
C {devices/lab_pin.sym} 4949 1640 0 0 {name=l673 lab=_246_}
C {devices/lab_pin.sym} 5029 1640 0 1 {name=l674 lab=net69}
C {devices/lab_pin.sym} 5429 1640 0 0 {name=l675 lab=net71}
C {devices/lab_pin.sym} 5509 1640 0 1 {name=l676 lab=net70}
C {devices/lab_pin.sym} 5909 1640 0 0 {name=l677 lab=_246_}
C {devices/lab_pin.sym} 5989 1640 0 1 {name=l678 lab=net68}
C {devices/lab_pin.sym} 6389 1640 0 0 {name=l679 lab=u_core_sda_q_0_}
C {devices/lab_pin.sym} 6469 1640 0 1 {name=l680 lab=net119}
C {devices/lab_pin.sym} 6869 1640 0 0 {name=l681 lab=u_core_scl_q_0_}
C {devices/lab_pin.sym} 6949 1640 0 1 {name=l682 lab=net120}
C {devices/lab_pin.sym} 7349 1640 0 0 {name=l683 lab=u_core_scl_cnt_0_}
C {devices/lab_pin.sym} 7429 1640 0 1 {name=l684 lab=net121}
C {devices/lab_pin.sym} 7829 1640 0 0 {name=l685 lab=u_core_sda_cnt_0_}
C {devices/lab_pin.sym} 7909 1640 0 1 {name=l686 lab=net122}
C {devices/lab_pin.sym} 8309 1640 0 0 {name=l687 lab=u_core_sr_4_}
C {devices/lab_pin.sym} 8389 1640 0 1 {name=l688 lab=net123}
C {devices/lab_pin.sym} 8789 1640 0 0 {name=l689 lab=_034_}
C {devices/lab_pin.sym} 8869 1640 0 1 {name=l690 lab=net124}
C {devices/lab_pin.sym} 9269 1640 0 0 {name=l691 lab=u_core_scl_cnt_2_}
C {devices/lab_pin.sym} 9349 1640 0 1 {name=l692 lab=net125}
C {devices/lab_pin.sym} 9749 1640 0 0 {name=l693 lab=u_core_sr_3_}
C {devices/lab_pin.sym} 9829 1640 0 1 {name=l694 lab=net126}
C {devices/lab_pin.sym} 10229 1640 0 0 {name=l695 lab=_033_}
C {devices/lab_pin.sym} 10309 1640 0 1 {name=l696 lab=net127}
C {devices/lab_pin.sym} 10709 1640 0 0 {name=l697 lab=u_core_sr_5_}
C {devices/lab_pin.sym} 10789 1640 0 1 {name=l698 lab=net128}
C {devices/lab_pin.sym} 11189 1640 0 0 {name=l699 lab=_035_}
C {devices/lab_pin.sym} 11269 1640 0 1 {name=l700 lab=net129}
C {devices/lab_pin.sym} 149 1760 0 0 {name=l701 lab=u_core_rbit}
C {devices/lab_pin.sym} 229 1760 0 1 {name=l702 lab=net130}
C {devices/lab_pin.sym} 629 1760 0 0 {name=l703 lab=_029_}
C {devices/lab_pin.sym} 709 1760 0 1 {name=l704 lab=net131}
C {devices/lab_pin.sym} 1109 1760 0 0 {name=l705 lab=u_core_sda_cnt_2_}
C {devices/lab_pin.sym} 1189 1760 0 1 {name=l706 lab=net132}
C {devices/lab_pin.sym} 1589 1760 0 0 {name=l707 lab=rx_data_2_}
C {devices/lab_pin.sym} 1669 1760 0 1 {name=l708 lab=net133}
C {devices/lab_pin.sym} 2069 1760 0 0 {name=l709 lab=_031_}
C {devices/lab_pin.sym} 2149 1760 0 1 {name=l710 lab=net134}
C {devices/lab_pin.sym} 2549 1760 0 0 {name=l711 lab=u_core_sr_6_}
C {devices/lab_pin.sym} 2629 1760 0 1 {name=l712 lab=net135}
C {devices/lab_pin.sym} 3029 1760 0 0 {name=l713 lab=_036_}
C {devices/lab_pin.sym} 3109 1760 0 1 {name=l714 lab=net136}
C {devices/lab_pin.sym} 3509 1760 0 0 {name=l715 lab=u_core_sr_1_}
C {devices/lab_pin.sym} 3589 1760 0 1 {name=l716 lab=net137}
C {devices/lab_pin.sym} 3989 1760 0 0 {name=l717 lab=txdata_6_}
C {devices/lab_pin.sym} 4069 1760 0 1 {name=l718 lab=net138}
C {devices/lab_pin.sym} 4469 1760 0 0 {name=l719 lab=u_core_sr_0_}
C {devices/lab_pin.sym} 4549 1760 0 1 {name=l720 lab=net139}
C {devices/lab_pin.sym} 4949 1760 0 0 {name=l721 lab=rx_data_1_}
C {devices/lab_pin.sym} 5029 1760 0 1 {name=l722 lab=net140}
C {devices/lab_pin.sym} 5429 1760 0 0 {name=l723 lab=rx_data_3_}
C {devices/lab_pin.sym} 5509 1760 0 1 {name=l724 lab=net141}
C {devices/lab_pin.sym} 5909 1760 0 0 {name=l725 lab=_032_}
C {devices/lab_pin.sym} 5989 1760 0 1 {name=l726 lab=net142}
C {devices/lab_pin.sym} 6389 1760 0 0 {name=l727 lab=arb_lost}
C {devices/lab_pin.sym} 6469 1760 0 1 {name=l728 lab=net143}
C {devices/lab_pin.sym} 6869 1760 0 0 {name=l729 lab=txdata_3_}
C {devices/lab_pin.sym} 6949 1760 0 1 {name=l730 lab=net144}
C {devices/lab_pin.sym} 7349 1760 0 0 {name=l731 lab=u_core_sr_2_}
C {devices/lab_pin.sym} 7429 1760 0 1 {name=l732 lab=net145}
C {devices/lab_pin.sym} 7829 1760 0 0 {name=l733 lab=txdata_5_}
C {devices/lab_pin.sym} 7909 1760 0 1 {name=l734 lab=net146}
C {devices/lab_pin.sym} 8309 1760 0 0 {name=l735 lab=done}
C {devices/lab_pin.sym} 8389 1760 0 1 {name=l736 lab=net147}
C {devices/lab_pin.sym} 8789 1760 0 0 {name=l737 lab=_081_}
C {devices/lab_pin.sym} 8869 1760 0 1 {name=l738 lab=net148}
C {devices/lab_pin.sym} 9269 1760 0 0 {name=l739 lab=rx_nack}
C {devices/lab_pin.sym} 9349 1760 0 1 {name=l740 lab=net149}
C {devices/lab_pin.sym} 9749 1760 0 0 {name=l741 lab=u_core_f_nack}
C {devices/lab_pin.sym} 9829 1760 0 1 {name=l742 lab=net150}
C {devices/lab_pin.sym} 10229 1760 0 0 {name=l743 lab=u_core_scl_cnt_1_}
C {devices/lab_pin.sym} 10309 1760 0 1 {name=l744 lab=net151}
C {devices/lab_pin.sym} 10709 1760 0 0 {name=l745 lab=txdata_4_}
C {devices/lab_pin.sym} 10789 1760 0 1 {name=l746 lab=net152}
C {devices/lab_pin.sym} 11189 1760 0 0 {name=l747 lab=u_core_bitn_3_}
C {devices/lab_pin.sym} 11269 1760 0 1 {name=l748 lab=net153}
C {devices/lab_pin.sym} 149 1880 0 0 {name=l749 lab=txdata_0_}
C {devices/lab_pin.sym} 229 1880 0 1 {name=l750 lab=net154}
C {devices/lab_pin.sym} 629 1880 0 0 {name=l751 lab=txdata_2_}
C {devices/lab_pin.sym} 709 1880 0 1 {name=l752 lab=net155}
C {devices/lab_pin.sym} 1109 1880 0 0 {name=l753 lab=txdata_1_}
C {devices/lab_pin.sym} 1189 1880 0 1 {name=l754 lab=net156}
C {devices/lab_pin.sym} 1589 1880 0 0 {name=l755 lab=txdata_7_}
C {devices/lab_pin.sym} 1669 1880 0 1 {name=l756 lab=net157}
C {devices/lab_pin.sym} 2069 1880 0 0 {name=l757 lab=u_core_sda_cnt_1_}
C {devices/lab_pin.sym} 2149 1880 0 1 {name=l758 lab=net158}
C {devices/lab_pin.sym} 2549 1880 0 0 {name=l759 lab=_026_}
C {devices/lab_pin.sym} 2629 1880 0 1 {name=l760 lab=net159}
C {devices/lab_pin.sym} 3029 1880 0 0 {name=l761 lab=irq_en}
C {devices/lab_pin.sym} 3109 1880 0 1 {name=l762 lab=net160}
C {devices/lab_pin.sym} 3509 1880 0 0 {name=l763 lab=busy}
C {devices/lab_pin.sym} 3589 1880 0 1 {name=l764 lab=net161}
C {devices/lab_pin.sym} 3989 1880 0 0 {name=l765 lab=u_core_cnt_15_}
C {devices/lab_pin.sym} 4069 1880 0 1 {name=l766 lab=net162}
C {devices/lab_pin.sym} 4469 1880 0 0 {name=l767 lab=_010_}
C {devices/lab_pin.sym} 4549 1880 0 1 {name=l768 lab=net163}
C {devices/lab_pin.sym} 4949 1880 0 0 {name=l769 lab=prescale_12_}
C {devices/lab_pin.sym} 5029 1880 0 1 {name=l770 lab=net164}
C {devices/lab_pin.sym} 5429 1880 0 0 {name=l771 lab=prescale_11_}
C {devices/lab_pin.sym} 5509 1880 0 1 {name=l772 lab=net165}
C {devices/lab_pin.sym} 5909 1880 0 0 {name=l773 lab=u_core_sr_7_}
C {devices/lab_pin.sym} 5989 1880 0 1 {name=l774 lab=net166}
C {devices/lab_pin.sym} 6389 1880 0 0 {name=l775 lab=u_core_f_read}
C {devices/lab_pin.sym} 6469 1880 0 1 {name=l776 lab=net167}
C {devices/lab_pin.sym} 6869 1880 0 0 {name=l777 lab=prescale_9_}
C {devices/lab_pin.sym} 6949 1880 0 1 {name=l778 lab=net168}
C {devices/lab_pin.sym} 7349 1880 0 0 {name=l779 lab=prescale_10_}
C {devices/lab_pin.sym} 7429 1880 0 1 {name=l780 lab=net169}
C {devices/lab_pin.sym} 7829 1880 0 0 {name=l781 lab=prescale_13_}
C {devices/lab_pin.sym} 7909 1880 0 1 {name=l782 lab=net170}
C {devices/lab_pin.sym} 8309 1880 0 0 {name=l783 lab=u_core_f_stop}
C {devices/lab_pin.sym} 8389 1880 0 1 {name=l784 lab=net171}
C {devices/lab_pin.sym} 8789 1880 0 0 {name=l785 lab=prescale_14_}
C {devices/lab_pin.sym} 8869 1880 0 1 {name=l786 lab=net172}
C {devices/lab_pin.sym} 9269 1880 0 0 {name=l787 lab=en}
C {devices/lab_pin.sym} 9349 1880 0 1 {name=l788 lab=net173}
C {devices/lab_pin.sym} 9749 1880 0 0 {name=l789 lab=u_core_cnt_11_}
C {devices/lab_pin.sym} 9829 1880 0 1 {name=l790 lab=net174}
C {devices/lab_pin.sym} 10229 1880 0 0 {name=l791 lab=prescale_15_}
C {devices/lab_pin.sym} 10309 1880 0 1 {name=l792 lab=net175}
C {devices/lab_pin.sym} 10709 1880 0 0 {name=l793 lab=prescale_7_}
C {devices/lab_pin.sym} 10789 1880 0 1 {name=l794 lab=net176}
C {devices/lab_pin.sym} 11189 1880 0 0 {name=l795 lab=prescale_0_}
C {devices/lab_pin.sym} 11269 1880 0 1 {name=l796 lab=net177}
C {devices/lab_pin.sym} 149 2000 0 0 {name=l797 lab=prescale_1_}
C {devices/lab_pin.sym} 229 2000 0 1 {name=l798 lab=net178}
C {devices/lab_pin.sym} 629 2000 0 0 {name=l799 lab=prescale_8_}
C {devices/lab_pin.sym} 709 2000 0 1 {name=l800 lab=net179}
C {devices/lab_pin.sym} 1109 2000 0 0 {name=l801 lab=net51}
C {devices/lab_pin.sym} 1189 2000 0 1 {name=l802 lab=net180}
C {devices/lab_pin.sym} 1589 2000 0 0 {name=l803 lab=u_core_state_3_}
C {devices/lab_pin.sym} 1669 2000 0 1 {name=l804 lab=net181}
C {devices/lab_pin.sym} 2069 2000 0 0 {name=l805 lab=u_core_bitn_2_}
C {devices/lab_pin.sym} 2149 2000 0 1 {name=l806 lab=net182}
C {devices/lab_pin.sym} 2549 2000 0 0 {name=l807 lab=u_core_f_write}
C {devices/lab_pin.sym} 2629 2000 0 1 {name=l808 lab=net183}
C {devices/lab_pin.sym} 3029 2000 0 0 {name=l809 lab=u_core_state_2_}
C {devices/lab_pin.sym} 3109 2000 0 1 {name=l810 lab=net184}
C {devices/lab_pin.sym} 3509 2000 0 0 {name=l811 lab=u_core_phase_1_}
C {devices/lab_pin.sym} 3589 2000 0 1 {name=l812 lab=net185}
C {devices/lab_pin.sym} 3989 2000 0 0 {name=l813 lab=busy}
C {devices/lab_pin.sym} 4069 2000 0 1 {name=l814 lab=net186}
C {devices/lab_pin.sym} 4469 2000 0 0 {name=l815 lab=u_core_sr_0_}
C {devices/lab_pin.sym} 4549 2000 0 1 {name=l816 lab=net187}
C {devices/lab_pin.sym} 149 2270 0 0 {name=l817 lab=_101_}
C {devices/lab_pin.sym} 149 2310 0 0 {name=l818 lab=prescale_5_}
C {devices/lab_pin.sym} 149 2350 0 0 {name=l819 lab=u_core_cnt_4_}
C {devices/lab_pin.sym} 149 2390 0 0 {name=l820 lab=_102_}
C {devices/lab_pin.sym} 309 2330 0 1 {name=l821 lab=_141_}
C {devices/lab_pin.sym} 629 2270 0 0 {name=l822 lab=_185_}
C {devices/lab_pin.sym} 629 2310 0 0 {name=l823 lab=_193_}
C {devices/lab_pin.sym} 629 2350 0 0 {name=l824 lab=_192_}
C {devices/lab_pin.sym} 629 2390 0 0 {name=l825 lab=_090_}
C {devices/lab_pin.sym} 789 2330 0 1 {name=l826 lab=_020_}
C {devices/lab_pin.sym} 1109 2270 0 0 {name=l827 lab=_136_}
C {devices/lab_pin.sym} 1109 2310 0 0 {name=l828 lab=_139_}
C {devices/lab_pin.sym} 1109 2350 0 0 {name=l829 lab=_137_}
C {devices/lab_pin.sym} 1269 2310 0 1 {name=l830 lab=_146_}
C {devices/lab_pin.sym} 1589 2270 0 0 {name=l831 lab=_090_}
C {devices/lab_pin.sym} 1589 2310 0 0 {name=l832 lab=_258_}
C {devices/lab_pin.sym} 1589 2350 0 0 {name=l833 lab=_262_}
C {devices/lab_pin.sym} 1749 2310 0 1 {name=l834 lab=_263_}
C {devices/lab_pin.sym} 2069 2270 0 0 {name=l835 lab=u_core_bitn_0_}
C {devices/lab_pin.sym} 2069 2310 0 0 {name=l836 lab=_275_}
C {devices/lab_pin.sym} 2069 2350 0 0 {name=l837 lab=_276_}
C {devices/lab_pin.sym} 2229 2310 0 1 {name=l838 lab=_043_}
C {devices/lab_pin.sym} 2549 2270 0 0 {name=l839 lab=net167}
C {devices/lab_pin.sym} 2549 2310 0 0 {name=l840 lab=_185_}
C {devices/lab_pin.sym} 2549 2350 0 0 {name=l841 lab=_293_}
C {devices/lab_pin.sym} 2709 2310 0 1 {name=l842 lab=_058_}
C {devices/lab_pin.sym} 3029 2270 0 0 {name=l843 lab=_094_}
C {devices/lab_pin.sym} 3029 2310 0 0 {name=l844 lab=_237_}
C {devices/lab_pin.sym} 3029 2350 0 0 {name=l845 lab=net54}
C {devices/lab_pin.sym} 3189 2310 0 1 {name=l846 lab=_010_}
C {devices/lab_pin.sym} 3509 2270 0 0 {name=l847 lab=_096_}
C {devices/lab_pin.sym} 3509 2310 0 0 {name=l848 lab=prescale_12_}
C {devices/lab_pin.sym} 3509 2350 0 0 {name=l849 lab=_118_}
C {devices/lab_pin.sym} 3669 2310 0 1 {name=l850 lab=_123_}
C {devices/lab_pin.sym} 3989 2270 0 0 {name=l851 lab=net50}
C {devices/lab_pin.sym} 3989 2310 0 0 {name=l852 lab=_199_}
C {devices/lab_pin.sym} 3989 2350 0 0 {name=l853 lab=_155_}
C {devices/lab_pin.sym} 4149 2310 0 1 {name=l854 lab=_200_}
C {devices/lab_pin.sym} 4469 2270 0 0 {name=l855 lab=u_core_cnt_1_}
C {devices/lab_pin.sym} 4469 2310 0 0 {name=l856 lab=u_core_cnt_0_}
C {devices/lab_pin.sym} 4469 2350 0 0 {name=l857 lab=u_core_cnt_2_}
C {devices/lab_pin.sym} 4629 2310 0 1 {name=l858 lab=_213_}
C {devices/lab_pin.sym} 4949 2270 0 0 {name=l859 lab=txdata_4_}
C {devices/lab_pin.sym} 4949 2310 0 0 {name=l860 lab=net67}
C {devices/lab_pin.sym} 4949 2350 0 0 {name=l861 lab=_254_}
C {devices/lab_pin.sym} 5109 2310 0 1 {name=l862 lab=net44}
C {devices/lab_pin.sym} 5429 2270 0 0 {name=l863 lab=txdata_6_}
C {devices/lab_pin.sym} 5429 2310 0 0 {name=l864 lab=net70}
C {devices/lab_pin.sym} 5429 2350 0 0 {name=l865 lab=_256_}
C {devices/lab_pin.sym} 5589 2310 0 1 {name=l866 lab=net46}
C {devices/lab_pin.sym} 5909 2270 0 0 {name=l867 lab=txdata_7_}
C {devices/lab_pin.sym} 5909 2310 0 0 {name=l868 lab=net71}
C {devices/lab_pin.sym} 5909 2350 0 0 {name=l869 lab=_257_}
C {devices/lab_pin.sym} 6069 2310 0 1 {name=l870 lab=net47}
C {devices/lab_pin.sym} 6389 2270 0 0 {name=l871 lab=_135_}
C {devices/lab_pin.sym} 6389 2310 0 0 {name=l872 lab=_145_}
C {devices/lab_pin.sym} 6389 2350 0 0 {name=l873 lab=_147_}
C {devices/lab_pin.sym} 6549 2310 0 1 {name=l874 lab=_148_}
C {devices/lab_pin.sym} 6869 2270 0 0 {name=l875 lab=_100_}
C {devices/lab_pin.sym} 6869 2310 0 0 {name=l876 lab=prescale_8_}
C {devices/lab_pin.sym} 6869 2350 0 0 {name=l877 lab=_130_}
C {devices/lab_pin.sym} 7029 2310 0 1 {name=l878 lab=_149_}
C {devices/lab_pin.sym} 7349 2270 0 0 {name=l879 lab=u_core_phase_0_}
C {devices/lab_pin.sym} 7349 2310 0 0 {name=l880 lab=u_core_phase_1_}
C {devices/lab_pin.sym} 7349 2350 0 0 {name=l881 lab=u_core_phase_2_}
C {devices/lab_pin.sym} 7509 2310 0 1 {name=l882 lab=_157_}
C {devices/lab_pin.sym} 7829 2270 0 0 {name=l883 lab=_168_}
C {devices/lab_pin.sym} 7829 2310 0 0 {name=l884 lab=_191_}
C {devices/lab_pin.sym} 7829 2350 0 0 {name=l885 lab=_169_}
C {devices/lab_pin.sym} 7989 2310 0 1 {name=l886 lab=_192_}
C {devices/lab_pin.sym} 8309 2270 0 0 {name=l887 lab=_183_}
C {devices/lab_pin.sym} 8309 2310 0 0 {name=l888 lab=_193_}
C {devices/lab_pin.sym} 8309 2350 0 0 {name=l889 lab=_090_}
C {devices/lab_pin.sym} 8469 2310 0 1 {name=l890 lab=_194_}
C {devices/lab_pin.sym} 8789 2270 0 0 {name=l891 lab=net121}
C {devices/lab_pin.sym} 8789 2310 0 0 {name=l892 lab=net151}
C {devices/lab_pin.sym} 8789 2350 0 0 {name=l893 lab=_195_}
C {devices/lab_pin.sym} 8949 2310 0 1 {name=l894 lab=_196_}
C {devices/lab_pin.sym} 9269 2270 0 0 {name=l895 lab=net158}
C {devices/lab_pin.sym} 9269 2310 0 0 {name=l896 lab=u_core_sda_cnt_0_}
C {devices/lab_pin.sym} 9269 2350 0 0 {name=l897 lab=_197_}
C {devices/lab_pin.sym} 9429 2310 0 1 {name=l898 lab=_198_}
C {devices/lab_pin.sym} 9749 2270 0 0 {name=l899 lab=_206_}
C {devices/lab_pin.sym} 9749 2310 0 0 {name=l900 lab=_207_}
C {devices/lab_pin.sym} 9749 2350 0 0 {name=l901 lab=_203_}
C {devices/lab_pin.sym} 9909 2310 0 1 {name=l902 lab=_028_}
C {devices/lab_pin.sym} 10229 2270 0 0 {name=l903 lab=_097_}
C {devices/lab_pin.sym} 10229 2310 0 0 {name=l904 lab=_228_}
C {devices/lab_pin.sym} 10229 2350 0 0 {name=l905 lab=_231_}
C {devices/lab_pin.sym} 10389 2310 0 1 {name=l906 lab=_006_}
C {devices/lab_pin.sym} 10709 2270 0 0 {name=l907 lab=u_core_bitn_0_}
C {devices/lab_pin.sym} 10709 2310 0 0 {name=l908 lab=u_core_bitn_1_}
C {devices/lab_pin.sym} 10709 2350 0 0 {name=l909 lab=_277_}
C {devices/lab_pin.sym} 10869 2310 0 1 {name=l910 lab=_278_}
C {devices/lab_pin.sym} 11189 2270 0 0 {name=l911 lab=u_core_bitn_0_}
C {devices/lab_pin.sym} 11189 2310 0 0 {name=l912 lab=u_core_bitn_1_}
C {devices/lab_pin.sym} 11189 2350 0 0 {name=l913 lab=u_core_bitn_2_}
C {devices/lab_pin.sym} 11349 2310 0 1 {name=l914 lab=_280_}
C {devices/lab_pin.sym} 149 2530 0 0 {name=l915 lab=_108_}
C {devices/lab_pin.sym} 149 2570 0 0 {name=l916 lab=_298_}
C {devices/lab_pin.sym} 149 2610 0 0 {name=l917 lab=_183_}
C {devices/lab_pin.sym} 309 2570 0 1 {name=l918 lab=_080_}
C {devices/lab_pin.sym} 629 2530 0 0 {name=l919 lab=_151_}
C {devices/lab_pin.sym} 629 2570 0 0 {name=l920 lab=_152_}
C {devices/lab_pin.sym} 629 2610 0 0 {name=l921 lab=net58}
C {devices/lab_pin.sym} 789 2570 0 1 {name=l922 lab=_153_}
C {devices/lab_pin.sym} 1109 2530 0 0 {name=l923 lab=_178_}
C {devices/lab_pin.sym} 1109 2570 0 0 {name=l924 lab=_274_}
C {devices/lab_pin.sym} 1109 2610 0 0 {name=l925 lab=_268_}
C {devices/lab_pin.sym} 1269 2570 0 1 {name=l926 lab=_284_}
C {devices/lab_pin.sym} 1589 2530 0 0 {name=l927 lab=net184}
C {devices/lab_pin.sym} 1589 2570 0 0 {name=l928 lab=_169_}
C {devices/lab_pin.sym} 1589 2610 0 0 {name=l929 lab=_184_}
C {devices/lab_pin.sym} 1589 2650 0 0 {name=l930 lab=net101}
C {devices/lab_pin.sym} 1749 2590 0 1 {name=l931 lab=_002_}
C {devices/lab_pin.sym} 2069 2530 0 0 {name=l932 lab=net50}
C {devices/lab_pin.sym} 2069 2570 0 0 {name=l933 lab=_111_}
C {devices/lab_pin.sym} 2069 2610 0 0 {name=l934 lab=_200_}
C {devices/lab_pin.sym} 2069 2650 0 0 {name=l935 lab=u_core_state_2_}
C {devices/lab_pin.sym} 2229 2590 0 1 {name=l936 lab=_202_}
C {devices/lab_pin.sym} 2549 2530 0 0 {name=l937 lab=prescale_0_}
C {devices/lab_pin.sym} 2549 2570 0 0 {name=l938 lab=net64}
C {devices/lab_pin.sym} 2549 2610 0 0 {name=l939 lab=net61}
C {devices/lab_pin.sym} 2549 2650 0 0 {name=l940 lab=rx_data_0_}
C {devices/lab_pin.sym} 2709 2590 0 1 {name=l941 lab=_242_}
C {devices/lab_pin.sym} 3029 2530 0 0 {name=l942 lab=busy}
C {devices/lab_pin.sym} 3029 2570 0 0 {name=l943 lab=_244_}
C {devices/lab_pin.sym} 3029 2610 0 0 {name=l944 lab=_245_}
C {devices/lab_pin.sym} 3029 2650 0 0 {name=l945 lab=en}
C {devices/lab_pin.sym} 3189 2590 0 1 {name=l946 lab=_247_}
C {devices/lab_pin.sym} 3509 2530 0 0 {name=l947 lab=prescale_1_}
C {devices/lab_pin.sym} 3509 2570 0 0 {name=l948 lab=net64}
C {devices/lab_pin.sym} 3509 2610 0 0 {name=l949 lab=net61}
C {devices/lab_pin.sym} 3509 2650 0 0 {name=l950 lab=rx_data_1_}
C {devices/lab_pin.sym} 3669 2590 0 1 {name=l951 lab=_248_}
C {devices/lab_pin.sym} 3989 2530 0 0 {name=l952 lab=rx_nack}
C {devices/lab_pin.sym} 3989 2570 0 0 {name=l953 lab=net60}
C {devices/lab_pin.sym} 3989 2610 0 0 {name=l954 lab=net69}
C {devices/lab_pin.sym} 3989 2650 0 0 {name=l955 lab=txdata_1_}
C {devices/lab_pin.sym} 4149 2590 0 1 {name=l956 lab=_249_}
C {devices/lab_pin.sym} 4469 2530 0 0 {name=l957 lab=prescale_2_}
C {devices/lab_pin.sym} 4469 2570 0 0 {name=l958 lab=net64}
C {devices/lab_pin.sym} 4469 2610 0 0 {name=l959 lab=net61}
C {devices/lab_pin.sym} 4469 2650 0 0 {name=l960 lab=rx_data_2_}
C {devices/lab_pin.sym} 4629 2590 0 1 {name=l961 lab=_250_}
C {devices/lab_pin.sym} 4949 2530 0 0 {name=l962 lab=al_flag}
C {devices/lab_pin.sym} 4949 2570 0 0 {name=l963 lab=net60}
C {devices/lab_pin.sym} 4949 2610 0 0 {name=l964 lab=net66}
C {devices/lab_pin.sym} 4949 2650 0 0 {name=l965 lab=txdata_2_}
C {devices/lab_pin.sym} 5109 2590 0 1 {name=l966 lab=_251_}
C {devices/lab_pin.sym} 5429 2530 0 0 {name=l967 lab=rx_data_3_}
C {devices/lab_pin.sym} 5429 2570 0 0 {name=l968 lab=net61}
C {devices/lab_pin.sym} 5429 2610 0 0 {name=l969 lab=net60}
C {devices/lab_pin.sym} 5429 2650 0 0 {name=l970 lab=done_flag}
C {devices/lab_pin.sym} 5589 2590 0 1 {name=l971 lab=_252_}
C {devices/lab_pin.sym} 5909 2530 0 0 {name=l972 lab=prescale_3_}
C {devices/lab_pin.sym} 5909 2570 0 0 {name=l973 lab=net64}
C {devices/lab_pin.sym} 5909 2610 0 0 {name=l974 lab=net66}
C {devices/lab_pin.sym} 5909 2650 0 0 {name=l975 lab=txdata_3_}
C {devices/lab_pin.sym} 6069 2590 0 1 {name=l976 lab=_253_}
C {devices/lab_pin.sym} 6389 2530 0 0 {name=l977 lab=prescale_4_}
C {devices/lab_pin.sym} 6389 2570 0 0 {name=l978 lab=net64}
C {devices/lab_pin.sym} 6389 2610 0 0 {name=l979 lab=net61}
C {devices/lab_pin.sym} 6389 2650 0 0 {name=l980 lab=rx_data_4_}
C {devices/lab_pin.sym} 6549 2590 0 1 {name=l981 lab=_254_}
C {devices/lab_pin.sym} 6869 2530 0 0 {name=l982 lab=prescale_6_}
C {devices/lab_pin.sym} 6869 2570 0 0 {name=l983 lab=net62}
C {devices/lab_pin.sym} 6869 2610 0 0 {name=l984 lab=_241_}
C {devices/lab_pin.sym} 6869 2650 0 0 {name=l985 lab=rx_data_6_}
C {devices/lab_pin.sym} 7029 2590 0 1 {name=l986 lab=_256_}
C {devices/lab_pin.sym} 7349 2530 0 0 {name=l987 lab=prescale_7_}
C {devices/lab_pin.sym} 7349 2570 0 0 {name=l988 lab=net62}
C {devices/lab_pin.sym} 7349 2610 0 0 {name=l989 lab=_241_}
C {devices/lab_pin.sym} 7349 2650 0 0 {name=l990 lab=rx_data_7_}
C {devices/lab_pin.sym} 7509 2590 0 1 {name=l991 lab=_257_}
C {devices/lab_pin.sym} 7829 2530 0 0 {name=l992 lab=u_core_phase_0_}
C {devices/lab_pin.sym} 7829 2570 0 0 {name=l993 lab=_208_}
C {devices/lab_pin.sym} 7829 2610 0 0 {name=l994 lab=_270_}
C {devices/lab_pin.sym} 7829 2650 0 0 {name=l995 lab=_271_}
C {devices/lab_pin.sym} 7989 2590 0 1 {name=l996 lab=_040_}
C {devices/lab_pin.sym} 8309 2530 0 0 {name=l997 lab=u_core_phase_2_}
C {devices/lab_pin.sym} 8309 2570 0 0 {name=l998 lab=_208_}
C {devices/lab_pin.sym} 8309 2610 0 0 {name=l999 lab=_270_}
C {devices/lab_pin.sym} 8309 2650 0 0 {name=l1000 lab=_273_}
C {devices/lab_pin.sym} 8469 2590 0 1 {name=l1001 lab=_042_}
C {devices/lab_pin.sym} 8789 2530 0 0 {name=l1002 lab=net147}
C {devices/lab_pin.sym} 8789 2570 0 0 {name=l1003 lab=net143}
C {devices/lab_pin.sym} 8789 2610 0 0 {name=l1004 lab=al_flag}
C {devices/lab_pin.sym} 8789 2650 0 0 {name=l1005 lab=_299_}
C {devices/lab_pin.sym} 8949 2590 0 1 {name=l1006 lab=_081_}
C {devices/lab_pin.sym} 9269 2530 0 0 {name=l1007 lab=_140_}
C {devices/lab_pin.sym} 9269 2570 0 0 {name=l1008 lab=_141_}
C {devices/lab_pin.sym} 9269 2610 0 0 {name=l1009 lab=_142_}
C {devices/lab_pin.sym} 9269 2650 0 0 {name=l1010 lab=_146_}
C {devices/lab_pin.sym} 9429 2590 0 1 {name=l1011 lab=_147_}
C {devices/lab_pin.sym} 9749 2530 0 0 {name=l1012 lab=u_core_state_0_}
C {devices/lab_pin.sym} 9749 2570 0 0 {name=l1013 lab=_182_}
C {devices/lab_pin.sym} 9749 2610 0 0 {name=l1014 lab=_193_}
C {devices/lab_pin.sym} 9749 2650 0 0 {name=l1015 lab=net186}
C {devices/lab_pin.sym} 9909 2590 0 1 {name=l1016 lab=_264_}
C {devices/lab_pin.sym} 10229 2530 0 0 {name=l1017 lab=u_core_f_stop}
C {devices/lab_pin.sym} 10229 2570 0 0 {name=l1018 lab=_110_}
C {devices/lab_pin.sym} 10229 2610 0 0 {name=l1019 lab=_167_}
C {devices/lab_pin.sym} 10229 2650 0 0 {name=l1020 lab=_187_}
C {devices/lab_pin.sym} 10389 2590 0 1 {name=l1021 lab=_265_}
C {devices/lab_pin.sym} 10709 2530 0 0 {name=l1022 lab=u_core_bitn_0_}
C {devices/lab_pin.sym} 10709 2570 0 0 {name=l1023 lab=u_core_bitn_1_}
C {devices/lab_pin.sym} 10709 2610 0 0 {name=l1024 lab=u_core_bitn_2_}
C {devices/lab_pin.sym} 10709 2650 0 0 {name=l1025 lab=net73}
C {devices/lab_pin.sym} 10869 2590 0 1 {name=l1026 lab=_279_}
C {devices/lab_pin.sym} 11189 2530 0 0 {name=l1027 lab=net99}
C {devices/lab_pin.sym} 11189 2570 0 0 {name=l1028 lab=_175_}
C {devices/lab_pin.sym} 11189 2610 0 0 {name=l1029 lab=net60}
C {devices/lab_pin.sym} 11189 2650 0 0 {name=l1030 lab=_109_}
C {devices/lab_pin.sym} 11349 2590 0 1 {name=l1031 lab=_298_}
C {devices/lab_pin.sym} 149 2790 0 0 {name=l1032 lab=u_core_bitn_0_}
C {devices/lab_pin.sym} 149 2830 0 0 {name=l1033 lab=u_core_bitn_1_}
C {devices/lab_pin.sym} 149 2870 0 0 {name=l1034 lab=u_core_bitn_2_}
C {devices/lab_pin.sym} 149 2910 0 0 {name=l1035 lab=_093_}
C {devices/lab_pin.sym} 309 2850 0 1 {name=l1036 lab=_282_}
C {devices/lab_pin.sym} 629 2790 0 0 {name=l1037 lab=net55}
C {devices/lab_pin.sym} 629 2830 0 0 {name=l1038 lab=_160_}
C {devices/lab_pin.sym} 629 2870 0 0 {name=l1039 lab=_189_}
C {devices/lab_pin.sym} 629 2910 0 0 {name=l1040 lab=_169_}
C {devices/lab_pin.sym} 629 2950 0 0 {name=l1041 lab=u_core_state_1_}
C {devices/lab_pin.sym} 789 2870 0 1 {name=l1042 lab=_190_}
C {devices/lab_pin.sym} 1109 2790 0 0 {name=l1043 lab=u_core_state_1_}
C {devices/lab_pin.sym} 1109 2830 0 0 {name=l1044 lab=_112_}
C {devices/lab_pin.sym} 1109 2870 0 0 {name=l1045 lab=_162_}
C {devices/lab_pin.sym} 1109 2910 0 0 {name=l1046 lab=_199_}
C {devices/lab_pin.sym} 1109 2950 0 0 {name=l1047 lab=u_core_state_3_}
C {devices/lab_pin.sym} 1269 2870 0 1 {name=l1048 lab=_201_}
C {devices/lab_pin.sym} 1589 2790 0 0 {name=l1049 lab=_154_}
C {devices/lab_pin.sym} 1589 2830 0 0 {name=l1050 lab=_156_}
C {devices/lab_pin.sym} 1589 2870 0 0 {name=l1051 lab=_270_}
C {devices/lab_pin.sym} 1589 2910 0 0 {name=l1052 lab=_208_}
C {devices/lab_pin.sym} 1589 2950 0 0 {name=l1053 lab=net185}
C {devices/lab_pin.sym} 1749 2870 0 1 {name=l1054 lab=_041_}
C {devices/lab_pin.sym} 2069 2790 0 0 {name=l1055 lab=u_core_cnt_1_}
C {devices/lab_pin.sym} 2069 2830 0 0 {name=l1056 lab=_104_}
C {devices/lab_pin.sym} 2069 2870 0 0 {name=l1057 lab=_105_}
C {devices/lab_pin.sym} 2069 2910 0 0 {name=l1058 lab=u_core_cnt_0_}
C {devices/lab_pin.sym} 2229 2850 0 1 {name=l1059 lab=_133_}
C {devices/lab_pin.sym} 2549 2790 0 0 {name=l1060 lab=_151_}
C {devices/lab_pin.sym} 2549 2830 0 0 {name=l1061 lab=_152_}
C {devices/lab_pin.sym} 2549 2870 0 0 {name=l1062 lab=_167_}
C {devices/lab_pin.sym} 2549 2910 0 0 {name=l1063 lab=_113_}
C {devices/lab_pin.sym} 2709 2850 0 1 {name=l1064 lab=_168_}
C {devices/lab_pin.sym} 3029 2790 0 0 {name=l1065 lab=net181}
C {devices/lab_pin.sym} 3029 2830 0 0 {name=l1066 lab=_169_}
C {devices/lab_pin.sym} 3029 2870 0 0 {name=l1067 lab=_171_}
C {devices/lab_pin.sym} 3029 2910 0 0 {name=l1068 lab=_186_}
C {devices/lab_pin.sym} 3189 2850 0 1 {name=l1069 lab=_003_}
C {devices/lab_pin.sym} 3509 2790 0 0 {name=l1070 lab=_184_}
C {devices/lab_pin.sym} 3509 2830 0 0 {name=l1071 lab=_188_}
C {devices/lab_pin.sym} 3509 2870 0 0 {name=l1072 lab=_190_}
C {devices/lab_pin.sym} 3509 2910 0 0 {name=l1073 lab=_187_}
C {devices/lab_pin.sym} 3669 2850 0 1 {name=l1074 lab=_001_}
C {devices/lab_pin.sym} 3989 2790 0 0 {name=l1075 lab=txdata_0_}
C {devices/lab_pin.sym} 3989 2830 0 0 {name=l1076 lab=net69}
C {devices/lab_pin.sym} 3989 2870 0 0 {name=l1077 lab=_247_}
C {devices/lab_pin.sym} 3989 2910 0 0 {name=l1078 lab=_242_}
C {devices/lab_pin.sym} 4149 2850 0 1 {name=l1079 lab=net34}
C {devices/lab_pin.sym} 4469 2790 0 0 {name=l1080 lab=irq_en}
C {devices/lab_pin.sym} 4469 2830 0 0 {name=l1081 lab=_245_}
C {devices/lab_pin.sym} 4469 2870 0 0 {name=l1082 lab=_248_}
C {devices/lab_pin.sym} 4469 2910 0 0 {name=l1083 lab=_249_}
C {devices/lab_pin.sym} 4629 2850 0 1 {name=l1084 lab=net41}
C {devices/lab_pin.sym} 4949 2790 0 0 {name=l1085 lab=_151_}
C {devices/lab_pin.sym} 4949 2830 0 0 {name=l1086 lab=_152_}
C {devices/lab_pin.sym} 4949 2870 0 0 {name=l1087 lab=_092_}
C {devices/lab_pin.sym} 4949 2910 0 0 {name=l1088 lab=net59}
C {devices/lab_pin.sym} 5109 2850 0 1 {name=l1089 lab=_258_}
C {devices/lab_pin.sym} 5429 2790 0 0 {name=l1090 lab=net180}
C {devices/lab_pin.sym} 5429 2830 0 0 {name=l1091 lab=_111_}
C {devices/lab_pin.sym} 5429 2870 0 0 {name=l1092 lab=_204_}
C {devices/lab_pin.sym} 5429 2910 0 0 {name=l1093 lab=_205_}
C {devices/lab_pin.sym} 5589 2850 0 1 {name=l1094 lab=_207_}
C {devices/lab_pin.sym} 5909 2790 0 0 {name=l1095 lab=u_core_cnt_2_}
C {devices/lab_pin.sym} 5909 2830 0 0 {name=l1096 lab=_103_}
C {devices/lab_pin.sym} 5909 2870 0 0 {name=l1097 lab=_133_}
C {devices/lab_pin.sym} 5909 2910 0 0 {name=l1098 lab=_134_}
C {devices/lab_pin.sym} 5909 2950 0 0 {name=l1099 lab=_132_}
C {devices/lab_pin.sym} 6069 2870 0 1 {name=l1100 lab=_135_}
C {devices/lab_pin.sym} 6389 2790 0 0 {name=l1101 lab=_151_}
C {devices/lab_pin.sym} 6389 2830 0 0 {name=l1102 lab=_152_}
C {devices/lab_pin.sym} 6389 2870 0 0 {name=l1103 lab=_159_}
C {devices/lab_pin.sym} 6389 2910 0 0 {name=l1104 lab=_167_}
C {devices/lab_pin.sym} 6389 2950 0 0 {name=l1105 lab=_113_}
C {devices/lab_pin.sym} 6549 2870 0 1 {name=l1106 lab=_169_}
C {devices/lab_pin.sym} 6869 2790 0 0 {name=l1107 lab=prescale_5_}
C {devices/lab_pin.sym} 6869 2830 0 0 {name=l1108 lab=net62}
C {devices/lab_pin.sym} 6869 2870 0 0 {name=l1109 lab=_241_}
C {devices/lab_pin.sym} 6869 2910 0 0 {name=l1110 lab=rx_data_5_}
C {devices/lab_pin.sym} 6869 2950 0 0 {name=l1111 lab=_255_}
C {devices/lab_pin.sym} 7029 2870 0 1 {name=l1112 lab=net45}
C {devices/lab_pin.sym} 7349 2790 0 0 {name=l1113 lab=net181}
C {devices/lab_pin.sym} 7349 2830 0 0 {name=l1114 lab=net55}
C {devices/lab_pin.sym} 7349 2870 0 0 {name=l1115 lab=_160_}
C {devices/lab_pin.sym} 7349 2910 0 0 {name=l1116 lab=_192_}
C {devices/lab_pin.sym} 7349 2950 0 0 {name=l1117 lab=_194_}
C {devices/lab_pin.sym} 7509 2870 0 1 {name=l1118 lab=_000_}
C {devices/lab_pin.sym} 7829 2790 0 0 {name=l1119 lab=_151_}
C {devices/lab_pin.sym} 7829 2830 0 0 {name=l1120 lab=_152_}
C {devices/lab_pin.sym} 7829 2870 0 0 {name=l1121 lab=_260_}
C {devices/lab_pin.sym} 7829 2910 0 0 {name=l1122 lab=net59}
C {devices/lab_pin.sym} 7829 2950 0 0 {name=l1123 lab=_092_}
C {devices/lab_pin.sym} 7989 2870 0 1 {name=l1124 lab=_274_}
C {devices/lab_pin.sym} 8309 2790 0 0 {name=l1125 lab=_095_}
C {devices/lab_pin.sym} 8309 2830 0 0 {name=l1126 lab=prescale_14_}
C {devices/lab_pin.sym} 8429 2810 0 1 {name=l1127 lab=_115_}
C {devices/lab_pin.sym} 8789 2790 0 0 {name=l1128 lab=_094_}
C {devices/lab_pin.sym} 8789 2830 0 0 {name=l1129 lab=prescale_15_}
C {devices/lab_pin.sym} 8909 2810 0 1 {name=l1130 lab=_116_}
C {devices/lab_pin.sym} 9269 2790 0 0 {name=l1131 lab=_097_}
C {devices/lab_pin.sym} 9269 2830 0 0 {name=l1132 lab=prescale_11_}
C {devices/lab_pin.sym} 9389 2810 0 1 {name=l1133 lab=_126_}
C {devices/lab_pin.sym} 9749 2790 0 0 {name=l1134 lab=_098_}
C {devices/lab_pin.sym} 9749 2830 0 0 {name=l1135 lab=prescale_10_}
C {devices/lab_pin.sym} 9869 2810 0 1 {name=l1136 lab=_127_}
C {devices/lab_pin.sym} 10229 2790 0 0 {name=l1137 lab=_099_}
C {devices/lab_pin.sym} 10229 2830 0 0 {name=l1138 lab=prescale_9_}
C {devices/lab_pin.sym} 10349 2810 0 1 {name=l1139 lab=_130_}
C {devices/lab_pin.sym} 10709 2790 0 0 {name=l1140 lab=net72}
C {devices/lab_pin.sym} 10709 2830 0 0 {name=l1141 lab=_183_}
C {devices/lab_pin.sym} 10829 2810 0 1 {name=l1142 lab=_184_}
C {devices/lab_pin.sym} 11189 2790 0 0 {name=l1143 lab=net125}
C {devices/lab_pin.sym} 11189 2830 0 0 {name=l1144 lab=_196_}
C {devices/lab_pin.sym} 11309 2810 0 1 {name=l1145 lab=_023_}
C {devices/lab_pin.sym} 149 3050 0 0 {name=l1146 lab=net132}
C {devices/lab_pin.sym} 149 3090 0 0 {name=l1147 lab=_198_}
C {devices/lab_pin.sym} 269 3070 0 1 {name=l1148 lab=_027_}
C {devices/lab_pin.sym} 629 3050 0 0 {name=l1149 lab=u_core_cnt_9_}
C {devices/lab_pin.sym} 629 3090 0 0 {name=l1150 lab=_224_}
C {devices/lab_pin.sym} 749 3070 0 1 {name=l1151 lab=_226_}
C {devices/lab_pin.sym} 1109 3050 0 0 {name=l1152 lab=u_core_cnt_12_}
C {devices/lab_pin.sym} 1109 3090 0 0 {name=l1153 lab=_230_}
C {devices/lab_pin.sym} 1229 3070 0 1 {name=l1154 lab=_232_}
C {devices/lab_pin.sym} 1589 3050 0 0 {name=l1155 lab=txdata_5_}
C {devices/lab_pin.sym} 1589 3090 0 0 {name=l1156 lab=net70}
C {devices/lab_pin.sym} 1709 3070 0 1 {name=l1157 lab=_255_}
C {devices/lab_pin.sym} 2069 3050 0 0 {name=l1158 lab=prescale_8_}
C {devices/lab_pin.sym} 2069 3090 0 0 {name=l1159 lab=net62}
C {devices/lab_pin.sym} 2189 3070 0 1 {name=l1160 lab=net48}
C {devices/lab_pin.sym} 2549 3050 0 0 {name=l1161 lab=prescale_9_}
C {devices/lab_pin.sym} 2549 3090 0 0 {name=l1162 lab=net62}
C {devices/lab_pin.sym} 2669 3070 0 1 {name=l1163 lab=net49}
C {devices/lab_pin.sym} 3029 3050 0 0 {name=l1164 lab=prescale_10_}
C {devices/lab_pin.sym} 3029 3090 0 0 {name=l1165 lab=net62}
C {devices/lab_pin.sym} 3149 3070 0 1 {name=l1166 lab=net35}
C {devices/lab_pin.sym} 3509 3050 0 0 {name=l1167 lab=prescale_11_}
C {devices/lab_pin.sym} 3509 3090 0 0 {name=l1168 lab=net62}
C {devices/lab_pin.sym} 3629 3070 0 1 {name=l1169 lab=net36}
C {devices/lab_pin.sym} 3989 3050 0 0 {name=l1170 lab=prescale_12_}
C {devices/lab_pin.sym} 3989 3090 0 0 {name=l1171 lab=net62}
C {devices/lab_pin.sym} 4109 3070 0 1 {name=l1172 lab=net37}
C {devices/lab_pin.sym} 4469 3050 0 0 {name=l1173 lab=prescale_13_}
C {devices/lab_pin.sym} 4469 3090 0 0 {name=l1174 lab=net62}
C {devices/lab_pin.sym} 4589 3070 0 1 {name=l1175 lab=net38}
C {devices/lab_pin.sym} 4949 3050 0 0 {name=l1176 lab=prescale_14_}
C {devices/lab_pin.sym} 4949 3090 0 0 {name=l1177 lab=net62}
C {devices/lab_pin.sym} 5069 3070 0 1 {name=l1178 lab=net39}
C {devices/lab_pin.sym} 5429 3050 0 0 {name=l1179 lab=prescale_15_}
C {devices/lab_pin.sym} 5429 3090 0 0 {name=l1180 lab=net63}
C {devices/lab_pin.sym} 5549 3070 0 1 {name=l1181 lab=net40}
C {devices/lab_pin.sym} 5909 3050 0 0 {name=l1182 lab=_178_}
C {devices/lab_pin.sym} 5909 3090 0 0 {name=l1183 lab=_274_}
C {devices/lab_pin.sym} 6029 3070 0 1 {name=l1184 lab=_275_}
C {devices/lab_pin.sym} 6389 3050 0 0 {name=l1185 lab=prescale_13_}
C {devices/lab_pin.sym} 6389 3090 0 0 {name=l1186 lab=u_core_cnt_13_}
C {devices/lab_pin.sym} 6509 3070 0 1 {name=l1187 lab=_118_}
C {devices/lab_pin.sym} 6869 3050 0 0 {name=l1188 lab=u_core_cnt_13_}
C {devices/lab_pin.sym} 6869 3090 0 0 {name=l1189 lab=prescale_13_}
C {devices/lab_pin.sym} 6989 3070 0 1 {name=l1190 lab=_119_}
C {devices/lab_pin.sym} 7349 3050 0 0 {name=l1191 lab=prescale_3_}
C {devices/lab_pin.sym} 7349 3090 0 0 {name=l1192 lab=u_core_cnt_3_}
C {devices/lab_pin.sym} 7469 3070 0 1 {name=l1193 lab=_132_}
C {devices/lab_pin.sym} 7829 3050 0 0 {name=l1194 lab=prescale_6_}
C {devices/lab_pin.sym} 7829 3090 0 0 {name=l1195 lab=u_core_cnt_6_}
C {devices/lab_pin.sym} 7949 3070 0 1 {name=l1196 lab=_136_}
C {devices/lab_pin.sym} 8309 3050 0 0 {name=l1197 lab=u_core_cnt_0_}
C {devices/lab_pin.sym} 8309 3090 0 0 {name=l1198 lab=net53}
C {devices/lab_pin.sym} 8429 3070 0 1 {name=l1199 lab=_004_}
C {devices/lab_pin.sym} 8789 3050 0 0 {name=l1200 lab=net11}
C {devices/lab_pin.sym} 8789 3090 0 0 {name=l1201 lab=net12}
C {devices/lab_pin.sym} 8789 3130 0 0 {name=l1202 lab=net29}
C {devices/lab_pin.sym} 8909 3090 0 1 {name=l1203 lab=_175_}
C {devices/lab_pin.sym} 9269 3050 0 0 {name=l1204 lab=en}
C {devices/lab_pin.sym} 9269 3090 0 0 {name=l1205 lab=net4}
C {devices/lab_pin.sym} 9269 3130 0 0 {name=l1206 lab=_175_}
C {devices/lab_pin.sym} 9389 3090 0 1 {name=l1207 lab=_176_}
C {devices/lab_pin.sym} 9749 3050 0 0 {name=l1208 lab=net100}
C {devices/lab_pin.sym} 9749 3090 0 0 {name=l1209 lab=_172_}
C {devices/lab_pin.sym} 9749 3130 0 0 {name=l1210 lab=_184_}
C {devices/lab_pin.sym} 9869 3090 0 1 {name=l1211 lab=_186_}
C {devices/lab_pin.sym} 10229 3050 0 0 {name=l1212 lab=u_core_state_1_}
C {devices/lab_pin.sym} 10229 3090 0 0 {name=l1213 lab=_163_}
C {devices/lab_pin.sym} 10229 3130 0 0 {name=l1214 lab=_167_}
C {devices/lab_pin.sym} 10349 3090 0 1 {name=l1215 lab=_187_}
C {devices/lab_pin.sym} 10709 3050 0 0 {name=l1216 lab=net53}
C {devices/lab_pin.sym} 10709 3090 0 0 {name=l1217 lab=_210_}
C {devices/lab_pin.sym} 10709 3130 0 0 {name=l1218 lab=_211_}
C {devices/lab_pin.sym} 10829 3090 0 1 {name=l1219 lab=_011_}
C {devices/lab_pin.sym} 11189 3050 0 0 {name=l1220 lab=u_core_cnt_2_}
C {devices/lab_pin.sym} 11189 3090 0 0 {name=l1221 lab=u_core_cnt_1_}
C {devices/lab_pin.sym} 11189 3130 0 0 {name=l1222 lab=u_core_cnt_0_}
C {devices/lab_pin.sym} 11309 3090 0 1 {name=l1223 lab=_212_}
C {devices/lab_pin.sym} 149 3310 0 0 {name=l1224 lab=net53}
C {devices/lab_pin.sym} 149 3350 0 0 {name=l1225 lab=_216_}
C {devices/lab_pin.sym} 149 3390 0 0 {name=l1226 lab=_217_}
C {devices/lab_pin.sym} 269 3350 0 1 {name=l1227 lab=_014_}
C {devices/lab_pin.sym} 629 3310 0 0 {name=l1228 lab=net53}
C {devices/lab_pin.sym} 629 3350 0 0 {name=l1229 lab=_222_}
C {devices/lab_pin.sym} 629 3390 0 0 {name=l1230 lab=_223_}
C {devices/lab_pin.sym} 749 3350 0 1 {name=l1231 lab=_017_}
C {devices/lab_pin.sym} 1109 3310 0 0 {name=l1232 lab=u_core_cnt_8_}
C {devices/lab_pin.sym} 1109 3350 0 0 {name=l1233 lab=u_core_cnt_7_}
C {devices/lab_pin.sym} 1109 3390 0 0 {name=l1234 lab=_220_}
C {devices/lab_pin.sym} 1229 3350 0 1 {name=l1235 lab=_224_}
C {devices/lab_pin.sym} 1589 3310 0 0 {name=l1236 lab=net54}
C {devices/lab_pin.sym} 1589 3350 0 0 {name=l1237 lab=_228_}
C {devices/lab_pin.sym} 1589 3390 0 0 {name=l1238 lab=_229_}
C {devices/lab_pin.sym} 1709 3350 0 1 {name=l1239 lab=_005_}
C {devices/lab_pin.sym} 2069 3310 0 0 {name=l1240 lab=u_core_cnt_11_}
C {devices/lab_pin.sym} 2069 3350 0 0 {name=l1241 lab=u_core_cnt_10_}
C {devices/lab_pin.sym} 2069 3390 0 0 {name=l1242 lab=_226_}
C {devices/lab_pin.sym} 2189 3350 0 1 {name=l1243 lab=_230_}
C {devices/lab_pin.sym} 2549 3310 0 0 {name=l1244 lab=u_core_cnt_13_}
C {devices/lab_pin.sym} 2549 3350 0 0 {name=l1245 lab=u_core_cnt_12_}
C {devices/lab_pin.sym} 2549 3390 0 0 {name=l1246 lab=_230_}
C {devices/lab_pin.sym} 2669 3350 0 1 {name=l1247 lab=_235_}
C {devices/lab_pin.sym} 3029 3310 0 0 {name=l1248 lab=net54}
C {devices/lab_pin.sym} 3029 3350 0 0 {name=l1249 lab=_236_}
C {devices/lab_pin.sym} 3029 3390 0 0 {name=l1250 lab=_237_}
C {devices/lab_pin.sym} 3149 3350 0 1 {name=l1251 lab=_009_}
C {devices/lab_pin.sym} 3509 3310 0 0 {name=l1252 lab=u_core_f_read}
C {devices/lab_pin.sym} 3509 3350 0 0 {name=l1253 lab=_259_}
C {devices/lab_pin.sym} 3509 3390 0 0 {name=l1254 lab=_261_}
C {devices/lab_pin.sym} 3629 3350 0 1 {name=l1255 lab=_262_}
C {devices/lab_pin.sym} 3989 3310 0 0 {name=l1256 lab=_090_}
C {devices/lab_pin.sym} 3989 3350 0 0 {name=l1257 lab=net55}
C {devices/lab_pin.sym} 3989 3390 0 0 {name=l1258 lab=_159_}
C {devices/lab_pin.sym} 4109 3350 0 1 {name=l1259 lab=_270_}
C {devices/lab_pin.sym} 4469 3310 0 0 {name=l1260 lab=u_core_phase_2_}
C {devices/lab_pin.sym} 4469 3350 0 0 {name=l1261 lab=u_core_phase_0_}
C {devices/lab_pin.sym} 4469 3390 0 0 {name=l1262 lab=u_core_phase_1_}
C {devices/lab_pin.sym} 4589 3350 0 1 {name=l1263 lab=_272_}
C {devices/lab_pin.sym} 4949 3310 0 0 {name=l1264 lab=_212_}
C {devices/lab_pin.sym} 4949 3350 0 0 {name=l1265 lab=_213_}
C {devices/lab_pin.sym} 4949 3390 0 0 {name=l1266 lab=net53}
C {devices/lab_pin.sym} 5069 3350 0 1 {name=l1267 lab=_012_}
C {devices/lab_pin.sym} 5429 3310 0 0 {name=l1268 lab=_214_}
C {devices/lab_pin.sym} 5429 3350 0 0 {name=l1269 lab=_215_}
C {devices/lab_pin.sym} 5429 3390 0 0 {name=l1270 lab=net53}
C {devices/lab_pin.sym} 5549 3350 0 1 {name=l1271 lab=_013_}
C {devices/lab_pin.sym} 5909 3310 0 0 {name=l1272 lab=_218_}
C {devices/lab_pin.sym} 5909 3350 0 0 {name=l1273 lab=_219_}
C {devices/lab_pin.sym} 5909 3390 0 0 {name=l1274 lab=net53}
C {devices/lab_pin.sym} 6029 3350 0 1 {name=l1275 lab=_015_}
C {devices/lab_pin.sym} 6389 3310 0 0 {name=l1276 lab=_220_}
C {devices/lab_pin.sym} 6389 3350 0 0 {name=l1277 lab=_221_}
C {devices/lab_pin.sym} 6389 3390 0 0 {name=l1278 lab=net53}
C {devices/lab_pin.sym} 6509 3350 0 1 {name=l1279 lab=_016_}
C {devices/lab_pin.sym} 6869 3310 0 0 {name=l1280 lab=_224_}
C {devices/lab_pin.sym} 6869 3350 0 0 {name=l1281 lab=_225_}
C {devices/lab_pin.sym} 6869 3390 0 0 {name=l1282 lab=net53}
C {devices/lab_pin.sym} 6989 3350 0 1 {name=l1283 lab=_018_}
C {devices/lab_pin.sym} 7349 3310 0 0 {name=l1284 lab=_226_}
C {devices/lab_pin.sym} 7349 3350 0 0 {name=l1285 lab=_227_}
C {devices/lab_pin.sym} 7349 3390 0 0 {name=l1286 lab=net53}
C {devices/lab_pin.sym} 7469 3350 0 1 {name=l1287 lab=_019_}
C {devices/lab_pin.sym} 7829 3310 0 0 {name=l1288 lab=_232_}
C {devices/lab_pin.sym} 7829 3350 0 0 {name=l1289 lab=_233_}
C {devices/lab_pin.sym} 7829 3390 0 0 {name=l1290 lab=net54}
C {devices/lab_pin.sym} 7949 3350 0 1 {name=l1291 lab=_007_}
C {devices/lab_pin.sym} 8309 3310 0 0 {name=l1292 lab=_235_}
C {devices/lab_pin.sym} 8309 3350 0 0 {name=l1293 lab=net54}
C {devices/lab_pin.sym} 8309 3390 0 0 {name=l1294 lab=_234_}
C {devices/lab_pin.sym} 8429 3350 0 1 {name=l1295 lab=_008_}
C {devices/lab_pin.sym} 8789 3310 0 0 {name=l1296 lab=u_core_scl_cnt_2_}
C {devices/lab_pin.sym} 8789 3350 0 0 {name=l1297 lab=u_core_scl_cnt_1_}
C {devices/lab_pin.sym} 8789 3390 0 0 {name=l1298 lab=u_core_scl_cnt_0_}
C {devices/lab_pin.sym} 8909 3350 0 1 {name=l1299 lab=_294_}
C {devices/lab_pin.sym} 9269 3310 0 0 {name=l1300 lab=u_core_sda_cnt_2_}
C {devices/lab_pin.sym} 9269 3350 0 0 {name=l1301 lab=u_core_sda_cnt_0_}
C {devices/lab_pin.sym} 9269 3390 0 0 {name=l1302 lab=u_core_sda_cnt_1_}
C {devices/lab_pin.sym} 9389 3350 0 1 {name=l1303 lab=_295_}
C {devices/lab_pin.sym} 9749 3310 0 0 {name=l1304 lab=u_core_cnt_3_}
C {devices/lab_pin.sym} 9749 3350 0 0 {name=l1305 lab=u_core_cnt_2_}
C {devices/lab_pin.sym} 9749 3390 0 0 {name=l1306 lab=u_core_cnt_1_}
C {devices/lab_pin.sym} 9749 3430 0 0 {name=l1307 lab=u_core_cnt_0_}
C {devices/lab_pin.sym} 9869 3370 0 1 {name=l1308 lab=_214_}
C {devices/lab_pin.sym} 10229 3310 0 0 {name=l1309 lab=u_core_cnt_6_}
C {devices/lab_pin.sym} 10229 3350 0 0 {name=l1310 lab=u_core_cnt_5_}
C {devices/lab_pin.sym} 10229 3390 0 0 {name=l1311 lab=u_core_cnt_4_}
C {devices/lab_pin.sym} 10229 3430 0 0 {name=l1312 lab=_214_}
C {devices/lab_pin.sym} 10349 3370 0 1 {name=l1313 lab=_220_}
C {devices/lab_pin.sym} 10709 3310 0 0 {name=l1314 lab=u_core_bitn_0_}
C {devices/lab_pin.sym} 10709 3350 0 0 {name=l1315 lab=u_core_bitn_1_}
C {devices/lab_pin.sym} 10709 3390 0 0 {name=l1316 lab=u_core_bitn_2_}
C {devices/lab_pin.sym} 10709 3430 0 0 {name=l1317 lab=_093_}
C {devices/lab_pin.sym} 10829 3370 0 1 {name=l1318 lab=_261_}
C {devices/lab_pin.sym} 11189 3310 0 0 {name=l1319 lab=u_core_f_write}
C {devices/lab_pin.sym} 11189 3350 0 0 {name=l1320 lab=net55}
C {devices/lab_pin.sym} 11189 3390 0 0 {name=l1321 lab=_266_}
C {devices/lab_pin.sym} 11189 3430 0 0 {name=l1322 lab=_268_}
C {devices/lab_pin.sym} 11309 3370 0 1 {name=l1323 lab=_269_}
C {devices/lab_pin.sym} 149 3570 0 0 {name=l1324 lab=_136_}
C {devices/lab_pin.sym} 149 3610 0 0 {name=l1325 lab=_137_}
C {devices/lab_pin.sym} 149 3650 0 0 {name=l1326 lab=_138_}
C {devices/lab_pin.sym} 149 3690 0 0 {name=l1327 lab=_139_}
C {devices/lab_pin.sym} 269 3630 0 1 {name=l1328 lab=_140_}
C {devices/lab_pin.sym} 629 3570 0 0 {name=l1329 lab=_141_}
C {devices/lab_pin.sym} 629 3610 0 0 {name=l1330 lab=_144_}
C {devices/lab_pin.sym} 629 3650 0 0 {name=l1331 lab=_143_}
C {devices/lab_pin.sym} 629 3690 0 0 {name=l1332 lab=_140_}
C {devices/lab_pin.sym} 749 3630 0 1 {name=l1333 lab=_145_}
C {devices/lab_pin.sym} 1109 3570 0 0 {name=l1334 lab=_170_}
C {devices/lab_pin.sym} 1109 3610 0 0 {name=l1335 lab=net55}
C {devices/lab_pin.sym} 1109 3650 0 0 {name=l1336 lab=u_core_f_stop}
C {devices/lab_pin.sym} 1109 3690 0 0 {name=l1337 lab=_160_}
C {devices/lab_pin.sym} 1229 3630 0 1 {name=l1338 lab=_171_}
C {devices/lab_pin.sym} 1589 3570 0 0 {name=l1339 lab=u_core_sr_7_}
C {devices/lab_pin.sym} 1589 3610 0 0 {name=l1340 lab=_163_}
C {devices/lab_pin.sym} 1589 3650 0 0 {name=l1341 lab=u_core_state_1_}
C {devices/lab_pin.sym} 1589 3690 0 0 {name=l1342 lab=u_core_f_write}
C {devices/lab_pin.sym} 1709 3630 0 1 {name=l1343 lab=_205_}
C {devices/lab_pin.sym} 2069 3580 0 0 {name=l1344 lab=net72}
C {devices/lab_pin.sym} 2149 3580 0 1 {name=l1345 lab=_090_}
C {devices/lab_pin.sym} 2549 3580 0 0 {name=l1346 lab=u_core_state_2_}
C {devices/lab_pin.sym} 2629 3580 0 1 {name=l1347 lab=_091_}
C {devices/lab_pin.sym} 3029 3580 0 0 {name=l1348 lab=u_core_state_1_}
C {devices/lab_pin.sym} 3109 3580 0 1 {name=l1349 lab=_092_}
C {devices/lab_pin.sym} 3509 3580 0 0 {name=l1350 lab=u_core_bitn_3_}
C {devices/lab_pin.sym} 3589 3580 0 1 {name=l1351 lab=_093_}
C {devices/lab_pin.sym} 3989 3580 0 0 {name=l1352 lab=net162}
C {devices/lab_pin.sym} 4069 3580 0 1 {name=l1353 lab=_094_}
C {devices/lab_pin.sym} 4469 3580 0 0 {name=l1354 lab=u_core_cnt_14_}
C {devices/lab_pin.sym} 4549 3580 0 1 {name=l1355 lab=_095_}
C {devices/lab_pin.sym} 4949 3580 0 0 {name=l1356 lab=u_core_cnt_12_}
C {devices/lab_pin.sym} 5029 3580 0 1 {name=l1357 lab=_096_}
C {devices/lab_pin.sym} 5429 3580 0 0 {name=l1358 lab=net174}
C {devices/lab_pin.sym} 5509 3580 0 1 {name=l1359 lab=_097_}
C {devices/lab_pin.sym} 5909 3580 0 0 {name=l1360 lab=u_core_cnt_10_}
C {devices/lab_pin.sym} 5989 3580 0 1 {name=l1361 lab=_098_}
C {devices/lab_pin.sym} 6389 3580 0 0 {name=l1362 lab=u_core_cnt_9_}
C {devices/lab_pin.sym} 6469 3580 0 1 {name=l1363 lab=_099_}
C {devices/lab_pin.sym} 6869 3580 0 0 {name=l1364 lab=u_core_cnt_8_}
C {devices/lab_pin.sym} 6949 3580 0 1 {name=l1365 lab=_100_}
C {devices/lab_pin.sym} 7349 3580 0 0 {name=l1366 lab=u_core_cnt_5_}
C {devices/lab_pin.sym} 7429 3580 0 1 {name=l1367 lab=_101_}
C {devices/lab_pin.sym} 7829 3580 0 0 {name=l1368 lab=prescale_4_}
C {devices/lab_pin.sym} 7909 3580 0 1 {name=l1369 lab=_102_}
C {devices/lab_pin.sym} 8309 3580 0 0 {name=l1370 lab=prescale_2_}
C {devices/lab_pin.sym} 8389 3580 0 1 {name=l1371 lab=_103_}
C {devices/lab_pin.sym} 8789 3580 0 0 {name=l1372 lab=prescale_1_}
C {devices/lab_pin.sym} 8869 3580 0 1 {name=l1373 lab=_104_}
C {devices/lab_pin.sym} 9269 3580 0 0 {name=l1374 lab=prescale_0_}
C {devices/lab_pin.sym} 9349 3580 0 1 {name=l1375 lab=_105_}
C {devices/lab_pin.sym} 9749 3580 0 0 {name=l1376 lab=net3}
C {devices/lab_pin.sym} 9829 3580 0 1 {name=l1377 lab=_106_}
C {devices/lab_pin.sym} 10229 3580 0 0 {name=l1378 lab=net4}
C {devices/lab_pin.sym} 10309 3580 0 1 {name=l1379 lab=_107_}
C {devices/lab_pin.sym} 10709 3580 0 0 {name=l1380 lab=net147}
C {devices/lab_pin.sym} 10789 3580 0 1 {name=l1381 lab=_108_}
C {devices/lab_pin.sym} 11189 3580 0 0 {name=l1382 lab=done_flag}
C {devices/lab_pin.sym} 11269 3580 0 1 {name=l1383 lab=_109_}
C {devices/lab_pin.sym} 149 3840 0 0 {name=l1384 lab=_159_}
C {devices/lab_pin.sym} 229 3840 0 1 {name=l1385 lab=_160_}
C {devices/lab_pin.sym} 629 3840 0 0 {name=l1386 lab=_161_}
C {devices/lab_pin.sym} 709 3840 0 1 {name=l1387 lab=_162_}
C {devices/lab_pin.sym} 1109 3840 0 0 {name=l1388 lab=_181_}
C {devices/lab_pin.sym} 1189 3840 0 1 {name=l1389 lab=_182_}
C {devices/lab_pin.sym} 1589 3840 0 0 {name=l1390 lab=_259_}
C {devices/lab_pin.sym} 1669 3840 0 1 {name=l1391 lab=_260_}
C {devices/lab_pin.sym} 2069 3830 0 0 {name=l1392 lab=u_core_state_2_}
C {devices/lab_pin.sym} 2069 3870 0 0 {name=l1393 lab=u_core_state_3_}
C {devices/lab_pin.sym} 2069 3910 1 0 {name=l1394 lab=_157_}
C {devices/lab_pin.sym} 2149 3850 0 1 {name=l1395 lab=_204_}
C {devices/lab_pin.sym} 2549 3830 0 0 {name=l1396 lab=net130}
C {devices/lab_pin.sym} 2549 3870 0 0 {name=l1397 lab=rx_data_0_}
C {devices/lab_pin.sym} 2549 3910 1 0 {name=l1398 lab=_263_}
C {devices/lab_pin.sym} 2629 3850 0 1 {name=l1399 lab=_029_}
C {devices/lab_pin.sym} 3029 3830 0 0 {name=l1400 lab=net139}
C {devices/lab_pin.sym} 3029 3870 0 0 {name=l1401 lab=net140}
C {devices/lab_pin.sym} 3029 3910 1 0 {name=l1402 lab=_263_}
C {devices/lab_pin.sym} 3109 3850 0 1 {name=l1403 lab=_030_}
C {devices/lab_pin.sym} 3509 3830 0 0 {name=l1404 lab=u_core_sr_1_}
C {devices/lab_pin.sym} 3509 3870 0 0 {name=l1405 lab=net133}
C {devices/lab_pin.sym} 3509 3910 1 0 {name=l1406 lab=_263_}
C {devices/lab_pin.sym} 3589 3850 0 1 {name=l1407 lab=_031_}
C {devices/lab_pin.sym} 3989 3830 0 0 {name=l1408 lab=u_core_sr_2_}
C {devices/lab_pin.sym} 3989 3870 0 0 {name=l1409 lab=net141}
C {devices/lab_pin.sym} 3989 3910 1 0 {name=l1410 lab=_263_}
C {devices/lab_pin.sym} 4069 3850 0 1 {name=l1411 lab=_032_}
C {devices/lab_pin.sym} 4469 3830 0 0 {name=l1412 lab=net126}
C {devices/lab_pin.sym} 4469 3870 0 0 {name=l1413 lab=rx_data_4_}
C {devices/lab_pin.sym} 4469 3910 1 0 {name=l1414 lab=_263_}
C {devices/lab_pin.sym} 4549 3850 0 1 {name=l1415 lab=_033_}
C {devices/lab_pin.sym} 4949 3830 0 0 {name=l1416 lab=net123}
C {devices/lab_pin.sym} 4949 3870 0 0 {name=l1417 lab=rx_data_5_}
C {devices/lab_pin.sym} 4949 3910 1 0 {name=l1418 lab=_263_}
C {devices/lab_pin.sym} 5029 3850 0 1 {name=l1419 lab=_034_}
C {devices/lab_pin.sym} 5429 3830 0 0 {name=l1420 lab=net128}
C {devices/lab_pin.sym} 5429 3870 0 0 {name=l1421 lab=rx_data_6_}
C {devices/lab_pin.sym} 5429 3910 1 0 {name=l1422 lab=_263_}
C {devices/lab_pin.sym} 5509 3850 0 1 {name=l1423 lab=_035_}
C {devices/lab_pin.sym} 5909 3830 0 0 {name=l1424 lab=net135}
C {devices/lab_pin.sym} 5909 3870 0 0 {name=l1425 lab=rx_data_7_}
C {devices/lab_pin.sym} 5909 3910 1 0 {name=l1426 lab=_263_}
C {devices/lab_pin.sym} 5989 3850 0 1 {name=l1427 lab=_036_}
C {devices/lab_pin.sym} 6389 3830 0 0 {name=l1428 lab=net149}
C {devices/lab_pin.sym} 6389 3870 0 0 {name=l1429 lab=u_core_sda_s}
C {devices/lab_pin.sym} 6389 3910 1 0 {name=l1430 lab=_269_}
C {devices/lab_pin.sym} 6469 3850 0 1 {name=l1431 lab=_039_}
C {devices/lab_pin.sym} 6869 3830 0 0 {name=l1432 lab=_278_}
C {devices/lab_pin.sym} 6869 3870 0 0 {name=l1433 lab=u_core_bitn_1_}
C {devices/lab_pin.sym} 6869 3910 1 0 {name=l1434 lab=_275_}
C {devices/lab_pin.sym} 6949 3850 0 1 {name=l1435 lab=_044_}
C {devices/lab_pin.sym} 7349 3830 0 0 {name=l1436 lab=_281_}
C {devices/lab_pin.sym} 7349 3870 0 0 {name=l1437 lab=net182}
C {devices/lab_pin.sym} 7349 3910 1 0 {name=l1438 lab=_275_}
C {devices/lab_pin.sym} 7429 3850 0 1 {name=l1439 lab=_045_}
C {devices/lab_pin.sym} 7829 3830 0 0 {name=l1440 lab=_283_}
C {devices/lab_pin.sym} 7829 3870 0 0 {name=l1441 lab=net153}
C {devices/lab_pin.sym} 7829 3910 1 0 {name=l1442 lab=_275_}
C {devices/lab_pin.sym} 7909 3850 0 1 {name=l1443 lab=_046_}
C {devices/lab_pin.sym} 8309 3830 0 0 {name=l1444 lab=net130}
C {devices/lab_pin.sym} 8309 3870 0 0 {name=l1445 lab=txdata_0_}
C {devices/lab_pin.sym} 8309 3910 1 0 {name=l1446 lab=net76}
C {devices/lab_pin.sym} 8389 3850 0 1 {name=l1447 lab=_285_}
C {devices/lab_pin.sym} 8789 3830 0 0 {name=l1448 lab=net139}
C {devices/lab_pin.sym} 8789 3870 0 0 {name=l1449 lab=_285_}
C {devices/lab_pin.sym} 8789 3910 1 0 {name=l1450 lab=net52}
C {devices/lab_pin.sym} 8869 3850 0 1 {name=l1451 lab=_047_}
C {devices/lab_pin.sym} 9269 3830 0 0 {name=l1452 lab=net187}
C {devices/lab_pin.sym} 9269 3870 0 0 {name=l1453 lab=txdata_1_}
C {devices/lab_pin.sym} 9269 3910 1 0 {name=l1454 lab=net76}
C {devices/lab_pin.sym} 9349 3850 0 1 {name=l1455 lab=_286_}
C {devices/lab_pin.sym} 9749 3830 0 0 {name=l1456 lab=net137}
C {devices/lab_pin.sym} 9749 3870 0 0 {name=l1457 lab=_286_}
C {devices/lab_pin.sym} 9749 3910 1 0 {name=l1458 lab=net52}
C {devices/lab_pin.sym} 9829 3850 0 1 {name=l1459 lab=_048_}
C {devices/lab_pin.sym} 10229 3830 0 0 {name=l1460 lab=net137}
C {devices/lab_pin.sym} 10229 3870 0 0 {name=l1461 lab=txdata_2_}
C {devices/lab_pin.sym} 10229 3910 1 0 {name=l1462 lab=net75}
C {devices/lab_pin.sym} 10309 3850 0 1 {name=l1463 lab=_287_}
C {devices/lab_pin.sym} 10709 3830 0 0 {name=l1464 lab=net145}
C {devices/lab_pin.sym} 10709 3870 0 0 {name=l1465 lab=_287_}
C {devices/lab_pin.sym} 10709 3910 1 0 {name=l1466 lab=net52}
C {devices/lab_pin.sym} 10789 3850 0 1 {name=l1467 lab=_049_}
C {devices/lab_pin.sym} 11189 3830 0 0 {name=l1468 lab=u_core_sr_2_}
C {devices/lab_pin.sym} 11189 3870 0 0 {name=l1469 lab=txdata_3_}
C {devices/lab_pin.sym} 11189 3910 1 0 {name=l1470 lab=net75}
C {devices/lab_pin.sym} 11269 3850 0 1 {name=l1471 lab=_288_}
C {devices/lab_pin.sym} 149 4090 0 0 {name=l1472 lab=net126}
C {devices/lab_pin.sym} 149 4130 0 0 {name=l1473 lab=_288_}
C {devices/lab_pin.sym} 149 4170 1 0 {name=l1474 lab=net52}
C {devices/lab_pin.sym} 229 4110 0 1 {name=l1475 lab=_050_}
C {devices/lab_pin.sym} 629 4090 0 0 {name=l1476 lab=u_core_sr_3_}
C {devices/lab_pin.sym} 629 4130 0 0 {name=l1477 lab=txdata_4_}
C {devices/lab_pin.sym} 629 4170 1 0 {name=l1478 lab=net75}
C {devices/lab_pin.sym} 709 4110 0 1 {name=l1479 lab=_289_}
C {devices/lab_pin.sym} 1109 4090 0 0 {name=l1480 lab=net123}
C {devices/lab_pin.sym} 1109 4130 0 0 {name=l1481 lab=_289_}
C {devices/lab_pin.sym} 1109 4170 1 0 {name=l1482 lab=net52}
C {devices/lab_pin.sym} 1189 4110 0 1 {name=l1483 lab=_051_}
C {devices/lab_pin.sym} 1589 4090 0 0 {name=l1484 lab=net123}
C {devices/lab_pin.sym} 1589 4130 0 0 {name=l1485 lab=txdata_5_}
C {devices/lab_pin.sym} 1589 4170 1 0 {name=l1486 lab=net75}
C {devices/lab_pin.sym} 1669 4110 0 1 {name=l1487 lab=_290_}
C {devices/lab_pin.sym} 2069 4090 0 0 {name=l1488 lab=net128}
C {devices/lab_pin.sym} 2069 4130 0 0 {name=l1489 lab=_290_}
C {devices/lab_pin.sym} 2069 4170 1 0 {name=l1490 lab=net52}
C {devices/lab_pin.sym} 2149 4110 0 1 {name=l1491 lab=_052_}
C {devices/lab_pin.sym} 2549 4090 0 0 {name=l1492 lab=net128}
C {devices/lab_pin.sym} 2549 4130 0 0 {name=l1493 lab=txdata_6_}
C {devices/lab_pin.sym} 2549 4170 1 0 {name=l1494 lab=net75}
C {devices/lab_pin.sym} 2629 4110 0 1 {name=l1495 lab=_291_}
C {devices/lab_pin.sym} 3029 4090 0 0 {name=l1496 lab=net135}
C {devices/lab_pin.sym} 3029 4130 0 0 {name=l1497 lab=_291_}
C {devices/lab_pin.sym} 3029 4170 1 0 {name=l1498 lab=_284_}
C {devices/lab_pin.sym} 3109 4110 0 1 {name=l1499 lab=_053_}
C {devices/lab_pin.sym} 3509 4090 0 0 {name=l1500 lab=net135}
C {devices/lab_pin.sym} 3509 4130 0 0 {name=l1501 lab=net157}
C {devices/lab_pin.sym} 3509 4170 1 0 {name=l1502 lab=net76}
C {devices/lab_pin.sym} 3589 4110 0 1 {name=l1503 lab=_292_}
C {devices/lab_pin.sym} 3989 4090 0 0 {name=l1504 lab=net166}
C {devices/lab_pin.sym} 3989 4130 0 0 {name=l1505 lab=_292_}
C {devices/lab_pin.sym} 3989 4170 1 0 {name=l1506 lab=_284_}
C {devices/lab_pin.sym} 4069 4110 0 1 {name=l1507 lab=_054_}
C {devices/lab_pin.sym} 4469 4090 0 0 {name=l1508 lab=u_core_sda_s}
C {devices/lab_pin.sym} 4469 4130 0 0 {name=l1509 lab=net130}
C {devices/lab_pin.sym} 4469 4170 1 0 {name=l1510 lab=_267_}
C {devices/lab_pin.sym} 4549 4110 0 1 {name=l1511 lab=_055_}
C {devices/lab_pin.sym} 4949 4090 0 0 {name=l1512 lab=net100}
C {devices/lab_pin.sym} 4949 4130 0 0 {name=l1513 lab=net171}
C {devices/lab_pin.sym} 4949 4170 1 0 {name=l1514 lab=_178_}
C {devices/lab_pin.sym} 5029 4110 0 1 {name=l1515 lab=_056_}
C {devices/lab_pin.sym} 5429 4090 0 0 {name=l1516 lab=net21}
C {devices/lab_pin.sym} 5429 4130 0 0 {name=l1517 lab=net183}
C {devices/lab_pin.sym} 5429 4170 1 0 {name=l1518 lab=_178_}
C {devices/lab_pin.sym} 5509 4110 0 1 {name=l1519 lab=_057_}
C {devices/lab_pin.sym} 5909 4090 0 0 {name=l1520 lab=net23}
C {devices/lab_pin.sym} 5909 4130 0 0 {name=l1521 lab=net150}
C {devices/lab_pin.sym} 5909 4170 1 0 {name=l1522 lab=_178_}
C {devices/lab_pin.sym} 5989 4110 0 1 {name=l1523 lab=_059_}
C {devices/lab_pin.sym} 6389 4090 0 0 {name=l1524 lab=u_core_scl_s}
C {devices/lab_pin.sym} 6389 4130 0 0 {name=l1525 lab=u_core_scl_q_1_}
C {devices/lab_pin.sym} 6389 4170 1 0 {name=l1526 lab=_294_}
C {devices/lab_pin.sym} 6469 4110 0 1 {name=l1527 lab=_060_}
C {devices/lab_pin.sym} 6869 4090 0 0 {name=l1528 lab=u_core_sda_s}
C {devices/lab_pin.sym} 6869 4130 0 0 {name=l1529 lab=u_core_sda_q_1_}
C {devices/lab_pin.sym} 6869 4170 1 0 {name=l1530 lab=_295_}
C {devices/lab_pin.sym} 6949 4110 0 1 {name=l1531 lab=_061_}
C {devices/lab_pin.sym} 7349 4090 0 0 {name=l1532 lab=net13}
C {devices/lab_pin.sym} 7349 4130 0 0 {name=l1533 lab=net177}
C {devices/lab_pin.sym} 7349 4170 1 0 {name=l1534 lab=net56}
C {devices/lab_pin.sym} 7429 4110 0 1 {name=l1535 lab=_062_}
C {devices/lab_pin.sym} 7829 4090 0 0 {name=l1536 lab=net100}
C {devices/lab_pin.sym} 7829 4130 0 0 {name=l1537 lab=net178}
C {devices/lab_pin.sym} 7829 4170 1 0 {name=l1538 lab=net56}
C {devices/lab_pin.sym} 7909 4110 0 1 {name=l1539 lab=_063_}
C {devices/lab_pin.sym} 8309 4090 0 0 {name=l1540 lab=net21}
C {devices/lab_pin.sym} 8309 4130 0 0 {name=l1541 lab=prescale_2_}
C {devices/lab_pin.sym} 8309 4170 1 0 {name=l1542 lab=net56}
C {devices/lab_pin.sym} 8389 4110 0 1 {name=l1543 lab=_064_}
C {devices/lab_pin.sym} 8789 4090 0 0 {name=l1544 lab=net22}
C {devices/lab_pin.sym} 8789 4130 0 0 {name=l1545 lab=prescale_3_}
C {devices/lab_pin.sym} 8789 4170 1 0 {name=l1546 lab=net56}
C {devices/lab_pin.sym} 8869 4110 0 1 {name=l1547 lab=_065_}
C {devices/lab_pin.sym} 9269 4090 0 0 {name=l1548 lab=net23}
C {devices/lab_pin.sym} 9269 4130 0 0 {name=l1549 lab=prescale_4_}
C {devices/lab_pin.sym} 9269 4170 1 0 {name=l1550 lab=net56}
C {devices/lab_pin.sym} 9349 4110 0 1 {name=l1551 lab=_066_}
C {devices/lab_pin.sym} 9749 4090 0 0 {name=l1552 lab=net24}
C {devices/lab_pin.sym} 9749 4130 0 0 {name=l1553 lab=prescale_5_}
C {devices/lab_pin.sym} 9749 4170 1 0 {name=l1554 lab=net56}
C {devices/lab_pin.sym} 9829 4110 0 1 {name=l1555 lab=_067_}
C {devices/lab_pin.sym} 10229 4090 0 0 {name=l1556 lab=net25}
C {devices/lab_pin.sym} 10229 4130 0 0 {name=l1557 lab=prescale_6_}
C {devices/lab_pin.sym} 10229 4170 1 0 {name=l1558 lab=net56}
C {devices/lab_pin.sym} 10309 4110 0 1 {name=l1559 lab=_068_}
C {devices/lab_pin.sym} 10709 4090 0 0 {name=l1560 lab=net26}
C {devices/lab_pin.sym} 10709 4130 0 0 {name=l1561 lab=net176}
C {devices/lab_pin.sym} 10709 4170 1 0 {name=l1562 lab=net56}
C {devices/lab_pin.sym} 10789 4110 0 1 {name=l1563 lab=_069_}
C {devices/lab_pin.sym} 11189 4090 0 0 {name=l1564 lab=net27}
C {devices/lab_pin.sym} 11189 4130 0 0 {name=l1565 lab=net179}
C {devices/lab_pin.sym} 11189 4170 1 0 {name=l1566 lab=net56}
C {devices/lab_pin.sym} 11269 4110 0 1 {name=l1567 lab=_070_}
C {devices/lab_pin.sym} 149 4350 0 0 {name=l1568 lab=net28}
C {devices/lab_pin.sym} 149 4390 0 0 {name=l1569 lab=net168}
C {devices/lab_pin.sym} 149 4430 1 0 {name=l1570 lab=net56}
C {devices/lab_pin.sym} 229 4370 0 1 {name=l1571 lab=_071_}
C {devices/lab_pin.sym} 629 4350 0 0 {name=l1572 lab=net14}
C {devices/lab_pin.sym} 629 4390 0 0 {name=l1573 lab=net169}
C {devices/lab_pin.sym} 629 4430 1 0 {name=l1574 lab=net57}
C {devices/lab_pin.sym} 709 4370 0 1 {name=l1575 lab=_072_}
C {devices/lab_pin.sym} 1109 4350 0 0 {name=l1576 lab=net15}
C {devices/lab_pin.sym} 1109 4390 0 0 {name=l1577 lab=net165}
C {devices/lab_pin.sym} 1109 4430 1 0 {name=l1578 lab=net57}
C {devices/lab_pin.sym} 1189 4370 0 1 {name=l1579 lab=_073_}
C {devices/lab_pin.sym} 1589 4350 0 0 {name=l1580 lab=net16}
C {devices/lab_pin.sym} 1589 4390 0 0 {name=l1581 lab=net164}
C {devices/lab_pin.sym} 1589 4430 1 0 {name=l1582 lab=net57}
C {devices/lab_pin.sym} 1669 4370 0 1 {name=l1583 lab=_074_}
C {devices/lab_pin.sym} 2069 4350 0 0 {name=l1584 lab=net17}
C {devices/lab_pin.sym} 2069 4390 0 0 {name=l1585 lab=net170}
C {devices/lab_pin.sym} 2069 4430 1 0 {name=l1586 lab=net57}
C {devices/lab_pin.sym} 2149 4370 0 1 {name=l1587 lab=_075_}
C {devices/lab_pin.sym} 2549 4350 0 0 {name=l1588 lab=net18}
C {devices/lab_pin.sym} 2549 4390 0 0 {name=l1589 lab=net172}
C {devices/lab_pin.sym} 2549 4430 1 0 {name=l1590 lab=net57}
C {devices/lab_pin.sym} 2629 4370 0 1 {name=l1591 lab=_076_}
C {devices/lab_pin.sym} 3029 4350 0 0 {name=l1592 lab=net19}
C {devices/lab_pin.sym} 3029 4390 0 0 {name=l1593 lab=net175}
C {devices/lab_pin.sym} 3029 4430 1 0 {name=l1594 lab=net57}
C {devices/lab_pin.sym} 3109 4370 0 1 {name=l1595 lab=_077_}
C {devices/lab_pin.sym} 3509 4350 0 0 {name=l1596 lab=net173}
C {devices/lab_pin.sym} 3509 4390 0 0 {name=l1597 lab=net101}
C {devices/lab_pin.sym} 3509 4430 1 0 {name=l1598 lab=_297_}
C {devices/lab_pin.sym} 3589 4370 0 1 {name=l1599 lab=_078_}
C {devices/lab_pin.sym} 3989 4350 0 0 {name=l1600 lab=net160}
C {devices/lab_pin.sym} 3989 4390 0 0 {name=l1601 lab=net100}
C {devices/lab_pin.sym} 3989 4430 1 0 {name=l1602 lab=_297_}
C {devices/lab_pin.sym} 4069 4370 0 1 {name=l1603 lab=_079_}
C {devices/lab_pin.sym} 4469 4350 0 0 {name=l1604 lab=net101}
C {devices/lab_pin.sym} 4469 4390 0 0 {name=l1605 lab=net154}
C {devices/lab_pin.sym} 4469 4430 1 0 {name=l1606 lab=_300_}
C {devices/lab_pin.sym} 4549 4370 0 1 {name=l1607 lab=_082_}
C {devices/lab_pin.sym} 4949 4350 0 0 {name=l1608 lab=net100}
C {devices/lab_pin.sym} 4949 4390 0 0 {name=l1609 lab=net156}
C {devices/lab_pin.sym} 4949 4430 1 0 {name=l1610 lab=_300_}
C {devices/lab_pin.sym} 5029 4370 0 1 {name=l1611 lab=_083_}
C {devices/lab_pin.sym} 5429 4350 0 0 {name=l1612 lab=net21}
C {devices/lab_pin.sym} 5429 4390 0 0 {name=l1613 lab=net155}
C {devices/lab_pin.sym} 5429 4430 1 0 {name=l1614 lab=_300_}
C {devices/lab_pin.sym} 5509 4370 0 1 {name=l1615 lab=_084_}
C {devices/lab_pin.sym} 5909 4350 0 0 {name=l1616 lab=net99}
C {devices/lab_pin.sym} 5909 4390 0 0 {name=l1617 lab=net144}
C {devices/lab_pin.sym} 5909 4430 1 0 {name=l1618 lab=_300_}
C {devices/lab_pin.sym} 5989 4370 0 1 {name=l1619 lab=_085_}
C {devices/lab_pin.sym} 6389 4350 0 0 {name=l1620 lab=net23}
C {devices/lab_pin.sym} 6389 4390 0 0 {name=l1621 lab=net152}
C {devices/lab_pin.sym} 6389 4430 1 0 {name=l1622 lab=_300_}
C {devices/lab_pin.sym} 6469 4370 0 1 {name=l1623 lab=_086_}
C {devices/lab_pin.sym} 6869 4350 0 0 {name=l1624 lab=net24}
C {devices/lab_pin.sym} 6869 4390 0 0 {name=l1625 lab=net146}
C {devices/lab_pin.sym} 6869 4430 1 0 {name=l1626 lab=_300_}
C {devices/lab_pin.sym} 6949 4370 0 1 {name=l1627 lab=_087_}
C {devices/lab_pin.sym} 7349 4350 0 0 {name=l1628 lab=net25}
C {devices/lab_pin.sym} 7349 4390 0 0 {name=l1629 lab=net138}
C {devices/lab_pin.sym} 7349 4430 1 0 {name=l1630 lab=_300_}
C {devices/lab_pin.sym} 7429 4370 0 1 {name=l1631 lab=_088_}
C {devices/lab_pin.sym} 7829 4350 0 0 {name=l1632 lab=net26}
C {devices/lab_pin.sym} 7829 4390 0 0 {name=l1633 lab=net157}
C {devices/lab_pin.sym} 7829 4430 1 0 {name=l1634 lab=_300_}
C {devices/lab_pin.sym} 7909 4370 0 1 {name=l1635 lab=_089_}
C {devices/lab_pin.sym} 8309 4350 0 0 {name=l1636 lab=_129_}
C {devices/lab_pin.sym} 8309 4390 0 0 {name=l1637 lab=_149_}
C {devices/lab_pin.sym} 8429 4370 0 1 {name=l1638 lab=_150_}
C {devices/lab_pin.sym} 8789 4350 0 0 {name=l1639 lab=u_core_phase_0_}
C {devices/lab_pin.sym} 8789 4390 0 0 {name=l1640 lab=u_core_phase_1_}
C {devices/lab_pin.sym} 8909 4370 0 1 {name=l1641 lab=_156_}
C {devices/lab_pin.sym} 9269 4350 0 0 {name=l1642 lab=u_core_state_1_}
C {devices/lab_pin.sym} 9269 4390 0 0 {name=l1643 lab=_161_}
C {devices/lab_pin.sym} 9389 4370 0 1 {name=l1644 lab=_165_}
C {devices/lab_pin.sym} 9749 4350 0 0 {name=l1645 lab=en}
C {devices/lab_pin.sym} 9749 4390 0 0 {name=l1646 lab=_106_}
C {devices/lab_pin.sym} 9869 4370 0 1 {name=l1647 lab=_180_}
C {devices/lab_pin.sym} 10229 4350 0 0 {name=l1648 lab=net72}
C {devices/lab_pin.sym} 10229 4390 0 0 {name=l1649 lab=_183_}
C {devices/lab_pin.sym} 10349 4370 0 1 {name=l1650 lab=_185_}
C {devices/lab_pin.sym} 10709 4350 0 0 {name=l1651 lab=u_core_cnt_1_}
C {devices/lab_pin.sym} 10709 4390 0 0 {name=l1652 lab=u_core_cnt_0_}
C {devices/lab_pin.sym} 10829 4370 0 1 {name=l1653 lab=_210_}
C {devices/lab_pin.sym} 11189 4350 0 0 {name=l1654 lab=u_core_cnt_4_}
C {devices/lab_pin.sym} 11189 4390 0 0 {name=l1655 lab=_214_}
C {devices/lab_pin.sym} 11309 4370 0 1 {name=l1656 lab=_216_}
C {devices/lab_pin.sym} 149 4610 0 0 {name=l1657 lab=_101_}
C {devices/lab_pin.sym} 149 4650 0 0 {name=l1658 lab=_216_}
C {devices/lab_pin.sym} 269 4630 0 1 {name=l1659 lab=_219_}
C {devices/lab_pin.sym} 629 4610 0 0 {name=l1660 lab=u_core_cnt_7_}
C {devices/lab_pin.sym} 629 4650 0 0 {name=l1661 lab=_220_}
C {devices/lab_pin.sym} 749 4630 0 1 {name=l1662 lab=_222_}
C {devices/lab_pin.sym} 1109 4610 0 0 {name=l1663 lab=_100_}
C {devices/lab_pin.sym} 1109 4650 0 0 {name=l1664 lab=_222_}
C {devices/lab_pin.sym} 1229 4630 0 1 {name=l1665 lab=_225_}
C {devices/lab_pin.sym} 1589 4610 0 0 {name=l1666 lab=u_core_cnt_10_}
C {devices/lab_pin.sym} 1589 4650 0 0 {name=l1667 lab=_226_}
C {devices/lab_pin.sym} 1709 4630 0 1 {name=l1668 lab=_228_}
C {devices/lab_pin.sym} 2069 4610 0 0 {name=l1669 lab=u_core_cnt_14_}
C {devices/lab_pin.sym} 2069 4650 0 0 {name=l1670 lab=_235_}
C {devices/lab_pin.sym} 2189 4630 0 1 {name=l1671 lab=_237_}
C {devices/lab_pin.sym} 2549 4610 0 0 {name=l1672 lab=net55}
C {devices/lab_pin.sym} 2549 4650 0 0 {name=l1673 lab=_266_}
C {devices/lab_pin.sym} 2669 4630 0 1 {name=l1674 lab=_267_}
C {devices/lab_pin.sym} 3029 4610 0 0 {name=l1675 lab=u_core_phase_0_}
C {devices/lab_pin.sym} 3029 4650 0 0 {name=l1676 lab=net55}
C {devices/lab_pin.sym} 3149 4630 0 1 {name=l1677 lab=_271_}
C {devices/lab_pin.sym} 3509 4610 0 0 {name=l1678 lab=_175_}
C {devices/lab_pin.sym} 3509 4650 0 0 {name=l1679 lab=net63}
C {devices/lab_pin.sym} 3629 4630 0 1 {name=l1680 lab=_296_}
C {devices/lab_pin.sym} 3989 4610 0 0 {name=l1681 lab=_175_}
C {devices/lab_pin.sym} 3989 4650 0 0 {name=l1682 lab=net68}
C {devices/lab_pin.sym} 4109 4630 0 1 {name=l1683 lab=_300_}
C {devices/lab_pin.sym} 4469 4610 0 0 {name=l1684 lab=prescale_7_}
C {devices/lab_pin.sym} 4469 4650 0 0 {name=l1685 lab=u_core_cnt_7_}
C {devices/lab_pin.sym} 4589 4630 0 1 {name=l1686 lab=_137_}
C {devices/lab_pin.sym} 4949 4610 0 0 {name=l1687 lab=u_core_cnt_6_}
C {devices/lab_pin.sym} 4949 4650 0 0 {name=l1688 lab=prescale_6_}
C {devices/lab_pin.sym} 5069 4630 0 1 {name=l1689 lab=_138_}
C {devices/lab_pin.sym} 5429 4610 0 0 {name=l1690 lab=u_core_cnt_7_}
C {devices/lab_pin.sym} 5429 4650 0 0 {name=l1691 lab=prescale_7_}
C {devices/lab_pin.sym} 5549 4630 0 1 {name=l1692 lab=_139_}
C {devices/lab_pin.sym} 5909 4610 0 0 {name=l1693 lab=u_core_cnt_5_}
C {devices/lab_pin.sym} 5909 4650 0 0 {name=l1694 lab=prescale_5_}
C {devices/lab_pin.sym} 6029 4630 0 1 {name=l1695 lab=_142_}
C {devices/lab_pin.sym} 6389 4610 0 0 {name=l1696 lab=u_core_cnt_3_}
C {devices/lab_pin.sym} 6389 4650 0 0 {name=l1697 lab=prescale_3_}
C {devices/lab_pin.sym} 6509 4630 0 1 {name=l1698 lab=_144_}
C {devices/lab_pin.sym} 6869 4610 0 0 {name=l1699 lab=_174_}
C {devices/lab_pin.sym} 6869 4650 0 0 {name=l1700 lab=_175_}
C {devices/lab_pin.sym} 6989 4630 0 1 {name=l1701 lab=_179_}
C {devices/lab_pin.sym} 7349 4610 0 0 {name=l1702 lab=u_core_f_write}
C {devices/lab_pin.sym} 7349 4650 0 0 {name=l1703 lab=u_core_sr_7_}
C {devices/lab_pin.sym} 7349 4690 0 0 {name=l1704 lab=_163_}
C {devices/lab_pin.sym} 7469 4650 0 1 {name=l1705 lab=_164_}
C {devices/lab_pin.sym} 7829 4610 0 0 {name=l1706 lab=net21}
C {devices/lab_pin.sym} 7829 4650 0 0 {name=l1707 lab=_175_}
C {devices/lab_pin.sym} 7829 4690 0 0 {name=l1708 lab=net60}
C {devices/lab_pin.sym} 7949 4650 0 1 {name=l1709 lab=_299_}
C {devices/lab_pin.sym} 8309 4610 0 0 {name=l1710 lab=u_core_state_3_}
C {devices/lab_pin.sym} 8309 4650 0 0 {name=l1711 lab=_110_}
C {devices/lab_pin.sym} 8429 4630 0 1 {name=l1712 lab=_111_}
C {devices/lab_pin.sym} 8789 4610 0 0 {name=l1713 lab=net161}
C {devices/lab_pin.sym} 8789 4650 0 0 {name=l1714 lab=_181_}
C {devices/lab_pin.sym} 8909 4630 0 1 {name=l1715 lab=_183_}
C {devices/lab_pin.sym} 9269 4610 0 0 {name=l1716 lab=net121}
C {devices/lab_pin.sym} 9269 4650 0 0 {name=l1717 lab=_195_}
C {devices/lab_pin.sym} 9389 4630 0 1 {name=l1718 lab=_021_}
C {devices/lab_pin.sym} 9749 4610 0 0 {name=l1719 lab=net122}
C {devices/lab_pin.sym} 9749 4650 0 0 {name=l1720 lab=_197_}
C {devices/lab_pin.sym} 9869 4630 0 1 {name=l1721 lab=_025_}
C {devices/lab_pin.sym} 10229 4610 0 0 {name=l1722 lab=u_core_phase_2_}
C {devices/lab_pin.sym} 10229 4650 0 0 {name=l1723 lab=_154_}
C {devices/lab_pin.sym} 10349 4630 0 1 {name=l1724 lab=_199_}
C {devices/lab_pin.sym} 10709 4610 0 0 {name=l1725 lab=net72}
C {devices/lab_pin.sym} 10709 4650 0 0 {name=l1726 lab=_168_}
C {devices/lab_pin.sym} 10829 4630 0 1 {name=l1727 lab=_203_}
C {devices/lab_pin.sym} 11189 4610 0 0 {name=l1728 lab=u_core_state_0_}
C {devices/lab_pin.sym} 11189 4650 0 0 {name=l1729 lab=net55}
C {devices/lab_pin.sym} 11309 4630 0 1 {name=l1730 lab=_208_}
C {devices/lab_pin.sym} 149 4870 0 0 {name=l1731 lab=_101_}
C {devices/lab_pin.sym} 149 4910 0 0 {name=l1732 lab=_216_}
C {devices/lab_pin.sym} 269 4890 0 1 {name=l1733 lab=_218_}
C {devices/lab_pin.sym} 629 4870 0 0 {name=l1734 lab=_174_}
C {devices/lab_pin.sym} 629 4910 0 0 {name=l1735 lab=_238_}
C {devices/lab_pin.sym} 749 4890 0 1 {name=l1736 lab=_239_}
C {devices/lab_pin.sym} 1109 4870 0 0 {name=l1737 lab=_238_}
C {devices/lab_pin.sym} 1109 4910 0 0 {name=l1738 lab=_240_}
C {devices/lab_pin.sym} 1229 4890 0 1 {name=l1739 lab=_241_}
C {devices/lab_pin.sym} 1589 4870 0 0 {name=l1740 lab=_240_}
C {devices/lab_pin.sym} 1589 4910 0 0 {name=l1741 lab=_243_}
C {devices/lab_pin.sym} 1709 4890 0 1 {name=l1742 lab=_244_}
C {devices/lab_pin.sym} 2069 4870 0 0 {name=l1743 lab=_174_}
C {devices/lab_pin.sym} 2069 4910 0 0 {name=l1744 lab=_243_}
C {devices/lab_pin.sym} 2189 4890 0 1 {name=l1745 lab=_245_}
C {devices/lab_pin.sym} 2549 4870 0 0 {name=l1746 lab=net73}
C {devices/lab_pin.sym} 2549 4910 0 0 {name=l1747 lab=_159_}
C {devices/lab_pin.sym} 2669 4890 0 1 {name=l1748 lab=_259_}
C {devices/lab_pin.sym} 3029 4870 0 0 {name=l1749 lab=net74}
C {devices/lab_pin.sym} 3029 4910 0 0 {name=l1750 lab=_165_}
C {devices/lab_pin.sym} 3149 4890 0 1 {name=l1751 lab=_266_}
C {devices/lab_pin.sym} 3509 4870 0 0 {name=l1752 lab=net73}
C {devices/lab_pin.sym} 3509 4910 0 0 {name=l1753 lab=_163_}
C {devices/lab_pin.sym} 3629 4890 0 1 {name=l1754 lab=_268_}
C {devices/lab_pin.sym} 3989 4870 0 0 {name=l1755 lab=_157_}
C {devices/lab_pin.sym} 3989 4910 0 0 {name=l1756 lab=_272_}
C {devices/lab_pin.sym} 4109 4890 0 1 {name=l1757 lab=_273_}
C {devices/lab_pin.sym} 4469 4870 0 0 {name=l1758 lab=_279_}
C {devices/lab_pin.sym} 4469 4910 0 0 {name=l1759 lab=_280_}
C {devices/lab_pin.sym} 4589 4890 0 1 {name=l1760 lab=_281_}
C {devices/lab_pin.sym} 4949 4870 0 0 {name=l1761 lab=_179_}
C {devices/lab_pin.sym} 4949 4910 0 0 {name=l1762 lab=_243_}
C {devices/lab_pin.sym} 5069 4890 0 1 {name=l1763 lab=_297_}
C {devices/lab_pin.sym} 5429 4870 0 0 {name=l1764 lab=net99}
C {devices/lab_pin.sym} 5429 4910 0 0 {name=l1765 lab=net21}
C {devices/lab_pin.sym} 5429 4950 0 0 {name=l1766 lab=net101}
C {devices/lab_pin.sym} 5549 4910 0 1 {name=l1767 lab=_172_}
C {devices/lab_pin.sym} 5909 4870 0 0 {name=l1768 lab=net73}
C {devices/lab_pin.sym} 5909 4910 0 0 {name=l1769 lab=net59}
C {devices/lab_pin.sym} 5909 4950 0 0 {name=l1770 lab=_153_}
C {devices/lab_pin.sym} 6029 4910 0 1 {name=l1771 lab=_209_}
C {devices/lab_pin.sym} 6389 4870 0 0 {name=l1772 lab=u_core_scl_s}
C {devices/lab_pin.sym} 6389 4910 0 0 {name=l1773 lab=net65}
C {devices/lab_pin.sym} 6389 4950 0 0 {name=l1774 lab=_112_}
C {devices/lab_pin.sym} 6509 4910 0 1 {name=l1775 lab=_113_}
C {devices/lab_pin.sym} 6869 4870 0 0 {name=l1776 lab=u_core_phase_2_}
C {devices/lab_pin.sym} 6869 4910 0 0 {name=l1777 lab=u_core_phase_0_}
C {devices/lab_pin.sym} 6869 4950 0 0 {name=l1778 lab=u_core_phase_1_}
C {devices/lab_pin.sym} 6989 4910 0 1 {name=l1779 lab=_161_}
C {devices/lab_pin.sym} 7349 4870 0 0 {name=l1780 lab=_106_}
C {devices/lab_pin.sym} 7349 4910 0 0 {name=l1781 lab=_107_}
C {devices/lab_pin.sym} 7349 4950 0 0 {name=l1782 lab=_173_}
C {devices/lab_pin.sym} 7349 4990 0 0 {name=l1783 lab=_174_}
C {devices/lab_pin.sym} 7469 4930 0 1 {name=l1784 lab=_246_}
C {devices/lab_pin.sym} 7829 4870 0 0 {name=l1785 lab=u_core_phase_2_}
C {devices/lab_pin.sym} 7829 4910 0 0 {name=l1786 lab=u_core_state_3_}
C {devices/lab_pin.sym} 7829 4950 0 0 {name=l1787 lab=_111_}
C {devices/lab_pin.sym} 7829 4990 0 0 {name=l1788 lab=_158_}
C {devices/lab_pin.sym} 7989 4930 0 1 {name=l1789 lab=_159_}
C {devices/lab_pin.sym} 8309 4870 0 0 {name=l1790 lab=u_core_cnt_4_}
C {devices/lab_pin.sym} 8309 4910 0 0 {name=l1791 lab=_102_}
C {devices/lab_pin.sym} 8309 4950 0 0 {name=l1792 lab=_142_}
C {devices/lab_pin.sym} 8469 4910 0 1 {name=l1793 lab=_143_}
C {devices/lab_pin.sym} 8789 4870 0 0 {name=l1794 lab=u_core_phase_0_}
C {devices/lab_pin.sym} 8789 4910 0 0 {name=l1795 lab=u_core_phase_1_}
C {devices/lab_pin.sym} 8789 4950 0 0 {name=l1796 lab=u_core_phase_2_}
C {devices/lab_pin.sym} 8949 4910 0 1 {name=l1797 lab=_155_}
C {devices/lab_pin.sym} 9269 4870 0 0 {name=l1798 lab=u_core_f_stop}
C {devices/lab_pin.sym} 9269 4910 0 0 {name=l1799 lab=_170_}
C {devices/lab_pin.sym} 9269 4950 0 0 {name=l1800 lab=_110_}
C {devices/lab_pin.sym} 9429 4910 0 1 {name=l1801 lab=_191_}
C {devices/lab_pin.sym} 9749 4870 0 0 {name=l1802 lab=done_flag}
C {devices/lab_pin.sym} 9749 4910 0 0 {name=l1803 lab=al_flag}
C {devices/lab_pin.sym} 9749 4950 0 0 {name=l1804 lab=irq_en}
C {devices/lab_pin.sym} 9909 4910 0 1 {name=l1805 lab=net33}
C {devices/lab_pin.sym} 10229 4870 0 0 {name=l1806 lab=net121}
C {devices/lab_pin.sym} 10229 4910 0 0 {name=l1807 lab=net151}
C {devices/lab_pin.sym} 10229 4950 0 0 {name=l1808 lab=_196_}
C {devices/lab_pin.sym} 10389 4910 0 1 {name=l1809 lab=_022_}
C {devices/lab_pin.sym} 10709 4870 0 0 {name=l1810 lab=net158}
C {devices/lab_pin.sym} 10709 4910 0 0 {name=l1811 lab=net122}
C {devices/lab_pin.sym} 10709 4950 0 0 {name=l1812 lab=_198_}
C {devices/lab_pin.sym} 10869 4910 0 1 {name=l1813 lab=_026_}
C {devices/lab_pin.sym} 11189 4870 0 0 {name=l1814 lab=net143}
C {devices/lab_pin.sym} 11189 4910 0 0 {name=l1815 lab=_203_}
C {devices/lab_pin.sym} 11189 4950 0 0 {name=l1816 lab=_185_}
C {devices/lab_pin.sym} 11349 4910 0 1 {name=l1817 lab=_038_}
C {devices/lab_pin.sym} 149 5130 0 0 {name=l1818 lab=u_core_bitn_0_}
C {devices/lab_pin.sym} 149 5170 0 0 {name=l1819 lab=u_core_bitn_1_}
C {devices/lab_pin.sym} 149 5210 0 0 {name=l1820 lab=_090_}
C {devices/lab_pin.sym} 309 5170 0 1 {name=l1821 lab=_277_}
C {devices/lab_pin.sym} 629 5130 0 0 {name=l1822 lab=_119_}
C {devices/lab_pin.sym} 629 5170 0 0 {name=l1823 lab=_120_}
C {devices/lab_pin.sym} 629 5210 0 0 {name=l1824 lab=_118_}
C {devices/lab_pin.sym} 789 5170 0 1 {name=l1825 lab=_121_}
C {devices/lab_pin.sym} 1109 5130 0 0 {name=l1826 lab=net99}
C {devices/lab_pin.sym} 1109 5170 0 0 {name=l1827 lab=net21}
C {devices/lab_pin.sym} 1109 5210 0 0 {name=l1828 lab=net101}
C {devices/lab_pin.sym} 1269 5170 0 1 {name=l1829 lab=_188_}
C {devices/lab_pin.sym} 1589 5130 0 0 {name=l1830 lab=u_core_state_1_}
C {devices/lab_pin.sym} 1589 5170 0 0 {name=l1831 lab=_155_}
C {devices/lab_pin.sym} 1589 5210 0 0 {name=l1832 lab=_157_}
C {devices/lab_pin.sym} 1749 5170 0 1 {name=l1833 lab=_158_}
C {devices/lab_pin.sym} 2069 5130 0 0 {name=l1834 lab=_094_}
C {devices/lab_pin.sym} 2069 5170 0 0 {name=l1835 lab=prescale_15_}
C {devices/lab_pin.sym} 2069 5210 0 0 {name=l1836 lab=_095_}
C {devices/lab_pin.sym} 2069 5250 0 0 {name=l1837 lab=prescale_14_}
C {devices/lab_pin.sym} 2229 5190 0 1 {name=l1838 lab=_114_}
C {devices/lab_pin.sym} 2549 5130 0 0 {name=l1839 lab=_114_}
C {devices/lab_pin.sym} 2549 5170 0 0 {name=l1840 lab=_116_}
C {devices/lab_pin.sym} 2549 5210 0 0 {name=l1841 lab=_117_}
C {devices/lab_pin.sym} 2549 5250 0 0 {name=l1842 lab=_121_}
C {devices/lab_pin.sym} 2709 5190 0 1 {name=l1843 lab=_122_}
C {devices/lab_pin.sym} 3029 5130 0 0 {name=l1844 lab=_097_}
C {devices/lab_pin.sym} 3029 5170 0 0 {name=l1845 lab=prescale_11_}
C {devices/lab_pin.sym} 3029 5210 0 0 {name=l1846 lab=_098_}
C {devices/lab_pin.sym} 3029 5250 0 0 {name=l1847 lab=prescale_10_}
C {devices/lab_pin.sym} 3189 5190 0 1 {name=l1848 lab=_125_}
C {devices/lab_pin.sym} 3509 5130 0 0 {name=l1849 lab=_099_}
C {devices/lab_pin.sym} 3509 5170 0 0 {name=l1850 lab=prescale_9_}
C {devices/lab_pin.sym} 3509 5210 0 0 {name=l1851 lab=_100_}
C {devices/lab_pin.sym} 3509 5250 0 0 {name=l1852 lab=prescale_8_}
C {devices/lab_pin.sym} 3669 5190 0 1 {name=l1853 lab=_129_}
C {devices/lab_pin.sym} 3989 5130 0 0 {name=l1854 lab=u_core_cnt_2_}
C {devices/lab_pin.sym} 3989 5170 0 0 {name=l1855 lab=_103_}
C {devices/lab_pin.sym} 3989 5210 0 0 {name=l1856 lab=u_core_cnt_1_}
C {devices/lab_pin.sym} 3989 5250 0 0 {name=l1857 lab=_104_}
C {devices/lab_pin.sym} 4149 5190 0 1 {name=l1858 lab=_134_}
C {devices/lab_pin.sym} 4469 5130 0 0 {name=l1859 lab=_091_}
C {devices/lab_pin.sym} 4469 5170 0 0 {name=l1860 lab=_162_}
C {devices/lab_pin.sym} 4469 5210 0 0 {name=l1861 lab=_164_}
C {devices/lab_pin.sym} 4469 5250 0 0 {name=l1862 lab=_165_}
C {devices/lab_pin.sym} 4629 5190 0 1 {name=l1863 lab=_166_}
C {devices/lab_pin.sym} 4949 5130 0 0 {name=l1864 lab=_128_}
C {devices/lab_pin.sym} 4949 5170 0 0 {name=l1865 lab=_129_}
C {devices/lab_pin.sym} 4949 5210 0 0 {name=l1866 lab=_130_}
C {devices/lab_pin.sym} 4949 5250 0 0 {name=l1867 lab=_126_}
C {devices/lab_pin.sym} 4949 5290 0 0 {name=l1868 lab=_125_}
C {devices/lab_pin.sym} 5109 5210 0 1 {name=l1869 lab=_131_}
C {devices/lab_pin.sym} 5429 5130 0 0 {name=l1870 lab=_091_}
C {devices/lab_pin.sym} 5429 5170 0 0 {name=l1871 lab=u_core_f_write}
C {devices/lab_pin.sym} 5429 5210 0 0 {name=l1872 lab=u_core_f_read}
C {devices/lab_pin.sym} 5429 5250 0 0 {name=l1873 lab=_163_}
C {devices/lab_pin.sym} 5429 5290 0 0 {name=l1874 lab=_092_}
C {devices/lab_pin.sym} 5589 5210 0 1 {name=l1875 lab=_170_}
C {devices/lab_pin.sym} 5909 5130 0 0 {name=l1876 lab=_124_}
C {devices/lab_pin.sym} 5909 5170 0 0 {name=l1877 lab=_128_}
C {devices/lab_pin.sym} 5909 5210 0 0 {name=l1878 lab=_148_}
C {devices/lab_pin.sym} 5909 5250 0 0 {name=l1879 lab=_150_}
C {devices/lab_pin.sym} 5909 5290 0 0 {name=l1880 lab=_122_}
C {devices/lab_pin.sym} 6069 5210 0 1 {name=l1881 lab=_152_}
C {devices/lab_pin.sym} 6389 5130 0 0 {name=l1882 lab=u_core_state_0_}
C {devices/lab_pin.sym} 6389 5170 0 0 {name=l1883 lab=_169_}
C {devices/lab_pin.sym} 6389 5210 0 0 {name=l1884 lab=_189_}
C {devices/lab_pin.sym} 6389 5250 0 0 {name=l1885 lab=_265_}
C {devices/lab_pin.sym} 6389 5290 0 0 {name=l1886 lab=_264_}
C {devices/lab_pin.sym} 6549 5210 0 1 {name=l1887 lab=_037_}
C {devices/lab_pin.sym} 6869 5130 0 0 {name=l1888 lab=u_core_f_write}
C {devices/lab_pin.sym} 6869 5170 0 0 {name=l1889 lab=u_core_f_read}
C {devices/lab_pin.sym} 6869 5210 0 0 {name=l1890 lab=_167_}
C {devices/lab_pin.sym} 6869 5250 0 0 {name=l1891 lab=u_core_state_2_}
C {devices/lab_pin.sym} 7029 5190 0 1 {name=l1892 lab=_189_}
C {devices/lab_pin.sym} 7349 5130 0 0 {name=l1893 lab=_261_}
C {devices/lab_pin.sym} 7349 5170 0 0 {name=l1894 lab=_282_}
C {devices/lab_pin.sym} 7349 5210 0 0 {name=l1895 lab=_090_}
C {devices/lab_pin.sym} 7349 5250 0 0 {name=l1896 lab=_163_}
C {devices/lab_pin.sym} 7509 5190 0 1 {name=l1897 lab=_283_}
C {devices/lab_pin.sym} 7829 5130 0 0 {name=l1898 lab=u_core_state_2_}
C {devices/lab_pin.sym} 7829 5170 0 0 {name=l1899 lab=u_core_state_1_}
C {devices/lab_pin.sym} 7949 5150 0 1 {name=l1900 lab=_110_}
C {devices/lab_pin.sym} 8309 5130 0 0 {name=l1901 lab=_096_}
C {devices/lab_pin.sym} 8309 5170 0 0 {name=l1902 lab=prescale_12_}
C {devices/lab_pin.sym} 8429 5150 0 1 {name=l1903 lab=_120_}
C {devices/lab_pin.sym} 8789 5130 0 0 {name=l1904 lab=_124_}
C {devices/lab_pin.sym} 8789 5170 0 0 {name=l1905 lab=_131_}
C {devices/lab_pin.sym} 8909 5150 0 1 {name=l1906 lab=_151_}
C {devices/lab_pin.sym} 9269 5130 0 0 {name=l1907 lab=u_core_phase_0_}
C {devices/lab_pin.sym} 9269 5170 0 0 {name=l1908 lab=u_core_phase_1_}
C {devices/lab_pin.sym} 9389 5150 0 1 {name=l1909 lab=_154_}
C {devices/lab_pin.sym} 9749 5130 0 0 {name=l1910 lab=u_core_sda_s}
C {devices/lab_pin.sym} 9749 5170 0 0 {name=l1911 lab=_166_}
C {devices/lab_pin.sym} 9869 5150 0 1 {name=l1912 lab=_167_}
C {devices/lab_pin.sym} 10229 5130 0 0 {name=l1913 lab=_201_}
C {devices/lab_pin.sym} 10229 5170 0 0 {name=l1914 lab=_202_}
C {devices/lab_pin.sym} 10349 5150 0 1 {name=l1915 lab=_024_}
C {devices/lab_pin.sym} 10709 5130 0 0 {name=l1916 lab=u_core_cnt_1_}
C {devices/lab_pin.sym} 10709 5170 0 0 {name=l1917 lab=u_core_cnt_0_}
C {devices/lab_pin.sym} 10829 5150 0 1 {name=l1918 lab=_211_}
C {devices/lab_pin.sym} 11189 5130 0 0 {name=l1919 lab=u_core_cnt_3_}
C {devices/lab_pin.sym} 11189 5170 0 0 {name=l1920 lab=_212_}
C {devices/lab_pin.sym} 11309 5150 0 1 {name=l1921 lab=_215_}
C {devices/lab_pin.sym} 149 5390 0 0 {name=l1922 lab=u_core_cnt_4_}
C {devices/lab_pin.sym} 149 5430 0 0 {name=l1923 lab=_214_}
C {devices/lab_pin.sym} 269 5410 0 1 {name=l1924 lab=_217_}
C {devices/lab_pin.sym} 629 5390 0 0 {name=l1925 lab=u_core_cnt_6_}
C {devices/lab_pin.sym} 629 5430 0 0 {name=l1926 lab=_218_}
C {devices/lab_pin.sym} 749 5410 0 1 {name=l1927 lab=_221_}
C {devices/lab_pin.sym} 1109 5390 0 0 {name=l1928 lab=u_core_cnt_7_}
C {devices/lab_pin.sym} 1109 5430 0 0 {name=l1929 lab=_220_}
C {devices/lab_pin.sym} 1229 5410 0 1 {name=l1930 lab=_223_}
C {devices/lab_pin.sym} 1589 5390 0 0 {name=l1931 lab=u_core_cnt_9_}
C {devices/lab_pin.sym} 1589 5430 0 0 {name=l1932 lab=_224_}
C {devices/lab_pin.sym} 1709 5410 0 1 {name=l1933 lab=_227_}
C {devices/lab_pin.sym} 2069 5390 0 0 {name=l1934 lab=u_core_cnt_10_}
C {devices/lab_pin.sym} 2069 5430 0 0 {name=l1935 lab=_226_}
C {devices/lab_pin.sym} 2189 5410 0 1 {name=l1936 lab=_229_}
C {devices/lab_pin.sym} 2549 5390 0 0 {name=l1937 lab=u_core_cnt_12_}
C {devices/lab_pin.sym} 2549 5430 0 0 {name=l1938 lab=_230_}
C {devices/lab_pin.sym} 2669 5410 0 1 {name=l1939 lab=_233_}
C {devices/lab_pin.sym} 3029 5390 0 0 {name=l1940 lab=u_core_cnt_13_}
C {devices/lab_pin.sym} 3029 5430 0 0 {name=l1941 lab=_232_}
C {devices/lab_pin.sym} 3149 5410 0 1 {name=l1942 lab=_234_}
C {devices/lab_pin.sym} 3509 5390 0 0 {name=l1943 lab=u_core_cnt_14_}
C {devices/lab_pin.sym} 3509 5430 0 0 {name=l1944 lab=_235_}
C {devices/lab_pin.sym} 3629 5410 0 1 {name=l1945 lab=_236_}
C {devices/lab_pin.sym} 3989 5390 0 0 {name=l1946 lab=_250_}
C {devices/lab_pin.sym} 3989 5430 0 0 {name=l1947 lab=_251_}
C {devices/lab_pin.sym} 4109 5410 0 1 {name=l1948 lab=net42}
C {devices/lab_pin.sym} 4469 5390 0 0 {name=l1949 lab=_252_}
C {devices/lab_pin.sym} 4469 5430 0 0 {name=l1950 lab=_253_}
C {devices/lab_pin.sym} 4589 5410 0 1 {name=l1951 lab=net43}
C {devices/lab_pin.sym} 4949 5390 0 0 {name=l1952 lab=_090_}
C {devices/lab_pin.sym} 4949 5430 0 0 {name=l1953 lab=busy}
C {devices/lab_pin.sym} 4949 5470 0 0 {name=l1954 lab=_177_}
C {devices/lab_pin.sym} 5069 5430 0 1 {name=l1955 lab=_178_}
C {devices/lab_pin.sym} 5429 5390 0 0 {name=l1956 lab=net3}
C {devices/lab_pin.sym} 5429 5430 0 0 {name=l1957 lab=net4}
C {devices/lab_pin.sym} 5429 5470 0 0 {name=l1958 lab=_173_}
C {devices/lab_pin.sym} 5549 5430 0 1 {name=l1959 lab=_238_}
C {devices/lab_pin.sym} 5909 5390 0 0 {name=l1960 lab=_106_}
C {devices/lab_pin.sym} 5909 5430 0 0 {name=l1961 lab=net4}
C {devices/lab_pin.sym} 5909 5470 0 0 {name=l1962 lab=_173_}
C {devices/lab_pin.sym} 6029 5430 0 1 {name=l1963 lab=_243_}
C {devices/lab_pin.sym} 6389 5390 0 0 {name=l1964 lab=u_core_phase_2_}
C {devices/lab_pin.sym} 6389 5430 0 0 {name=l1965 lab=u_core_phase_1_}
C {devices/lab_pin.sym} 6389 5470 0 0 {name=l1966 lab=u_core_phase_0_}
C {devices/lab_pin.sym} 6509 5430 0 1 {name=l1967 lab=_112_}
C {devices/lab_pin.sym} 6869 5390 0 0 {name=l1968 lab=_115_}
C {devices/lab_pin.sym} 6869 5430 0 0 {name=l1969 lab=_116_}
C {devices/lab_pin.sym} 6869 5470 0 0 {name=l1970 lab=_114_}
C {devices/lab_pin.sym} 6989 5430 0 1 {name=l1971 lab=_117_}
C {devices/lab_pin.sym} 7349 5390 0 0 {name=l1972 lab=_126_}
C {devices/lab_pin.sym} 7349 5430 0 0 {name=l1973 lab=_127_}
C {devices/lab_pin.sym} 7349 5470 0 0 {name=l1974 lab=_125_}
C {devices/lab_pin.sym} 7469 5430 0 1 {name=l1975 lab=_128_}
C {devices/lab_pin.sym} 7829 5390 0 0 {name=l1976 lab=net21}
C {devices/lab_pin.sym} 7829 5430 0 0 {name=l1977 lab=_178_}
C {devices/lab_pin.sym} 7829 5470 0 0 {name=l1978 lab=net22}
C {devices/lab_pin.sym} 7949 5430 0 1 {name=l1979 lab=_293_}
C {devices/lab_pin.sym} 8309 5390 0 0 {name=l1980 lab=u_core_bitn_0_}
C {devices/lab_pin.sym} 8309 5430 0 0 {name=l1981 lab=u_core_bitn_1_}
C {devices/lab_pin.sym} 8309 5470 0 0 {name=l1982 lab=u_core_bitn_2_}
C {devices/lab_pin.sym} 8309 5510 0 0 {name=l1983 lab=_093_}
C {devices/lab_pin.sym} 8429 5450 0 1 {name=l1984 lab=_163_}
C {devices/lab_pin.sym} 8789 5390 0 0 {name=l1985 lab=net8}
C {devices/lab_pin.sym} 8789 5430 0 0 {name=l1986 lab=net7}
C {devices/lab_pin.sym} 8789 5470 0 0 {name=l1987 lab=net10}
C {devices/lab_pin.sym} 8789 5510 0 0 {name=l1988 lab=net9}
C {devices/lab_pin.sym} 8909 5450 0 1 {name=l1989 lab=_173_}
C {devices/lab_pin.sym} 9269 5390 0 0 {name=l1990 lab=net6}
C {devices/lab_pin.sym} 9269 5430 0 0 {name=l1991 lab=net5}
C {devices/lab_pin.sym} 9269 5470 0 0 {name=l1992 lab=net2}
C {devices/lab_pin.sym} 9269 5510 0 0 {name=l1993 lab=net1}
C {devices/lab_pin.sym} 9389 5450 0 1 {name=l1994 lab=_174_}
C {devices/lab_pin.sym} 9749 5390 0 0 {name=l1995 lab=_107_}
C {devices/lab_pin.sym} 9749 5430 0 0 {name=l1996 lab=_173_}
C {devices/lab_pin.sym} 9749 5470 0 0 {name=l1997 lab=_179_}
C {devices/lab_pin.sym} 9749 5510 0 0 {name=l1998 lab=_180_}
C {devices/lab_pin.sym} 9869 5450 0 1 {name=l1999 lab=_181_}
C {devices/lab_pin.sym} 10229 5390 0 0 {name=l2000 lab=net99}
C {devices/lab_pin.sym} 10229 5430 0 0 {name=l2001 lab=net21}
C {devices/lab_pin.sym} 10229 5470 0 0 {name=l2002 lab=net101}
C {devices/lab_pin.sym} 10229 5510 0 0 {name=l2003 lab=net100}
C {devices/lab_pin.sym} 10349 5450 0 1 {name=l2004 lab=_193_}
C {devices/lab_pin.sym} 10709 5390 0 0 {name=l2005 lab=_092_}
C {devices/lab_pin.sym} 10709 5430 0 0 {name=l2006 lab=u_core_f_write}
C {devices/lab_pin.sym} 10709 5470 0 0 {name=l2007 lab=net150}
C {devices/lab_pin.sym} 10709 5510 0 0 {name=l2008 lab=_163_}
C {devices/lab_pin.sym} 10829 5450 0 1 {name=l2009 lab=_206_}
C {devices/lab_pin.sym} 11189 5390 0 0 {name=l2010 lab=net73}
C {devices/lab_pin.sym} 11189 5430 0 0 {name=l2011 lab=net59}
C {devices/lab_pin.sym} 11189 5470 0 0 {name=l2012 lab=_153_}
C {devices/lab_pin.sym} 11189 5510 0 0 {name=l2013 lab=_230_}
C {devices/lab_pin.sym} 11309 5450 0 1 {name=l2014 lab=_231_}
C {devices/lab_pin.sym} 149 5650 0 0 {name=l2015 lab=_117_}
C {devices/lab_pin.sym} 149 5690 0 0 {name=l2016 lab=_119_}
C {devices/lab_pin.sym} 149 5730 0 0 {name=l2017 lab=_123_}
C {devices/lab_pin.sym} 149 5770 0 0 {name=l2018 lab=_120_}
C {devices/lab_pin.sym} 269 5710 0 1 {name=l2019 lab=_124_}
C {devices/lab_pin.sym} 629 5650 0 0 {name=l2020 lab=net3}
C {devices/lab_pin.sym} 629 5690 0 0 {name=l2021 lab=_173_}
C {devices/lab_pin.sym} 629 5730 0 0 {name=l2022 lab=_174_}
C {devices/lab_pin.sym} 629 5770 0 0 {name=l2023 lab=_176_}
C {devices/lab_pin.sym} 749 5710 0 1 {name=l2024 lab=_177_}
C {devices/lab_pin.sym} 1109 5650 0 0 {name=l2025 lab=net6}
C {devices/lab_pin.sym} 1109 5690 0 0 {name=l2026 lab=net2}
C {devices/lab_pin.sym} 1109 5730 0 0 {name=l2027 lab=net1}
C {devices/lab_pin.sym} 1109 5770 0 0 {name=l2028 lab=net5}
C {devices/lab_pin.sym} 1229 5710 0 1 {name=l2029 lab=_240_}
C {devices/lab_pin.sym} 1589 5650 0 0 {name=l2030 lab=net73}
C {devices/lab_pin.sym} 1589 5690 0 0 {name=l2031 lab=u_core_bitn_0_}
C {devices/lab_pin.sym} 1589 5730 0 0 {name=l2032 lab=_274_}
C {devices/lab_pin.sym} 1589 5770 0 0 {name=l2033 lab=_163_}
C {devices/lab_pin.sym} 1709 5710 0 1 {name=l2034 lab=_276_}
C {devices/lab_pin.sym} 2069 5650 0 0 {name=l2035 lab=u_core_scl_s}
C {devices/lab_pin.sym} 2069 5690 0 0 {name=l2036 lab=u_core_scl_q_1_}
C {devices/lab_pin.sym} 2189 5670 0 1 {name=l2037 lab=_195_}
C {devices/lab_pin.sym} 2549 5650 0 0 {name=l2038 lab=u_core_sda_s}
C {devices/lab_pin.sym} 2549 5690 0 0 {name=l2039 lab=u_core_sda_q_1_}
C {devices/lab_pin.sym} 2669 5670 0 1 {name=l2040 lab=_197_}
