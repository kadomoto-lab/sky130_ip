v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_soc_irqctl: gate-level schematic of its hardened layout (LibreLane final netlist, 119 logical cells; 104 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -360 -200 0 0 0.6 0.6 {}
T {sequential (9)} 0 -60 0 0 0.5 0.5 {}
T {tie (26)} 0 240 0 0 0.5 0.5 {}
T {buffers and clock tree (46)} 0 820 0 0 0.5 0.5 {}
T {logic (38)} 0 1580 0 0 0.5 0.5 {}
C {devices/ipin.sym} -360 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -360 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -360 80 0 0 {name=p3 lab=psel}
C {devices/ipin.sym} -360 120 0 0 {name=p4 lab=penable}
C {devices/ipin.sym} -360 160 0 0 {name=p5 lab=pwrite}
C {devices/ipin.sym} -360 200 0 0 {name=p6 lab=paddr[11]}
C {devices/ipin.sym} -360 240 0 0 {name=p7 lab=paddr[10]}
C {devices/ipin.sym} -360 280 0 0 {name=p8 lab=paddr[9]}
C {devices/ipin.sym} -360 320 0 0 {name=p9 lab=paddr[8]}
C {devices/ipin.sym} -360 360 0 0 {name=p10 lab=paddr[7]}
C {devices/ipin.sym} -360 400 0 0 {name=p11 lab=paddr[6]}
C {devices/ipin.sym} -360 440 0 0 {name=p12 lab=paddr[5]}
C {devices/ipin.sym} -360 480 0 0 {name=p13 lab=paddr[4]}
C {devices/ipin.sym} -360 520 0 0 {name=p14 lab=paddr[3]}
C {devices/ipin.sym} -360 560 0 0 {name=p15 lab=paddr[2]}
C {devices/ipin.sym} -360 600 0 0 {name=p16 lab=paddr[1]}
C {devices/ipin.sym} -360 640 0 0 {name=p17 lab=paddr[0]}
C {devices/ipin.sym} -360 680 0 0 {name=p18 lab=pwdata[31]}
C {devices/ipin.sym} -360 720 0 0 {name=p19 lab=pwdata[30]}
C {devices/ipin.sym} -360 760 0 0 {name=p20 lab=pwdata[29]}
C {devices/ipin.sym} -360 800 0 0 {name=p21 lab=pwdata[28]}
C {devices/ipin.sym} -360 840 0 0 {name=p22 lab=pwdata[27]}
C {devices/ipin.sym} -360 880 0 0 {name=p23 lab=pwdata[26]}
C {devices/ipin.sym} -360 920 0 0 {name=p24 lab=pwdata[25]}
C {devices/ipin.sym} -360 960 0 0 {name=p25 lab=pwdata[24]}
C {devices/ipin.sym} -360 1000 0 0 {name=p26 lab=pwdata[23]}
C {devices/ipin.sym} -360 1040 0 0 {name=p27 lab=pwdata[22]}
C {devices/ipin.sym} -360 1080 0 0 {name=p28 lab=pwdata[21]}
C {devices/ipin.sym} -360 1120 0 0 {name=p29 lab=pwdata[20]}
C {devices/ipin.sym} -360 1160 0 0 {name=p30 lab=pwdata[19]}
C {devices/ipin.sym} -360 1200 0 0 {name=p31 lab=pwdata[18]}
C {devices/ipin.sym} -360 1240 0 0 {name=p32 lab=pwdata[17]}
C {devices/ipin.sym} -360 1280 0 0 {name=p33 lab=pwdata[16]}
C {devices/ipin.sym} -360 1320 0 0 {name=p34 lab=pwdata[15]}
C {devices/ipin.sym} -360 1360 0 0 {name=p35 lab=pwdata[14]}
C {devices/ipin.sym} -360 1400 0 0 {name=p36 lab=pwdata[13]}
C {devices/ipin.sym} -360 1440 0 0 {name=p37 lab=pwdata[12]}
C {devices/ipin.sym} -360 1480 0 0 {name=p38 lab=pwdata[11]}
C {devices/ipin.sym} -360 1520 0 0 {name=p39 lab=pwdata[10]}
C {devices/ipin.sym} -360 1560 0 0 {name=p40 lab=pwdata[9]}
C {devices/ipin.sym} -360 1600 0 0 {name=p41 lab=pwdata[8]}
C {devices/ipin.sym} -360 1640 0 0 {name=p42 lab=pwdata[7]}
C {devices/ipin.sym} -360 1680 0 0 {name=p43 lab=pwdata[6]}
C {devices/ipin.sym} -360 1720 0 0 {name=p44 lab=pwdata[5]}
C {devices/ipin.sym} -360 1760 0 0 {name=p45 lab=pwdata[4]}
C {devices/ipin.sym} -360 1800 0 0 {name=p46 lab=pwdata[3]}
C {devices/ipin.sym} -360 1840 0 0 {name=p47 lab=pwdata[2]}
C {devices/ipin.sym} -360 1880 0 0 {name=p48 lab=pwdata[1]}
C {devices/ipin.sym} -360 1920 0 0 {name=p49 lab=pwdata[0]}
C {devices/opin.sym} 5360 0 0 0 {name=p50 lab=prdata[31]}
C {devices/opin.sym} 5360 40 0 0 {name=p51 lab=prdata[30]}
C {devices/opin.sym} 5360 80 0 0 {name=p52 lab=prdata[29]}
C {devices/opin.sym} 5360 120 0 0 {name=p53 lab=prdata[28]}
C {devices/opin.sym} 5360 160 0 0 {name=p54 lab=prdata[27]}
C {devices/opin.sym} 5360 200 0 0 {name=p55 lab=prdata[26]}
C {devices/opin.sym} 5360 240 0 0 {name=p56 lab=prdata[25]}
C {devices/opin.sym} 5360 280 0 0 {name=p57 lab=prdata[24]}
C {devices/opin.sym} 5360 320 0 0 {name=p58 lab=prdata[23]}
C {devices/opin.sym} 5360 360 0 0 {name=p59 lab=prdata[22]}
C {devices/opin.sym} 5360 400 0 0 {name=p60 lab=prdata[21]}
C {devices/opin.sym} 5360 440 0 0 {name=p61 lab=prdata[20]}
C {devices/opin.sym} 5360 480 0 0 {name=p62 lab=prdata[19]}
C {devices/opin.sym} 5360 520 0 0 {name=p63 lab=prdata[18]}
C {devices/opin.sym} 5360 560 0 0 {name=p64 lab=prdata[17]}
C {devices/opin.sym} 5360 600 0 0 {name=p65 lab=prdata[16]}
C {devices/opin.sym} 5360 640 0 0 {name=p66 lab=prdata[15]}
C {devices/opin.sym} 5360 680 0 0 {name=p67 lab=prdata[14]}
C {devices/opin.sym} 5360 720 0 0 {name=p68 lab=prdata[13]}
C {devices/opin.sym} 5360 760 0 0 {name=p69 lab=prdata[12]}
C {devices/opin.sym} 5360 800 0 0 {name=p70 lab=prdata[11]}
C {devices/opin.sym} 5360 840 0 0 {name=p71 lab=prdata[10]}
C {devices/opin.sym} 5360 880 0 0 {name=p72 lab=prdata[9]}
C {devices/opin.sym} 5360 920 0 0 {name=p73 lab=prdata[8]}
C {devices/opin.sym} 5360 960 0 0 {name=p74 lab=prdata[7]}
C {devices/opin.sym} 5360 1000 0 0 {name=p75 lab=prdata[6]}
C {devices/opin.sym} 5360 1040 0 0 {name=p76 lab=prdata[5]}
C {devices/opin.sym} 5360 1080 0 0 {name=p77 lab=prdata[4]}
C {devices/opin.sym} 5360 1120 0 0 {name=p78 lab=prdata[3]}
C {devices/opin.sym} 5360 1160 0 0 {name=p79 lab=prdata[2]}
C {devices/opin.sym} 5360 1200 0 0 {name=p80 lab=prdata[1]}
C {devices/opin.sym} 5360 1240 0 0 {name=p81 lab=prdata[0]}
C {devices/opin.sym} 5360 1280 0 0 {name=p82 lab=pready}
C {devices/opin.sym} 5360 1320 0 0 {name=p83 lab=pslverr}
C {devices/ipin.sym} -360 1960 0 0 {name=p84 lab=irq_in[7]}
C {devices/ipin.sym} -360 2000 0 0 {name=p85 lab=irq_in[6]}
C {devices/ipin.sym} -360 2040 0 0 {name=p86 lab=irq_in[5]}
C {devices/ipin.sym} -360 2080 0 0 {name=p87 lab=irq_in[4]}
C {devices/ipin.sym} -360 2120 0 0 {name=p88 lab=irq_in[3]}
C {devices/ipin.sym} -360 2160 0 0 {name=p89 lab=irq_in[2]}
C {devices/ipin.sym} -360 2200 0 0 {name=p90 lab=irq_in[1]}
C {devices/ipin.sym} -360 2240 0 0 {name=p91 lab=irq_in[0]}
C {devices/opin.sym} 5360 1360 0 0 {name=p92 lab=irq}
C {devices/iopin.sym} 5360 1400 0 0 {name=p93 lab=VPWR}
C {devices/iopin.sym} 5360 1440 0 0 {name=p94 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 260 30 0 0 {name=x_075_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 780 30 0 0 {name=x_067_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 1300 30 0 0 {name=x_068_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 1820 30 0 0 {name=x_069_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 2340 30 0 0 {name=x_070_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 2860 30 0 0 {name=x_071_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 3380 30 0 0 {name=x_072_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 3900 30 0 0 {name=x_073_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 4420 30 0 0 {name=x_074_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 180 330 0 0 {name=xdig_soc_irqctl VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 700 330 0 0 {name=xdig_soc_irqctl_42 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 1220 330 0 0 {name=xdig_soc_irqctl_43 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 1740 330 0 0 {name=xdig_soc_irqctl_44 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 2260 330 0 0 {name=xdig_soc_irqctl_45 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 2780 330 0 0 {name=xdig_soc_irqctl_46 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 3300 330 0 0 {name=xdig_soc_irqctl_47 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 3820 330 0 0 {name=xdig_soc_irqctl_48 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 4340 330 0 0 {name=xdig_soc_irqctl_49 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 4860 330 0 0 {name=xdig_soc_irqctl_50 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 180 470 0 0 {name=xdig_soc_irqctl_51 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 700 470 0 0 {name=xdig_soc_irqctl_52 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 1220 470 0 0 {name=xdig_soc_irqctl_53 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 1740 470 0 0 {name=xdig_soc_irqctl_54 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 2260 470 0 0 {name=xdig_soc_irqctl_55 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 2780 470 0 0 {name=xdig_soc_irqctl_56 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 3300 470 0 0 {name=xdig_soc_irqctl_57 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 3820 470 0 0 {name=xdig_soc_irqctl_58 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 4340 470 0 0 {name=xdig_soc_irqctl_59 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 4860 470 0 0 {name=xdig_soc_irqctl_60 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 180 610 0 0 {name=xdig_soc_irqctl_61 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 700 610 0 0 {name=xdig_soc_irqctl_62 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 1220 610 0 0 {name=xdig_soc_irqctl_63 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 1740 610 0 0 {name=xdig_soc_irqctl_64 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 2260 610 0 0 {name=xdig_soc_irqctl_65 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/conb_1.sym} 2780 610 0 0 {name=xdig_soc_irqctl_66 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 210 900 0 0 {name=xinput30 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 730 900 0 0 {name=xmax_cap41 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1250 900 0 0 {name=xoutput31 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1770 900 0 0 {name=xoutput32 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2290 900 0 0 {name=xoutput33 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2810 900 0 0 {name=xoutput34 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3330 900 0 0 {name=xoutput35 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3850 900 0 0 {name=xoutput36 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4370 900 0 0 {name=xoutput37 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4890 900 0 0 {name=xoutput38 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 210 1020 0 0 {name=xoutput39 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 730 1020 0 0 {name=xwire40 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 1250 1020 0 0 {name=xclkload0 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 1770 1020 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 2290 1020 0 0 {name=xclkbuf_1_0__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 2810 1020 0 0 {name=xclkbuf_1_1__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 1020 0 0 {name=xhold67 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1020 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1020 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 1020 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 1140 0 0 {name=xinput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 1140 0 0 {name=xinput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 1140 0 0 {name=xinput6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 1140 0 0 {name=xinput7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 1140 0 0 {name=xinput8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 1140 0 0 {name=xinput9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 1140 0 0 {name=xinput10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1140 0 0 {name=xinput11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1140 0 0 {name=xinput12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 1140 0 0 {name=xinput13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 1260 0 0 {name=xinput14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 1260 0 0 {name=xinput15 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 1260 0 0 {name=xinput16 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 1260 0 0 {name=xinput17 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 1260 0 0 {name=xinput18 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 1260 0 0 {name=xinput19 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 1260 0 0 {name=xinput20 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1260 0 0 {name=xinput21 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1260 0 0 {name=xinput22 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 1260 0 0 {name=xinput23 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 1380 0 0 {name=xinput24 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 1380 0 0 {name=xinput25 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 1380 0 0 {name=xinput26 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 1380 0 0 {name=xinput27 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 1380 0 0 {name=xinput28 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 1380 0 0 {name=xinput29 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 250 1710 0 0 {name=x_029_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 770 1710 0 0 {name=x_031_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 1290 1710 0 0 {name=x_042_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 1810 1710 0 0 {name=x_044_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2330 1710 0 0 {name=x_046_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 2850 1710 0 0 {name=x_048_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 3370 1710 0 0 {name=x_050_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 3890 1710 0 0 {name=x_052_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 4410 1710 0 0 {name=x_043_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 4930 1710 0 0 {name=x_045_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 250 1970 0 0 {name=x_047_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 770 1970 0 0 {name=x_049_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 1290 1970 0 0 {name=x_051_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 1810 1970 0 0 {name=x_053_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 2330 1990 0 0 {name=x_038_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 2850 1990 0 0 {name=x_030_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 3370 1990 0 0 {name=x_032_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 3890 1990 0 0 {name=x_041_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 4410 1990 0 0 {name=x_055_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 4910 1950 0 0 {name=x_054_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 230 2230 0 0 {name=x_036_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 750 2230 0 0 {name=x_065_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4b_2.sym} 1270 2230 0 0 {name=x_037_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4b_2.sym} 1790 2230 0 0 {name=x_040_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4bb_2.sym} 2310 2230 0 0 {name=x_039_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2810 2190 0 0 {name=x_057_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3330 2190 0 0 {name=x_058_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3850 2190 0 0 {name=x_059_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4370 2190 0 0 {name=x_060_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4890 2190 0 0 {name=x_061_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 210 2450 0 0 {name=x_062_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 730 2450 0 0 {name=x_063_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1250 2450 0 0 {name=x_064_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1770 2450 0 0 {name=x_066_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand4_1.sym} 2310 2490 0 0 {name=x_056_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor4_2.sym} 2830 2490 0 0 {name=x_034_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor4_2.sym} 3350 2490 0 0 {name=x_035_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 3870 2470 0 0 {name=x_033_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 170 10 0 0 {name=l1 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 170 30 0 0 {name=l2 lab=_008_}
C {devices/lab_pin.sym} 170 50 0 0 {name=l3 lab=net30}
C {devices/lab_pin.sym} 350 10 0 1 {name=l4 lab=swi}
C {devices/lab_pin.sym} 690 10 0 0 {name=l5 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 690 30 0 0 {name=l6 lab=_000_}
C {devices/lab_pin.sym} 690 50 0 0 {name=l7 lab=net30}
C {devices/lab_pin.sym} 870 10 0 1 {name=l8 lab=en_0_}
C {devices/lab_pin.sym} 1210 10 0 0 {name=l9 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 1210 30 0 0 {name=l10 lab=_001_}
C {devices/lab_pin.sym} 1210 50 0 0 {name=l11 lab=net30}
C {devices/lab_pin.sym} 1390 10 0 1 {name=l12 lab=en_1_}
C {devices/lab_pin.sym} 1730 10 0 0 {name=l13 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 1730 30 0 0 {name=l14 lab=_002_}
C {devices/lab_pin.sym} 1730 50 0 0 {name=l15 lab=net30}
C {devices/lab_pin.sym} 1910 10 0 1 {name=l16 lab=en_2_}
C {devices/lab_pin.sym} 2250 10 0 0 {name=l17 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 2250 30 0 0 {name=l18 lab=_003_}
C {devices/lab_pin.sym} 2250 50 0 0 {name=l19 lab=net30}
C {devices/lab_pin.sym} 2430 10 0 1 {name=l20 lab=en_3_}
C {devices/lab_pin.sym} 2770 10 0 0 {name=l21 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 2770 30 0 0 {name=l22 lab=_004_}
C {devices/lab_pin.sym} 2770 50 0 0 {name=l23 lab=net30}
C {devices/lab_pin.sym} 2950 10 0 1 {name=l24 lab=en_4_}
C {devices/lab_pin.sym} 3290 10 0 0 {name=l25 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 3290 30 0 0 {name=l26 lab=_005_}
C {devices/lab_pin.sym} 3290 50 0 0 {name=l27 lab=net30}
C {devices/lab_pin.sym} 3470 10 0 1 {name=l28 lab=en_5_}
C {devices/lab_pin.sym} 3810 10 0 0 {name=l29 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 3810 30 0 0 {name=l30 lab=_006_}
C {devices/lab_pin.sym} 3810 50 0 0 {name=l31 lab=net30}
C {devices/lab_pin.sym} 3990 10 0 1 {name=l32 lab=en_6_}
C {devices/lab_pin.sym} 4330 10 0 0 {name=l33 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 4330 30 0 0 {name=l34 lab=_007_}
C {devices/lab_pin.sym} 4330 50 0 0 {name=l35 lab=net30}
C {devices/lab_pin.sym} 4510 10 0 1 {name=l36 lab=en_7_}
C {devices/lab_pin.sym} 240 310 0 1 {name=l37 lab=nc_dig_soc_irqctl_HI}
C {devices/lab_pin.sym} 240 350 0 1 {name=l38 lab=prdata[8]}
C {devices/lab_pin.sym} 760 310 0 1 {name=l39 lab=nc_dig_soc_irqctl_42_HI}
C {devices/lab_pin.sym} 760 350 0 1 {name=l40 lab=prdata[9]}
C {devices/lab_pin.sym} 1280 310 0 1 {name=l41 lab=nc_dig_soc_irqctl_43_HI}
C {devices/lab_pin.sym} 1280 350 0 1 {name=l42 lab=prdata[10]}
C {devices/lab_pin.sym} 1800 310 0 1 {name=l43 lab=nc_dig_soc_irqctl_44_HI}
C {devices/lab_pin.sym} 1800 350 0 1 {name=l44 lab=prdata[11]}
C {devices/lab_pin.sym} 2320 310 0 1 {name=l45 lab=nc_dig_soc_irqctl_45_HI}
C {devices/lab_pin.sym} 2320 350 0 1 {name=l46 lab=prdata[12]}
C {devices/lab_pin.sym} 2840 310 0 1 {name=l47 lab=nc_dig_soc_irqctl_46_HI}
C {devices/lab_pin.sym} 2840 350 0 1 {name=l48 lab=prdata[13]}
C {devices/lab_pin.sym} 3360 310 0 1 {name=l49 lab=nc_dig_soc_irqctl_47_HI}
C {devices/lab_pin.sym} 3360 350 0 1 {name=l50 lab=prdata[14]}
C {devices/lab_pin.sym} 3880 310 0 1 {name=l51 lab=nc_dig_soc_irqctl_48_HI}
C {devices/lab_pin.sym} 3880 350 0 1 {name=l52 lab=prdata[15]}
C {devices/lab_pin.sym} 4400 310 0 1 {name=l53 lab=nc_dig_soc_irqctl_49_HI}
C {devices/lab_pin.sym} 4400 350 0 1 {name=l54 lab=prdata[16]}
C {devices/lab_pin.sym} 4920 310 0 1 {name=l55 lab=nc_dig_soc_irqctl_50_HI}
C {devices/lab_pin.sym} 4920 350 0 1 {name=l56 lab=prdata[17]}
C {devices/lab_pin.sym} 240 450 0 1 {name=l57 lab=nc_dig_soc_irqctl_51_HI}
C {devices/lab_pin.sym} 240 490 0 1 {name=l58 lab=prdata[18]}
C {devices/lab_pin.sym} 760 450 0 1 {name=l59 lab=nc_dig_soc_irqctl_52_HI}
C {devices/lab_pin.sym} 760 490 0 1 {name=l60 lab=prdata[19]}
C {devices/lab_pin.sym} 1280 450 0 1 {name=l61 lab=nc_dig_soc_irqctl_53_HI}
C {devices/lab_pin.sym} 1280 490 0 1 {name=l62 lab=prdata[20]}
C {devices/lab_pin.sym} 1800 450 0 1 {name=l63 lab=nc_dig_soc_irqctl_54_HI}
C {devices/lab_pin.sym} 1800 490 0 1 {name=l64 lab=prdata[21]}
C {devices/lab_pin.sym} 2320 450 0 1 {name=l65 lab=nc_dig_soc_irqctl_55_HI}
C {devices/lab_pin.sym} 2320 490 0 1 {name=l66 lab=prdata[22]}
C {devices/lab_pin.sym} 2840 450 0 1 {name=l67 lab=nc_dig_soc_irqctl_56_HI}
C {devices/lab_pin.sym} 2840 490 0 1 {name=l68 lab=prdata[23]}
C {devices/lab_pin.sym} 3360 450 0 1 {name=l69 lab=nc_dig_soc_irqctl_57_HI}
C {devices/lab_pin.sym} 3360 490 0 1 {name=l70 lab=prdata[24]}
C {devices/lab_pin.sym} 3880 450 0 1 {name=l71 lab=nc_dig_soc_irqctl_58_HI}
C {devices/lab_pin.sym} 3880 490 0 1 {name=l72 lab=prdata[25]}
C {devices/lab_pin.sym} 4400 450 0 1 {name=l73 lab=nc_dig_soc_irqctl_59_HI}
C {devices/lab_pin.sym} 4400 490 0 1 {name=l74 lab=prdata[26]}
C {devices/lab_pin.sym} 4920 450 0 1 {name=l75 lab=nc_dig_soc_irqctl_60_HI}
C {devices/lab_pin.sym} 4920 490 0 1 {name=l76 lab=prdata[27]}
C {devices/lab_pin.sym} 240 590 0 1 {name=l77 lab=nc_dig_soc_irqctl_61_HI}
C {devices/lab_pin.sym} 240 630 0 1 {name=l78 lab=prdata[28]}
C {devices/lab_pin.sym} 760 590 0 1 {name=l79 lab=nc_dig_soc_irqctl_62_HI}
C {devices/lab_pin.sym} 760 630 0 1 {name=l80 lab=prdata[29]}
C {devices/lab_pin.sym} 1280 590 0 1 {name=l81 lab=nc_dig_soc_irqctl_63_HI}
C {devices/lab_pin.sym} 1280 630 0 1 {name=l82 lab=prdata[30]}
C {devices/lab_pin.sym} 1800 590 0 1 {name=l83 lab=nc_dig_soc_irqctl_64_HI}
C {devices/lab_pin.sym} 1800 630 0 1 {name=l84 lab=prdata[31]}
C {devices/lab_pin.sym} 2320 590 0 1 {name=l85 lab=nc_dig_soc_irqctl_65_HI}
C {devices/lab_pin.sym} 2320 630 0 1 {name=l86 lab=pslverr}
C {devices/lab_pin.sym} 2840 590 0 1 {name=l87 lab=pready}
C {devices/lab_pin.sym} 2840 630 0 1 {name=l88 lab=nc_dig_soc_irqctl_66_LO}
C {devices/lab_pin.sym} 170 900 0 0 {name=l89 lab=rst_n}
C {devices/lab_pin.sym} 250 900 0 1 {name=l90 lab=net30}
C {devices/lab_pin.sym} 690 900 0 0 {name=l91 lab=_027_}
C {devices/lab_pin.sym} 770 900 0 1 {name=l92 lab=net41}
C {devices/lab_pin.sym} 1210 900 0 0 {name=l93 lab=net31}
C {devices/lab_pin.sym} 1290 900 0 1 {name=l94 lab=irq}
C {devices/lab_pin.sym} 1730 900 0 0 {name=l95 lab=net32}
C {devices/lab_pin.sym} 1810 900 0 1 {name=l96 lab=prdata[0]}
C {devices/lab_pin.sym} 2250 900 0 0 {name=l97 lab=net33}
C {devices/lab_pin.sym} 2330 900 0 1 {name=l98 lab=prdata[1]}
C {devices/lab_pin.sym} 2770 900 0 0 {name=l99 lab=net34}
C {devices/lab_pin.sym} 2850 900 0 1 {name=l100 lab=prdata[2]}
C {devices/lab_pin.sym} 3290 900 0 0 {name=l101 lab=net35}
C {devices/lab_pin.sym} 3370 900 0 1 {name=l102 lab=prdata[3]}
C {devices/lab_pin.sym} 3810 900 0 0 {name=l103 lab=net36}
C {devices/lab_pin.sym} 3890 900 0 1 {name=l104 lab=prdata[4]}
C {devices/lab_pin.sym} 4330 900 0 0 {name=l105 lab=net37}
C {devices/lab_pin.sym} 4410 900 0 1 {name=l106 lab=prdata[5]}
C {devices/lab_pin.sym} 4850 900 0 0 {name=l107 lab=net38}
C {devices/lab_pin.sym} 4930 900 0 1 {name=l108 lab=prdata[6]}
C {devices/lab_pin.sym} 170 1020 0 0 {name=l109 lab=net39}
C {devices/lab_pin.sym} 250 1020 0 1 {name=l110 lab=prdata[7]}
C {devices/lab_pin.sym} 690 1020 0 0 {name=l111 lab=net41}
C {devices/lab_pin.sym} 770 1020 0 1 {name=l112 lab=net40}
C {devices/lab_pin.sym} 1210 1020 0 0 {name=l113 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 1290 1020 0 1 {name=l114 lab=nc_clkload0_X}
C {devices/lab_pin.sym} 1730 1020 0 0 {name=l115 lab=clk}
C {devices/lab_pin.sym} 1810 1020 0 1 {name=l116 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2250 1020 0 0 {name=l117 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2330 1020 0 1 {name=l118 lab=clknet_1_0__leaf_clk}
C {devices/lab_pin.sym} 2770 1020 0 0 {name=l119 lab=clknet_0_clk}
C {devices/lab_pin.sym} 2850 1020 0 1 {name=l120 lab=clknet_1_1__leaf_clk}
C {devices/lab_pin.sym} 3290 1020 0 0 {name=l121 lab=swi}
C {devices/lab_pin.sym} 3370 1020 0 1 {name=l122 lab=net67}
C {devices/lab_pin.sym} 3810 1020 0 0 {name=l123 lab=irq_in[0]}
C {devices/lab_pin.sym} 3890 1020 0 1 {name=l124 lab=net1}
C {devices/lab_pin.sym} 4330 1020 0 0 {name=l125 lab=irq_in[1]}
C {devices/lab_pin.sym} 4410 1020 0 1 {name=l126 lab=net2}
C {devices/lab_pin.sym} 4850 1020 0 0 {name=l127 lab=irq_in[2]}
C {devices/lab_pin.sym} 4930 1020 0 1 {name=l128 lab=net3}
C {devices/lab_pin.sym} 170 1140 0 0 {name=l129 lab=irq_in[3]}
C {devices/lab_pin.sym} 250 1140 0 1 {name=l130 lab=net4}
C {devices/lab_pin.sym} 690 1140 0 0 {name=l131 lab=irq_in[4]}
C {devices/lab_pin.sym} 770 1140 0 1 {name=l132 lab=net5}
C {devices/lab_pin.sym} 1210 1140 0 0 {name=l133 lab=irq_in[5]}
C {devices/lab_pin.sym} 1290 1140 0 1 {name=l134 lab=net6}
C {devices/lab_pin.sym} 1730 1140 0 0 {name=l135 lab=irq_in[6]}
C {devices/lab_pin.sym} 1810 1140 0 1 {name=l136 lab=net7}
C {devices/lab_pin.sym} 2250 1140 0 0 {name=l137 lab=irq_in[7]}
C {devices/lab_pin.sym} 2330 1140 0 1 {name=l138 lab=net8}
C {devices/lab_pin.sym} 2770 1140 0 0 {name=l139 lab=paddr[10]}
C {devices/lab_pin.sym} 2850 1140 0 1 {name=l140 lab=net9}
C {devices/lab_pin.sym} 3290 1140 0 0 {name=l141 lab=paddr[11]}
C {devices/lab_pin.sym} 3370 1140 0 1 {name=l142 lab=net10}
C {devices/lab_pin.sym} 3810 1140 0 0 {name=l143 lab=paddr[2]}
C {devices/lab_pin.sym} 3890 1140 0 1 {name=l144 lab=net11}
C {devices/lab_pin.sym} 4330 1140 0 0 {name=l145 lab=paddr[3]}
C {devices/lab_pin.sym} 4410 1140 0 1 {name=l146 lab=net12}
C {devices/lab_pin.sym} 4850 1140 0 0 {name=l147 lab=paddr[4]}
C {devices/lab_pin.sym} 4930 1140 0 1 {name=l148 lab=net13}
C {devices/lab_pin.sym} 170 1260 0 0 {name=l149 lab=paddr[5]}
C {devices/lab_pin.sym} 250 1260 0 1 {name=l150 lab=net14}
C {devices/lab_pin.sym} 690 1260 0 0 {name=l151 lab=paddr[6]}
C {devices/lab_pin.sym} 770 1260 0 1 {name=l152 lab=net15}
C {devices/lab_pin.sym} 1210 1260 0 0 {name=l153 lab=paddr[7]}
C {devices/lab_pin.sym} 1290 1260 0 1 {name=l154 lab=net16}
C {devices/lab_pin.sym} 1730 1260 0 0 {name=l155 lab=paddr[8]}
C {devices/lab_pin.sym} 1810 1260 0 1 {name=l156 lab=net17}
C {devices/lab_pin.sym} 2250 1260 0 0 {name=l157 lab=paddr[9]}
C {devices/lab_pin.sym} 2330 1260 0 1 {name=l158 lab=net18}
C {devices/lab_pin.sym} 2770 1260 0 0 {name=l159 lab=penable}
C {devices/lab_pin.sym} 2850 1260 0 1 {name=l160 lab=net19}
C {devices/lab_pin.sym} 3290 1260 0 0 {name=l161 lab=psel}
C {devices/lab_pin.sym} 3370 1260 0 1 {name=l162 lab=net20}
C {devices/lab_pin.sym} 3810 1260 0 0 {name=l163 lab=pwdata[0]}
C {devices/lab_pin.sym} 3890 1260 0 1 {name=l164 lab=net21}
C {devices/lab_pin.sym} 4330 1260 0 0 {name=l165 lab=pwdata[1]}
C {devices/lab_pin.sym} 4410 1260 0 1 {name=l166 lab=net22}
C {devices/lab_pin.sym} 4850 1260 0 0 {name=l167 lab=pwdata[2]}
C {devices/lab_pin.sym} 4930 1260 0 1 {name=l168 lab=net23}
C {devices/lab_pin.sym} 170 1380 0 0 {name=l169 lab=pwdata[3]}
C {devices/lab_pin.sym} 250 1380 0 1 {name=l170 lab=net24}
C {devices/lab_pin.sym} 690 1380 0 0 {name=l171 lab=pwdata[4]}
C {devices/lab_pin.sym} 770 1380 0 1 {name=l172 lab=net25}
C {devices/lab_pin.sym} 1210 1380 0 0 {name=l173 lab=pwdata[5]}
C {devices/lab_pin.sym} 1290 1380 0 1 {name=l174 lab=net26}
C {devices/lab_pin.sym} 1730 1380 0 0 {name=l175 lab=pwdata[6]}
C {devices/lab_pin.sym} 1810 1380 0 1 {name=l176 lab=net27}
C {devices/lab_pin.sym} 2250 1380 0 0 {name=l177 lab=pwdata[7]}
C {devices/lab_pin.sym} 2330 1380 0 1 {name=l178 lab=net28}
C {devices/lab_pin.sym} 2770 1380 0 0 {name=l179 lab=pwrite}
C {devices/lab_pin.sym} 2850 1380 0 1 {name=l180 lab=net29}
C {devices/lab_pin.sym} 170 1650 0 0 {name=l181 lab=en_1_}
C {devices/lab_pin.sym} 170 1690 0 0 {name=l182 lab=net2}
C {devices/lab_pin.sym} 170 1730 0 0 {name=l183 lab=en_5_}
C {devices/lab_pin.sym} 170 1770 0 0 {name=l184 lab=net6}
C {devices/lab_pin.sym} 330 1710 0 1 {name=l185 lab=_009_}
C {devices/lab_pin.sym} 690 1650 0 0 {name=l186 lab=en_4_}
C {devices/lab_pin.sym} 690 1690 0 0 {name=l187 lab=net5}
C {devices/lab_pin.sym} 690 1730 0 0 {name=l188 lab=en_6_}
C {devices/lab_pin.sym} 690 1770 0 0 {name=l189 lab=net7}
C {devices/lab_pin.sym} 850 1710 0 1 {name=l190 lab=_011_}
C {devices/lab_pin.sym} 1210 1650 0 0 {name=l191 lab=net2}
C {devices/lab_pin.sym} 1210 1690 0 0 {name=l192 lab=_018_}
C {devices/lab_pin.sym} 1210 1730 0 0 {name=l193 lab=_019_}
C {devices/lab_pin.sym} 1210 1770 0 0 {name=l194 lab=en_1_}
C {devices/lab_pin.sym} 1370 1710 0 1 {name=l195 lab=_020_}
C {devices/lab_pin.sym} 1730 1650 0 0 {name=l196 lab=net3}
C {devices/lab_pin.sym} 1730 1690 0 0 {name=l197 lab=_018_}
C {devices/lab_pin.sym} 1730 1730 0 0 {name=l198 lab=_019_}
C {devices/lab_pin.sym} 1730 1770 0 0 {name=l199 lab=en_2_}
C {devices/lab_pin.sym} 1890 1710 0 1 {name=l200 lab=_021_}
C {devices/lab_pin.sym} 2250 1650 0 0 {name=l201 lab=net4}
C {devices/lab_pin.sym} 2250 1690 0 0 {name=l202 lab=_018_}
C {devices/lab_pin.sym} 2250 1730 0 0 {name=l203 lab=_019_}
C {devices/lab_pin.sym} 2250 1770 0 0 {name=l204 lab=en_3_}
C {devices/lab_pin.sym} 2410 1710 0 1 {name=l205 lab=_022_}
C {devices/lab_pin.sym} 2770 1650 0 0 {name=l206 lab=net5}
C {devices/lab_pin.sym} 2770 1690 0 0 {name=l207 lab=_018_}
C {devices/lab_pin.sym} 2770 1730 0 0 {name=l208 lab=_019_}
C {devices/lab_pin.sym} 2770 1770 0 0 {name=l209 lab=en_4_}
C {devices/lab_pin.sym} 2930 1710 0 1 {name=l210 lab=_023_}
C {devices/lab_pin.sym} 3290 1650 0 0 {name=l211 lab=net6}
C {devices/lab_pin.sym} 3290 1690 0 0 {name=l212 lab=_018_}
C {devices/lab_pin.sym} 3290 1730 0 0 {name=l213 lab=_019_}
C {devices/lab_pin.sym} 3290 1770 0 0 {name=l214 lab=en_5_}
C {devices/lab_pin.sym} 3450 1710 0 1 {name=l215 lab=_024_}
C {devices/lab_pin.sym} 3810 1650 0 0 {name=l216 lab=net7}
C {devices/lab_pin.sym} 3810 1690 0 0 {name=l217 lab=_018_}
C {devices/lab_pin.sym} 3810 1730 0 0 {name=l218 lab=_019_}
C {devices/lab_pin.sym} 3810 1770 0 0 {name=l219 lab=en_6_}
C {devices/lab_pin.sym} 3970 1710 0 1 {name=l220 lab=_025_}
C {devices/lab_pin.sym} 4330 1650 0 0 {name=l221 lab=en_1_}
C {devices/lab_pin.sym} 4330 1690 0 0 {name=l222 lab=net2}
C {devices/lab_pin.sym} 4330 1730 0 0 {name=l223 lab=_016_}
C {devices/lab_pin.sym} 4330 1770 0 0 {name=l224 lab=_020_}
C {devices/lab_pin.sym} 4490 1710 0 1 {name=l225 lab=net33}
C {devices/lab_pin.sym} 4850 1650 0 0 {name=l226 lab=en_2_}
C {devices/lab_pin.sym} 4850 1690 0 0 {name=l227 lab=net3}
C {devices/lab_pin.sym} 4850 1730 0 0 {name=l228 lab=_016_}
C {devices/lab_pin.sym} 4850 1770 0 0 {name=l229 lab=_021_}
C {devices/lab_pin.sym} 5010 1710 0 1 {name=l230 lab=net34}
C {devices/lab_pin.sym} 170 1910 0 0 {name=l231 lab=en_3_}
C {devices/lab_pin.sym} 170 1950 0 0 {name=l232 lab=net4}
C {devices/lab_pin.sym} 170 1990 0 0 {name=l233 lab=_016_}
C {devices/lab_pin.sym} 170 2030 0 0 {name=l234 lab=_022_}
C {devices/lab_pin.sym} 330 1970 0 1 {name=l235 lab=net35}
C {devices/lab_pin.sym} 690 1910 0 0 {name=l236 lab=en_4_}
C {devices/lab_pin.sym} 690 1950 0 0 {name=l237 lab=net5}
C {devices/lab_pin.sym} 690 1990 0 0 {name=l238 lab=_016_}
C {devices/lab_pin.sym} 690 2030 0 0 {name=l239 lab=_023_}
C {devices/lab_pin.sym} 850 1970 0 1 {name=l240 lab=net36}
C {devices/lab_pin.sym} 1210 1910 0 0 {name=l241 lab=en_5_}
C {devices/lab_pin.sym} 1210 1950 0 0 {name=l242 lab=net6}
C {devices/lab_pin.sym} 1210 1990 0 0 {name=l243 lab=_016_}
C {devices/lab_pin.sym} 1210 2030 0 0 {name=l244 lab=_024_}
C {devices/lab_pin.sym} 1370 1970 0 1 {name=l245 lab=net37}
C {devices/lab_pin.sym} 1730 1910 0 0 {name=l246 lab=en_6_}
C {devices/lab_pin.sym} 1730 1950 0 0 {name=l247 lab=net7}
C {devices/lab_pin.sym} 1730 1990 0 0 {name=l248 lab=_016_}
C {devices/lab_pin.sym} 1730 2030 0 0 {name=l249 lab=_025_}
C {devices/lab_pin.sym} 1890 1970 0 1 {name=l250 lab=net38}
C {devices/lab_pin.sym} 2250 1910 0 0 {name=l251 lab=en_0_}
C {devices/lab_pin.sym} 2250 1950 0 0 {name=l252 lab=net1}
C {devices/lab_pin.sym} 2250 1990 0 0 {name=l253 lab=_016_}
C {devices/lab_pin.sym} 2250 2030 0 0 {name=l254 lab=_015_}
C {devices/lab_pin.sym} 2250 2070 0 0 {name=l255 lab=swi}
C {devices/lab_pin.sym} 2410 1990 0 1 {name=l256 lab=_017_}
C {devices/lab_pin.sym} 2770 1910 0 0 {name=l257 lab=en_0_}
C {devices/lab_pin.sym} 2770 1950 0 0 {name=l258 lab=net1}
C {devices/lab_pin.sym} 2770 1990 0 0 {name=l259 lab=en_3_}
C {devices/lab_pin.sym} 2770 2030 0 0 {name=l260 lab=net4}
C {devices/lab_pin.sym} 2770 2070 0 0 {name=l261 lab=_009_}
C {devices/lab_pin.sym} 2930 1990 0 1 {name=l262 lab=_010_}
C {devices/lab_pin.sym} 3290 1910 0 0 {name=l263 lab=en_2_}
C {devices/lab_pin.sym} 3290 1950 0 0 {name=l264 lab=net3}
C {devices/lab_pin.sym} 3290 1990 0 0 {name=l265 lab=en_7_}
C {devices/lab_pin.sym} 3290 2030 0 0 {name=l266 lab=net8}
C {devices/lab_pin.sym} 3290 2070 0 0 {name=l267 lab=_011_}
C {devices/lab_pin.sym} 3450 1990 0 1 {name=l268 lab=_012_}
C {devices/lab_pin.sym} 3810 1910 0 0 {name=l269 lab=net1}
C {devices/lab_pin.sym} 3810 1950 0 0 {name=l270 lab=_018_}
C {devices/lab_pin.sym} 3810 1990 0 0 {name=l271 lab=_019_}
C {devices/lab_pin.sym} 3810 2030 0 0 {name=l272 lab=en_0_}
C {devices/lab_pin.sym} 3810 2070 0 0 {name=l273 lab=_017_}
C {devices/lab_pin.sym} 3970 1990 0 1 {name=l274 lab=net32}
C {devices/lab_pin.sym} 4330 1910 0 0 {name=l275 lab=net8}
C {devices/lab_pin.sym} 4330 1950 0 0 {name=l276 lab=_018_}
C {devices/lab_pin.sym} 4330 1990 0 0 {name=l277 lab=_019_}
C {devices/lab_pin.sym} 4330 2030 0 0 {name=l278 lab=en_7_}
C {devices/lab_pin.sym} 4330 2070 0 0 {name=l279 lab=_026_}
C {devices/lab_pin.sym} 4490 1990 0 1 {name=l280 lab=net39}
C {devices/lab_pin.sym} 4850 1910 0 0 {name=l281 lab=en_7_}
C {devices/lab_pin.sym} 4850 1950 0 0 {name=l282 lab=net8}
C {devices/lab_pin.sym} 4850 1990 0 0 {name=l283 lab=_016_}
C {devices/lab_pin.sym} 4970 1950 0 1 {name=l284 lab=_026_}
C {devices/lab_pin.sym} 170 2170 0 0 {name=l285 lab=net12}
C {devices/lab_pin.sym} 170 2210 0 0 {name=l286 lab=net11}
C {devices/lab_pin.sym} 170 2250 0 0 {name=l287 lab=_013_}
C {devices/lab_pin.sym} 170 2290 0 0 {name=l288 lab=_014_}
C {devices/lab_pin.sym} 290 2230 0 1 {name=l289 lab=_015_}
C {devices/lab_pin.sym} 690 2170 0 0 {name=l290 lab=net19}
C {devices/lab_pin.sym} 690 2210 0 0 {name=l291 lab=net20}
C {devices/lab_pin.sym} 690 2250 0 0 {name=l292 lab=net29}
C {devices/lab_pin.sym} 690 2290 0 0 {name=l293 lab=_015_}
C {devices/lab_pin.sym} 810 2230 0 1 {name=l294 lab=_028_}
C {devices/lab_pin.sym} 1210 2170 0 0 {name=l295 lab=net11}
C {devices/lab_pin.sym} 1210 2210 0 0 {name=l296 lab=_013_}
C {devices/lab_pin.sym} 1210 2250 0 0 {name=l297 lab=_014_}
C {devices/lab_pin.sym} 1210 2290 0 0 {name=l298 lab=net12}
C {devices/lab_pin.sym} 1330 2230 0 1 {name=l299 lab=_016_}
C {devices/lab_pin.sym} 1730 2170 0 0 {name=l300 lab=net12}
C {devices/lab_pin.sym} 1730 2210 0 0 {name=l301 lab=net11}
C {devices/lab_pin.sym} 1730 2250 0 0 {name=l302 lab=_013_}
C {devices/lab_pin.sym} 1730 2290 0 0 {name=l303 lab=_014_}
C {devices/lab_pin.sym} 1850 2230 0 1 {name=l304 lab=_019_}
C {devices/lab_pin.sym} 2250 2170 0 0 {name=l305 lab=net12}
C {devices/lab_pin.sym} 2250 2210 0 0 {name=l306 lab=net11}
C {devices/lab_pin.sym} 2250 2250 0 0 {name=l307 lab=_013_}
C {devices/lab_pin.sym} 2250 2290 0 0 {name=l308 lab=_014_}
C {devices/lab_pin.sym} 2370 2230 0 1 {name=l309 lab=_018_}
C {devices/lab_pin.sym} 2770 2170 0 0 {name=l310 lab=net21}
C {devices/lab_pin.sym} 2770 2210 0 0 {name=l311 lab=en_0_}
C {devices/lab_pin.sym} 2770 2250 1 0 {name=l312 lab=_027_}
C {devices/lab_pin.sym} 2850 2190 0 1 {name=l313 lab=_000_}
C {devices/lab_pin.sym} 3290 2170 0 0 {name=l314 lab=net22}
C {devices/lab_pin.sym} 3290 2210 0 0 {name=l315 lab=en_1_}
C {devices/lab_pin.sym} 3290 2250 1 0 {name=l316 lab=net41}
C {devices/lab_pin.sym} 3370 2190 0 1 {name=l317 lab=_001_}
C {devices/lab_pin.sym} 3810 2170 0 0 {name=l318 lab=net23}
C {devices/lab_pin.sym} 3810 2210 0 0 {name=l319 lab=en_2_}
C {devices/lab_pin.sym} 3810 2250 1 0 {name=l320 lab=net40}
C {devices/lab_pin.sym} 3890 2190 0 1 {name=l321 lab=_002_}
C {devices/lab_pin.sym} 4330 2170 0 0 {name=l322 lab=net24}
C {devices/lab_pin.sym} 4330 2210 0 0 {name=l323 lab=en_3_}
C {devices/lab_pin.sym} 4330 2250 1 0 {name=l324 lab=_027_}
C {devices/lab_pin.sym} 4410 2190 0 1 {name=l325 lab=_003_}
C {devices/lab_pin.sym} 4850 2170 0 0 {name=l326 lab=net25}
C {devices/lab_pin.sym} 4850 2210 0 0 {name=l327 lab=en_4_}
C {devices/lab_pin.sym} 4850 2250 1 0 {name=l328 lab=net40}
C {devices/lab_pin.sym} 4930 2190 0 1 {name=l329 lab=_004_}
C {devices/lab_pin.sym} 170 2430 0 0 {name=l330 lab=net26}
C {devices/lab_pin.sym} 170 2470 0 0 {name=l331 lab=en_5_}
C {devices/lab_pin.sym} 170 2510 1 0 {name=l332 lab=net41}
C {devices/lab_pin.sym} 250 2450 0 1 {name=l333 lab=_005_}
C {devices/lab_pin.sym} 690 2430 0 0 {name=l334 lab=net27}
C {devices/lab_pin.sym} 690 2470 0 0 {name=l335 lab=en_6_}
C {devices/lab_pin.sym} 690 2510 1 0 {name=l336 lab=net40}
C {devices/lab_pin.sym} 770 2450 0 1 {name=l337 lab=_006_}
C {devices/lab_pin.sym} 1210 2430 0 0 {name=l338 lab=net28}
C {devices/lab_pin.sym} 1210 2470 0 0 {name=l339 lab=en_7_}
C {devices/lab_pin.sym} 1210 2510 1 0 {name=l340 lab=net40}
C {devices/lab_pin.sym} 1290 2450 0 1 {name=l341 lab=_007_}
C {devices/lab_pin.sym} 1730 2430 0 0 {name=l342 lab=net67}
C {devices/lab_pin.sym} 1730 2470 0 0 {name=l343 lab=net21}
C {devices/lab_pin.sym} 1730 2510 1 0 {name=l344 lab=_028_}
C {devices/lab_pin.sym} 1810 2450 0 1 {name=l345 lab=_008_}
C {devices/lab_pin.sym} 2250 2430 0 0 {name=l346 lab=net19}
C {devices/lab_pin.sym} 2250 2470 0 0 {name=l347 lab=net20}
C {devices/lab_pin.sym} 2250 2510 0 0 {name=l348 lab=net29}
C {devices/lab_pin.sym} 2250 2550 0 0 {name=l349 lab=_019_}
C {devices/lab_pin.sym} 2370 2490 0 1 {name=l350 lab=_027_}
C {devices/lab_pin.sym} 2770 2430 0 0 {name=l351 lab=net14}
C {devices/lab_pin.sym} 2770 2470 0 0 {name=l352 lab=net13}
C {devices/lab_pin.sym} 2770 2510 0 0 {name=l353 lab=net10}
C {devices/lab_pin.sym} 2770 2550 0 0 {name=l354 lab=net9}
C {devices/lab_pin.sym} 2890 2490 0 1 {name=l355 lab=_013_}
C {devices/lab_pin.sym} 3290 2430 0 0 {name=l356 lab=net16}
C {devices/lab_pin.sym} 3290 2470 0 0 {name=l357 lab=net15}
C {devices/lab_pin.sym} 3290 2510 0 0 {name=l358 lab=net18}
C {devices/lab_pin.sym} 3290 2550 0 0 {name=l359 lab=net17}
C {devices/lab_pin.sym} 3410 2490 0 1 {name=l360 lab=_014_}
C {devices/lab_pin.sym} 3810 2430 0 0 {name=l361 lab=swi}
C {devices/lab_pin.sym} 3810 2470 0 0 {name=l362 lab=_010_}
C {devices/lab_pin.sym} 3810 2510 0 0 {name=l363 lab=_012_}
C {devices/lab_pin.sym} 3930 2470 0 1 {name=l364 lab=net31}
