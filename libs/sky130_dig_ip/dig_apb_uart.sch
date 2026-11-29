v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_apb_uart: gate-level schematic of its hardened layout (LibreLane final netlist, 1304 logical cells; 3668 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -374 -200 0 0 0.6 0.6 {}
T {sequential (244)} 0 -60 0 0 0.5 0.5 {}
T {tie (18)} 0 1080 0 0 0.5 0.5 {}
T {buffers and clock tree (368)} 0 1380 0 0 0.5 0.5 {}
T {logic (674)} 0 2860 0 0 0.5 0.5 {}
C {devices/ipin.sym} -374 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -374 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -374 80 0 0 {name=p3 lab=psel}
C {devices/ipin.sym} -374 120 0 0 {name=p4 lab=penable}
C {devices/ipin.sym} -374 160 0 0 {name=p5 lab=pwrite}
C {devices/ipin.sym} -374 200 0 0 {name=p6 lab=paddr[11]}
C {devices/ipin.sym} -374 240 0 0 {name=p7 lab=paddr[10]}
C {devices/ipin.sym} -374 280 0 0 {name=p8 lab=paddr[9]}
C {devices/ipin.sym} -374 320 0 0 {name=p9 lab=paddr[8]}
C {devices/ipin.sym} -374 360 0 0 {name=p10 lab=paddr[7]}
C {devices/ipin.sym} -374 400 0 0 {name=p11 lab=paddr[6]}
C {devices/ipin.sym} -374 440 0 0 {name=p12 lab=paddr[5]}
C {devices/ipin.sym} -374 480 0 0 {name=p13 lab=paddr[4]}
C {devices/ipin.sym} -374 520 0 0 {name=p14 lab=paddr[3]}
C {devices/ipin.sym} -374 560 0 0 {name=p15 lab=paddr[2]}
C {devices/ipin.sym} -374 600 0 0 {name=p16 lab=paddr[1]}
C {devices/ipin.sym} -374 640 0 0 {name=p17 lab=paddr[0]}
C {devices/ipin.sym} -374 680 0 0 {name=p18 lab=pwdata[31]}
C {devices/ipin.sym} -374 720 0 0 {name=p19 lab=pwdata[30]}
C {devices/ipin.sym} -374 760 0 0 {name=p20 lab=pwdata[29]}
C {devices/ipin.sym} -374 800 0 0 {name=p21 lab=pwdata[28]}
C {devices/ipin.sym} -374 840 0 0 {name=p22 lab=pwdata[27]}
C {devices/ipin.sym} -374 880 0 0 {name=p23 lab=pwdata[26]}
C {devices/ipin.sym} -374 920 0 0 {name=p24 lab=pwdata[25]}
C {devices/ipin.sym} -374 960 0 0 {name=p25 lab=pwdata[24]}
C {devices/ipin.sym} -374 1000 0 0 {name=p26 lab=pwdata[23]}
C {devices/ipin.sym} -374 1040 0 0 {name=p27 lab=pwdata[22]}
C {devices/ipin.sym} -374 1080 0 0 {name=p28 lab=pwdata[21]}
C {devices/ipin.sym} -374 1120 0 0 {name=p29 lab=pwdata[20]}
C {devices/ipin.sym} -374 1160 0 0 {name=p30 lab=pwdata[19]}
C {devices/ipin.sym} -374 1200 0 0 {name=p31 lab=pwdata[18]}
C {devices/ipin.sym} -374 1240 0 0 {name=p32 lab=pwdata[17]}
C {devices/ipin.sym} -374 1280 0 0 {name=p33 lab=pwdata[16]}
C {devices/ipin.sym} -374 1320 0 0 {name=p34 lab=pwdata[15]}
C {devices/ipin.sym} -374 1360 0 0 {name=p35 lab=pwdata[14]}
C {devices/ipin.sym} -374 1400 0 0 {name=p36 lab=pwdata[13]}
C {devices/ipin.sym} -374 1440 0 0 {name=p37 lab=pwdata[12]}
C {devices/ipin.sym} -374 1480 0 0 {name=p38 lab=pwdata[11]}
C {devices/ipin.sym} -374 1520 0 0 {name=p39 lab=pwdata[10]}
C {devices/ipin.sym} -374 1560 0 0 {name=p40 lab=pwdata[9]}
C {devices/ipin.sym} -374 1600 0 0 {name=p41 lab=pwdata[8]}
C {devices/ipin.sym} -374 1640 0 0 {name=p42 lab=pwdata[7]}
C {devices/ipin.sym} -374 1680 0 0 {name=p43 lab=pwdata[6]}
C {devices/ipin.sym} -374 1720 0 0 {name=p44 lab=pwdata[5]}
C {devices/ipin.sym} -374 1760 0 0 {name=p45 lab=pwdata[4]}
C {devices/ipin.sym} -374 1800 0 0 {name=p46 lab=pwdata[3]}
C {devices/ipin.sym} -374 1840 0 0 {name=p47 lab=pwdata[2]}
C {devices/ipin.sym} -374 1880 0 0 {name=p48 lab=pwdata[1]}
C {devices/ipin.sym} -374 1920 0 0 {name=p49 lab=pwdata[0]}
C {devices/opin.sym} 19060 0 0 0 {name=p50 lab=prdata[31]}
C {devices/opin.sym} 19060 40 0 0 {name=p51 lab=prdata[30]}
C {devices/opin.sym} 19060 80 0 0 {name=p52 lab=prdata[29]}
C {devices/opin.sym} 19060 120 0 0 {name=p53 lab=prdata[28]}
C {devices/opin.sym} 19060 160 0 0 {name=p54 lab=prdata[27]}
C {devices/opin.sym} 19060 200 0 0 {name=p55 lab=prdata[26]}
C {devices/opin.sym} 19060 240 0 0 {name=p56 lab=prdata[25]}
C {devices/opin.sym} 19060 280 0 0 {name=p57 lab=prdata[24]}
C {devices/opin.sym} 19060 320 0 0 {name=p58 lab=prdata[23]}
C {devices/opin.sym} 19060 360 0 0 {name=p59 lab=prdata[22]}
C {devices/opin.sym} 19060 400 0 0 {name=p60 lab=prdata[21]}
C {devices/opin.sym} 19060 440 0 0 {name=p61 lab=prdata[20]}
C {devices/opin.sym} 19060 480 0 0 {name=p62 lab=prdata[19]}
C {devices/opin.sym} 19060 520 0 0 {name=p63 lab=prdata[18]}
C {devices/opin.sym} 19060 560 0 0 {name=p64 lab=prdata[17]}
C {devices/opin.sym} 19060 600 0 0 {name=p65 lab=prdata[16]}
C {devices/opin.sym} 19060 640 0 0 {name=p66 lab=prdata[15]}
C {devices/opin.sym} 19060 680 0 0 {name=p67 lab=prdata[14]}
C {devices/opin.sym} 19060 720 0 0 {name=p68 lab=prdata[13]}
C {devices/opin.sym} 19060 760 0 0 {name=p69 lab=prdata[12]}
C {devices/opin.sym} 19060 800 0 0 {name=p70 lab=prdata[11]}
C {devices/opin.sym} 19060 840 0 0 {name=p71 lab=prdata[10]}
C {devices/opin.sym} 19060 880 0 0 {name=p72 lab=prdata[9]}
C {devices/opin.sym} 19060 920 0 0 {name=p73 lab=prdata[8]}
C {devices/opin.sym} 19060 960 0 0 {name=p74 lab=prdata[7]}
C {devices/opin.sym} 19060 1000 0 0 {name=p75 lab=prdata[6]}
C {devices/opin.sym} 19060 1040 0 0 {name=p76 lab=prdata[5]}
C {devices/opin.sym} 19060 1080 0 0 {name=p77 lab=prdata[4]}
C {devices/opin.sym} 19060 1120 0 0 {name=p78 lab=prdata[3]}
C {devices/opin.sym} 19060 1160 0 0 {name=p79 lab=prdata[2]}
C {devices/opin.sym} 19060 1200 0 0 {name=p80 lab=prdata[1]}
C {devices/opin.sym} 19060 1240 0 0 {name=p81 lab=prdata[0]}
C {devices/opin.sym} 19060 1280 0 0 {name=p82 lab=pready}
C {devices/opin.sym} 19060 1320 0 0 {name=p83 lab=pslverr}
C {devices/opin.sym} 19060 1360 0 0 {name=p84 lab=irq}
C {devices/opin.sym} 19060 1400 0 0 {name=p85 lab=txd}
C {devices/ipin.sym} -374 1960 0 0 {name=p86 lab=rxd}
C {devices/iopin.sym} 19060 1440 0 0 {name=p87 lab=VPWR}
C {devices/iopin.sym} 19060 1480 0 0 {name=p88 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 274 30 0 0 {name=x_1453_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 814 30 0 0 {name=x_1454_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1354 30 0 0 {name=x_1455_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1894 30 0 0 {name=x_1456_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2434 30 0 0 {name=x_1457_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2974 30 0 0 {name=x_1458_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3514 30 0 0 {name=x_1459_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4054 30 0 0 {name=x_1460_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4594 30 0 0 {name=x_1461_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5134 30 0 0 {name=x_1462_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5674 30 0 0 {name=x_1463_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6214 30 0 0 {name=x_1464_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6754 30 0 0 {name=x_1465_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7294 30 0 0 {name=x_1466_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7834 30 0 0 {name=x_1467_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8374 30 0 0 {name=x_1468_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8914 30 0 0 {name=x_1469_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9454 30 0 0 {name=x_1470_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9994 30 0 0 {name=x_1471_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10534 30 0 0 {name=x_1472_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 11074 30 0 0 {name=x_1473_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 11614 30 0 0 {name=x_1474_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 12154 30 0 0 {name=x_1475_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 12694 30 0 0 {name=x_1476_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 13234 30 0 0 {name=x_1477_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 13774 30 0 0 {name=x_1478_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 14314 30 0 0 {name=x_1479_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 14854 30 0 0 {name=x_1480_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 15394 30 0 0 {name=x_1481_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 15934 30 0 0 {name=x_1482_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 16474 30 0 0 {name=x_1483_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 17014 30 0 0 {name=x_1484_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 17554 30 0 0 {name=x_1485_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 18094 30 0 0 {name=x_1486_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 18634 30 0 0 {name=x_1487_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 274 170 0 0 {name=x_1488_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 814 170 0 0 {name=x_1489_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1354 170 0 0 {name=x_1490_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1894 170 0 0 {name=x_1491_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2434 170 0 0 {name=x_1492_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2974 170 0 0 {name=x_1493_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3514 170 0 0 {name=x_1494_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4054 170 0 0 {name=x_1495_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4594 170 0 0 {name=x_1496_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5134 170 0 0 {name=x_1497_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5674 170 0 0 {name=x_1498_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6214 170 0 0 {name=x_1499_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6754 170 0 0 {name=x_1500_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7294 170 0 0 {name=x_1501_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7834 170 0 0 {name=x_1502_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8374 170 0 0 {name=x_1503_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8914 170 0 0 {name=x_1504_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9454 170 0 0 {name=x_1505_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9994 170 0 0 {name=x_1506_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10534 170 0 0 {name=x_1507_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 11074 170 0 0 {name=x_1508_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 11614 170 0 0 {name=x_1509_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 12154 170 0 0 {name=x_1510_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 12694 170 0 0 {name=x_1511_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 13234 170 0 0 {name=x_1514_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 13774 170 0 0 {name=x_1516_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 14314 170 0 0 {name=x_1519_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 14854 170 0 0 {name=x_1520_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 15394 170 0 0 {name=x_1521_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 15934 170 0 0 {name=x_1522_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 16474 170 0 0 {name=x_1523_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 17014 170 0 0 {name=x_1524_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 17554 170 0 0 {name=x_1525_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 18094 170 0 0 {name=x_1526_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 18634 170 0 0 {name=x_1527_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 274 310 0 0 {name=x_1528_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 814 310 0 0 {name=x_1529_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1354 310 0 0 {name=x_1530_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1894 310 0 0 {name=x_1531_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2434 310 0 0 {name=x_1532_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2974 310 0 0 {name=x_1534_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3514 310 0 0 {name=x_1535_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4054 310 0 0 {name=x_1536_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4594 310 0 0 {name=x_1537_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5134 310 0 0 {name=x_1538_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5674 310 0 0 {name=x_1539_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6214 310 0 0 {name=x_1540_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6754 310 0 0 {name=x_1541_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7294 310 0 0 {name=x_1542_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7834 310 0 0 {name=x_1543_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8374 310 0 0 {name=x_1544_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8914 310 0 0 {name=x_1545_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9454 310 0 0 {name=x_1546_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9994 310 0 0 {name=x_1547_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10534 310 0 0 {name=x_1548_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 11074 310 0 0 {name=x_1549_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 11614 310 0 0 {name=x_1550_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 12154 310 0 0 {name=x_1551_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 12694 310 0 0 {name=x_1552_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 13234 310 0 0 {name=x_1553_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 13774 310 0 0 {name=x_1556_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 14314 310 0 0 {name=x_1557_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 14854 310 0 0 {name=x_1558_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 15394 310 0 0 {name=x_1559_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 15934 310 0 0 {name=x_1512_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 16474 310 0 0 {name=x_1513_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 17014 310 0 0 {name=x_1515_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 17554 310 0 0 {name=x_1517_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 18094 310 0 0 {name=x_1518_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 18634 310 0 0 {name=x_1533_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 274 450 0 0 {name=x_1554_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 814 450 0 0 {name=x_1555_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 1354 450 0 0 {name=x_1560_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 1894 450 0 0 {name=x_1561_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 2434 450 0 0 {name=x_1562_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 2974 450 0 0 {name=x_1563_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 3514 450 0 0 {name=x_1564_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 4054 450 0 0 {name=x_1565_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 4594 450 0 0 {name=x_1566_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 5134 450 0 0 {name=x_1567_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 5674 450 0 0 {name=x_1568_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6214 440 0 0 {name=x_1330_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6754 440 0 0 {name=x_1331_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7294 440 0 0 {name=x_1332_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7834 440 0 0 {name=x_1333_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8374 440 0 0 {name=x_1334_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8914 440 0 0 {name=x_1335_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9454 440 0 0 {name=x_1336_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9994 440 0 0 {name=x_1337_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10534 440 0 0 {name=x_1338_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11074 440 0 0 {name=x_1339_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11614 440 0 0 {name=x_1340_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12154 440 0 0 {name=x_1341_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12694 440 0 0 {name=x_1342_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13234 440 0 0 {name=x_1343_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13774 440 0 0 {name=x_1344_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14314 440 0 0 {name=x_1345_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14854 440 0 0 {name=x_1346_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15394 440 0 0 {name=x_1347_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15934 440 0 0 {name=x_1348_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 16474 440 0 0 {name=x_1349_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 17014 440 0 0 {name=x_1350_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 17554 440 0 0 {name=x_1351_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 18094 440 0 0 {name=x_1352_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 18634 440 0 0 {name=x_1353_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 274 580 0 0 {name=x_1354_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 814 580 0 0 {name=x_1355_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1354 580 0 0 {name=x_1356_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1894 580 0 0 {name=x_1357_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2434 580 0 0 {name=x_1358_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2974 580 0 0 {name=x_1359_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3514 580 0 0 {name=x_1360_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4054 580 0 0 {name=x_1361_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4594 580 0 0 {name=x_1362_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5134 580 0 0 {name=x_1363_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5674 580 0 0 {name=x_1364_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6214 580 0 0 {name=x_1365_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6754 580 0 0 {name=x_1366_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7294 580 0 0 {name=x_1367_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7834 580 0 0 {name=x_1368_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8374 580 0 0 {name=x_1369_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8914 580 0 0 {name=x_1370_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9454 580 0 0 {name=x_1371_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9994 580 0 0 {name=x_1372_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10534 580 0 0 {name=x_1373_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11074 580 0 0 {name=x_1374_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11614 580 0 0 {name=x_1375_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12154 580 0 0 {name=x_1376_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12694 580 0 0 {name=x_1377_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13234 580 0 0 {name=x_1378_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13774 580 0 0 {name=x_1379_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14314 580 0 0 {name=x_1380_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14854 580 0 0 {name=x_1381_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15394 580 0 0 {name=x_1382_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15934 580 0 0 {name=x_1383_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 16474 580 0 0 {name=x_1384_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 17014 580 0 0 {name=x_1385_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 17554 580 0 0 {name=x_1386_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 18094 580 0 0 {name=x_1387_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 18634 580 0 0 {name=x_1388_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 274 720 0 0 {name=x_1389_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 814 720 0 0 {name=x_1390_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1354 720 0 0 {name=x_1391_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1894 720 0 0 {name=x_1392_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2434 720 0 0 {name=x_1393_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2974 720 0 0 {name=x_1394_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3514 720 0 0 {name=x_1395_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4054 720 0 0 {name=x_1396_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4594 720 0 0 {name=x_1397_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5134 720 0 0 {name=x_1398_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5674 720 0 0 {name=x_1399_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6214 720 0 0 {name=x_1400_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6754 720 0 0 {name=x_1401_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7294 720 0 0 {name=x_1402_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7834 720 0 0 {name=x_1403_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8374 720 0 0 {name=x_1404_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8914 720 0 0 {name=x_1405_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9454 720 0 0 {name=x_1406_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9994 720 0 0 {name=x_1407_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10534 720 0 0 {name=x_1408_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11074 720 0 0 {name=x_1409_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11614 720 0 0 {name=x_1410_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12154 720 0 0 {name=x_1411_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12694 720 0 0 {name=x_1412_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13234 720 0 0 {name=x_1413_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13774 720 0 0 {name=x_1414_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14314 720 0 0 {name=x_1415_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14854 720 0 0 {name=x_1416_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15394 720 0 0 {name=x_1417_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15934 720 0 0 {name=x_1418_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 16474 720 0 0 {name=x_1419_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 17014 720 0 0 {name=x_1420_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 17554 720 0 0 {name=x_1421_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 18094 720 0 0 {name=x_1422_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 18634 720 0 0 {name=x_1423_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 274 860 0 0 {name=x_1424_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 814 860 0 0 {name=x_1425_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1354 860 0 0 {name=x_1426_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1894 860 0 0 {name=x_1427_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2434 860 0 0 {name=x_1428_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2974 860 0 0 {name=x_1429_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3514 860 0 0 {name=x_1430_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4054 860 0 0 {name=x_1431_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4594 860 0 0 {name=x_1432_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5134 860 0 0 {name=x_1433_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5674 860 0 0 {name=x_1434_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6214 860 0 0 {name=x_1435_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6754 860 0 0 {name=x_1436_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7294 860 0 0 {name=x_1437_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7834 860 0 0 {name=x_1438_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8374 860 0 0 {name=x_1439_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8914 860 0 0 {name=x_1440_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9454 860 0 0 {name=x_1441_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9994 860 0 0 {name=x_1442_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10534 860 0 0 {name=x_1443_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11074 860 0 0 {name=x_1444_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11614 860 0 0 {name=x_1445_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12154 860 0 0 {name=x_1446_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12694 860 0 0 {name=x_1447_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13234 860 0 0 {name=x_1448_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13774 860 0 0 {name=x_1449_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14314 860 0 0 {name=x_1450_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14854 860 0 0 {name=x_1451_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15394 860 0 0 {name=x_1452_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15934 860 0 0 {name=x_1569_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 16474 860 0 0 {name=x_1570_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 17014 860 0 0 {name=x_1571_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 17554 860 0 0 {name=x_1572_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 18094 860 0 0 {name=x_1573_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 194 1170 0 0 {name=xdig_apb_uart VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 734 1170 0 0 {name=xdig_apb_uart_116 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 1274 1170 0 0 {name=xdig_apb_uart_117 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 1814 1170 0 0 {name=xdig_apb_uart_118 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 2354 1170 0 0 {name=xdig_apb_uart_119 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 2894 1170 0 0 {name=xdig_apb_uart_120 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 3434 1170 0 0 {name=xdig_apb_uart_121 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 3974 1170 0 0 {name=xdig_apb_uart_122 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 4514 1170 0 0 {name=xdig_apb_uart_123 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 5054 1170 0 0 {name=xdig_apb_uart_124 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 5594 1170 0 0 {name=xdig_apb_uart_125 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 6134 1170 0 0 {name=xdig_apb_uart_126 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 6674 1170 0 0 {name=xdig_apb_uart_127 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 7214 1170 0 0 {name=xdig_apb_uart_128 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 7754 1170 0 0 {name=xdig_apb_uart_129 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 8294 1170 0 0 {name=xdig_apb_uart_130 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 8834 1170 0 0 {name=xdig_apb_uart_131 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 9374 1170 0 0 {name=xdig_apb_uart_132 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 224 1460 0 0 {name=xload_slew92 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 764 1460 0 0 {name=xload_slew107 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1304 1460 0 0 {name=xload_slew109 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1844 1460 0 0 {name=xload_slew113 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 2384 1460 0 0 {name=xwire67 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 2924 1460 0 0 {name=xload_slew88 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 3464 1460 0 0 {name=xload_slew90 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 4004 1460 0 0 {name=xload_slew96 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 4544 1460 0 0 {name=xload_slew99 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 5084 1460 0 0 {name=xload_slew103 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 5624 1460 0 0 {name=xload_slew105 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 6164 1460 0 0 {name=xload_slew111 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 6704 1460 0 0 {name=xmax_cap55 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 7244 1460 0 0 {name=xmax_cap60 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7784 1460 0 0 {name=xfanout52 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8324 1460 0 0 {name=xfanout54 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8864 1460 0 0 {name=xfanout63 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9404 1460 0 0 {name=xfanout64 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9944 1460 0 0 {name=xfanout71 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 10484 1460 0 0 {name=xfanout76 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 11024 1460 0 0 {name=xfanout77 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 11564 1460 0 0 {name=xfanout78 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 12104 1460 0 0 {name=xfanout79 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 12644 1460 0 0 {name=xfanout81 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 13184 1460 0 0 {name=xfanout82 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 13724 1460 0 0 {name=xfanout83 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 14264 1460 0 0 {name=xfanout84 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 14804 1460 0 0 {name=xfanout85 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 15344 1460 0 0 {name=xfanout86 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 15884 1460 0 0 {name=xfanout114 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 16424 1460 0 0 {name=xfanout115 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 16964 1460 0 0 {name=xinput21 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 17504 1460 0 0 {name=xinput22 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 18044 1460 0 0 {name=xinput23 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 18584 1460 0 0 {name=xinput24 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 224 1580 0 0 {name=xinput25 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 764 1580 0 0 {name=xload_slew94 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1304 1580 0 0 {name=xmax_cap56 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1844 1580 0 0 {name=xmax_cap57 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2384 1580 0 0 {name=xmax_cap58 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2924 1580 0 0 {name=xmax_cap59 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3464 1580 0 0 {name=xmax_cap61 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4004 1580 0 0 {name=xmax_cap62 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4544 1580 0 0 {name=xoutput32 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5084 1580 0 0 {name=xoutput33 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5624 1580 0 0 {name=xoutput34 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6164 1580 0 0 {name=xoutput35 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6704 1580 0 0 {name=xoutput36 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7244 1580 0 0 {name=xoutput37 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7784 1580 0 0 {name=xoutput38 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8324 1580 0 0 {name=xoutput39 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8864 1580 0 0 {name=xoutput40 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9404 1580 0 0 {name=xoutput41 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9944 1580 0 0 {name=xoutput42 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 10484 1580 0 0 {name=xoutput43 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 11024 1580 0 0 {name=xoutput44 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 11564 1580 0 0 {name=xoutput45 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 12104 1580 0 0 {name=xoutput46 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 12644 1580 0 0 {name=xoutput47 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 13184 1580 0 0 {name=xoutput48 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 13724 1580 0 0 {name=xoutput49 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 14264 1580 0 0 {name=xwire73 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 14804 1580 0 0 {name=xclkbuf_leaf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 15344 1580 0 0 {name=xclkbuf_leaf_1_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 15884 1580 0 0 {name=xclkbuf_leaf_2_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 16424 1580 0 0 {name=xclkbuf_leaf_3_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 16964 1580 0 0 {name=xclkbuf_leaf_4_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 17504 1580 0 0 {name=xclkbuf_leaf_5_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 18044 1580 0 0 {name=xclkbuf_leaf_6_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 18584 1580 0 0 {name=xclkbuf_leaf_7_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 224 1700 0 0 {name=xclkbuf_leaf_8_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 764 1700 0 0 {name=xclkbuf_leaf_9_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 1304 1700 0 0 {name=xclkbuf_leaf_10_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 1844 1700 0 0 {name=xclkbuf_leaf_11_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 2384 1700 0 0 {name=xclkbuf_leaf_12_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 2924 1700 0 0 {name=xclkbuf_leaf_13_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 3464 1700 0 0 {name=xclkbuf_leaf_14_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 4004 1700 0 0 {name=xclkbuf_leaf_15_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 4544 1700 0 0 {name=xclkbuf_leaf_16_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 5084 1700 0 0 {name=xclkbuf_leaf_17_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 5624 1700 0 0 {name=xclkbuf_leaf_18_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 6164 1700 0 0 {name=xclkbuf_leaf_19_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 6704 1700 0 0 {name=xclkbuf_leaf_20_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 7244 1700 0 0 {name=xclkbuf_leaf_21_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 7784 1700 0 0 {name=xclkbuf_leaf_22_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 8324 1700 0 0 {name=xclkbuf_leaf_23_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 8864 1700 0 0 {name=xclkbuf_leaf_24_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 9404 1700 0 0 {name=xclkload0 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 9944 1700 0 0 {name=xclkload1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 10484 1700 0 0 {name=xclkload2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 11024 1700 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 11564 1700 0 0 {name=xclkbuf_2_0__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 12104 1700 0 0 {name=xclkbuf_2_1__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 12644 1700 0 0 {name=xclkbuf_2_2__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 13184 1700 0 0 {name=xclkbuf_2_3__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkinv_4.sym} 13724 1700 0 0 {name=xclkload3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14264 1700 0 0 {name=xfanout50 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14804 1700 0 0 {name=xfanout51 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15344 1700 0 0 {name=xfanout53 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15884 1700 0 0 {name=xfanout72 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16424 1700 0 0 {name=xfanout80 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16964 1700 0 0 {name=xfanout87 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17504 1700 0 0 {name=xfanout89 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18044 1700 0 0 {name=xfanout91 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18584 1700 0 0 {name=xfanout93 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 224 1820 0 0 {name=xfanout95 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 764 1820 0 0 {name=xfanout97 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1304 1820 0 0 {name=xfanout98 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1844 1820 0 0 {name=xfanout100 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2384 1820 0 0 {name=xfanout101 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2924 1820 0 0 {name=xfanout102 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3464 1820 0 0 {name=xfanout104 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4004 1820 0 0 {name=xfanout106 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4544 1820 0 0 {name=xfanout108 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5084 1820 0 0 {name=xfanout110 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5624 1820 0 0 {name=xfanout112 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6164 1820 0 0 {name=xhold133 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6704 1820 0 0 {name=xhold134 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7244 1820 0 0 {name=xhold135 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7784 1820 0 0 {name=xhold136 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8324 1820 0 0 {name=xhold137 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8864 1820 0 0 {name=xhold138 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9404 1820 0 0 {name=xhold139 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9944 1820 0 0 {name=xhold140 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10484 1820 0 0 {name=xhold141 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11024 1820 0 0 {name=xhold142 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11564 1820 0 0 {name=xhold143 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12104 1820 0 0 {name=xhold144 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12644 1820 0 0 {name=xhold145 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13184 1820 0 0 {name=xhold146 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13724 1820 0 0 {name=xhold147 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14264 1820 0 0 {name=xhold148 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14804 1820 0 0 {name=xhold149 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15344 1820 0 0 {name=xhold150 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15884 1820 0 0 {name=xhold151 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16424 1820 0 0 {name=xhold152 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16964 1820 0 0 {name=xhold153 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17504 1820 0 0 {name=xhold154 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18044 1820 0 0 {name=xhold155 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18584 1820 0 0 {name=xhold156 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 224 1940 0 0 {name=xhold157 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 764 1940 0 0 {name=xhold158 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1304 1940 0 0 {name=xhold159 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1844 1940 0 0 {name=xhold160 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2384 1940 0 0 {name=xhold161 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2924 1940 0 0 {name=xhold162 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3464 1940 0 0 {name=xhold163 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4004 1940 0 0 {name=xhold164 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4544 1940 0 0 {name=xhold165 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5084 1940 0 0 {name=xhold166 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5624 1940 0 0 {name=xhold167 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6164 1940 0 0 {name=xhold168 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6704 1940 0 0 {name=xhold169 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7244 1940 0 0 {name=xhold170 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7784 1940 0 0 {name=xhold171 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8324 1940 0 0 {name=xhold172 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8864 1940 0 0 {name=xhold173 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9404 1940 0 0 {name=xhold174 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9944 1940 0 0 {name=xhold175 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10484 1940 0 0 {name=xhold176 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11024 1940 0 0 {name=xhold177 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11564 1940 0 0 {name=xhold178 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12104 1940 0 0 {name=xhold179 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12644 1940 0 0 {name=xhold180 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13184 1940 0 0 {name=xhold181 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13724 1940 0 0 {name=xhold182 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14264 1940 0 0 {name=xhold183 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14804 1940 0 0 {name=xhold184 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15344 1940 0 0 {name=xhold185 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15884 1940 0 0 {name=xhold186 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16424 1940 0 0 {name=xhold187 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16964 1940 0 0 {name=xhold188 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17504 1940 0 0 {name=xhold189 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18044 1940 0 0 {name=xhold190 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18584 1940 0 0 {name=xhold191 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 224 2060 0 0 {name=xhold192 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 764 2060 0 0 {name=xhold193 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1304 2060 0 0 {name=xhold194 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1844 2060 0 0 {name=xhold195 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2384 2060 0 0 {name=xhold196 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2924 2060 0 0 {name=xhold197 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3464 2060 0 0 {name=xhold198 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4004 2060 0 0 {name=xhold199 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4544 2060 0 0 {name=xhold200 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5084 2060 0 0 {name=xhold201 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5624 2060 0 0 {name=xhold202 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6164 2060 0 0 {name=xhold203 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6704 2060 0 0 {name=xhold204 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7244 2060 0 0 {name=xhold205 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7784 2060 0 0 {name=xhold206 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8324 2060 0 0 {name=xhold207 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8864 2060 0 0 {name=xhold208 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9404 2060 0 0 {name=xhold209 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9944 2060 0 0 {name=xhold210 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10484 2060 0 0 {name=xhold211 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11024 2060 0 0 {name=xhold212 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11564 2060 0 0 {name=xhold213 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12104 2060 0 0 {name=xhold214 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12644 2060 0 0 {name=xhold215 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13184 2060 0 0 {name=xhold216 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13724 2060 0 0 {name=xhold217 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14264 2060 0 0 {name=xhold218 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14804 2060 0 0 {name=xhold219 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15344 2060 0 0 {name=xhold220 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15884 2060 0 0 {name=xhold221 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16424 2060 0 0 {name=xhold222 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16964 2060 0 0 {name=xhold223 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17504 2060 0 0 {name=xhold224 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18044 2060 0 0 {name=xhold225 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18584 2060 0 0 {name=xhold226 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 224 2180 0 0 {name=xhold227 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 764 2180 0 0 {name=xhold228 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1304 2180 0 0 {name=xhold229 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1844 2180 0 0 {name=xhold230 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2384 2180 0 0 {name=xhold231 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2924 2180 0 0 {name=xhold232 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3464 2180 0 0 {name=xhold233 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4004 2180 0 0 {name=xhold234 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4544 2180 0 0 {name=xhold235 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5084 2180 0 0 {name=xhold236 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5624 2180 0 0 {name=xhold237 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6164 2180 0 0 {name=xhold238 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6704 2180 0 0 {name=xhold239 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7244 2180 0 0 {name=xhold240 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7784 2180 0 0 {name=xhold241 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8324 2180 0 0 {name=xhold242 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8864 2180 0 0 {name=xhold243 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9404 2180 0 0 {name=xhold244 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9944 2180 0 0 {name=xhold245 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10484 2180 0 0 {name=xhold246 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11024 2180 0 0 {name=xhold247 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11564 2180 0 0 {name=xhold248 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12104 2180 0 0 {name=xhold249 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12644 2180 0 0 {name=xhold250 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13184 2180 0 0 {name=xhold251 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13724 2180 0 0 {name=xhold252 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14264 2180 0 0 {name=xhold253 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14804 2180 0 0 {name=xhold254 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15344 2180 0 0 {name=xhold255 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15884 2180 0 0 {name=xhold256 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16424 2180 0 0 {name=xhold257 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16964 2180 0 0 {name=xhold258 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17504 2180 0 0 {name=xhold259 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18044 2180 0 0 {name=xhold260 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18584 2180 0 0 {name=xhold261 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 224 2300 0 0 {name=xhold262 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 764 2300 0 0 {name=xhold263 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1304 2300 0 0 {name=xhold264 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1844 2300 0 0 {name=xhold265 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2384 2300 0 0 {name=xhold266 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2924 2300 0 0 {name=xhold267 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3464 2300 0 0 {name=xhold268 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4004 2300 0 0 {name=xhold269 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4544 2300 0 0 {name=xhold270 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5084 2300 0 0 {name=xhold271 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5624 2300 0 0 {name=xhold272 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6164 2300 0 0 {name=xhold273 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6704 2300 0 0 {name=xhold274 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7244 2300 0 0 {name=xhold275 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7784 2300 0 0 {name=xhold276 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8324 2300 0 0 {name=xhold277 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8864 2300 0 0 {name=xhold278 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9404 2300 0 0 {name=xhold279 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9944 2300 0 0 {name=xhold280 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10484 2300 0 0 {name=xhold281 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11024 2300 0 0 {name=xhold282 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11564 2300 0 0 {name=xhold283 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12104 2300 0 0 {name=xhold284 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12644 2300 0 0 {name=xhold285 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13184 2300 0 0 {name=xhold286 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13724 2300 0 0 {name=xhold287 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14264 2300 0 0 {name=xhold288 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14804 2300 0 0 {name=xhold289 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15344 2300 0 0 {name=xhold290 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15884 2300 0 0 {name=xhold291 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16424 2300 0 0 {name=xhold292 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16964 2300 0 0 {name=xhold293 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17504 2300 0 0 {name=xhold294 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18044 2300 0 0 {name=xhold295 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18584 2300 0 0 {name=xhold296 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 224 2420 0 0 {name=xhold297 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 764 2420 0 0 {name=xhold298 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1304 2420 0 0 {name=xhold299 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1844 2420 0 0 {name=xhold300 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2384 2420 0 0 {name=xhold301 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2924 2420 0 0 {name=xhold302 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3464 2420 0 0 {name=xhold303 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4004 2420 0 0 {name=xhold304 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4544 2420 0 0 {name=xhold305 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5084 2420 0 0 {name=xhold306 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5624 2420 0 0 {name=xhold307 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6164 2420 0 0 {name=xhold308 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6704 2420 0 0 {name=xhold309 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7244 2420 0 0 {name=xhold310 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7784 2420 0 0 {name=xhold311 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8324 2420 0 0 {name=xhold312 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8864 2420 0 0 {name=xhold313 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9404 2420 0 0 {name=xhold314 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9944 2420 0 0 {name=xhold315 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10484 2420 0 0 {name=xhold316 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11024 2420 0 0 {name=xhold317 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11564 2420 0 0 {name=xhold318 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12104 2420 0 0 {name=xhold319 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12644 2420 0 0 {name=xhold320 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13184 2420 0 0 {name=xhold321 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13724 2420 0 0 {name=xhold322 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14264 2420 0 0 {name=xhold323 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14804 2420 0 0 {name=xhold324 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15344 2420 0 0 {name=xhold325 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15884 2420 0 0 {name=xhold326 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16424 2420 0 0 {name=xhold327 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16964 2420 0 0 {name=xhold328 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17504 2420 0 0 {name=xhold329 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18044 2420 0 0 {name=xhold330 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18584 2420 0 0 {name=xhold331 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 224 2540 0 0 {name=xhold332 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 764 2540 0 0 {name=xhold333 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1304 2540 0 0 {name=xhold334 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1844 2540 0 0 {name=xhold335 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2384 2540 0 0 {name=xhold336 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2924 2540 0 0 {name=xhold337 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3464 2540 0 0 {name=xhold338 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4004 2540 0 0 {name=xhold339 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4544 2540 0 0 {name=xhold340 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5084 2540 0 0 {name=xhold341 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5624 2540 0 0 {name=xhold342 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6164 2540 0 0 {name=xhold343 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6704 2540 0 0 {name=xhold344 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7244 2540 0 0 {name=xhold345 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7784 2540 0 0 {name=xhold346 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8324 2540 0 0 {name=xhold347 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8864 2540 0 0 {name=xhold348 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9404 2540 0 0 {name=xhold349 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9944 2540 0 0 {name=xhold350 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10484 2540 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11024 2540 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11564 2540 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12104 2540 0 0 {name=xinput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12644 2540 0 0 {name=xinput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13184 2540 0 0 {name=xinput6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13724 2540 0 0 {name=xinput7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14264 2540 0 0 {name=xinput8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14804 2540 0 0 {name=xinput9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15344 2540 0 0 {name=xinput10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15884 2540 0 0 {name=xinput11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16424 2540 0 0 {name=xinput12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16964 2540 0 0 {name=xinput13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17504 2540 0 0 {name=xinput14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18044 2540 0 0 {name=xinput15 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 18584 2540 0 0 {name=xinput16 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 224 2660 0 0 {name=xinput17 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 764 2660 0 0 {name=xinput18 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1304 2660 0 0 {name=xinput19 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1844 2660 0 0 {name=xinput20 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2384 2660 0 0 {name=xinput26 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2924 2660 0 0 {name=xinput27 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3464 2660 0 0 {name=xinput28 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4004 2660 0 0 {name=xinput29 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4544 2660 0 0 {name=xinput30 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5084 2660 0 0 {name=xinput31 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5624 2660 0 0 {name=xmax_cap70 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6164 2660 0 0 {name=xmax_cap351 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6704 2660 0 0 {name=xwire68 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7244 2660 0 0 {name=xwire69 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlymetal6s2s_1.sym} 7784 2660 0 0 {name=xmax_cap65 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlymetal6s2s_1.sym} 8324 2660 0 0 {name=xmax_cap74 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlymetal6s2s_1.sym} 8864 2660 0 0 {name=xmax_cap75 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlymetal6s2s_1.sym} 9404 2660 0 0 {name=xwire66 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 264 2990 0 0 {name=x_0766_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 804 2990 0 0 {name=x_1171_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 1344 2990 0 0 {name=x_1188_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21bo_2.sym} 1884 2970 0 0 {name=x_0941_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21bo_2.sym} 2424 2970 0 0 {name=x_1113_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21boi_2.sym} 2964 2970 0 0 {name=x_1107_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21boi_2.sym} 3504 2970 0 0 {name=x_1110_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 4044 2970 0 0 {name=x_0753_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 4584 2970 0 0 {name=x_0839_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 5124 2970 0 0 {name=x_0867_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 5664 2970 0 0 {name=x_0884_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 6204 2970 0 0 {name=x_0922_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 6744 2970 0 0 {name=x_1099_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 7284 2970 0 0 {name=x_1101_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 7824 2970 0 0 {name=x_1123_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 8364 2970 0 0 {name=x_1138_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 8904 2970 0 0 {name=x_1139_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 9444 2970 0 0 {name=x_1176_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 9984 2970 0 0 {name=x_1189_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 10524 2970 0 0 {name=x_1241_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 11064 2970 0 0 {name=x_0719_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 11604 2970 0 0 {name=x_0733_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 12144 2970 0 0 {name=x_0809_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 12684 2970 0 0 {name=x_1108_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 13224 2970 0 0 {name=x_1122_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 13764 2970 0 0 {name=x_1181_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 14304 2970 0 0 {name=x_1201_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 14844 2990 0 0 {name=x_0706_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 15384 2990 0 0 {name=x_0735_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 15924 2990 0 0 {name=x_0778_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 16464 2990 0 0 {name=x_0786_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 17004 2990 0 0 {name=x_0831_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 17544 2990 0 0 {name=x_0833_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 18084 2990 0 0 {name=x_0893_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 18624 2990 0 0 {name=x_0895_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 264 3290 0 0 {name=x_0900_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 804 3290 0 0 {name=x_0905_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 1344 3290 0 0 {name=x_0921_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 1884 3290 0 0 {name=x_0931_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2424 3290 0 0 {name=x_1206_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2964 3290 0 0 {name=x_1271_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 3504 3290 0 0 {name=x_0760_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 4044 3290 0 0 {name=x_0761_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 4584 3290 0 0 {name=x_0764_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 5124 3290 0 0 {name=x_0889_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 5664 3290 0 0 {name=x_1104_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 6204 3290 0 0 {name=x_1157_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 6744 3290 0 0 {name=x_1160_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 7284 3290 0 0 {name=x_1163_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 7824 3290 0 0 {name=x_1166_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 8364 3290 0 0 {name=x_1169_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 8904 3290 0 0 {name=x_1211_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 9444 3290 0 0 {name=x_1232_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 9984 3290 0 0 {name=x_1237_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 10524 3310 0 0 {name=x_0729_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 11064 3310 0 0 {name=x_1098_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 11604 3310 0 0 {name=x_1100_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 12144 3310 0 0 {name=x_1102_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 12684 3310 0 0 {name=x_1127_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 13224 3310 0 0 {name=x_1131_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 13764 3310 0 0 {name=x_1134_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 14304 3310 0 0 {name=x_1175_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 14844 3310 0 0 {name=x_1177_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 15384 3310 0 0 {name=x_1184_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a41o_2.sym} 15924 3310 0 0 {name=x_0758_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 16464 3290 0 0 {name=x_0732_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 17004 3290 0 0 {name=x_0901_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 17544 3290 0 0 {name=x_1105_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 18084 3290 0 0 {name=x_1109_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 18624 3290 0 0 {name=x_1178_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211oi_2.sym} 264 3590 0 0 {name=x_0824_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 804 3610 0 0 {name=x_0767_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 1344 3610 0 0 {name=x_0773_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 1884 3610 0 0 {name=x_0799_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 2424 3610 0 0 {name=x_0804_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 2964 3610 0 0 {name=x_0888_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 3504 3610 0 0 {name=x_0894_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 4044 3610 0 0 {name=x_0906_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 4584 3610 0 0 {name=x_0912_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 5124 3610 0 0 {name=x_0917_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 5664 3610 0 0 {name=x_0927_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 6204 3610 0 0 {name=x_1182_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 6744 3610 0 0 {name=x_1187_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a311o_2.sym} 7284 3610 0 0 {name=x_1094_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2111o_2.sym} 7824 3610 0 0 {name=x_0726_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2111o_2.sym} 8364 3610 0 0 {name=x_0805_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2111o_2.sym} 8904 3610 0 0 {name=x_0806_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2111o_2.sym} 9444 3610 0 0 {name=x_1185_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2111o_2.sym} 9984 3610 0 0 {name=x_1186_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2111oi_1.sym} 10524 3610 0 0 {name=x_0708_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 11044 3550 0 0 {name=x_0700_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 11584 3550 0 0 {name=x_0746_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 12124 3550 0 0 {name=x_0750_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 12664 3550 0 0 {name=x_0813_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 13204 3550 0 0 {name=x_0820_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 13744 3550 0 0 {name=x_0869_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 14284 3550 0 0 {name=x_0875_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 14824 3550 0 0 {name=x_0926_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 15364 3550 0 0 {name=x_0932_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 15904 3550 0 0 {name=x_0933_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 16444 3550 0 0 {name=x_0934_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 16984 3550 0 0 {name=x_0935_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 17524 3550 0 0 {name=x_0936_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 18064 3550 0 0 {name=x_0937_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 18604 3550 0 0 {name=x_0938_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 244 3850 0 0 {name=x_0939_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 784 3850 0 0 {name=x_0948_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 1324 3850 0 0 {name=x_1026_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 1864 3850 0 0 {name=x_1135_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 2404 3850 0 0 {name=x_1153_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 2944 3850 0 0 {name=x_1170_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 3484 3850 0 0 {name=x_1194_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 4024 3850 0 0 {name=x_1212_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 4564 3850 0 0 {name=x_1214_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5104 3850 0 0 {name=x_1238_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 5644 3850 0 0 {name=x_0701_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 6184 3850 0 0 {name=x_0702_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 6724 3850 0 0 {name=x_0703_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 7264 3850 0 0 {name=x_0722_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 7804 3850 0 0 {name=x_0724_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 8344 3850 0 0 {name=x_0725_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 8884 3850 0 0 {name=x_0749_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 9424 3850 0 0 {name=x_0782_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 9964 3850 0 0 {name=x_0783_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 10504 3850 0 0 {name=x_0791_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 11044 3850 0 0 {name=x_0792_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 11584 3850 0 0 {name=x_0797_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 12124 3850 0 0 {name=x_0798_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 12664 3850 0 0 {name=x_0801_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 13204 3850 0 0 {name=x_0803_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 13744 3850 0 0 {name=x_0835_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 14284 3850 0 0 {name=x_0940_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 14824 3850 0 0 {name=x_1242_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 15364 3870 0 0 {name=x_0743_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 15904 3870 0 0 {name=x_0747_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 16444 3870 0 0 {name=x_0748_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 16984 3870 0 0 {name=x_0754_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 17524 3870 0 0 {name=x_0763_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 18064 3870 0 0 {name=x_0815_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 18604 3870 0 0 {name=x_0826_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 244 4170 0 0 {name=x_0838_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 784 4170 0 0 {name=x_0840_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 1324 4170 0 0 {name=x_0847_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 1864 4170 0 0 {name=x_0856_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 2404 4170 0 0 {name=x_0865_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 2944 4170 0 0 {name=x_0866_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 3484 4170 0 0 {name=x_0872_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 4024 4170 0 0 {name=x_0913_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 4564 4170 0 0 {name=x_1128_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 5104 4170 0 0 {name=x_1140_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 5644 4170 0 0 {name=x_1142_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 6184 4170 0 0 {name=x_1146_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 6724 4170 0 0 {name=x_1151_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 7264 4170 0 0 {name=x_1158_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 7804 4170 0 0 {name=x_1161_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 8344 4170 0 0 {name=x_1164_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 8884 4170 0 0 {name=x_1165_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 9424 4170 0 0 {name=x_1240_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 9964 4170 0 0 {name=x_1244_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 10504 4170 0 0 {name=x_0717_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 11044 4170 0 0 {name=x_0788_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 11584 4170 0 0 {name=x_0841_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 12124 4170 0 0 {name=x_0844_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 12664 4170 0 0 {name=x_0850_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 13204 4170 0 0 {name=x_0853_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 13744 4170 0 0 {name=x_0859_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 14284 4170 0 0 {name=x_0862_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 14824 4170 0 0 {name=x_0868_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 15364 4170 0 0 {name=x_0871_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 15904 4170 0 0 {name=x_0874_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 16444 4170 0 0 {name=x_0958_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 16984 4170 0 0 {name=x_0967_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 17524 4170 0 0 {name=x_0985_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 18064 4170 0 0 {name=x_1036_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 18604 4170 0 0 {name=x_1045_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 244 4470 0 0 {name=x_1063_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 784 4470 0 0 {name=x_1159_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 1324 4490 0 0 {name=x_0714_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 1864 4490 0 0 {name=x_0842_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 2404 4490 0 0 {name=x_0851_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 2944 4490 0 0 {name=x_0860_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 3484 4490 0 0 {name=x_0892_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 4024 4490 0 0 {name=x_1154_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 4564 4490 0 0 {name=x_1155_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4b_2.sym} 5104 4490 0 0 {name=x_0828_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4b_2.sym} 5644 4490 0 0 {name=x_0890_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4bb_2.sym} 6184 4490 0 0 {name=x_0949_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4bb_2.sym} 6724 4490 0 0 {name=x_1027_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7244 4440 0 0 {name=x_0656_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7784 4440 0 0 {name=x_0657_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8324 4440 0 0 {name=x_0658_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8864 4440 0 0 {name=x_0659_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 9404 4440 0 0 {name=x_0660_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 9944 4440 0 0 {name=x_0661_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 10484 4440 0 0 {name=x_0662_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 11024 4440 0 0 {name=x_0663_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 11564 4440 0 0 {name=x_0664_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 12104 4440 0 0 {name=x_0665_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 12644 4440 0 0 {name=x_0666_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 13184 4440 0 0 {name=x_0667_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 13724 4440 0 0 {name=x_0668_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 14264 4440 0 0 {name=x_0669_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 14804 4440 0 0 {name=x_0670_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 15344 4440 0 0 {name=x_0671_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 15884 4440 0 0 {name=x_0672_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 16424 4440 0 0 {name=x_0673_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 16964 4440 0 0 {name=x_0674_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 17504 4440 0 0 {name=x_0675_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 18044 4440 0 0 {name=x_0676_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 18584 4440 0 0 {name=x_0677_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 224 4740 0 0 {name=x_0678_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 764 4740 0 0 {name=x_0679_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1304 4740 0 0 {name=x_0680_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1844 4740 0 0 {name=x_0681_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2384 4740 0 0 {name=x_0682_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2924 4740 0 0 {name=x_0683_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3464 4740 0 0 {name=x_0684_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4004 4740 0 0 {name=x_0685_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4544 4740 0 0 {name=x_0696_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5084 4740 0 0 {name=x_0709_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5624 4740 0 0 {name=x_0755_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6164 4740 0 0 {name=x_0779_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6704 4740 0 0 {name=x_0829_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7244 4740 0 0 {name=x_0881_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7784 4740 0 0 {name=x_1129_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8324 4740 0 0 {name=x_1141_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8864 4740 0 0 {name=x_1192_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 9404 4740 0 0 {name=x_1220_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9944 4750 0 0 {name=x_0880_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10484 4750 0 0 {name=x_0882_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11024 4750 0 0 {name=x_0887_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11564 4750 0 0 {name=x_0899_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12104 4750 0 0 {name=x_0904_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12644 4750 0 0 {name=x_0911_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13184 4750 0 0 {name=x_0916_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13724 4750 0 0 {name=x_0920_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14264 4750 0 0 {name=x_0925_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14804 4750 0 0 {name=x_0930_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15344 4750 0 0 {name=x_0945_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15884 4750 0 0 {name=x_0946_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16424 4750 0 0 {name=x_0947_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16964 4750 0 0 {name=x_0950_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 17504 4750 0 0 {name=x_0951_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 18044 4750 0 0 {name=x_0952_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 18584 4750 0 0 {name=x_0953_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 224 5050 0 0 {name=x_0954_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 764 5050 0 0 {name=x_0955_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1304 5050 0 0 {name=x_0956_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1844 5050 0 0 {name=x_0957_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2384 5050 0 0 {name=x_0959_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2924 5050 0 0 {name=x_0960_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3464 5050 0 0 {name=x_0961_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4004 5050 0 0 {name=x_0962_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4544 5050 0 0 {name=x_0963_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5084 5050 0 0 {name=x_0964_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5624 5050 0 0 {name=x_0965_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6164 5050 0 0 {name=x_0966_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6704 5050 0 0 {name=x_0968_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7244 5050 0 0 {name=x_0969_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7784 5050 0 0 {name=x_0970_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8324 5050 0 0 {name=x_0971_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8864 5050 0 0 {name=x_0972_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9404 5050 0 0 {name=x_0973_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9944 5050 0 0 {name=x_0974_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10484 5050 0 0 {name=x_0975_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11024 5050 0 0 {name=x_0977_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11564 5050 0 0 {name=x_0978_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12104 5050 0 0 {name=x_0979_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12644 5050 0 0 {name=x_0980_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13184 5050 0 0 {name=x_0981_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13724 5050 0 0 {name=x_0982_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14264 5050 0 0 {name=x_0983_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14804 5050 0 0 {name=x_0984_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15344 5050 0 0 {name=x_0986_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15884 5050 0 0 {name=x_0987_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16424 5050 0 0 {name=x_0988_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16964 5050 0 0 {name=x_0989_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 17504 5050 0 0 {name=x_0990_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 18044 5050 0 0 {name=x_0991_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 18584 5050 0 0 {name=x_0992_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 224 5350 0 0 {name=x_0993_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 764 5350 0 0 {name=x_0995_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1304 5350 0 0 {name=x_0996_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1844 5350 0 0 {name=x_0997_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2384 5350 0 0 {name=x_0998_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2924 5350 0 0 {name=x_0999_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3464 5350 0 0 {name=x_1000_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4004 5350 0 0 {name=x_1001_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4544 5350 0 0 {name=x_1002_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5084 5350 0 0 {name=x_1004_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5624 5350 0 0 {name=x_1005_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6164 5350 0 0 {name=x_1006_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6704 5350 0 0 {name=x_1007_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7244 5350 0 0 {name=x_1008_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7784 5350 0 0 {name=x_1009_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8324 5350 0 0 {name=x_1010_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8864 5350 0 0 {name=x_1011_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9404 5350 0 0 {name=x_1018_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9944 5350 0 0 {name=x_1019_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10484 5350 0 0 {name=x_1020_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11024 5350 0 0 {name=x_1021_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11564 5350 0 0 {name=x_1022_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12104 5350 0 0 {name=x_1023_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12644 5350 0 0 {name=x_1024_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13184 5350 0 0 {name=x_1025_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13724 5350 0 0 {name=x_1028_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14264 5350 0 0 {name=x_1029_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14804 5350 0 0 {name=x_1030_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15344 5350 0 0 {name=x_1031_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15884 5350 0 0 {name=x_1032_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16424 5350 0 0 {name=x_1033_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16964 5350 0 0 {name=x_1034_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 17504 5350 0 0 {name=x_1035_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 18044 5350 0 0 {name=x_1037_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 18584 5350 0 0 {name=x_1038_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 224 5650 0 0 {name=x_1039_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 764 5650 0 0 {name=x_1040_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1304 5650 0 0 {name=x_1041_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1844 5650 0 0 {name=x_1042_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2384 5650 0 0 {name=x_1043_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2924 5650 0 0 {name=x_1044_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3464 5650 0 0 {name=x_1046_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4004 5650 0 0 {name=x_1047_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4544 5650 0 0 {name=x_1048_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5084 5650 0 0 {name=x_1049_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5624 5650 0 0 {name=x_1050_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6164 5650 0 0 {name=x_1051_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6704 5650 0 0 {name=x_1052_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7244 5650 0 0 {name=x_1053_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7784 5650 0 0 {name=x_1055_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8324 5650 0 0 {name=x_1056_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8864 5650 0 0 {name=x_1057_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9404 5650 0 0 {name=x_1058_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9944 5650 0 0 {name=x_1059_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10484 5650 0 0 {name=x_1060_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11024 5650 0 0 {name=x_1061_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11564 5650 0 0 {name=x_1062_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12104 5650 0 0 {name=x_1064_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12644 5650 0 0 {name=x_1065_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13184 5650 0 0 {name=x_1066_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13724 5650 0 0 {name=x_1067_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14264 5650 0 0 {name=x_1068_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14804 5650 0 0 {name=x_1069_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15344 5650 0 0 {name=x_1070_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15884 5650 0 0 {name=x_1071_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16424 5650 0 0 {name=x_1073_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16964 5650 0 0 {name=x_1074_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 17504 5650 0 0 {name=x_1075_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 18044 5650 0 0 {name=x_1076_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 18584 5650 0 0 {name=x_1077_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 224 5950 0 0 {name=x_1078_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 764 5950 0 0 {name=x_1079_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1304 5950 0 0 {name=x_1080_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1844 5950 0 0 {name=x_1082_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2384 5950 0 0 {name=x_1083_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2924 5950 0 0 {name=x_1084_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3464 5950 0 0 {name=x_1085_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4004 5950 0 0 {name=x_1086_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4544 5950 0 0 {name=x_1087_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5084 5950 0 0 {name=x_1088_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5624 5950 0 0 {name=x_1089_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6164 5950 0 0 {name=x_1093_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6704 5950 0 0 {name=x_1096_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7244 5950 0 0 {name=x_1114_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7784 5950 0 0 {name=x_1115_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8324 5950 0 0 {name=x_1116_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8864 5950 0 0 {name=x_1117_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9404 5950 0 0 {name=x_1118_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9944 5950 0 0 {name=x_1119_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10484 5950 0 0 {name=x_1120_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11024 5950 0 0 {name=x_1121_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11564 5950 0 0 {name=x_1124_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12104 5950 0 0 {name=x_1173_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12644 5950 0 0 {name=x_1200_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13184 5950 0 0 {name=x_1205_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13724 5950 0 0 {name=x_1226_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14264 5950 0 0 {name=x_1230_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14804 5950 0 0 {name=x_1246_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15344 5950 0 0 {name=x_1247_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15884 5950 0 0 {name=x_1249_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16424 5950 0 0 {name=x_1250_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16964 5950 0 0 {name=x_1251_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 17504 5950 0 0 {name=x_1252_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 18044 5950 0 0 {name=x_1253_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 18584 5950 0 0 {name=x_1254_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 224 6250 0 0 {name=x_1255_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 764 6250 0 0 {name=x_1256_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1304 6250 0 0 {name=x_1257_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1844 6250 0 0 {name=x_1258_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2384 6250 0 0 {name=x_1259_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2924 6250 0 0 {name=x_1260_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3464 6250 0 0 {name=x_1261_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4004 6250 0 0 {name=x_1262_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4544 6250 0 0 {name=x_1263_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5084 6250 0 0 {name=x_1264_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5624 6250 0 0 {name=x_1267_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6164 6250 0 0 {name=x_1268_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6704 6250 0 0 {name=x_1269_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7244 6250 0 0 {name=x_1272_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7784 6250 0 0 {name=x_1273_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8324 6250 0 0 {name=x_1274_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8864 6250 0 0 {name=x_1275_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9404 6250 0 0 {name=x_1277_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9944 6250 0 0 {name=x_1278_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10484 6250 0 0 {name=x_1279_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11024 6250 0 0 {name=x_1280_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11564 6250 0 0 {name=x_1281_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12104 6250 0 0 {name=x_1282_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12644 6250 0 0 {name=x_1284_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13184 6250 0 0 {name=x_1285_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13724 6250 0 0 {name=x_1286_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14264 6250 0 0 {name=x_1287_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14804 6250 0 0 {name=x_1288_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15344 6250 0 0 {name=x_1289_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15884 6250 0 0 {name=x_1291_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16424 6250 0 0 {name=x_1292_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16964 6250 0 0 {name=x_1293_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 17504 6250 0 0 {name=x_1294_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 18044 6250 0 0 {name=x_1295_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 18584 6250 0 0 {name=x_1296_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 224 6550 0 0 {name=x_1298_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 764 6550 0 0 {name=x_1299_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1304 6550 0 0 {name=x_1300_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1844 6550 0 0 {name=x_1301_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2384 6550 0 0 {name=x_1302_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2924 6550 0 0 {name=x_1303_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3464 6550 0 0 {name=x_1305_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4004 6550 0 0 {name=x_1306_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4544 6550 0 0 {name=x_1307_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5084 6550 0 0 {name=x_1308_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5624 6550 0 0 {name=x_1309_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6164 6550 0 0 {name=x_1310_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6704 6550 0 0 {name=x_1312_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7244 6550 0 0 {name=x_1313_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7784 6550 0 0 {name=x_1314_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8324 6550 0 0 {name=x_1315_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8864 6550 0 0 {name=x_1316_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9404 6550 0 0 {name=x_1317_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9944 6550 0 0 {name=x_1319_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10484 6550 0 0 {name=x_1320_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11024 6550 0 0 {name=x_1323_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11564 6550 0 0 {name=x_1325_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12104 6550 0 0 {name=x_1326_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12644 6550 0 0 {name=x_1327_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13184 6550 0 0 {name=x_1328_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13724 6550 0 0 {name=x_1329_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 14264 6590 0 0 {name=x_0897_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 14804 6590 0 0 {name=x_0898_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 15344 6590 0 0 {name=x_0902_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 15884 6590 0 0 {name=x_0903_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 16424 6590 0 0 {name=x_0909_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 16964 6590 0 0 {name=x_0910_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 17504 6590 0 0 {name=x_0914_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 18044 6590 0 0 {name=x_0915_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 18584 6590 0 0 {name=x_0918_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 224 6890 0 0 {name=x_0919_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 764 6890 0 0 {name=x_0923_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 1304 6890 0 0 {name=x_0924_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 1844 6890 0 0 {name=x_0928_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 2384 6890 0 0 {name=x_0929_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 2924 6890 0 0 {name=x_1276_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 3464 6890 0 0 {name=x_1283_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 4004 6890 0 0 {name=x_1290_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 4544 6890 0 0 {name=x_1297_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 5084 6890 0 0 {name=x_1304_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 5624 6890 0 0 {name=x_1311_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 6164 6890 0 0 {name=x_1318_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 6704 6890 0 0 {name=x_1321_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 7244 6890 0 0 {name=x_1322_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 7804 6850 0 0 {name=x_0697_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 8344 6850 0 0 {name=x_0718_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 8884 6850 0 0 {name=x_0741_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 9424 6850 0 0 {name=x_0742_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 9964 6850 0 0 {name=x_0745_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 10504 6850 0 0 {name=x_0756_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 11044 6850 0 0 {name=x_0762_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 11584 6850 0 0 {name=x_0814_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 12124 6850 0 0 {name=x_0817_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 12664 6850 0 0 {name=x_0825_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 13204 6850 0 0 {name=x_0836_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 13744 6850 0 0 {name=x_0845_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 14284 6850 0 0 {name=x_0849_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 14824 6850 0 0 {name=x_0854_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 15364 6850 0 0 {name=x_0858_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 15904 6850 0 0 {name=x_0863_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 16444 6850 0 0 {name=x_1125_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 16984 6850 0 0 {name=x_1130_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 17524 6850 0 0 {name=x_1132_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 18064 6850 0 0 {name=x_1149_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 18604 6850 0 0 {name=x_1156_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 244 7150 0 0 {name=x_1162_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 784 7150 0 0 {name=x_1208_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 1324 7150 0 0 {name=x_1209_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 1864 7150 0 0 {name=x_1216_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 2404 7150 0 0 {name=x_1223_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 2944 7150 0 0 {name=x_1248_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 3484 7150 0 0 {name=x_0704_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 4024 7150 0 0 {name=x_0710_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 4564 7150 0 0 {name=x_0711_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 5104 7150 0 0 {name=x_0712_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 5644 7150 0 0 {name=x_0713_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 6184 7150 0 0 {name=x_0721_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 6724 7150 0 0 {name=x_0728_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 7264 7150 0 0 {name=x_0796_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 7804 7150 0 0 {name=x_0885_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 8344 7150 0 0 {name=x_1198_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 8884 7150 0 0 {name=x_1203_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_1.sym} 9424 7170 0 0 {name=x_1072_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_1.sym} 9964 7170 0 0 {name=x_1081_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 10504 7170 0 0 {name=x_0744_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 11044 7170 0 0 {name=x_0752_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 11584 7170 0 0 {name=x_0818_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 12124 7170 0 0 {name=x_0827_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 12664 7170 0 0 {name=x_0830_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 13204 7170 0 0 {name=x_0832_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 13744 7170 0 0 {name=x_0994_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 14284 7170 0 0 {name=x_1003_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 14824 7170 0 0 {name=x_1167_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3b_2.sym} 15364 7170 0 0 {name=x_0698_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 15904 7150 0 0 {name=x_0687_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 16444 7150 0 0 {name=x_0688_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 16984 7150 0 0 {name=x_0694_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 17524 7150 0 0 {name=x_0707_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 18064 7150 0 0 {name=x_0731_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 18604 7150 0 0 {name=x_0734_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 244 7450 0 0 {name=x_0751_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 784 7450 0 0 {name=x_0768_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1324 7450 0 0 {name=x_0774_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1864 7450 0 0 {name=x_0775_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2404 7450 0 0 {name=x_0776_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2944 7450 0 0 {name=x_0793_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3484 7450 0 0 {name=x_0802_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4024 7450 0 0 {name=x_0821_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4564 7450 0 0 {name=x_0834_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 5104 7450 0 0 {name=x_0848_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 5644 7450 0 0 {name=x_0857_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 6184 7450 0 0 {name=x_0896_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 6724 7450 0 0 {name=x_0908_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 7264 7450 0 0 {name=x_0942_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 7804 7450 0 0 {name=x_1012_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 8344 7450 0 0 {name=x_1015_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 8884 7450 0 0 {name=x_1091_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 9424 7450 0 0 {name=x_1095_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 9964 7450 0 0 {name=x_1136_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 10504 7450 0 0 {name=x_1143_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 11044 7450 0 0 {name=x_1145_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 11584 7450 0 0 {name=x_1148_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 12124 7450 0 0 {name=x_1172_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 12664 7450 0 0 {name=x_1179_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 13204 7450 0 0 {name=x_1191_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 13744 7450 0 0 {name=x_1213_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 14284 7450 0 0 {name=x_1215_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 14824 7450 0 0 {name=x_1234_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 15364 7450 0 0 {name=x_1235_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 15904 7450 0 0 {name=x_1266_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 16444 7450 0 0 {name=x_1270_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3_2.sym} 16984 7470 0 0 {name=x_0891_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor4_2.sym} 17524 7490 0 0 {name=x_0771_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor4_2.sym} 18064 7490 0 0 {name=x_0780_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor4_2.sym} 18604 7490 0 0 {name=x_1231_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor4_4.sym} 244 7790 0 0 {name=x_1190_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 804 7790 0 0 {name=x_0716_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 1344 7790 0 0 {name=x_0777_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 1884 7790 0 0 {name=x_1324_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 2424 7770 0 0 {name=x_0770_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 2964 7770 0 0 {name=x_0812_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 3504 7770 0 0 {name=x_0878_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 4044 7770 0 0 {name=x_1013_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 4584 7770 0 0 {name=x_1103_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 5124 7770 0 0 {name=x_1168_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 5664 7770 0 0 {name=x_1180_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 6204 7770 0 0 {name=x_1196_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 6744 7770 0 0 {name=x_0738_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 7284 7770 0 0 {name=x_0810_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 7824 7770 0 0 {name=x_0883_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 8364 7770 0 0 {name=x_1014_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 8904 7770 0 0 {name=x_1144_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 9444 7770 0 0 {name=x_1147_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 9984 7770 0 0 {name=x_1183_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 10524 7770 0 0 {name=x_1221_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 11064 7770 0 0 {name=x_1227_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 11604 7770 0 0 {name=x_0757_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 12144 7770 0 0 {name=x_0877_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 12684 7770 0 0 {name=x_0886_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 13224 7790 0 0 {name=x_0720_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 13764 7790 0 0 {name=x_0794_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 14304 7790 0 0 {name=x_0800_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 14844 7790 0 0 {name=x_0807_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22ai_2.sym} 15384 7790 0 0 {name=x_0795_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o31a_2.sym} 15924 7790 0 0 {name=x_0811_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o32ai_2.sym} 16464 7810 0 0 {name=x_1137_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 17004 7790 0 0 {name=x_0739_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 17544 7790 0 0 {name=x_0759_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 18084 7790 0 0 {name=x_0781_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211ai_2.sym} 18624 7790 0 0 {name=x_0740_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2111a_2.sym} 264 8110 0 0 {name=x_0736_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 784 8050 0 0 {name=x_0693_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 1324 8050 0 0 {name=x_0715_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 1864 8050 0 0 {name=x_0765_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 2404 8050 0 0 {name=x_0769_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 2944 8050 0 0 {name=x_0787_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 3484 8050 0 0 {name=x_0819_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4024 8050 0 0 {name=x_0822_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 4564 8050 0 0 {name=x_0837_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5104 8050 0 0 {name=x_0843_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 5644 8050 0 0 {name=x_0846_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 6184 8050 0 0 {name=x_0852_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 6724 8050 0 0 {name=x_0855_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 7264 8050 0 0 {name=x_0861_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 7804 8050 0 0 {name=x_0864_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 8344 8050 0 0 {name=x_0870_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 8884 8050 0 0 {name=x_0873_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 9424 8050 0 0 {name=x_0879_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 9964 8050 0 0 {name=x_0943_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 10504 8050 0 0 {name=x_1016_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 11044 8050 0 0 {name=x_1090_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 11584 8050 0 0 {name=x_1092_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 12124 8050 0 0 {name=x_1097_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 12664 8050 0 0 {name=x_1126_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 13204 8050 0 0 {name=x_1133_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 13744 8050 0 0 {name=x_1150_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 14284 8050 0 0 {name=x_1174_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 14824 8070 0 0 {name=x_0686_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 15364 8070 0 0 {name=x_0690_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 15904 8070 0 0 {name=x_0691_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 16444 8070 0 0 {name=x_0695_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 16984 8070 0 0 {name=x_0785_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 17524 8070 0 0 {name=x_0823_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 18064 8070 0 0 {name=x_0876_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 18604 8070 0 0 {name=x_0944_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 244 8370 0 0 {name=x_1017_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 784 8370 0 0 {name=x_1106_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 1324 8370 0 0 {name=x_1111_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 1864 8370 0 0 {name=x_1197_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 2404 8370 0 0 {name=x_0727_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 2944 8370 0 0 {name=x_0737_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 3484 8370 0 0 {name=x_0789_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 4024 8370 0 0 {name=x_0790_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 4564 8370 0 0 {name=x_0816_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 5104 8370 0 0 {name=x_0976_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 5644 8370 0 0 {name=x_1054_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 6184 8370 0 0 {name=x_1245_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 6724 8390 0 0 {name=x_0689_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 7264 8390 0 0 {name=x_0692_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 7804 8390 0 0 {name=x_0699_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 8344 8390 0 0 {name=x_0772_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 8884 8390 0 0 {name=x_1112_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 9424 8390 0 0 {name=x_1193_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 9964 8390 0 0 {name=x_1265_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 10504 8390 0 0 {name=x_0705_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 11044 8390 0 0 {name=x_0808_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 11584 8390 0 0 {name=x_0907_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 12124 8390 0 0 {name=x_1219_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 12664 8350 0 0 {name=x_1152_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 13204 8350 0 0 {name=x_1195_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 13744 8350 0 0 {name=x_1199_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 14284 8350 0 0 {name=x_1202_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 14824 8350 0 0 {name=x_1204_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 15364 8350 0 0 {name=x_1207_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 15904 8350 0 0 {name=x_1218_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 16444 8350 0 0 {name=x_1222_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 16984 8350 0 0 {name=x_1224_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 17524 8350 0 0 {name=x_1225_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 18064 8350 0 0 {name=x_1228_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 18604 8350 0 0 {name=x_1229_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 244 8650 0 0 {name=x_1239_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 784 8650 0 0 {name=x_0723_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 1324 8650 0 0 {name=x_0730_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 1864 8650 0 0 {name=x_0784_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 2404 8650 0 0 {name=x_1210_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 2944 8650 0 0 {name=x_1217_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 3484 8650 0 0 {name=x_1233_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 4024 8650 0 0 {name=x_1236_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 4564 8650 0 0 {name=x_1243_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 184 10 0 0 {name=l1 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 184 30 0 0 {name=l2 lab=_0148_}
C {devices/lab_pin.sym} 184 50 0 0 {name=l3 lab=net103}
C {devices/lab_pin.sym} 364 10 0 1 {name=l4 lab=u_core_rx_scnt_0_}
C {devices/lab_pin.sym} 724 10 0 0 {name=l5 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 724 30 0 0 {name=l6 lab=_0149_}
C {devices/lab_pin.sym} 724 50 0 0 {name=l7 lab=net103}
C {devices/lab_pin.sym} 904 10 0 1 {name=l8 lab=u_core_rx_scnt_1_}
C {devices/lab_pin.sym} 1264 10 0 0 {name=l9 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 1264 30 0 0 {name=l10 lab=_0150_}
C {devices/lab_pin.sym} 1264 50 0 0 {name=l11 lab=net103}
C {devices/lab_pin.sym} 1444 10 0 1 {name=l12 lab=u_core_rx_scnt_2_}
C {devices/lab_pin.sym} 1804 10 0 0 {name=l13 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 1804 30 0 0 {name=l14 lab=_0151_}
C {devices/lab_pin.sym} 1804 50 0 0 {name=l15 lab=net103}
C {devices/lab_pin.sym} 1984 10 0 1 {name=l16 lab=u_core_rx_scnt_3_}
C {devices/lab_pin.sym} 2344 10 0 0 {name=l17 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 2344 30 0 0 {name=l18 lab=_0152_}
C {devices/lab_pin.sym} 2344 50 0 0 {name=l19 lab=net102}
C {devices/lab_pin.sym} 2524 10 0 1 {name=l20 lab=u_core_rx_bitn_0_}
C {devices/lab_pin.sym} 2884 10 0 0 {name=l21 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 2884 30 0 0 {name=l22 lab=_0153_}
C {devices/lab_pin.sym} 2884 50 0 0 {name=l23 lab=net102}
C {devices/lab_pin.sym} 3064 10 0 1 {name=l24 lab=u_core_rx_bitn_1_}
C {devices/lab_pin.sym} 3424 10 0 0 {name=l25 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 3424 30 0 0 {name=l26 lab=_0154_}
C {devices/lab_pin.sym} 3424 50 0 0 {name=l27 lab=net112}
C {devices/lab_pin.sym} 3604 10 0 1 {name=l28 lab=u_core_rx_bitn_2_}
C {devices/lab_pin.sym} 3964 10 0 0 {name=l29 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 3964 30 0 0 {name=l30 lab=_0155_}
C {devices/lab_pin.sym} 3964 50 0 0 {name=l31 lab=net90}
C {devices/lab_pin.sym} 4144 10 0 1 {name=l32 lab=u_core_rx_byte_0_}
C {devices/lab_pin.sym} 4504 10 0 0 {name=l33 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 4504 30 0 0 {name=l34 lab=_0156_}
C {devices/lab_pin.sym} 4504 50 0 0 {name=l35 lab=net89}
C {devices/lab_pin.sym} 4684 10 0 1 {name=l36 lab=u_core_rx_byte_1_}
C {devices/lab_pin.sym} 5044 10 0 0 {name=l37 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 5044 30 0 0 {name=l38 lab=_0157_}
C {devices/lab_pin.sym} 5044 50 0 0 {name=l39 lab=net89}
C {devices/lab_pin.sym} 5224 10 0 1 {name=l40 lab=u_core_rx_byte_2_}
C {devices/lab_pin.sym} 5584 10 0 0 {name=l41 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 5584 30 0 0 {name=l42 lab=_0158_}
C {devices/lab_pin.sym} 5584 50 0 0 {name=l43 lab=net101}
C {devices/lab_pin.sym} 5764 10 0 1 {name=l44 lab=u_core_rx_byte_3_}
C {devices/lab_pin.sym} 6124 10 0 0 {name=l45 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 6124 30 0 0 {name=l46 lab=_0159_}
C {devices/lab_pin.sym} 6124 50 0 0 {name=l47 lab=net101}
C {devices/lab_pin.sym} 6304 10 0 1 {name=l48 lab=u_core_rx_byte_4_}
C {devices/lab_pin.sym} 6664 10 0 0 {name=l49 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 6664 30 0 0 {name=l50 lab=_0160_}
C {devices/lab_pin.sym} 6664 50 0 0 {name=l51 lab=net101}
C {devices/lab_pin.sym} 6844 10 0 1 {name=l52 lab=u_core_rx_byte_5_}
C {devices/lab_pin.sym} 7204 10 0 0 {name=l53 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 7204 30 0 0 {name=l54 lab=_0161_}
C {devices/lab_pin.sym} 7204 50 0 0 {name=l55 lab=net112}
C {devices/lab_pin.sym} 7384 10 0 1 {name=l56 lab=u_core_rx_byte_6_}
C {devices/lab_pin.sym} 7744 10 0 0 {name=l57 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 7744 30 0 0 {name=l58 lab=_0162_}
C {devices/lab_pin.sym} 7744 50 0 0 {name=l59 lab=net102}
C {devices/lab_pin.sym} 7924 10 0 1 {name=l60 lab=u_core_rx_byte_7_}
C {devices/lab_pin.sym} 8284 10 0 0 {name=l61 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 8284 30 0 0 {name=l62 lab=_0163_}
C {devices/lab_pin.sym} 8284 50 0 0 {name=l63 lab=net104}
C {devices/lab_pin.sym} 8464 10 0 1 {name=l64 lab=u_core_tx_pcnt_0_}
C {devices/lab_pin.sym} 8824 10 0 0 {name=l65 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 8824 30 0 0 {name=l66 lab=_0164_}
C {devices/lab_pin.sym} 8824 50 0 0 {name=l67 lab=net106}
C {devices/lab_pin.sym} 9004 10 0 1 {name=l68 lab=u_core_tx_pcnt_1_}
C {devices/lab_pin.sym} 9364 10 0 0 {name=l69 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 9364 30 0 0 {name=l70 lab=_0165_}
C {devices/lab_pin.sym} 9364 50 0 0 {name=l71 lab=net106}
C {devices/lab_pin.sym} 9544 10 0 1 {name=l72 lab=u_core_tx_pcnt_2_}
C {devices/lab_pin.sym} 9904 10 0 0 {name=l73 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 9904 30 0 0 {name=l74 lab=_0166_}
C {devices/lab_pin.sym} 9904 50 0 0 {name=l75 lab=net106}
C {devices/lab_pin.sym} 10084 10 0 1 {name=l76 lab=u_core_tx_pcnt_3_}
C {devices/lab_pin.sym} 10444 10 0 0 {name=l77 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 10444 30 0 0 {name=l78 lab=_0167_}
C {devices/lab_pin.sym} 10444 50 0 0 {name=l79 lab=net104}
C {devices/lab_pin.sym} 10624 10 0 1 {name=l80 lab=u_core_tx_pcnt_4_}
C {devices/lab_pin.sym} 10984 10 0 0 {name=l81 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 10984 30 0 0 {name=l82 lab=_0168_}
C {devices/lab_pin.sym} 10984 50 0 0 {name=l83 lab=net110}
C {devices/lab_pin.sym} 11164 10 0 1 {name=l84 lab=u_core_tx_pcnt_5_}
C {devices/lab_pin.sym} 11524 10 0 0 {name=l85 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 11524 30 0 0 {name=l86 lab=_0169_}
C {devices/lab_pin.sym} 11524 50 0 0 {name=l87 lab=net110}
C {devices/lab_pin.sym} 11704 10 0 1 {name=l88 lab=u_core_tx_pcnt_6_}
C {devices/lab_pin.sym} 12064 10 0 0 {name=l89 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 12064 30 0 0 {name=l90 lab=_0170_}
C {devices/lab_pin.sym} 12064 50 0 0 {name=l91 lab=net111}
C {devices/lab_pin.sym} 12244 10 0 1 {name=l92 lab=u_core_tx_pcnt_7_}
C {devices/lab_pin.sym} 12604 10 0 0 {name=l93 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 12604 30 0 0 {name=l94 lab=_0171_}
C {devices/lab_pin.sym} 12604 50 0 0 {name=l95 lab=net111}
C {devices/lab_pin.sym} 12784 10 0 1 {name=l96 lab=u_core_tx_pcnt_8_}
C {devices/lab_pin.sym} 13144 10 0 0 {name=l97 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 13144 30 0 0 {name=l98 lab=_0172_}
C {devices/lab_pin.sym} 13144 50 0 0 {name=l99 lab=net111}
C {devices/lab_pin.sym} 13324 10 0 1 {name=l100 lab=u_core_tx_pcnt_9_}
C {devices/lab_pin.sym} 13684 10 0 0 {name=l101 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 13684 30 0 0 {name=l102 lab=_0173_}
C {devices/lab_pin.sym} 13684 50 0 0 {name=l103 lab=net111}
C {devices/lab_pin.sym} 13864 10 0 1 {name=l104 lab=u_core_tx_pcnt_10_}
C {devices/lab_pin.sym} 14224 10 0 0 {name=l105 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 14224 30 0 0 {name=l106 lab=_0174_}
C {devices/lab_pin.sym} 14224 50 0 0 {name=l107 lab=net111}
C {devices/lab_pin.sym} 14404 10 0 1 {name=l108 lab=u_core_tx_pcnt_11_}
C {devices/lab_pin.sym} 14764 10 0 0 {name=l109 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 14764 30 0 0 {name=l110 lab=_0175_}
C {devices/lab_pin.sym} 14764 50 0 0 {name=l111 lab=net111}
C {devices/lab_pin.sym} 14944 10 0 1 {name=l112 lab=u_core_tx_pcnt_12_}
C {devices/lab_pin.sym} 15304 10 0 0 {name=l113 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 15304 30 0 0 {name=l114 lab=_0176_}
C {devices/lab_pin.sym} 15304 50 0 0 {name=l115 lab=net105}
C {devices/lab_pin.sym} 15484 10 0 1 {name=l116 lab=u_core_tx_pcnt_13_}
C {devices/lab_pin.sym} 15844 10 0 0 {name=l117 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 15844 30 0 0 {name=l118 lab=_0177_}
C {devices/lab_pin.sym} 15844 50 0 0 {name=l119 lab=net104}
C {devices/lab_pin.sym} 16024 10 0 1 {name=l120 lab=u_core_tx_pcnt_14_}
C {devices/lab_pin.sym} 16384 10 0 0 {name=l121 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 16384 30 0 0 {name=l122 lab=_0178_}
C {devices/lab_pin.sym} 16384 50 0 0 {name=l123 lab=net104}
C {devices/lab_pin.sym} 16564 10 0 1 {name=l124 lab=u_core_tx_pcnt_15_}
C {devices/lab_pin.sym} 16924 10 0 0 {name=l125 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 16924 30 0 0 {name=l126 lab=_0179_}
C {devices/lab_pin.sym} 16924 50 0 0 {name=l127 lab=net105}
C {devices/lab_pin.sym} 17104 10 0 1 {name=l128 lab=u_core_tx_scnt_0_}
C {devices/lab_pin.sym} 17464 10 0 0 {name=l129 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 17464 30 0 0 {name=l130 lab=_0180_}
C {devices/lab_pin.sym} 17464 50 0 0 {name=l131 lab=net105}
C {devices/lab_pin.sym} 17644 10 0 1 {name=l132 lab=u_core_tx_scnt_1_}
C {devices/lab_pin.sym} 18004 10 0 0 {name=l133 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 18004 30 0 0 {name=l134 lab=_0181_}
C {devices/lab_pin.sym} 18004 50 0 0 {name=l135 lab=net113}
C {devices/lab_pin.sym} 18184 10 0 1 {name=l136 lab=u_core_tx_scnt_2_}
C {devices/lab_pin.sym} 18544 10 0 0 {name=l137 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 18544 30 0 0 {name=l138 lab=_0182_}
C {devices/lab_pin.sym} 18544 50 0 0 {name=l139 lab=net105}
C {devices/lab_pin.sym} 18724 10 0 1 {name=l140 lab=u_core_tx_scnt_3_}
C {devices/lab_pin.sym} 184 150 0 0 {name=l141 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 184 170 0 0 {name=l142 lab=_0183_}
C {devices/lab_pin.sym} 184 190 0 0 {name=l143 lab=net96}
C {devices/lab_pin.sym} 364 150 0 1 {name=l144 lab=u_core_tx_bits_0_}
C {devices/lab_pin.sym} 724 150 0 0 {name=l145 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 724 170 0 0 {name=l146 lab=_0184_}
C {devices/lab_pin.sym} 724 190 0 0 {name=l147 lab=net96}
C {devices/lab_pin.sym} 904 150 0 1 {name=l148 lab=u_core_tx_bits_1_}
C {devices/lab_pin.sym} 1264 150 0 0 {name=l149 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 1264 170 0 0 {name=l150 lab=_0185_}
C {devices/lab_pin.sym} 1264 190 0 0 {name=l151 lab=net96}
C {devices/lab_pin.sym} 1444 150 0 1 {name=l152 lab=u_core_tx_bits_2_}
C {devices/lab_pin.sym} 1804 150 0 0 {name=l153 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 1804 170 0 0 {name=l154 lab=_0186_}
C {devices/lab_pin.sym} 1804 190 0 0 {name=l155 lab=net96}
C {devices/lab_pin.sym} 1984 150 0 1 {name=l156 lab=u_core_tx_bits_3_}
C {devices/lab_pin.sym} 2344 150 0 0 {name=l157 lab=clknet_leaf_24_clk}
C {devices/lab_pin.sym} 2344 170 0 0 {name=l158 lab=_0187_}
C {devices/lab_pin.sym} 2344 190 0 0 {name=l159 lab=net88}
C {devices/lab_pin.sym} 2524 150 0 1 {name=l160 lab=u_core_u_rxf_count_0_}
C {devices/lab_pin.sym} 2884 150 0 0 {name=l161 lab=clknet_leaf_24_clk}
C {devices/lab_pin.sym} 2884 170 0 0 {name=l162 lab=_0188_}
C {devices/lab_pin.sym} 2884 190 0 0 {name=l163 lab=net88}
C {devices/lab_pin.sym} 3064 150 0 1 {name=l164 lab=u_core_u_rxf_count_1_}
C {devices/lab_pin.sym} 3424 150 0 0 {name=l165 lab=clknet_leaf_24_clk}
C {devices/lab_pin.sym} 3424 170 0 0 {name=l166 lab=_0189_}
C {devices/lab_pin.sym} 3424 190 0 0 {name=l167 lab=net87}
C {devices/lab_pin.sym} 3604 150 0 1 {name=l168 lab=u_core_u_rxf_count_2_}
C {devices/lab_pin.sym} 3964 150 0 0 {name=l169 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 3964 170 0 0 {name=l170 lab=_0190_}
C {devices/lab_pin.sym} 3964 190 0 0 {name=l171 lab=net87}
C {devices/lab_pin.sym} 4144 150 0 1 {name=l172 lab=u_core_u_rxf_count_3_}
C {devices/lab_pin.sym} 4504 150 0 0 {name=l173 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 4504 170 0 0 {name=l174 lab=_0191_}
C {devices/lab_pin.sym} 4504 190 0 0 {name=l175 lab=net88}
C {devices/lab_pin.sym} 4684 150 0 1 {name=l176 lab=u_core_u_rxf_wptr_0_}
C {devices/lab_pin.sym} 5044 150 0 0 {name=l177 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 5044 170 0 0 {name=l178 lab=_0192_}
C {devices/lab_pin.sym} 5044 190 0 0 {name=l179 lab=net89}
C {devices/lab_pin.sym} 5224 150 0 1 {name=l180 lab=u_core_u_rxf_wptr_1_}
C {devices/lab_pin.sym} 5584 150 0 0 {name=l181 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 5584 170 0 0 {name=l182 lab=_0193_}
C {devices/lab_pin.sym} 5584 190 0 0 {name=l183 lab=net89}
C {devices/lab_pin.sym} 5764 150 0 1 {name=l184 lab=u_core_u_rxf_wptr_2_}
C {devices/lab_pin.sym} 6124 150 0 0 {name=l185 lab=clknet_leaf_24_clk}
C {devices/lab_pin.sym} 6124 170 0 0 {name=l186 lab=_0194_}
C {devices/lab_pin.sym} 6124 190 0 0 {name=l187 lab=net88}
C {devices/lab_pin.sym} 6304 150 0 1 {name=l188 lab=u_core_u_rxf_rptr_0_}
C {devices/lab_pin.sym} 6664 150 0 0 {name=l189 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 6664 170 0 0 {name=l190 lab=_0195_}
C {devices/lab_pin.sym} 6664 190 0 0 {name=l191 lab=net88}
C {devices/lab_pin.sym} 6844 150 0 1 {name=l192 lab=u_core_u_rxf_rptr_1_}
C {devices/lab_pin.sym} 7204 150 0 0 {name=l193 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 7204 170 0 0 {name=l194 lab=_0196_}
C {devices/lab_pin.sym} 7204 190 0 0 {name=l195 lab=net88}
C {devices/lab_pin.sym} 7384 150 0 1 {name=l196 lab=u_core_u_rxf_rptr_2_}
C {devices/lab_pin.sym} 7744 150 0 0 {name=l197 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 7744 170 0 0 {name=l198 lab=_0197_}
C {devices/lab_pin.sym} 7744 190 0 0 {name=l199 lab=net90}
C {devices/lab_pin.sym} 7924 150 0 1 {name=l200 lab=u_core_u_txf_count_0_}
C {devices/lab_pin.sym} 8284 150 0 0 {name=l201 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 8284 170 0 0 {name=l202 lab=_0198_}
C {devices/lab_pin.sym} 8284 190 0 0 {name=l203 lab=net90}
C {devices/lab_pin.sym} 8464 150 0 1 {name=l204 lab=u_core_u_txf_count_1_}
C {devices/lab_pin.sym} 8824 150 0 0 {name=l205 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 8824 170 0 0 {name=l206 lab=_0199_}
C {devices/lab_pin.sym} 8824 190 0 0 {name=l207 lab=net90}
C {devices/lab_pin.sym} 9004 150 0 1 {name=l208 lab=u_core_u_txf_count_2_}
C {devices/lab_pin.sym} 9364 150 0 0 {name=l209 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 9364 170 0 0 {name=l210 lab=_0200_}
C {devices/lab_pin.sym} 9364 190 0 0 {name=l211 lab=net90}
C {devices/lab_pin.sym} 9544 150 0 1 {name=l212 lab=u_core_u_txf_count_3_}
C {devices/lab_pin.sym} 9904 150 0 0 {name=l213 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 9904 170 0 0 {name=l214 lab=_0201_}
C {devices/lab_pin.sym} 9904 190 0 0 {name=l215 lab=net87}
C {devices/lab_pin.sym} 10084 150 0 1 {name=l216 lab=u_core_u_txf_wptr_0_}
C {devices/lab_pin.sym} 10444 150 0 0 {name=l217 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 10444 170 0 0 {name=l218 lab=_0202_}
C {devices/lab_pin.sym} 10444 190 0 0 {name=l219 lab=net87}
C {devices/lab_pin.sym} 10624 150 0 1 {name=l220 lab=u_core_u_txf_wptr_1_}
C {devices/lab_pin.sym} 10984 150 0 0 {name=l221 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 10984 170 0 0 {name=l222 lab=_0203_}
C {devices/lab_pin.sym} 10984 190 0 0 {name=l223 lab=net91}
C {devices/lab_pin.sym} 11164 150 0 1 {name=l224 lab=u_core_u_txf_wptr_2_}
C {devices/lab_pin.sym} 11524 150 0 0 {name=l225 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 11524 170 0 0 {name=l226 lab=_0204_}
C {devices/lab_pin.sym} 11524 190 0 0 {name=l227 lab=net93}
C {devices/lab_pin.sym} 11704 150 0 1 {name=l228 lab=u_core_u_txf_rptr_0_}
C {devices/lab_pin.sym} 12064 150 0 0 {name=l229 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 12064 170 0 0 {name=l230 lab=_0205_}
C {devices/lab_pin.sym} 12064 190 0 0 {name=l231 lab=net97}
C {devices/lab_pin.sym} 12244 150 0 1 {name=l232 lab=u_core_u_txf_rptr_1_}
C {devices/lab_pin.sym} 12604 150 0 0 {name=l233 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 12604 170 0 0 {name=l234 lab=_0206_}
C {devices/lab_pin.sym} 12604 190 0 0 {name=l235 lab=net97}
C {devices/lab_pin.sym} 12784 150 0 1 {name=l236 lab=u_core_u_txf_rptr_2_}
C {devices/lab_pin.sym} 13144 150 0 0 {name=l237 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 13144 170 0 0 {name=l238 lab=_0209_}
C {devices/lab_pin.sym} 13144 190 0 0 {name=l239 lab=net99}
C {devices/lab_pin.sym} 13324 150 0 1 {name=l240 lab=baud_div_0_}
C {devices/lab_pin.sym} 13684 150 0 0 {name=l241 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 13684 170 0 0 {name=l242 lab=_0211_}
C {devices/lab_pin.sym} 13684 190 0 0 {name=l243 lab=net99}
C {devices/lab_pin.sym} 13864 150 0 1 {name=l244 lab=baud_div_2_}
C {devices/lab_pin.sym} 14224 150 0 0 {name=l245 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 14224 170 0 0 {name=l246 lab=_0214_}
C {devices/lab_pin.sym} 14224 190 0 0 {name=l247 lab=net99}
C {devices/lab_pin.sym} 14404 150 0 1 {name=l248 lab=baud_div_5_}
C {devices/lab_pin.sym} 14764 150 0 0 {name=l249 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 14764 170 0 0 {name=l250 lab=_0215_}
C {devices/lab_pin.sym} 14764 190 0 0 {name=l251 lab=net99}
C {devices/lab_pin.sym} 14944 150 0 1 {name=l252 lab=baud_div_6_}
C {devices/lab_pin.sym} 15304 150 0 0 {name=l253 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 15304 170 0 0 {name=l254 lab=_0216_}
C {devices/lab_pin.sym} 15304 190 0 0 {name=l255 lab=net93}
C {devices/lab_pin.sym} 15484 150 0 1 {name=l256 lab=baud_div_7_}
C {devices/lab_pin.sym} 15844 150 0 0 {name=l257 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 15844 170 0 0 {name=l258 lab=_0217_}
C {devices/lab_pin.sym} 15844 190 0 0 {name=l259 lab=net99}
C {devices/lab_pin.sym} 16024 150 0 1 {name=l260 lab=baud_div_8_}
C {devices/lab_pin.sym} 16384 150 0 0 {name=l261 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 16384 170 0 0 {name=l262 lab=_0218_}
C {devices/lab_pin.sym} 16384 190 0 0 {name=l263 lab=net94}
C {devices/lab_pin.sym} 16564 150 0 1 {name=l264 lab=baud_div_9_}
C {devices/lab_pin.sym} 16924 150 0 0 {name=l265 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 16924 170 0 0 {name=l266 lab=_0219_}
C {devices/lab_pin.sym} 16924 190 0 0 {name=l267 lab=net94}
C {devices/lab_pin.sym} 17104 150 0 1 {name=l268 lab=baud_div_10_}
C {devices/lab_pin.sym} 17464 150 0 0 {name=l269 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 17464 170 0 0 {name=l270 lab=_0220_}
C {devices/lab_pin.sym} 17464 190 0 0 {name=l271 lab=net94}
C {devices/lab_pin.sym} 17644 150 0 1 {name=l272 lab=baud_div_11_}
C {devices/lab_pin.sym} 18004 150 0 0 {name=l273 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 18004 170 0 0 {name=l274 lab=_0221_}
C {devices/lab_pin.sym} 18004 190 0 0 {name=l275 lab=net94}
C {devices/lab_pin.sym} 18184 150 0 1 {name=l276 lab=baud_div_12_}
C {devices/lab_pin.sym} 18544 150 0 0 {name=l277 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 18544 170 0 0 {name=l278 lab=_0222_}
C {devices/lab_pin.sym} 18544 190 0 0 {name=l279 lab=net93}
C {devices/lab_pin.sym} 18724 150 0 1 {name=l280 lab=baud_div_13_}
C {devices/lab_pin.sym} 184 290 0 0 {name=l281 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 184 310 0 0 {name=l282 lab=_0223_}
C {devices/lab_pin.sym} 184 330 0 0 {name=l283 lab=net93}
C {devices/lab_pin.sym} 364 290 0 1 {name=l284 lab=baud_div_14_}
C {devices/lab_pin.sym} 724 290 0 0 {name=l285 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 724 310 0 0 {name=l286 lab=_0224_}
C {devices/lab_pin.sym} 724 330 0 0 {name=l287 lab=net93}
C {devices/lab_pin.sym} 904 290 0 1 {name=l288 lab=baud_div_15_}
C {devices/lab_pin.sym} 1264 290 0 0 {name=l289 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 1264 310 0 0 {name=l290 lab=_0225_}
C {devices/lab_pin.sym} 1264 330 0 0 {name=l291 lab=net98}
C {devices/lab_pin.sym} 1444 290 0 1 {name=l292 lab=irq_en_0_}
C {devices/lab_pin.sym} 1804 290 0 0 {name=l293 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 1804 310 0 0 {name=l294 lab=_0226_}
C {devices/lab_pin.sym} 1804 330 0 0 {name=l295 lab=net98}
C {devices/lab_pin.sym} 1984 290 0 1 {name=l296 lab=irq_en_1_}
C {devices/lab_pin.sym} 2344 290 0 0 {name=l297 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 2344 310 0 0 {name=l298 lab=_0227_}
C {devices/lab_pin.sym} 2344 330 0 0 {name=l299 lab=net98}
C {devices/lab_pin.sym} 2524 290 0 1 {name=l300 lab=irq_en_2_}
C {devices/lab_pin.sym} 2884 290 0 0 {name=l301 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 2884 310 0 0 {name=l302 lab=_0001_}
C {devices/lab_pin.sym} 2884 330 0 0 {name=l303 lab=net102}
C {devices/lab_pin.sym} 3064 290 0 1 {name=l304 lab=u_core_rstate_1_}
C {devices/lab_pin.sym} 3424 290 0 0 {name=l305 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 3424 310 0 0 {name=l306 lab=_0002_}
C {devices/lab_pin.sym} 3424 330 0 0 {name=l307 lab=net103}
C {devices/lab_pin.sym} 3604 290 0 1 {name=l308 lab=u_core_rstate_2_}
C {devices/lab_pin.sym} 3964 290 0 0 {name=l309 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 3964 310 0 0 {name=l310 lab=_0003_}
C {devices/lab_pin.sym} 3964 330 0 0 {name=l311 lab=net100}
C {devices/lab_pin.sym} 4144 290 0 1 {name=l312 lab=u_core_rstate_3_}
C {devices/lab_pin.sym} 4504 290 0 0 {name=l313 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 4504 310 0 0 {name=l314 lab=_0004_}
C {devices/lab_pin.sym} 4504 330 0 0 {name=l315 lab=net103}
C {devices/lab_pin.sym} 4684 290 0 1 {name=l316 lab=u_core_rstate_4_}
C {devices/lab_pin.sym} 5044 290 0 0 {name=l317 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 5044 310 0 0 {name=l318 lab=_0007_}
C {devices/lab_pin.sym} 5044 330 0 0 {name=l319 lab=net107}
C {devices/lab_pin.sym} 5224 290 0 1 {name=l320 lab=u_core_rx_pcnt_0_}
C {devices/lab_pin.sym} 5584 290 0 0 {name=l321 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 5584 310 0 0 {name=l322 lab=_0014_}
C {devices/lab_pin.sym} 5584 330 0 0 {name=l323 lab=net106}
C {devices/lab_pin.sym} 5764 290 0 1 {name=l324 lab=u_core_rx_pcnt_1_}
C {devices/lab_pin.sym} 6124 290 0 0 {name=l325 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 6124 310 0 0 {name=l326 lab=_0015_}
C {devices/lab_pin.sym} 6124 330 0 0 {name=l327 lab=net107}
C {devices/lab_pin.sym} 6304 290 0 1 {name=l328 lab=u_core_rx_pcnt_2_}
C {devices/lab_pin.sym} 6664 290 0 0 {name=l329 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 6664 310 0 0 {name=l330 lab=_0016_}
C {devices/lab_pin.sym} 6664 330 0 0 {name=l331 lab=net107}
C {devices/lab_pin.sym} 6844 290 0 1 {name=l332 lab=u_core_rx_pcnt_3_}
C {devices/lab_pin.sym} 7204 290 0 0 {name=l333 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 7204 310 0 0 {name=l334 lab=_0017_}
C {devices/lab_pin.sym} 7204 330 0 0 {name=l335 lab=net107}
C {devices/lab_pin.sym} 7384 290 0 1 {name=l336 lab=u_core_rx_pcnt_4_}
C {devices/lab_pin.sym} 7744 290 0 0 {name=l337 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 7744 310 0 0 {name=l338 lab=_0018_}
C {devices/lab_pin.sym} 7744 330 0 0 {name=l339 lab=net107}
C {devices/lab_pin.sym} 7924 290 0 1 {name=l340 lab=u_core_rx_pcnt_5_}
C {devices/lab_pin.sym} 8284 290 0 0 {name=l341 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 8284 310 0 0 {name=l342 lab=_0019_}
C {devices/lab_pin.sym} 8284 330 0 0 {name=l343 lab=net108}
C {devices/lab_pin.sym} 8464 290 0 1 {name=l344 lab=u_core_rx_pcnt_6_}
C {devices/lab_pin.sym} 8824 290 0 0 {name=l345 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 8824 310 0 0 {name=l346 lab=_0020_}
C {devices/lab_pin.sym} 8824 330 0 0 {name=l347 lab=net109}
C {devices/lab_pin.sym} 9004 290 0 1 {name=l348 lab=u_core_rx_pcnt_7_}
C {devices/lab_pin.sym} 9364 290 0 0 {name=l349 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 9364 310 0 0 {name=l350 lab=_0021_}
C {devices/lab_pin.sym} 9364 330 0 0 {name=l351 lab=net109}
C {devices/lab_pin.sym} 9544 290 0 1 {name=l352 lab=u_core_rx_pcnt_8_}
C {devices/lab_pin.sym} 9904 290 0 0 {name=l353 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 9904 310 0 0 {name=l354 lab=_0022_}
C {devices/lab_pin.sym} 9904 330 0 0 {name=l355 lab=net109}
C {devices/lab_pin.sym} 10084 290 0 1 {name=l356 lab=u_core_rx_pcnt_9_}
C {devices/lab_pin.sym} 10444 290 0 0 {name=l357 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 10444 310 0 0 {name=l358 lab=_0008_}
C {devices/lab_pin.sym} 10444 330 0 0 {name=l359 lab=net109}
C {devices/lab_pin.sym} 10624 290 0 1 {name=l360 lab=u_core_rx_pcnt_10_}
C {devices/lab_pin.sym} 10984 290 0 0 {name=l361 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 10984 310 0 0 {name=l362 lab=_0009_}
C {devices/lab_pin.sym} 10984 330 0 0 {name=l363 lab=net109}
C {devices/lab_pin.sym} 11164 290 0 1 {name=l364 lab=u_core_rx_pcnt_11_}
C {devices/lab_pin.sym} 11524 290 0 0 {name=l365 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 11524 310 0 0 {name=l366 lab=_0010_}
C {devices/lab_pin.sym} 11524 330 0 0 {name=l367 lab=net108}
C {devices/lab_pin.sym} 11704 290 0 1 {name=l368 lab=u_core_rx_pcnt_12_}
C {devices/lab_pin.sym} 12064 290 0 0 {name=l369 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 12064 310 0 0 {name=l370 lab=_0011_}
C {devices/lab_pin.sym} 12064 330 0 0 {name=l371 lab=net108}
C {devices/lab_pin.sym} 12244 290 0 1 {name=l372 lab=u_core_rx_pcnt_13_}
C {devices/lab_pin.sym} 12604 290 0 0 {name=l373 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 12604 310 0 0 {name=l374 lab=_0012_}
C {devices/lab_pin.sym} 12604 330 0 0 {name=l375 lab=net108}
C {devices/lab_pin.sym} 12784 290 0 1 {name=l376 lab=u_core_rx_pcnt_14_}
C {devices/lab_pin.sym} 13144 290 0 0 {name=l377 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 13144 310 0 0 {name=l378 lab=_0013_}
C {devices/lab_pin.sym} 13144 330 0 0 {name=l379 lab=net108}
C {devices/lab_pin.sym} 13324 290 0 1 {name=l380 lab=u_core_rx_pcnt_15_}
C {devices/lab_pin.sym} 13684 290 0 0 {name=l381 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 13684 310 0 0 {name=l382 lab=_0023_}
C {devices/lab_pin.sym} 13684 330 0 0 {name=l383 lab=net92}
C {devices/lab_pin.sym} 13864 290 0 1 {name=l384 lab=u_core_rx_push}
C {devices/lab_pin.sym} 14224 290 0 0 {name=l385 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 14224 310 0 0 {name=l386 lab=_0006_}
C {devices/lab_pin.sym} 14224 330 0 0 {name=l387 lab=net100}
C {devices/lab_pin.sym} 14404 290 0 1 {name=l388 lab=overrun}
C {devices/lab_pin.sym} 14764 290 0 0 {name=l389 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 14764 310 0 0 {name=l390 lab=_0005_}
C {devices/lab_pin.sym} 14764 330 0 0 {name=l391 lab=net100}
C {devices/lab_pin.sym} 14944 290 0 1 {name=l392 lab=frame_err}
C {devices/lab_pin.sym} 15304 290 0 0 {name=l393 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 15304 310 0 0 {name=l394 lab=_0024_}
C {devices/lab_pin.sym} 15304 330 0 0 {name=l395 lab=net105}
C {devices/lab_pin.sym} 15484 290 0 1 {name=l396 lab=u_core_tx_busy}
C {devices/lab_pin.sym} 15844 290 0 0 {name=l397 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 15844 310 0 0 {name=l398 lab=_0207_}
C {devices/lab_pin.sym} 15844 330 0 0 {name=l399 lab=net90}
C {devices/lab_pin.sym} 16024 290 0 1 {name=l400 lab=tx_en}
C {devices/lab_pin.sym} 16384 290 0 0 {name=l401 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 16384 310 0 0 {name=l402 lab=_0208_}
C {devices/lab_pin.sym} 16384 330 0 0 {name=l403 lab=net92}
C {devices/lab_pin.sym} 16564 290 0 1 {name=l404 lab=rx_en}
C {devices/lab_pin.sym} 16924 290 0 0 {name=l405 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 16924 310 0 0 {name=l406 lab=_0210_}
C {devices/lab_pin.sym} 16924 330 0 0 {name=l407 lab=net99}
C {devices/lab_pin.sym} 17104 290 0 1 {name=l408 lab=baud_div_1_}
C {devices/lab_pin.sym} 17464 290 0 0 {name=l409 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 17464 310 0 0 {name=l410 lab=_0212_}
C {devices/lab_pin.sym} 17464 330 0 0 {name=l411 lab=net99}
C {devices/lab_pin.sym} 17644 290 0 1 {name=l412 lab=baud_div_3_}
C {devices/lab_pin.sym} 18004 290 0 0 {name=l413 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 18004 310 0 0 {name=l414 lab=_0213_}
C {devices/lab_pin.sym} 18004 330 0 0 {name=l415 lab=net92}
C {devices/lab_pin.sym} 18184 290 0 1 {name=l416 lab=baud_div_4_}
C {devices/lab_pin.sym} 18544 290 0 0 {name=l417 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 18544 310 0 0 {name=l418 lab=_0000_}
C {devices/lab_pin.sym} 18544 330 0 0 {name=l419 lab=net100}
C {devices/lab_pin.sym} 18724 290 0 1 {name=l420 lab=u_core_rstate_0_}
C {devices/lab_pin.sym} 184 430 0 0 {name=l421 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 184 450 0 0 {name=l422 lab=net31}
C {devices/lab_pin.sym} 184 470 0 0 {name=l423 lab=net97}
C {devices/lab_pin.sym} 364 430 0 1 {name=l424 lab=u_core_rxd_q_0_}
C {devices/lab_pin.sym} 724 430 0 0 {name=l425 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 724 450 0 0 {name=l426 lab=net133}
C {devices/lab_pin.sym} 724 470 0 0 {name=l427 lab=net100}
C {devices/lab_pin.sym} 904 430 0 1 {name=l428 lab=u_core_rxd_q_1_}
C {devices/lab_pin.sym} 1264 430 0 0 {name=l429 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 1264 450 0 0 {name=l430 lab=net329}
C {devices/lab_pin.sym} 1264 470 0 0 {name=l431 lab=net105}
C {devices/lab_pin.sym} 1444 430 0 1 {name=l432 lab=u_core_tx_sr_0_}
C {devices/lab_pin.sym} 1804 430 0 0 {name=l433 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 1804 450 0 0 {name=l434 lab=_0229_}
C {devices/lab_pin.sym} 1804 470 0 0 {name=l435 lab=net96}
C {devices/lab_pin.sym} 1984 430 0 1 {name=l436 lab=u_core_tx_sr_1_}
C {devices/lab_pin.sym} 2344 430 0 0 {name=l437 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 2344 450 0 0 {name=l438 lab=_0230_}
C {devices/lab_pin.sym} 2344 470 0 0 {name=l439 lab=net96}
C {devices/lab_pin.sym} 2524 430 0 1 {name=l440 lab=u_core_tx_sr_2_}
C {devices/lab_pin.sym} 2884 430 0 0 {name=l441 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 2884 450 0 0 {name=l442 lab=_0231_}
C {devices/lab_pin.sym} 2884 470 0 0 {name=l443 lab=net96}
C {devices/lab_pin.sym} 3064 430 0 1 {name=l444 lab=u_core_tx_sr_3_}
C {devices/lab_pin.sym} 3424 430 0 0 {name=l445 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 3424 450 0 0 {name=l446 lab=_0232_}
C {devices/lab_pin.sym} 3424 470 0 0 {name=l447 lab=net95}
C {devices/lab_pin.sym} 3604 430 0 1 {name=l448 lab=u_core_tx_sr_4_}
C {devices/lab_pin.sym} 3964 430 0 0 {name=l449 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 3964 450 0 0 {name=l450 lab=_0233_}
C {devices/lab_pin.sym} 3964 470 0 0 {name=l451 lab=net95}
C {devices/lab_pin.sym} 4144 430 0 1 {name=l452 lab=u_core_tx_sr_5_}
C {devices/lab_pin.sym} 4504 430 0 0 {name=l453 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 4504 450 0 0 {name=l454 lab=_0234_}
C {devices/lab_pin.sym} 4504 470 0 0 {name=l455 lab=net97}
C {devices/lab_pin.sym} 4684 430 0 1 {name=l456 lab=u_core_tx_sr_6_}
C {devices/lab_pin.sym} 5044 430 0 0 {name=l457 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 5044 450 0 0 {name=l458 lab=_0235_}
C {devices/lab_pin.sym} 5044 470 0 0 {name=l459 lab=net97}
C {devices/lab_pin.sym} 5224 430 0 1 {name=l460 lab=u_core_tx_sr_7_}
C {devices/lab_pin.sym} 5584 430 0 0 {name=l461 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 5584 450 0 0 {name=l462 lab=_0236_}
C {devices/lab_pin.sym} 5584 470 0 0 {name=l463 lab=net93}
C {devices/lab_pin.sym} 5764 430 0 1 {name=l464 lab=u_core_tx_sr_8_}
C {devices/lab_pin.sym} 6124 430 0 0 {name=l465 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 6124 450 0 0 {name=l466 lab=net277}
C {devices/lab_pin.sym} 6304 430 0 1 {name=l467 lab=u_core_u_rxf_mem_0__5_}
C {devices/lab_pin.sym} 6664 430 0 0 {name=l468 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 6664 450 0 0 {name=l469 lab=_0026_}
C {devices/lab_pin.sym} 6844 430 0 1 {name=l470 lab=u_core_u_rxf_mem_0__6_}
C {devices/lab_pin.sym} 7204 430 0 0 {name=l471 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 7204 450 0 0 {name=l472 lab=_0027_}
C {devices/lab_pin.sym} 7384 430 0 1 {name=l473 lab=u_core_u_rxf_mem_0__7_}
C {devices/lab_pin.sym} 7744 430 0 0 {name=l474 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 7744 450 0 0 {name=l475 lab=net137}
C {devices/lab_pin.sym} 7924 430 0 1 {name=l476 lab=u_core_u_rxf_mem_1__0_}
C {devices/lab_pin.sym} 8284 430 0 0 {name=l477 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 8284 450 0 0 {name=l478 lab=_0029_}
C {devices/lab_pin.sym} 8464 430 0 1 {name=l479 lab=u_core_u_rxf_mem_1__1_}
C {devices/lab_pin.sym} 8824 430 0 0 {name=l480 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 8824 450 0 0 {name=l481 lab=net185}
C {devices/lab_pin.sym} 9004 430 0 1 {name=l482 lab=u_core_u_rxf_mem_1__2_}
C {devices/lab_pin.sym} 9364 430 0 0 {name=l483 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 9364 450 0 0 {name=l484 lab=net152}
C {devices/lab_pin.sym} 9544 430 0 1 {name=l485 lab=u_core_u_rxf_mem_1__3_}
C {devices/lab_pin.sym} 9904 430 0 0 {name=l486 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 9904 450 0 0 {name=l487 lab=_0032_}
C {devices/lab_pin.sym} 10084 430 0 1 {name=l488 lab=u_core_u_rxf_mem_1__4_}
C {devices/lab_pin.sym} 10444 430 0 0 {name=l489 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 10444 450 0 0 {name=l490 lab=net188}
C {devices/lab_pin.sym} 10624 430 0 1 {name=l491 lab=u_core_u_rxf_mem_1__5_}
C {devices/lab_pin.sym} 10984 430 0 0 {name=l492 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 10984 450 0 0 {name=l493 lab=net235}
C {devices/lab_pin.sym} 11164 430 0 1 {name=l494 lab=u_core_u_rxf_mem_1__6_}
C {devices/lab_pin.sym} 11524 430 0 0 {name=l495 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 11524 450 0 0 {name=l496 lab=_0035_}
C {devices/lab_pin.sym} 11704 430 0 1 {name=l497 lab=u_core_u_rxf_mem_1__7_}
C {devices/lab_pin.sym} 12064 430 0 0 {name=l498 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 12064 450 0 0 {name=l499 lab=net139}
C {devices/lab_pin.sym} 12244 430 0 1 {name=l500 lab=u_core_u_rxf_mem_2__0_}
C {devices/lab_pin.sym} 12604 430 0 0 {name=l501 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 12604 450 0 0 {name=l502 lab=_0037_}
C {devices/lab_pin.sym} 12784 430 0 1 {name=l503 lab=u_core_u_rxf_mem_2__1_}
C {devices/lab_pin.sym} 13144 430 0 0 {name=l504 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 13144 450 0 0 {name=l505 lab=net154}
C {devices/lab_pin.sym} 13324 430 0 1 {name=l506 lab=u_core_u_rxf_mem_2__2_}
C {devices/lab_pin.sym} 13684 430 0 0 {name=l507 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 13684 450 0 0 {name=l508 lab=net150}
C {devices/lab_pin.sym} 13864 430 0 1 {name=l509 lab=u_core_u_rxf_mem_2__3_}
C {devices/lab_pin.sym} 14224 430 0 0 {name=l510 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 14224 450 0 0 {name=l511 lab=_0040_}
C {devices/lab_pin.sym} 14404 430 0 1 {name=l512 lab=u_core_u_rxf_mem_2__4_}
C {devices/lab_pin.sym} 14764 430 0 0 {name=l513 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 14764 450 0 0 {name=l514 lab=net141}
C {devices/lab_pin.sym} 14944 430 0 1 {name=l515 lab=u_core_u_rxf_mem_2__5_}
C {devices/lab_pin.sym} 15304 430 0 0 {name=l516 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 15304 450 0 0 {name=l517 lab=_0042_}
C {devices/lab_pin.sym} 15484 430 0 1 {name=l518 lab=u_core_u_rxf_mem_2__6_}
C {devices/lab_pin.sym} 15844 430 0 0 {name=l519 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 15844 450 0 0 {name=l520 lab=_0043_}
C {devices/lab_pin.sym} 16024 430 0 1 {name=l521 lab=u_core_u_rxf_mem_2__7_}
C {devices/lab_pin.sym} 16384 430 0 0 {name=l522 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 16384 450 0 0 {name=l523 lab=net284}
C {devices/lab_pin.sym} 16564 430 0 1 {name=l524 lab=u_core_u_rxf_mem_3__0_}
C {devices/lab_pin.sym} 16924 430 0 0 {name=l525 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 16924 450 0 0 {name=l526 lab=_0045_}
C {devices/lab_pin.sym} 17104 430 0 1 {name=l527 lab=u_core_u_rxf_mem_3__1_}
C {devices/lab_pin.sym} 17464 430 0 0 {name=l528 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 17464 450 0 0 {name=l529 lab=net171}
C {devices/lab_pin.sym} 17644 430 0 1 {name=l530 lab=u_core_u_rxf_mem_3__2_}
C {devices/lab_pin.sym} 18004 430 0 0 {name=l531 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 18004 450 0 0 {name=l532 lab=net146}
C {devices/lab_pin.sym} 18184 430 0 1 {name=l533 lab=u_core_u_rxf_mem_3__3_}
C {devices/lab_pin.sym} 18544 430 0 0 {name=l534 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 18544 450 0 0 {name=l535 lab=_0048_}
C {devices/lab_pin.sym} 18724 430 0 1 {name=l536 lab=u_core_u_rxf_mem_3__4_}
C {devices/lab_pin.sym} 184 570 0 0 {name=l537 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 184 590 0 0 {name=l538 lab=net247}
C {devices/lab_pin.sym} 364 570 0 1 {name=l539 lab=u_core_u_rxf_mem_3__5_}
C {devices/lab_pin.sym} 724 570 0 0 {name=l540 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 724 590 0 0 {name=l541 lab=net196}
C {devices/lab_pin.sym} 904 570 0 1 {name=l542 lab=u_core_u_rxf_mem_3__6_}
C {devices/lab_pin.sym} 1264 570 0 0 {name=l543 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 1264 590 0 0 {name=l544 lab=_0051_}
C {devices/lab_pin.sym} 1444 570 0 1 {name=l545 lab=u_core_u_rxf_mem_3__7_}
C {devices/lab_pin.sym} 1804 570 0 0 {name=l546 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 1804 590 0 0 {name=l547 lab=net269}
C {devices/lab_pin.sym} 1984 570 0 1 {name=l548 lab=u_core_u_rxf_mem_4__0_}
C {devices/lab_pin.sym} 2344 570 0 0 {name=l549 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 2344 590 0 0 {name=l550 lab=_0053_}
C {devices/lab_pin.sym} 2524 570 0 1 {name=l551 lab=u_core_u_rxf_mem_4__1_}
C {devices/lab_pin.sym} 2884 570 0 0 {name=l552 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 2884 590 0 0 {name=l553 lab=net213}
C {devices/lab_pin.sym} 3064 570 0 1 {name=l554 lab=u_core_u_rxf_mem_4__2_}
C {devices/lab_pin.sym} 3424 570 0 0 {name=l555 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 3424 590 0 0 {name=l556 lab=net271}
C {devices/lab_pin.sym} 3604 570 0 1 {name=l557 lab=u_core_u_rxf_mem_4__3_}
C {devices/lab_pin.sym} 3964 570 0 0 {name=l558 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 3964 590 0 0 {name=l559 lab=net215}
C {devices/lab_pin.sym} 4144 570 0 1 {name=l560 lab=u_core_u_rxf_mem_4__4_}
C {devices/lab_pin.sym} 4504 570 0 0 {name=l561 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 4504 590 0 0 {name=l562 lab=net295}
C {devices/lab_pin.sym} 4684 570 0 1 {name=l563 lab=u_core_u_rxf_mem_4__5_}
C {devices/lab_pin.sym} 5044 570 0 0 {name=l564 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 5044 590 0 0 {name=l565 lab=_0058_}
C {devices/lab_pin.sym} 5224 570 0 1 {name=l566 lab=u_core_u_rxf_mem_4__6_}
C {devices/lab_pin.sym} 5584 570 0 0 {name=l567 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 5584 590 0 0 {name=l568 lab=_0059_}
C {devices/lab_pin.sym} 5764 570 0 1 {name=l569 lab=u_core_u_rxf_mem_4__7_}
C {devices/lab_pin.sym} 6124 570 0 0 {name=l570 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 6124 590 0 0 {name=l571 lab=net165}
C {devices/lab_pin.sym} 6304 570 0 1 {name=l572 lab=u_core_u_rxf_mem_5__0_}
C {devices/lab_pin.sym} 6664 570 0 0 {name=l573 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 6664 590 0 0 {name=l574 lab=_0061_}
C {devices/lab_pin.sym} 6844 570 0 1 {name=l575 lab=u_core_u_rxf_mem_5__1_}
C {devices/lab_pin.sym} 7204 570 0 0 {name=l576 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 7204 590 0 0 {name=l577 lab=net254}
C {devices/lab_pin.sym} 7384 570 0 1 {name=l578 lab=u_core_u_rxf_mem_5__2_}
C {devices/lab_pin.sym} 7744 570 0 0 {name=l579 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 7744 590 0 0 {name=l580 lab=net280}
C {devices/lab_pin.sym} 7924 570 0 1 {name=l581 lab=u_core_u_rxf_mem_5__3_}
C {devices/lab_pin.sym} 8284 570 0 0 {name=l582 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 8284 590 0 0 {name=l583 lab=_0064_}
C {devices/lab_pin.sym} 8464 570 0 1 {name=l584 lab=u_core_u_rxf_mem_5__4_}
C {devices/lab_pin.sym} 8824 570 0 0 {name=l585 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 8824 590 0 0 {name=l586 lab=net210}
C {devices/lab_pin.sym} 9004 570 0 1 {name=l587 lab=u_core_u_rxf_mem_5__5_}
C {devices/lab_pin.sym} 9364 570 0 0 {name=l588 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 9364 590 0 0 {name=l589 lab=_0066_}
C {devices/lab_pin.sym} 9544 570 0 1 {name=l590 lab=u_core_u_rxf_mem_5__6_}
C {devices/lab_pin.sym} 9904 570 0 0 {name=l591 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 9904 590 0 0 {name=l592 lab=_0067_}
C {devices/lab_pin.sym} 10084 570 0 1 {name=l593 lab=u_core_u_rxf_mem_5__7_}
C {devices/lab_pin.sym} 10444 570 0 0 {name=l594 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 10444 590 0 0 {name=l595 lab=net244}
C {devices/lab_pin.sym} 10624 570 0 1 {name=l596 lab=u_core_u_rxf_mem_6__0_}
C {devices/lab_pin.sym} 10984 570 0 0 {name=l597 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 10984 590 0 0 {name=l598 lab=_0069_}
C {devices/lab_pin.sym} 11164 570 0 1 {name=l599 lab=u_core_u_rxf_mem_6__1_}
C {devices/lab_pin.sym} 11524 570 0 0 {name=l600 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 11524 590 0 0 {name=l601 lab=net291}
C {devices/lab_pin.sym} 11704 570 0 1 {name=l602 lab=u_core_u_rxf_mem_6__2_}
C {devices/lab_pin.sym} 12064 570 0 0 {name=l603 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 12064 590 0 0 {name=l604 lab=net220}
C {devices/lab_pin.sym} 12244 570 0 1 {name=l605 lab=u_core_u_rxf_mem_6__3_}
C {devices/lab_pin.sym} 12604 570 0 0 {name=l606 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 12604 590 0 0 {name=l607 lab=net224}
C {devices/lab_pin.sym} 12784 570 0 1 {name=l608 lab=u_core_u_rxf_mem_6__4_}
C {devices/lab_pin.sym} 13144 570 0 0 {name=l609 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 13144 590 0 0 {name=l610 lab=net238}
C {devices/lab_pin.sym} 13324 570 0 1 {name=l611 lab=u_core_u_rxf_mem_6__5_}
C {devices/lab_pin.sym} 13684 570 0 0 {name=l612 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 13684 590 0 0 {name=l613 lab=_0074_}
C {devices/lab_pin.sym} 13864 570 0 1 {name=l614 lab=u_core_u_rxf_mem_6__6_}
C {devices/lab_pin.sym} 14224 570 0 0 {name=l615 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 14224 590 0 0 {name=l616 lab=net169}
C {devices/lab_pin.sym} 14404 570 0 1 {name=l617 lab=u_core_u_rxf_mem_6__7_}
C {devices/lab_pin.sym} 14764 570 0 0 {name=l618 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 14764 590 0 0 {name=l619 lab=net263}
C {devices/lab_pin.sym} 14944 570 0 1 {name=l620 lab=u_core_u_rxf_mem_7__0_}
C {devices/lab_pin.sym} 15304 570 0 0 {name=l621 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 15304 590 0 0 {name=l622 lab=net251}
C {devices/lab_pin.sym} 15484 570 0 1 {name=l623 lab=u_core_u_rxf_mem_7__1_}
C {devices/lab_pin.sym} 15844 570 0 0 {name=l624 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 15844 590 0 0 {name=l625 lab=net202}
C {devices/lab_pin.sym} 16024 570 0 1 {name=l626 lab=u_core_u_rxf_mem_7__2_}
C {devices/lab_pin.sym} 16384 570 0 0 {name=l627 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 16384 590 0 0 {name=l628 lab=net303}
C {devices/lab_pin.sym} 16564 570 0 1 {name=l629 lab=u_core_u_rxf_mem_7__3_}
C {devices/lab_pin.sym} 16924 570 0 0 {name=l630 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 16924 590 0 0 {name=l631 lab=net267}
C {devices/lab_pin.sym} 17104 570 0 1 {name=l632 lab=u_core_u_rxf_mem_7__4_}
C {devices/lab_pin.sym} 17464 570 0 0 {name=l633 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 17464 590 0 0 {name=l634 lab=net298}
C {devices/lab_pin.sym} 17644 570 0 1 {name=l635 lab=u_core_u_rxf_mem_7__5_}
C {devices/lab_pin.sym} 18004 570 0 0 {name=l636 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 18004 590 0 0 {name=l637 lab=_0082_}
C {devices/lab_pin.sym} 18184 570 0 1 {name=l638 lab=u_core_u_rxf_mem_7__6_}
C {devices/lab_pin.sym} 18544 570 0 0 {name=l639 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 18544 590 0 0 {name=l640 lab=net198}
C {devices/lab_pin.sym} 18724 570 0 1 {name=l641 lab=u_core_u_rxf_mem_7__7_}
C {devices/lab_pin.sym} 184 710 0 0 {name=l642 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 184 730 0 0 {name=l643 lab=_0084_}
C {devices/lab_pin.sym} 364 710 0 1 {name=l644 lab=u_core_u_txf_mem_0__0_}
C {devices/lab_pin.sym} 724 710 0 0 {name=l645 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 724 730 0 0 {name=l646 lab=_0085_}
C {devices/lab_pin.sym} 904 710 0 1 {name=l647 lab=u_core_u_txf_mem_0__1_}
C {devices/lab_pin.sym} 1264 710 0 0 {name=l648 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 1264 730 0 0 {name=l649 lab=_0086_}
C {devices/lab_pin.sym} 1444 710 0 1 {name=l650 lab=u_core_u_txf_mem_0__2_}
C {devices/lab_pin.sym} 1804 710 0 0 {name=l651 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 1804 730 0 0 {name=l652 lab=_0087_}
C {devices/lab_pin.sym} 1984 710 0 1 {name=l653 lab=u_core_u_txf_mem_0__3_}
C {devices/lab_pin.sym} 2344 710 0 0 {name=l654 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 2344 730 0 0 {name=l655 lab=_0088_}
C {devices/lab_pin.sym} 2524 710 0 1 {name=l656 lab=u_core_u_txf_mem_0__4_}
C {devices/lab_pin.sym} 2884 710 0 0 {name=l657 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 2884 730 0 0 {name=l658 lab=_0089_}
C {devices/lab_pin.sym} 3064 710 0 1 {name=l659 lab=u_core_u_txf_mem_0__5_}
C {devices/lab_pin.sym} 3424 710 0 0 {name=l660 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 3424 730 0 0 {name=l661 lab=_0090_}
C {devices/lab_pin.sym} 3604 710 0 1 {name=l662 lab=u_core_u_txf_mem_0__6_}
C {devices/lab_pin.sym} 3964 710 0 0 {name=l663 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 3964 730 0 0 {name=l664 lab=_0091_}
C {devices/lab_pin.sym} 4144 710 0 1 {name=l665 lab=u_core_u_txf_mem_0__7_}
C {devices/lab_pin.sym} 4504 710 0 0 {name=l666 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 4504 730 0 0 {name=l667 lab=_0092_}
C {devices/lab_pin.sym} 4684 710 0 1 {name=l668 lab=u_core_u_txf_mem_1__0_}
C {devices/lab_pin.sym} 5044 710 0 0 {name=l669 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 5044 730 0 0 {name=l670 lab=_0093_}
C {devices/lab_pin.sym} 5224 710 0 1 {name=l671 lab=u_core_u_txf_mem_1__1_}
C {devices/lab_pin.sym} 5584 710 0 0 {name=l672 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 5584 730 0 0 {name=l673 lab=_0094_}
C {devices/lab_pin.sym} 5764 710 0 1 {name=l674 lab=u_core_u_txf_mem_1__2_}
C {devices/lab_pin.sym} 6124 710 0 0 {name=l675 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 6124 730 0 0 {name=l676 lab=_0095_}
C {devices/lab_pin.sym} 6304 710 0 1 {name=l677 lab=u_core_u_txf_mem_1__3_}
C {devices/lab_pin.sym} 6664 710 0 0 {name=l678 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 6664 730 0 0 {name=l679 lab=_0096_}
C {devices/lab_pin.sym} 6844 710 0 1 {name=l680 lab=u_core_u_txf_mem_1__4_}
C {devices/lab_pin.sym} 7204 710 0 0 {name=l681 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 7204 730 0 0 {name=l682 lab=_0097_}
C {devices/lab_pin.sym} 7384 710 0 1 {name=l683 lab=u_core_u_txf_mem_1__5_}
C {devices/lab_pin.sym} 7744 710 0 0 {name=l684 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 7744 730 0 0 {name=l685 lab=_0098_}
C {devices/lab_pin.sym} 7924 710 0 1 {name=l686 lab=u_core_u_txf_mem_1__6_}
C {devices/lab_pin.sym} 8284 710 0 0 {name=l687 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 8284 730 0 0 {name=l688 lab=_0099_}
C {devices/lab_pin.sym} 8464 710 0 1 {name=l689 lab=u_core_u_txf_mem_1__7_}
C {devices/lab_pin.sym} 8824 710 0 0 {name=l690 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 8824 730 0 0 {name=l691 lab=_0100_}
C {devices/lab_pin.sym} 9004 710 0 1 {name=l692 lab=u_core_u_txf_mem_2__0_}
C {devices/lab_pin.sym} 9364 710 0 0 {name=l693 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 9364 730 0 0 {name=l694 lab=_0101_}
C {devices/lab_pin.sym} 9544 710 0 1 {name=l695 lab=u_core_u_txf_mem_2__1_}
C {devices/lab_pin.sym} 9904 710 0 0 {name=l696 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 9904 730 0 0 {name=l697 lab=_0102_}
C {devices/lab_pin.sym} 10084 710 0 1 {name=l698 lab=u_core_u_txf_mem_2__2_}
C {devices/lab_pin.sym} 10444 710 0 0 {name=l699 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 10444 730 0 0 {name=l700 lab=_0103_}
C {devices/lab_pin.sym} 10624 710 0 1 {name=l701 lab=u_core_u_txf_mem_2__3_}
C {devices/lab_pin.sym} 10984 710 0 0 {name=l702 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 10984 730 0 0 {name=l703 lab=_0104_}
C {devices/lab_pin.sym} 11164 710 0 1 {name=l704 lab=u_core_u_txf_mem_2__4_}
C {devices/lab_pin.sym} 11524 710 0 0 {name=l705 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 11524 730 0 0 {name=l706 lab=_0105_}
C {devices/lab_pin.sym} 11704 710 0 1 {name=l707 lab=u_core_u_txf_mem_2__5_}
C {devices/lab_pin.sym} 12064 710 0 0 {name=l708 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 12064 730 0 0 {name=l709 lab=_0106_}
C {devices/lab_pin.sym} 12244 710 0 1 {name=l710 lab=u_core_u_txf_mem_2__6_}
C {devices/lab_pin.sym} 12604 710 0 0 {name=l711 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 12604 730 0 0 {name=l712 lab=_0107_}
C {devices/lab_pin.sym} 12784 710 0 1 {name=l713 lab=u_core_u_txf_mem_2__7_}
C {devices/lab_pin.sym} 13144 710 0 0 {name=l714 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 13144 730 0 0 {name=l715 lab=_0108_}
C {devices/lab_pin.sym} 13324 710 0 1 {name=l716 lab=u_core_u_txf_mem_3__0_}
C {devices/lab_pin.sym} 13684 710 0 0 {name=l717 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 13684 730 0 0 {name=l718 lab=_0109_}
C {devices/lab_pin.sym} 13864 710 0 1 {name=l719 lab=u_core_u_txf_mem_3__1_}
C {devices/lab_pin.sym} 14224 710 0 0 {name=l720 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 14224 730 0 0 {name=l721 lab=_0110_}
C {devices/lab_pin.sym} 14404 710 0 1 {name=l722 lab=u_core_u_txf_mem_3__2_}
C {devices/lab_pin.sym} 14764 710 0 0 {name=l723 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 14764 730 0 0 {name=l724 lab=_0111_}
C {devices/lab_pin.sym} 14944 710 0 1 {name=l725 lab=u_core_u_txf_mem_3__3_}
C {devices/lab_pin.sym} 15304 710 0 0 {name=l726 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 15304 730 0 0 {name=l727 lab=_0112_}
C {devices/lab_pin.sym} 15484 710 0 1 {name=l728 lab=u_core_u_txf_mem_3__4_}
C {devices/lab_pin.sym} 15844 710 0 0 {name=l729 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 15844 730 0 0 {name=l730 lab=_0113_}
C {devices/lab_pin.sym} 16024 710 0 1 {name=l731 lab=u_core_u_txf_mem_3__5_}
C {devices/lab_pin.sym} 16384 710 0 0 {name=l732 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 16384 730 0 0 {name=l733 lab=_0114_}
C {devices/lab_pin.sym} 16564 710 0 1 {name=l734 lab=u_core_u_txf_mem_3__6_}
C {devices/lab_pin.sym} 16924 710 0 0 {name=l735 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 16924 730 0 0 {name=l736 lab=_0115_}
C {devices/lab_pin.sym} 17104 710 0 1 {name=l737 lab=u_core_u_txf_mem_3__7_}
C {devices/lab_pin.sym} 17464 710 0 0 {name=l738 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 17464 730 0 0 {name=l739 lab=_0116_}
C {devices/lab_pin.sym} 17644 710 0 1 {name=l740 lab=u_core_u_txf_mem_4__0_}
C {devices/lab_pin.sym} 18004 710 0 0 {name=l741 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 18004 730 0 0 {name=l742 lab=_0117_}
C {devices/lab_pin.sym} 18184 710 0 1 {name=l743 lab=u_core_u_txf_mem_4__1_}
C {devices/lab_pin.sym} 18544 710 0 0 {name=l744 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 18544 730 0 0 {name=l745 lab=_0118_}
C {devices/lab_pin.sym} 18724 710 0 1 {name=l746 lab=u_core_u_txf_mem_4__2_}
C {devices/lab_pin.sym} 184 850 0 0 {name=l747 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 184 870 0 0 {name=l748 lab=_0119_}
C {devices/lab_pin.sym} 364 850 0 1 {name=l749 lab=u_core_u_txf_mem_4__3_}
C {devices/lab_pin.sym} 724 850 0 0 {name=l750 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 724 870 0 0 {name=l751 lab=_0120_}
C {devices/lab_pin.sym} 904 850 0 1 {name=l752 lab=u_core_u_txf_mem_4__4_}
C {devices/lab_pin.sym} 1264 850 0 0 {name=l753 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 1264 870 0 0 {name=l754 lab=_0121_}
C {devices/lab_pin.sym} 1444 850 0 1 {name=l755 lab=u_core_u_txf_mem_4__5_}
C {devices/lab_pin.sym} 1804 850 0 0 {name=l756 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 1804 870 0 0 {name=l757 lab=_0122_}
C {devices/lab_pin.sym} 1984 850 0 1 {name=l758 lab=u_core_u_txf_mem_4__6_}
C {devices/lab_pin.sym} 2344 850 0 0 {name=l759 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 2344 870 0 0 {name=l760 lab=_0123_}
C {devices/lab_pin.sym} 2524 850 0 1 {name=l761 lab=u_core_u_txf_mem_4__7_}
C {devices/lab_pin.sym} 2884 850 0 0 {name=l762 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 2884 870 0 0 {name=l763 lab=_0124_}
C {devices/lab_pin.sym} 3064 850 0 1 {name=l764 lab=u_core_u_txf_mem_5__0_}
C {devices/lab_pin.sym} 3424 850 0 0 {name=l765 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 3424 870 0 0 {name=l766 lab=_0125_}
C {devices/lab_pin.sym} 3604 850 0 1 {name=l767 lab=u_core_u_txf_mem_5__1_}
C {devices/lab_pin.sym} 3964 850 0 0 {name=l768 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 3964 870 0 0 {name=l769 lab=_0126_}
C {devices/lab_pin.sym} 4144 850 0 1 {name=l770 lab=u_core_u_txf_mem_5__2_}
C {devices/lab_pin.sym} 4504 850 0 0 {name=l771 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 4504 870 0 0 {name=l772 lab=_0127_}
C {devices/lab_pin.sym} 4684 850 0 1 {name=l773 lab=u_core_u_txf_mem_5__3_}
C {devices/lab_pin.sym} 5044 850 0 0 {name=l774 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 5044 870 0 0 {name=l775 lab=_0128_}
C {devices/lab_pin.sym} 5224 850 0 1 {name=l776 lab=u_core_u_txf_mem_5__4_}
C {devices/lab_pin.sym} 5584 850 0 0 {name=l777 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 5584 870 0 0 {name=l778 lab=_0129_}
C {devices/lab_pin.sym} 5764 850 0 1 {name=l779 lab=u_core_u_txf_mem_5__5_}
C {devices/lab_pin.sym} 6124 850 0 0 {name=l780 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 6124 870 0 0 {name=l781 lab=_0130_}
C {devices/lab_pin.sym} 6304 850 0 1 {name=l782 lab=u_core_u_txf_mem_5__6_}
C {devices/lab_pin.sym} 6664 850 0 0 {name=l783 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 6664 870 0 0 {name=l784 lab=_0131_}
C {devices/lab_pin.sym} 6844 850 0 1 {name=l785 lab=u_core_u_txf_mem_5__7_}
C {devices/lab_pin.sym} 7204 850 0 0 {name=l786 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 7204 870 0 0 {name=l787 lab=_0132_}
C {devices/lab_pin.sym} 7384 850 0 1 {name=l788 lab=u_core_u_txf_mem_6__0_}
C {devices/lab_pin.sym} 7744 850 0 0 {name=l789 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 7744 870 0 0 {name=l790 lab=_0133_}
C {devices/lab_pin.sym} 7924 850 0 1 {name=l791 lab=u_core_u_txf_mem_6__1_}
C {devices/lab_pin.sym} 8284 850 0 0 {name=l792 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 8284 870 0 0 {name=l793 lab=_0134_}
C {devices/lab_pin.sym} 8464 850 0 1 {name=l794 lab=u_core_u_txf_mem_6__2_}
C {devices/lab_pin.sym} 8824 850 0 0 {name=l795 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 8824 870 0 0 {name=l796 lab=_0135_}
C {devices/lab_pin.sym} 9004 850 0 1 {name=l797 lab=u_core_u_txf_mem_6__3_}
C {devices/lab_pin.sym} 9364 850 0 0 {name=l798 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 9364 870 0 0 {name=l799 lab=_0136_}
C {devices/lab_pin.sym} 9544 850 0 1 {name=l800 lab=u_core_u_txf_mem_6__4_}
C {devices/lab_pin.sym} 9904 850 0 0 {name=l801 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 9904 870 0 0 {name=l802 lab=_0137_}
C {devices/lab_pin.sym} 10084 850 0 1 {name=l803 lab=u_core_u_txf_mem_6__5_}
C {devices/lab_pin.sym} 10444 850 0 0 {name=l804 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 10444 870 0 0 {name=l805 lab=_0138_}
C {devices/lab_pin.sym} 10624 850 0 1 {name=l806 lab=u_core_u_txf_mem_6__6_}
C {devices/lab_pin.sym} 10984 850 0 0 {name=l807 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 10984 870 0 0 {name=l808 lab=_0139_}
C {devices/lab_pin.sym} 11164 850 0 1 {name=l809 lab=u_core_u_txf_mem_6__7_}
C {devices/lab_pin.sym} 11524 850 0 0 {name=l810 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 11524 870 0 0 {name=l811 lab=_0140_}
C {devices/lab_pin.sym} 11704 850 0 1 {name=l812 lab=u_core_u_txf_mem_7__0_}
C {devices/lab_pin.sym} 12064 850 0 0 {name=l813 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 12064 870 0 0 {name=l814 lab=_0141_}
C {devices/lab_pin.sym} 12244 850 0 1 {name=l815 lab=u_core_u_txf_mem_7__1_}
C {devices/lab_pin.sym} 12604 850 0 0 {name=l816 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 12604 870 0 0 {name=l817 lab=_0142_}
C {devices/lab_pin.sym} 12784 850 0 1 {name=l818 lab=u_core_u_txf_mem_7__2_}
C {devices/lab_pin.sym} 13144 850 0 0 {name=l819 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 13144 870 0 0 {name=l820 lab=_0143_}
C {devices/lab_pin.sym} 13324 850 0 1 {name=l821 lab=u_core_u_txf_mem_7__3_}
C {devices/lab_pin.sym} 13684 850 0 0 {name=l822 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 13684 870 0 0 {name=l823 lab=_0144_}
C {devices/lab_pin.sym} 13864 850 0 1 {name=l824 lab=u_core_u_txf_mem_7__4_}
C {devices/lab_pin.sym} 14224 850 0 0 {name=l825 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 14224 870 0 0 {name=l826 lab=_0145_}
C {devices/lab_pin.sym} 14404 850 0 1 {name=l827 lab=u_core_u_txf_mem_7__5_}
C {devices/lab_pin.sym} 14764 850 0 0 {name=l828 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 14764 870 0 0 {name=l829 lab=_0146_}
C {devices/lab_pin.sym} 14944 850 0 1 {name=l830 lab=u_core_u_txf_mem_7__6_}
C {devices/lab_pin.sym} 15304 850 0 0 {name=l831 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 15304 870 0 0 {name=l832 lab=_0147_}
C {devices/lab_pin.sym} 15484 850 0 1 {name=l833 lab=u_core_u_txf_mem_7__7_}
C {devices/lab_pin.sym} 15844 850 0 0 {name=l834 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 15844 870 0 0 {name=l835 lab=net288}
C {devices/lab_pin.sym} 16024 850 0 1 {name=l836 lab=u_core_u_rxf_mem_0__0_}
C {devices/lab_pin.sym} 16384 850 0 0 {name=l837 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 16384 870 0 0 {name=l838 lab=net275}
C {devices/lab_pin.sym} 16564 850 0 1 {name=l839 lab=u_core_u_rxf_mem_0__1_}
C {devices/lab_pin.sym} 16924 850 0 0 {name=l840 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 16924 870 0 0 {name=l841 lab=net260}
C {devices/lab_pin.sym} 17104 850 0 1 {name=l842 lab=u_core_u_rxf_mem_0__2_}
C {devices/lab_pin.sym} 17464 850 0 0 {name=l843 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 17464 870 0 0 {name=l844 lab=net282}
C {devices/lab_pin.sym} 17644 850 0 1 {name=l845 lab=u_core_u_rxf_mem_0__3_}
C {devices/lab_pin.sym} 18004 850 0 0 {name=l846 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 18004 870 0 0 {name=l847 lab=net204}
C {devices/lab_pin.sym} 18184 850 0 1 {name=l848 lab=u_core_u_rxf_mem_0__4_}
C {devices/lab_pin.sym} 254 1150 0 1 {name=l849 lab=nc_dig_apb_uart_HI}
C {devices/lab_pin.sym} 254 1190 0 1 {name=l850 lab=prdata[16]}
C {devices/lab_pin.sym} 794 1150 0 1 {name=l851 lab=nc_dig_apb_uart_116_HI}
C {devices/lab_pin.sym} 794 1190 0 1 {name=l852 lab=prdata[17]}
C {devices/lab_pin.sym} 1334 1150 0 1 {name=l853 lab=nc_dig_apb_uart_117_HI}
C {devices/lab_pin.sym} 1334 1190 0 1 {name=l854 lab=prdata[18]}
C {devices/lab_pin.sym} 1874 1150 0 1 {name=l855 lab=nc_dig_apb_uart_118_HI}
C {devices/lab_pin.sym} 1874 1190 0 1 {name=l856 lab=prdata[19]}
C {devices/lab_pin.sym} 2414 1150 0 1 {name=l857 lab=nc_dig_apb_uart_119_HI}
C {devices/lab_pin.sym} 2414 1190 0 1 {name=l858 lab=prdata[20]}
C {devices/lab_pin.sym} 2954 1150 0 1 {name=l859 lab=nc_dig_apb_uart_120_HI}
C {devices/lab_pin.sym} 2954 1190 0 1 {name=l860 lab=prdata[21]}
C {devices/lab_pin.sym} 3494 1150 0 1 {name=l861 lab=nc_dig_apb_uart_121_HI}
C {devices/lab_pin.sym} 3494 1190 0 1 {name=l862 lab=prdata[22]}
C {devices/lab_pin.sym} 4034 1150 0 1 {name=l863 lab=nc_dig_apb_uart_122_HI}
C {devices/lab_pin.sym} 4034 1190 0 1 {name=l864 lab=prdata[23]}
C {devices/lab_pin.sym} 4574 1150 0 1 {name=l865 lab=nc_dig_apb_uart_123_HI}
C {devices/lab_pin.sym} 4574 1190 0 1 {name=l866 lab=prdata[24]}
C {devices/lab_pin.sym} 5114 1150 0 1 {name=l867 lab=nc_dig_apb_uart_124_HI}
C {devices/lab_pin.sym} 5114 1190 0 1 {name=l868 lab=prdata[25]}
C {devices/lab_pin.sym} 5654 1150 0 1 {name=l869 lab=nc_dig_apb_uart_125_HI}
C {devices/lab_pin.sym} 5654 1190 0 1 {name=l870 lab=prdata[26]}
C {devices/lab_pin.sym} 6194 1150 0 1 {name=l871 lab=nc_dig_apb_uart_126_HI}
C {devices/lab_pin.sym} 6194 1190 0 1 {name=l872 lab=prdata[27]}
C {devices/lab_pin.sym} 6734 1150 0 1 {name=l873 lab=nc_dig_apb_uart_127_HI}
C {devices/lab_pin.sym} 6734 1190 0 1 {name=l874 lab=prdata[28]}
C {devices/lab_pin.sym} 7274 1150 0 1 {name=l875 lab=nc_dig_apb_uart_128_HI}
C {devices/lab_pin.sym} 7274 1190 0 1 {name=l876 lab=prdata[29]}
C {devices/lab_pin.sym} 7814 1150 0 1 {name=l877 lab=nc_dig_apb_uart_129_HI}
C {devices/lab_pin.sym} 7814 1190 0 1 {name=l878 lab=prdata[30]}
C {devices/lab_pin.sym} 8354 1150 0 1 {name=l879 lab=nc_dig_apb_uart_130_HI}
C {devices/lab_pin.sym} 8354 1190 0 1 {name=l880 lab=prdata[31]}
C {devices/lab_pin.sym} 8894 1150 0 1 {name=l881 lab=nc_dig_apb_uart_131_HI}
C {devices/lab_pin.sym} 8894 1190 0 1 {name=l882 lab=pslverr}
C {devices/lab_pin.sym} 9434 1150 0 1 {name=l883 lab=pready}
C {devices/lab_pin.sym} 9434 1190 0 1 {name=l884 lab=nc_dig_apb_uart_132_LO}
C {devices/lab_pin.sym} 184 1460 0 0 {name=l885 lab=net91}
C {devices/lab_pin.sym} 264 1460 0 1 {name=l886 lab=net92}
C {devices/lab_pin.sym} 724 1460 0 0 {name=l887 lab=net106}
C {devices/lab_pin.sym} 804 1460 0 1 {name=l888 lab=net107}
C {devices/lab_pin.sym} 1264 1460 0 0 {name=l889 lab=net108}
C {devices/lab_pin.sym} 1344 1460 0 1 {name=l890 lab=net109}
C {devices/lab_pin.sym} 1804 1460 0 0 {name=l891 lab=net112}
C {devices/lab_pin.sym} 1884 1460 0 1 {name=l892 lab=net113}
C {devices/lab_pin.sym} 2344 1460 0 0 {name=l893 lab=_0582_}
C {devices/lab_pin.sym} 2424 1460 0 1 {name=l894 lab=net67}
C {devices/lab_pin.sym} 2884 1460 0 0 {name=l895 lab=net87}
C {devices/lab_pin.sym} 2964 1460 0 1 {name=l896 lab=net88}
C {devices/lab_pin.sym} 3424 1460 0 0 {name=l897 lab=net89}
C {devices/lab_pin.sym} 3504 1460 0 1 {name=l898 lab=net90}
C {devices/lab_pin.sym} 3964 1460 0 0 {name=l899 lab=net95}
C {devices/lab_pin.sym} 4044 1460 0 1 {name=l900 lab=net96}
C {devices/lab_pin.sym} 4504 1460 0 0 {name=l901 lab=net98}
C {devices/lab_pin.sym} 4584 1460 0 1 {name=l902 lab=net99}
C {devices/lab_pin.sym} 5044 1460 0 0 {name=l903 lab=net102}
C {devices/lab_pin.sym} 5124 1460 0 1 {name=l904 lab=net103}
C {devices/lab_pin.sym} 5584 1460 0 0 {name=l905 lab=net104}
C {devices/lab_pin.sym} 5664 1460 0 1 {name=l906 lab=net105}
C {devices/lab_pin.sym} 6124 1460 0 0 {name=l907 lab=net110}
C {devices/lab_pin.sym} 6204 1460 0 1 {name=l908 lab=net111}
C {devices/lab_pin.sym} 6664 1460 0 0 {name=l909 lab=_0623_}
C {devices/lab_pin.sym} 6744 1460 0 1 {name=l910 lab=net55}
C {devices/lab_pin.sym} 7204 1460 0 0 {name=l911 lab=_0622_}
C {devices/lab_pin.sym} 7284 1460 0 1 {name=l912 lab=net60}
C {devices/lab_pin.sym} 7744 1460 0 0 {name=l913 lab=net53}
C {devices/lab_pin.sym} 7824 1460 0 1 {name=l914 lab=net52}
C {devices/lab_pin.sym} 8284 1460 0 0 {name=l915 lab=_0252_}
C {devices/lab_pin.sym} 8364 1460 0 1 {name=l916 lab=net54}
C {devices/lab_pin.sym} 8824 1460 0 0 {name=l917 lab=net64}
C {devices/lab_pin.sym} 8904 1460 0 1 {name=l918 lab=net63}
C {devices/lab_pin.sym} 9364 1460 0 0 {name=l919 lab=_0321_}
C {devices/lab_pin.sym} 9444 1460 0 1 {name=l920 lab=net64}
C {devices/lab_pin.sym} 9904 1460 0 0 {name=l921 lab=_0579_}
C {devices/lab_pin.sym} 9984 1460 0 1 {name=l922 lab=net71}
C {devices/lab_pin.sym} 10444 1460 0 0 {name=l923 lab=_0372_}
C {devices/lab_pin.sym} 10524 1460 0 1 {name=l924 lab=net76}
C {devices/lab_pin.sym} 10984 1460 0 0 {name=l925 lab=rx_en}
C {devices/lab_pin.sym} 11064 1460 0 1 {name=l926 lab=net77}
C {devices/lab_pin.sym} 11524 1460 0 0 {name=l927 lab=u_core_u_txf_rptr_1_}
C {devices/lab_pin.sym} 11604 1460 0 1 {name=l928 lab=net78}
C {devices/lab_pin.sym} 12064 1460 0 0 {name=l929 lab=u_core_u_txf_rptr_0_}
C {devices/lab_pin.sym} 12144 1460 0 1 {name=l930 lab=net79}
C {devices/lab_pin.sym} 12604 1460 0 0 {name=l931 lab=u_core_u_txf_rptr_0_}
C {devices/lab_pin.sym} 12684 1460 0 1 {name=l932 lab=net81}
C {devices/lab_pin.sym} 13144 1460 0 0 {name=l933 lab=u_core_u_txf_rptr_0_}
C {devices/lab_pin.sym} 13224 1460 0 1 {name=l934 lab=net82}
C {devices/lab_pin.sym} 13684 1460 0 0 {name=l935 lab=u_core_u_rxf_rptr_1_}
C {devices/lab_pin.sym} 13764 1460 0 1 {name=l936 lab=net83}
C {devices/lab_pin.sym} 14224 1460 0 0 {name=l937 lab=u_core_u_rxf_rptr_1_}
C {devices/lab_pin.sym} 14304 1460 0 1 {name=l938 lab=net84}
C {devices/lab_pin.sym} 14764 1460 0 0 {name=l939 lab=net86}
C {devices/lab_pin.sym} 14844 1460 0 1 {name=l940 lab=net85}
C {devices/lab_pin.sym} 15304 1460 0 0 {name=l941 lab=u_core_u_rxf_rptr_0_}
C {devices/lab_pin.sym} 15384 1460 0 1 {name=l942 lab=net86}
C {devices/lab_pin.sym} 15844 1460 0 0 {name=l943 lab=net20}
C {devices/lab_pin.sym} 15924 1460 0 1 {name=l944 lab=net114}
C {devices/lab_pin.sym} 16384 1460 0 0 {name=l945 lab=net13}
C {devices/lab_pin.sym} 16464 1460 0 1 {name=l946 lab=net115}
C {devices/lab_pin.sym} 16924 1460 0 0 {name=l947 lab=pwdata[2]}
C {devices/lab_pin.sym} 17004 1460 0 1 {name=l948 lab=net21}
C {devices/lab_pin.sym} 17464 1460 0 0 {name=l949 lab=pwdata[3]}
C {devices/lab_pin.sym} 17544 1460 0 1 {name=l950 lab=net22}
C {devices/lab_pin.sym} 18004 1460 0 0 {name=l951 lab=pwdata[4]}
C {devices/lab_pin.sym} 18084 1460 0 1 {name=l952 lab=net23}
C {devices/lab_pin.sym} 18544 1460 0 0 {name=l953 lab=pwdata[5]}
C {devices/lab_pin.sym} 18624 1460 0 1 {name=l954 lab=net24}
C {devices/lab_pin.sym} 184 1580 0 0 {name=l955 lab=pwdata[6]}
C {devices/lab_pin.sym} 264 1580 0 1 {name=l956 lab=net25}
C {devices/lab_pin.sym} 724 1580 0 0 {name=l957 lab=net93}
C {devices/lab_pin.sym} 804 1580 0 1 {name=l958 lab=net94}
C {devices/lab_pin.sym} 1264 1580 0 0 {name=l959 lab=net57}
C {devices/lab_pin.sym} 1344 1580 0 1 {name=l960 lab=net56}
C {devices/lab_pin.sym} 1804 1580 0 0 {name=l961 lab=_0637_}
C {devices/lab_pin.sym} 1884 1580 0 1 {name=l962 lab=net57}
C {devices/lab_pin.sym} 2344 1580 0 0 {name=l963 lab=net59}
C {devices/lab_pin.sym} 2424 1580 0 1 {name=l964 lab=net58}
C {devices/lab_pin.sym} 2884 1580 0 0 {name=l965 lab=_0636_}
C {devices/lab_pin.sym} 2964 1580 0 1 {name=l966 lab=net59}
C {devices/lab_pin.sym} 3424 1580 0 0 {name=l967 lab=net62}
C {devices/lab_pin.sym} 3504 1580 0 1 {name=l968 lab=net61}
C {devices/lab_pin.sym} 3964 1580 0 0 {name=l969 lab=_0531_}
C {devices/lab_pin.sym} 4044 1580 0 1 {name=l970 lab=net62}
C {devices/lab_pin.sym} 4504 1580 0 0 {name=l971 lab=net32}
C {devices/lab_pin.sym} 4584 1580 0 1 {name=l972 lab=irq}
C {devices/lab_pin.sym} 5044 1580 0 0 {name=l973 lab=net33}
C {devices/lab_pin.sym} 5124 1580 0 1 {name=l974 lab=prdata[0]}
C {devices/lab_pin.sym} 5584 1580 0 0 {name=l975 lab=net34}
C {devices/lab_pin.sym} 5664 1580 0 1 {name=l976 lab=prdata[10]}
C {devices/lab_pin.sym} 6124 1580 0 0 {name=l977 lab=net35}
C {devices/lab_pin.sym} 6204 1580 0 1 {name=l978 lab=prdata[11]}
C {devices/lab_pin.sym} 6664 1580 0 0 {name=l979 lab=net36}
C {devices/lab_pin.sym} 6744 1580 0 1 {name=l980 lab=prdata[12]}
C {devices/lab_pin.sym} 7204 1580 0 0 {name=l981 lab=net37}
C {devices/lab_pin.sym} 7284 1580 0 1 {name=l982 lab=prdata[13]}
C {devices/lab_pin.sym} 7744 1580 0 0 {name=l983 lab=net38}
C {devices/lab_pin.sym} 7824 1580 0 1 {name=l984 lab=prdata[14]}
C {devices/lab_pin.sym} 8284 1580 0 0 {name=l985 lab=net39}
C {devices/lab_pin.sym} 8364 1580 0 1 {name=l986 lab=prdata[15]}
C {devices/lab_pin.sym} 8824 1580 0 0 {name=l987 lab=net40}
C {devices/lab_pin.sym} 8904 1580 0 1 {name=l988 lab=prdata[1]}
C {devices/lab_pin.sym} 9364 1580 0 0 {name=l989 lab=net41}
C {devices/lab_pin.sym} 9444 1580 0 1 {name=l990 lab=prdata[2]}
C {devices/lab_pin.sym} 9904 1580 0 0 {name=l991 lab=net42}
C {devices/lab_pin.sym} 9984 1580 0 1 {name=l992 lab=prdata[3]}
C {devices/lab_pin.sym} 10444 1580 0 0 {name=l993 lab=net43}
C {devices/lab_pin.sym} 10524 1580 0 1 {name=l994 lab=prdata[4]}
C {devices/lab_pin.sym} 10984 1580 0 0 {name=l995 lab=net44}
C {devices/lab_pin.sym} 11064 1580 0 1 {name=l996 lab=prdata[5]}
C {devices/lab_pin.sym} 11524 1580 0 0 {name=l997 lab=net45}
C {devices/lab_pin.sym} 11604 1580 0 1 {name=l998 lab=prdata[6]}
C {devices/lab_pin.sym} 12064 1580 0 0 {name=l999 lab=net46}
C {devices/lab_pin.sym} 12144 1580 0 1 {name=l1000 lab=prdata[7]}
C {devices/lab_pin.sym} 12604 1580 0 0 {name=l1001 lab=net47}
C {devices/lab_pin.sym} 12684 1580 0 1 {name=l1002 lab=prdata[8]}
C {devices/lab_pin.sym} 13144 1580 0 0 {name=l1003 lab=net48}
C {devices/lab_pin.sym} 13224 1580 0 1 {name=l1004 lab=prdata[9]}
C {devices/lab_pin.sym} 13684 1580 0 0 {name=l1005 lab=net49}
C {devices/lab_pin.sym} 13764 1580 0 1 {name=l1006 lab=txd}
C {devices/lab_pin.sym} 14224 1580 0 0 {name=l1007 lab=_0578_}
C {devices/lab_pin.sym} 14304 1580 0 1 {name=l1008 lab=net73}
C {devices/lab_pin.sym} 14764 1580 0 0 {name=l1009 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 14844 1580 0 1 {name=l1010 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 15304 1580 0 0 {name=l1011 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 15384 1580 0 1 {name=l1012 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 15844 1580 0 0 {name=l1013 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 15924 1580 0 1 {name=l1014 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 16384 1580 0 0 {name=l1015 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 16464 1580 0 1 {name=l1016 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 16924 1580 0 0 {name=l1017 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 17004 1580 0 1 {name=l1018 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 17464 1580 0 0 {name=l1019 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 17544 1580 0 1 {name=l1020 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 18004 1580 0 0 {name=l1021 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 18084 1580 0 1 {name=l1022 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 18544 1580 0 0 {name=l1023 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 18624 1580 0 1 {name=l1024 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 184 1700 0 0 {name=l1025 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 264 1700 0 1 {name=l1026 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 724 1700 0 0 {name=l1027 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 804 1700 0 1 {name=l1028 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 1264 1700 0 0 {name=l1029 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 1344 1700 0 1 {name=l1030 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 1804 1700 0 0 {name=l1031 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 1884 1700 0 1 {name=l1032 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 2344 1700 0 0 {name=l1033 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 2424 1700 0 1 {name=l1034 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 2884 1700 0 0 {name=l1035 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 2964 1700 0 1 {name=l1036 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 3424 1700 0 0 {name=l1037 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 3504 1700 0 1 {name=l1038 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 3964 1700 0 0 {name=l1039 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 4044 1700 0 1 {name=l1040 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 4504 1700 0 0 {name=l1041 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 4584 1700 0 1 {name=l1042 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 5044 1700 0 0 {name=l1043 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 5124 1700 0 1 {name=l1044 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 5584 1700 0 0 {name=l1045 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 5664 1700 0 1 {name=l1046 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 6124 1700 0 0 {name=l1047 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 6204 1700 0 1 {name=l1048 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 6664 1700 0 0 {name=l1049 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 6744 1700 0 1 {name=l1050 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 7204 1700 0 0 {name=l1051 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 7284 1700 0 1 {name=l1052 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 7744 1700 0 0 {name=l1053 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 7824 1700 0 1 {name=l1054 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 8284 1700 0 0 {name=l1055 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 8364 1700 0 1 {name=l1056 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 8824 1700 0 0 {name=l1057 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 8904 1700 0 1 {name=l1058 lab=clknet_leaf_24_clk}
C {devices/lab_pin.sym} 9364 1700 0 0 {name=l1059 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 9444 1700 0 1 {name=l1060 lab=nc_clkload0_X}
C {devices/lab_pin.sym} 9904 1700 0 0 {name=l1061 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 9984 1700 0 1 {name=l1062 lab=nc_clkload1_X}
C {devices/lab_pin.sym} 10444 1700 0 0 {name=l1063 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 10524 1700 0 1 {name=l1064 lab=nc_clkload2_X}
C {devices/lab_pin.sym} 10984 1700 0 0 {name=l1065 lab=clk}
C {devices/lab_pin.sym} 11064 1700 0 1 {name=l1066 lab=clknet_0_clk}
C {devices/lab_pin.sym} 11524 1700 0 0 {name=l1067 lab=clknet_0_clk}
C {devices/lab_pin.sym} 11604 1700 0 1 {name=l1068 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 12064 1700 0 0 {name=l1069 lab=clknet_0_clk}
C {devices/lab_pin.sym} 12144 1700 0 1 {name=l1070 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 12604 1700 0 0 {name=l1071 lab=clknet_0_clk}
C {devices/lab_pin.sym} 12684 1700 0 1 {name=l1072 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 13144 1700 0 0 {name=l1073 lab=clknet_0_clk}
C {devices/lab_pin.sym} 13224 1700 0 1 {name=l1074 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 13684 1700 0 0 {name=l1075 lab=clknet_leaf_24_clk}
C {devices/lab_pin.sym} 13764 1700 0 1 {name=l1076 lab=nc_clkload3_Y}
C {devices/lab_pin.sym} 14224 1700 0 0 {name=l1077 lab=_0538_}
C {devices/lab_pin.sym} 14304 1700 0 1 {name=l1078 lab=net50}
C {devices/lab_pin.sym} 14764 1700 0 0 {name=l1079 lab=_0538_}
C {devices/lab_pin.sym} 14844 1700 0 1 {name=l1080 lab=net51}
C {devices/lab_pin.sym} 15304 1700 0 0 {name=l1081 lab=_0278_}
C {devices/lab_pin.sym} 15384 1700 0 1 {name=l1082 lab=net53}
C {devices/lab_pin.sym} 15844 1700 0 0 {name=l1083 lab=_0579_}
C {devices/lab_pin.sym} 15924 1700 0 1 {name=l1084 lab=net72}
C {devices/lab_pin.sym} 16384 1700 0 0 {name=l1085 lab=u_core_u_txf_rptr_0_}
C {devices/lab_pin.sym} 16464 1700 0 1 {name=l1086 lab=net80}
C {devices/lab_pin.sym} 16924 1700 0 0 {name=l1087 lab=net91}
C {devices/lab_pin.sym} 17004 1700 0 1 {name=l1088 lab=net87}
C {devices/lab_pin.sym} 17464 1700 0 0 {name=l1089 lab=net92}
C {devices/lab_pin.sym} 17544 1700 0 1 {name=l1090 lab=net89}
C {devices/lab_pin.sym} 18004 1700 0 0 {name=l1091 lab=net30}
C {devices/lab_pin.sym} 18084 1700 0 1 {name=l1092 lab=net91}
C {devices/lab_pin.sym} 18544 1700 0 0 {name=l1093 lab=net95}
C {devices/lab_pin.sym} 18624 1700 0 1 {name=l1094 lab=net93}
C {devices/lab_pin.sym} 184 1820 0 0 {name=l1095 lab=net97}
C {devices/lab_pin.sym} 264 1820 0 1 {name=l1096 lab=net95}
C {devices/lab_pin.sym} 724 1820 0 0 {name=l1097 lab=net30}
C {devices/lab_pin.sym} 804 1820 0 1 {name=l1098 lab=net97}
C {devices/lab_pin.sym} 1264 1820 0 0 {name=l1099 lab=net101}
C {devices/lab_pin.sym} 1344 1820 0 1 {name=l1100 lab=net98}
C {devices/lab_pin.sym} 1804 1820 0 0 {name=l1101 lab=net101}
C {devices/lab_pin.sym} 1884 1820 0 1 {name=l1102 lab=net100}
C {devices/lab_pin.sym} 2344 1820 0 0 {name=l1103 lab=net112}
C {devices/lab_pin.sym} 2424 1820 0 1 {name=l1104 lab=net101}
C {devices/lab_pin.sym} 2884 1820 0 0 {name=l1105 lab=net112}
C {devices/lab_pin.sym} 2964 1820 0 1 {name=l1106 lab=net102}
C {devices/lab_pin.sym} 3424 1820 0 0 {name=l1107 lab=net106}
C {devices/lab_pin.sym} 3504 1820 0 1 {name=l1108 lab=net104}
C {devices/lab_pin.sym} 3964 1820 0 0 {name=l1109 lab=net113}
C {devices/lab_pin.sym} 4044 1820 0 1 {name=l1110 lab=net106}
C {devices/lab_pin.sym} 4504 1820 0 0 {name=l1111 lab=net113}
C {devices/lab_pin.sym} 4584 1820 0 1 {name=l1112 lab=net108}
C {devices/lab_pin.sym} 5044 1820 0 0 {name=l1113 lab=net113}
C {devices/lab_pin.sym} 5124 1820 0 1 {name=l1114 lab=net110}
C {devices/lab_pin.sym} 5584 1820 0 0 {name=l1115 lab=net30}
C {devices/lab_pin.sym} 5664 1820 0 1 {name=l1116 lab=net112}
C {devices/lab_pin.sym} 6124 1820 0 0 {name=l1117 lab=u_core_rxd_q_0_}
C {devices/lab_pin.sym} 6204 1820 0 1 {name=l1118 lab=net133}
C {devices/lab_pin.sym} 6664 1820 0 0 {name=l1119 lab=u_core_u_txf_mem_2__0_}
C {devices/lab_pin.sym} 6744 1820 0 1 {name=l1120 lab=net134}
C {devices/lab_pin.sym} 7204 1820 0 0 {name=l1121 lab=u_core_u_txf_mem_2__2_}
C {devices/lab_pin.sym} 7284 1820 0 1 {name=l1122 lab=net135}
C {devices/lab_pin.sym} 7744 1820 0 0 {name=l1123 lab=u_core_u_rxf_mem_1__0_}
C {devices/lab_pin.sym} 7824 1820 0 1 {name=l1124 lab=net136}
C {devices/lab_pin.sym} 8284 1820 0 0 {name=l1125 lab=_0028_}
C {devices/lab_pin.sym} 8364 1820 0 1 {name=l1126 lab=net137}
C {devices/lab_pin.sym} 8824 1820 0 0 {name=l1127 lab=u_core_u_rxf_mem_2__0_}
C {devices/lab_pin.sym} 8904 1820 0 1 {name=l1128 lab=net138}
C {devices/lab_pin.sym} 9364 1820 0 0 {name=l1129 lab=_0036_}
C {devices/lab_pin.sym} 9444 1820 0 1 {name=l1130 lab=net139}
C {devices/lab_pin.sym} 9904 1820 0 0 {name=l1131 lab=u_core_u_rxf_mem_2__5_}
C {devices/lab_pin.sym} 9984 1820 0 1 {name=l1132 lab=net140}
C {devices/lab_pin.sym} 10444 1820 0 0 {name=l1133 lab=_0041_}
C {devices/lab_pin.sym} 10524 1820 0 1 {name=l1134 lab=net141}
C {devices/lab_pin.sym} 10984 1820 0 0 {name=l1135 lab=u_core_u_rxf_mem_2__7_}
C {devices/lab_pin.sym} 11064 1820 0 1 {name=l1136 lab=net142}
C {devices/lab_pin.sym} 11524 1820 0 0 {name=l1137 lab=u_core_u_rxf_mem_1__1_}
C {devices/lab_pin.sym} 11604 1820 0 1 {name=l1138 lab=net143}
C {devices/lab_pin.sym} 12064 1820 0 0 {name=l1139 lab=u_core_u_rxf_mem_2__6_}
C {devices/lab_pin.sym} 12144 1820 0 1 {name=l1140 lab=net144}
C {devices/lab_pin.sym} 12604 1820 0 0 {name=l1141 lab=u_core_u_rxf_mem_3__3_}
C {devices/lab_pin.sym} 12684 1820 0 1 {name=l1142 lab=net145}
C {devices/lab_pin.sym} 13144 1820 0 0 {name=l1143 lab=_0047_}
C {devices/lab_pin.sym} 13224 1820 0 1 {name=l1144 lab=net146}
C {devices/lab_pin.sym} 13684 1820 0 0 {name=l1145 lab=u_core_u_txf_mem_6__2_}
C {devices/lab_pin.sym} 13764 1820 0 1 {name=l1146 lab=net147}
C {devices/lab_pin.sym} 14224 1820 0 0 {name=l1147 lab=u_core_u_txf_mem_3__2_}
C {devices/lab_pin.sym} 14304 1820 0 1 {name=l1148 lab=net148}
C {devices/lab_pin.sym} 14764 1820 0 0 {name=l1149 lab=u_core_u_rxf_mem_2__3_}
C {devices/lab_pin.sym} 14844 1820 0 1 {name=l1150 lab=net149}
C {devices/lab_pin.sym} 15304 1820 0 0 {name=l1151 lab=_0039_}
C {devices/lab_pin.sym} 15384 1820 0 1 {name=l1152 lab=net150}
C {devices/lab_pin.sym} 15844 1820 0 0 {name=l1153 lab=u_core_u_rxf_mem_1__3_}
C {devices/lab_pin.sym} 15924 1820 0 1 {name=l1154 lab=net151}
C {devices/lab_pin.sym} 16384 1820 0 0 {name=l1155 lab=_0031_}
C {devices/lab_pin.sym} 16464 1820 0 1 {name=l1156 lab=net152}
C {devices/lab_pin.sym} 16924 1820 0 0 {name=l1157 lab=u_core_u_rxf_mem_2__2_}
C {devices/lab_pin.sym} 17004 1820 0 1 {name=l1158 lab=net153}
C {devices/lab_pin.sym} 17464 1820 0 0 {name=l1159 lab=_0038_}
C {devices/lab_pin.sym} 17544 1820 0 1 {name=l1160 lab=net154}
C {devices/lab_pin.sym} 18004 1820 0 0 {name=l1161 lab=u_core_u_txf_mem_2__5_}
C {devices/lab_pin.sym} 18084 1820 0 1 {name=l1162 lab=net155}
C {devices/lab_pin.sym} 18544 1820 0 0 {name=l1163 lab=u_core_u_txf_mem_6__5_}
C {devices/lab_pin.sym} 18624 1820 0 1 {name=l1164 lab=net156}
C {devices/lab_pin.sym} 184 1940 0 0 {name=l1165 lab=u_core_u_txf_mem_1__6_}
C {devices/lab_pin.sym} 264 1940 0 1 {name=l1166 lab=net157}
C {devices/lab_pin.sym} 724 1940 0 0 {name=l1167 lab=u_core_u_rxf_mem_2__4_}
C {devices/lab_pin.sym} 804 1940 0 1 {name=l1168 lab=net158}
C {devices/lab_pin.sym} 1264 1940 0 0 {name=l1169 lab=u_core_u_txf_mem_3__1_}
C {devices/lab_pin.sym} 1344 1940 0 1 {name=l1170 lab=net159}
C {devices/lab_pin.sym} 1804 1940 0 0 {name=l1171 lab=u_core_u_txf_mem_6__1_}
C {devices/lab_pin.sym} 1884 1940 0 1 {name=l1172 lab=net160}
C {devices/lab_pin.sym} 2344 1940 0 0 {name=l1173 lab=u_core_u_txf_mem_3__7_}
C {devices/lab_pin.sym} 2424 1940 0 1 {name=l1174 lab=net161}
C {devices/lab_pin.sym} 2884 1940 0 0 {name=l1175 lab=u_core_u_txf_mem_0__0_}
C {devices/lab_pin.sym} 2964 1940 0 1 {name=l1176 lab=net162}
C {devices/lab_pin.sym} 3424 1940 0 0 {name=l1177 lab=u_core_u_txf_mem_2__4_}
C {devices/lab_pin.sym} 3504 1940 0 1 {name=l1178 lab=net163}
C {devices/lab_pin.sym} 3964 1940 0 0 {name=l1179 lab=u_core_u_rxf_mem_5__0_}
C {devices/lab_pin.sym} 4044 1940 0 1 {name=l1180 lab=net164}
C {devices/lab_pin.sym} 4504 1940 0 0 {name=l1181 lab=_0060_}
C {devices/lab_pin.sym} 4584 1940 0 1 {name=l1182 lab=net165}
C {devices/lab_pin.sym} 5044 1940 0 0 {name=l1183 lab=u_core_u_txf_mem_5__0_}
C {devices/lab_pin.sym} 5124 1940 0 1 {name=l1184 lab=net166}
C {devices/lab_pin.sym} 5584 1940 0 0 {name=l1185 lab=u_core_u_txf_mem_2__6_}
C {devices/lab_pin.sym} 5664 1940 0 1 {name=l1186 lab=net167}
C {devices/lab_pin.sym} 6124 1940 0 0 {name=l1187 lab=u_core_u_rxf_mem_6__7_}
C {devices/lab_pin.sym} 6204 1940 0 1 {name=l1188 lab=net168}
C {devices/lab_pin.sym} 6664 1940 0 0 {name=l1189 lab=_0075_}
C {devices/lab_pin.sym} 6744 1940 0 1 {name=l1190 lab=net169}
C {devices/lab_pin.sym} 7204 1940 0 0 {name=l1191 lab=u_core_u_rxf_mem_3__2_}
C {devices/lab_pin.sym} 7284 1940 0 1 {name=l1192 lab=net170}
C {devices/lab_pin.sym} 7744 1940 0 0 {name=l1193 lab=_0046_}
C {devices/lab_pin.sym} 7824 1940 0 1 {name=l1194 lab=net171}
C {devices/lab_pin.sym} 8284 1940 0 0 {name=l1195 lab=u_core_u_txf_mem_1__0_}
C {devices/lab_pin.sym} 8364 1940 0 1 {name=l1196 lab=net172}
C {devices/lab_pin.sym} 8824 1940 0 0 {name=l1197 lab=u_core_u_txf_mem_4__6_}
C {devices/lab_pin.sym} 8904 1940 0 1 {name=l1198 lab=net173}
C {devices/lab_pin.sym} 9364 1940 0 0 {name=l1199 lab=u_core_u_rxf_mem_6__6_}
C {devices/lab_pin.sym} 9444 1940 0 1 {name=l1200 lab=net174}
C {devices/lab_pin.sym} 9904 1940 0 0 {name=l1201 lab=u_core_u_rxf_mem_5__1_}
C {devices/lab_pin.sym} 9984 1940 0 1 {name=l1202 lab=net175}
C {devices/lab_pin.sym} 10444 1940 0 0 {name=l1203 lab=u_core_u_txf_mem_2__3_}
C {devices/lab_pin.sym} 10524 1940 0 1 {name=l1204 lab=net176}
C {devices/lab_pin.sym} 10984 1940 0 0 {name=l1205 lab=u_core_u_txf_mem_1__4_}
C {devices/lab_pin.sym} 11064 1940 0 1 {name=l1206 lab=net177}
C {devices/lab_pin.sym} 11524 1940 0 0 {name=l1207 lab=u_core_u_txf_mem_3__4_}
C {devices/lab_pin.sym} 11604 1940 0 1 {name=l1208 lab=net178}
C {devices/lab_pin.sym} 12064 1940 0 0 {name=l1209 lab=u_core_u_txf_mem_4__2_}
C {devices/lab_pin.sym} 12144 1940 0 1 {name=l1210 lab=net179}
C {devices/lab_pin.sym} 12604 1940 0 0 {name=l1211 lab=u_core_u_txf_mem_4__0_}
C {devices/lab_pin.sym} 12684 1940 0 1 {name=l1212 lab=net180}
C {devices/lab_pin.sym} 13144 1940 0 0 {name=l1213 lab=u_core_u_txf_mem_4__5_}
C {devices/lab_pin.sym} 13224 1940 0 1 {name=l1214 lab=net181}
C {devices/lab_pin.sym} 13684 1940 0 0 {name=l1215 lab=u_core_u_rxf_mem_3__7_}
C {devices/lab_pin.sym} 13764 1940 0 1 {name=l1216 lab=net182}
C {devices/lab_pin.sym} 14224 1940 0 0 {name=l1217 lab=u_core_u_txf_mem_5__6_}
C {devices/lab_pin.sym} 14304 1940 0 1 {name=l1218 lab=net183}
C {devices/lab_pin.sym} 14764 1940 0 0 {name=l1219 lab=u_core_u_rxf_mem_1__2_}
C {devices/lab_pin.sym} 14844 1940 0 1 {name=l1220 lab=net184}
C {devices/lab_pin.sym} 15304 1940 0 0 {name=l1221 lab=_0030_}
C {devices/lab_pin.sym} 15384 1940 0 1 {name=l1222 lab=net185}
C {devices/lab_pin.sym} 15844 1940 0 0 {name=l1223 lab=u_core_u_txf_mem_0__5_}
C {devices/lab_pin.sym} 15924 1940 0 1 {name=l1224 lab=net186}
C {devices/lab_pin.sym} 16384 1940 0 0 {name=l1225 lab=u_core_u_rxf_mem_1__5_}
C {devices/lab_pin.sym} 16464 1940 0 1 {name=l1226 lab=net187}
C {devices/lab_pin.sym} 16924 1940 0 0 {name=l1227 lab=_0033_}
C {devices/lab_pin.sym} 17004 1940 0 1 {name=l1228 lab=net188}
C {devices/lab_pin.sym} 17464 1940 0 0 {name=l1229 lab=u_core_u_txf_mem_5__1_}
C {devices/lab_pin.sym} 17544 1940 0 1 {name=l1230 lab=net189}
C {devices/lab_pin.sym} 18004 1940 0 0 {name=l1231 lab=u_core_u_txf_mem_2__1_}
C {devices/lab_pin.sym} 18084 1940 0 1 {name=l1232 lab=net190}
C {devices/lab_pin.sym} 18544 1940 0 0 {name=l1233 lab=u_core_u_txf_mem_3__3_}
C {devices/lab_pin.sym} 18624 1940 0 1 {name=l1234 lab=net191}
C {devices/lab_pin.sym} 184 2060 0 0 {name=l1235 lab=u_core_u_txf_mem_0__7_}
C {devices/lab_pin.sym} 264 2060 0 1 {name=l1236 lab=net192}
C {devices/lab_pin.sym} 724 2060 0 0 {name=l1237 lab=u_core_u_rxf_mem_1__4_}
C {devices/lab_pin.sym} 804 2060 0 1 {name=l1238 lab=net193}
C {devices/lab_pin.sym} 1264 2060 0 0 {name=l1239 lab=u_core_u_txf_mem_3__0_}
C {devices/lab_pin.sym} 1344 2060 0 1 {name=l1240 lab=net194}
C {devices/lab_pin.sym} 1804 2060 0 0 {name=l1241 lab=u_core_u_rxf_mem_3__6_}
C {devices/lab_pin.sym} 1884 2060 0 1 {name=l1242 lab=net195}
C {devices/lab_pin.sym} 2344 2060 0 0 {name=l1243 lab=_0050_}
C {devices/lab_pin.sym} 2424 2060 0 1 {name=l1244 lab=net196}
C {devices/lab_pin.sym} 2884 2060 0 0 {name=l1245 lab=u_core_u_rxf_mem_7__7_}
C {devices/lab_pin.sym} 2964 2060 0 1 {name=l1246 lab=net197}
C {devices/lab_pin.sym} 3424 2060 0 0 {name=l1247 lab=_0083_}
C {devices/lab_pin.sym} 3504 2060 0 1 {name=l1248 lab=net198}
C {devices/lab_pin.sym} 3964 2060 0 0 {name=l1249 lab=u_core_u_txf_mem_0__6_}
C {devices/lab_pin.sym} 4044 2060 0 1 {name=l1250 lab=net199}
C {devices/lab_pin.sym} 4504 2060 0 0 {name=l1251 lab=u_core_u_txf_mem_0__2_}
C {devices/lab_pin.sym} 4584 2060 0 1 {name=l1252 lab=net200}
C {devices/lab_pin.sym} 5044 2060 0 0 {name=l1253 lab=u_core_u_rxf_mem_7__2_}
C {devices/lab_pin.sym} 5124 2060 0 1 {name=l1254 lab=net201}
C {devices/lab_pin.sym} 5584 2060 0 0 {name=l1255 lab=_0078_}
C {devices/lab_pin.sym} 5664 2060 0 1 {name=l1256 lab=net202}
C {devices/lab_pin.sym} 6124 2060 0 0 {name=l1257 lab=u_core_u_rxf_mem_0__4_}
C {devices/lab_pin.sym} 6204 2060 0 1 {name=l1258 lab=net203}
C {devices/lab_pin.sym} 6664 2060 0 0 {name=l1259 lab=_0241_}
C {devices/lab_pin.sym} 6744 2060 0 1 {name=l1260 lab=net204}
C {devices/lab_pin.sym} 7204 2060 0 0 {name=l1261 lab=u_core_u_txf_mem_1__1_}
C {devices/lab_pin.sym} 7284 2060 0 1 {name=l1262 lab=net205}
C {devices/lab_pin.sym} 7744 2060 0 0 {name=l1263 lab=u_core_u_txf_mem_3__5_}
C {devices/lab_pin.sym} 7824 2060 0 1 {name=l1264 lab=net206}
C {devices/lab_pin.sym} 8284 2060 0 0 {name=l1265 lab=u_core_u_txf_mem_5__3_}
C {devices/lab_pin.sym} 8364 2060 0 1 {name=l1266 lab=net207}
C {devices/lab_pin.sym} 8824 2060 0 0 {name=l1267 lab=u_core_u_txf_mem_4__1_}
C {devices/lab_pin.sym} 8904 2060 0 1 {name=l1268 lab=net208}
C {devices/lab_pin.sym} 9364 2060 0 0 {name=l1269 lab=u_core_u_rxf_mem_5__5_}
C {devices/lab_pin.sym} 9444 2060 0 1 {name=l1270 lab=net209}
C {devices/lab_pin.sym} 9904 2060 0 0 {name=l1271 lab=_0065_}
C {devices/lab_pin.sym} 9984 2060 0 1 {name=l1272 lab=net210}
C {devices/lab_pin.sym} 10444 2060 0 0 {name=l1273 lab=u_core_u_txf_mem_4__3_}
C {devices/lab_pin.sym} 10524 2060 0 1 {name=l1274 lab=net211}
C {devices/lab_pin.sym} 10984 2060 0 0 {name=l1275 lab=u_core_u_rxf_mem_4__2_}
C {devices/lab_pin.sym} 11064 2060 0 1 {name=l1276 lab=net212}
C {devices/lab_pin.sym} 11524 2060 0 0 {name=l1277 lab=_0054_}
C {devices/lab_pin.sym} 11604 2060 0 1 {name=l1278 lab=net213}
C {devices/lab_pin.sym} 12064 2060 0 0 {name=l1279 lab=u_core_u_rxf_mem_4__4_}
C {devices/lab_pin.sym} 12144 2060 0 1 {name=l1280 lab=net214}
C {devices/lab_pin.sym} 12604 2060 0 0 {name=l1281 lab=_0056_}
C {devices/lab_pin.sym} 12684 2060 0 1 {name=l1282 lab=net215}
C {devices/lab_pin.sym} 13144 2060 0 0 {name=l1283 lab=u_core_u_rxf_mem_0__6_}
C {devices/lab_pin.sym} 13224 2060 0 1 {name=l1284 lab=net216}
C {devices/lab_pin.sym} 13684 2060 0 0 {name=l1285 lab=u_core_u_rxf_mem_5__4_}
C {devices/lab_pin.sym} 13764 2060 0 1 {name=l1286 lab=net217}
C {devices/lab_pin.sym} 14224 2060 0 0 {name=l1287 lab=u_core_u_txf_mem_6__4_}
C {devices/lab_pin.sym} 14304 2060 0 1 {name=l1288 lab=net218}
C {devices/lab_pin.sym} 14764 2060 0 0 {name=l1289 lab=u_core_u_rxf_mem_6__3_}
C {devices/lab_pin.sym} 14844 2060 0 1 {name=l1290 lab=net219}
C {devices/lab_pin.sym} 15304 2060 0 0 {name=l1291 lab=_0071_}
C {devices/lab_pin.sym} 15384 2060 0 1 {name=l1292 lab=net220}
C {devices/lab_pin.sym} 15844 2060 0 0 {name=l1293 lab=u_core_u_txf_mem_6__0_}
C {devices/lab_pin.sym} 15924 2060 0 1 {name=l1294 lab=net221}
C {devices/lab_pin.sym} 16384 2060 0 0 {name=l1295 lab=u_core_u_txf_mem_7__6_}
C {devices/lab_pin.sym} 16464 2060 0 1 {name=l1296 lab=net222}
C {devices/lab_pin.sym} 16924 2060 0 0 {name=l1297 lab=u_core_u_rxf_mem_6__4_}
C {devices/lab_pin.sym} 17004 2060 0 1 {name=l1298 lab=net223}
C {devices/lab_pin.sym} 17464 2060 0 0 {name=l1299 lab=_0072_}
C {devices/lab_pin.sym} 17544 2060 0 1 {name=l1300 lab=net224}
C {devices/lab_pin.sym} 18004 2060 0 0 {name=l1301 lab=u_core_u_txf_mem_2__7_}
C {devices/lab_pin.sym} 18084 2060 0 1 {name=l1302 lab=net225}
C {devices/lab_pin.sym} 18544 2060 0 0 {name=l1303 lab=u_core_u_txf_mem_4__4_}
C {devices/lab_pin.sym} 18624 2060 0 1 {name=l1304 lab=net226}
C {devices/lab_pin.sym} 184 2180 0 0 {name=l1305 lab=u_core_u_rxf_mem_2__1_}
C {devices/lab_pin.sym} 264 2180 0 1 {name=l1306 lab=net227}
C {devices/lab_pin.sym} 724 2180 0 0 {name=l1307 lab=u_core_u_txf_mem_6__6_}
C {devices/lab_pin.sym} 804 2180 0 1 {name=l1308 lab=net228}
C {devices/lab_pin.sym} 1264 2180 0 0 {name=l1309 lab=u_core_u_txf_mem_7__0_}
C {devices/lab_pin.sym} 1344 2180 0 1 {name=l1310 lab=net229}
C {devices/lab_pin.sym} 1804 2180 0 0 {name=l1311 lab=u_core_u_txf_mem_1__7_}
C {devices/lab_pin.sym} 1884 2180 0 1 {name=l1312 lab=net230}
C {devices/lab_pin.sym} 2344 2180 0 0 {name=l1313 lab=u_core_u_txf_mem_7__7_}
C {devices/lab_pin.sym} 2424 2180 0 1 {name=l1314 lab=net231}
C {devices/lab_pin.sym} 2884 2180 0 0 {name=l1315 lab=u_core_u_rxf_mem_1__7_}
C {devices/lab_pin.sym} 2964 2180 0 1 {name=l1316 lab=net232}
C {devices/lab_pin.sym} 3424 2180 0 0 {name=l1317 lab=u_core_u_txf_mem_5__4_}
C {devices/lab_pin.sym} 3504 2180 0 1 {name=l1318 lab=net233}
C {devices/lab_pin.sym} 3964 2180 0 0 {name=l1319 lab=u_core_u_rxf_mem_1__6_}
C {devices/lab_pin.sym} 4044 2180 0 1 {name=l1320 lab=net234}
C {devices/lab_pin.sym} 4504 2180 0 0 {name=l1321 lab=_0034_}
C {devices/lab_pin.sym} 4584 2180 0 1 {name=l1322 lab=net235}
C {devices/lab_pin.sym} 5044 2180 0 0 {name=l1323 lab=u_core_u_txf_mem_6__7_}
C {devices/lab_pin.sym} 5124 2180 0 1 {name=l1324 lab=net236}
C {devices/lab_pin.sym} 5584 2180 0 0 {name=l1325 lab=u_core_u_rxf_mem_6__5_}
C {devices/lab_pin.sym} 5664 2180 0 1 {name=l1326 lab=net237}
C {devices/lab_pin.sym} 6124 2180 0 0 {name=l1327 lab=_0073_}
C {devices/lab_pin.sym} 6204 2180 0 1 {name=l1328 lab=net238}
C {devices/lab_pin.sym} 6664 2180 0 0 {name=l1329 lab=u_core_u_txf_mem_6__3_}
C {devices/lab_pin.sym} 6744 2180 0 1 {name=l1330 lab=net239}
C {devices/lab_pin.sym} 7204 2180 0 0 {name=l1331 lab=u_core_u_txf_mem_1__2_}
C {devices/lab_pin.sym} 7284 2180 0 1 {name=l1332 lab=net240}
C {devices/lab_pin.sym} 7744 2180 0 0 {name=l1333 lab=u_core_u_txf_mem_7__2_}
C {devices/lab_pin.sym} 7824 2180 0 1 {name=l1334 lab=net241}
C {devices/lab_pin.sym} 8284 2180 0 0 {name=l1335 lab=u_core_u_rxf_mem_3__4_}
C {devices/lab_pin.sym} 8364 2180 0 1 {name=l1336 lab=net242}
C {devices/lab_pin.sym} 8824 2180 0 0 {name=l1337 lab=u_core_u_rxf_mem_6__0_}
C {devices/lab_pin.sym} 8904 2180 0 1 {name=l1338 lab=net243}
C {devices/lab_pin.sym} 9364 2180 0 0 {name=l1339 lab=_0068_}
C {devices/lab_pin.sym} 9444 2180 0 1 {name=l1340 lab=net244}
C {devices/lab_pin.sym} 9904 2180 0 0 {name=l1341 lab=u_core_u_rxf_mem_4__1_}
C {devices/lab_pin.sym} 9984 2180 0 1 {name=l1342 lab=net245}
C {devices/lab_pin.sym} 10444 2180 0 0 {name=l1343 lab=u_core_u_rxf_mem_3__5_}
C {devices/lab_pin.sym} 10524 2180 0 1 {name=l1344 lab=net246}
C {devices/lab_pin.sym} 10984 2180 0 0 {name=l1345 lab=_0049_}
C {devices/lab_pin.sym} 11064 2180 0 1 {name=l1346 lab=net247}
C {devices/lab_pin.sym} 11524 2180 0 0 {name=l1347 lab=u_core_u_txf_mem_5__5_}
C {devices/lab_pin.sym} 11604 2180 0 1 {name=l1348 lab=net248}
C {devices/lab_pin.sym} 12064 2180 0 0 {name=l1349 lab=u_core_u_rxf_mem_3__1_}
C {devices/lab_pin.sym} 12144 2180 0 1 {name=l1350 lab=net249}
C {devices/lab_pin.sym} 12604 2180 0 0 {name=l1351 lab=u_core_u_rxf_mem_7__1_}
C {devices/lab_pin.sym} 12684 2180 0 1 {name=l1352 lab=net250}
C {devices/lab_pin.sym} 13144 2180 0 0 {name=l1353 lab=_0077_}
C {devices/lab_pin.sym} 13224 2180 0 1 {name=l1354 lab=net251}
C {devices/lab_pin.sym} 13684 2180 0 0 {name=l1355 lab=u_core_u_rxf_mem_5__6_}
C {devices/lab_pin.sym} 13764 2180 0 1 {name=l1356 lab=net252}
C {devices/lab_pin.sym} 14224 2180 0 0 {name=l1357 lab=u_core_u_rxf_mem_5__2_}
C {devices/lab_pin.sym} 14304 2180 0 1 {name=l1358 lab=net253}
C {devices/lab_pin.sym} 14764 2180 0 0 {name=l1359 lab=_0062_}
C {devices/lab_pin.sym} 14844 2180 0 1 {name=l1360 lab=net254}
C {devices/lab_pin.sym} 15304 2180 0 0 {name=l1361 lab=u_core_u_txf_mem_4__7_}
C {devices/lab_pin.sym} 15384 2180 0 1 {name=l1362 lab=net255}
C {devices/lab_pin.sym} 15844 2180 0 0 {name=l1363 lab=u_core_u_txf_mem_7__4_}
C {devices/lab_pin.sym} 15924 2180 0 1 {name=l1364 lab=net256}
C {devices/lab_pin.sym} 16384 2180 0 0 {name=l1365 lab=u_core_u_txf_mem_5__2_}
C {devices/lab_pin.sym} 16464 2180 0 1 {name=l1366 lab=net257}
C {devices/lab_pin.sym} 16924 2180 0 0 {name=l1367 lab=u_core_u_txf_mem_0__1_}
C {devices/lab_pin.sym} 17004 2180 0 1 {name=l1368 lab=net258}
C {devices/lab_pin.sym} 17464 2180 0 0 {name=l1369 lab=u_core_u_rxf_mem_0__2_}
C {devices/lab_pin.sym} 17544 2180 0 1 {name=l1370 lab=net259}
C {devices/lab_pin.sym} 18004 2180 0 0 {name=l1371 lab=_0239_}
C {devices/lab_pin.sym} 18084 2180 0 1 {name=l1372 lab=net260}
C {devices/lab_pin.sym} 18544 2180 0 0 {name=l1373 lab=u_core_u_txf_mem_5__7_}
C {devices/lab_pin.sym} 18624 2180 0 1 {name=l1374 lab=net261}
C {devices/lab_pin.sym} 184 2300 0 0 {name=l1375 lab=u_core_u_rxf_mem_7__0_}
C {devices/lab_pin.sym} 264 2300 0 1 {name=l1376 lab=net262}
C {devices/lab_pin.sym} 724 2300 0 0 {name=l1377 lab=_0076_}
C {devices/lab_pin.sym} 804 2300 0 1 {name=l1378 lab=net263}
C {devices/lab_pin.sym} 1264 2300 0 0 {name=l1379 lab=u_core_u_txf_mem_7__1_}
C {devices/lab_pin.sym} 1344 2300 0 1 {name=l1380 lab=net264}
C {devices/lab_pin.sym} 1804 2300 0 0 {name=l1381 lab=u_core_u_rxf_mem_0__7_}
C {devices/lab_pin.sym} 1884 2300 0 1 {name=l1382 lab=net265}
C {devices/lab_pin.sym} 2344 2300 0 0 {name=l1383 lab=u_core_u_rxf_mem_7__4_}
C {devices/lab_pin.sym} 2424 2300 0 1 {name=l1384 lab=net266}
C {devices/lab_pin.sym} 2884 2300 0 0 {name=l1385 lab=_0080_}
C {devices/lab_pin.sym} 2964 2300 0 1 {name=l1386 lab=net267}
C {devices/lab_pin.sym} 3424 2300 0 0 {name=l1387 lab=u_core_u_rxf_mem_4__0_}
C {devices/lab_pin.sym} 3504 2300 0 1 {name=l1388 lab=net268}
C {devices/lab_pin.sym} 3964 2300 0 0 {name=l1389 lab=_0052_}
C {devices/lab_pin.sym} 4044 2300 0 1 {name=l1390 lab=net269}
C {devices/lab_pin.sym} 4504 2300 0 0 {name=l1391 lab=u_core_u_rxf_mem_4__3_}
C {devices/lab_pin.sym} 4584 2300 0 1 {name=l1392 lab=net270}
C {devices/lab_pin.sym} 5044 2300 0 0 {name=l1393 lab=_0055_}
C {devices/lab_pin.sym} 5124 2300 0 1 {name=l1394 lab=net271}
C {devices/lab_pin.sym} 5584 2300 0 0 {name=l1395 lab=u_core_u_rxf_mem_5__7_}
C {devices/lab_pin.sym} 5664 2300 0 1 {name=l1396 lab=net272}
C {devices/lab_pin.sym} 6124 2300 0 0 {name=l1397 lab=u_core_u_txf_mem_0__4_}
C {devices/lab_pin.sym} 6204 2300 0 1 {name=l1398 lab=net273}
C {devices/lab_pin.sym} 6664 2300 0 0 {name=l1399 lab=u_core_u_rxf_mem_0__1_}
C {devices/lab_pin.sym} 6744 2300 0 1 {name=l1400 lab=net274}
C {devices/lab_pin.sym} 7204 2300 0 0 {name=l1401 lab=_0238_}
C {devices/lab_pin.sym} 7284 2300 0 1 {name=l1402 lab=net275}
C {devices/lab_pin.sym} 7744 2300 0 0 {name=l1403 lab=u_core_u_rxf_mem_0__5_}
C {devices/lab_pin.sym} 7824 2300 0 1 {name=l1404 lab=net276}
C {devices/lab_pin.sym} 8284 2300 0 0 {name=l1405 lab=_0025_}
C {devices/lab_pin.sym} 8364 2300 0 1 {name=l1406 lab=net277}
C {devices/lab_pin.sym} 8824 2300 0 0 {name=l1407 lab=u_core_u_rxf_mem_4__6_}
C {devices/lab_pin.sym} 8904 2300 0 1 {name=l1408 lab=net278}
C {devices/lab_pin.sym} 9364 2300 0 0 {name=l1409 lab=u_core_u_rxf_mem_5__3_}
C {devices/lab_pin.sym} 9444 2300 0 1 {name=l1410 lab=net279}
C {devices/lab_pin.sym} 9904 2300 0 0 {name=l1411 lab=_0063_}
C {devices/lab_pin.sym} 9984 2300 0 1 {name=l1412 lab=net280}
C {devices/lab_pin.sym} 10444 2300 0 0 {name=l1413 lab=u_core_u_rxf_mem_0__3_}
C {devices/lab_pin.sym} 10524 2300 0 1 {name=l1414 lab=net281}
C {devices/lab_pin.sym} 10984 2300 0 0 {name=l1415 lab=_0240_}
C {devices/lab_pin.sym} 11064 2300 0 1 {name=l1416 lab=net282}
C {devices/lab_pin.sym} 11524 2300 0 0 {name=l1417 lab=u_core_u_rxf_mem_3__0_}
C {devices/lab_pin.sym} 11604 2300 0 1 {name=l1418 lab=net283}
C {devices/lab_pin.sym} 12064 2300 0 0 {name=l1419 lab=_0044_}
C {devices/lab_pin.sym} 12144 2300 0 1 {name=l1420 lab=net284}
C {devices/lab_pin.sym} 12604 2300 0 0 {name=l1421 lab=u_core_u_rxf_mem_7__6_}
C {devices/lab_pin.sym} 12684 2300 0 1 {name=l1422 lab=net285}
C {devices/lab_pin.sym} 13144 2300 0 0 {name=l1423 lab=u_core_u_rxf_mem_6__1_}
C {devices/lab_pin.sym} 13224 2300 0 1 {name=l1424 lab=net286}
C {devices/lab_pin.sym} 13684 2300 0 0 {name=l1425 lab=u_core_u_rxf_mem_0__0_}
C {devices/lab_pin.sym} 13764 2300 0 1 {name=l1426 lab=net287}
C {devices/lab_pin.sym} 14224 2300 0 0 {name=l1427 lab=_0237_}
C {devices/lab_pin.sym} 14304 2300 0 1 {name=l1428 lab=net288}
C {devices/lab_pin.sym} 14764 2300 0 0 {name=l1429 lab=u_core_u_txf_mem_7__5_}
C {devices/lab_pin.sym} 14844 2300 0 1 {name=l1430 lab=net289}
C {devices/lab_pin.sym} 15304 2300 0 0 {name=l1431 lab=u_core_u_rxf_mem_6__2_}
C {devices/lab_pin.sym} 15384 2300 0 1 {name=l1432 lab=net290}
C {devices/lab_pin.sym} 15844 2300 0 0 {name=l1433 lab=_0070_}
C {devices/lab_pin.sym} 15924 2300 0 1 {name=l1434 lab=net291}
C {devices/lab_pin.sym} 16384 2300 0 0 {name=l1435 lab=u_core_u_txf_mem_3__6_}
C {devices/lab_pin.sym} 16464 2300 0 1 {name=l1436 lab=net292}
C {devices/lab_pin.sym} 16924 2300 0 0 {name=l1437 lab=u_core_u_txf_mem_0__3_}
C {devices/lab_pin.sym} 17004 2300 0 1 {name=l1438 lab=net293}
C {devices/lab_pin.sym} 17464 2300 0 0 {name=l1439 lab=u_core_u_rxf_mem_4__5_}
C {devices/lab_pin.sym} 17544 2300 0 1 {name=l1440 lab=net294}
C {devices/lab_pin.sym} 18004 2300 0 0 {name=l1441 lab=_0057_}
C {devices/lab_pin.sym} 18084 2300 0 1 {name=l1442 lab=net295}
C {devices/lab_pin.sym} 18544 2300 0 0 {name=l1443 lab=u_core_u_txf_mem_1__5_}
C {devices/lab_pin.sym} 18624 2300 0 1 {name=l1444 lab=net296}
C {devices/lab_pin.sym} 184 2420 0 0 {name=l1445 lab=u_core_u_rxf_mem_7__5_}
C {devices/lab_pin.sym} 264 2420 0 1 {name=l1446 lab=net297}
C {devices/lab_pin.sym} 724 2420 0 0 {name=l1447 lab=_0081_}
C {devices/lab_pin.sym} 804 2420 0 1 {name=l1448 lab=net298}
C {devices/lab_pin.sym} 1264 2420 0 0 {name=l1449 lab=u_core_u_txf_mem_7__3_}
C {devices/lab_pin.sym} 1344 2420 0 1 {name=l1450 lab=net299}
C {devices/lab_pin.sym} 1804 2420 0 0 {name=l1451 lab=u_core_u_rxf_mem_4__7_}
C {devices/lab_pin.sym} 1884 2420 0 1 {name=l1452 lab=net300}
C {devices/lab_pin.sym} 2344 2420 0 0 {name=l1453 lab=u_core_u_txf_mem_1__3_}
C {devices/lab_pin.sym} 2424 2420 0 1 {name=l1454 lab=net301}
C {devices/lab_pin.sym} 2884 2420 0 0 {name=l1455 lab=u_core_u_rxf_mem_7__3_}
C {devices/lab_pin.sym} 2964 2420 0 1 {name=l1456 lab=net302}
C {devices/lab_pin.sym} 3424 2420 0 0 {name=l1457 lab=_0079_}
C {devices/lab_pin.sym} 3504 2420 0 1 {name=l1458 lab=net303}
C {devices/lab_pin.sym} 3964 2420 0 0 {name=l1459 lab=u_core_tx_bits_3_}
C {devices/lab_pin.sym} 4044 2420 0 1 {name=l1460 lab=net304}
C {devices/lab_pin.sym} 4504 2420 0 0 {name=l1461 lab=u_core_rx_bitn_2_}
C {devices/lab_pin.sym} 4584 2420 0 1 {name=l1462 lab=net305}
C {devices/lab_pin.sym} 5044 2420 0 0 {name=l1463 lab=u_core_rx_pcnt_15_}
C {devices/lab_pin.sym} 5124 2420 0 1 {name=l1464 lab=net306}
C {devices/lab_pin.sym} 5584 2420 0 0 {name=l1465 lab=irq_en_0_}
C {devices/lab_pin.sym} 5664 2420 0 1 {name=l1466 lab=net307}
C {devices/lab_pin.sym} 6124 2420 0 0 {name=l1467 lab=overrun}
C {devices/lab_pin.sym} 6204 2420 0 1 {name=l1468 lab=net308}
C {devices/lab_pin.sym} 6664 2420 0 0 {name=l1469 lab=irq_en_2_}
C {devices/lab_pin.sym} 6744 2420 0 1 {name=l1470 lab=net309}
C {devices/lab_pin.sym} 7204 2420 0 0 {name=l1471 lab=u_core_tx_bits_1_}
C {devices/lab_pin.sym} 7284 2420 0 1 {name=l1472 lab=net310}
C {devices/lab_pin.sym} 7744 2420 0 0 {name=l1473 lab=u_core_tx_pcnt_2_}
C {devices/lab_pin.sym} 7824 2420 0 1 {name=l1474 lab=net311}
C {devices/lab_pin.sym} 8284 2420 0 0 {name=l1475 lab=frame_err}
C {devices/lab_pin.sym} 8364 2420 0 1 {name=l1476 lab=net312}
C {devices/lab_pin.sym} 8824 2420 0 0 {name=l1477 lab=u_core_tx_scnt_3_}
C {devices/lab_pin.sym} 8904 2420 0 1 {name=l1478 lab=net313}
C {devices/lab_pin.sym} 9364 2420 0 0 {name=l1479 lab=u_core_tx_scnt_2_}
C {devices/lab_pin.sym} 9444 2420 0 1 {name=l1480 lab=net314}
C {devices/lab_pin.sym} 9904 2420 0 0 {name=l1481 lab=u_core_u_txf_count_3_}
C {devices/lab_pin.sym} 9984 2420 0 1 {name=l1482 lab=net315}
C {devices/lab_pin.sym} 10444 2420 0 0 {name=l1483 lab=irq_en_1_}
C {devices/lab_pin.sym} 10524 2420 0 1 {name=l1484 lab=net316}
C {devices/lab_pin.sym} 10984 2420 0 0 {name=l1485 lab=u_core_u_rxf_count_3_}
C {devices/lab_pin.sym} 11064 2420 0 1 {name=l1486 lab=net317}
C {devices/lab_pin.sym} 11524 2420 0 0 {name=l1487 lab=u_core_rx_scnt_2_}
C {devices/lab_pin.sym} 11604 2420 0 1 {name=l1488 lab=net318}
C {devices/lab_pin.sym} 12064 2420 0 0 {name=l1489 lab=u_core_rx_pcnt_14_}
C {devices/lab_pin.sym} 12144 2420 0 1 {name=l1490 lab=net319}
C {devices/lab_pin.sym} 12604 2420 0 0 {name=l1491 lab=u_core_u_rxf_count_1_}
C {devices/lab_pin.sym} 12684 2420 0 1 {name=l1492 lab=net320}
C {devices/lab_pin.sym} 13144 2420 0 0 {name=l1493 lab=u_core_tx_pcnt_4_}
C {devices/lab_pin.sym} 13224 2420 0 1 {name=l1494 lab=net321}
C {devices/lab_pin.sym} 13684 2420 0 0 {name=l1495 lab=u_core_tx_pcnt_3_}
C {devices/lab_pin.sym} 13764 2420 0 1 {name=l1496 lab=net322}
C {devices/lab_pin.sym} 14224 2420 0 0 {name=l1497 lab=u_core_tx_bits_2_}
C {devices/lab_pin.sym} 14304 2420 0 1 {name=l1498 lab=net323}
C {devices/lab_pin.sym} 14764 2420 0 0 {name=l1499 lab=u_core_tx_pcnt_15_}
C {devices/lab_pin.sym} 14844 2420 0 1 {name=l1500 lab=net324}
C {devices/lab_pin.sym} 15304 2420 0 0 {name=l1501 lab=baud_div_0_}
C {devices/lab_pin.sym} 15384 2420 0 1 {name=l1502 lab=net325}
C {devices/lab_pin.sym} 15844 2420 0 0 {name=l1503 lab=u_core_u_rxf_count_0_}
C {devices/lab_pin.sym} 15924 2420 0 1 {name=l1504 lab=net326}
C {devices/lab_pin.sym} 16384 2420 0 0 {name=l1505 lab=u_core_rx_scnt_3_}
C {devices/lab_pin.sym} 16464 2420 0 1 {name=l1506 lab=net327}
C {devices/lab_pin.sym} 16924 2420 0 0 {name=l1507 lab=u_core_tx_sr_0_}
C {devices/lab_pin.sym} 17004 2420 0 1 {name=l1508 lab=net328}
C {devices/lab_pin.sym} 17464 2420 0 0 {name=l1509 lab=_0228_}
C {devices/lab_pin.sym} 17544 2420 0 1 {name=l1510 lab=net329}
C {devices/lab_pin.sym} 18004 2420 0 0 {name=l1511 lab=u_core_u_rxf_wptr_0_}
C {devices/lab_pin.sym} 18084 2420 0 1 {name=l1512 lab=net330}
C {devices/lab_pin.sym} 18544 2420 0 0 {name=l1513 lab=u_core_u_rxf_count_2_}
C {devices/lab_pin.sym} 18624 2420 0 1 {name=l1514 lab=net331}
C {devices/lab_pin.sym} 184 2540 0 0 {name=l1515 lab=u_core_tx_scnt_1_}
C {devices/lab_pin.sym} 264 2540 0 1 {name=l1516 lab=net332}
C {devices/lab_pin.sym} 724 2540 0 0 {name=l1517 lab=u_core_u_txf_wptr_0_}
C {devices/lab_pin.sym} 804 2540 0 1 {name=l1518 lab=net333}
C {devices/lab_pin.sym} 1264 2540 0 0 {name=l1519 lab=u_core_tx_pcnt_1_}
C {devices/lab_pin.sym} 1344 2540 0 1 {name=l1520 lab=net334}
C {devices/lab_pin.sym} 1804 2540 0 0 {name=l1521 lab=u_core_rx_byte_2_}
C {devices/lab_pin.sym} 1884 2540 0 1 {name=l1522 lab=net335}
C {devices/lab_pin.sym} 2344 2540 0 0 {name=l1523 lab=u_core_rx_bitn_1_}
C {devices/lab_pin.sym} 2424 2540 0 1 {name=l1524 lab=net336}
C {devices/lab_pin.sym} 2884 2540 0 0 {name=l1525 lab=u_core_tx_pcnt_0_}
C {devices/lab_pin.sym} 2964 2540 0 1 {name=l1526 lab=net337}
C {devices/lab_pin.sym} 3424 2540 0 0 {name=l1527 lab=u_core_tx_pcnt_7_}
C {devices/lab_pin.sym} 3504 2540 0 1 {name=l1528 lab=net338}
C {devices/lab_pin.sym} 3964 2540 0 0 {name=l1529 lab=u_core_tx_pcnt_11_}
C {devices/lab_pin.sym} 4044 2540 0 1 {name=l1530 lab=net339}
C {devices/lab_pin.sym} 4504 2540 0 0 {name=l1531 lab=u_core_rx_scnt_1_}
C {devices/lab_pin.sym} 4584 2540 0 1 {name=l1532 lab=net340}
C {devices/lab_pin.sym} 5044 2540 0 0 {name=l1533 lab=u_core_u_txf_wptr_1_}
C {devices/lab_pin.sym} 5124 2540 0 1 {name=l1534 lab=net341}
C {devices/lab_pin.sym} 5584 2540 0 0 {name=l1535 lab=rx_en}
C {devices/lab_pin.sym} 5664 2540 0 1 {name=l1536 lab=net342}
C {devices/lab_pin.sym} 6124 2540 0 0 {name=l1537 lab=baud_div_9_}
C {devices/lab_pin.sym} 6204 2540 0 1 {name=l1538 lab=net343}
C {devices/lab_pin.sym} 6664 2540 0 0 {name=l1539 lab=u_core_tx_pcnt_6_}
C {devices/lab_pin.sym} 6744 2540 0 1 {name=l1540 lab=net344}
C {devices/lab_pin.sym} 7204 2540 0 0 {name=l1541 lab=u_core_rx_bitn_0_}
C {devices/lab_pin.sym} 7284 2540 0 1 {name=l1542 lab=net345}
C {devices/lab_pin.sym} 7744 2540 0 0 {name=l1543 lab=u_core_tx_scnt_0_}
C {devices/lab_pin.sym} 7824 2540 0 1 {name=l1544 lab=net346}
C {devices/lab_pin.sym} 8284 2540 0 0 {name=l1545 lab=u_core_tx_bits_0_}
C {devices/lab_pin.sym} 8364 2540 0 1 {name=l1546 lab=net347}
C {devices/lab_pin.sym} 8824 2540 0 0 {name=l1547 lab=u_core_rx_byte_3_}
C {devices/lab_pin.sym} 8904 2540 0 1 {name=l1548 lab=net348}
C {devices/lab_pin.sym} 9364 2540 0 0 {name=l1549 lab=u_core_rxd_q_1_}
C {devices/lab_pin.sym} 9444 2540 0 1 {name=l1550 lab=net349}
C {devices/lab_pin.sym} 9904 2540 0 0 {name=l1551 lab=u_core_u_rxf_wptr_1_}
C {devices/lab_pin.sym} 9984 2540 0 1 {name=l1552 lab=net350}
C {devices/lab_pin.sym} 10444 2540 0 0 {name=l1553 lab=paddr[10]}
C {devices/lab_pin.sym} 10524 2540 0 1 {name=l1554 lab=net1}
C {devices/lab_pin.sym} 10984 2540 0 0 {name=l1555 lab=paddr[11]}
C {devices/lab_pin.sym} 11064 2540 0 1 {name=l1556 lab=net2}
C {devices/lab_pin.sym} 11524 2540 0 0 {name=l1557 lab=paddr[2]}
C {devices/lab_pin.sym} 11604 2540 0 1 {name=l1558 lab=net3}
C {devices/lab_pin.sym} 12064 2540 0 0 {name=l1559 lab=paddr[3]}
C {devices/lab_pin.sym} 12144 2540 0 1 {name=l1560 lab=net4}
C {devices/lab_pin.sym} 12604 2540 0 0 {name=l1561 lab=paddr[4]}
C {devices/lab_pin.sym} 12684 2540 0 1 {name=l1562 lab=net5}
C {devices/lab_pin.sym} 13144 2540 0 0 {name=l1563 lab=paddr[5]}
C {devices/lab_pin.sym} 13224 2540 0 1 {name=l1564 lab=net6}
C {devices/lab_pin.sym} 13684 2540 0 0 {name=l1565 lab=paddr[6]}
C {devices/lab_pin.sym} 13764 2540 0 1 {name=l1566 lab=net7}
C {devices/lab_pin.sym} 14224 2540 0 0 {name=l1567 lab=paddr[7]}
C {devices/lab_pin.sym} 14304 2540 0 1 {name=l1568 lab=net8}
C {devices/lab_pin.sym} 14764 2540 0 0 {name=l1569 lab=paddr[8]}
C {devices/lab_pin.sym} 14844 2540 0 1 {name=l1570 lab=net9}
C {devices/lab_pin.sym} 15304 2540 0 0 {name=l1571 lab=paddr[9]}
C {devices/lab_pin.sym} 15384 2540 0 1 {name=l1572 lab=net10}
C {devices/lab_pin.sym} 15844 2540 0 0 {name=l1573 lab=penable}
C {devices/lab_pin.sym} 15924 2540 0 1 {name=l1574 lab=net11}
C {devices/lab_pin.sym} 16384 2540 0 0 {name=l1575 lab=psel}
C {devices/lab_pin.sym} 16464 2540 0 1 {name=l1576 lab=net12}
C {devices/lab_pin.sym} 16924 2540 0 0 {name=l1577 lab=pwdata[0]}
C {devices/lab_pin.sym} 17004 2540 0 1 {name=l1578 lab=net13}
C {devices/lab_pin.sym} 17464 2540 0 0 {name=l1579 lab=pwdata[10]}
C {devices/lab_pin.sym} 17544 2540 0 1 {name=l1580 lab=net14}
C {devices/lab_pin.sym} 18004 2540 0 0 {name=l1581 lab=pwdata[11]}
C {devices/lab_pin.sym} 18084 2540 0 1 {name=l1582 lab=net15}
C {devices/lab_pin.sym} 18544 2540 0 0 {name=l1583 lab=pwdata[12]}
C {devices/lab_pin.sym} 18624 2540 0 1 {name=l1584 lab=net16}
C {devices/lab_pin.sym} 184 2660 0 0 {name=l1585 lab=pwdata[13]}
C {devices/lab_pin.sym} 264 2660 0 1 {name=l1586 lab=net17}
C {devices/lab_pin.sym} 724 2660 0 0 {name=l1587 lab=pwdata[14]}
C {devices/lab_pin.sym} 804 2660 0 1 {name=l1588 lab=net18}
C {devices/lab_pin.sym} 1264 2660 0 0 {name=l1589 lab=pwdata[15]}
C {devices/lab_pin.sym} 1344 2660 0 1 {name=l1590 lab=net19}
C {devices/lab_pin.sym} 1804 2660 0 0 {name=l1591 lab=pwdata[1]}
C {devices/lab_pin.sym} 1884 2660 0 1 {name=l1592 lab=net20}
C {devices/lab_pin.sym} 2344 2660 0 0 {name=l1593 lab=pwdata[7]}
C {devices/lab_pin.sym} 2424 2660 0 1 {name=l1594 lab=net26}
C {devices/lab_pin.sym} 2884 2660 0 0 {name=l1595 lab=pwdata[8]}
C {devices/lab_pin.sym} 2964 2660 0 1 {name=l1596 lab=net27}
C {devices/lab_pin.sym} 3424 2660 0 0 {name=l1597 lab=pwdata[9]}
C {devices/lab_pin.sym} 3504 2660 0 1 {name=l1598 lab=net28}
C {devices/lab_pin.sym} 3964 2660 0 0 {name=l1599 lab=pwrite}
C {devices/lab_pin.sym} 4044 2660 0 1 {name=l1600 lab=net29}
C {devices/lab_pin.sym} 4504 2660 0 0 {name=l1601 lab=rst_n}
C {devices/lab_pin.sym} 4584 2660 0 1 {name=l1602 lab=net30}
C {devices/lab_pin.sym} 5044 2660 0 0 {name=l1603 lab=rxd}
C {devices/lab_pin.sym} 5124 2660 0 1 {name=l1604 lab=net31}
C {devices/lab_pin.sym} 5584 2660 0 0 {name=l1605 lab=_0422_}
C {devices/lab_pin.sym} 5664 2660 0 1 {name=l1606 lab=net70}
C {devices/lab_pin.sym} 6124 2660 0 0 {name=l1607 lab=_0422_}
C {devices/lab_pin.sym} 6204 2660 0 1 {name=l1608 lab=net351}
C {devices/lab_pin.sym} 6664 2660 0 0 {name=l1609 lab=net70}
C {devices/lab_pin.sym} 6744 2660 0 1 {name=l1610 lab=net68}
C {devices/lab_pin.sym} 7204 2660 0 0 {name=l1611 lab=net351}
C {devices/lab_pin.sym} 7284 2660 0 1 {name=l1612 lab=net69}
C {devices/lab_pin.sym} 7744 2660 0 0 {name=l1613 lab=net66}
C {devices/lab_pin.sym} 7824 2660 0 1 {name=l1614 lab=net65}
C {devices/lab_pin.sym} 8284 2660 0 0 {name=l1615 lab=net75}
C {devices/lab_pin.sym} 8364 2660 0 1 {name=l1616 lab=net74}
C {devices/lab_pin.sym} 8824 2660 0 0 {name=l1617 lab=_0479_}
C {devices/lab_pin.sym} 8904 2660 0 1 {name=l1618 lab=net75}
C {devices/lab_pin.sym} 9364 2660 0 0 {name=l1619 lab=_0285_}
C {devices/lab_pin.sym} 9444 2660 0 1 {name=l1620 lab=net66}
C {devices/lab_pin.sym} 184 2930 0 0 {name=l1621 lab=_0468_}
C {devices/lab_pin.sym} 184 2970 0 0 {name=l1622 lab=_0475_}
C {devices/lab_pin.sym} 184 3010 0 0 {name=l1623 lab=_0460_}
C {devices/lab_pin.sym} 184 3050 0 0 {name=l1624 lab=_0466_}
C {devices/lab_pin.sym} 344 2990 0 1 {name=l1625 lab=_0001_}
C {devices/lab_pin.sym} 724 2930 0 0 {name=l1626 lab=_0521_}
C {devices/lab_pin.sym} 724 2970 0 0 {name=l1627 lab=_0272_}
C {devices/lab_pin.sym} 724 3010 0 0 {name=l1628 lab=_0273_}
C {devices/lab_pin.sym} 724 3050 0 0 {name=l1629 lab=net324}
C {devices/lab_pin.sym} 884 2990 0 1 {name=l1630 lab=_0178_}
C {devices/lab_pin.sym} 1264 2930 0 0 {name=l1631 lab=_0529_}
C {devices/lab_pin.sym} 1264 2970 0 0 {name=l1632 lab=_0283_}
C {devices/lab_pin.sym} 1264 3010 0 0 {name=l1633 lab=_0284_}
C {devices/lab_pin.sym} 1264 3050 0 0 {name=l1634 lab=net323}
C {devices/lab_pin.sym} 1424 2990 0 1 {name=l1635 lab=_0185_}
C {devices/lab_pin.sym} 1804 2930 0 0 {name=l1636 lab=_0401_}
C {devices/lab_pin.sym} 1804 2970 0 0 {name=l1637 lab=_0413_}
C {devices/lab_pin.sym} 1804 3010 0 0 {name=l1638 lab=u_core_rx_push}
C {devices/lab_pin.sym} 1964 2970 0 1 {name=l1639 lab=_0612_}
C {devices/lab_pin.sym} 2344 2930 0 0 {name=l1640 lab=net305}
C {devices/lab_pin.sym} 2344 2970 0 0 {name=l1641 lab=_0652_}
C {devices/lab_pin.sym} 2344 3010 0 0 {name=l1642 lab=_0654_}
C {devices/lab_pin.sym} 2504 2970 0 1 {name=l1643 lab=_0154_}
C {devices/lab_pin.sym} 2884 2930 0 0 {name=l1644 lab=_0396_}
C {devices/lab_pin.sym} 2884 2970 0 0 {name=l1645 lab=_0650_}
C {devices/lab_pin.sym} 2884 3010 0 0 {name=l1646 lab=_0649_}
C {devices/lab_pin.sym} 3044 2970 0 1 {name=l1647 lab=_0152_}
C {devices/lab_pin.sym} 3424 2930 0 0 {name=l1648 lab=_0397_}
C {devices/lab_pin.sym} 3424 2970 0 0 {name=l1649 lab=_0649_}
C {devices/lab_pin.sym} 3424 3010 0 0 {name=l1650 lab=_0652_}
C {devices/lab_pin.sym} 3584 2970 0 1 {name=l1651 lab=_0153_}
C {devices/lab_pin.sym} 3964 2930 0 0 {name=l1652 lab=_0453_}
C {devices/lab_pin.sym} 3964 2970 0 0 {name=l1653 lab=_0454_}
C {devices/lab_pin.sym} 3964 3010 0 0 {name=l1654 lab=_0459_}
C {devices/lab_pin.sym} 4124 2970 0 1 {name=l1655 lab=_0466_}
C {devices/lab_pin.sym} 4504 2930 0 0 {name=l1656 lab=u_core_rx_pcnt_1_}
C {devices/lab_pin.sym} 4504 2970 0 0 {name=l1657 lab=u_core_rx_pcnt_0_}
C {devices/lab_pin.sym} 4504 3010 0 0 {name=l1658 lab=u_core_rx_pcnt_2_}
C {devices/lab_pin.sym} 4664 2970 0 1 {name=l1659 lab=_0541_}
C {devices/lab_pin.sym} 5044 2930 0 0 {name=l1660 lab=u_core_rx_pcnt_10_}
C {devices/lab_pin.sym} 5044 2970 0 0 {name=l1661 lab=_0555_}
C {devices/lab_pin.sym} 5044 3010 0 0 {name=l1662 lab=u_core_rx_pcnt_11_}
C {devices/lab_pin.sym} 5204 2970 0 1 {name=l1663 lab=_0560_}
C {devices/lab_pin.sym} 5584 2930 0 0 {name=l1664 lab=net83}
C {devices/lab_pin.sym} 5584 2970 0 0 {name=l1665 lab=_0569_}
C {devices/lab_pin.sym} 5584 3010 0 0 {name=l1666 lab=_0570_}
C {devices/lab_pin.sym} 5744 2970 0 1 {name=l1667 lab=_0571_}
C {devices/lab_pin.sym} 6124 2930 0 0 {name=l1668 lab=baud_div_5_}
C {devices/lab_pin.sym} 6124 2970 0 0 {name=l1669 lab=net71}
C {devices/lab_pin.sym} 6124 3010 0 0 {name=l1670 lab=_0603_}
C {devices/lab_pin.sym} 6284 2970 0 1 {name=l1671 lab=net44}
C {devices/lab_pin.sym} 6664 2930 0 0 {name=l1672 lab=u_core_rx_scnt_1_}
C {devices/lab_pin.sym} 6664 2970 0 0 {name=l1673 lab=u_core_rx_scnt_0_}
C {devices/lab_pin.sym} 6664 3010 0 0 {name=l1674 lab=u_core_rx_scnt_2_}
C {devices/lab_pin.sym} 6824 2970 0 1 {name=l1675 lab=_0645_}
C {devices/lab_pin.sym} 7204 2930 0 0 {name=l1676 lab=_0457_}
C {devices/lab_pin.sym} 7204 2970 0 0 {name=l1677 lab=_0638_}
C {devices/lab_pin.sym} 7204 3010 0 0 {name=l1678 lab=u_core_rx_scnt_3_}
C {devices/lab_pin.sym} 7364 2970 0 1 {name=l1679 lab=_0646_}
C {devices/lab_pin.sym} 7744 2930 0 0 {name=l1680 lab=tx_en}
C {devices/lab_pin.sym} 7744 2970 0 0 {name=l1681 lab=_0480_}
C {devices/lab_pin.sym} 7744 3010 0 0 {name=l1682 lab=u_core_tx_busy}
C {devices/lab_pin.sym} 7904 2970 0 1 {name=l1683 lab=_0242_}
C {devices/lab_pin.sym} 8284 2930 0 0 {name=l1684 lab=_0517_}
C {devices/lab_pin.sym} 8284 2970 0 0 {name=l1685 lab=_0519_}
C {devices/lab_pin.sym} 8284 3010 0 0 {name=l1686 lab=_0655_}
C {devices/lab_pin.sym} 8444 2970 0 1 {name=l1687 lab=_0252_}
C {devices/lab_pin.sym} 8824 2930 0 0 {name=l1688 lab=_0242_}
C {devices/lab_pin.sym} 8824 2970 0 0 {name=l1689 lab=_0251_}
C {devices/lab_pin.sym} 8824 3010 0 0 {name=l1690 lab=u_core_tx_pcnt_5_}
C {devices/lab_pin.sym} 8984 2970 0 1 {name=l1691 lab=_0253_}
C {devices/lab_pin.sym} 9364 2930 0 0 {name=l1692 lab=u_core_tx_scnt_0_}
C {devices/lab_pin.sym} 9364 2970 0 0 {name=l1693 lab=u_core_tx_scnt_1_}
C {devices/lab_pin.sym} 9364 3010 0 0 {name=l1694 lab=u_core_tx_scnt_2_}
C {devices/lab_pin.sym} 9524 2970 0 1 {name=l1695 lab=_0277_}
C {devices/lab_pin.sym} 9904 2930 0 0 {name=l1696 lab=net304}
C {devices/lab_pin.sym} 9904 2970 0 0 {name=l1697 lab=_0282_}
C {devices/lab_pin.sym} 9904 3010 0 0 {name=l1698 lab=_0522_}
C {devices/lab_pin.sym} 10064 2970 0 1 {name=l1699 lab=_0186_}
C {devices/lab_pin.sym} 10444 2930 0 0 {name=l1700 lab=net82}
C {devices/lab_pin.sym} 10444 2970 0 0 {name=l1701 lab=_0522_}
C {devices/lab_pin.sym} 10444 3010 0 0 {name=l1702 lab=net78}
C {devices/lab_pin.sym} 10604 2970 0 1 {name=l1703 lab=_0318_}
C {devices/lab_pin.sym} 10984 2930 0 0 {name=l1704 lab=_0426_}
C {devices/lab_pin.sym} 10984 2970 0 0 {name=l1705 lab=_0432_}
C {devices/lab_pin.sym} 10984 3010 0 0 {name=l1706 lab=_0431_}
C {devices/lab_pin.sym} 11144 2970 0 1 {name=l1707 lab=_0433_}
C {devices/lab_pin.sym} 11524 2930 0 0 {name=l1708 lab=_0434_}
C {devices/lab_pin.sym} 11524 2970 0 0 {name=l1709 lab=_0443_}
C {devices/lab_pin.sym} 11524 3010 0 0 {name=l1710 lab=_0446_}
C {devices/lab_pin.sym} 11684 2970 0 1 {name=l1711 lab=_0447_}
C {devices/lab_pin.sym} 12064 2930 0 0 {name=l1712 lab=_0513_}
C {devices/lab_pin.sym} 12064 2970 0 0 {name=l1713 lab=_0514_}
C {devices/lab_pin.sym} 12064 3010 0 0 {name=l1714 lab=_0515_}
C {devices/lab_pin.sym} 12224 2970 0 1 {name=l1715 lab=_0516_}
C {devices/lab_pin.sym} 12604 2930 0 0 {name=l1716 lab=u_core_rx_bitn_0_}
C {devices/lab_pin.sym} 12604 2970 0 0 {name=l1717 lab=u_core_rx_bitn_1_}
C {devices/lab_pin.sym} 12604 3010 0 0 {name=l1718 lab=_0387_}
C {devices/lab_pin.sym} 12764 2970 0 1 {name=l1719 lab=_0651_}
C {devices/lab_pin.sym} 13144 2930 0 0 {name=l1720 lab=tx_en}
C {devices/lab_pin.sym} 13144 2970 0 0 {name=l1721 lab=_0480_}
C {devices/lab_pin.sym} 13144 3010 0 0 {name=l1722 lab=u_core_tx_busy}
C {devices/lab_pin.sym} 13304 2970 0 1 {name=l1723 lab=_0655_}
C {devices/lab_pin.sym} 13684 2930 0 0 {name=l1724 lab=_0521_}
C {devices/lab_pin.sym} 13684 2970 0 0 {name=l1725 lab=net61}
C {devices/lab_pin.sym} 13684 3010 0 0 {name=l1726 lab=net52}
C {devices/lab_pin.sym} 13844 2970 0 1 {name=l1727 lab=_0280_}
C {devices/lab_pin.sym} 14224 2930 0 0 {name=l1728 lab=u_core_u_rxf_count_0_}
C {devices/lab_pin.sym} 14224 2970 0 0 {name=l1729 lab=_0291_}
C {devices/lab_pin.sym} 14224 3010 0 0 {name=l1730 lab=_0290_}
C {devices/lab_pin.sym} 14384 2970 0 1 {name=l1731 lab=_0294_}
C {devices/lab_pin.sym} 14764 2930 0 0 {name=l1732 lab=u_core_rx_pcnt_13_}
C {devices/lab_pin.sym} 14764 2970 0 0 {name=l1733 lab=_0376_}
C {devices/lab_pin.sym} 14764 3010 0 0 {name=l1734 lab=u_core_rx_pcnt_12_}
C {devices/lab_pin.sym} 14764 3050 0 0 {name=l1735 lab=_0378_}
C {devices/lab_pin.sym} 14924 2990 0 1 {name=l1736 lab=_0420_}
C {devices/lab_pin.sym} 15304 2930 0 0 {name=l1737 lab=u_core_rx_pcnt_7_}
C {devices/lab_pin.sym} 15304 2970 0 0 {name=l1738 lab=_0382_}
C {devices/lab_pin.sym} 15304 3010 0 0 {name=l1739 lab=u_core_rx_pcnt_6_}
C {devices/lab_pin.sym} 15304 3050 0 0 {name=l1740 lab=_0448_}
C {devices/lab_pin.sym} 15464 2990 0 1 {name=l1741 lab=_0449_}
C {devices/lab_pin.sym} 15844 2930 0 0 {name=l1742 lab=_0374_}
C {devices/lab_pin.sym} 15844 2970 0 0 {name=l1743 lab=u_core_tx_pcnt_15_}
C {devices/lab_pin.sym} 15844 3010 0 0 {name=l1744 lab=u_core_tx_pcnt_14_}
C {devices/lab_pin.sym} 15844 3050 0 0 {name=l1745 lab=_0375_}
C {devices/lab_pin.sym} 16004 2990 0 1 {name=l1746 lab=_0485_}
C {devices/lab_pin.sym} 16384 2930 0 0 {name=l1747 lab=_0379_}
C {devices/lab_pin.sym} 16384 2970 0 0 {name=l1748 lab=u_core_tx_pcnt_9_}
C {devices/lab_pin.sym} 16384 3010 0 0 {name=l1749 lab=u_core_tx_pcnt_8_}
C {devices/lab_pin.sym} 16384 3050 0 0 {name=l1750 lab=_0381_}
C {devices/lab_pin.sym} 16544 2990 0 1 {name=l1751 lab=_0493_}
C {devices/lab_pin.sym} 16924 2930 0 0 {name=l1752 lab=_0461_}
C {devices/lab_pin.sym} 16924 2970 0 0 {name=l1753 lab=_0463_}
C {devices/lab_pin.sym} 16924 3010 0 0 {name=l1754 lab=_0536_}
C {devices/lab_pin.sym} 16924 3050 0 0 {name=l1755 lab=net312}
C {devices/lab_pin.sym} 17084 2990 0 1 {name=l1756 lab=_0005_}
C {devices/lab_pin.sym} 17464 2930 0 0 {name=l1757 lab=_0414_}
C {devices/lab_pin.sym} 17464 2970 0 0 {name=l1758 lab=_0462_}
C {devices/lab_pin.sym} 17464 3010 0 0 {name=l1759 lab=_0537_}
C {devices/lab_pin.sym} 17464 3050 0 0 {name=l1760 lab=net308}
C {devices/lab_pin.sym} 17624 2990 0 1 {name=l1761 lab=_0006_}
C {devices/lab_pin.sym} 18004 2930 0 0 {name=l1762 lab=irq_en_0_}
C {devices/lab_pin.sym} 18004 2970 0 0 {name=l1763 lab=net73}
C {devices/lab_pin.sym} 18004 3010 0 0 {name=l1764 lab=net71}
C {devices/lab_pin.sym} 18004 3050 0 0 {name=l1765 lab=baud_div_0_}
C {devices/lab_pin.sym} 18164 2990 0 1 {name=l1766 lab=_0580_}
C {devices/lab_pin.sym} 18544 2930 0 0 {name=l1767 lab=_0401_}
C {devices/lab_pin.sym} 18544 2970 0 0 {name=l1768 lab=_0534_}
C {devices/lab_pin.sym} 18544 3010 0 0 {name=l1769 lab=net73}
C {devices/lab_pin.sym} 18544 3050 0 0 {name=l1770 lab=irq_en_1_}
C {devices/lab_pin.sym} 18704 2990 0 1 {name=l1771 lab=_0581_}
C {devices/lab_pin.sym} 184 3230 0 0 {name=l1772 lab=baud_div_1_}
C {devices/lab_pin.sym} 184 3270 0 0 {name=l1773 lab=net71}
C {devices/lab_pin.sym} 184 3310 0 0 {name=l1774 lab=net67}
C {devices/lab_pin.sym} 184 3350 0 0 {name=l1775 lab=_0585_}
C {devices/lab_pin.sym} 344 3290 0 1 {name=l1776 lab=_0586_}
C {devices/lab_pin.sym} 724 3230 0 0 {name=l1777 lab=net74}
C {devices/lab_pin.sym} 724 3270 0 0 {name=l1778 lab=_0534_}
C {devices/lab_pin.sym} 724 3310 0 0 {name=l1779 lab=net73}
C {devices/lab_pin.sym} 724 3350 0 0 {name=l1780 lab=irq_en_2_}
C {devices/lab_pin.sym} 884 3290 0 1 {name=l1781 lab=_0590_}
C {devices/lab_pin.sym} 1264 3230 0 0 {name=l1782 lab=frame_err}
C {devices/lab_pin.sym} 1264 3270 0 0 {name=l1783 lab=_0534_}
C {devices/lab_pin.sym} 1264 3310 0 0 {name=l1784 lab=net67}
C {devices/lab_pin.sym} 1264 3350 0 0 {name=l1785 lab=_0602_}
C {devices/lab_pin.sym} 1424 3290 0 1 {name=l1786 lab=_0603_}
C {devices/lab_pin.sym} 1804 3230 0 0 {name=l1787 lab=baud_div_7_}
C {devices/lab_pin.sym} 1804 3270 0 0 {name=l1788 lab=net71}
C {devices/lab_pin.sym} 1804 3310 0 0 {name=l1789 lab=net67}
C {devices/lab_pin.sym} 1804 3350 0 0 {name=l1790 lab=_0610_}
C {devices/lab_pin.sym} 1964 3290 0 1 {name=l1791 lab=net46}
C {devices/lab_pin.sym} 2344 3230 0 0 {name=l1792 lab=_0400_}
C {devices/lab_pin.sym} 2344 3270 0 0 {name=l1793 lab=_0287_}
C {devices/lab_pin.sym} 2344 3310 0 0 {name=l1794 lab=_0288_}
C {devices/lab_pin.sym} 2344 3350 0 0 {name=l1795 lab=_0296_}
C {devices/lab_pin.sym} 2504 3290 0 1 {name=l1796 lab=_0298_}
C {devices/lab_pin.sym} 2884 3230 0 0 {name=l1797 lab=net328}
C {devices/lab_pin.sym} 2884 3270 0 0 {name=l1798 lab=net53}
C {devices/lab_pin.sym} 2884 3310 0 0 {name=l1799 lab=_0324_}
C {devices/lab_pin.sym} 2884 3350 0 0 {name=l1800 lab=_0275_}
C {devices/lab_pin.sym} 3044 3290 0 1 {name=l1801 lab=_0228_}
C {devices/lab_pin.sym} 3424 3230 0 0 {name=l1802 lab=net77}
C {devices/lab_pin.sym} 3424 3270 0 0 {name=l1803 lab=u_core_rstate_2_}
C {devices/lab_pin.sym} 3424 3310 0 0 {name=l1804 lab=_0464_}
C {devices/lab_pin.sym} 3424 3350 0 0 {name=l1805 lab=_0461_}
C {devices/lab_pin.sym} 3584 3290 0 1 {name=l1806 lab=_0472_}
C {devices/lab_pin.sym} 3964 3230 0 0 {name=l1807 lab=u_core_rxd_q_1_}
C {devices/lab_pin.sym} 3964 3270 0 0 {name=l1808 lab=_0455_}
C {devices/lab_pin.sym} 3964 3310 0 0 {name=l1809 lab=_0472_}
C {devices/lab_pin.sym} 3964 3350 0 0 {name=l1810 lab=_0471_}
C {devices/lab_pin.sym} 4124 3290 0 1 {name=l1811 lab=_0003_}
C {devices/lab_pin.sym} 4504 3230 0 0 {name=l1812 lab=net342}
C {devices/lab_pin.sym} 4504 3270 0 0 {name=l1813 lab=u_core_rstate_2_}
C {devices/lab_pin.sym} 4504 3310 0 0 {name=l1814 lab=_0473_}
C {devices/lab_pin.sym} 4504 3350 0 0 {name=l1815 lab=_0474_}
C {devices/lab_pin.sym} 4664 3290 0 1 {name=l1816 lab=_0002_}
C {devices/lab_pin.sym} 5044 3230 0 0 {name=l1817 lab=_0410_}
C {devices/lab_pin.sym} 5044 3270 0 0 {name=l1818 lab=_0571_}
C {devices/lab_pin.sym} 5044 3310 0 0 {name=l1819 lab=_0575_}
C {devices/lab_pin.sym} 5044 3350 0 0 {name=l1820 lab=_0534_}
C {devices/lab_pin.sym} 5204 3290 0 1 {name=l1821 lab=_0576_}
C {devices/lab_pin.sym} 5584 3230 0 0 {name=l1822 lab=u_core_rstate_2_}
C {devices/lab_pin.sym} 5584 3270 0 0 {name=l1823 lab=_0453_}
C {devices/lab_pin.sym} 5584 3310 0 0 {name=l1824 lab=_0454_}
C {devices/lab_pin.sym} 5584 3350 0 0 {name=l1825 lab=_0647_}
C {devices/lab_pin.sym} 5744 3290 0 1 {name=l1826 lab=_0648_}
C {devices/lab_pin.sym} 6124 3230 0 0 {name=l1827 lab=u_core_tx_pcnt_9_}
C {devices/lab_pin.sym} 6124 3270 0 0 {name=l1828 lab=u_core_tx_pcnt_8_}
C {devices/lab_pin.sym} 6124 3310 0 0 {name=l1829 lab=_0258_}
C {devices/lab_pin.sym} 6124 3350 0 0 {name=l1830 lab=u_core_tx_pcnt_10_}
C {devices/lab_pin.sym} 6284 3290 0 1 {name=l1831 lab=_0266_}
C {devices/lab_pin.sym} 6664 3230 0 0 {name=l1832 lab=net339}
C {devices/lab_pin.sym} 6664 3270 0 0 {name=l1833 lab=_0252_}
C {devices/lab_pin.sym} 6664 3310 0 0 {name=l1834 lab=_0265_}
C {devices/lab_pin.sym} 6664 3350 0 0 {name=l1835 lab=_0267_}
C {devices/lab_pin.sym} 6824 3290 0 1 {name=l1836 lab=_0174_}
C {devices/lab_pin.sym} 7204 3230 0 0 {name=l1837 lab=u_core_tx_pcnt_11_}
C {devices/lab_pin.sym} 7204 3270 0 0 {name=l1838 lab=_0242_}
C {devices/lab_pin.sym} 7204 3310 0 0 {name=l1839 lab=_0264_}
C {devices/lab_pin.sym} 7204 3350 0 0 {name=l1840 lab=u_core_tx_pcnt_12_}
C {devices/lab_pin.sym} 7364 3290 0 1 {name=l1841 lab=_0270_}
C {devices/lab_pin.sym} 7744 3230 0 0 {name=l1842 lab=u_core_tx_pcnt_13_}
C {devices/lab_pin.sym} 7744 3270 0 0 {name=l1843 lab=_0252_}
C {devices/lab_pin.sym} 7744 3310 0 0 {name=l1844 lab=_0269_}
C {devices/lab_pin.sym} 7744 3350 0 0 {name=l1845 lab=_0271_}
C {devices/lab_pin.sym} 7904 3290 0 1 {name=l1846 lab=_0176_}
C {devices/lab_pin.sym} 8284 3230 0 0 {name=l1847 lab=u_core_tx_pcnt_13_}
C {devices/lab_pin.sym} 8284 3270 0 0 {name=l1848 lab=_0242_}
C {devices/lab_pin.sym} 8284 3310 0 0 {name=l1849 lab=_0268_}
C {devices/lab_pin.sym} 8284 3350 0 0 {name=l1850 lab=u_core_tx_pcnt_14_}
C {devices/lab_pin.sym} 8444 3290 0 1 {name=l1851 lab=_0274_}
C {devices/lab_pin.sym} 8824 3230 0 0 {name=l1852 lab=u_core_u_rxf_wptr_0_}
C {devices/lab_pin.sym} 8824 3270 0 0 {name=l1853 lab=u_core_u_rxf_wptr_1_}
C {devices/lab_pin.sym} 8824 3310 0 0 {name=l1854 lab=_0611_}
C {devices/lab_pin.sym} 8824 3350 0 0 {name=l1855 lab=u_core_u_rxf_wptr_2_}
C {devices/lab_pin.sym} 8984 3290 0 1 {name=l1856 lab=_0300_}
C {devices/lab_pin.sym} 9364 3230 0 0 {name=l1857 lab=u_core_u_txf_count_2_}
C {devices/lab_pin.sym} 9364 3270 0 0 {name=l1858 lab=_0305_}
C {devices/lab_pin.sym} 9364 3310 0 0 {name=l1859 lab=_0310_}
C {devices/lab_pin.sym} 9364 3350 0 0 {name=l1860 lab=_0313_}
C {devices/lab_pin.sym} 9524 3290 0 1 {name=l1861 lab=_0314_}
C {devices/lab_pin.sym} 9904 3230 0 0 {name=l1862 lab=u_core_u_txf_wptr_0_}
C {devices/lab_pin.sym} 9904 3270 0 0 {name=l1863 lab=u_core_u_txf_wptr_1_}
C {devices/lab_pin.sym} 9904 3310 0 0 {name=l1864 lab=_0625_}
C {devices/lab_pin.sym} 9904 3350 0 0 {name=l1865 lab=u_core_u_txf_wptr_2_}
C {devices/lab_pin.sym} 10064 3290 0 1 {name=l1866 lab=_0316_}
C {devices/lab_pin.sym} 10444 3230 0 0 {name=l1867 lab=_0440_}
C {devices/lab_pin.sym} 10444 3270 0 0 {name=l1868 lab=_0441_}
C {devices/lab_pin.sym} 10444 3310 0 0 {name=l1869 lab=_0442_}
C {devices/lab_pin.sym} 10444 3350 0 0 {name=l1870 lab=baud_div_4_}
C {devices/lab_pin.sym} 10444 3390 0 0 {name=l1871 lab=_0384_}
C {devices/lab_pin.sym} 10604 3310 0 1 {name=l1872 lab=_0443_}
C {devices/lab_pin.sym} 10984 3230 0 0 {name=l1873 lab=_0456_}
C {devices/lab_pin.sym} 10984 3270 0 0 {name=l1874 lab=_0643_}
C {devices/lab_pin.sym} 10984 3310 0 0 {name=l1875 lab=_0644_}
C {devices/lab_pin.sym} 10984 3350 0 0 {name=l1876 lab=_0642_}
C {devices/lab_pin.sym} 10984 3390 0 0 {name=l1877 lab=net340}
C {devices/lab_pin.sym} 11144 3310 0 1 {name=l1878 lab=_0149_}
C {devices/lab_pin.sym} 11524 3230 0 0 {name=l1879 lab=_0458_}
C {devices/lab_pin.sym} 11524 3270 0 0 {name=l1880 lab=_0643_}
C {devices/lab_pin.sym} 11524 3310 0 0 {name=l1881 lab=_0645_}
C {devices/lab_pin.sym} 11524 3350 0 0 {name=l1882 lab=_0642_}
C {devices/lab_pin.sym} 11524 3390 0 0 {name=l1883 lab=net318}
C {devices/lab_pin.sym} 11684 3310 0 1 {name=l1884 lab=_0150_}
C {devices/lab_pin.sym} 12064 3230 0 0 {name=l1885 lab=_0459_}
C {devices/lab_pin.sym} 12064 3270 0 0 {name=l1886 lab=_0643_}
C {devices/lab_pin.sym} 12064 3310 0 0 {name=l1887 lab=_0646_}
C {devices/lab_pin.sym} 12064 3350 0 0 {name=l1888 lab=_0642_}
C {devices/lab_pin.sym} 12064 3390 0 0 {name=l1889 lab=net327}
C {devices/lab_pin.sym} 12224 3310 0 1 {name=l1890 lab=_0151_}
C {devices/lab_pin.sym} 12604 3230 0 0 {name=l1891 lab=_0520_}
C {devices/lab_pin.sym} 12604 3270 0 0 {name=l1892 lab=_0243_}
C {devices/lab_pin.sym} 12604 3310 0 0 {name=l1893 lab=_0244_}
C {devices/lab_pin.sym} 12604 3350 0 0 {name=l1894 lab=_0655_}
C {devices/lab_pin.sym} 12604 3390 0 0 {name=l1895 lab=net334}
C {devices/lab_pin.sym} 12764 3310 0 1 {name=l1896 lab=_0164_}
C {devices/lab_pin.sym} 13144 3230 0 0 {name=l1897 lab=_0520_}
C {devices/lab_pin.sym} 13144 3270 0 0 {name=l1898 lab=_0246_}
C {devices/lab_pin.sym} 13144 3310 0 0 {name=l1899 lab=_0247_}
C {devices/lab_pin.sym} 13144 3350 0 0 {name=l1900 lab=_0655_}
C {devices/lab_pin.sym} 13144 3390 0 0 {name=l1901 lab=net311}
C {devices/lab_pin.sym} 13304 3310 0 1 {name=l1902 lab=_0165_}
C {devices/lab_pin.sym} 13684 3230 0 0 {name=l1903 lab=_0520_}
C {devices/lab_pin.sym} 13684 3270 0 0 {name=l1904 lab=_0248_}
C {devices/lab_pin.sym} 13684 3310 0 0 {name=l1905 lab=_0249_}
C {devices/lab_pin.sym} 13684 3350 0 0 {name=l1906 lab=_0655_}
C {devices/lab_pin.sym} 13684 3390 0 0 {name=l1907 lab=net322}
C {devices/lab_pin.sym} 13844 3310 0 1 {name=l1908 lab=_0166_}
C {devices/lab_pin.sym} 14224 3230 0 0 {name=l1909 lab=_0524_}
C {devices/lab_pin.sym} 14224 3270 0 0 {name=l1910 lab=_0275_}
C {devices/lab_pin.sym} 14224 3310 0 0 {name=l1911 lab=_0276_}
C {devices/lab_pin.sym} 14224 3350 0 0 {name=l1912 lab=net54}
C {devices/lab_pin.sym} 14224 3390 0 0 {name=l1913 lab=net332}
C {devices/lab_pin.sym} 14384 3310 0 1 {name=l1914 lab=_0180_}
C {devices/lab_pin.sym} 14764 3230 0 0 {name=l1915 lab=_0525_}
C {devices/lab_pin.sym} 14764 3270 0 0 {name=l1916 lab=_0275_}
C {devices/lab_pin.sym} 14764 3310 0 0 {name=l1917 lab=_0277_}
C {devices/lab_pin.sym} 14764 3350 0 0 {name=l1918 lab=net54}
C {devices/lab_pin.sym} 14764 3390 0 0 {name=l1919 lab=net314}
C {devices/lab_pin.sym} 14924 3310 0 1 {name=l1920 lab=_0181_}
C {devices/lab_pin.sym} 15304 3230 0 0 {name=l1921 lab=u_core_tx_busy}
C {devices/lab_pin.sym} 15304 3270 0 0 {name=l1922 lab=_0528_}
C {devices/lab_pin.sym} 15304 3310 0 0 {name=l1923 lab=_0280_}
C {devices/lab_pin.sym} 15304 3350 0 0 {name=l1924 lab=_0281_}
C {devices/lab_pin.sym} 15304 3390 0 0 {name=l1925 lab=net310}
C {devices/lab_pin.sym} 15464 3310 0 1 {name=l1926 lab=_0184_}
C {devices/lab_pin.sym} 15844 3230 0 0 {name=l1927 lab=net77}
C {devices/lab_pin.sym} 15844 3270 0 0 {name=l1928 lab=u_core_rstate_2_}
C {devices/lab_pin.sym} 15844 3310 0 0 {name=l1929 lab=_0463_}
C {devices/lab_pin.sym} 15844 3350 0 0 {name=l1930 lab=_0464_}
C {devices/lab_pin.sym} 15844 3380 0 0 {name=l1931 lab=_0470_}
C {devices/lab_pin.sym} 16004 3310 0 1 {name=l1932 lab=_0004_}
C {devices/lab_pin.sym} 16384 3230 0 0 {name=l1933 lab=_0383_}
C {devices/lab_pin.sym} 16384 3270 0 0 {name=l1934 lab=baud_div_5_}
C {devices/lab_pin.sym} 16384 3310 0 0 {name=l1935 lab=_0444_}
C {devices/lab_pin.sym} 16384 3350 0 0 {name=l1936 lab=_0445_}
C {devices/lab_pin.sym} 16544 3290 0 1 {name=l1937 lab=_0446_}
C {devices/lab_pin.sym} 16924 3230 0 0 {name=l1938 lab=net77}
C {devices/lab_pin.sym} 16924 3270 0 0 {name=l1939 lab=_0577_}
C {devices/lab_pin.sym} 16924 3310 0 0 {name=l1940 lab=_0581_}
C {devices/lab_pin.sym} 16924 3350 0 0 {name=l1941 lab=_0586_}
C {devices/lab_pin.sym} 17084 3290 0 1 {name=l1942 lab=net40}
C {devices/lab_pin.sym} 17464 3230 0 0 {name=l1943 lab=u_core_rstate_4_}
C {devices/lab_pin.sym} 17464 3270 0 0 {name=l1944 lab=_0466_}
C {devices/lab_pin.sym} 17464 3310 0 0 {name=l1945 lab=_0648_}
C {devices/lab_pin.sym} 17464 3350 0 0 {name=l1946 lab=_0396_}
C {devices/lab_pin.sym} 17624 3290 0 1 {name=l1947 lab=_0649_}
C {devices/lab_pin.sym} 18004 3230 0 0 {name=l1948 lab=u_core_rstate_4_}
C {devices/lab_pin.sym} 18004 3270 0 0 {name=l1949 lab=_0466_}
C {devices/lab_pin.sym} 18004 3310 0 0 {name=l1950 lab=_0648_}
C {devices/lab_pin.sym} 18004 3350 0 0 {name=l1951 lab=_0651_}
C {devices/lab_pin.sym} 18164 3290 0 1 {name=l1952 lab=_0652_}
C {devices/lab_pin.sym} 18544 3230 0 0 {name=l1953 lab=_0517_}
C {devices/lab_pin.sym} 18544 3270 0 0 {name=l1954 lab=_0519_}
C {devices/lab_pin.sym} 18544 3310 0 0 {name=l1955 lab=_0527_}
C {devices/lab_pin.sym} 18544 3350 0 0 {name=l1956 lab=_0655_}
C {devices/lab_pin.sym} 18704 3290 0 1 {name=l1957 lab=_0278_}
C {devices/lab_pin.sym} 184 3530 0 0 {name=l1958 lab=u_core_tx_busy}
C {devices/lab_pin.sym} 184 3570 0 0 {name=l1959 lab=_0530_}
C {devices/lab_pin.sym} 184 3610 0 0 {name=l1960 lab=_0527_}
C {devices/lab_pin.sym} 184 3650 0 0 {name=l1961 lab=_0522_}
C {devices/lab_pin.sym} 344 3590 0 1 {name=l1962 lab=_0531_}
C {devices/lab_pin.sym} 724 3530 0 0 {name=l1963 lab=_0385_}
C {devices/lab_pin.sym} 724 3570 0 0 {name=l1964 lab=u_core_rstate_0_}
C {devices/lab_pin.sym} 724 3610 0 0 {name=l1965 lab=_0461_}
C {devices/lab_pin.sym} 724 3650 0 0 {name=l1966 lab=_0463_}
C {devices/lab_pin.sym} 724 3690 0 0 {name=l1967 lab=_0386_}
C {devices/lab_pin.sym} 884 3610 0 1 {name=l1968 lab=_0000_}
C {devices/lab_pin.sym} 1264 3530 0 0 {name=l1969 lab=irq_en_0_}
C {devices/lab_pin.sym} 1264 3570 0 0 {name=l1970 lab=_0477_}
C {devices/lab_pin.sym} 1264 3610 0 0 {name=l1971 lab=net74}
C {devices/lab_pin.sym} 1264 3650 0 0 {name=l1972 lab=irq_en_1_}
C {devices/lab_pin.sym} 1264 3690 0 0 {name=l1973 lab=_0478_}
C {devices/lab_pin.sym} 1424 3610 0 1 {name=l1974 lab=net32}
C {devices/lab_pin.sym} 1804 3530 0 0 {name=l1975 lab=baud_div_2_}
C {devices/lab_pin.sym} 1804 3570 0 0 {name=l1976 lab=_0393_}
C {devices/lab_pin.sym} 1804 3610 0 0 {name=l1977 lab=_0503_}
C {devices/lab_pin.sym} 1804 3650 0 0 {name=l1978 lab=_0504_}
C {devices/lab_pin.sym} 1804 3690 0 0 {name=l1979 lab=_0505_}
C {devices/lab_pin.sym} 1964 3610 0 1 {name=l1980 lab=_0506_}
C {devices/lab_pin.sym} 2344 3530 0 0 {name=l1981 lab=baud_div_6_}
C {devices/lab_pin.sym} 2344 3570 0 0 {name=l1982 lab=_0389_}
C {devices/lab_pin.sym} 2344 3610 0 0 {name=l1983 lab=_0390_}
C {devices/lab_pin.sym} 2344 3650 0 0 {name=l1984 lab=baud_div_5_}
C {devices/lab_pin.sym} 2344 3690 0 0 {name=l1985 lab=_0510_}
C {devices/lab_pin.sym} 2504 3610 0 1 {name=l1986 lab=_0511_}
C {devices/lab_pin.sym} 2884 3530 0 0 {name=l1987 lab=_0572_}
C {devices/lab_pin.sym} 2884 3570 0 0 {name=l1988 lab=_0573_}
C {devices/lab_pin.sym} 2884 3610 0 0 {name=l1989 lab=_0574_}
C {devices/lab_pin.sym} 2884 3650 0 0 {name=l1990 lab=net83}
C {devices/lab_pin.sym} 2884 3690 0 0 {name=l1991 lab=u_core_u_rxf_rptr_2_}
C {devices/lab_pin.sym} 3044 3610 0 1 {name=l1992 lab=_0575_}
C {devices/lab_pin.sym} 3424 3530 0 0 {name=l1993 lab=_0477_}
C {devices/lab_pin.sym} 3424 3570 0 0 {name=l1994 lab=_0576_}
C {devices/lab_pin.sym} 3424 3610 0 0 {name=l1995 lab=_0577_}
C {devices/lab_pin.sym} 3424 3650 0 0 {name=l1996 lab=tx_en}
C {devices/lab_pin.sym} 3424 3690 0 0 {name=l1997 lab=_0580_}
C {devices/lab_pin.sym} 3584 3610 0 1 {name=l1998 lab=net33}
C {devices/lab_pin.sym} 3964 3530 0 0 {name=l1999 lab=baud_div_2_}
C {devices/lab_pin.sym} 3964 3570 0 0 {name=l2000 lab=net71}
C {devices/lab_pin.sym} 3964 3610 0 0 {name=l2001 lab=net67}
C {devices/lab_pin.sym} 3964 3650 0 0 {name=l2002 lab=_0589_}
C {devices/lab_pin.sym} 3964 3690 0 0 {name=l2003 lab=_0590_}
C {devices/lab_pin.sym} 4124 3610 0 1 {name=l2004 lab=net41}
C {devices/lab_pin.sym} 4504 3530 0 0 {name=l2005 lab=baud_div_3_}
C {devices/lab_pin.sym} 4504 3570 0 0 {name=l2006 lab=net71}
C {devices/lab_pin.sym} 4504 3610 0 0 {name=l2007 lab=net67}
C {devices/lab_pin.sym} 4504 3650 0 0 {name=l2008 lab=_0595_}
C {devices/lab_pin.sym} 4504 3690 0 0 {name=l2009 lab=_0592_}
C {devices/lab_pin.sym} 4664 3610 0 1 {name=l2010 lab=net42}
C {devices/lab_pin.sym} 5044 3530 0 0 {name=l2011 lab=baud_div_4_}
C {devices/lab_pin.sym} 5044 3570 0 0 {name=l2012 lab=net71}
C {devices/lab_pin.sym} 5044 3610 0 0 {name=l2013 lab=net67}
C {devices/lab_pin.sym} 5044 3650 0 0 {name=l2014 lab=_0599_}
C {devices/lab_pin.sym} 5044 3690 0 0 {name=l2015 lab=_0596_}
C {devices/lab_pin.sym} 5204 3610 0 1 {name=l2016 lab=net43}
C {devices/lab_pin.sym} 5584 3530 0 0 {name=l2017 lab=overrun}
C {devices/lab_pin.sym} 5584 3570 0 0 {name=l2018 lab=_0534_}
C {devices/lab_pin.sym} 5584 3610 0 0 {name=l2019 lab=net71}
C {devices/lab_pin.sym} 5584 3650 0 0 {name=l2020 lab=baud_div_6_}
C {devices/lab_pin.sym} 5584 3690 0 0 {name=l2021 lab=_0607_}
C {devices/lab_pin.sym} 5744 3610 0 1 {name=l2022 lab=net45}
C {devices/lab_pin.sym} 6124 3530 0 0 {name=l2023 lab=u_core_tx_busy}
C {devices/lab_pin.sym} 6124 3570 0 0 {name=l2024 lab=u_core_tx_bits_0_}
C {devices/lab_pin.sym} 6124 3610 0 0 {name=l2025 lab=_0521_}
C {devices/lab_pin.sym} 6124 3650 0 0 {name=l2026 lab=net61}
C {devices/lab_pin.sym} 6124 3690 0 0 {name=l2027 lab=net52}
C {devices/lab_pin.sym} 6284 3610 0 1 {name=l2028 lab=_0281_}
C {devices/lab_pin.sym} 6664 3530 0 0 {name=l2029 lab=u_core_tx_busy}
C {devices/lab_pin.sym} 6664 3570 0 0 {name=l2030 lab=_0529_}
C {devices/lab_pin.sym} 6664 3610 0 0 {name=l2031 lab=net62}
C {devices/lab_pin.sym} 6664 3650 0 0 {name=l2032 lab=_0521_}
C {devices/lab_pin.sym} 6664 3690 0 0 {name=l2033 lab=net52}
C {devices/lab_pin.sym} 6824 3610 0 1 {name=l2034 lab=_0284_}
C {devices/lab_pin.sym} 7204 3530 0 0 {name=l2035 lab=_0453_}
C {devices/lab_pin.sym} 7204 3570 0 0 {name=l2036 lab=_0454_}
C {devices/lab_pin.sym} 7204 3610 0 0 {name=l2037 lab=_0640_}
C {devices/lab_pin.sym} 7204 3650 0 0 {name=l2038 lab=_0641_}
C {devices/lab_pin.sym} 7204 3690 0 0 {name=l2039 lab=_0386_}
C {devices/lab_pin.sym} 7364 3610 0 1 {name=l2040 lab=_0642_}
C {devices/lab_pin.sym} 7744 3530 0 0 {name=l2041 lab=_0435_}
C {devices/lab_pin.sym} 7744 3570 0 0 {name=l2042 lab=_0436_}
C {devices/lab_pin.sym} 7744 3610 0 0 {name=l2043 lab=_0437_}
C {devices/lab_pin.sym} 7744 3650 0 0 {name=l2044 lab=_0438_}
C {devices/lab_pin.sym} 7744 3690 0 0 {name=l2045 lab=_0439_}
C {devices/lab_pin.sym} 7904 3610 0 1 {name=l2046 lab=_0440_}
C {devices/lab_pin.sym} 8284 3530 0 0 {name=l2047 lab=baud_div_3_}
C {devices/lab_pin.sym} 8284 3570 0 0 {name=l2048 lab=_0392_}
C {devices/lab_pin.sym} 8284 3610 0 0 {name=l2049 lab=_0498_}
C {devices/lab_pin.sym} 8284 3650 0 0 {name=l2050 lab=_0499_}
C {devices/lab_pin.sym} 8284 3690 0 0 {name=l2051 lab=_0508_}
C {devices/lab_pin.sym} 8444 3610 0 1 {name=l2052 lab=_0512_}
C {devices/lab_pin.sym} 8824 3530 0 0 {name=l2053 lab=_0506_}
C {devices/lab_pin.sym} 8824 3570 0 0 {name=l2054 lab=_0507_}
C {devices/lab_pin.sym} 8824 3610 0 0 {name=l2055 lab=_0511_}
C {devices/lab_pin.sym} 8824 3650 0 0 {name=l2056 lab=_0512_}
C {devices/lab_pin.sym} 8824 3690 0 0 {name=l2057 lab=_0502_}
C {devices/lab_pin.sym} 8984 3610 0 1 {name=l2058 lab=_0513_}
C {devices/lab_pin.sym} 9364 3530 0 0 {name=l2059 lab=_0521_}
C {devices/lab_pin.sym} 9364 3570 0 0 {name=l2060 lab=_0531_}
C {devices/lab_pin.sym} 9364 3610 0 0 {name=l2061 lab=net52}
C {devices/lab_pin.sym} 9364 3650 0 0 {name=l2062 lab=_0529_}
C {devices/lab_pin.sym} 9364 3690 0 0 {name=l2063 lab=u_core_tx_bits_2_}
C {devices/lab_pin.sym} 9524 3610 0 1 {name=l2064 lab=_0282_}
C {devices/lab_pin.sym} 9904 3530 0 0 {name=l2065 lab=_0521_}
C {devices/lab_pin.sym} 9904 3570 0 0 {name=l2066 lab=_0531_}
C {devices/lab_pin.sym} 9904 3610 0 0 {name=l2067 lab=net52}
C {devices/lab_pin.sym} 9904 3650 0 0 {name=l2068 lab=u_core_tx_bits_2_}
C {devices/lab_pin.sym} 9904 3690 0 0 {name=l2069 lab=net76}
C {devices/lab_pin.sym} 10064 3610 0 1 {name=l2070 lab=_0283_}
C {devices/lab_pin.sym} 10444 3530 0 0 {name=l2071 lab=_0377_}
C {devices/lab_pin.sym} 10444 3570 0 0 {name=l2072 lab=baud_div_12_}
C {devices/lab_pin.sym} 10444 3610 0 0 {name=l2073 lab=_0419_}
C {devices/lab_pin.sym} 10444 3650 0 0 {name=l2074 lab=_0420_}
C {devices/lab_pin.sym} 10444 3690 0 0 {name=l2075 lab=_0421_}
C {devices/lab_pin.sym} 10604 3610 0 1 {name=l2076 lab=_0422_}
C {devices/lab_pin.sym} 10984 3530 0 0 {name=l2077 lab=_0401_}
C {devices/lab_pin.sym} 10984 3570 0 0 {name=l2078 lab=_0413_}
C {devices/lab_pin.sym} 11104 3550 0 1 {name=l2079 lab=_0414_}
C {devices/lab_pin.sym} 11524 3530 0 0 {name=l2080 lab=u_core_rstate_1_}
C {devices/lab_pin.sym} 11524 3570 0 0 {name=l2081 lab=net77}
C {devices/lab_pin.sym} 11644 3550 0 1 {name=l2082 lab=_0460_}
C {devices/lab_pin.sym} 12064 3530 0 0 {name=l2083 lab=_0385_}
C {devices/lab_pin.sym} 12064 3570 0 0 {name=l2084 lab=_0455_}
C {devices/lab_pin.sym} 12184 3550 0 1 {name=l2085 lab=_0463_}
C {devices/lab_pin.sym} 12604 3530 0 0 {name=l2086 lab=_0517_}
C {devices/lab_pin.sym} 12604 3570 0 0 {name=l2087 lab=_0519_}
C {devices/lab_pin.sym} 12724 3550 0 1 {name=l2088 lab=_0520_}
C {devices/lab_pin.sym} 13144 3530 0 0 {name=l2089 lab=u_core_tx_busy}
C {devices/lab_pin.sym} 13144 3570 0 0 {name=l2090 lab=_0526_}
C {devices/lab_pin.sym} 13264 3550 0 1 {name=l2091 lab=_0527_}
C {devices/lab_pin.sym} 13684 3530 0 0 {name=l2092 lab=u_core_rx_pcnt_12_}
C {devices/lab_pin.sym} 13684 3570 0 0 {name=l2093 lab=_0559_}
C {devices/lab_pin.sym} 13804 3550 0 1 {name=l2094 lab=_0561_}
C {devices/lab_pin.sym} 14224 3530 0 0 {name=l2095 lab=u_core_rx_pcnt_14_}
C {devices/lab_pin.sym} 14224 3570 0 0 {name=l2096 lab=_0563_}
C {devices/lab_pin.sym} 14344 3550 0 1 {name=l2097 lab=_0565_}
C {devices/lab_pin.sym} 14764 3530 0 0 {name=l2098 lab=net67}
C {devices/lab_pin.sym} 14764 3570 0 0 {name=l2099 lab=_0606_}
C {devices/lab_pin.sym} 14884 3550 0 1 {name=l2100 lab=_0607_}
C {devices/lab_pin.sym} 15304 3530 0 0 {name=l2101 lab=baud_div_8_}
C {devices/lab_pin.sym} 15304 3570 0 0 {name=l2102 lab=net71}
C {devices/lab_pin.sym} 15424 3550 0 1 {name=l2103 lab=net47}
C {devices/lab_pin.sym} 15844 3530 0 0 {name=l2104 lab=baud_div_9_}
C {devices/lab_pin.sym} 15844 3570 0 0 {name=l2105 lab=net72}
C {devices/lab_pin.sym} 15964 3550 0 1 {name=l2106 lab=net48}
C {devices/lab_pin.sym} 16384 3530 0 0 {name=l2107 lab=baud_div_10_}
C {devices/lab_pin.sym} 16384 3570 0 0 {name=l2108 lab=net72}
C {devices/lab_pin.sym} 16504 3550 0 1 {name=l2109 lab=net34}
C {devices/lab_pin.sym} 16924 3530 0 0 {name=l2110 lab=baud_div_11_}
C {devices/lab_pin.sym} 16924 3570 0 0 {name=l2111 lab=net72}
C {devices/lab_pin.sym} 17044 3550 0 1 {name=l2112 lab=net35}
C {devices/lab_pin.sym} 17464 3530 0 0 {name=l2113 lab=baud_div_12_}
C {devices/lab_pin.sym} 17464 3570 0 0 {name=l2114 lab=net72}
C {devices/lab_pin.sym} 17584 3550 0 1 {name=l2115 lab=net36}
C {devices/lab_pin.sym} 18004 3530 0 0 {name=l2116 lab=baud_div_13_}
C {devices/lab_pin.sym} 18004 3570 0 0 {name=l2117 lab=net72}
C {devices/lab_pin.sym} 18124 3550 0 1 {name=l2118 lab=net37}
C {devices/lab_pin.sym} 18544 3530 0 0 {name=l2119 lab=baud_div_14_}
C {devices/lab_pin.sym} 18544 3570 0 0 {name=l2120 lab=net72}
C {devices/lab_pin.sym} 18664 3550 0 1 {name=l2121 lab=net38}
C {devices/lab_pin.sym} 184 3830 0 0 {name=l2122 lab=baud_div_15_}
C {devices/lab_pin.sym} 184 3870 0 0 {name=l2123 lab=net72}
C {devices/lab_pin.sym} 304 3850 0 1 {name=l2124 lab=net39}
C {devices/lab_pin.sym} 724 3830 0 0 {name=l2125 lab=u_core_u_rxf_wptr_0_}
C {devices/lab_pin.sym} 724 3870 0 0 {name=l2126 lab=_0611_}
C {devices/lab_pin.sym} 844 3850 0 1 {name=l2127 lab=_0616_}
C {devices/lab_pin.sym} 1264 3830 0 0 {name=l2128 lab=u_core_u_txf_wptr_0_}
C {devices/lab_pin.sym} 1264 3870 0 0 {name=l2129 lab=_0625_}
C {devices/lab_pin.sym} 1384 3850 0 1 {name=l2130 lab=_0630_}
C {devices/lab_pin.sym} 1804 3830 0 0 {name=l2131 lab=_0391_}
C {devices/lab_pin.sym} 1804 3870 0 0 {name=l2132 lab=_0248_}
C {devices/lab_pin.sym} 1924 3850 0 1 {name=l2133 lab=_0250_}
C {devices/lab_pin.sym} 2344 3830 0 0 {name=l2134 lab=net54}
C {devices/lab_pin.sym} 2344 3870 0 0 {name=l2135 lab=_0262_}
C {devices/lab_pin.sym} 2464 3850 0 1 {name=l2136 lab=_0172_}
C {devices/lab_pin.sym} 2884 3830 0 0 {name=l2137 lab=_0273_}
C {devices/lab_pin.sym} 2884 3870 0 0 {name=l2138 lab=_0274_}
C {devices/lab_pin.sym} 3004 3850 0 1 {name=l2139 lab=_0177_}
C {devices/lab_pin.sym} 3424 3830 0 0 {name=l2140 lab=_0287_}
C {devices/lab_pin.sym} 3424 3870 0 0 {name=l2141 lab=_0288_}
C {devices/lab_pin.sym} 3544 3850 0 1 {name=l2142 lab=_0289_}
C {devices/lab_pin.sym} 3964 3830 0 0 {name=l2143 lab=_0623_}
C {devices/lab_pin.sym} 3964 3870 0 0 {name=l2144 lab=_0300_}
C {devices/lab_pin.sym} 4084 3850 0 1 {name=l2145 lab=_0193_}
C {devices/lab_pin.sym} 4504 3830 0 0 {name=l2146 lab=net85}
C {devices/lab_pin.sym} 4504 3870 0 0 {name=l2147 lab=net65}
C {devices/lab_pin.sym} 4624 3850 0 1 {name=l2148 lab=_0302_}
C {devices/lab_pin.sym} 5044 3830 0 0 {name=l2149 lab=_0637_}
C {devices/lab_pin.sym} 5044 3870 0 0 {name=l2150 lab=_0316_}
C {devices/lab_pin.sym} 5164 3850 0 1 {name=l2151 lab=_0203_}
C {devices/lab_pin.sym} 5584 3830 0 0 {name=l2152 lab=baud_div_15_}
C {devices/lab_pin.sym} 5584 3870 0 0 {name=l2153 lab=u_core_rx_pcnt_15_}
C {devices/lab_pin.sym} 5704 3850 0 1 {name=l2154 lab=_0415_}
C {devices/lab_pin.sym} 6124 3830 0 0 {name=l2155 lab=baud_div_14_}
C {devices/lab_pin.sym} 6124 3870 0 0 {name=l2156 lab=u_core_rx_pcnt_14_}
C {devices/lab_pin.sym} 6244 3850 0 1 {name=l2157 lab=_0416_}
C {devices/lab_pin.sym} 6664 3830 0 0 {name=l2158 lab=u_core_rx_pcnt_14_}
C {devices/lab_pin.sym} 6664 3870 0 0 {name=l2159 lab=baud_div_14_}
C {devices/lab_pin.sym} 6784 3850 0 1 {name=l2160 lab=_0417_}
C {devices/lab_pin.sym} 7204 3830 0 0 {name=l2161 lab=u_core_rx_pcnt_0_}
C {devices/lab_pin.sym} 7204 3870 0 0 {name=l2162 lab=baud_div_0_}
C {devices/lab_pin.sym} 7324 3850 0 1 {name=l2163 lab=_0436_}
C {devices/lab_pin.sym} 7744 3830 0 0 {name=l2164 lab=u_core_rx_pcnt_3_}
C {devices/lab_pin.sym} 7744 3870 0 0 {name=l2165 lab=baud_div_3_}
C {devices/lab_pin.sym} 7864 3850 0 1 {name=l2166 lab=_0438_}
C {devices/lab_pin.sym} 8284 3830 0 0 {name=l2167 lab=u_core_rx_pcnt_1_}
C {devices/lab_pin.sym} 8284 3870 0 0 {name=l2168 lab=baud_div_1_}
C {devices/lab_pin.sym} 8404 3850 0 1 {name=l2169 lab=_0439_}
C {devices/lab_pin.sym} 8824 3830 0 0 {name=l2170 lab=_0414_}
C {devices/lab_pin.sym} 8824 3870 0 0 {name=l2171 lab=_0462_}
C {devices/lab_pin.sym} 8944 3850 0 1 {name=l2172 lab=_0023_}
C {devices/lab_pin.sym} 9364 3830 0 0 {name=l2173 lab=baud_div_11_}
C {devices/lab_pin.sym} 9364 3870 0 0 {name=l2174 lab=u_core_tx_pcnt_11_}
C {devices/lab_pin.sym} 9484 3850 0 1 {name=l2175 lab=_0489_}
C {devices/lab_pin.sym} 9904 3830 0 0 {name=l2176 lab=u_core_tx_pcnt_11_}
C {devices/lab_pin.sym} 9904 3870 0 0 {name=l2177 lab=baud_div_11_}
C {devices/lab_pin.sym} 10024 3850 0 1 {name=l2178 lab=_0490_}
C {devices/lab_pin.sym} 10444 3830 0 0 {name=l2179 lab=baud_div_6_}
C {devices/lab_pin.sym} 10444 3870 0 0 {name=l2180 lab=u_core_tx_pcnt_6_}
C {devices/lab_pin.sym} 10564 3850 0 1 {name=l2181 lab=_0498_}
C {devices/lab_pin.sym} 10984 3830 0 0 {name=l2182 lab=baud_div_7_}
C {devices/lab_pin.sym} 10984 3870 0 0 {name=l2183 lab=u_core_tx_pcnt_7_}
C {devices/lab_pin.sym} 11104 3850 0 1 {name=l2184 lab=_0499_}
C {devices/lab_pin.sym} 11524 3830 0 0 {name=l2185 lab=u_core_tx_pcnt_0_}
C {devices/lab_pin.sym} 11524 3870 0 0 {name=l2186 lab=baud_div_0_}
C {devices/lab_pin.sym} 11644 3850 0 1 {name=l2187 lab=_0504_}
C {devices/lab_pin.sym} 12064 3830 0 0 {name=l2188 lab=u_core_tx_pcnt_1_}
C {devices/lab_pin.sym} 12064 3870 0 0 {name=l2189 lab=baud_div_1_}
C {devices/lab_pin.sym} 12184 3850 0 1 {name=l2190 lab=_0505_}
C {devices/lab_pin.sym} 12604 3830 0 0 {name=l2191 lab=u_core_tx_pcnt_4_}
C {devices/lab_pin.sym} 12604 3870 0 0 {name=l2192 lab=baud_div_4_}
C {devices/lab_pin.sym} 12724 3850 0 1 {name=l2193 lab=_0508_}
C {devices/lab_pin.sym} 13144 3830 0 0 {name=l2194 lab=u_core_tx_pcnt_7_}
C {devices/lab_pin.sym} 13144 3870 0 0 {name=l2195 lab=baud_div_7_}
C {devices/lab_pin.sym} 13264 3850 0 1 {name=l2196 lab=_0510_}
C {devices/lab_pin.sym} 13684 3830 0 0 {name=l2197 lab=u_core_rx_pcnt_0_}
C {devices/lab_pin.sym} 13684 3870 0 0 {name=l2198 lab=net50}
C {devices/lab_pin.sym} 13804 3850 0 1 {name=l2199 lab=_0007_}
C {devices/lab_pin.sym} 14224 3830 0 0 {name=l2200 lab=_0414_}
C {devices/lab_pin.sym} 14224 3870 0 0 {name=l2201 lab=u_core_rx_push}
C {devices/lab_pin.sym} 14344 3850 0 1 {name=l2202 lab=_0611_}
C {devices/lab_pin.sym} 14764 3830 0 0 {name=l2203 lab=_0317_}
C {devices/lab_pin.sym} 14764 3870 0 0 {name=l2204 lab=_0318_}
C {devices/lab_pin.sym} 14884 3850 0 1 {name=l2205 lab=_0205_}
C {devices/lab_pin.sym} 15304 3830 0 0 {name=l2206 lab=u_core_rx_scnt_1_}
C {devices/lab_pin.sym} 15304 3870 0 0 {name=l2207 lab=u_core_rx_scnt_0_}
C {devices/lab_pin.sym} 15304 3910 0 0 {name=l2208 lab=u_core_rx_scnt_2_}
C {devices/lab_pin.sym} 15424 3870 0 1 {name=l2209 lab=_0457_}
C {devices/lab_pin.sym} 15844 3830 0 0 {name=l2210 lab=u_core_rx_scnt_3_}
C {devices/lab_pin.sym} 15844 3870 0 0 {name=l2211 lab=_0457_}
C {devices/lab_pin.sym} 15844 3910 0 0 {name=l2212 lab=_0460_}
C {devices/lab_pin.sym} 15964 3870 0 1 {name=l2213 lab=_0461_}
C {devices/lab_pin.sym} 16384 3830 0 0 {name=l2214 lab=u_core_rxd_q_1_}
C {devices/lab_pin.sym} 16384 3870 0 0 {name=l2215 lab=_0455_}
C {devices/lab_pin.sym} 16384 3910 0 0 {name=l2216 lab=_0461_}
C {devices/lab_pin.sym} 16504 3870 0 1 {name=l2217 lab=_0462_}
C {devices/lab_pin.sym} 16924 3830 0 0 {name=l2218 lab=u_core_rx_bitn_2_}
C {devices/lab_pin.sym} 16924 3870 0 0 {name=l2219 lab=u_core_rx_bitn_0_}
C {devices/lab_pin.sym} 16924 3910 0 0 {name=l2220 lab=u_core_rx_bitn_1_}
C {devices/lab_pin.sym} 17044 3870 0 1 {name=l2221 lab=_0467_}
C {devices/lab_pin.sym} 17464 3830 0 0 {name=l2222 lab=_0385_}
C {devices/lab_pin.sym} 17464 3870 0 0 {name=l2223 lab=net77}
C {devices/lab_pin.sym} 17464 3910 0 0 {name=l2224 lab=u_core_rstate_3_}
C {devices/lab_pin.sym} 17584 3870 0 1 {name=l2225 lab=_0474_}
C {devices/lab_pin.sym} 18004 3830 0 0 {name=l2226 lab=tx_en}
C {devices/lab_pin.sym} 18004 3870 0 0 {name=l2227 lab=net76}
C {devices/lab_pin.sym} 18004 3910 0 0 {name=l2228 lab=_0480_}
C {devices/lab_pin.sym} 18124 3870 0 1 {name=l2229 lab=_0522_}
C {devices/lab_pin.sym} 18544 3830 0 0 {name=l2230 lab=net11}
C {devices/lab_pin.sym} 18544 3870 0 0 {name=l2231 lab=net12}
C {devices/lab_pin.sym} 18544 3910 0 0 {name=l2232 lab=net29}
C {devices/lab_pin.sym} 18664 3870 0 1 {name=l2233 lab=_0532_}
C {devices/lab_pin.sym} 184 4130 0 0 {name=l2234 lab=net50}
C {devices/lab_pin.sym} 184 4170 0 0 {name=l2235 lab=_0539_}
C {devices/lab_pin.sym} 184 4210 0 0 {name=l2236 lab=_0540_}
C {devices/lab_pin.sym} 304 4170 0 1 {name=l2237 lab=_0014_}
C {devices/lab_pin.sym} 724 4130 0 0 {name=l2238 lab=u_core_rx_pcnt_2_}
C {devices/lab_pin.sym} 724 4170 0 0 {name=l2239 lab=u_core_rx_pcnt_1_}
C {devices/lab_pin.sym} 724 4210 0 0 {name=l2240 lab=u_core_rx_pcnt_0_}
C {devices/lab_pin.sym} 844 4170 0 1 {name=l2241 lab=_0542_}
C {devices/lab_pin.sym} 1264 4130 0 0 {name=l2242 lab=net50}
C {devices/lab_pin.sym} 1264 4170 0 0 {name=l2243 lab=_0545_}
C {devices/lab_pin.sym} 1264 4210 0 0 {name=l2244 lab=_0546_}
C {devices/lab_pin.sym} 1384 4170 0 1 {name=l2245 lab=_0017_}
C {devices/lab_pin.sym} 1804 4130 0 0 {name=l2246 lab=net50}
C {devices/lab_pin.sym} 1804 4170 0 0 {name=l2247 lab=_0551_}
C {devices/lab_pin.sym} 1804 4210 0 0 {name=l2248 lab=_0552_}
C {devices/lab_pin.sym} 1924 4170 0 1 {name=l2249 lab=_0020_}
C {devices/lab_pin.sym} 2344 4130 0 0 {name=l2250 lab=net51}
C {devices/lab_pin.sym} 2344 4170 0 0 {name=l2251 lab=_0557_}
C {devices/lab_pin.sym} 2344 4210 0 0 {name=l2252 lab=_0558_}
C {devices/lab_pin.sym} 2464 4170 0 1 {name=l2253 lab=_0008_}
C {devices/lab_pin.sym} 2884 4130 0 0 {name=l2254 lab=u_core_rx_pcnt_11_}
C {devices/lab_pin.sym} 2884 4170 0 0 {name=l2255 lab=u_core_rx_pcnt_10_}
C {devices/lab_pin.sym} 2884 4210 0 0 {name=l2256 lab=_0555_}
C {devices/lab_pin.sym} 3004 4170 0 1 {name=l2257 lab=_0559_}
C {devices/lab_pin.sym} 3424 4130 0 0 {name=l2258 lab=u_core_rx_pcnt_13_}
C {devices/lab_pin.sym} 3424 4170 0 0 {name=l2259 lab=u_core_rx_pcnt_12_}
C {devices/lab_pin.sym} 3424 4210 0 0 {name=l2260 lab=_0559_}
C {devices/lab_pin.sym} 3544 4170 0 1 {name=l2261 lab=_0563_}
C {devices/lab_pin.sym} 3964 4130 0 0 {name=l2262 lab=net76}
C {devices/lab_pin.sym} 3964 4170 0 0 {name=l2263 lab=net75}
C {devices/lab_pin.sym} 3964 4210 0 0 {name=l2264 lab=_0534_}
C {devices/lab_pin.sym} 4084 4170 0 1 {name=l2265 lab=_0596_}
C {devices/lab_pin.sym} 4504 4130 0 0 {name=l2266 lab=u_core_tx_pcnt_2_}
C {devices/lab_pin.sym} 4504 4170 0 0 {name=l2267 lab=u_core_tx_pcnt_1_}
C {devices/lab_pin.sym} 4504 4210 0 0 {name=l2268 lab=u_core_tx_pcnt_0_}
C {devices/lab_pin.sym} 4624 4170 0 1 {name=l2269 lab=_0245_}
C {devices/lab_pin.sym} 5044 4130 0 0 {name=l2270 lab=u_core_tx_pcnt_5_}
C {devices/lab_pin.sym} 5044 4170 0 0 {name=l2271 lab=_0242_}
C {devices/lab_pin.sym} 5044 4210 0 0 {name=l2272 lab=_0251_}
C {devices/lab_pin.sym} 5164 4170 0 1 {name=l2273 lab=_0254_}
C {devices/lab_pin.sym} 5584 4130 0 0 {name=l2274 lab=net54}
C {devices/lab_pin.sym} 5584 4170 0 0 {name=l2275 lab=_0253_}
C {devices/lab_pin.sym} 5584 4210 0 0 {name=l2276 lab=_0255_}
C {devices/lab_pin.sym} 5704 4170 0 1 {name=l2277 lab=_0168_}
C {devices/lab_pin.sym} 6124 4130 0 0 {name=l2278 lab=u_core_tx_pcnt_7_}
C {devices/lab_pin.sym} 6124 4170 0 0 {name=l2279 lab=u_core_tx_pcnt_6_}
C {devices/lab_pin.sym} 6124 4210 0 0 {name=l2280 lab=_0254_}
C {devices/lab_pin.sym} 6244 4170 0 1 {name=l2281 lab=_0258_}
C {devices/lab_pin.sym} 6664 4130 0 0 {name=l2282 lab=net54}
C {devices/lab_pin.sym} 6664 4170 0 0 {name=l2283 lab=_0260_}
C {devices/lab_pin.sym} 6664 4210 0 0 {name=l2284 lab=_0261_}
C {devices/lab_pin.sym} 6784 4170 0 1 {name=l2285 lab=_0171_}
C {devices/lab_pin.sym} 7204 4130 0 0 {name=l2286 lab=_0252_}
C {devices/lab_pin.sym} 7204 4170 0 0 {name=l2287 lab=_0265_}
C {devices/lab_pin.sym} 7204 4210 0 0 {name=l2288 lab=_0266_}
C {devices/lab_pin.sym} 7324 4170 0 1 {name=l2289 lab=_0173_}
C {devices/lab_pin.sym} 7744 4130 0 0 {name=l2290 lab=u_core_tx_pcnt_12_}
C {devices/lab_pin.sym} 7744 4170 0 0 {name=l2291 lab=u_core_tx_pcnt_11_}
C {devices/lab_pin.sym} 7744 4210 0 0 {name=l2292 lab=_0264_}
C {devices/lab_pin.sym} 7864 4170 0 1 {name=l2293 lab=_0268_}
C {devices/lab_pin.sym} 8284 4130 0 0 {name=l2294 lab=_0252_}
C {devices/lab_pin.sym} 8284 4170 0 0 {name=l2295 lab=_0269_}
C {devices/lab_pin.sym} 8284 4210 0 0 {name=l2296 lab=_0270_}
C {devices/lab_pin.sym} 8404 4170 0 1 {name=l2297 lab=_0175_}
C {devices/lab_pin.sym} 8824 4130 0 0 {name=l2298 lab=_0388_}
C {devices/lab_pin.sym} 8824 4170 0 0 {name=l2299 lab=_0520_}
C {devices/lab_pin.sym} 8824 4210 0 0 {name=l2300 lab=_0268_}
C {devices/lab_pin.sym} 8944 4170 0 1 {name=l2301 lab=_0271_}
C {devices/lab_pin.sym} 9364 4130 0 0 {name=l2302 lab=net81}
C {devices/lab_pin.sym} 9364 4170 0 0 {name=l2303 lab=net78}
C {devices/lab_pin.sym} 9364 4210 0 0 {name=l2304 lab=_0522_}
C {devices/lab_pin.sym} 9484 4170 0 1 {name=l2305 lab=_0317_}
C {devices/lab_pin.sym} 9904 4130 0 0 {name=l2306 lab=net4}
C {devices/lab_pin.sym} 9904 4170 0 0 {name=l2307 lab=_0402_}
C {devices/lab_pin.sym} 9904 4210 0 0 {name=l2308 lab=_0408_}
C {devices/lab_pin.sym} 10024 4170 0 1 {name=l2309 lab=_0319_}
C {devices/lab_pin.sym} 10444 4130 0 0 {name=l2310 lab=_0430_}
C {devices/lab_pin.sym} 10444 4170 0 0 {name=l2311 lab=_0428_}
C {devices/lab_pin.sym} 10444 4210 0 0 {name=l2312 lab=_0429_}
C {devices/lab_pin.sym} 10564 4170 0 1 {name=l2313 lab=_0431_}
C {devices/lab_pin.sym} 10984 4130 0 0 {name=l2314 lab=_0492_}
C {devices/lab_pin.sym} 10984 4170 0 0 {name=l2315 lab=_0493_}
C {devices/lab_pin.sym} 10984 4210 0 0 {name=l2316 lab=_0494_}
C {devices/lab_pin.sym} 11104 4170 0 1 {name=l2317 lab=_0495_}
C {devices/lab_pin.sym} 11524 4130 0 0 {name=l2318 lab=_0542_}
C {devices/lab_pin.sym} 11524 4170 0 0 {name=l2319 lab=net50}
C {devices/lab_pin.sym} 11524 4210 0 0 {name=l2320 lab=_0541_}
C {devices/lab_pin.sym} 11644 4170 0 1 {name=l2321 lab=_0015_}
C {devices/lab_pin.sym} 12064 4130 0 0 {name=l2322 lab=_0543_}
C {devices/lab_pin.sym} 12064 4170 0 0 {name=l2323 lab=_0544_}
C {devices/lab_pin.sym} 12064 4210 0 0 {name=l2324 lab=net50}
C {devices/lab_pin.sym} 12184 4170 0 1 {name=l2325 lab=_0016_}
C {devices/lab_pin.sym} 12604 4130 0 0 {name=l2326 lab=_0547_}
C {devices/lab_pin.sym} 12604 4170 0 0 {name=l2327 lab=_0548_}
C {devices/lab_pin.sym} 12604 4210 0 0 {name=l2328 lab=net50}
C {devices/lab_pin.sym} 12724 4170 0 1 {name=l2329 lab=_0018_}
C {devices/lab_pin.sym} 13144 4130 0 0 {name=l2330 lab=_0549_}
C {devices/lab_pin.sym} 13144 4170 0 0 {name=l2331 lab=_0550_}
C {devices/lab_pin.sym} 13144 4210 0 0 {name=l2332 lab=net50}
C {devices/lab_pin.sym} 13264 4170 0 1 {name=l2333 lab=_0019_}
C {devices/lab_pin.sym} 13684 4130 0 0 {name=l2334 lab=_0553_}
C {devices/lab_pin.sym} 13684 4170 0 0 {name=l2335 lab=_0554_}
C {devices/lab_pin.sym} 13684 4210 0 0 {name=l2336 lab=net50}
C {devices/lab_pin.sym} 13804 4170 0 1 {name=l2337 lab=_0021_}
C {devices/lab_pin.sym} 14224 4130 0 0 {name=l2338 lab=_0555_}
C {devices/lab_pin.sym} 14224 4170 0 0 {name=l2339 lab=_0556_}
C {devices/lab_pin.sym} 14224 4210 0 0 {name=l2340 lab=net50}
C {devices/lab_pin.sym} 14344 4170 0 1 {name=l2341 lab=_0022_}
C {devices/lab_pin.sym} 14764 4130 0 0 {name=l2342 lab=_0559_}
C {devices/lab_pin.sym} 14764 4170 0 0 {name=l2343 lab=_0560_}
C {devices/lab_pin.sym} 14764 4210 0 0 {name=l2344 lab=net51}
C {devices/lab_pin.sym} 14884 4170 0 1 {name=l2345 lab=_0009_}
C {devices/lab_pin.sym} 15304 4130 0 0 {name=l2346 lab=_0561_}
C {devices/lab_pin.sym} 15304 4170 0 0 {name=l2347 lab=_0562_}
C {devices/lab_pin.sym} 15304 4210 0 0 {name=l2348 lab=net51}
C {devices/lab_pin.sym} 15424 4170 0 1 {name=l2349 lab=_0010_}
C {devices/lab_pin.sym} 15844 4130 0 0 {name=l2350 lab=_0563_}
C {devices/lab_pin.sym} 15844 4170 0 0 {name=l2351 lab=_0564_}
C {devices/lab_pin.sym} 15844 4210 0 0 {name=l2352 lab=net51}
C {devices/lab_pin.sym} 15964 4170 0 1 {name=l2353 lab=_0011_}
C {devices/lab_pin.sym} 16384 4130 0 0 {name=l2354 lab=u_core_u_rxf_wptr_2_}
C {devices/lab_pin.sym} 16384 4170 0 0 {name=l2355 lab=u_core_u_rxf_wptr_1_}
C {devices/lab_pin.sym} 16384 4210 0 0 {name=l2356 lab=_0613_}
C {devices/lab_pin.sym} 16504 4170 0 1 {name=l2357 lab=_0618_}
C {devices/lab_pin.sym} 16924 4130 0 0 {name=l2358 lab=u_core_u_rxf_wptr_2_}
C {devices/lab_pin.sym} 16924 4170 0 0 {name=l2359 lab=u_core_u_rxf_wptr_1_}
C {devices/lab_pin.sym} 16924 4210 0 0 {name=l2360 lab=_0616_}
C {devices/lab_pin.sym} 17044 4170 0 1 {name=l2361 lab=_0619_}
C {devices/lab_pin.sym} 17464 4130 0 0 {name=l2362 lab=u_core_u_rxf_wptr_1_}
C {devices/lab_pin.sym} 17464 4170 0 0 {name=l2363 lab=_0616_}
C {devices/lab_pin.sym} 17464 4210 0 0 {name=l2364 lab=u_core_u_rxf_wptr_2_}
C {devices/lab_pin.sym} 17584 4170 0 1 {name=l2365 lab=_0621_}
C {devices/lab_pin.sym} 18004 4130 0 0 {name=l2366 lab=u_core_u_txf_wptr_2_}
C {devices/lab_pin.sym} 18004 4170 0 0 {name=l2367 lab=u_core_u_txf_wptr_1_}
C {devices/lab_pin.sym} 18004 4210 0 0 {name=l2368 lab=_0627_}
C {devices/lab_pin.sym} 18124 4170 0 1 {name=l2369 lab=_0632_}
C {devices/lab_pin.sym} 18544 4130 0 0 {name=l2370 lab=u_core_u_txf_wptr_2_}
C {devices/lab_pin.sym} 18544 4170 0 0 {name=l2371 lab=u_core_u_txf_wptr_1_}
C {devices/lab_pin.sym} 18544 4210 0 0 {name=l2372 lab=_0630_}
C {devices/lab_pin.sym} 18664 4170 0 1 {name=l2373 lab=_0633_}
C {devices/lab_pin.sym} 184 4430 0 0 {name=l2374 lab=u_core_u_txf_wptr_1_}
C {devices/lab_pin.sym} 184 4470 0 0 {name=l2375 lab=_0630_}
C {devices/lab_pin.sym} 184 4510 0 0 {name=l2376 lab=u_core_u_txf_wptr_2_}
C {devices/lab_pin.sym} 304 4470 0 1 {name=l2377 lab=_0635_}
C {devices/lab_pin.sym} 724 4430 0 0 {name=l2378 lab=u_core_tx_pcnt_11_}
C {devices/lab_pin.sym} 724 4470 0 0 {name=l2379 lab=_0520_}
C {devices/lab_pin.sym} 724 4510 0 0 {name=l2380 lab=_0264_}
C {devices/lab_pin.sym} 844 4470 0 1 {name=l2381 lab=_0267_}
C {devices/lab_pin.sym} 1264 4430 0 0 {name=l2382 lab=_0424_}
C {devices/lab_pin.sym} 1264 4470 0 0 {name=l2383 lab=_0425_}
C {devices/lab_pin.sym} 1264 4510 0 0 {name=l2384 lab=_0426_}
C {devices/lab_pin.sym} 1264 4550 0 0 {name=l2385 lab=_0427_}
C {devices/lab_pin.sym} 1384 4490 0 1 {name=l2386 lab=_0428_}
C {devices/lab_pin.sym} 1804 4430 0 0 {name=l2387 lab=u_core_rx_pcnt_3_}
C {devices/lab_pin.sym} 1804 4470 0 0 {name=l2388 lab=u_core_rx_pcnt_2_}
C {devices/lab_pin.sym} 1804 4510 0 0 {name=l2389 lab=u_core_rx_pcnt_1_}
C {devices/lab_pin.sym} 1804 4550 0 0 {name=l2390 lab=u_core_rx_pcnt_0_}
C {devices/lab_pin.sym} 1924 4490 0 1 {name=l2391 lab=_0543_}
C {devices/lab_pin.sym} 2344 4430 0 0 {name=l2392 lab=u_core_rx_pcnt_6_}
C {devices/lab_pin.sym} 2344 4470 0 0 {name=l2393 lab=u_core_rx_pcnt_5_}
C {devices/lab_pin.sym} 2344 4510 0 0 {name=l2394 lab=u_core_rx_pcnt_4_}
C {devices/lab_pin.sym} 2344 4550 0 0 {name=l2395 lab=_0543_}
C {devices/lab_pin.sym} 2464 4490 0 1 {name=l2396 lab=_0549_}
C {devices/lab_pin.sym} 2884 4430 0 0 {name=l2397 lab=u_core_rx_pcnt_9_}
C {devices/lab_pin.sym} 2884 4470 0 0 {name=l2398 lab=u_core_rx_pcnt_8_}
C {devices/lab_pin.sym} 2884 4510 0 0 {name=l2399 lab=u_core_rx_pcnt_7_}
C {devices/lab_pin.sym} 2884 4550 0 0 {name=l2400 lab=_0549_}
C {devices/lab_pin.sym} 3004 4490 0 1 {name=l2401 lab=_0555_}
C {devices/lab_pin.sym} 3424 4430 0 0 {name=l2402 lab=net3}
C {devices/lab_pin.sym} 3424 4470 0 0 {name=l2403 lab=net4}
C {devices/lab_pin.sym} 3424 4510 0 0 {name=l2404 lab=_0402_}
C {devices/lab_pin.sym} 3424 4550 0 0 {name=l2405 lab=_0408_}
C {devices/lab_pin.sym} 3544 4490 0 1 {name=l2406 lab=_0579_}
C {devices/lab_pin.sym} 3964 4430 0 0 {name=l2407 lab=u_core_tx_pcnt_8_}
C {devices/lab_pin.sym} 3964 4470 0 0 {name=l2408 lab=u_core_tx_pcnt_7_}
C {devices/lab_pin.sym} 3964 4510 0 0 {name=l2409 lab=u_core_tx_pcnt_6_}
C {devices/lab_pin.sym} 3964 4550 0 0 {name=l2410 lab=u_core_tx_pcnt_5_}
C {devices/lab_pin.sym} 4084 4490 0 1 {name=l2411 lab=_0263_}
C {devices/lab_pin.sym} 4504 4430 0 0 {name=l2412 lab=u_core_tx_pcnt_10_}
C {devices/lab_pin.sym} 4504 4470 0 0 {name=l2413 lab=u_core_tx_pcnt_9_}
C {devices/lab_pin.sym} 4504 4510 0 0 {name=l2414 lab=_0251_}
C {devices/lab_pin.sym} 4504 4550 0 0 {name=l2415 lab=_0263_}
C {devices/lab_pin.sym} 4624 4490 0 1 {name=l2416 lab=_0264_}
C {devices/lab_pin.sym} 5044 4430 0 0 {name=l2417 lab=net4}
C {devices/lab_pin.sym} 5044 4470 0 0 {name=l2418 lab=_0402_}
C {devices/lab_pin.sym} 5044 4510 0 0 {name=l2419 lab=_0408_}
C {devices/lab_pin.sym} 5044 4550 0 0 {name=l2420 lab=net3}
C {devices/lab_pin.sym} 5164 4490 0 1 {name=l2421 lab=_0534_}
C {devices/lab_pin.sym} 5584 4430 0 0 {name=l2422 lab=net3}
C {devices/lab_pin.sym} 5584 4470 0 0 {name=l2423 lab=net4}
C {devices/lab_pin.sym} 5584 4510 0 0 {name=l2424 lab=_0402_}
C {devices/lab_pin.sym} 5584 4550 0 0 {name=l2425 lab=_0408_}
C {devices/lab_pin.sym} 5704 4490 0 1 {name=l2426 lab=_0577_}
C {devices/lab_pin.sym} 6124 4430 0 0 {name=l2427 lab=u_core_u_rxf_wptr_2_}
C {devices/lab_pin.sym} 6124 4470 0 0 {name=l2428 lab=u_core_u_rxf_wptr_1_}
C {devices/lab_pin.sym} 6124 4510 0 0 {name=l2429 lab=_0611_}
C {devices/lab_pin.sym} 6124 4550 0 0 {name=l2430 lab=u_core_u_rxf_wptr_0_}
C {devices/lab_pin.sym} 6244 4490 0 1 {name=l2431 lab=_0617_}
C {devices/lab_pin.sym} 6664 4430 0 0 {name=l2432 lab=u_core_u_txf_wptr_2_}
C {devices/lab_pin.sym} 6664 4470 0 0 {name=l2433 lab=u_core_u_txf_wptr_1_}
C {devices/lab_pin.sym} 6664 4510 0 0 {name=l2434 lab=_0625_}
C {devices/lab_pin.sym} 6664 4550 0 0 {name=l2435 lab=u_core_u_txf_wptr_0_}
C {devices/lab_pin.sym} 6784 4490 0 1 {name=l2436 lab=_0631_}
C {devices/lab_pin.sym} 7204 4440 0 0 {name=l2437 lab=net5}
C {devices/lab_pin.sym} 7284 4440 0 1 {name=l2438 lab=_0370_}
C {devices/lab_pin.sym} 7744 4440 0 0 {name=l2439 lab=u_core_u_txf_count_0_}
C {devices/lab_pin.sym} 7824 4440 0 1 {name=l2440 lab=_0371_}
C {devices/lab_pin.sym} 8284 4440 0 0 {name=l2441 lab=u_core_tx_busy}
C {devices/lab_pin.sym} 8364 4440 0 1 {name=l2442 lab=_0372_}
C {devices/lab_pin.sym} 8824 4440 0 0 {name=l2443 lab=u_core_u_rxf_count_3_}
C {devices/lab_pin.sym} 8904 4440 0 1 {name=l2444 lab=_0373_}
C {devices/lab_pin.sym} 9364 4440 0 0 {name=l2445 lab=baud_div_15_}
C {devices/lab_pin.sym} 9444 4440 0 1 {name=l2446 lab=_0374_}
C {devices/lab_pin.sym} 9904 4440 0 0 {name=l2447 lab=baud_div_14_}
C {devices/lab_pin.sym} 9984 4440 0 1 {name=l2448 lab=_0375_}
C {devices/lab_pin.sym} 10444 4440 0 0 {name=l2449 lab=baud_div_13_}
C {devices/lab_pin.sym} 10524 4440 0 1 {name=l2450 lab=_0376_}
C {devices/lab_pin.sym} 10984 4440 0 0 {name=l2451 lab=u_core_rx_pcnt_12_}
C {devices/lab_pin.sym} 11064 4440 0 1 {name=l2452 lab=_0377_}
C {devices/lab_pin.sym} 11524 4440 0 0 {name=l2453 lab=baud_div_12_}
C {devices/lab_pin.sym} 11604 4440 0 1 {name=l2454 lab=_0378_}
C {devices/lab_pin.sym} 12064 4440 0 0 {name=l2455 lab=baud_div_9_}
C {devices/lab_pin.sym} 12144 4440 0 1 {name=l2456 lab=_0379_}
C {devices/lab_pin.sym} 12604 4440 0 0 {name=l2457 lab=u_core_rx_pcnt_8_}
C {devices/lab_pin.sym} 12684 4440 0 1 {name=l2458 lab=_0380_}
C {devices/lab_pin.sym} 13144 4440 0 0 {name=l2459 lab=baud_div_8_}
C {devices/lab_pin.sym} 13224 4440 0 1 {name=l2460 lab=_0381_}
C {devices/lab_pin.sym} 13684 4440 0 0 {name=l2461 lab=baud_div_7_}
C {devices/lab_pin.sym} 13764 4440 0 1 {name=l2462 lab=_0382_}
C {devices/lab_pin.sym} 14224 4440 0 0 {name=l2463 lab=u_core_rx_pcnt_5_}
C {devices/lab_pin.sym} 14304 4440 0 1 {name=l2464 lab=_0383_}
C {devices/lab_pin.sym} 14764 4440 0 0 {name=l2465 lab=u_core_rx_pcnt_4_}
C {devices/lab_pin.sym} 14844 4440 0 1 {name=l2466 lab=_0384_}
C {devices/lab_pin.sym} 15304 4440 0 0 {name=l2467 lab=net349}
C {devices/lab_pin.sym} 15384 4440 0 1 {name=l2468 lab=_0385_}
C {devices/lab_pin.sym} 15844 4440 0 0 {name=l2469 lab=net77}
C {devices/lab_pin.sym} 15924 4440 0 1 {name=l2470 lab=_0386_}
C {devices/lab_pin.sym} 16384 4440 0 0 {name=l2471 lab=u_core_rstate_4_}
C {devices/lab_pin.sym} 16464 4440 0 1 {name=l2472 lab=_0387_}
C {devices/lab_pin.sym} 16924 4440 0 0 {name=l2473 lab=u_core_tx_pcnt_13_}
C {devices/lab_pin.sym} 17004 4440 0 1 {name=l2474 lab=_0388_}
C {devices/lab_pin.sym} 17464 4440 0 0 {name=l2475 lab=u_core_tx_pcnt_6_}
C {devices/lab_pin.sym} 17544 4440 0 1 {name=l2476 lab=_0389_}
C {devices/lab_pin.sym} 18004 4440 0 0 {name=l2477 lab=u_core_tx_pcnt_5_}
C {devices/lab_pin.sym} 18084 4440 0 1 {name=l2478 lab=_0390_}
C {devices/lab_pin.sym} 18544 4440 0 0 {name=l2479 lab=net321}
C {devices/lab_pin.sym} 18624 4440 0 1 {name=l2480 lab=_0391_}
C {devices/lab_pin.sym} 184 4740 0 0 {name=l2481 lab=u_core_tx_pcnt_3_}
C {devices/lab_pin.sym} 264 4740 0 1 {name=l2482 lab=_0392_}
C {devices/lab_pin.sym} 724 4740 0 0 {name=l2483 lab=u_core_tx_pcnt_2_}
C {devices/lab_pin.sym} 804 4740 0 1 {name=l2484 lab=_0393_}
C {devices/lab_pin.sym} 1264 4740 0 0 {name=l2485 lab=net347}
C {devices/lab_pin.sym} 1344 4740 0 1 {name=l2486 lab=_0394_}
C {devices/lab_pin.sym} 1804 4740 0 0 {name=l2487 lab=u_core_tx_scnt_3_}
C {devices/lab_pin.sym} 1884 4740 0 1 {name=l2488 lab=_0395_}
C {devices/lab_pin.sym} 2344 4740 0 0 {name=l2489 lab=net345}
C {devices/lab_pin.sym} 2424 4740 0 1 {name=l2490 lab=_0396_}
C {devices/lab_pin.sym} 2884 4740 0 0 {name=l2491 lab=net336}
C {devices/lab_pin.sym} 2964 4740 0 1 {name=l2492 lab=_0397_}
C {devices/lab_pin.sym} 3424 4740 0 0 {name=l2493 lab=u_core_tx_sr_1_}
C {devices/lab_pin.sym} 3504 4740 0 1 {name=l2494 lab=_0398_}
C {devices/lab_pin.sym} 3964 4740 0 0 {name=l2495 lab=u_core_tx_sr_8_}
C {devices/lab_pin.sym} 4044 4740 0 1 {name=l2496 lab=_0399_}
C {devices/lab_pin.sym} 4504 4740 0 0 {name=l2497 lab=_0409_}
C {devices/lab_pin.sym} 4584 4740 0 1 {name=l2498 lab=_0410_}
C {devices/lab_pin.sym} 5044 4740 0 0 {name=l2499 lab=net69}
C {devices/lab_pin.sym} 5124 4740 0 1 {name=l2500 lab=_0423_}
C {devices/lab_pin.sym} 5584 4740 0 0 {name=l2501 lab=_0467_}
C {devices/lab_pin.sym} 5664 4740 0 1 {name=l2502 lab=_0468_}
C {devices/lab_pin.sym} 6124 4740 0 0 {name=l2503 lab=_0485_}
C {devices/lab_pin.sym} 6204 4740 0 1 {name=l2504 lab=_0486_}
C {devices/lab_pin.sym} 6664 4740 0 0 {name=l2505 lab=_0534_}
C {devices/lab_pin.sym} 6744 4740 0 1 {name=l2506 lab=_0535_}
C {devices/lab_pin.sym} 7204 4740 0 0 {name=l2507 lab=_0567_}
C {devices/lab_pin.sym} 7284 4740 0 1 {name=l2508 lab=_0568_}
C {devices/lab_pin.sym} 7744 4740 0 0 {name=l2509 lab=_0245_}
C {devices/lab_pin.sym} 7824 4740 0 1 {name=l2510 lab=_0246_}
C {devices/lab_pin.sym} 8284 4740 0 0 {name=l2511 lab=_0254_}
C {devices/lab_pin.sym} 8364 4740 0 1 {name=l2512 lab=_0255_}
C {devices/lab_pin.sym} 8824 4740 0 0 {name=l2513 lab=_0286_}
C {devices/lab_pin.sym} 8904 4740 0 1 {name=l2514 lab=_0287_}
C {devices/lab_pin.sym} 9364 4740 0 0 {name=l2515 lab=_0304_}
C {devices/lab_pin.sym} 9444 4740 0 1 {name=l2516 lab=_0305_}
C {devices/lab_pin.sym} 9904 4730 0 0 {name=l2517 lab=u_core_u_rxf_mem_4__0_}
C {devices/lab_pin.sym} 9904 4770 0 0 {name=l2518 lab=u_core_u_rxf_mem_5__0_}
C {devices/lab_pin.sym} 9904 4810 1 0 {name=l2519 lab=net85}
C {devices/lab_pin.sym} 9984 4750 0 1 {name=l2520 lab=_0567_}
C {devices/lab_pin.sym} 10444 4730 0 0 {name=l2521 lab=u_core_u_rxf_mem_6__0_}
C {devices/lab_pin.sym} 10444 4770 0 0 {name=l2522 lab=u_core_u_rxf_mem_7__0_}
C {devices/lab_pin.sym} 10444 4810 1 0 {name=l2523 lab=net85}
C {devices/lab_pin.sym} 10524 4750 0 1 {name=l2524 lab=_0569_}
C {devices/lab_pin.sym} 10984 4730 0 0 {name=l2525 lab=u_core_u_rxf_mem_2__0_}
C {devices/lab_pin.sym} 10984 4770 0 0 {name=l2526 lab=u_core_u_rxf_mem_3__0_}
C {devices/lab_pin.sym} 10984 4810 1 0 {name=l2527 lab=net85}
C {devices/lab_pin.sym} 11064 4750 0 1 {name=l2528 lab=_0574_}
C {devices/lab_pin.sym} 11524 4730 0 0 {name=l2529 lab=_0583_}
C {devices/lab_pin.sym} 11524 4770 0 0 {name=l2530 lab=_0584_}
C {devices/lab_pin.sym} 11524 4810 1 0 {name=l2531 lab=u_core_u_rxf_rptr_2_}
C {devices/lab_pin.sym} 11604 4750 0 1 {name=l2532 lab=_0585_}
C {devices/lab_pin.sym} 12064 4730 0 0 {name=l2533 lab=_0587_}
C {devices/lab_pin.sym} 12064 4770 0 0 {name=l2534 lab=_0588_}
C {devices/lab_pin.sym} 12064 4810 1 0 {name=l2535 lab=u_core_u_rxf_rptr_2_}
C {devices/lab_pin.sym} 12144 4750 0 1 {name=l2536 lab=_0589_}
C {devices/lab_pin.sym} 12604 4730 0 0 {name=l2537 lab=_0593_}
C {devices/lab_pin.sym} 12604 4770 0 0 {name=l2538 lab=_0594_}
C {devices/lab_pin.sym} 12604 4810 1 0 {name=l2539 lab=u_core_u_rxf_rptr_2_}
C {devices/lab_pin.sym} 12684 4750 0 1 {name=l2540 lab=_0595_}
C {devices/lab_pin.sym} 13144 4730 0 0 {name=l2541 lab=_0597_}
C {devices/lab_pin.sym} 13144 4770 0 0 {name=l2542 lab=_0598_}
C {devices/lab_pin.sym} 13144 4810 1 0 {name=l2543 lab=u_core_u_rxf_rptr_2_}
C {devices/lab_pin.sym} 13224 4750 0 1 {name=l2544 lab=_0599_}
C {devices/lab_pin.sym} 13684 4730 0 0 {name=l2545 lab=_0600_}
C {devices/lab_pin.sym} 13684 4770 0 0 {name=l2546 lab=_0601_}
C {devices/lab_pin.sym} 13684 4810 1 0 {name=l2547 lab=u_core_u_rxf_rptr_2_}
C {devices/lab_pin.sym} 13764 4750 0 1 {name=l2548 lab=_0602_}
C {devices/lab_pin.sym} 14224 4730 0 0 {name=l2549 lab=_0604_}
C {devices/lab_pin.sym} 14224 4770 0 0 {name=l2550 lab=_0605_}
C {devices/lab_pin.sym} 14224 4810 1 0 {name=l2551 lab=u_core_u_rxf_rptr_2_}
C {devices/lab_pin.sym} 14304 4750 0 1 {name=l2552 lab=_0606_}
C {devices/lab_pin.sym} 14764 4730 0 0 {name=l2553 lab=_0608_}
C {devices/lab_pin.sym} 14764 4770 0 0 {name=l2554 lab=_0609_}
C {devices/lab_pin.sym} 14764 4810 1 0 {name=l2555 lab=u_core_u_rxf_rptr_2_}
C {devices/lab_pin.sym} 14844 4750 0 1 {name=l2556 lab=_0610_}
C {devices/lab_pin.sym} 15304 4730 0 0 {name=l2557 lab=u_core_rx_byte_5_}
C {devices/lab_pin.sym} 15304 4770 0 0 {name=l2558 lab=net276}
C {devices/lab_pin.sym} 15304 4810 1 0 {name=l2559 lab=_0615_}
C {devices/lab_pin.sym} 15384 4750 0 1 {name=l2560 lab=_0025_}
C {devices/lab_pin.sym} 15844 4730 0 0 {name=l2561 lab=u_core_rx_byte_6_}
C {devices/lab_pin.sym} 15844 4770 0 0 {name=l2562 lab=net216}
C {devices/lab_pin.sym} 15844 4810 1 0 {name=l2563 lab=_0615_}
C {devices/lab_pin.sym} 15924 4750 0 1 {name=l2564 lab=_0026_}
C {devices/lab_pin.sym} 16384 4730 0 0 {name=l2565 lab=u_core_rx_byte_7_}
C {devices/lab_pin.sym} 16384 4770 0 0 {name=l2566 lab=net265}
C {devices/lab_pin.sym} 16384 4810 1 0 {name=l2567 lab=_0615_}
C {devices/lab_pin.sym} 16464 4750 0 1 {name=l2568 lab=_0027_}
C {devices/lab_pin.sym} 16924 4730 0 0 {name=l2569 lab=net136}
C {devices/lab_pin.sym} 16924 4770 0 0 {name=l2570 lab=u_core_rx_byte_0_}
C {devices/lab_pin.sym} 16924 4810 1 0 {name=l2571 lab=_0617_}
C {devices/lab_pin.sym} 17004 4750 0 1 {name=l2572 lab=_0028_}
C {devices/lab_pin.sym} 17464 4730 0 0 {name=l2573 lab=net143}
C {devices/lab_pin.sym} 17464 4770 0 0 {name=l2574 lab=u_core_rx_byte_1_}
C {devices/lab_pin.sym} 17464 4810 1 0 {name=l2575 lab=_0617_}
C {devices/lab_pin.sym} 17544 4750 0 1 {name=l2576 lab=_0029_}
C {devices/lab_pin.sym} 18004 4730 0 0 {name=l2577 lab=net184}
C {devices/lab_pin.sym} 18004 4770 0 0 {name=l2578 lab=u_core_rx_byte_2_}
C {devices/lab_pin.sym} 18004 4810 1 0 {name=l2579 lab=_0617_}
C {devices/lab_pin.sym} 18084 4750 0 1 {name=l2580 lab=_0030_}
C {devices/lab_pin.sym} 18544 4730 0 0 {name=l2581 lab=net151}
C {devices/lab_pin.sym} 18544 4770 0 0 {name=l2582 lab=u_core_rx_byte_3_}
C {devices/lab_pin.sym} 18544 4810 1 0 {name=l2583 lab=_0617_}
C {devices/lab_pin.sym} 18624 4750 0 1 {name=l2584 lab=_0031_}
C {devices/lab_pin.sym} 184 5030 0 0 {name=l2585 lab=net193}
C {devices/lab_pin.sym} 184 5070 0 0 {name=l2586 lab=u_core_rx_byte_4_}
C {devices/lab_pin.sym} 184 5110 1 0 {name=l2587 lab=_0617_}
C {devices/lab_pin.sym} 264 5050 0 1 {name=l2588 lab=_0032_}
C {devices/lab_pin.sym} 724 5030 0 0 {name=l2589 lab=net187}
C {devices/lab_pin.sym} 724 5070 0 0 {name=l2590 lab=u_core_rx_byte_5_}
C {devices/lab_pin.sym} 724 5110 1 0 {name=l2591 lab=_0617_}
C {devices/lab_pin.sym} 804 5050 0 1 {name=l2592 lab=_0033_}
C {devices/lab_pin.sym} 1264 5030 0 0 {name=l2593 lab=net234}
C {devices/lab_pin.sym} 1264 5070 0 0 {name=l2594 lab=u_core_rx_byte_6_}
C {devices/lab_pin.sym} 1264 5110 1 0 {name=l2595 lab=_0617_}
C {devices/lab_pin.sym} 1344 5050 0 1 {name=l2596 lab=_0034_}
C {devices/lab_pin.sym} 1804 5030 0 0 {name=l2597 lab=net232}
C {devices/lab_pin.sym} 1804 5070 0 0 {name=l2598 lab=u_core_rx_byte_7_}
C {devices/lab_pin.sym} 1804 5110 1 0 {name=l2599 lab=_0617_}
C {devices/lab_pin.sym} 1884 5050 0 1 {name=l2600 lab=_0035_}
C {devices/lab_pin.sym} 2344 5030 0 0 {name=l2601 lab=net138}
C {devices/lab_pin.sym} 2344 5070 0 0 {name=l2602 lab=u_core_rx_byte_0_}
C {devices/lab_pin.sym} 2344 5110 1 0 {name=l2603 lab=_0618_}
C {devices/lab_pin.sym} 2424 5050 0 1 {name=l2604 lab=_0036_}
C {devices/lab_pin.sym} 2884 5030 0 0 {name=l2605 lab=net227}
C {devices/lab_pin.sym} 2884 5070 0 0 {name=l2606 lab=u_core_rx_byte_1_}
C {devices/lab_pin.sym} 2884 5110 1 0 {name=l2607 lab=_0618_}
C {devices/lab_pin.sym} 2964 5050 0 1 {name=l2608 lab=_0037_}
C {devices/lab_pin.sym} 3424 5030 0 0 {name=l2609 lab=net153}
C {devices/lab_pin.sym} 3424 5070 0 0 {name=l2610 lab=u_core_rx_byte_2_}
C {devices/lab_pin.sym} 3424 5110 1 0 {name=l2611 lab=_0618_}
C {devices/lab_pin.sym} 3504 5050 0 1 {name=l2612 lab=_0038_}
C {devices/lab_pin.sym} 3964 5030 0 0 {name=l2613 lab=net149}
C {devices/lab_pin.sym} 3964 5070 0 0 {name=l2614 lab=u_core_rx_byte_3_}
C {devices/lab_pin.sym} 3964 5110 1 0 {name=l2615 lab=_0618_}
C {devices/lab_pin.sym} 4044 5050 0 1 {name=l2616 lab=_0039_}
C {devices/lab_pin.sym} 4504 5030 0 0 {name=l2617 lab=net158}
C {devices/lab_pin.sym} 4504 5070 0 0 {name=l2618 lab=u_core_rx_byte_4_}
C {devices/lab_pin.sym} 4504 5110 1 0 {name=l2619 lab=_0618_}
C {devices/lab_pin.sym} 4584 5050 0 1 {name=l2620 lab=_0040_}
C {devices/lab_pin.sym} 5044 5030 0 0 {name=l2621 lab=net140}
C {devices/lab_pin.sym} 5044 5070 0 0 {name=l2622 lab=u_core_rx_byte_5_}
C {devices/lab_pin.sym} 5044 5110 1 0 {name=l2623 lab=_0618_}
C {devices/lab_pin.sym} 5124 5050 0 1 {name=l2624 lab=_0041_}
C {devices/lab_pin.sym} 5584 5030 0 0 {name=l2625 lab=net144}
C {devices/lab_pin.sym} 5584 5070 0 0 {name=l2626 lab=u_core_rx_byte_6_}
C {devices/lab_pin.sym} 5584 5110 1 0 {name=l2627 lab=_0618_}
C {devices/lab_pin.sym} 5664 5050 0 1 {name=l2628 lab=_0042_}
C {devices/lab_pin.sym} 6124 5030 0 0 {name=l2629 lab=net142}
C {devices/lab_pin.sym} 6124 5070 0 0 {name=l2630 lab=u_core_rx_byte_7_}
C {devices/lab_pin.sym} 6124 5110 1 0 {name=l2631 lab=_0618_}
C {devices/lab_pin.sym} 6204 5050 0 1 {name=l2632 lab=_0043_}
C {devices/lab_pin.sym} 6664 5030 0 0 {name=l2633 lab=net283}
C {devices/lab_pin.sym} 6664 5070 0 0 {name=l2634 lab=u_core_rx_byte_0_}
C {devices/lab_pin.sym} 6664 5110 1 0 {name=l2635 lab=_0619_}
C {devices/lab_pin.sym} 6744 5050 0 1 {name=l2636 lab=_0044_}
C {devices/lab_pin.sym} 7204 5030 0 0 {name=l2637 lab=net249}
C {devices/lab_pin.sym} 7204 5070 0 0 {name=l2638 lab=u_core_rx_byte_1_}
C {devices/lab_pin.sym} 7204 5110 1 0 {name=l2639 lab=_0619_}
C {devices/lab_pin.sym} 7284 5050 0 1 {name=l2640 lab=_0045_}
C {devices/lab_pin.sym} 7744 5030 0 0 {name=l2641 lab=net170}
C {devices/lab_pin.sym} 7744 5070 0 0 {name=l2642 lab=u_core_rx_byte_2_}
C {devices/lab_pin.sym} 7744 5110 1 0 {name=l2643 lab=_0619_}
C {devices/lab_pin.sym} 7824 5050 0 1 {name=l2644 lab=_0046_}
C {devices/lab_pin.sym} 8284 5030 0 0 {name=l2645 lab=net145}
C {devices/lab_pin.sym} 8284 5070 0 0 {name=l2646 lab=u_core_rx_byte_3_}
C {devices/lab_pin.sym} 8284 5110 1 0 {name=l2647 lab=_0619_}
C {devices/lab_pin.sym} 8364 5050 0 1 {name=l2648 lab=_0047_}
C {devices/lab_pin.sym} 8824 5030 0 0 {name=l2649 lab=net242}
C {devices/lab_pin.sym} 8824 5070 0 0 {name=l2650 lab=u_core_rx_byte_4_}
C {devices/lab_pin.sym} 8824 5110 1 0 {name=l2651 lab=_0619_}
C {devices/lab_pin.sym} 8904 5050 0 1 {name=l2652 lab=_0048_}
C {devices/lab_pin.sym} 9364 5030 0 0 {name=l2653 lab=net246}
C {devices/lab_pin.sym} 9364 5070 0 0 {name=l2654 lab=u_core_rx_byte_5_}
C {devices/lab_pin.sym} 9364 5110 1 0 {name=l2655 lab=_0619_}
C {devices/lab_pin.sym} 9444 5050 0 1 {name=l2656 lab=_0049_}
C {devices/lab_pin.sym} 9904 5030 0 0 {name=l2657 lab=net195}
C {devices/lab_pin.sym} 9904 5070 0 0 {name=l2658 lab=u_core_rx_byte_6_}
C {devices/lab_pin.sym} 9904 5110 1 0 {name=l2659 lab=_0619_}
C {devices/lab_pin.sym} 9984 5050 0 1 {name=l2660 lab=_0050_}
C {devices/lab_pin.sym} 10444 5030 0 0 {name=l2661 lab=net182}
C {devices/lab_pin.sym} 10444 5070 0 0 {name=l2662 lab=u_core_rx_byte_7_}
C {devices/lab_pin.sym} 10444 5110 1 0 {name=l2663 lab=_0619_}
C {devices/lab_pin.sym} 10524 5050 0 1 {name=l2664 lab=_0051_}
C {devices/lab_pin.sym} 10984 5030 0 0 {name=l2665 lab=u_core_rx_byte_0_}
C {devices/lab_pin.sym} 10984 5070 0 0 {name=l2666 lab=net268}
C {devices/lab_pin.sym} 10984 5110 1 0 {name=l2667 lab=_0620_}
C {devices/lab_pin.sym} 11064 5050 0 1 {name=l2668 lab=_0052_}
C {devices/lab_pin.sym} 11524 5030 0 0 {name=l2669 lab=u_core_rx_byte_1_}
C {devices/lab_pin.sym} 11524 5070 0 0 {name=l2670 lab=net245}
C {devices/lab_pin.sym} 11524 5110 1 0 {name=l2671 lab=_0620_}
C {devices/lab_pin.sym} 11604 5050 0 1 {name=l2672 lab=_0053_}
C {devices/lab_pin.sym} 12064 5030 0 0 {name=l2673 lab=u_core_rx_byte_2_}
C {devices/lab_pin.sym} 12064 5070 0 0 {name=l2674 lab=net212}
C {devices/lab_pin.sym} 12064 5110 1 0 {name=l2675 lab=_0620_}
C {devices/lab_pin.sym} 12144 5050 0 1 {name=l2676 lab=_0054_}
C {devices/lab_pin.sym} 12604 5030 0 0 {name=l2677 lab=u_core_rx_byte_3_}
C {devices/lab_pin.sym} 12604 5070 0 0 {name=l2678 lab=net270}
C {devices/lab_pin.sym} 12604 5110 1 0 {name=l2679 lab=_0620_}
C {devices/lab_pin.sym} 12684 5050 0 1 {name=l2680 lab=_0055_}
C {devices/lab_pin.sym} 13144 5030 0 0 {name=l2681 lab=u_core_rx_byte_4_}
C {devices/lab_pin.sym} 13144 5070 0 0 {name=l2682 lab=net214}
C {devices/lab_pin.sym} 13144 5110 1 0 {name=l2683 lab=_0620_}
C {devices/lab_pin.sym} 13224 5050 0 1 {name=l2684 lab=_0056_}
C {devices/lab_pin.sym} 13684 5030 0 0 {name=l2685 lab=u_core_rx_byte_5_}
C {devices/lab_pin.sym} 13684 5070 0 0 {name=l2686 lab=net294}
C {devices/lab_pin.sym} 13684 5110 1 0 {name=l2687 lab=_0620_}
C {devices/lab_pin.sym} 13764 5050 0 1 {name=l2688 lab=_0057_}
C {devices/lab_pin.sym} 14224 5030 0 0 {name=l2689 lab=u_core_rx_byte_6_}
C {devices/lab_pin.sym} 14224 5070 0 0 {name=l2690 lab=net278}
C {devices/lab_pin.sym} 14224 5110 1 0 {name=l2691 lab=_0620_}
C {devices/lab_pin.sym} 14304 5050 0 1 {name=l2692 lab=_0058_}
C {devices/lab_pin.sym} 14764 5030 0 0 {name=l2693 lab=u_core_rx_byte_7_}
C {devices/lab_pin.sym} 14764 5070 0 0 {name=l2694 lab=net300}
C {devices/lab_pin.sym} 14764 5110 1 0 {name=l2695 lab=_0620_}
C {devices/lab_pin.sym} 14844 5050 0 1 {name=l2696 lab=_0059_}
C {devices/lab_pin.sym} 15304 5030 0 0 {name=l2697 lab=net164}
C {devices/lab_pin.sym} 15304 5070 0 0 {name=l2698 lab=u_core_rx_byte_0_}
C {devices/lab_pin.sym} 15304 5110 1 0 {name=l2699 lab=_0621_}
C {devices/lab_pin.sym} 15384 5050 0 1 {name=l2700 lab=_0060_}
C {devices/lab_pin.sym} 15844 5030 0 0 {name=l2701 lab=net175}
C {devices/lab_pin.sym} 15844 5070 0 0 {name=l2702 lab=u_core_rx_byte_1_}
C {devices/lab_pin.sym} 15844 5110 1 0 {name=l2703 lab=_0621_}
C {devices/lab_pin.sym} 15924 5050 0 1 {name=l2704 lab=_0061_}
C {devices/lab_pin.sym} 16384 5030 0 0 {name=l2705 lab=net253}
C {devices/lab_pin.sym} 16384 5070 0 0 {name=l2706 lab=u_core_rx_byte_2_}
C {devices/lab_pin.sym} 16384 5110 1 0 {name=l2707 lab=_0621_}
C {devices/lab_pin.sym} 16464 5050 0 1 {name=l2708 lab=_0062_}
C {devices/lab_pin.sym} 16924 5030 0 0 {name=l2709 lab=net279}
C {devices/lab_pin.sym} 16924 5070 0 0 {name=l2710 lab=u_core_rx_byte_3_}
C {devices/lab_pin.sym} 16924 5110 1 0 {name=l2711 lab=_0621_}
C {devices/lab_pin.sym} 17004 5050 0 1 {name=l2712 lab=_0063_}
C {devices/lab_pin.sym} 17464 5030 0 0 {name=l2713 lab=net217}
C {devices/lab_pin.sym} 17464 5070 0 0 {name=l2714 lab=u_core_rx_byte_4_}
C {devices/lab_pin.sym} 17464 5110 1 0 {name=l2715 lab=_0621_}
C {devices/lab_pin.sym} 17544 5050 0 1 {name=l2716 lab=_0064_}
C {devices/lab_pin.sym} 18004 5030 0 0 {name=l2717 lab=net209}
C {devices/lab_pin.sym} 18004 5070 0 0 {name=l2718 lab=u_core_rx_byte_5_}
C {devices/lab_pin.sym} 18004 5110 1 0 {name=l2719 lab=_0621_}
C {devices/lab_pin.sym} 18084 5050 0 1 {name=l2720 lab=_0065_}
C {devices/lab_pin.sym} 18544 5030 0 0 {name=l2721 lab=net252}
C {devices/lab_pin.sym} 18544 5070 0 0 {name=l2722 lab=u_core_rx_byte_6_}
C {devices/lab_pin.sym} 18544 5110 1 0 {name=l2723 lab=_0621_}
C {devices/lab_pin.sym} 18624 5050 0 1 {name=l2724 lab=_0066_}
C {devices/lab_pin.sym} 184 5330 0 0 {name=l2725 lab=net272}
C {devices/lab_pin.sym} 184 5370 0 0 {name=l2726 lab=u_core_rx_byte_7_}
C {devices/lab_pin.sym} 184 5410 1 0 {name=l2727 lab=_0621_}
C {devices/lab_pin.sym} 264 5350 0 1 {name=l2728 lab=_0067_}
C {devices/lab_pin.sym} 724 5330 0 0 {name=l2729 lab=u_core_rx_byte_0_}
C {devices/lab_pin.sym} 724 5370 0 0 {name=l2730 lab=net243}
C {devices/lab_pin.sym} 724 5410 1 0 {name=l2731 lab=_0622_}
C {devices/lab_pin.sym} 804 5350 0 1 {name=l2732 lab=_0068_}
C {devices/lab_pin.sym} 1264 5330 0 0 {name=l2733 lab=u_core_rx_byte_1_}
C {devices/lab_pin.sym} 1264 5370 0 0 {name=l2734 lab=net286}
C {devices/lab_pin.sym} 1264 5410 1 0 {name=l2735 lab=_0622_}
C {devices/lab_pin.sym} 1344 5350 0 1 {name=l2736 lab=_0069_}
C {devices/lab_pin.sym} 1804 5330 0 0 {name=l2737 lab=u_core_rx_byte_2_}
C {devices/lab_pin.sym} 1804 5370 0 0 {name=l2738 lab=net290}
C {devices/lab_pin.sym} 1804 5410 1 0 {name=l2739 lab=_0622_}
C {devices/lab_pin.sym} 1884 5350 0 1 {name=l2740 lab=_0070_}
C {devices/lab_pin.sym} 2344 5330 0 0 {name=l2741 lab=u_core_rx_byte_3_}
C {devices/lab_pin.sym} 2344 5370 0 0 {name=l2742 lab=net219}
C {devices/lab_pin.sym} 2344 5410 1 0 {name=l2743 lab=net60}
C {devices/lab_pin.sym} 2424 5350 0 1 {name=l2744 lab=_0071_}
C {devices/lab_pin.sym} 2884 5330 0 0 {name=l2745 lab=u_core_rx_byte_4_}
C {devices/lab_pin.sym} 2884 5370 0 0 {name=l2746 lab=net223}
C {devices/lab_pin.sym} 2884 5410 1 0 {name=l2747 lab=net60}
C {devices/lab_pin.sym} 2964 5350 0 1 {name=l2748 lab=_0072_}
C {devices/lab_pin.sym} 3424 5330 0 0 {name=l2749 lab=u_core_rx_byte_5_}
C {devices/lab_pin.sym} 3424 5370 0 0 {name=l2750 lab=net237}
C {devices/lab_pin.sym} 3424 5410 1 0 {name=l2751 lab=net60}
C {devices/lab_pin.sym} 3504 5350 0 1 {name=l2752 lab=_0073_}
C {devices/lab_pin.sym} 3964 5330 0 0 {name=l2753 lab=u_core_rx_byte_6_}
C {devices/lab_pin.sym} 3964 5370 0 0 {name=l2754 lab=net174}
C {devices/lab_pin.sym} 3964 5410 1 0 {name=l2755 lab=net60}
C {devices/lab_pin.sym} 4044 5350 0 1 {name=l2756 lab=_0074_}
C {devices/lab_pin.sym} 4504 5330 0 0 {name=l2757 lab=u_core_rx_byte_7_}
C {devices/lab_pin.sym} 4504 5370 0 0 {name=l2758 lab=net168}
C {devices/lab_pin.sym} 4504 5410 1 0 {name=l2759 lab=net60}
C {devices/lab_pin.sym} 4584 5350 0 1 {name=l2760 lab=_0075_}
C {devices/lab_pin.sym} 5044 5330 0 0 {name=l2761 lab=u_core_rx_byte_0_}
C {devices/lab_pin.sym} 5044 5370 0 0 {name=l2762 lab=net262}
C {devices/lab_pin.sym} 5044 5410 1 0 {name=l2763 lab=_0623_}
C {devices/lab_pin.sym} 5124 5350 0 1 {name=l2764 lab=_0076_}
C {devices/lab_pin.sym} 5584 5330 0 0 {name=l2765 lab=u_core_rx_byte_1_}
C {devices/lab_pin.sym} 5584 5370 0 0 {name=l2766 lab=net250}
C {devices/lab_pin.sym} 5584 5410 1 0 {name=l2767 lab=_0623_}
C {devices/lab_pin.sym} 5664 5350 0 1 {name=l2768 lab=_0077_}
C {devices/lab_pin.sym} 6124 5330 0 0 {name=l2769 lab=u_core_rx_byte_2_}
C {devices/lab_pin.sym} 6124 5370 0 0 {name=l2770 lab=net201}
C {devices/lab_pin.sym} 6124 5410 1 0 {name=l2771 lab=net55}
C {devices/lab_pin.sym} 6204 5350 0 1 {name=l2772 lab=_0078_}
C {devices/lab_pin.sym} 6664 5330 0 0 {name=l2773 lab=u_core_rx_byte_3_}
C {devices/lab_pin.sym} 6664 5370 0 0 {name=l2774 lab=net302}
C {devices/lab_pin.sym} 6664 5410 1 0 {name=l2775 lab=net55}
C {devices/lab_pin.sym} 6744 5350 0 1 {name=l2776 lab=_0079_}
C {devices/lab_pin.sym} 7204 5330 0 0 {name=l2777 lab=u_core_rx_byte_4_}
C {devices/lab_pin.sym} 7204 5370 0 0 {name=l2778 lab=net266}
C {devices/lab_pin.sym} 7204 5410 1 0 {name=l2779 lab=net55}
C {devices/lab_pin.sym} 7284 5350 0 1 {name=l2780 lab=_0080_}
C {devices/lab_pin.sym} 7744 5330 0 0 {name=l2781 lab=u_core_rx_byte_5_}
C {devices/lab_pin.sym} 7744 5370 0 0 {name=l2782 lab=net297}
C {devices/lab_pin.sym} 7744 5410 1 0 {name=l2783 lab=net55}
C {devices/lab_pin.sym} 7824 5350 0 1 {name=l2784 lab=_0081_}
C {devices/lab_pin.sym} 8284 5330 0 0 {name=l2785 lab=u_core_rx_byte_6_}
C {devices/lab_pin.sym} 8284 5370 0 0 {name=l2786 lab=net285}
C {devices/lab_pin.sym} 8284 5410 1 0 {name=l2787 lab=net55}
C {devices/lab_pin.sym} 8364 5350 0 1 {name=l2788 lab=_0082_}
C {devices/lab_pin.sym} 8824 5330 0 0 {name=l2789 lab=u_core_rx_byte_7_}
C {devices/lab_pin.sym} 8824 5370 0 0 {name=l2790 lab=net197}
C {devices/lab_pin.sym} 8824 5410 1 0 {name=l2791 lab=net55}
C {devices/lab_pin.sym} 8904 5350 0 1 {name=l2792 lab=_0083_}
C {devices/lab_pin.sym} 9364 5330 0 0 {name=l2793 lab=net115}
C {devices/lab_pin.sym} 9364 5370 0 0 {name=l2794 lab=net162}
C {devices/lab_pin.sym} 9364 5410 1 0 {name=l2795 lab=_0629_}
C {devices/lab_pin.sym} 9444 5350 0 1 {name=l2796 lab=_0084_}
C {devices/lab_pin.sym} 9904 5330 0 0 {name=l2797 lab=net114}
C {devices/lab_pin.sym} 9904 5370 0 0 {name=l2798 lab=net258}
C {devices/lab_pin.sym} 9904 5410 1 0 {name=l2799 lab=_0629_}
C {devices/lab_pin.sym} 9984 5350 0 1 {name=l2800 lab=_0085_}
C {devices/lab_pin.sym} 10444 5330 0 0 {name=l2801 lab=net21}
C {devices/lab_pin.sym} 10444 5370 0 0 {name=l2802 lab=net200}
C {devices/lab_pin.sym} 10444 5410 1 0 {name=l2803 lab=_0629_}
C {devices/lab_pin.sym} 10524 5350 0 1 {name=l2804 lab=_0086_}
C {devices/lab_pin.sym} 10984 5330 0 0 {name=l2805 lab=net22}
C {devices/lab_pin.sym} 10984 5370 0 0 {name=l2806 lab=net293}
C {devices/lab_pin.sym} 10984 5410 1 0 {name=l2807 lab=_0629_}
C {devices/lab_pin.sym} 11064 5350 0 1 {name=l2808 lab=_0087_}
C {devices/lab_pin.sym} 11524 5330 0 0 {name=l2809 lab=net23}
C {devices/lab_pin.sym} 11524 5370 0 0 {name=l2810 lab=net273}
C {devices/lab_pin.sym} 11524 5410 1 0 {name=l2811 lab=_0629_}
C {devices/lab_pin.sym} 11604 5350 0 1 {name=l2812 lab=_0088_}
C {devices/lab_pin.sym} 12064 5330 0 0 {name=l2813 lab=net24}
C {devices/lab_pin.sym} 12064 5370 0 0 {name=l2814 lab=net186}
C {devices/lab_pin.sym} 12064 5410 1 0 {name=l2815 lab=_0629_}
C {devices/lab_pin.sym} 12144 5350 0 1 {name=l2816 lab=_0089_}
C {devices/lab_pin.sym} 12604 5330 0 0 {name=l2817 lab=net25}
C {devices/lab_pin.sym} 12604 5370 0 0 {name=l2818 lab=net199}
C {devices/lab_pin.sym} 12604 5410 1 0 {name=l2819 lab=_0629_}
C {devices/lab_pin.sym} 12684 5350 0 1 {name=l2820 lab=_0090_}
C {devices/lab_pin.sym} 13144 5330 0 0 {name=l2821 lab=net26}
C {devices/lab_pin.sym} 13144 5370 0 0 {name=l2822 lab=net192}
C {devices/lab_pin.sym} 13144 5410 1 0 {name=l2823 lab=_0629_}
C {devices/lab_pin.sym} 13224 5350 0 1 {name=l2824 lab=_0091_}
C {devices/lab_pin.sym} 13684 5330 0 0 {name=l2825 lab=net172}
C {devices/lab_pin.sym} 13684 5370 0 0 {name=l2826 lab=net115}
C {devices/lab_pin.sym} 13684 5410 1 0 {name=l2827 lab=_0631_}
C {devices/lab_pin.sym} 13764 5350 0 1 {name=l2828 lab=_0092_}
C {devices/lab_pin.sym} 14224 5330 0 0 {name=l2829 lab=net205}
C {devices/lab_pin.sym} 14224 5370 0 0 {name=l2830 lab=net114}
C {devices/lab_pin.sym} 14224 5410 1 0 {name=l2831 lab=_0631_}
C {devices/lab_pin.sym} 14304 5350 0 1 {name=l2832 lab=_0093_}
C {devices/lab_pin.sym} 14764 5330 0 0 {name=l2833 lab=net240}
C {devices/lab_pin.sym} 14764 5370 0 0 {name=l2834 lab=net21}
C {devices/lab_pin.sym} 14764 5410 1 0 {name=l2835 lab=_0631_}
C {devices/lab_pin.sym} 14844 5350 0 1 {name=l2836 lab=_0094_}
C {devices/lab_pin.sym} 15304 5330 0 0 {name=l2837 lab=net301}
C {devices/lab_pin.sym} 15304 5370 0 0 {name=l2838 lab=net22}
C {devices/lab_pin.sym} 15304 5410 1 0 {name=l2839 lab=_0631_}
C {devices/lab_pin.sym} 15384 5350 0 1 {name=l2840 lab=_0095_}
C {devices/lab_pin.sym} 15844 5330 0 0 {name=l2841 lab=net177}
C {devices/lab_pin.sym} 15844 5370 0 0 {name=l2842 lab=net23}
C {devices/lab_pin.sym} 15844 5410 1 0 {name=l2843 lab=_0631_}
C {devices/lab_pin.sym} 15924 5350 0 1 {name=l2844 lab=_0096_}
C {devices/lab_pin.sym} 16384 5330 0 0 {name=l2845 lab=net296}
C {devices/lab_pin.sym} 16384 5370 0 0 {name=l2846 lab=net24}
C {devices/lab_pin.sym} 16384 5410 1 0 {name=l2847 lab=_0631_}
C {devices/lab_pin.sym} 16464 5350 0 1 {name=l2848 lab=_0097_}
C {devices/lab_pin.sym} 16924 5330 0 0 {name=l2849 lab=net157}
C {devices/lab_pin.sym} 16924 5370 0 0 {name=l2850 lab=net25}
C {devices/lab_pin.sym} 16924 5410 1 0 {name=l2851 lab=_0631_}
C {devices/lab_pin.sym} 17004 5350 0 1 {name=l2852 lab=_0098_}
C {devices/lab_pin.sym} 17464 5330 0 0 {name=l2853 lab=net230}
C {devices/lab_pin.sym} 17464 5370 0 0 {name=l2854 lab=net26}
C {devices/lab_pin.sym} 17464 5410 1 0 {name=l2855 lab=_0631_}
C {devices/lab_pin.sym} 17544 5350 0 1 {name=l2856 lab=_0099_}
C {devices/lab_pin.sym} 18004 5330 0 0 {name=l2857 lab=net134}
C {devices/lab_pin.sym} 18004 5370 0 0 {name=l2858 lab=net115}
C {devices/lab_pin.sym} 18004 5410 1 0 {name=l2859 lab=_0632_}
C {devices/lab_pin.sym} 18084 5350 0 1 {name=l2860 lab=_0100_}
C {devices/lab_pin.sym} 18544 5330 0 0 {name=l2861 lab=net190}
C {devices/lab_pin.sym} 18544 5370 0 0 {name=l2862 lab=net114}
C {devices/lab_pin.sym} 18544 5410 1 0 {name=l2863 lab=_0632_}
C {devices/lab_pin.sym} 18624 5350 0 1 {name=l2864 lab=_0101_}
C {devices/lab_pin.sym} 184 5630 0 0 {name=l2865 lab=net135}
C {devices/lab_pin.sym} 184 5670 0 0 {name=l2866 lab=net21}
C {devices/lab_pin.sym} 184 5710 1 0 {name=l2867 lab=_0632_}
C {devices/lab_pin.sym} 264 5650 0 1 {name=l2868 lab=_0102_}
C {devices/lab_pin.sym} 724 5630 0 0 {name=l2869 lab=net176}
C {devices/lab_pin.sym} 724 5670 0 0 {name=l2870 lab=net22}
C {devices/lab_pin.sym} 724 5710 1 0 {name=l2871 lab=_0632_}
C {devices/lab_pin.sym} 804 5650 0 1 {name=l2872 lab=_0103_}
C {devices/lab_pin.sym} 1264 5630 0 0 {name=l2873 lab=net163}
C {devices/lab_pin.sym} 1264 5670 0 0 {name=l2874 lab=net23}
C {devices/lab_pin.sym} 1264 5710 1 0 {name=l2875 lab=_0632_}
C {devices/lab_pin.sym} 1344 5650 0 1 {name=l2876 lab=_0104_}
C {devices/lab_pin.sym} 1804 5630 0 0 {name=l2877 lab=net155}
C {devices/lab_pin.sym} 1804 5670 0 0 {name=l2878 lab=net24}
C {devices/lab_pin.sym} 1804 5710 1 0 {name=l2879 lab=_0632_}
C {devices/lab_pin.sym} 1884 5650 0 1 {name=l2880 lab=_0105_}
C {devices/lab_pin.sym} 2344 5630 0 0 {name=l2881 lab=net167}
C {devices/lab_pin.sym} 2344 5670 0 0 {name=l2882 lab=net25}
C {devices/lab_pin.sym} 2344 5710 1 0 {name=l2883 lab=_0632_}
C {devices/lab_pin.sym} 2424 5650 0 1 {name=l2884 lab=_0106_}
C {devices/lab_pin.sym} 2884 5630 0 0 {name=l2885 lab=net225}
C {devices/lab_pin.sym} 2884 5670 0 0 {name=l2886 lab=net26}
C {devices/lab_pin.sym} 2884 5710 1 0 {name=l2887 lab=_0632_}
C {devices/lab_pin.sym} 2964 5650 0 1 {name=l2888 lab=_0107_}
C {devices/lab_pin.sym} 3424 5630 0 0 {name=l2889 lab=net194}
C {devices/lab_pin.sym} 3424 5670 0 0 {name=l2890 lab=net115}
C {devices/lab_pin.sym} 3424 5710 1 0 {name=l2891 lab=_0633_}
C {devices/lab_pin.sym} 3504 5650 0 1 {name=l2892 lab=_0108_}
C {devices/lab_pin.sym} 3964 5630 0 0 {name=l2893 lab=net159}
C {devices/lab_pin.sym} 3964 5670 0 0 {name=l2894 lab=net114}
C {devices/lab_pin.sym} 3964 5710 1 0 {name=l2895 lab=_0633_}
C {devices/lab_pin.sym} 4044 5650 0 1 {name=l2896 lab=_0109_}
C {devices/lab_pin.sym} 4504 5630 0 0 {name=l2897 lab=net148}
C {devices/lab_pin.sym} 4504 5670 0 0 {name=l2898 lab=net21}
C {devices/lab_pin.sym} 4504 5710 1 0 {name=l2899 lab=_0633_}
C {devices/lab_pin.sym} 4584 5650 0 1 {name=l2900 lab=_0110_}
C {devices/lab_pin.sym} 5044 5630 0 0 {name=l2901 lab=net191}
C {devices/lab_pin.sym} 5044 5670 0 0 {name=l2902 lab=net22}
C {devices/lab_pin.sym} 5044 5710 1 0 {name=l2903 lab=_0633_}
C {devices/lab_pin.sym} 5124 5650 0 1 {name=l2904 lab=_0111_}
C {devices/lab_pin.sym} 5584 5630 0 0 {name=l2905 lab=net178}
C {devices/lab_pin.sym} 5584 5670 0 0 {name=l2906 lab=net23}
C {devices/lab_pin.sym} 5584 5710 1 0 {name=l2907 lab=_0633_}
C {devices/lab_pin.sym} 5664 5650 0 1 {name=l2908 lab=_0112_}
C {devices/lab_pin.sym} 6124 5630 0 0 {name=l2909 lab=net206}
C {devices/lab_pin.sym} 6124 5670 0 0 {name=l2910 lab=net24}
C {devices/lab_pin.sym} 6124 5710 1 0 {name=l2911 lab=_0633_}
C {devices/lab_pin.sym} 6204 5650 0 1 {name=l2912 lab=_0113_}
C {devices/lab_pin.sym} 6664 5630 0 0 {name=l2913 lab=net292}
C {devices/lab_pin.sym} 6664 5670 0 0 {name=l2914 lab=net25}
C {devices/lab_pin.sym} 6664 5710 1 0 {name=l2915 lab=_0633_}
C {devices/lab_pin.sym} 6744 5650 0 1 {name=l2916 lab=_0114_}
C {devices/lab_pin.sym} 7204 5630 0 0 {name=l2917 lab=net161}
C {devices/lab_pin.sym} 7204 5670 0 0 {name=l2918 lab=net26}
C {devices/lab_pin.sym} 7204 5710 1 0 {name=l2919 lab=_0633_}
C {devices/lab_pin.sym} 7284 5650 0 1 {name=l2920 lab=_0115_}
C {devices/lab_pin.sym} 7744 5630 0 0 {name=l2921 lab=net115}
C {devices/lab_pin.sym} 7744 5670 0 0 {name=l2922 lab=net180}
C {devices/lab_pin.sym} 7744 5710 1 0 {name=l2923 lab=_0634_}
C {devices/lab_pin.sym} 7824 5650 0 1 {name=l2924 lab=_0116_}
C {devices/lab_pin.sym} 8284 5630 0 0 {name=l2925 lab=net114}
C {devices/lab_pin.sym} 8284 5670 0 0 {name=l2926 lab=net208}
C {devices/lab_pin.sym} 8284 5710 1 0 {name=l2927 lab=_0634_}
C {devices/lab_pin.sym} 8364 5650 0 1 {name=l2928 lab=_0117_}
C {devices/lab_pin.sym} 8824 5630 0 0 {name=l2929 lab=net21}
C {devices/lab_pin.sym} 8824 5670 0 0 {name=l2930 lab=net179}
C {devices/lab_pin.sym} 8824 5710 1 0 {name=l2931 lab=_0634_}
C {devices/lab_pin.sym} 8904 5650 0 1 {name=l2932 lab=_0118_}
C {devices/lab_pin.sym} 9364 5630 0 0 {name=l2933 lab=net22}
C {devices/lab_pin.sym} 9364 5670 0 0 {name=l2934 lab=net211}
C {devices/lab_pin.sym} 9364 5710 1 0 {name=l2935 lab=_0634_}
C {devices/lab_pin.sym} 9444 5650 0 1 {name=l2936 lab=_0119_}
C {devices/lab_pin.sym} 9904 5630 0 0 {name=l2937 lab=net23}
C {devices/lab_pin.sym} 9904 5670 0 0 {name=l2938 lab=net226}
C {devices/lab_pin.sym} 9904 5710 1 0 {name=l2939 lab=_0634_}
C {devices/lab_pin.sym} 9984 5650 0 1 {name=l2940 lab=_0120_}
C {devices/lab_pin.sym} 10444 5630 0 0 {name=l2941 lab=net24}
C {devices/lab_pin.sym} 10444 5670 0 0 {name=l2942 lab=net181}
C {devices/lab_pin.sym} 10444 5710 1 0 {name=l2943 lab=_0634_}
C {devices/lab_pin.sym} 10524 5650 0 1 {name=l2944 lab=_0121_}
C {devices/lab_pin.sym} 10984 5630 0 0 {name=l2945 lab=net25}
C {devices/lab_pin.sym} 10984 5670 0 0 {name=l2946 lab=net173}
C {devices/lab_pin.sym} 10984 5710 1 0 {name=l2947 lab=_0634_}
C {devices/lab_pin.sym} 11064 5650 0 1 {name=l2948 lab=_0122_}
C {devices/lab_pin.sym} 11524 5630 0 0 {name=l2949 lab=net26}
C {devices/lab_pin.sym} 11524 5670 0 0 {name=l2950 lab=net255}
C {devices/lab_pin.sym} 11524 5710 1 0 {name=l2951 lab=_0634_}
C {devices/lab_pin.sym} 11604 5650 0 1 {name=l2952 lab=_0123_}
C {devices/lab_pin.sym} 12064 5630 0 0 {name=l2953 lab=net166}
C {devices/lab_pin.sym} 12064 5670 0 0 {name=l2954 lab=net115}
C {devices/lab_pin.sym} 12064 5710 1 0 {name=l2955 lab=_0635_}
C {devices/lab_pin.sym} 12144 5650 0 1 {name=l2956 lab=_0124_}
C {devices/lab_pin.sym} 12604 5630 0 0 {name=l2957 lab=net189}
C {devices/lab_pin.sym} 12604 5670 0 0 {name=l2958 lab=net114}
C {devices/lab_pin.sym} 12604 5710 1 0 {name=l2959 lab=_0635_}
C {devices/lab_pin.sym} 12684 5650 0 1 {name=l2960 lab=_0125_}
C {devices/lab_pin.sym} 13144 5630 0 0 {name=l2961 lab=net257}
C {devices/lab_pin.sym} 13144 5670 0 0 {name=l2962 lab=net21}
C {devices/lab_pin.sym} 13144 5710 1 0 {name=l2963 lab=_0635_}
C {devices/lab_pin.sym} 13224 5650 0 1 {name=l2964 lab=_0126_}
C {devices/lab_pin.sym} 13684 5630 0 0 {name=l2965 lab=net207}
C {devices/lab_pin.sym} 13684 5670 0 0 {name=l2966 lab=net22}
C {devices/lab_pin.sym} 13684 5710 1 0 {name=l2967 lab=_0635_}
C {devices/lab_pin.sym} 13764 5650 0 1 {name=l2968 lab=_0127_}
C {devices/lab_pin.sym} 14224 5630 0 0 {name=l2969 lab=net233}
C {devices/lab_pin.sym} 14224 5670 0 0 {name=l2970 lab=net23}
C {devices/lab_pin.sym} 14224 5710 1 0 {name=l2971 lab=_0635_}
C {devices/lab_pin.sym} 14304 5650 0 1 {name=l2972 lab=_0128_}
C {devices/lab_pin.sym} 14764 5630 0 0 {name=l2973 lab=net248}
C {devices/lab_pin.sym} 14764 5670 0 0 {name=l2974 lab=net24}
C {devices/lab_pin.sym} 14764 5710 1 0 {name=l2975 lab=_0635_}
C {devices/lab_pin.sym} 14844 5650 0 1 {name=l2976 lab=_0129_}
C {devices/lab_pin.sym} 15304 5630 0 0 {name=l2977 lab=net183}
C {devices/lab_pin.sym} 15304 5670 0 0 {name=l2978 lab=net25}
C {devices/lab_pin.sym} 15304 5710 1 0 {name=l2979 lab=_0635_}
C {devices/lab_pin.sym} 15384 5650 0 1 {name=l2980 lab=_0130_}
C {devices/lab_pin.sym} 15844 5630 0 0 {name=l2981 lab=net261}
C {devices/lab_pin.sym} 15844 5670 0 0 {name=l2982 lab=net26}
C {devices/lab_pin.sym} 15844 5710 1 0 {name=l2983 lab=_0635_}
C {devices/lab_pin.sym} 15924 5650 0 1 {name=l2984 lab=_0131_}
C {devices/lab_pin.sym} 16384 5630 0 0 {name=l2985 lab=net115}
C {devices/lab_pin.sym} 16384 5670 0 0 {name=l2986 lab=net221}
C {devices/lab_pin.sym} 16384 5710 1 0 {name=l2987 lab=net59}
C {devices/lab_pin.sym} 16464 5650 0 1 {name=l2988 lab=_0132_}
C {devices/lab_pin.sym} 16924 5630 0 0 {name=l2989 lab=net114}
C {devices/lab_pin.sym} 16924 5670 0 0 {name=l2990 lab=net160}
C {devices/lab_pin.sym} 16924 5710 1 0 {name=l2991 lab=net59}
C {devices/lab_pin.sym} 17004 5650 0 1 {name=l2992 lab=_0133_}
C {devices/lab_pin.sym} 17464 5630 0 0 {name=l2993 lab=net21}
C {devices/lab_pin.sym} 17464 5670 0 0 {name=l2994 lab=net147}
C {devices/lab_pin.sym} 17464 5710 1 0 {name=l2995 lab=net58}
C {devices/lab_pin.sym} 17544 5650 0 1 {name=l2996 lab=_0134_}
C {devices/lab_pin.sym} 18004 5630 0 0 {name=l2997 lab=net22}
C {devices/lab_pin.sym} 18004 5670 0 0 {name=l2998 lab=net239}
C {devices/lab_pin.sym} 18004 5710 1 0 {name=l2999 lab=net58}
C {devices/lab_pin.sym} 18084 5650 0 1 {name=l3000 lab=_0135_}
C {devices/lab_pin.sym} 18544 5630 0 0 {name=l3001 lab=net23}
C {devices/lab_pin.sym} 18544 5670 0 0 {name=l3002 lab=net218}
C {devices/lab_pin.sym} 18544 5710 1 0 {name=l3003 lab=net58}
C {devices/lab_pin.sym} 18624 5650 0 1 {name=l3004 lab=_0136_}
C {devices/lab_pin.sym} 184 5930 0 0 {name=l3005 lab=net24}
C {devices/lab_pin.sym} 184 5970 0 0 {name=l3006 lab=net156}
C {devices/lab_pin.sym} 184 6010 1 0 {name=l3007 lab=net58}
C {devices/lab_pin.sym} 264 5950 0 1 {name=l3008 lab=_0137_}
C {devices/lab_pin.sym} 724 5930 0 0 {name=l3009 lab=net25}
C {devices/lab_pin.sym} 724 5970 0 0 {name=l3010 lab=net228}
C {devices/lab_pin.sym} 724 6010 1 0 {name=l3011 lab=_0636_}
C {devices/lab_pin.sym} 804 5950 0 1 {name=l3012 lab=_0138_}
C {devices/lab_pin.sym} 1264 5930 0 0 {name=l3013 lab=net26}
C {devices/lab_pin.sym} 1264 5970 0 0 {name=l3014 lab=net236}
C {devices/lab_pin.sym} 1264 6010 1 0 {name=l3015 lab=net59}
C {devices/lab_pin.sym} 1344 5950 0 1 {name=l3016 lab=_0139_}
C {devices/lab_pin.sym} 1804 5930 0 0 {name=l3017 lab=net115}
C {devices/lab_pin.sym} 1804 5970 0 0 {name=l3018 lab=net229}
C {devices/lab_pin.sym} 1804 6010 1 0 {name=l3019 lab=net57}
C {devices/lab_pin.sym} 1884 5950 0 1 {name=l3020 lab=_0140_}
C {devices/lab_pin.sym} 2344 5930 0 0 {name=l3021 lab=net114}
C {devices/lab_pin.sym} 2344 5970 0 0 {name=l3022 lab=net264}
C {devices/lab_pin.sym} 2344 6010 1 0 {name=l3023 lab=net57}
C {devices/lab_pin.sym} 2424 5950 0 1 {name=l3024 lab=_0141_}
C {devices/lab_pin.sym} 2884 5930 0 0 {name=l3025 lab=net21}
C {devices/lab_pin.sym} 2884 5970 0 0 {name=l3026 lab=net241}
C {devices/lab_pin.sym} 2884 6010 1 0 {name=l3027 lab=net56}
C {devices/lab_pin.sym} 2964 5950 0 1 {name=l3028 lab=_0142_}
C {devices/lab_pin.sym} 3424 5930 0 0 {name=l3029 lab=net22}
C {devices/lab_pin.sym} 3424 5970 0 0 {name=l3030 lab=net299}
C {devices/lab_pin.sym} 3424 6010 1 0 {name=l3031 lab=net56}
C {devices/lab_pin.sym} 3504 5950 0 1 {name=l3032 lab=_0143_}
C {devices/lab_pin.sym} 3964 5930 0 0 {name=l3033 lab=net23}
C {devices/lab_pin.sym} 3964 5970 0 0 {name=l3034 lab=net256}
C {devices/lab_pin.sym} 3964 6010 1 0 {name=l3035 lab=net56}
C {devices/lab_pin.sym} 4044 5950 0 1 {name=l3036 lab=_0144_}
C {devices/lab_pin.sym} 4504 5930 0 0 {name=l3037 lab=net24}
C {devices/lab_pin.sym} 4504 5970 0 0 {name=l3038 lab=net289}
C {devices/lab_pin.sym} 4504 6010 1 0 {name=l3039 lab=net56}
C {devices/lab_pin.sym} 4584 5950 0 1 {name=l3040 lab=_0145_}
C {devices/lab_pin.sym} 5044 5930 0 0 {name=l3041 lab=net25}
C {devices/lab_pin.sym} 5044 5970 0 0 {name=l3042 lab=net222}
C {devices/lab_pin.sym} 5044 6010 1 0 {name=l3043 lab=_0637_}
C {devices/lab_pin.sym} 5124 5950 0 1 {name=l3044 lab=_0146_}
C {devices/lab_pin.sym} 5584 5930 0 0 {name=l3045 lab=net26}
C {devices/lab_pin.sym} 5584 5970 0 0 {name=l3046 lab=net231}
C {devices/lab_pin.sym} 5584 6010 1 0 {name=l3047 lab=net57}
C {devices/lab_pin.sym} 5664 5950 0 1 {name=l3048 lab=_0147_}
C {devices/lab_pin.sym} 6124 5930 0 0 {name=l3049 lab=_0639_}
C {devices/lab_pin.sym} 6124 5970 0 0 {name=l3050 lab=u_core_rxd_q_1_}
C {devices/lab_pin.sym} 6124 6010 1 0 {name=l3051 lab=u_core_rstate_3_}
C {devices/lab_pin.sym} 6204 5950 0 1 {name=l3052 lab=_0641_}
C {devices/lab_pin.sym} 6664 5930 0 0 {name=l3053 lab=_0643_}
C {devices/lab_pin.sym} 6664 5970 0 0 {name=l3054 lab=_0642_}
C {devices/lab_pin.sym} 6664 6010 1 0 {name=l3055 lab=u_core_rx_scnt_0_}
C {devices/lab_pin.sym} 6744 5950 0 1 {name=l3056 lab=_0148_}
C {devices/lab_pin.sym} 7204 5930 0 0 {name=l3057 lab=u_core_rx_byte_1_}
C {devices/lab_pin.sym} 7204 5970 0 0 {name=l3058 lab=u_core_rx_byte_0_}
C {devices/lab_pin.sym} 7204 6010 1 0 {name=l3059 lab=_0475_}
C {devices/lab_pin.sym} 7284 5950 0 1 {name=l3060 lab=_0155_}
C {devices/lab_pin.sym} 7744 5930 0 0 {name=l3061 lab=net335}
C {devices/lab_pin.sym} 7744 5970 0 0 {name=l3062 lab=u_core_rx_byte_1_}
C {devices/lab_pin.sym} 7744 6010 1 0 {name=l3063 lab=_0475_}
C {devices/lab_pin.sym} 7824 5950 0 1 {name=l3064 lab=_0156_}
C {devices/lab_pin.sym} 8284 5930 0 0 {name=l3065 lab=net348}
C {devices/lab_pin.sym} 8284 5970 0 0 {name=l3066 lab=u_core_rx_byte_2_}
C {devices/lab_pin.sym} 8284 6010 1 0 {name=l3067 lab=_0475_}
C {devices/lab_pin.sym} 8364 5950 0 1 {name=l3068 lab=_0157_}
C {devices/lab_pin.sym} 8824 5930 0 0 {name=l3069 lab=u_core_rx_byte_4_}
C {devices/lab_pin.sym} 8824 5970 0 0 {name=l3070 lab=u_core_rx_byte_3_}
C {devices/lab_pin.sym} 8824 6010 1 0 {name=l3071 lab=_0475_}
C {devices/lab_pin.sym} 8904 5950 0 1 {name=l3072 lab=_0158_}
C {devices/lab_pin.sym} 9364 5930 0 0 {name=l3073 lab=u_core_rx_byte_5_}
C {devices/lab_pin.sym} 9364 5970 0 0 {name=l3074 lab=u_core_rx_byte_4_}
C {devices/lab_pin.sym} 9364 6010 1 0 {name=l3075 lab=_0475_}
C {devices/lab_pin.sym} 9444 5950 0 1 {name=l3076 lab=_0159_}
C {devices/lab_pin.sym} 9904 5930 0 0 {name=l3077 lab=u_core_rx_byte_6_}
C {devices/lab_pin.sym} 9904 5970 0 0 {name=l3078 lab=u_core_rx_byte_5_}
C {devices/lab_pin.sym} 9904 6010 1 0 {name=l3079 lab=_0475_}
C {devices/lab_pin.sym} 9984 5950 0 1 {name=l3080 lab=_0160_}
C {devices/lab_pin.sym} 10444 5930 0 0 {name=l3081 lab=u_core_rx_byte_7_}
C {devices/lab_pin.sym} 10444 5970 0 0 {name=l3082 lab=u_core_rx_byte_6_}
C {devices/lab_pin.sym} 10444 6010 1 0 {name=l3083 lab=_0475_}
C {devices/lab_pin.sym} 10524 5950 0 1 {name=l3084 lab=_0161_}
C {devices/lab_pin.sym} 10984 5930 0 0 {name=l3085 lab=u_core_rxd_q_1_}
C {devices/lab_pin.sym} 10984 5970 0 0 {name=l3086 lab=u_core_rx_byte_7_}
C {devices/lab_pin.sym} 10984 6010 1 0 {name=l3087 lab=_0475_}
C {devices/lab_pin.sym} 11064 5950 0 1 {name=l3088 lab=_0162_}
C {devices/lab_pin.sym} 11524 5930 0 0 {name=l3089 lab=_0520_}
C {devices/lab_pin.sym} 11524 5970 0 0 {name=l3090 lab=_0655_}
C {devices/lab_pin.sym} 11524 6010 1 0 {name=l3091 lab=net337}
C {devices/lab_pin.sym} 11604 5950 0 1 {name=l3092 lab=_0163_}
C {devices/lab_pin.sym} 12064 5930 0 0 {name=l3093 lab=_0275_}
C {devices/lab_pin.sym} 12064 5970 0 0 {name=l3094 lab=net54}
C {devices/lab_pin.sym} 12064 6010 1 0 {name=l3095 lab=net346}
C {devices/lab_pin.sym} 12144 5950 0 1 {name=l3096 lab=_0179_}
C {devices/lab_pin.sym} 12604 5930 0 0 {name=l3097 lab=_0293_}
C {devices/lab_pin.sym} 12604 5970 0 0 {name=l3098 lab=net320}
C {devices/lab_pin.sym} 12604 6010 1 0 {name=l3099 lab=_0289_}
C {devices/lab_pin.sym} 12684 5950 0 1 {name=l3100 lab=_0188_}
C {devices/lab_pin.sym} 13144 5930 0 0 {name=l3101 lab=_0297_}
C {devices/lab_pin.sym} 13144 5970 0 0 {name=l3102 lab=net331}
C {devices/lab_pin.sym} 13144 6010 1 0 {name=l3103 lab=_0289_}
C {devices/lab_pin.sym} 13224 5950 0 1 {name=l3104 lab=_0189_}
C {devices/lab_pin.sym} 13684 5930 0 0 {name=l3105 lab=u_core_u_txf_count_1_}
C {devices/lab_pin.sym} 13684 5970 0 0 {name=l3106 lab=_0309_}
C {devices/lab_pin.sym} 13684 6010 1 0 {name=l3107 lab=_0306_}
C {devices/lab_pin.sym} 13764 5950 0 1 {name=l3108 lab=_0198_}
C {devices/lab_pin.sym} 14224 5930 0 0 {name=l3109 lab=u_core_u_txf_count_2_}
C {devices/lab_pin.sym} 14224 5970 0 0 {name=l3110 lab=_0312_}
C {devices/lab_pin.sym} 14224 6010 1 0 {name=l3111 lab=_0306_}
C {devices/lab_pin.sym} 14304 5950 0 1 {name=l3112 lab=_0199_}
C {devices/lab_pin.sym} 14764 5930 0 0 {name=l3113 lab=net115}
C {devices/lab_pin.sym} 14764 5970 0 0 {name=l3114 lab=tx_en}
C {devices/lab_pin.sym} 14764 6010 1 0 {name=l3115 lab=_0320_}
C {devices/lab_pin.sym} 14844 5950 0 1 {name=l3116 lab=_0207_}
C {devices/lab_pin.sym} 15304 5930 0 0 {name=l3117 lab=net114}
C {devices/lab_pin.sym} 15304 5970 0 0 {name=l3118 lab=net77}
C {devices/lab_pin.sym} 15304 6010 1 0 {name=l3119 lab=_0320_}
C {devices/lab_pin.sym} 15384 5950 0 1 {name=l3120 lab=_0208_}
C {devices/lab_pin.sym} 15844 5930 0 0 {name=l3121 lab=net115}
C {devices/lab_pin.sym} 15844 5970 0 0 {name=l3122 lab=net325}
C {devices/lab_pin.sym} 15844 6010 1 0 {name=l3123 lab=net63}
C {devices/lab_pin.sym} 15924 5950 0 1 {name=l3124 lab=_0209_}
C {devices/lab_pin.sym} 16384 5930 0 0 {name=l3125 lab=net114}
C {devices/lab_pin.sym} 16384 5970 0 0 {name=l3126 lab=baud_div_1_}
C {devices/lab_pin.sym} 16384 6010 1 0 {name=l3127 lab=net63}
C {devices/lab_pin.sym} 16464 5950 0 1 {name=l3128 lab=_0210_}
C {devices/lab_pin.sym} 16924 5930 0 0 {name=l3129 lab=net21}
C {devices/lab_pin.sym} 16924 5970 0 0 {name=l3130 lab=baud_div_2_}
C {devices/lab_pin.sym} 16924 6010 1 0 {name=l3131 lab=net64}
C {devices/lab_pin.sym} 17004 5950 0 1 {name=l3132 lab=_0211_}
C {devices/lab_pin.sym} 17464 5930 0 0 {name=l3133 lab=net22}
C {devices/lab_pin.sym} 17464 5970 0 0 {name=l3134 lab=baud_div_3_}
C {devices/lab_pin.sym} 17464 6010 1 0 {name=l3135 lab=net64}
C {devices/lab_pin.sym} 17544 5950 0 1 {name=l3136 lab=_0212_}
C {devices/lab_pin.sym} 18004 5930 0 0 {name=l3137 lab=net23}
C {devices/lab_pin.sym} 18004 5970 0 0 {name=l3138 lab=baud_div_4_}
C {devices/lab_pin.sym} 18004 6010 1 0 {name=l3139 lab=net63}
C {devices/lab_pin.sym} 18084 5950 0 1 {name=l3140 lab=_0213_}
C {devices/lab_pin.sym} 18544 5930 0 0 {name=l3141 lab=net24}
C {devices/lab_pin.sym} 18544 5970 0 0 {name=l3142 lab=baud_div_5_}
C {devices/lab_pin.sym} 18544 6010 1 0 {name=l3143 lab=net64}
C {devices/lab_pin.sym} 18624 5950 0 1 {name=l3144 lab=_0214_}
C {devices/lab_pin.sym} 184 6230 0 0 {name=l3145 lab=net25}
C {devices/lab_pin.sym} 184 6270 0 0 {name=l3146 lab=baud_div_6_}
C {devices/lab_pin.sym} 184 6310 1 0 {name=l3147 lab=net64}
C {devices/lab_pin.sym} 264 6250 0 1 {name=l3148 lab=_0215_}
C {devices/lab_pin.sym} 724 6230 0 0 {name=l3149 lab=net26}
C {devices/lab_pin.sym} 724 6270 0 0 {name=l3150 lab=baud_div_7_}
C {devices/lab_pin.sym} 724 6310 1 0 {name=l3151 lab=net63}
C {devices/lab_pin.sym} 804 6250 0 1 {name=l3152 lab=_0216_}
C {devices/lab_pin.sym} 1264 6230 0 0 {name=l3153 lab=net27}
C {devices/lab_pin.sym} 1264 6270 0 0 {name=l3154 lab=baud_div_8_}
C {devices/lab_pin.sym} 1264 6310 1 0 {name=l3155 lab=net63}
C {devices/lab_pin.sym} 1344 6250 0 1 {name=l3156 lab=_0217_}
C {devices/lab_pin.sym} 1804 6230 0 0 {name=l3157 lab=net28}
C {devices/lab_pin.sym} 1804 6270 0 0 {name=l3158 lab=net343}
C {devices/lab_pin.sym} 1804 6310 1 0 {name=l3159 lab=net63}
C {devices/lab_pin.sym} 1884 6250 0 1 {name=l3160 lab=_0218_}
C {devices/lab_pin.sym} 2344 6230 0 0 {name=l3161 lab=net14}
C {devices/lab_pin.sym} 2344 6270 0 0 {name=l3162 lab=baud_div_10_}
C {devices/lab_pin.sym} 2344 6310 1 0 {name=l3163 lab=net63}
C {devices/lab_pin.sym} 2424 6250 0 1 {name=l3164 lab=_0219_}
C {devices/lab_pin.sym} 2884 6230 0 0 {name=l3165 lab=net15}
C {devices/lab_pin.sym} 2884 6270 0 0 {name=l3166 lab=baud_div_11_}
C {devices/lab_pin.sym} 2884 6310 1 0 {name=l3167 lab=net63}
C {devices/lab_pin.sym} 2964 6250 0 1 {name=l3168 lab=_0220_}
C {devices/lab_pin.sym} 3424 6230 0 0 {name=l3169 lab=net16}
C {devices/lab_pin.sym} 3424 6270 0 0 {name=l3170 lab=baud_div_12_}
C {devices/lab_pin.sym} 3424 6310 1 0 {name=l3171 lab=net63}
C {devices/lab_pin.sym} 3504 6250 0 1 {name=l3172 lab=_0221_}
C {devices/lab_pin.sym} 3964 6230 0 0 {name=l3173 lab=net17}
C {devices/lab_pin.sym} 3964 6270 0 0 {name=l3174 lab=baud_div_13_}
C {devices/lab_pin.sym} 3964 6310 1 0 {name=l3175 lab=net63}
C {devices/lab_pin.sym} 4044 6250 0 1 {name=l3176 lab=_0222_}
C {devices/lab_pin.sym} 4504 6230 0 0 {name=l3177 lab=net18}
C {devices/lab_pin.sym} 4504 6270 0 0 {name=l3178 lab=baud_div_14_}
C {devices/lab_pin.sym} 4504 6310 1 0 {name=l3179 lab=net64}
C {devices/lab_pin.sym} 4584 6250 0 1 {name=l3180 lab=_0223_}
C {devices/lab_pin.sym} 5044 6230 0 0 {name=l3181 lab=net19}
C {devices/lab_pin.sym} 5044 6270 0 0 {name=l3182 lab=baud_div_15_}
C {devices/lab_pin.sym} 5044 6310 1 0 {name=l3183 lab=net64}
C {devices/lab_pin.sym} 5124 6250 0 1 {name=l3184 lab=_0224_}
C {devices/lab_pin.sym} 5584 6230 0 0 {name=l3185 lab=net307}
C {devices/lab_pin.sym} 5584 6270 0 0 {name=l3186 lab=net13}
C {devices/lab_pin.sym} 5584 6310 1 0 {name=l3187 lab=_0323_}
C {devices/lab_pin.sym} 5664 6250 0 1 {name=l3188 lab=_0225_}
C {devices/lab_pin.sym} 6124 6230 0 0 {name=l3189 lab=net316}
C {devices/lab_pin.sym} 6124 6270 0 0 {name=l3190 lab=net20}
C {devices/lab_pin.sym} 6124 6310 1 0 {name=l3191 lab=_0323_}
C {devices/lab_pin.sym} 6204 6250 0 1 {name=l3192 lab=_0226_}
C {devices/lab_pin.sym} 6664 6230 0 0 {name=l3193 lab=net309}
C {devices/lab_pin.sym} 6664 6270 0 0 {name=l3194 lab=net21}
C {devices/lab_pin.sym} 6664 6310 1 0 {name=l3195 lab=_0323_}
C {devices/lab_pin.sym} 6744 6250 0 1 {name=l3196 lab=_0227_}
C {devices/lab_pin.sym} 7204 6230 0 0 {name=l3197 lab=u_core_u_txf_mem_6__0_}
C {devices/lab_pin.sym} 7204 6270 0 0 {name=l3198 lab=u_core_u_txf_mem_7__0_}
C {devices/lab_pin.sym} 7204 6310 1 0 {name=l3199 lab=net79}
C {devices/lab_pin.sym} 7284 6250 0 1 {name=l3200 lab=_0325_}
C {devices/lab_pin.sym} 7744 6230 0 0 {name=l3201 lab=u_core_u_txf_mem_4__0_}
C {devices/lab_pin.sym} 7744 6270 0 0 {name=l3202 lab=u_core_u_txf_mem_5__0_}
C {devices/lab_pin.sym} 7744 6310 1 0 {name=l3203 lab=net79}
C {devices/lab_pin.sym} 7824 6250 0 1 {name=l3204 lab=_0326_}
C {devices/lab_pin.sym} 8284 6230 0 0 {name=l3205 lab=u_core_u_txf_mem_2__0_}
C {devices/lab_pin.sym} 8284 6270 0 0 {name=l3206 lab=u_core_u_txf_mem_3__0_}
C {devices/lab_pin.sym} 8284 6310 1 0 {name=l3207 lab=net79}
C {devices/lab_pin.sym} 8364 6250 0 1 {name=l3208 lab=_0327_}
C {devices/lab_pin.sym} 8824 6230 0 0 {name=l3209 lab=u_core_u_txf_mem_0__0_}
C {devices/lab_pin.sym} 8824 6270 0 0 {name=l3210 lab=u_core_u_txf_mem_1__0_}
C {devices/lab_pin.sym} 8824 6310 1 0 {name=l3211 lab=net79}
C {devices/lab_pin.sym} 8904 6250 0 1 {name=l3212 lab=_0328_}
C {devices/lab_pin.sym} 9364 6230 0 0 {name=l3213 lab=u_core_tx_sr_2_}
C {devices/lab_pin.sym} 9364 6270 0 0 {name=l3214 lab=_0329_}
C {devices/lab_pin.sym} 9364 6310 1 0 {name=l3215 lab=net76}
C {devices/lab_pin.sym} 9444 6250 0 1 {name=l3216 lab=_0330_}
C {devices/lab_pin.sym} 9904 6230 0 0 {name=l3217 lab=_0330_}
C {devices/lab_pin.sym} 9904 6270 0 0 {name=l3218 lab=u_core_tx_sr_1_}
C {devices/lab_pin.sym} 9904 6310 1 0 {name=l3219 lab=net53}
C {devices/lab_pin.sym} 9984 6250 0 1 {name=l3220 lab=_0229_}
C {devices/lab_pin.sym} 10444 6230 0 0 {name=l3221 lab=u_core_u_txf_mem_6__1_}
C {devices/lab_pin.sym} 10444 6270 0 0 {name=l3222 lab=u_core_u_txf_mem_7__1_}
C {devices/lab_pin.sym} 10444 6310 1 0 {name=l3223 lab=net79}
C {devices/lab_pin.sym} 10524 6250 0 1 {name=l3224 lab=_0331_}
C {devices/lab_pin.sym} 10984 6230 0 0 {name=l3225 lab=u_core_u_txf_mem_4__1_}
C {devices/lab_pin.sym} 10984 6270 0 0 {name=l3226 lab=u_core_u_txf_mem_5__1_}
C {devices/lab_pin.sym} 10984 6310 1 0 {name=l3227 lab=net79}
C {devices/lab_pin.sym} 11064 6250 0 1 {name=l3228 lab=_0332_}
C {devices/lab_pin.sym} 11524 6230 0 0 {name=l3229 lab=u_core_u_txf_mem_2__1_}
C {devices/lab_pin.sym} 11524 6270 0 0 {name=l3230 lab=u_core_u_txf_mem_3__1_}
C {devices/lab_pin.sym} 11524 6310 1 0 {name=l3231 lab=net80}
C {devices/lab_pin.sym} 11604 6250 0 1 {name=l3232 lab=_0333_}
C {devices/lab_pin.sym} 12064 6230 0 0 {name=l3233 lab=u_core_u_txf_mem_0__1_}
C {devices/lab_pin.sym} 12064 6270 0 0 {name=l3234 lab=u_core_u_txf_mem_1__1_}
C {devices/lab_pin.sym} 12064 6310 1 0 {name=l3235 lab=net80}
C {devices/lab_pin.sym} 12144 6250 0 1 {name=l3236 lab=_0334_}
C {devices/lab_pin.sym} 12604 6230 0 0 {name=l3237 lab=u_core_tx_sr_3_}
C {devices/lab_pin.sym} 12604 6270 0 0 {name=l3238 lab=_0335_}
C {devices/lab_pin.sym} 12604 6310 1 0 {name=l3239 lab=net76}
C {devices/lab_pin.sym} 12684 6250 0 1 {name=l3240 lab=_0336_}
C {devices/lab_pin.sym} 13144 6230 0 0 {name=l3241 lab=_0336_}
C {devices/lab_pin.sym} 13144 6270 0 0 {name=l3242 lab=u_core_tx_sr_2_}
C {devices/lab_pin.sym} 13144 6310 1 0 {name=l3243 lab=net53}
C {devices/lab_pin.sym} 13224 6250 0 1 {name=l3244 lab=_0230_}
C {devices/lab_pin.sym} 13684 6230 0 0 {name=l3245 lab=u_core_u_txf_mem_6__2_}
C {devices/lab_pin.sym} 13684 6270 0 0 {name=l3246 lab=u_core_u_txf_mem_7__2_}
C {devices/lab_pin.sym} 13684 6310 1 0 {name=l3247 lab=net81}
C {devices/lab_pin.sym} 13764 6250 0 1 {name=l3248 lab=_0337_}
C {devices/lab_pin.sym} 14224 6230 0 0 {name=l3249 lab=u_core_u_txf_mem_4__2_}
C {devices/lab_pin.sym} 14224 6270 0 0 {name=l3250 lab=u_core_u_txf_mem_5__2_}
C {devices/lab_pin.sym} 14224 6310 1 0 {name=l3251 lab=net81}
C {devices/lab_pin.sym} 14304 6250 0 1 {name=l3252 lab=_0338_}
C {devices/lab_pin.sym} 14764 6230 0 0 {name=l3253 lab=u_core_u_txf_mem_2__2_}
C {devices/lab_pin.sym} 14764 6270 0 0 {name=l3254 lab=u_core_u_txf_mem_3__2_}
C {devices/lab_pin.sym} 14764 6310 1 0 {name=l3255 lab=net82}
C {devices/lab_pin.sym} 14844 6250 0 1 {name=l3256 lab=_0339_}
C {devices/lab_pin.sym} 15304 6230 0 0 {name=l3257 lab=u_core_u_txf_mem_0__2_}
C {devices/lab_pin.sym} 15304 6270 0 0 {name=l3258 lab=u_core_u_txf_mem_1__2_}
C {devices/lab_pin.sym} 15304 6310 1 0 {name=l3259 lab=net82}
C {devices/lab_pin.sym} 15384 6250 0 1 {name=l3260 lab=_0340_}
C {devices/lab_pin.sym} 15844 6230 0 0 {name=l3261 lab=u_core_tx_sr_4_}
C {devices/lab_pin.sym} 15844 6270 0 0 {name=l3262 lab=_0341_}
C {devices/lab_pin.sym} 15844 6310 1 0 {name=l3263 lab=net76}
C {devices/lab_pin.sym} 15924 6250 0 1 {name=l3264 lab=_0342_}
C {devices/lab_pin.sym} 16384 6230 0 0 {name=l3265 lab=_0342_}
C {devices/lab_pin.sym} 16384 6270 0 0 {name=l3266 lab=u_core_tx_sr_3_}
C {devices/lab_pin.sym} 16384 6310 1 0 {name=l3267 lab=net53}
C {devices/lab_pin.sym} 16464 6250 0 1 {name=l3268 lab=_0231_}
C {devices/lab_pin.sym} 16924 6230 0 0 {name=l3269 lab=u_core_u_txf_mem_2__3_}
C {devices/lab_pin.sym} 16924 6270 0 0 {name=l3270 lab=u_core_u_txf_mem_3__3_}
C {devices/lab_pin.sym} 16924 6310 1 0 {name=l3271 lab=net82}
C {devices/lab_pin.sym} 17004 6250 0 1 {name=l3272 lab=_0343_}
C {devices/lab_pin.sym} 17464 6230 0 0 {name=l3273 lab=u_core_u_txf_mem_0__3_}
C {devices/lab_pin.sym} 17464 6270 0 0 {name=l3274 lab=u_core_u_txf_mem_1__3_}
C {devices/lab_pin.sym} 17464 6310 1 0 {name=l3275 lab=net82}
C {devices/lab_pin.sym} 17544 6250 0 1 {name=l3276 lab=_0344_}
C {devices/lab_pin.sym} 18004 6230 0 0 {name=l3277 lab=u_core_u_txf_mem_4__3_}
C {devices/lab_pin.sym} 18004 6270 0 0 {name=l3278 lab=u_core_u_txf_mem_5__3_}
C {devices/lab_pin.sym} 18004 6310 1 0 {name=l3279 lab=net81}
C {devices/lab_pin.sym} 18084 6250 0 1 {name=l3280 lab=_0345_}
C {devices/lab_pin.sym} 18544 6230 0 0 {name=l3281 lab=u_core_u_txf_mem_6__3_}
C {devices/lab_pin.sym} 18544 6270 0 0 {name=l3282 lab=u_core_u_txf_mem_7__3_}
C {devices/lab_pin.sym} 18544 6310 1 0 {name=l3283 lab=net81}
C {devices/lab_pin.sym} 18624 6250 0 1 {name=l3284 lab=_0346_}
C {devices/lab_pin.sym} 184 6530 0 0 {name=l3285 lab=u_core_tx_sr_5_}
C {devices/lab_pin.sym} 184 6570 0 0 {name=l3286 lab=_0347_}
C {devices/lab_pin.sym} 184 6610 1 0 {name=l3287 lab=net76}
C {devices/lab_pin.sym} 264 6550 0 1 {name=l3288 lab=_0348_}
C {devices/lab_pin.sym} 724 6530 0 0 {name=l3289 lab=_0348_}
C {devices/lab_pin.sym} 724 6570 0 0 {name=l3290 lab=u_core_tx_sr_4_}
C {devices/lab_pin.sym} 724 6610 1 0 {name=l3291 lab=net52}
C {devices/lab_pin.sym} 804 6550 0 1 {name=l3292 lab=_0232_}
C {devices/lab_pin.sym} 1264 6530 0 0 {name=l3293 lab=u_core_u_txf_mem_6__4_}
C {devices/lab_pin.sym} 1264 6570 0 0 {name=l3294 lab=u_core_u_txf_mem_7__4_}
C {devices/lab_pin.sym} 1264 6610 1 0 {name=l3295 lab=net81}
C {devices/lab_pin.sym} 1344 6550 0 1 {name=l3296 lab=_0349_}
C {devices/lab_pin.sym} 1804 6530 0 0 {name=l3297 lab=u_core_u_txf_mem_4__4_}
C {devices/lab_pin.sym} 1804 6570 0 0 {name=l3298 lab=u_core_u_txf_mem_5__4_}
C {devices/lab_pin.sym} 1804 6610 1 0 {name=l3299 lab=net81}
C {devices/lab_pin.sym} 1884 6550 0 1 {name=l3300 lab=_0350_}
C {devices/lab_pin.sym} 2344 6530 0 0 {name=l3301 lab=u_core_u_txf_mem_2__4_}
C {devices/lab_pin.sym} 2344 6570 0 0 {name=l3302 lab=u_core_u_txf_mem_3__4_}
C {devices/lab_pin.sym} 2344 6610 1 0 {name=l3303 lab=net82}
C {devices/lab_pin.sym} 2424 6550 0 1 {name=l3304 lab=_0351_}
C {devices/lab_pin.sym} 2884 6530 0 0 {name=l3305 lab=u_core_u_txf_mem_0__4_}
C {devices/lab_pin.sym} 2884 6570 0 0 {name=l3306 lab=u_core_u_txf_mem_1__4_}
C {devices/lab_pin.sym} 2884 6610 1 0 {name=l3307 lab=net82}
C {devices/lab_pin.sym} 2964 6550 0 1 {name=l3308 lab=_0352_}
C {devices/lab_pin.sym} 3424 6530 0 0 {name=l3309 lab=u_core_tx_sr_6_}
C {devices/lab_pin.sym} 3424 6570 0 0 {name=l3310 lab=_0353_}
C {devices/lab_pin.sym} 3424 6610 1 0 {name=l3311 lab=net76}
C {devices/lab_pin.sym} 3504 6550 0 1 {name=l3312 lab=_0354_}
C {devices/lab_pin.sym} 3964 6530 0 0 {name=l3313 lab=_0354_}
C {devices/lab_pin.sym} 3964 6570 0 0 {name=l3314 lab=u_core_tx_sr_5_}
C {devices/lab_pin.sym} 3964 6610 1 0 {name=l3315 lab=net52}
C {devices/lab_pin.sym} 4044 6550 0 1 {name=l3316 lab=_0233_}
C {devices/lab_pin.sym} 4504 6530 0 0 {name=l3317 lab=u_core_u_txf_mem_2__5_}
C {devices/lab_pin.sym} 4504 6570 0 0 {name=l3318 lab=u_core_u_txf_mem_3__5_}
C {devices/lab_pin.sym} 4504 6610 1 0 {name=l3319 lab=net81}
C {devices/lab_pin.sym} 4584 6550 0 1 {name=l3320 lab=_0355_}
C {devices/lab_pin.sym} 5044 6530 0 0 {name=l3321 lab=u_core_u_txf_mem_0__5_}
C {devices/lab_pin.sym} 5044 6570 0 0 {name=l3322 lab=u_core_u_txf_mem_1__5_}
C {devices/lab_pin.sym} 5044 6610 1 0 {name=l3323 lab=net82}
C {devices/lab_pin.sym} 5124 6550 0 1 {name=l3324 lab=_0356_}
C {devices/lab_pin.sym} 5584 6530 0 0 {name=l3325 lab=u_core_u_txf_mem_4__5_}
C {devices/lab_pin.sym} 5584 6570 0 0 {name=l3326 lab=u_core_u_txf_mem_5__5_}
C {devices/lab_pin.sym} 5584 6610 1 0 {name=l3327 lab=net81}
C {devices/lab_pin.sym} 5664 6550 0 1 {name=l3328 lab=_0357_}
C {devices/lab_pin.sym} 6124 6530 0 0 {name=l3329 lab=u_core_u_txf_mem_6__5_}
C {devices/lab_pin.sym} 6124 6570 0 0 {name=l3330 lab=u_core_u_txf_mem_7__5_}
C {devices/lab_pin.sym} 6124 6610 1 0 {name=l3331 lab=net81}
C {devices/lab_pin.sym} 6204 6550 0 1 {name=l3332 lab=_0358_}
C {devices/lab_pin.sym} 6664 6530 0 0 {name=l3333 lab=u_core_tx_sr_7_}
C {devices/lab_pin.sym} 6664 6570 0 0 {name=l3334 lab=_0359_}
C {devices/lab_pin.sym} 6664 6610 1 0 {name=l3335 lab=_0372_}
C {devices/lab_pin.sym} 6744 6550 0 1 {name=l3336 lab=_0360_}
C {devices/lab_pin.sym} 7204 6530 0 0 {name=l3337 lab=_0360_}
C {devices/lab_pin.sym} 7204 6570 0 0 {name=l3338 lab=u_core_tx_sr_6_}
C {devices/lab_pin.sym} 7204 6610 1 0 {name=l3339 lab=net52}
C {devices/lab_pin.sym} 7284 6550 0 1 {name=l3340 lab=_0234_}
C {devices/lab_pin.sym} 7744 6530 0 0 {name=l3341 lab=u_core_u_txf_mem_6__6_}
C {devices/lab_pin.sym} 7744 6570 0 0 {name=l3342 lab=u_core_u_txf_mem_7__6_}
C {devices/lab_pin.sym} 7744 6610 1 0 {name=l3343 lab=net79}
C {devices/lab_pin.sym} 7824 6550 0 1 {name=l3344 lab=_0361_}
C {devices/lab_pin.sym} 8284 6530 0 0 {name=l3345 lab=u_core_u_txf_mem_4__6_}
C {devices/lab_pin.sym} 8284 6570 0 0 {name=l3346 lab=u_core_u_txf_mem_5__6_}
C {devices/lab_pin.sym} 8284 6610 1 0 {name=l3347 lab=net79}
C {devices/lab_pin.sym} 8364 6550 0 1 {name=l3348 lab=_0362_}
C {devices/lab_pin.sym} 8824 6530 0 0 {name=l3349 lab=u_core_u_txf_mem_2__6_}
C {devices/lab_pin.sym} 8824 6570 0 0 {name=l3350 lab=u_core_u_txf_mem_3__6_}
C {devices/lab_pin.sym} 8824 6610 1 0 {name=l3351 lab=net80}
C {devices/lab_pin.sym} 8904 6550 0 1 {name=l3352 lab=_0363_}
C {devices/lab_pin.sym} 9364 6530 0 0 {name=l3353 lab=u_core_u_txf_mem_0__6_}
C {devices/lab_pin.sym} 9364 6570 0 0 {name=l3354 lab=u_core_u_txf_mem_1__6_}
C {devices/lab_pin.sym} 9364 6610 1 0 {name=l3355 lab=net80}
C {devices/lab_pin.sym} 9444 6550 0 1 {name=l3356 lab=_0364_}
C {devices/lab_pin.sym} 9904 6530 0 0 {name=l3357 lab=u_core_tx_sr_8_}
C {devices/lab_pin.sym} 9904 6570 0 0 {name=l3358 lab=_0365_}
C {devices/lab_pin.sym} 9904 6610 1 0 {name=l3359 lab=_0372_}
C {devices/lab_pin.sym} 9984 6550 0 1 {name=l3360 lab=_0366_}
C {devices/lab_pin.sym} 10444 6530 0 0 {name=l3361 lab=_0366_}
C {devices/lab_pin.sym} 10444 6570 0 0 {name=l3362 lab=u_core_tx_sr_7_}
C {devices/lab_pin.sym} 10444 6610 1 0 {name=l3363 lab=net52}
C {devices/lab_pin.sym} 10524 6550 0 1 {name=l3364 lab=_0235_}
C {devices/lab_pin.sym} 10984 6530 0 0 {name=l3365 lab=_0367_}
C {devices/lab_pin.sym} 10984 6570 0 0 {name=l3366 lab=_0368_}
C {devices/lab_pin.sym} 10984 6610 1 0 {name=l3367 lab=u_core_u_txf_rptr_2_}
C {devices/lab_pin.sym} 11064 6550 0 1 {name=l3368 lab=_0369_}
C {devices/lab_pin.sym} 11524 6530 0 0 {name=l3369 lab=u_core_rx_byte_0_}
C {devices/lab_pin.sym} 11524 6570 0 0 {name=l3370 lab=net287}
C {devices/lab_pin.sym} 11524 6610 1 0 {name=l3371 lab=_0615_}
C {devices/lab_pin.sym} 11604 6550 0 1 {name=l3372 lab=_0237_}
C {devices/lab_pin.sym} 12064 6530 0 0 {name=l3373 lab=u_core_rx_byte_1_}
C {devices/lab_pin.sym} 12064 6570 0 0 {name=l3374 lab=net274}
C {devices/lab_pin.sym} 12064 6610 1 0 {name=l3375 lab=_0615_}
C {devices/lab_pin.sym} 12144 6550 0 1 {name=l3376 lab=_0238_}
C {devices/lab_pin.sym} 12604 6530 0 0 {name=l3377 lab=u_core_rx_byte_2_}
C {devices/lab_pin.sym} 12604 6570 0 0 {name=l3378 lab=net259}
C {devices/lab_pin.sym} 12604 6610 1 0 {name=l3379 lab=_0615_}
C {devices/lab_pin.sym} 12684 6550 0 1 {name=l3380 lab=_0239_}
C {devices/lab_pin.sym} 13144 6530 0 0 {name=l3381 lab=u_core_rx_byte_3_}
C {devices/lab_pin.sym} 13144 6570 0 0 {name=l3382 lab=net281}
C {devices/lab_pin.sym} 13144 6610 1 0 {name=l3383 lab=_0615_}
C {devices/lab_pin.sym} 13224 6550 0 1 {name=l3384 lab=_0240_}
C {devices/lab_pin.sym} 13684 6530 0 0 {name=l3385 lab=u_core_rx_byte_4_}
C {devices/lab_pin.sym} 13684 6570 0 0 {name=l3386 lab=net203}
C {devices/lab_pin.sym} 13684 6610 1 0 {name=l3387 lab=_0615_}
C {devices/lab_pin.sym} 13764 6550 0 1 {name=l3388 lab=_0241_}
C {devices/lab_pin.sym} 14224 6530 3 0 {name=l3389 lab=u_core_u_rxf_mem_0__1_}
C {devices/lab_pin.sym} 14224 6570 0 0 {name=l3390 lab=u_core_u_rxf_mem_1__1_}
C {devices/lab_pin.sym} 14224 6610 0 0 {name=l3391 lab=u_core_u_rxf_mem_2__1_}
C {devices/lab_pin.sym} 14224 6650 1 0 {name=l3392 lab=u_core_u_rxf_mem_3__1_}
C {devices/lab_pin.sym} 14224 6690 1 0 {name=l3393 lab=net85}
C {devices/lab_pin.sym} 14224 6720 1 0 {name=l3394 lab=net83}
C {devices/lab_pin.sym} 14304 6590 0 1 {name=l3395 lab=_0583_}
C {devices/lab_pin.sym} 14764 6530 3 0 {name=l3396 lab=u_core_u_rxf_mem_4__1_}
C {devices/lab_pin.sym} 14764 6570 0 0 {name=l3397 lab=u_core_u_rxf_mem_5__1_}
C {devices/lab_pin.sym} 14764 6610 0 0 {name=l3398 lab=u_core_u_rxf_mem_6__1_}
C {devices/lab_pin.sym} 14764 6650 1 0 {name=l3399 lab=u_core_u_rxf_mem_7__1_}
C {devices/lab_pin.sym} 14764 6690 1 0 {name=l3400 lab=net85}
C {devices/lab_pin.sym} 14764 6720 1 0 {name=l3401 lab=net83}
C {devices/lab_pin.sym} 14844 6590 0 1 {name=l3402 lab=_0584_}
C {devices/lab_pin.sym} 15304 6530 3 0 {name=l3403 lab=u_core_u_rxf_mem_0__2_}
C {devices/lab_pin.sym} 15304 6570 0 0 {name=l3404 lab=u_core_u_rxf_mem_1__2_}
C {devices/lab_pin.sym} 15304 6610 0 0 {name=l3405 lab=u_core_u_rxf_mem_2__2_}
C {devices/lab_pin.sym} 15304 6650 1 0 {name=l3406 lab=u_core_u_rxf_mem_3__2_}
C {devices/lab_pin.sym} 15304 6690 1 0 {name=l3407 lab=net85}
C {devices/lab_pin.sym} 15304 6720 1 0 {name=l3408 lab=net83}
C {devices/lab_pin.sym} 15384 6590 0 1 {name=l3409 lab=_0587_}
C {devices/lab_pin.sym} 15844 6530 3 0 {name=l3410 lab=u_core_u_rxf_mem_4__2_}
C {devices/lab_pin.sym} 15844 6570 0 0 {name=l3411 lab=u_core_u_rxf_mem_5__2_}
C {devices/lab_pin.sym} 15844 6610 0 0 {name=l3412 lab=u_core_u_rxf_mem_6__2_}
C {devices/lab_pin.sym} 15844 6650 1 0 {name=l3413 lab=u_core_u_rxf_mem_7__2_}
C {devices/lab_pin.sym} 15844 6690 1 0 {name=l3414 lab=net86}
C {devices/lab_pin.sym} 15844 6720 1 0 {name=l3415 lab=net83}
C {devices/lab_pin.sym} 15924 6590 0 1 {name=l3416 lab=_0588_}
C {devices/lab_pin.sym} 16384 6530 3 0 {name=l3417 lab=u_core_u_rxf_mem_0__3_}
C {devices/lab_pin.sym} 16384 6570 0 0 {name=l3418 lab=u_core_u_rxf_mem_1__3_}
C {devices/lab_pin.sym} 16384 6610 0 0 {name=l3419 lab=u_core_u_rxf_mem_2__3_}
C {devices/lab_pin.sym} 16384 6650 1 0 {name=l3420 lab=u_core_u_rxf_mem_3__3_}
C {devices/lab_pin.sym} 16384 6690 1 0 {name=l3421 lab=net86}
C {devices/lab_pin.sym} 16384 6720 1 0 {name=l3422 lab=net84}
C {devices/lab_pin.sym} 16464 6590 0 1 {name=l3423 lab=_0593_}
C {devices/lab_pin.sym} 16924 6530 3 0 {name=l3424 lab=u_core_u_rxf_mem_4__3_}
C {devices/lab_pin.sym} 16924 6570 0 0 {name=l3425 lab=u_core_u_rxf_mem_5__3_}
C {devices/lab_pin.sym} 16924 6610 0 0 {name=l3426 lab=u_core_u_rxf_mem_6__3_}
C {devices/lab_pin.sym} 16924 6650 1 0 {name=l3427 lab=u_core_u_rxf_mem_7__3_}
C {devices/lab_pin.sym} 16924 6690 1 0 {name=l3428 lab=net86}
C {devices/lab_pin.sym} 16924 6720 1 0 {name=l3429 lab=net84}
C {devices/lab_pin.sym} 17004 6590 0 1 {name=l3430 lab=_0594_}
C {devices/lab_pin.sym} 17464 6530 3 0 {name=l3431 lab=u_core_u_rxf_mem_0__4_}
C {devices/lab_pin.sym} 17464 6570 0 0 {name=l3432 lab=u_core_u_rxf_mem_1__4_}
C {devices/lab_pin.sym} 17464 6610 0 0 {name=l3433 lab=u_core_u_rxf_mem_2__4_}
C {devices/lab_pin.sym} 17464 6650 1 0 {name=l3434 lab=u_core_u_rxf_mem_3__4_}
C {devices/lab_pin.sym} 17464 6690 1 0 {name=l3435 lab=net86}
C {devices/lab_pin.sym} 17464 6720 1 0 {name=l3436 lab=net84}
C {devices/lab_pin.sym} 17544 6590 0 1 {name=l3437 lab=_0597_}
C {devices/lab_pin.sym} 18004 6530 3 0 {name=l3438 lab=u_core_u_rxf_mem_4__4_}
C {devices/lab_pin.sym} 18004 6570 0 0 {name=l3439 lab=u_core_u_rxf_mem_5__4_}
C {devices/lab_pin.sym} 18004 6610 0 0 {name=l3440 lab=u_core_u_rxf_mem_6__4_}
C {devices/lab_pin.sym} 18004 6650 1 0 {name=l3441 lab=u_core_u_rxf_mem_7__4_}
C {devices/lab_pin.sym} 18004 6690 1 0 {name=l3442 lab=net86}
C {devices/lab_pin.sym} 18004 6720 1 0 {name=l3443 lab=net84}
C {devices/lab_pin.sym} 18084 6590 0 1 {name=l3444 lab=_0598_}
C {devices/lab_pin.sym} 18544 6530 3 0 {name=l3445 lab=u_core_u_rxf_mem_0__5_}
C {devices/lab_pin.sym} 18544 6570 0 0 {name=l3446 lab=u_core_u_rxf_mem_1__5_}
C {devices/lab_pin.sym} 18544 6610 0 0 {name=l3447 lab=u_core_u_rxf_mem_2__5_}
C {devices/lab_pin.sym} 18544 6650 1 0 {name=l3448 lab=u_core_u_rxf_mem_3__5_}
C {devices/lab_pin.sym} 18544 6690 1 0 {name=l3449 lab=net86}
C {devices/lab_pin.sym} 18544 6720 1 0 {name=l3450 lab=net84}
C {devices/lab_pin.sym} 18624 6590 0 1 {name=l3451 lab=_0600_}
C {devices/lab_pin.sym} 184 6830 3 0 {name=l3452 lab=u_core_u_rxf_mem_4__5_}
C {devices/lab_pin.sym} 184 6870 0 0 {name=l3453 lab=u_core_u_rxf_mem_5__5_}
C {devices/lab_pin.sym} 184 6910 0 0 {name=l3454 lab=u_core_u_rxf_mem_6__5_}
C {devices/lab_pin.sym} 184 6950 1 0 {name=l3455 lab=u_core_u_rxf_mem_7__5_}
C {devices/lab_pin.sym} 184 6990 1 0 {name=l3456 lab=net86}
C {devices/lab_pin.sym} 184 7020 1 0 {name=l3457 lab=net84}
C {devices/lab_pin.sym} 264 6890 0 1 {name=l3458 lab=_0601_}
C {devices/lab_pin.sym} 724 6830 3 0 {name=l3459 lab=u_core_u_rxf_mem_0__6_}
C {devices/lab_pin.sym} 724 6870 0 0 {name=l3460 lab=u_core_u_rxf_mem_1__6_}
C {devices/lab_pin.sym} 724 6910 0 0 {name=l3461 lab=u_core_u_rxf_mem_2__6_}
C {devices/lab_pin.sym} 724 6950 1 0 {name=l3462 lab=u_core_u_rxf_mem_3__6_}
C {devices/lab_pin.sym} 724 6990 1 0 {name=l3463 lab=net86}
C {devices/lab_pin.sym} 724 7020 1 0 {name=l3464 lab=net84}
C {devices/lab_pin.sym} 804 6890 0 1 {name=l3465 lab=_0604_}
C {devices/lab_pin.sym} 1264 6830 3 0 {name=l3466 lab=u_core_u_rxf_mem_4__6_}
C {devices/lab_pin.sym} 1264 6870 0 0 {name=l3467 lab=u_core_u_rxf_mem_5__6_}
C {devices/lab_pin.sym} 1264 6910 0 0 {name=l3468 lab=u_core_u_rxf_mem_6__6_}
C {devices/lab_pin.sym} 1264 6950 1 0 {name=l3469 lab=u_core_u_rxf_mem_7__6_}
C {devices/lab_pin.sym} 1264 6990 1 0 {name=l3470 lab=net86}
C {devices/lab_pin.sym} 1264 7020 1 0 {name=l3471 lab=net84}
C {devices/lab_pin.sym} 1344 6890 0 1 {name=l3472 lab=_0605_}
C {devices/lab_pin.sym} 1804 6830 3 0 {name=l3473 lab=u_core_u_rxf_mem_0__7_}
C {devices/lab_pin.sym} 1804 6870 0 0 {name=l3474 lab=u_core_u_rxf_mem_1__7_}
C {devices/lab_pin.sym} 1804 6910 0 0 {name=l3475 lab=u_core_u_rxf_mem_2__7_}
C {devices/lab_pin.sym} 1804 6950 1 0 {name=l3476 lab=u_core_u_rxf_mem_3__7_}
C {devices/lab_pin.sym} 1804 6990 1 0 {name=l3477 lab=u_core_u_rxf_rptr_0_}
C {devices/lab_pin.sym} 1804 7020 1 0 {name=l3478 lab=net84}
C {devices/lab_pin.sym} 1884 6890 0 1 {name=l3479 lab=_0608_}
C {devices/lab_pin.sym} 2344 6830 3 0 {name=l3480 lab=u_core_u_rxf_mem_4__7_}
C {devices/lab_pin.sym} 2344 6870 0 0 {name=l3481 lab=u_core_u_rxf_mem_5__7_}
C {devices/lab_pin.sym} 2344 6910 0 0 {name=l3482 lab=u_core_u_rxf_mem_6__7_}
C {devices/lab_pin.sym} 2344 6950 1 0 {name=l3483 lab=u_core_u_rxf_mem_7__7_}
C {devices/lab_pin.sym} 2344 6990 1 0 {name=l3484 lab=u_core_u_rxf_rptr_0_}
C {devices/lab_pin.sym} 2344 7020 1 0 {name=l3485 lab=net84}
C {devices/lab_pin.sym} 2424 6890 0 1 {name=l3486 lab=_0609_}
C {devices/lab_pin.sym} 2884 6830 3 0 {name=l3487 lab=_0328_}
C {devices/lab_pin.sym} 2884 6870 0 0 {name=l3488 lab=_0327_}
C {devices/lab_pin.sym} 2884 6910 0 0 {name=l3489 lab=_0326_}
C {devices/lab_pin.sym} 2884 6950 1 0 {name=l3490 lab=_0325_}
C {devices/lab_pin.sym} 2884 6990 1 0 {name=l3491 lab=net78}
C {devices/lab_pin.sym} 2884 7020 1 0 {name=l3492 lab=u_core_u_txf_rptr_2_}
C {devices/lab_pin.sym} 2964 6890 0 1 {name=l3493 lab=_0329_}
C {devices/lab_pin.sym} 3424 6830 3 0 {name=l3494 lab=_0334_}
C {devices/lab_pin.sym} 3424 6870 0 0 {name=l3495 lab=_0333_}
C {devices/lab_pin.sym} 3424 6910 0 0 {name=l3496 lab=_0332_}
C {devices/lab_pin.sym} 3424 6950 1 0 {name=l3497 lab=_0331_}
C {devices/lab_pin.sym} 3424 6990 1 0 {name=l3498 lab=net78}
C {devices/lab_pin.sym} 3424 7020 1 0 {name=l3499 lab=u_core_u_txf_rptr_2_}
C {devices/lab_pin.sym} 3504 6890 0 1 {name=l3500 lab=_0335_}
C {devices/lab_pin.sym} 3964 6830 3 0 {name=l3501 lab=_0340_}
C {devices/lab_pin.sym} 3964 6870 0 0 {name=l3502 lab=_0339_}
C {devices/lab_pin.sym} 3964 6910 0 0 {name=l3503 lab=_0338_}
C {devices/lab_pin.sym} 3964 6950 1 0 {name=l3504 lab=_0337_}
C {devices/lab_pin.sym} 3964 6990 1 0 {name=l3505 lab=net78}
C {devices/lab_pin.sym} 3964 7020 1 0 {name=l3506 lab=u_core_u_txf_rptr_2_}
C {devices/lab_pin.sym} 4044 6890 0 1 {name=l3507 lab=_0341_}
C {devices/lab_pin.sym} 4504 6830 3 0 {name=l3508 lab=_0344_}
C {devices/lab_pin.sym} 4504 6870 0 0 {name=l3509 lab=_0345_}
C {devices/lab_pin.sym} 4504 6910 0 0 {name=l3510 lab=_0343_}
C {devices/lab_pin.sym} 4504 6950 1 0 {name=l3511 lab=_0346_}
C {devices/lab_pin.sym} 4504 6990 1 0 {name=l3512 lab=u_core_u_txf_rptr_2_}
C {devices/lab_pin.sym} 4504 7020 1 0 {name=l3513 lab=net78}
C {devices/lab_pin.sym} 4584 6890 0 1 {name=l3514 lab=_0347_}
C {devices/lab_pin.sym} 5044 6830 3 0 {name=l3515 lab=_0352_}
C {devices/lab_pin.sym} 5044 6870 0 0 {name=l3516 lab=_0351_}
C {devices/lab_pin.sym} 5044 6910 0 0 {name=l3517 lab=_0350_}
C {devices/lab_pin.sym} 5044 6950 1 0 {name=l3518 lab=_0349_}
C {devices/lab_pin.sym} 5044 6990 1 0 {name=l3519 lab=net78}
C {devices/lab_pin.sym} 5044 7020 1 0 {name=l3520 lab=u_core_u_txf_rptr_2_}
C {devices/lab_pin.sym} 5124 6890 0 1 {name=l3521 lab=_0353_}
C {devices/lab_pin.sym} 5584 6830 3 0 {name=l3522 lab=_0356_}
C {devices/lab_pin.sym} 5584 6870 0 0 {name=l3523 lab=_0357_}
C {devices/lab_pin.sym} 5584 6910 0 0 {name=l3524 lab=_0355_}
C {devices/lab_pin.sym} 5584 6950 1 0 {name=l3525 lab=_0358_}
C {devices/lab_pin.sym} 5584 6990 1 0 {name=l3526 lab=u_core_u_txf_rptr_2_}
C {devices/lab_pin.sym} 5584 7020 1 0 {name=l3527 lab=u_core_u_txf_rptr_1_}
C {devices/lab_pin.sym} 5664 6890 0 1 {name=l3528 lab=_0359_}
C {devices/lab_pin.sym} 6124 6830 3 0 {name=l3529 lab=_0364_}
C {devices/lab_pin.sym} 6124 6870 0 0 {name=l3530 lab=_0363_}
C {devices/lab_pin.sym} 6124 6910 0 0 {name=l3531 lab=_0362_}
C {devices/lab_pin.sym} 6124 6950 1 0 {name=l3532 lab=_0361_}
C {devices/lab_pin.sym} 6124 6990 1 0 {name=l3533 lab=net78}
C {devices/lab_pin.sym} 6124 7020 1 0 {name=l3534 lab=u_core_u_txf_rptr_2_}
C {devices/lab_pin.sym} 6204 6890 0 1 {name=l3535 lab=_0365_}
C {devices/lab_pin.sym} 6664 6830 3 0 {name=l3536 lab=u_core_u_txf_mem_0__7_}
C {devices/lab_pin.sym} 6664 6870 0 0 {name=l3537 lab=u_core_u_txf_mem_1__7_}
C {devices/lab_pin.sym} 6664 6910 0 0 {name=l3538 lab=u_core_u_txf_mem_2__7_}
C {devices/lab_pin.sym} 6664 6950 1 0 {name=l3539 lab=u_core_u_txf_mem_3__7_}
C {devices/lab_pin.sym} 6664 6990 1 0 {name=l3540 lab=net80}
C {devices/lab_pin.sym} 6664 7020 1 0 {name=l3541 lab=net78}
C {devices/lab_pin.sym} 6744 6890 0 1 {name=l3542 lab=_0367_}
C {devices/lab_pin.sym} 7204 6830 3 0 {name=l3543 lab=u_core_u_txf_mem_4__7_}
C {devices/lab_pin.sym} 7204 6870 0 0 {name=l3544 lab=u_core_u_txf_mem_5__7_}
C {devices/lab_pin.sym} 7204 6910 0 0 {name=l3545 lab=u_core_u_txf_mem_6__7_}
C {devices/lab_pin.sym} 7204 6950 1 0 {name=l3546 lab=u_core_u_txf_mem_7__7_}
C {devices/lab_pin.sym} 7204 6990 1 0 {name=l3547 lab=net79}
C {devices/lab_pin.sym} 7204 7020 1 0 {name=l3548 lab=net78}
C {devices/lab_pin.sym} 7284 6890 0 1 {name=l3549 lab=_0368_}
C {devices/lab_pin.sym} 7744 6830 0 0 {name=l3550 lab=net11}
C {devices/lab_pin.sym} 7744 6870 0 0 {name=l3551 lab=net12}
C {devices/lab_pin.sym} 7864 6850 0 1 {name=l3552 lab=_0411_}
C {devices/lab_pin.sym} 8284 6830 0 0 {name=l3553 lab=_0424_}
C {devices/lab_pin.sym} 8284 6870 0 0 {name=l3554 lab=_0427_}
C {devices/lab_pin.sym} 8404 6850 0 1 {name=l3555 lab=_0432_}
C {devices/lab_pin.sym} 8824 6830 0 0 {name=l3556 lab=_0453_}
C {devices/lab_pin.sym} 8824 6870 0 0 {name=l3557 lab=_0454_}
C {devices/lab_pin.sym} 8944 6850 0 1 {name=l3558 lab=_0455_}
C {devices/lab_pin.sym} 9364 6830 0 0 {name=l3559 lab=u_core_rx_scnt_1_}
C {devices/lab_pin.sym} 9364 6870 0 0 {name=l3560 lab=u_core_rx_scnt_0_}
C {devices/lab_pin.sym} 9484 6850 0 1 {name=l3561 lab=_0456_}
C {devices/lab_pin.sym} 9904 6830 0 0 {name=l3562 lab=u_core_rx_scnt_3_}
C {devices/lab_pin.sym} 9904 6870 0 0 {name=l3563 lab=_0457_}
C {devices/lab_pin.sym} 10024 6850 0 1 {name=l3564 lab=_0459_}
C {devices/lab_pin.sym} 10444 6830 0 0 {name=l3565 lab=net77}
C {devices/lab_pin.sym} 10444 6870 0 0 {name=l3566 lab=u_core_rstate_4_}
C {devices/lab_pin.sym} 10564 6850 0 1 {name=l3567 lab=_0469_}
C {devices/lab_pin.sym} 10984 6830 0 0 {name=l3568 lab=_0455_}
C {devices/lab_pin.sym} 10984 6870 0 0 {name=l3569 lab=_0464_}
C {devices/lab_pin.sym} 11104 6850 0 1 {name=l3570 lab=_0473_}
C {devices/lab_pin.sym} 11524 6830 0 0 {name=l3571 lab=_0517_}
C {devices/lab_pin.sym} 11524 6870 0 0 {name=l3572 lab=_0519_}
C {devices/lab_pin.sym} 11644 6850 0 1 {name=l3573 lab=_0521_}
C {devices/lab_pin.sym} 12064 6830 0 0 {name=l3574 lab=u_core_tx_scnt_0_}
C {devices/lab_pin.sym} 12064 6870 0 0 {name=l3575 lab=u_core_tx_scnt_1_}
C {devices/lab_pin.sym} 12184 6850 0 1 {name=l3576 lab=_0524_}
C {devices/lab_pin.sym} 12604 6830 0 0 {name=l3577 lab=_0521_}
C {devices/lab_pin.sym} 12604 6870 0 0 {name=l3578 lab=net62}
C {devices/lab_pin.sym} 12724 6850 0 1 {name=l3579 lab=_0024_}
C {devices/lab_pin.sym} 13144 6830 0 0 {name=l3580 lab=u_core_rx_pcnt_1_}
C {devices/lab_pin.sym} 13144 6870 0 0 {name=l3581 lab=u_core_rx_pcnt_0_}
C {devices/lab_pin.sym} 13264 6850 0 1 {name=l3582 lab=_0539_}
C {devices/lab_pin.sym} 13684 6830 0 0 {name=l3583 lab=u_core_rx_pcnt_4_}
C {devices/lab_pin.sym} 13684 6870 0 0 {name=l3584 lab=_0543_}
C {devices/lab_pin.sym} 13804 6850 0 1 {name=l3585 lab=_0545_}
C {devices/lab_pin.sym} 14224 6830 0 0 {name=l3586 lab=_0383_}
C {devices/lab_pin.sym} 14224 6870 0 0 {name=l3587 lab=_0545_}
C {devices/lab_pin.sym} 14344 6850 0 1 {name=l3588 lab=_0548_}
C {devices/lab_pin.sym} 14764 6830 0 0 {name=l3589 lab=u_core_rx_pcnt_7_}
C {devices/lab_pin.sym} 14764 6870 0 0 {name=l3590 lab=_0549_}
C {devices/lab_pin.sym} 14884 6850 0 1 {name=l3591 lab=_0551_}
C {devices/lab_pin.sym} 15304 6830 0 0 {name=l3592 lab=_0380_}
C {devices/lab_pin.sym} 15304 6870 0 0 {name=l3593 lab=_0551_}
C {devices/lab_pin.sym} 15424 6850 0 1 {name=l3594 lab=_0554_}
C {devices/lab_pin.sym} 15844 6830 0 0 {name=l3595 lab=u_core_rx_pcnt_10_}
C {devices/lab_pin.sym} 15844 6870 0 0 {name=l3596 lab=_0555_}
C {devices/lab_pin.sym} 15964 6850 0 1 {name=l3597 lab=_0557_}
C {devices/lab_pin.sym} 16384 6830 0 0 {name=l3598 lab=u_core_tx_pcnt_1_}
C {devices/lab_pin.sym} 16384 6870 0 0 {name=l3599 lab=u_core_tx_pcnt_0_}
C {devices/lab_pin.sym} 16504 6850 0 1 {name=l3600 lab=_0243_}
C {devices/lab_pin.sym} 16924 6830 0 0 {name=l3601 lab=_0393_}
C {devices/lab_pin.sym} 16924 6870 0 0 {name=l3602 lab=_0243_}
C {devices/lab_pin.sym} 17044 6850 0 1 {name=l3603 lab=_0247_}
C {devices/lab_pin.sym} 17464 6830 0 0 {name=l3604 lab=u_core_tx_pcnt_3_}
C {devices/lab_pin.sym} 17464 6870 0 0 {name=l3605 lab=_0245_}
C {devices/lab_pin.sym} 17584 6850 0 1 {name=l3606 lab=_0248_}
C {devices/lab_pin.sym} 18004 6830 0 0 {name=l3607 lab=u_core_tx_pcnt_8_}
C {devices/lab_pin.sym} 18004 6870 0 0 {name=l3608 lab=_0258_}
C {devices/lab_pin.sym} 18124 6850 0 1 {name=l3609 lab=_0260_}
C {devices/lab_pin.sym} 18544 6830 0 0 {name=l3610 lab=_0242_}
C {devices/lab_pin.sym} 18544 6870 0 0 {name=l3611 lab=_0264_}
C {devices/lab_pin.sym} 18664 6850 0 1 {name=l3612 lab=_0265_}
C {devices/lab_pin.sym} 184 7130 0 0 {name=l3613 lab=_0242_}
C {devices/lab_pin.sym} 184 7170 0 0 {name=l3614 lab=_0268_}
C {devices/lab_pin.sym} 304 7150 0 1 {name=l3615 lab=_0269_}
C {devices/lab_pin.sym} 724 7130 0 0 {name=l3616 lab=net330}
C {devices/lab_pin.sym} 724 7170 0 0 {name=l3617 lab=_0612_}
C {devices/lab_pin.sym} 844 7150 0 1 {name=l3618 lab=_0299_}
C {devices/lab_pin.sym} 1264 7130 0 0 {name=l3619 lab=_0614_}
C {devices/lab_pin.sym} 1264 7170 0 0 {name=l3620 lab=_0299_}
C {devices/lab_pin.sym} 1384 7150 0 1 {name=l3621 lab=_0191_}
C {devices/lab_pin.sym} 1804 7130 0 0 {name=l3622 lab=net83}
C {devices/lab_pin.sym} 1804 7170 0 0 {name=l3623 lab=_0302_}
C {devices/lab_pin.sym} 1924 7150 0 1 {name=l3624 lab=_0303_}
C {devices/lab_pin.sym} 2344 7130 0 0 {name=l3625 lab=u_core_u_txf_count_1_}
C {devices/lab_pin.sym} 2344 7170 0 0 {name=l3626 lab=_0304_}
C {devices/lab_pin.sym} 2464 7150 0 1 {name=l3627 lab=_0307_}
C {devices/lab_pin.sym} 2884 7130 0 0 {name=l3628 lab=_0532_}
C {devices/lab_pin.sym} 2884 7170 0 0 {name=l3629 lab=net71}
C {devices/lab_pin.sym} 3004 7150 0 1 {name=l3630 lab=_0321_}
C {devices/lab_pin.sym} 3424 7130 0 0 {name=l3631 lab=u_core_rx_pcnt_15_}
C {devices/lab_pin.sym} 3424 7170 0 0 {name=l3632 lab=baud_div_15_}
C {devices/lab_pin.sym} 3544 7150 0 1 {name=l3633 lab=_0418_}
C {devices/lab_pin.sym} 3964 7130 0 0 {name=l3634 lab=baud_div_10_}
C {devices/lab_pin.sym} 3964 7170 0 0 {name=l3635 lab=u_core_rx_pcnt_10_}
C {devices/lab_pin.sym} 4084 7150 0 1 {name=l3636 lab=_0424_}
C {devices/lab_pin.sym} 4504 7130 0 0 {name=l3637 lab=u_core_rx_pcnt_10_}
C {devices/lab_pin.sym} 4504 7170 0 0 {name=l3638 lab=baud_div_10_}
C {devices/lab_pin.sym} 4624 7150 0 1 {name=l3639 lab=_0425_}
C {devices/lab_pin.sym} 5044 7130 0 0 {name=l3640 lab=u_core_rx_pcnt_11_}
C {devices/lab_pin.sym} 5044 7170 0 0 {name=l3641 lab=baud_div_11_}
C {devices/lab_pin.sym} 5164 7150 0 1 {name=l3642 lab=_0426_}
C {devices/lab_pin.sym} 5584 7130 0 0 {name=l3643 lab=baud_div_11_}
C {devices/lab_pin.sym} 5584 7170 0 0 {name=l3644 lab=u_core_rx_pcnt_11_}
C {devices/lab_pin.sym} 5704 7150 0 1 {name=l3645 lab=_0427_}
C {devices/lab_pin.sym} 6124 7130 0 0 {name=l3646 lab=baud_div_1_}
C {devices/lab_pin.sym} 6124 7170 0 0 {name=l3647 lab=u_core_rx_pcnt_1_}
C {devices/lab_pin.sym} 6244 7150 0 1 {name=l3648 lab=_0435_}
C {devices/lab_pin.sym} 6664 7130 0 0 {name=l3649 lab=baud_div_3_}
C {devices/lab_pin.sym} 6664 7170 0 0 {name=l3650 lab=u_core_rx_pcnt_3_}
C {devices/lab_pin.sym} 6784 7150 0 1 {name=l3651 lab=_0442_}
C {devices/lab_pin.sym} 7204 7130 0 0 {name=l3652 lab=baud_div_1_}
C {devices/lab_pin.sym} 7204 7170 0 0 {name=l3653 lab=u_core_tx_pcnt_1_}
C {devices/lab_pin.sym} 7324 7150 0 1 {name=l3654 lab=_0503_}
C {devices/lab_pin.sym} 7744 7130 0 0 {name=l3655 lab=u_core_u_rxf_mem_1__0_}
C {devices/lab_pin.sym} 7744 7170 0 0 {name=l3656 lab=net85}
C {devices/lab_pin.sym} 7864 7150 0 1 {name=l3657 lab=_0572_}
C {devices/lab_pin.sym} 8284 7130 0 0 {name=l3658 lab=_0290_}
C {devices/lab_pin.sym} 8284 7170 0 0 {name=l3659 lab=_0291_}
C {devices/lab_pin.sym} 8404 7150 0 1 {name=l3660 lab=_0292_}
C {devices/lab_pin.sym} 8824 7130 0 0 {name=l3661 lab=_0294_}
C {devices/lab_pin.sym} 8824 7170 0 0 {name=l3662 lab=_0295_}
C {devices/lab_pin.sym} 8944 7150 0 1 {name=l3663 lab=_0296_}
C {devices/lab_pin.sym} 9364 7130 0 0 {name=l3664 lab=u_core_u_txf_wptr_2_}
C {devices/lab_pin.sym} 9364 7170 0 0 {name=l3665 lab=u_core_u_txf_wptr_1_}
C {devices/lab_pin.sym} 9364 7210 0 0 {name=l3666 lab=_0627_}
C {devices/lab_pin.sym} 9484 7170 0 1 {name=l3667 lab=_0636_}
C {devices/lab_pin.sym} 9904 7130 0 0 {name=l3668 lab=u_core_u_txf_wptr_2_}
C {devices/lab_pin.sym} 9904 7170 0 0 {name=l3669 lab=u_core_u_txf_wptr_1_}
C {devices/lab_pin.sym} 9904 7210 0 0 {name=l3670 lab=_0630_}
C {devices/lab_pin.sym} 10024 7170 0 1 {name=l3671 lab=_0637_}
C {devices/lab_pin.sym} 10444 7130 0 0 {name=l3672 lab=u_core_rx_scnt_1_}
C {devices/lab_pin.sym} 10444 7170 0 0 {name=l3673 lab=u_core_rx_scnt_0_}
C {devices/lab_pin.sym} 10444 7210 0 0 {name=l3674 lab=u_core_rx_scnt_2_}
C {devices/lab_pin.sym} 10564 7170 0 1 {name=l3675 lab=_0458_}
C {devices/lab_pin.sym} 10984 7130 0 0 {name=l3676 lab=net77}
C {devices/lab_pin.sym} 10984 7170 0 0 {name=l3677 lab=u_core_rstate_2_}
C {devices/lab_pin.sym} 10984 7210 0 0 {name=l3678 lab=_0464_}
C {devices/lab_pin.sym} 11104 7170 0 1 {name=l3679 lab=_0465_}
C {devices/lab_pin.sym} 11524 7130 0 0 {name=l3680 lab=u_core_tx_scnt_0_}
C {devices/lab_pin.sym} 11524 7170 0 0 {name=l3681 lab=u_core_tx_scnt_1_}
C {devices/lab_pin.sym} 11524 7210 0 0 {name=l3682 lab=u_core_tx_scnt_2_}
C {devices/lab_pin.sym} 11644 7170 0 1 {name=l3683 lab=_0525_}
C {devices/lab_pin.sym} 12064 7130 0 0 {name=l3684 lab=net11}
C {devices/lab_pin.sym} 12064 7170 0 0 {name=l3685 lab=net12}
C {devices/lab_pin.sym} 12064 7210 0 0 {name=l3686 lab=net29}
C {devices/lab_pin.sym} 12184 7170 0 1 {name=l3687 lab=_0533_}
C {devices/lab_pin.sym} 12604 7130 0 0 {name=l3688 lab=net24}
C {devices/lab_pin.sym} 12604 7170 0 0 {name=l3689 lab=_0532_}
C {devices/lab_pin.sym} 12604 7210 0 0 {name=l3690 lab=_0534_}
C {devices/lab_pin.sym} 12724 7170 0 1 {name=l3691 lab=_0536_}
C {devices/lab_pin.sym} 13144 7130 0 0 {name=l3692 lab=net25}
C {devices/lab_pin.sym} 13144 7170 0 0 {name=l3693 lab=_0532_}
C {devices/lab_pin.sym} 13144 7210 0 0 {name=l3694 lab=_0534_}
C {devices/lab_pin.sym} 13264 7170 0 1 {name=l3695 lab=_0537_}
C {devices/lab_pin.sym} 13684 7130 0 0 {name=l3696 lab=u_core_u_rxf_wptr_2_}
C {devices/lab_pin.sym} 13684 7170 0 0 {name=l3697 lab=u_core_u_rxf_wptr_1_}
C {devices/lab_pin.sym} 13684 7210 0 0 {name=l3698 lab=_0613_}
C {devices/lab_pin.sym} 13804 7170 0 1 {name=l3699 lab=_0622_}
C {devices/lab_pin.sym} 14224 7130 0 0 {name=l3700 lab=u_core_u_rxf_wptr_2_}
C {devices/lab_pin.sym} 14224 7170 0 0 {name=l3701 lab=u_core_u_rxf_wptr_1_}
C {devices/lab_pin.sym} 14224 7210 0 0 {name=l3702 lab=_0616_}
C {devices/lab_pin.sym} 14344 7170 0 1 {name=l3703 lab=_0623_}
C {devices/lab_pin.sym} 14764 7130 0 0 {name=l3704 lab=u_core_tx_pcnt_14_}
C {devices/lab_pin.sym} 14764 7170 0 0 {name=l3705 lab=u_core_tx_pcnt_13_}
C {devices/lab_pin.sym} 14764 7210 0 0 {name=l3706 lab=_0268_}
C {devices/lab_pin.sym} 14884 7170 0 1 {name=l3707 lab=_0272_}
C {devices/lab_pin.sym} 15304 7130 0 0 {name=l3708 lab=net29}
C {devices/lab_pin.sym} 15304 7170 0 0 {name=l3709 lab=net12}
C {devices/lab_pin.sym} 15304 7210 0 0 {name=l3710 lab=net11}
C {devices/lab_pin.sym} 15424 7170 0 1 {name=l3711 lab=_0412_}
C {devices/lab_pin.sym} 15844 7130 0 0 {name=l3712 lab=_0373_}
C {devices/lab_pin.sym} 15844 7170 0 0 {name=l3713 lab=_0400_}
C {devices/lab_pin.sym} 15964 7150 0 1 {name=l3714 lab=_0401_}
C {devices/lab_pin.sym} 16384 7130 0 0 {name=l3715 lab=net2}
C {devices/lab_pin.sym} 16384 7170 0 0 {name=l3716 lab=net1}
C {devices/lab_pin.sym} 16504 7150 0 1 {name=l3717 lab=_0402_}
C {devices/lab_pin.sym} 16924 7130 0 0 {name=l3718 lab=_0406_}
C {devices/lab_pin.sym} 16924 7170 0 0 {name=l3719 lab=_0407_}
C {devices/lab_pin.sym} 17044 7150 0 1 {name=l3720 lab=_0408_}
C {devices/lab_pin.sym} 17464 7130 0 0 {name=l3721 lab=u_core_rx_pcnt_13_}
C {devices/lab_pin.sym} 17464 7170 0 0 {name=l3722 lab=_0376_}
C {devices/lab_pin.sym} 17584 7150 0 1 {name=l3723 lab=_0421_}
C {devices/lab_pin.sym} 18004 7130 0 0 {name=l3724 lab=u_core_rx_pcnt_7_}
C {devices/lab_pin.sym} 18004 7170 0 0 {name=l3725 lab=_0382_}
C {devices/lab_pin.sym} 18124 7150 0 1 {name=l3726 lab=_0445_}
C {devices/lab_pin.sym} 18544 7130 0 0 {name=l3727 lab=baud_div_6_}
C {devices/lab_pin.sym} 18544 7170 0 0 {name=l3728 lab=_0445_}
C {devices/lab_pin.sym} 18664 7150 0 1 {name=l3729 lab=_0448_}
C {devices/lab_pin.sym} 184 7430 0 0 {name=l3730 lab=u_core_rx_scnt_3_}
C {devices/lab_pin.sym} 184 7470 0 0 {name=l3731 lab=_0458_}
C {devices/lab_pin.sym} 304 7450 0 1 {name=l3732 lab=_0464_}
C {devices/lab_pin.sym} 724 7430 0 0 {name=l3733 lab=u_core_u_rxf_count_3_}
C {devices/lab_pin.sym} 724 7470 0 0 {name=l3734 lab=_0400_}
C {devices/lab_pin.sym} 844 7450 0 1 {name=l3735 lab=_0476_}
C {devices/lab_pin.sym} 1264 7430 0 0 {name=l3736 lab=_0376_}
C {devices/lab_pin.sym} 1264 7470 0 0 {name=l3737 lab=u_core_tx_pcnt_13_}
C {devices/lab_pin.sym} 1384 7450 0 1 {name=l3738 lab=_0481_}
C {devices/lab_pin.sym} 1804 7430 0 0 {name=l3739 lab=_0375_}
C {devices/lab_pin.sym} 1804 7470 0 0 {name=l3740 lab=u_core_tx_pcnt_14_}
C {devices/lab_pin.sym} 1924 7450 0 1 {name=l3741 lab=_0482_}
C {devices/lab_pin.sym} 2344 7430 0 0 {name=l3742 lab=_0374_}
C {devices/lab_pin.sym} 2344 7470 0 0 {name=l3743 lab=u_core_tx_pcnt_15_}
C {devices/lab_pin.sym} 2464 7450 0 1 {name=l3744 lab=_0483_}
C {devices/lab_pin.sym} 2884 7430 0 0 {name=l3745 lab=_0498_}
C {devices/lab_pin.sym} 2884 7470 0 0 {name=l3746 lab=_0499_}
C {devices/lab_pin.sym} 3004 7450 0 1 {name=l3747 lab=_0500_}
C {devices/lab_pin.sym} 3424 7430 0 0 {name=l3748 lab=_0381_}
C {devices/lab_pin.sym} 3424 7470 0 0 {name=l3749 lab=u_core_tx_pcnt_8_}
C {devices/lab_pin.sym} 3544 7450 0 1 {name=l3750 lab=_0509_}
C {devices/lab_pin.sym} 3964 7430 0 0 {name=l3751 lab=u_core_tx_bits_0_}
C {devices/lab_pin.sym} 3964 7470 0 0 {name=l3752 lab=u_core_tx_bits_1_}
C {devices/lab_pin.sym} 4084 7450 0 1 {name=l3753 lab=_0528_}
C {devices/lab_pin.sym} 4504 7430 0 0 {name=l3754 lab=_0455_}
C {devices/lab_pin.sym} 4504 7470 0 0 {name=l3755 lab=_0474_}
C {devices/lab_pin.sym} 4624 7450 0 1 {name=l3756 lab=_0538_}
C {devices/lab_pin.sym} 5044 7430 0 0 {name=l3757 lab=_0383_}
C {devices/lab_pin.sym} 5044 7470 0 0 {name=l3758 lab=_0545_}
C {devices/lab_pin.sym} 5164 7450 0 1 {name=l3759 lab=_0547_}
C {devices/lab_pin.sym} 5584 7430 0 0 {name=l3760 lab=_0380_}
C {devices/lab_pin.sym} 5584 7470 0 0 {name=l3761 lab=_0551_}
C {devices/lab_pin.sym} 5704 7450 0 1 {name=l3762 lab=_0553_}
C {devices/lab_pin.sym} 6124 7430 0 0 {name=l3763 lab=_0409_}
C {devices/lab_pin.sym} 6124 7470 0 0 {name=l3764 lab=_0476_}
C {devices/lab_pin.sym} 6244 7450 0 1 {name=l3765 lab=_0582_}
C {devices/lab_pin.sym} 6664 7430 0 0 {name=l3766 lab=_0535_}
C {devices/lab_pin.sym} 6664 7470 0 0 {name=l3767 lab=_0591_}
C {devices/lab_pin.sym} 6784 7450 0 1 {name=l3768 lab=_0592_}
C {devices/lab_pin.sym} 7204 7430 0 0 {name=l3769 lab=u_core_u_rxf_wptr_0_}
C {devices/lab_pin.sym} 7204 7470 0 0 {name=l3770 lab=_0612_}
C {devices/lab_pin.sym} 7324 7450 0 1 {name=l3771 lab=_0613_}
C {devices/lab_pin.sym} 7744 7430 0 0 {name=l3772 lab=_0409_}
C {devices/lab_pin.sym} 7744 7470 0 0 {name=l3773 lab=_0533_}
C {devices/lab_pin.sym} 7864 7450 0 1 {name=l3774 lab=_0624_}
C {devices/lab_pin.sym} 8284 7430 0 0 {name=l3775 lab=u_core_u_txf_wptr_0_}
C {devices/lab_pin.sym} 8284 7470 0 0 {name=l3776 lab=_0626_}
C {devices/lab_pin.sym} 8404 7450 0 1 {name=l3777 lab=_0627_}
C {devices/lab_pin.sym} 8824 7430 0 0 {name=l3778 lab=u_core_rstate_2_}
C {devices/lab_pin.sym} 8824 7470 0 0 {name=l3779 lab=_0638_}
C {devices/lab_pin.sym} 8944 7450 0 1 {name=l3780 lab=_0639_}
C {devices/lab_pin.sym} 9364 7430 0 0 {name=l3781 lab=_0639_}
C {devices/lab_pin.sym} 9364 7470 0 0 {name=l3782 lab=_0642_}
C {devices/lab_pin.sym} 9484 7450 0 1 {name=l3783 lab=_0643_}
C {devices/lab_pin.sym} 9904 7430 0 0 {name=l3784 lab=_0391_}
C {devices/lab_pin.sym} 9904 7470 0 0 {name=l3785 lab=_0248_}
C {devices/lab_pin.sym} 10024 7450 0 1 {name=l3786 lab=_0251_}
C {devices/lab_pin.sym} 10444 7430 0 0 {name=l3787 lab=_0389_}
C {devices/lab_pin.sym} 10444 7470 0 0 {name=l3788 lab=_0255_}
C {devices/lab_pin.sym} 10564 7450 0 1 {name=l3789 lab=_0256_}
C {devices/lab_pin.sym} 10984 7430 0 0 {name=l3790 lab=_0256_}
C {devices/lab_pin.sym} 10984 7470 0 0 {name=l3791 lab=_0257_}
C {devices/lab_pin.sym} 11104 7450 0 1 {name=l3792 lab=_0169_}
C {devices/lab_pin.sym} 11524 7430 0 0 {name=l3793 lab=_0258_}
C {devices/lab_pin.sym} 11524 7470 0 0 {name=l3794 lab=_0259_}
C {devices/lab_pin.sym} 11644 7450 0 1 {name=l3795 lab=_0170_}
C {devices/lab_pin.sym} 12064 7430 0 0 {name=l3796 lab=net76}
C {devices/lab_pin.sym} 12064 7470 0 0 {name=l3797 lab=_0520_}
C {devices/lab_pin.sym} 12184 7450 0 1 {name=l3798 lab=_0275_}
C {devices/lab_pin.sym} 12604 7430 0 0 {name=l3799 lab=_0525_}
C {devices/lab_pin.sym} 12604 7470 0 0 {name=l3800 lab=net54}
C {devices/lab_pin.sym} 12724 7450 0 1 {name=l3801 lab=_0279_}
C {devices/lab_pin.sym} 13144 7430 0 0 {name=l3802 lab=_0612_}
C {devices/lab_pin.sym} 13144 7470 0 0 {name=l3803 lab=net66}
C {devices/lab_pin.sym} 13264 7450 0 1 {name=l3804 lab=_0286_}
C {devices/lab_pin.sym} 13684 7430 0 0 {name=l3805 lab=net85}
C {devices/lab_pin.sym} 13684 7470 0 0 {name=l3806 lab=net65}
C {devices/lab_pin.sym} 13804 7450 0 1 {name=l3807 lab=_0301_}
C {devices/lab_pin.sym} 14224 7430 0 0 {name=l3808 lab=_0301_}
C {devices/lab_pin.sym} 14224 7470 0 0 {name=l3809 lab=_0302_}
C {devices/lab_pin.sym} 14344 7450 0 1 {name=l3810 lab=_0194_}
C {devices/lab_pin.sym} 14764 7430 0 0 {name=l3811 lab=net333}
C {devices/lab_pin.sym} 14764 7470 0 0 {name=l3812 lab=_0625_}
C {devices/lab_pin.sym} 14884 7450 0 1 {name=l3813 lab=_0315_}
C {devices/lab_pin.sym} 15304 7430 0 0 {name=l3814 lab=_0630_}
C {devices/lab_pin.sym} 15304 7470 0 0 {name=l3815 lab=_0315_}
C {devices/lab_pin.sym} 15424 7450 0 1 {name=l3816 lab=_0201_}
C {devices/lab_pin.sym} 15844 7430 0 0 {name=l3817 lab=_0533_}
C {devices/lab_pin.sym} 15844 7470 0 0 {name=l3818 lab=_0322_}
C {devices/lab_pin.sym} 15964 7450 0 1 {name=l3819 lab=_0323_}
C {devices/lab_pin.sym} 16384 7430 0 0 {name=l3820 lab=_0398_}
C {devices/lab_pin.sym} 16384 7470 0 0 {name=l3821 lab=_0526_}
C {devices/lab_pin.sym} 16504 7450 0 1 {name=l3822 lab=_0324_}
C {devices/lab_pin.sym} 16924 7430 0 0 {name=l3823 lab=_0370_}
C {devices/lab_pin.sym} 16924 7470 0 0 {name=l3824 lab=_0403_}
C {devices/lab_pin.sym} 16924 7510 0 0 {name=l3825 lab=_0405_}
C {devices/lab_pin.sym} 17044 7470 0 1 {name=l3826 lab=_0578_}
C {devices/lab_pin.sym} 17464 7430 0 0 {name=l3827 lab=u_core_u_txf_count_1_}
C {devices/lab_pin.sym} 17464 7470 0 0 {name=l3828 lab=u_core_u_txf_count_0_}
C {devices/lab_pin.sym} 17464 7510 0 0 {name=l3829 lab=u_core_u_txf_count_2_}
C {devices/lab_pin.sym} 17464 7550 0 0 {name=l3830 lab=u_core_u_txf_count_3_}
C {devices/lab_pin.sym} 17584 7490 0 1 {name=l3831 lab=_0479_}
C {devices/lab_pin.sym} 18004 7430 0 0 {name=l3832 lab=_0481_}
C {devices/lab_pin.sym} 18004 7470 0 0 {name=l3833 lab=_0482_}
C {devices/lab_pin.sym} 18004 7510 0 0 {name=l3834 lab=_0483_}
C {devices/lab_pin.sym} 18004 7550 0 0 {name=l3835 lab=_0485_}
C {devices/lab_pin.sym} 18124 7490 0 1 {name=l3836 lab=_0487_}
C {devices/lab_pin.sym} 18544 7430 0 0 {name=l3837 lab=u_core_u_txf_count_2_}
C {devices/lab_pin.sym} 18544 7470 0 0 {name=l3838 lab=_0523_}
C {devices/lab_pin.sym} 18544 7510 0 0 {name=l3839 lab=_0624_}
C {devices/lab_pin.sym} 18544 7550 0 0 {name=l3840 lab=_0310_}
C {devices/lab_pin.sym} 18664 7490 0 1 {name=l3841 lab=_0313_}
C {devices/lab_pin.sym} 184 7730 0 0 {name=l3842 lab=net29}
C {devices/lab_pin.sym} 184 7770 0 0 {name=l3843 lab=_0409_}
C {devices/lab_pin.sym} 184 7810 0 0 {name=l3844 lab=_0411_}
C {devices/lab_pin.sym} 184 7850 0 0 {name=l3845 lab=_0476_}
C {devices/lab_pin.sym} 304 7790 0 1 {name=l3846 lab=_0285_}
C {devices/lab_pin.sym} 724 7730 0 0 {name=l3847 lab=u_core_rx_pcnt_9_}
C {devices/lab_pin.sym} 724 7770 0 0 {name=l3848 lab=_0379_}
C {devices/lab_pin.sym} 724 7810 0 0 {name=l3849 lab=_0380_}
C {devices/lab_pin.sym} 724 7850 0 0 {name=l3850 lab=baud_div_8_}
C {devices/lab_pin.sym} 884 7790 0 1 {name=l3851 lab=_0430_}
C {devices/lab_pin.sym} 1264 7730 0 0 {name=l3852 lab=u_core_tx_pcnt_12_}
C {devices/lab_pin.sym} 1264 7770 0 0 {name=l3853 lab=_0378_}
C {devices/lab_pin.sym} 1264 7810 0 0 {name=l3854 lab=baud_div_13_}
C {devices/lab_pin.sym} 1264 7850 0 0 {name=l3855 lab=_0388_}
C {devices/lab_pin.sym} 1424 7790 0 1 {name=l3856 lab=_0484_}
C {devices/lab_pin.sym} 1804 7730 0 0 {name=l3857 lab=_0399_}
C {devices/lab_pin.sym} 1804 7770 0 0 {name=l3858 lab=net53}
C {devices/lab_pin.sym} 1804 7810 0 0 {name=l3859 lab=_0369_}
C {devices/lab_pin.sym} 1804 7850 0 0 {name=l3860 lab=_0523_}
C {devices/lab_pin.sym} 1964 7790 0 1 {name=l3861 lab=_0236_}
C {devices/lab_pin.sym} 2344 7730 0 0 {name=l3862 lab=overrun}
C {devices/lab_pin.sym} 2344 7770 0 0 {name=l3863 lab=frame_err}
C {devices/lab_pin.sym} 2344 7810 0 0 {name=l3864 lab=irq_en_2_}
C {devices/lab_pin.sym} 2504 7770 0 1 {name=l3865 lab=_0478_}
C {devices/lab_pin.sym} 2884 7730 0 0 {name=l3866 lab=_0483_}
C {devices/lab_pin.sym} 2884 7770 0 0 {name=l3867 lab=_0518_}
C {devices/lab_pin.sym} 2884 7810 0 0 {name=l3868 lab=u_core_tx_busy}
C {devices/lab_pin.sym} 3044 7770 0 1 {name=l3869 lab=_0519_}
C {devices/lab_pin.sym} 3424 7730 0 0 {name=l3870 lab=net306}
C {devices/lab_pin.sym} 3424 7770 0 0 {name=l3871 lab=_0565_}
C {devices/lab_pin.sym} 3424 7810 0 0 {name=l3872 lab=net51}
C {devices/lab_pin.sym} 3584 7770 0 1 {name=l3873 lab=_0013_}
C {devices/lab_pin.sym} 3964 7730 0 0 {name=l3874 lab=_0522_}
C {devices/lab_pin.sym} 3964 7770 0 0 {name=l3875 lab=_0591_}
C {devices/lab_pin.sym} 3964 7810 0 0 {name=l3876 lab=_0624_}
C {devices/lab_pin.sym} 4124 7770 0 1 {name=l3877 lab=_0625_}
C {devices/lab_pin.sym} 4504 7730 0 0 {name=l3878 lab=u_core_rstate_2_}
C {devices/lab_pin.sym} 4504 7770 0 0 {name=l3879 lab=_0469_}
C {devices/lab_pin.sym} 4504 7810 0 0 {name=l3880 lab=_0465_}
C {devices/lab_pin.sym} 4664 7770 0 1 {name=l3881 lab=_0647_}
C {devices/lab_pin.sym} 5044 7730 0 0 {name=l3882 lab=_0655_}
C {devices/lab_pin.sym} 5044 7770 0 0 {name=l3883 lab=_0272_}
C {devices/lab_pin.sym} 5044 7810 0 0 {name=l3884 lab=net54}
C {devices/lab_pin.sym} 5204 7770 0 1 {name=l3885 lab=_0273_}
C {devices/lab_pin.sym} 5584 7730 0 0 {name=l3886 lab=net313}
C {devices/lab_pin.sym} 5584 7770 0 0 {name=l3887 lab=_0279_}
C {devices/lab_pin.sym} 5584 7810 0 0 {name=l3888 lab=net52}
C {devices/lab_pin.sym} 5744 7770 0 1 {name=l3889 lab=_0182_}
C {devices/lab_pin.sym} 6124 7730 0 0 {name=l3890 lab=_0612_}
C {devices/lab_pin.sym} 6124 7770 0 0 {name=l3891 lab=net66}
C {devices/lab_pin.sym} 6124 7810 0 0 {name=l3892 lab=u_core_u_rxf_count_1_}
C {devices/lab_pin.sym} 6284 7770 0 1 {name=l3893 lab=_0290_}
C {devices/lab_pin.sym} 6664 7730 0 0 {name=l3894 lab=_0415_}
C {devices/lab_pin.sym} 6664 7770 0 0 {name=l3895 lab=_0416_}
C {devices/lab_pin.sym} 6664 7810 0 0 {name=l3896 lab=_0418_}
C {devices/lab_pin.sym} 6824 7770 0 1 {name=l3897 lab=_0452_}
C {devices/lab_pin.sym} 7204 7730 0 0 {name=l3898 lab=_0497_}
C {devices/lab_pin.sym} 7204 7770 0 0 {name=l3899 lab=_0516_}
C {devices/lab_pin.sym} 7204 7810 0 0 {name=l3900 lab=_0488_}
C {devices/lab_pin.sym} 7364 7770 0 1 {name=l3901 lab=_0517_}
C {devices/lab_pin.sym} 7744 7730 0 0 {name=l3902 lab=net83}
C {devices/lab_pin.sym} 7744 7770 0 0 {name=l3903 lab=_0568_}
C {devices/lab_pin.sym} 7744 7810 0 0 {name=l3904 lab=u_core_u_rxf_rptr_2_}
C {devices/lab_pin.sym} 7904 7770 0 1 {name=l3905 lab=_0570_}
C {devices/lab_pin.sym} 8284 7730 0 0 {name=l3906 lab=_0522_}
C {devices/lab_pin.sym} 8284 7770 0 0 {name=l3907 lab=_0591_}
C {devices/lab_pin.sym} 8284 7810 0 0 {name=l3908 lab=_0624_}
C {devices/lab_pin.sym} 8444 7770 0 1 {name=l3909 lab=_0626_}
C {devices/lab_pin.sym} 8824 7730 0 0 {name=l3910 lab=net344}
C {devices/lab_pin.sym} 8824 7770 0 0 {name=l3911 lab=_0254_}
C {devices/lab_pin.sym} 8824 7810 0 0 {name=l3912 lab=net54}
C {devices/lab_pin.sym} 8984 7770 0 1 {name=l3913 lab=_0257_}
C {devices/lab_pin.sym} 9364 7730 0 0 {name=l3914 lab=net338}
C {devices/lab_pin.sym} 9364 7770 0 0 {name=l3915 lab=_0256_}
C {devices/lab_pin.sym} 9364 7810 0 0 {name=l3916 lab=net54}
C {devices/lab_pin.sym} 9524 7770 0 1 {name=l3917 lab=_0259_}
C {devices/lab_pin.sym} 9904 7730 0 0 {name=l3918 lab=_0394_}
C {devices/lab_pin.sym} 9904 7770 0 0 {name=l3919 lab=_0280_}
C {devices/lab_pin.sym} 9904 7810 0 0 {name=l3920 lab=_0281_}
C {devices/lab_pin.sym} 10064 7770 0 1 {name=l3921 lab=_0183_}
C {devices/lab_pin.sym} 10444 7730 0 0 {name=l3922 lab=_0523_}
C {devices/lab_pin.sym} 10444 7770 0 0 {name=l3923 lab=_0624_}
C {devices/lab_pin.sym} 10444 7810 0 0 {name=l3924 lab=_0304_}
C {devices/lab_pin.sym} 10604 7770 0 1 {name=l3925 lab=_0306_}
C {devices/lab_pin.sym} 10984 7730 0 0 {name=l3926 lab=_0371_}
C {devices/lab_pin.sym} 10984 7770 0 0 {name=l3927 lab=_0308_}
C {devices/lab_pin.sym} 10984 7810 0 0 {name=l3928 lab=_0307_}
C {devices/lab_pin.sym} 11144 7770 0 1 {name=l3929 lab=_0310_}
C {devices/lab_pin.sym} 11524 7730 0 0 {name=l3930 lab=_0466_}
C {devices/lab_pin.sym} 11524 7770 0 0 {name=l3931 lab=_0468_}
C {devices/lab_pin.sym} 11524 7810 0 0 {name=l3932 lab=_0469_}
C {devices/lab_pin.sym} 11684 7770 0 1 {name=l3933 lab=_0470_}
C {devices/lab_pin.sym} 12064 7730 0 0 {name=l3934 lab=net319}
C {devices/lab_pin.sym} 12064 7770 0 0 {name=l3935 lab=_0563_}
C {devices/lab_pin.sym} 12064 7810 0 0 {name=l3936 lab=_0566_}
C {devices/lab_pin.sym} 12224 7770 0 1 {name=l3937 lab=_0012_}
C {devices/lab_pin.sym} 12604 7730 0 0 {name=l3938 lab=net85}
C {devices/lab_pin.sym} 12604 7770 0 0 {name=l3939 lab=u_core_u_rxf_mem_0__0_}
C {devices/lab_pin.sym} 12604 7810 0 0 {name=l3940 lab=net83}
C {devices/lab_pin.sym} 12764 7770 0 1 {name=l3941 lab=_0573_}
C {devices/lab_pin.sym} 13144 7730 0 0 {name=l3942 lab=_0383_}
C {devices/lab_pin.sym} 13144 7770 0 0 {name=l3943 lab=baud_div_5_}
C {devices/lab_pin.sym} 13144 7810 0 0 {name=l3944 lab=_0384_}
C {devices/lab_pin.sym} 13144 7850 0 0 {name=l3945 lab=baud_div_4_}
C {devices/lab_pin.sym} 13304 7790 0 1 {name=l3946 lab=_0434_}
C {devices/lab_pin.sym} 13684 7730 0 0 {name=l3947 lab=baud_div_5_}
C {devices/lab_pin.sym} 13684 7770 0 0 {name=l3948 lab=_0390_}
C {devices/lab_pin.sym} 13684 7810 0 0 {name=l3949 lab=_0391_}
C {devices/lab_pin.sym} 13684 7850 0 0 {name=l3950 lab=baud_div_4_}
C {devices/lab_pin.sym} 13844 7790 0 1 {name=l3951 lab=_0501_}
C {devices/lab_pin.sym} 14224 7730 0 0 {name=l3952 lab=baud_div_3_}
C {devices/lab_pin.sym} 14224 7770 0 0 {name=l3953 lab=_0392_}
C {devices/lab_pin.sym} 14224 7810 0 0 {name=l3954 lab=_0393_}
C {devices/lab_pin.sym} 14224 7850 0 0 {name=l3955 lab=baud_div_2_}
C {devices/lab_pin.sym} 14384 7790 0 1 {name=l3956 lab=_0507_}
C {devices/lab_pin.sym} 14764 7730 0 0 {name=l3957 lab=_0500_}
C {devices/lab_pin.sym} 14764 7770 0 0 {name=l3958 lab=_0510_}
C {devices/lab_pin.sym} 14764 7810 0 0 {name=l3959 lab=_0511_}
C {devices/lab_pin.sym} 14764 7850 0 0 {name=l3960 lab=_0501_}
C {devices/lab_pin.sym} 14924 7790 0 1 {name=l3961 lab=_0514_}
C {devices/lab_pin.sym} 15304 7730 0 0 {name=l3962 lab=baud_div_5_}
C {devices/lab_pin.sym} 15304 7770 0 0 {name=l3963 lab=_0390_}
C {devices/lab_pin.sym} 15304 7810 0 0 {name=l3964 lab=_0391_}
C {devices/lab_pin.sym} 15304 7850 0 0 {name=l3965 lab=baud_div_4_}
C {devices/lab_pin.sym} 15464 7790 0 1 {name=l3966 lab=_0502_}
C {devices/lab_pin.sym} 15844 7730 0 0 {name=l3967 lab=_0481_}
C {devices/lab_pin.sym} 15844 7770 0 0 {name=l3968 lab=_0482_}
C {devices/lab_pin.sym} 15844 7810 0 0 {name=l3969 lab=_0484_}
C {devices/lab_pin.sym} 15844 7850 0 0 {name=l3970 lab=_0486_}
C {devices/lab_pin.sym} 16004 7790 0 1 {name=l3971 lab=_0518_}
C {devices/lab_pin.sym} 16384 7730 0 0 {name=l3972 lab=_0521_}
C {devices/lab_pin.sym} 16384 7770 0 0 {name=l3973 lab=_0250_}
C {devices/lab_pin.sym} 16384 7810 0 0 {name=l3974 lab=_0251_}
C {devices/lab_pin.sym} 16384 7850 0 0 {name=l3975 lab=_0242_}
C {devices/lab_pin.sym} 16384 7890 0 0 {name=l3976 lab=_0391_}
C {devices/lab_pin.sym} 16544 7810 0 1 {name=l3977 lab=_0167_}
C {devices/lab_pin.sym} 16924 7730 0 0 {name=l3978 lab=_0423_}
C {devices/lab_pin.sym} 16924 7770 0 0 {name=l3979 lab=_0433_}
C {devices/lab_pin.sym} 16924 7810 0 0 {name=l3980 lab=_0451_}
C {devices/lab_pin.sym} 16924 7850 0 0 {name=l3981 lab=_0452_}
C {devices/lab_pin.sym} 17084 7790 0 1 {name=l3982 lab=_0453_}
C {devices/lab_pin.sym} 17464 7730 0 0 {name=l3983 lab=u_core_rstate_3_}
C {devices/lab_pin.sym} 17464 7770 0 0 {name=l3984 lab=u_core_rstate_0_}
C {devices/lab_pin.sym} 17464 7810 0 0 {name=l3985 lab=u_core_rxd_q_1_}
C {devices/lab_pin.sym} 17464 7850 0 0 {name=l3986 lab=net77}
C {devices/lab_pin.sym} 17624 7790 0 1 {name=l3987 lab=_0471_}
C {devices/lab_pin.sym} 18004 7730 0 0 {name=l3988 lab=_0378_}
C {devices/lab_pin.sym} 18004 7770 0 0 {name=l3989 lab=u_core_tx_pcnt_12_}
C {devices/lab_pin.sym} 18004 7810 0 0 {name=l3990 lab=_0484_}
C {devices/lab_pin.sym} 18004 7850 0 0 {name=l3991 lab=_0487_}
C {devices/lab_pin.sym} 18164 7790 0 1 {name=l3992 lab=_0488_}
C {devices/lab_pin.sym} 18544 7730 0 0 {name=l3993 lab=_0447_}
C {devices/lab_pin.sym} 18544 7770 0 0 {name=l3994 lab=_0449_}
C {devices/lab_pin.sym} 18544 7810 0 0 {name=l3995 lab=_0450_}
C {devices/lab_pin.sym} 18544 7850 0 0 {name=l3996 lab=net68}
C {devices/lab_pin.sym} 18704 7790 0 1 {name=l3997 lab=_0454_}
C {devices/lab_pin.sym} 184 8030 0 0 {name=l3998 lab=u_core_rx_pcnt_8_}
C {devices/lab_pin.sym} 184 8070 0 0 {name=l3999 lab=_0381_}
C {devices/lab_pin.sym} 184 8110 0 0 {name=l4000 lab=_0428_}
C {devices/lab_pin.sym} 184 8150 0 0 {name=l4001 lab=_0429_}
C {devices/lab_pin.sym} 184 8190 0 0 {name=l4002 lab=_0430_}
C {devices/lab_pin.sym} 344 8110 0 1 {name=l4003 lab=_0450_}
C {devices/lab_pin.sym} 724 8030 0 0 {name=l4004 lab=net6}
C {devices/lab_pin.sym} 724 8070 0 0 {name=l4005 lab=net5}
C {devices/lab_pin.sym} 844 8050 0 1 {name=l4006 lab=_0407_}
C {devices/lab_pin.sym} 1264 8030 0 0 {name=l4007 lab=u_core_rx_pcnt_9_}
C {devices/lab_pin.sym} 1264 8070 0 0 {name=l4008 lab=_0379_}
C {devices/lab_pin.sym} 1384 8050 0 1 {name=l4009 lab=_0429_}
C {devices/lab_pin.sym} 1804 8030 0 0 {name=l4010 lab=_0466_}
C {devices/lab_pin.sym} 1804 8070 0 0 {name=l4011 lab=_0469_}
C {devices/lab_pin.sym} 1924 8050 0 1 {name=l4012 lab=_0475_}
C {devices/lab_pin.sym} 2344 8030 0 0 {name=l4013 lab=u_core_u_rxf_count_3_}
C {devices/lab_pin.sym} 2344 8070 0 0 {name=l4014 lab=_0400_}
C {devices/lab_pin.sym} 2464 8050 0 1 {name=l4015 lab=_0477_}
C {devices/lab_pin.sym} 2884 8030 0 0 {name=l4016 lab=_0379_}
C {devices/lab_pin.sym} 2884 8070 0 0 {name=l4017 lab=u_core_tx_pcnt_9_}
C {devices/lab_pin.sym} 3004 8050 0 1 {name=l4018 lab=_0494_}
C {devices/lab_pin.sym} 3424 8030 0 0 {name=l4019 lab=_0395_}
C {devices/lab_pin.sym} 3424 8070 0 0 {name=l4020 lab=_0525_}
C {devices/lab_pin.sym} 3544 8050 0 1 {name=l4021 lab=_0526_}
C {devices/lab_pin.sym} 3964 8030 0 0 {name=l4022 lab=u_core_tx_bits_0_}
C {devices/lab_pin.sym} 3964 8070 0 0 {name=l4023 lab=u_core_tx_bits_1_}
C {devices/lab_pin.sym} 4084 8050 0 1 {name=l4024 lab=_0529_}
C {devices/lab_pin.sym} 4504 8030 0 0 {name=l4025 lab=u_core_rx_pcnt_1_}
C {devices/lab_pin.sym} 4504 8070 0 0 {name=l4026 lab=u_core_rx_pcnt_0_}
C {devices/lab_pin.sym} 4624 8050 0 1 {name=l4027 lab=_0540_}
C {devices/lab_pin.sym} 5044 8030 0 0 {name=l4028 lab=u_core_rx_pcnt_3_}
C {devices/lab_pin.sym} 5044 8070 0 0 {name=l4029 lab=_0542_}
C {devices/lab_pin.sym} 5164 8050 0 1 {name=l4030 lab=_0544_}
C {devices/lab_pin.sym} 5584 8030 0 0 {name=l4031 lab=u_core_rx_pcnt_4_}
C {devices/lab_pin.sym} 5584 8070 0 0 {name=l4032 lab=_0543_}
C {devices/lab_pin.sym} 5704 8050 0 1 {name=l4033 lab=_0546_}
C {devices/lab_pin.sym} 6124 8030 0 0 {name=l4034 lab=u_core_rx_pcnt_6_}
C {devices/lab_pin.sym} 6124 8070 0 0 {name=l4035 lab=_0547_}
C {devices/lab_pin.sym} 6244 8050 0 1 {name=l4036 lab=_0550_}
C {devices/lab_pin.sym} 6664 8030 0 0 {name=l4037 lab=u_core_rx_pcnt_7_}
C {devices/lab_pin.sym} 6664 8070 0 0 {name=l4038 lab=_0549_}
C {devices/lab_pin.sym} 6784 8050 0 1 {name=l4039 lab=_0552_}
C {devices/lab_pin.sym} 7204 8030 0 0 {name=l4040 lab=u_core_rx_pcnt_9_}
C {devices/lab_pin.sym} 7204 8070 0 0 {name=l4041 lab=_0553_}
C {devices/lab_pin.sym} 7324 8050 0 1 {name=l4042 lab=_0556_}
C {devices/lab_pin.sym} 7744 8030 0 0 {name=l4043 lab=u_core_rx_pcnt_10_}
C {devices/lab_pin.sym} 7744 8070 0 0 {name=l4044 lab=_0555_}
C {devices/lab_pin.sym} 7864 8050 0 1 {name=l4045 lab=_0558_}
C {devices/lab_pin.sym} 8284 8030 0 0 {name=l4046 lab=u_core_rx_pcnt_12_}
C {devices/lab_pin.sym} 8284 8070 0 0 {name=l4047 lab=_0559_}
C {devices/lab_pin.sym} 8404 8050 0 1 {name=l4048 lab=_0562_}
C {devices/lab_pin.sym} 8824 8030 0 0 {name=l4049 lab=u_core_rx_pcnt_13_}
C {devices/lab_pin.sym} 8824 8070 0 0 {name=l4050 lab=_0561_}
C {devices/lab_pin.sym} 8944 8050 0 1 {name=l4051 lab=_0564_}
C {devices/lab_pin.sym} 9364 8030 0 0 {name=l4052 lab=net76}
C {devices/lab_pin.sym} 9364 8070 0 0 {name=l4053 lab=u_core_tx_sr_0_}
C {devices/lab_pin.sym} 9484 8050 0 1 {name=l4054 lab=net49}
C {devices/lab_pin.sym} 9904 8030 0 0 {name=l4055 lab=u_core_u_rxf_wptr_0_}
C {devices/lab_pin.sym} 9904 8070 0 0 {name=l4056 lab=_0612_}
C {devices/lab_pin.sym} 10024 8050 0 1 {name=l4057 lab=_0614_}
C {devices/lab_pin.sym} 10444 8030 0 0 {name=l4058 lab=u_core_u_txf_wptr_0_}
C {devices/lab_pin.sym} 10444 8070 0 0 {name=l4059 lab=_0626_}
C {devices/lab_pin.sym} 10564 8050 0 1 {name=l4060 lab=_0628_}
C {devices/lab_pin.sym} 10984 8030 0 0 {name=l4061 lab=u_core_rstate_1_}
C {devices/lab_pin.sym} 10984 8070 0 0 {name=l4062 lab=u_core_rstate_4_}
C {devices/lab_pin.sym} 11104 8050 0 1 {name=l4063 lab=_0638_}
C {devices/lab_pin.sym} 11524 8030 0 0 {name=l4064 lab=u_core_rstate_2_}
C {devices/lab_pin.sym} 11524 8070 0 0 {name=l4065 lab=_0638_}
C {devices/lab_pin.sym} 11644 8050 0 1 {name=l4066 lab=_0640_}
C {devices/lab_pin.sym} 12064 8030 0 0 {name=l4067 lab=u_core_rx_scnt_1_}
C {devices/lab_pin.sym} 12064 8070 0 0 {name=l4068 lab=u_core_rx_scnt_0_}
C {devices/lab_pin.sym} 12184 8050 0 1 {name=l4069 lab=_0644_}
C {devices/lab_pin.sym} 12604 8030 0 0 {name=l4070 lab=u_core_tx_pcnt_1_}
C {devices/lab_pin.sym} 12604 8070 0 0 {name=l4071 lab=u_core_tx_pcnt_0_}
C {devices/lab_pin.sym} 12724 8050 0 1 {name=l4072 lab=_0244_}
C {devices/lab_pin.sym} 13144 8030 0 0 {name=l4073 lab=u_core_tx_pcnt_3_}
C {devices/lab_pin.sym} 13144 8070 0 0 {name=l4074 lab=_0245_}
C {devices/lab_pin.sym} 13264 8050 0 1 {name=l4075 lab=_0249_}
C {devices/lab_pin.sym} 13684 8030 0 0 {name=l4076 lab=u_core_tx_pcnt_8_}
C {devices/lab_pin.sym} 13684 8070 0 0 {name=l4077 lab=_0258_}
C {devices/lab_pin.sym} 13804 8050 0 1 {name=l4078 lab=_0261_}
C {devices/lab_pin.sym} 14224 8030 0 0 {name=l4079 lab=u_core_tx_scnt_0_}
C {devices/lab_pin.sym} 14224 8070 0 0 {name=l4080 lab=u_core_tx_scnt_1_}
C {devices/lab_pin.sym} 14344 8050 0 1 {name=l4081 lab=_0276_}
C {devices/lab_pin.sym} 14764 8030 0 0 {name=l4082 lab=u_core_u_rxf_count_1_}
C {devices/lab_pin.sym} 14764 8070 0 0 {name=l4083 lab=u_core_u_rxf_count_0_}
C {devices/lab_pin.sym} 14764 8110 0 0 {name=l4084 lab=u_core_u_rxf_count_2_}
C {devices/lab_pin.sym} 14884 8070 0 1 {name=l4085 lab=_0400_}
C {devices/lab_pin.sym} 15304 8030 0 0 {name=l4086 lab=net7}
C {devices/lab_pin.sym} 15304 8070 0 0 {name=l4087 lab=net10}
C {devices/lab_pin.sym} 15304 8110 0 0 {name=l4088 lab=net9}
C {devices/lab_pin.sym} 15424 8070 0 1 {name=l4089 lab=_0404_}
C {devices/lab_pin.sym} 15844 8030 0 0 {name=l4090 lab=net6}
C {devices/lab_pin.sym} 15844 8070 0 0 {name=l4091 lab=net8}
C {devices/lab_pin.sym} 15844 8110 0 0 {name=l4092 lab=_0404_}
C {devices/lab_pin.sym} 15964 8070 0 1 {name=l4093 lab=_0405_}
C {devices/lab_pin.sym} 16384 8030 0 0 {name=l4094 lab=_0403_}
C {devices/lab_pin.sym} 16384 8070 0 0 {name=l4095 lab=_0406_}
C {devices/lab_pin.sym} 16384 8110 0 0 {name=l4096 lab=_0407_}
C {devices/lab_pin.sym} 16504 8070 0 1 {name=l4097 lab=_0409_}
C {devices/lab_pin.sym} 16924 8030 0 0 {name=l4098 lab=_0489_}
C {devices/lab_pin.sym} 16924 8070 0 0 {name=l4099 lab=_0490_}
C {devices/lab_pin.sym} 16924 8110 0 0 {name=l4100 lab=_0491_}
C {devices/lab_pin.sym} 17044 8070 0 1 {name=l4101 lab=_0492_}
C {devices/lab_pin.sym} 17464 8030 0 0 {name=l4102 lab=u_core_tx_bits_3_}
C {devices/lab_pin.sym} 17464 8070 0 0 {name=l4103 lab=u_core_tx_bits_2_}
C {devices/lab_pin.sym} 17464 8110 0 0 {name=l4104 lab=_0529_}
C {devices/lab_pin.sym} 17584 8070 0 1 {name=l4105 lab=_0530_}
C {devices/lab_pin.sym} 18004 8030 0 0 {name=l4106 lab=_0455_}
C {devices/lab_pin.sym} 18004 8070 0 0 {name=l4107 lab=_0474_}
C {devices/lab_pin.sym} 18004 8110 0 0 {name=l4108 lab=_0565_}
C {devices/lab_pin.sym} 18124 8070 0 1 {name=l4109 lab=_0566_}
C {devices/lab_pin.sym} 18544 8030 0 0 {name=l4110 lab=u_core_u_rxf_wptr_2_}
C {devices/lab_pin.sym} 18544 8070 0 0 {name=l4111 lab=u_core_u_rxf_wptr_1_}
C {devices/lab_pin.sym} 18544 8110 0 0 {name=l4112 lab=_0614_}
C {devices/lab_pin.sym} 18664 8070 0 1 {name=l4113 lab=_0615_}
C {devices/lab_pin.sym} 184 8330 0 0 {name=l4114 lab=u_core_u_txf_wptr_2_}
C {devices/lab_pin.sym} 184 8370 0 0 {name=l4115 lab=u_core_u_txf_wptr_1_}
C {devices/lab_pin.sym} 184 8410 0 0 {name=l4116 lab=_0628_}
C {devices/lab_pin.sym} 304 8370 0 1 {name=l4117 lab=_0629_}
C {devices/lab_pin.sym} 724 8330 0 0 {name=l4118 lab=_0387_}
C {devices/lab_pin.sym} 724 8370 0 0 {name=l4119 lab=_0466_}
C {devices/lab_pin.sym} 724 8410 0 0 {name=l4120 lab=_0648_}
C {devices/lab_pin.sym} 844 8370 0 1 {name=l4121 lab=_0650_}
C {devices/lab_pin.sym} 1264 8330 0 0 {name=l4122 lab=u_core_rx_bitn_2_}
C {devices/lab_pin.sym} 1264 8370 0 0 {name=l4123 lab=_0396_}
C {devices/lab_pin.sym} 1264 8410 0 0 {name=l4124 lab=_0397_}
C {devices/lab_pin.sym} 1384 8370 0 1 {name=l4125 lab=_0653_}
C {devices/lab_pin.sym} 1804 8330 0 0 {name=l4126 lab=u_core_u_rxf_count_1_}
C {devices/lab_pin.sym} 1804 8370 0 0 {name=l4127 lab=_0612_}
C {devices/lab_pin.sym} 1804 8410 0 0 {name=l4128 lab=net66}
C {devices/lab_pin.sym} 1924 8370 0 1 {name=l4129 lab=_0291_}
C {devices/lab_pin.sym} 2344 8330 0 0 {name=l4130 lab=baud_div_2_}
C {devices/lab_pin.sym} 2344 8370 0 0 {name=l4131 lab=_0438_}
C {devices/lab_pin.sym} 2344 8410 0 0 {name=l4132 lab=u_core_rx_pcnt_2_}
C {devices/lab_pin.sym} 2464 8370 0 1 {name=l4133 lab=_0441_}
C {devices/lab_pin.sym} 2884 8330 0 0 {name=l4134 lab=_0421_}
C {devices/lab_pin.sym} 2884 8370 0 0 {name=l4135 lab=_0419_}
C {devices/lab_pin.sym} 2884 8410 0 0 {name=l4136 lab=_0420_}
C {devices/lab_pin.sym} 3004 8370 0 1 {name=l4137 lab=_0451_}
C {devices/lab_pin.sym} 3424 8330 0 0 {name=l4138 lab=baud_div_10_}
C {devices/lab_pin.sym} 3424 8370 0 0 {name=l4139 lab=_0490_}
C {devices/lab_pin.sym} 3424 8410 0 0 {name=l4140 lab=u_core_tx_pcnt_10_}
C {devices/lab_pin.sym} 3544 8370 0 1 {name=l4141 lab=_0496_}
C {devices/lab_pin.sym} 3964 8330 0 0 {name=l4142 lab=_0489_}
C {devices/lab_pin.sym} 3964 8370 0 0 {name=l4143 lab=_0495_}
C {devices/lab_pin.sym} 3964 8410 0 0 {name=l4144 lab=_0496_}
C {devices/lab_pin.sym} 4084 8370 0 1 {name=l4145 lab=_0497_}
C {devices/lab_pin.sym} 4504 8330 0 0 {name=l4146 lab=u_core_tx_busy}
C {devices/lab_pin.sym} 4504 8370 0 0 {name=l4147 lab=_0479_}
C {devices/lab_pin.sym} 4504 8410 0 0 {name=l4148 lab=tx_en}
C {devices/lab_pin.sym} 4624 8370 0 1 {name=l4149 lab=_0523_}
C {devices/lab_pin.sym} 5044 8330 0 0 {name=l4150 lab=u_core_u_rxf_wptr_1_}
C {devices/lab_pin.sym} 5044 8370 0 0 {name=l4151 lab=_0614_}
C {devices/lab_pin.sym} 5044 8410 0 0 {name=l4152 lab=u_core_u_rxf_wptr_2_}
C {devices/lab_pin.sym} 5164 8370 0 1 {name=l4153 lab=_0620_}
C {devices/lab_pin.sym} 5584 8330 0 0 {name=l4154 lab=u_core_u_txf_wptr_1_}
C {devices/lab_pin.sym} 5584 8370 0 0 {name=l4155 lab=_0628_}
C {devices/lab_pin.sym} 5584 8410 0 0 {name=l4156 lab=u_core_u_txf_wptr_2_}
C {devices/lab_pin.sym} 5704 8370 0 1 {name=l4157 lab=_0634_}
C {devices/lab_pin.sym} 6124 8330 0 0 {name=l4158 lab=net3}
C {devices/lab_pin.sym} 6124 8370 0 0 {name=l4159 lab=_0533_}
C {devices/lab_pin.sym} 6124 8410 0 0 {name=l4160 lab=_0319_}
C {devices/lab_pin.sym} 6244 8370 0 1 {name=l4161 lab=_0320_}
C {devices/lab_pin.sym} 6664 8330 0 0 {name=l4162 lab=net3}
C {devices/lab_pin.sym} 6664 8370 0 0 {name=l4163 lab=net4}
C {devices/lab_pin.sym} 6664 8410 0 0 {name=l4164 lab=net2}
C {devices/lab_pin.sym} 6664 8450 0 0 {name=l4165 lab=net1}
C {devices/lab_pin.sym} 6784 8390 0 1 {name=l4166 lab=_0403_}
C {devices/lab_pin.sym} 7204 8330 0 0 {name=l4167 lab=net8}
C {devices/lab_pin.sym} 7204 8370 0 0 {name=l4168 lab=net7}
C {devices/lab_pin.sym} 7204 8410 0 0 {name=l4169 lab=net10}
C {devices/lab_pin.sym} 7204 8450 0 0 {name=l4170 lab=net9}
C {devices/lab_pin.sym} 7324 8390 0 1 {name=l4171 lab=_0406_}
C {devices/lab_pin.sym} 7744 8330 0 0 {name=l4172 lab=_0403_}
C {devices/lab_pin.sym} 7744 8370 0 0 {name=l4173 lab=_0406_}
C {devices/lab_pin.sym} 7744 8410 0 0 {name=l4174 lab=_0407_}
C {devices/lab_pin.sym} 7744 8450 0 0 {name=l4175 lab=_0412_}
C {devices/lab_pin.sym} 7864 8390 0 1 {name=l4176 lab=_0413_}
C {devices/lab_pin.sym} 8284 8330 0 0 {name=l4177 lab=u_core_u_txf_count_1_}
C {devices/lab_pin.sym} 8284 8370 0 0 {name=l4178 lab=u_core_u_txf_count_0_}
C {devices/lab_pin.sym} 8284 8410 0 0 {name=l4179 lab=u_core_u_txf_count_2_}
C {devices/lab_pin.sym} 8284 8450 0 0 {name=l4180 lab=u_core_u_txf_count_3_}
C {devices/lab_pin.sym} 8404 8390 0 1 {name=l4181 lab=_0480_}
C {devices/lab_pin.sym} 8824 8330 0 0 {name=l4182 lab=_0387_}
C {devices/lab_pin.sym} 8824 8370 0 0 {name=l4183 lab=_0466_}
C {devices/lab_pin.sym} 8824 8410 0 0 {name=l4184 lab=_0648_}
C {devices/lab_pin.sym} 8824 8450 0 0 {name=l4185 lab=_0653_}
C {devices/lab_pin.sym} 8944 8390 0 1 {name=l4186 lab=_0654_}
C {devices/lab_pin.sym} 9364 8330 0 0 {name=l4187 lab=u_core_rx_push}
C {devices/lab_pin.sym} 9364 8370 0 0 {name=l4188 lab=_0409_}
C {devices/lab_pin.sym} 9364 8410 0 0 {name=l4189 lab=_0412_}
C {devices/lab_pin.sym} 9364 8450 0 0 {name=l4190 lab=_0476_}
C {devices/lab_pin.sym} 9484 8390 0 1 {name=l4191 lab=_0288_}
C {devices/lab_pin.sym} 9904 8330 0 0 {name=l4192 lab=net6}
C {devices/lab_pin.sym} 9904 8370 0 0 {name=l4193 lab=_0370_}
C {devices/lab_pin.sym} 9904 8410 0 0 {name=l4194 lab=_0403_}
C {devices/lab_pin.sym} 9904 8450 0 0 {name=l4195 lab=_0406_}
C {devices/lab_pin.sym} 10024 8390 0 1 {name=l4196 lab=_0322_}
C {devices/lab_pin.sym} 10444 8330 0 0 {name=l4197 lab=_0415_}
C {devices/lab_pin.sym} 10444 8370 0 0 {name=l4198 lab=_0416_}
C {devices/lab_pin.sym} 10444 8410 0 0 {name=l4199 lab=_0417_}
C {devices/lab_pin.sym} 10444 8450 0 0 {name=l4200 lab=_0418_}
C {devices/lab_pin.sym} 10564 8390 0 1 {name=l4201 lab=_0419_}
C {devices/lab_pin.sym} 10984 8330 0 0 {name=l4202 lab=_0492_}
C {devices/lab_pin.sym} 10984 8370 0 0 {name=l4203 lab=_0509_}
C {devices/lab_pin.sym} 10984 8410 0 0 {name=l4204 lab=_0493_}
C {devices/lab_pin.sym} 10984 8450 0 0 {name=l4205 lab=_0494_}
C {devices/lab_pin.sym} 11104 8390 0 1 {name=l4206 lab=_0515_}
C {devices/lab_pin.sym} 11524 8330 0 0 {name=l4207 lab=u_core_u_txf_count_1_}
C {devices/lab_pin.sym} 11524 8370 0 0 {name=l4208 lab=u_core_u_txf_count_0_}
C {devices/lab_pin.sym} 11524 8410 0 0 {name=l4209 lab=u_core_u_txf_count_2_}
C {devices/lab_pin.sym} 11524 8450 0 0 {name=l4210 lab=u_core_u_txf_count_3_}
C {devices/lab_pin.sym} 11644 8390 0 1 {name=l4211 lab=_0591_}
C {devices/lab_pin.sym} 12064 8330 0 0 {name=l4212 lab=_0409_}
C {devices/lab_pin.sym} 12064 8370 0 0 {name=l4213 lab=_0522_}
C {devices/lab_pin.sym} 12064 8410 0 0 {name=l4214 lab=_0533_}
C {devices/lab_pin.sym} 12064 8450 0 0 {name=l4215 lab=_0591_}
C {devices/lab_pin.sym} 12184 8390 0 1 {name=l4216 lab=_0304_}
C {devices/lab_pin.sym} 12604 8330 0 0 {name=l4217 lab=u_core_tx_pcnt_9_}
C {devices/lab_pin.sym} 12604 8370 0 0 {name=l4218 lab=_0260_}
C {devices/lab_pin.sym} 12724 8350 0 1 {name=l4219 lab=_0262_}
C {devices/lab_pin.sym} 13144 8330 0 0 {name=l4220 lab=net326}
C {devices/lab_pin.sym} 13144 8370 0 0 {name=l4221 lab=_0289_}
C {devices/lab_pin.sym} 13264 8350 0 1 {name=l4222 lab=_0187_}
C {devices/lab_pin.sym} 13684 8330 0 0 {name=l4223 lab=u_core_u_rxf_count_0_}
C {devices/lab_pin.sym} 13684 8370 0 0 {name=l4224 lab=_0292_}
C {devices/lab_pin.sym} 13804 8350 0 1 {name=l4225 lab=_0293_}
C {devices/lab_pin.sym} 14224 8330 0 0 {name=l4226 lab=u_core_u_rxf_count_2_}
C {devices/lab_pin.sym} 14224 8370 0 0 {name=l4227 lab=_0286_}
C {devices/lab_pin.sym} 14344 8350 0 1 {name=l4228 lab=_0295_}
C {devices/lab_pin.sym} 14764 8330 0 0 {name=l4229 lab=_0294_}
C {devices/lab_pin.sym} 14764 8370 0 0 {name=l4230 lab=_0295_}
C {devices/lab_pin.sym} 14884 8350 0 1 {name=l4231 lab=_0297_}
C {devices/lab_pin.sym} 15304 8330 0 0 {name=l4232 lab=net317}
C {devices/lab_pin.sym} 15304 8370 0 0 {name=l4233 lab=_0298_}
C {devices/lab_pin.sym} 15424 8350 0 1 {name=l4234 lab=_0190_}
C {devices/lab_pin.sym} 15844 8330 0 0 {name=l4235 lab=u_core_u_rxf_rptr_2_}
C {devices/lab_pin.sym} 15844 8370 0 0 {name=l4236 lab=_0303_}
C {devices/lab_pin.sym} 15964 8350 0 1 {name=l4237 lab=_0196_}
C {devices/lab_pin.sym} 16384 8330 0 0 {name=l4238 lab=_0371_}
C {devices/lab_pin.sym} 16384 8370 0 0 {name=l4239 lab=_0306_}
C {devices/lab_pin.sym} 16504 8350 0 1 {name=l4240 lab=_0197_}
C {devices/lab_pin.sym} 16924 8330 0 0 {name=l4241 lab=u_core_u_txf_count_1_}
C {devices/lab_pin.sym} 16924 8370 0 0 {name=l4242 lab=_0304_}
C {devices/lab_pin.sym} 17044 8350 0 1 {name=l4243 lab=_0308_}
C {devices/lab_pin.sym} 17464 8330 0 0 {name=l4244 lab=u_core_u_txf_count_0_}
C {devices/lab_pin.sym} 17464 8370 0 0 {name=l4245 lab=_0308_}
C {devices/lab_pin.sym} 17584 8350 0 1 {name=l4246 lab=_0309_}
C {devices/lab_pin.sym} 18004 8330 0 0 {name=l4247 lab=u_core_u_txf_count_2_}
C {devices/lab_pin.sym} 18004 8370 0 0 {name=l4248 lab=_0304_}
C {devices/lab_pin.sym} 18124 8350 0 1 {name=l4249 lab=_0311_}
C {devices/lab_pin.sym} 18544 8330 0 0 {name=l4250 lab=_0310_}
C {devices/lab_pin.sym} 18544 8370 0 0 {name=l4251 lab=_0311_}
C {devices/lab_pin.sym} 18664 8350 0 1 {name=l4252 lab=_0312_}
C {devices/lab_pin.sym} 184 8630 0 0 {name=l4253 lab=net79}
C {devices/lab_pin.sym} 184 8670 0 0 {name=l4254 lab=_0523_}
C {devices/lab_pin.sym} 304 8650 0 1 {name=l4255 lab=_0204_}
C {devices/lab_pin.sym} 724 8630 0 0 {name=l4256 lab=u_core_rx_pcnt_2_}
C {devices/lab_pin.sym} 724 8670 0 0 {name=l4257 lab=baud_div_2_}
C {devices/lab_pin.sym} 844 8650 0 1 {name=l4258 lab=_0437_}
C {devices/lab_pin.sym} 1264 8630 0 0 {name=l4259 lab=u_core_rx_pcnt_6_}
C {devices/lab_pin.sym} 1264 8670 0 0 {name=l4260 lab=baud_div_6_}
C {devices/lab_pin.sym} 1384 8650 0 1 {name=l4261 lab=_0444_}
C {devices/lab_pin.sym} 1804 8630 0 0 {name=l4262 lab=baud_div_10_}
C {devices/lab_pin.sym} 1804 8670 0 0 {name=l4263 lab=u_core_tx_pcnt_10_}
C {devices/lab_pin.sym} 1924 8650 0 1 {name=l4264 lab=_0491_}
C {devices/lab_pin.sym} 2344 8630 0 0 {name=l4265 lab=net350}
C {devices/lab_pin.sym} 2344 8670 0 0 {name=l4266 lab=_0616_}
C {devices/lab_pin.sym} 2464 8650 0 1 {name=l4267 lab=_0192_}
C {devices/lab_pin.sym} 2884 8630 0 0 {name=l4268 lab=net83}
C {devices/lab_pin.sym} 2884 8670 0 0 {name=l4269 lab=_0302_}
C {devices/lab_pin.sym} 3004 8650 0 1 {name=l4270 lab=_0195_}
C {devices/lab_pin.sym} 3424 8630 0 0 {name=l4271 lab=net315}
C {devices/lab_pin.sym} 3424 8670 0 0 {name=l4272 lab=_0314_}
C {devices/lab_pin.sym} 3544 8650 0 1 {name=l4273 lab=_0200_}
C {devices/lab_pin.sym} 3964 8630 0 0 {name=l4274 lab=net341}
C {devices/lab_pin.sym} 3964 8670 0 0 {name=l4275 lab=_0630_}
C {devices/lab_pin.sym} 4084 8650 0 1 {name=l4276 lab=_0202_}
C {devices/lab_pin.sym} 4504 8630 0 0 {name=l4277 lab=u_core_u_txf_rptr_2_}
C {devices/lab_pin.sym} 4504 8670 0 0 {name=l4278 lab=_0317_}
C {devices/lab_pin.sym} 4624 8650 0 1 {name=l4279 lab=_0206_}
