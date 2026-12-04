v {xschem version=3.4.5 file_version=1.2
}
G {}
T {dig_uart: gate-level schematic of its hardened layout (LibreLane final netlist, 1211 logical cells; 1343 fill / decap / tap / diode cells not drawn). Written by scripts/gen_dig_gatesch.py: regenerate, do not edit.} -360 -200 0 0 0.6 0.6 {}
T {sequential (223)} 0 -60 0 0 0.5 0.5 {}
T {buffers and clock tree (379)} 0 1080 0 0 0.5 0.5 {}
T {logic (609)} 0 2680 0 0 0.5 0.5 {}
C {devices/ipin.sym} -360 0 0 0 {name=p1 lab=clk}
C {devices/ipin.sym} -360 40 0 0 {name=p2 lab=rst_n}
C {devices/ipin.sym} -360 80 0 0 {name=p3 lab=baud_div[15]}
C {devices/ipin.sym} -360 120 0 0 {name=p4 lab=baud_div[14]}
C {devices/ipin.sym} -360 160 0 0 {name=p5 lab=baud_div[13]}
C {devices/ipin.sym} -360 200 0 0 {name=p6 lab=baud_div[12]}
C {devices/ipin.sym} -360 240 0 0 {name=p7 lab=baud_div[11]}
C {devices/ipin.sym} -360 280 0 0 {name=p8 lab=baud_div[10]}
C {devices/ipin.sym} -360 320 0 0 {name=p9 lab=baud_div[9]}
C {devices/ipin.sym} -360 360 0 0 {name=p10 lab=baud_div[8]}
C {devices/ipin.sym} -360 400 0 0 {name=p11 lab=baud_div[7]}
C {devices/ipin.sym} -360 440 0 0 {name=p12 lab=baud_div[6]}
C {devices/ipin.sym} -360 480 0 0 {name=p13 lab=baud_div[5]}
C {devices/ipin.sym} -360 520 0 0 {name=p14 lab=baud_div[4]}
C {devices/ipin.sym} -360 560 0 0 {name=p15 lab=baud_div[3]}
C {devices/ipin.sym} -360 600 0 0 {name=p16 lab=baud_div[2]}
C {devices/ipin.sym} -360 640 0 0 {name=p17 lab=baud_div[1]}
C {devices/ipin.sym} -360 680 0 0 {name=p18 lab=baud_div[0]}
C {devices/ipin.sym} -360 720 0 0 {name=p19 lab=tx_en}
C {devices/ipin.sym} -360 760 0 0 {name=p20 lab=rx_en}
C {devices/ipin.sym} -360 800 0 0 {name=p21 lab=tx_wdata[7]}
C {devices/ipin.sym} -360 840 0 0 {name=p22 lab=tx_wdata[6]}
C {devices/ipin.sym} -360 880 0 0 {name=p23 lab=tx_wdata[5]}
C {devices/ipin.sym} -360 920 0 0 {name=p24 lab=tx_wdata[4]}
C {devices/ipin.sym} -360 960 0 0 {name=p25 lab=tx_wdata[3]}
C {devices/ipin.sym} -360 1000 0 0 {name=p26 lab=tx_wdata[2]}
C {devices/ipin.sym} -360 1040 0 0 {name=p27 lab=tx_wdata[1]}
C {devices/ipin.sym} -360 1080 0 0 {name=p28 lab=tx_wdata[0]}
C {devices/ipin.sym} -360 1120 0 0 {name=p29 lab=tx_push}
C {devices/opin.sym} 17840 0 0 0 {name=p30 lab=tx_full}
C {devices/opin.sym} 17840 40 0 0 {name=p31 lab=tx_empty}
C {devices/opin.sym} 17840 80 0 0 {name=p32 lab=tx_idle}
C {devices/opin.sym} 17840 120 0 0 {name=p33 lab=rx_rdata[7]}
C {devices/opin.sym} 17840 160 0 0 {name=p34 lab=rx_rdata[6]}
C {devices/opin.sym} 17840 200 0 0 {name=p35 lab=rx_rdata[5]}
C {devices/opin.sym} 17840 240 0 0 {name=p36 lab=rx_rdata[4]}
C {devices/opin.sym} 17840 280 0 0 {name=p37 lab=rx_rdata[3]}
C {devices/opin.sym} 17840 320 0 0 {name=p38 lab=rx_rdata[2]}
C {devices/opin.sym} 17840 360 0 0 {name=p39 lab=rx_rdata[1]}
C {devices/opin.sym} 17840 400 0 0 {name=p40 lab=rx_rdata[0]}
C {devices/ipin.sym} -360 1160 0 0 {name=p41 lab=rx_pop}
C {devices/opin.sym} 17840 440 0 0 {name=p42 lab=rx_empty}
C {devices/opin.sym} 17840 480 0 0 {name=p43 lab=rx_full}
C {devices/opin.sym} 17840 520 0 0 {name=p44 lab=frame_err}
C {devices/opin.sym} 17840 560 0 0 {name=p45 lab=overrun}
C {devices/ipin.sym} -360 1200 0 0 {name=p46 lab=frame_err_clr}
C {devices/ipin.sym} -360 1240 0 0 {name=p47 lab=overrun_clr}
C {devices/opin.sym} 17840 600 0 0 {name=p48 lab=txd}
C {devices/ipin.sym} -360 1280 0 0 {name=p49 lab=rxd}
C {devices/iopin.sym} 17840 640 0 0 {name=p50 lab=VPWR}
C {devices/iopin.sym} 17840 680 0 0 {name=p51 lab=VGND}
C {sky130_stdcells/dfrtp_2.sym} 260 30 0 0 {name=x_1240_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 30 0 0 {name=x_1241_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1300 30 0 0 {name=x_1242_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1820 30 0 0 {name=x_1243_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2340 30 0 0 {name=x_1244_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2860 30 0 0 {name=x_1245_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3380 30 0 0 {name=x_1246_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3900 30 0 0 {name=x_1247_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4420 30 0 0 {name=x_1248_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4940 30 0 0 {name=x_1249_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5460 30 0 0 {name=x_1250_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5980 30 0 0 {name=x_1251_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6500 30 0 0 {name=x_1252_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7020 30 0 0 {name=x_1253_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7540 30 0 0 {name=x_1254_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8060 30 0 0 {name=x_1255_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8580 30 0 0 {name=x_1256_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9100 30 0 0 {name=x_1257_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9620 30 0 0 {name=x_1258_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10140 30 0 0 {name=x_1259_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10660 30 0 0 {name=x_1260_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 11180 30 0 0 {name=x_1261_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 11700 30 0 0 {name=x_1262_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 12220 30 0 0 {name=x_1263_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 12740 30 0 0 {name=x_1264_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 13260 30 0 0 {name=x_1265_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 13780 30 0 0 {name=x_1266_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 14300 30 0 0 {name=x_1267_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 14820 30 0 0 {name=x_1268_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 15340 30 0 0 {name=x_1269_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 15860 30 0 0 {name=x_1270_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 16380 30 0 0 {name=x_1271_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 16900 30 0 0 {name=x_1272_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 17420 30 0 0 {name=x_1273_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 260 170 0 0 {name=x_1274_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 170 0 0 {name=x_1275_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1300 170 0 0 {name=x_1276_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1820 170 0 0 {name=x_1277_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2340 170 0 0 {name=x_1278_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2860 170 0 0 {name=x_1279_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3380 170 0 0 {name=x_1280_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3900 170 0 0 {name=x_1281_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4420 170 0 0 {name=x_1282_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4940 170 0 0 {name=x_1283_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5460 170 0 0 {name=x_1284_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5980 170 0 0 {name=x_1285_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6500 170 0 0 {name=x_1286_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7020 170 0 0 {name=x_1287_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7540 170 0 0 {name=x_1288_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8060 170 0 0 {name=x_1289_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 8580 170 0 0 {name=x_1290_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9100 170 0 0 {name=x_1291_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 9620 170 0 0 {name=x_1292_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10140 170 0 0 {name=x_1293_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 10660 170 0 0 {name=x_1294_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 11180 170 0 0 {name=x_1295_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 11700 170 0 0 {name=x_1296_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 12220 170 0 0 {name=x_1297_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 12740 170 0 0 {name=x_1298_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 13260 170 0 0 {name=x_1300_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 13780 170 0 0 {name=x_1301_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 14300 170 0 0 {name=x_1302_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 14820 170 0 0 {name=x_1303_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 15340 170 0 0 {name=x_1304_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 15860 170 0 0 {name=x_1305_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 16380 170 0 0 {name=x_1306_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 16900 170 0 0 {name=x_1309_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 17420 170 0 0 {name=x_1310_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 260 310 0 0 {name=x_1311_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 780 310 0 0 {name=x_1312_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1300 310 0 0 {name=x_1313_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 1820 310 0 0 {name=x_1314_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2340 310 0 0 {name=x_1315_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 2860 310 0 0 {name=x_1316_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3380 310 0 0 {name=x_1317_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 3900 310 0 0 {name=x_1318_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4420 310 0 0 {name=x_1319_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 4940 310 0 0 {name=x_1320_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5460 310 0 0 {name=x_1321_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 5980 310 0 0 {name=x_1322_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 6500 310 0 0 {name=x_1323_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7020 310 0 0 {name=x_1324_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfrtp_2.sym} 7540 310 0 0 {name=x_1325_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 8060 310 0 0 {name=x_1299_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 8580 310 0 0 {name=x_1307_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 9100 310 0 0 {name=x_1308_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 9620 310 0 0 {name=x_1326_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 10140 310 0 0 {name=x_1327_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 10660 310 0 0 {name=x_1328_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 11180 310 0 0 {name=x_1329_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 11700 310 0 0 {name=x_1330_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 12220 310 0 0 {name=x_1331_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 12740 310 0 0 {name=x_1332_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 13260 310 0 0 {name=x_1333_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfstp_2.sym} 13780 310 0 0 {name=x_1334_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14300 300 0 0 {name=x_1204_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14820 300 0 0 {name=x_1205_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15340 300 0 0 {name=x_1206_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15860 300 0 0 {name=x_1207_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 16380 300 0 0 {name=x_1208_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 16900 300 0 0 {name=x_1209_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 17420 300 0 0 {name=x_1210_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 260 440 0 0 {name=x_1211_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 780 440 0 0 {name=x_1212_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1300 440 0 0 {name=x_1213_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1820 440 0 0 {name=x_1214_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2340 440 0 0 {name=x_1215_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2860 440 0 0 {name=x_1216_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3380 440 0 0 {name=x_1217_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3900 440 0 0 {name=x_1218_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4420 440 0 0 {name=x_1219_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4940 440 0 0 {name=x_1220_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5460 440 0 0 {name=x_1221_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5980 440 0 0 {name=x_1222_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6500 440 0 0 {name=x_1223_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7020 440 0 0 {name=x_1224_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7540 440 0 0 {name=x_1225_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8060 440 0 0 {name=x_1226_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8580 440 0 0 {name=x_1227_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9100 440 0 0 {name=x_1228_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9620 440 0 0 {name=x_1229_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10140 440 0 0 {name=x_1230_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10660 440 0 0 {name=x_1231_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11180 440 0 0 {name=x_1232_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11700 440 0 0 {name=x_1233_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12220 440 0 0 {name=x_1234_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12740 440 0 0 {name=x_1235_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13260 440 0 0 {name=x_1236_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13780 440 0 0 {name=x_1237_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14300 440 0 0 {name=x_1238_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14820 440 0 0 {name=x_1239_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15340 440 0 0 {name=x_1335_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15860 440 0 0 {name=x_1336_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 16380 440 0 0 {name=x_1337_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 16900 440 0 0 {name=x_1338_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 17420 440 0 0 {name=x_1339_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 260 580 0 0 {name=x_1340_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 780 580 0 0 {name=x_1341_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1300 580 0 0 {name=x_1342_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1820 580 0 0 {name=x_1343_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2340 580 0 0 {name=x_1344_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2860 580 0 0 {name=x_1345_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3380 580 0 0 {name=x_1346_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3900 580 0 0 {name=x_1347_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4420 580 0 0 {name=x_1348_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4940 580 0 0 {name=x_1349_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5460 580 0 0 {name=x_1350_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5980 580 0 0 {name=x_1351_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6500 580 0 0 {name=x_1352_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7020 580 0 0 {name=x_1353_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7540 580 0 0 {name=x_1354_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8060 580 0 0 {name=x_1355_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8580 580 0 0 {name=x_1356_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9100 580 0 0 {name=x_1357_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9620 580 0 0 {name=x_1358_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10140 580 0 0 {name=x_1359_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10660 580 0 0 {name=x_1360_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11180 580 0 0 {name=x_1361_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11700 580 0 0 {name=x_1362_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12220 580 0 0 {name=x_1363_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12740 580 0 0 {name=x_1364_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13260 580 0 0 {name=x_1365_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13780 580 0 0 {name=x_1366_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14300 580 0 0 {name=x_1367_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14820 580 0 0 {name=x_1368_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15340 580 0 0 {name=x_1369_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15860 580 0 0 {name=x_1370_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 16380 580 0 0 {name=x_1371_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 16900 580 0 0 {name=x_1372_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 17420 580 0 0 {name=x_1373_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 260 720 0 0 {name=x_1374_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 780 720 0 0 {name=x_1375_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1300 720 0 0 {name=x_1376_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1820 720 0 0 {name=x_1377_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2340 720 0 0 {name=x_1378_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2860 720 0 0 {name=x_1379_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3380 720 0 0 {name=x_1380_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3900 720 0 0 {name=x_1381_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4420 720 0 0 {name=x_1382_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4940 720 0 0 {name=x_1383_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5460 720 0 0 {name=x_1384_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5980 720 0 0 {name=x_1385_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6500 720 0 0 {name=x_1386_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7020 720 0 0 {name=x_1387_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7540 720 0 0 {name=x_1388_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8060 720 0 0 {name=x_1389_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8580 720 0 0 {name=x_1390_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9100 720 0 0 {name=x_1391_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9620 720 0 0 {name=x_1392_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10140 720 0 0 {name=x_1393_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 10660 720 0 0 {name=x_1394_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11180 720 0 0 {name=x_1395_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 11700 720 0 0 {name=x_1396_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12220 720 0 0 {name=x_1397_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 12740 720 0 0 {name=x_1398_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13260 720 0 0 {name=x_1399_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 13780 720 0 0 {name=x_1400_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14300 720 0 0 {name=x_1401_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 14820 720 0 0 {name=x_1402_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15340 720 0 0 {name=x_1403_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 15860 720 0 0 {name=x_1404_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 16380 720 0 0 {name=x_1405_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 16900 720 0 0 {name=x_1406_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 17420 720 0 0 {name=x_1407_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 260 860 0 0 {name=x_1408_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 780 860 0 0 {name=x_1409_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1300 860 0 0 {name=x_1410_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 1820 860 0 0 {name=x_1411_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2340 860 0 0 {name=x_1412_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 2860 860 0 0 {name=x_1413_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3380 860 0 0 {name=x_1414_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 3900 860 0 0 {name=x_1415_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4420 860 0 0 {name=x_1416_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 4940 860 0 0 {name=x_1417_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5460 860 0 0 {name=x_1418_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 5980 860 0 0 {name=x_1419_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 6500 860 0 0 {name=x_1420_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7020 860 0 0 {name=x_1421_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 7540 860 0 0 {name=x_1422_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8060 860 0 0 {name=x_1423_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 8580 860 0 0 {name=x_1424_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9100 860 0 0 {name=x_1425_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dfxtp_2.sym} 9620 860 0 0 {name=x_1426_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 210 1160 0 0 {name=xload_slew82 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 730 1160 0 0 {name=xload_slew84 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1250 1160 0 0 {name=xload_slew93 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 1770 1160 0 0 {name=xmax_cap49 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_2.sym} 2290 1160 0 0 {name=xwire66 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 2810 1160 0 0 {name=xload_slew86 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 3330 1160 0 0 {name=xload_slew88 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 3850 1160 0 0 {name=xload_slew95 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/buf_4.sym} 4370 1160 0 0 {name=xload_slew97 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/bufinv_16.sym} 4890 1160 0 0 {name=xclkload2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5410 1160 0 0 {name=xfanout52 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5930 1160 0 0 {name=xfanout54 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6450 1160 0 0 {name=xfanout58 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6970 1160 0 0 {name=xfanout67 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7490 1160 0 0 {name=xfanout68 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8010 1160 0 0 {name=xfanout69 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8530 1160 0 0 {name=xfanout70 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9050 1160 0 0 {name=xfanout71 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9570 1160 0 0 {name=xfanout72 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 10090 1160 0 0 {name=xfanout73 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 10610 1160 0 0 {name=xfanout74 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 11130 1160 0 0 {name=xfanout76 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 11650 1160 0 0 {name=xfanout77 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 12170 1160 0 0 {name=xfanout78 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 12690 1160 0 0 {name=xfanout79 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 13210 1160 0 0 {name=xfanout91 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 13730 1160 0 0 {name=xinput20 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 14250 1160 0 0 {name=xmax_cap56 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 14770 1160 0 0 {name=xmax_cap57 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 15290 1160 0 0 {name=xmax_cap59 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 15810 1160 0 0 {name=xmax_cap60 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 16330 1160 0 0 {name=xmax_cap62 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 16850 1160 0 0 {name=xmax_cap63 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 17370 1160 0 0 {name=xmax_cap65 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 210 1280 0 0 {name=xmax_cap343 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 730 1280 0 0 {name=xoutput33 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1250 1280 0 0 {name=xoutput34 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 1770 1280 0 0 {name=xoutput35 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2290 1280 0 0 {name=xoutput36 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 2810 1280 0 0 {name=xoutput37 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3330 1280 0 0 {name=xoutput38 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 3850 1280 0 0 {name=xoutput39 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4370 1280 0 0 {name=xoutput40 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 4890 1280 0 0 {name=xoutput41 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5410 1280 0 0 {name=xoutput42 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 5930 1280 0 0 {name=xoutput43 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6450 1280 0 0 {name=xoutput44 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 6970 1280 0 0 {name=xoutput45 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 7490 1280 0 0 {name=xoutput46 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8010 1280 0 0 {name=xoutput47 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 8530 1280 0 0 {name=xoutput48 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_2.sym} 9050 1280 0 0 {name=xwire55 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 9570 1280 0 0 {name=xclkload0 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 10090 1280 0 0 {name=xclkload5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 10610 1280 0 0 {name=xload_slew101 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_4.sym} 11130 1280 0 0 {name=xwire90 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 11650 1280 0 0 {name=xclkbuf_leaf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 12170 1280 0 0 {name=xclkbuf_leaf_1_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 12690 1280 0 0 {name=xclkbuf_leaf_2_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 13210 1280 0 0 {name=xclkbuf_leaf_3_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 13730 1280 0 0 {name=xclkbuf_leaf_4_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 14250 1280 0 0 {name=xclkbuf_leaf_5_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 14770 1280 0 0 {name=xclkbuf_leaf_6_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 15290 1280 0 0 {name=xclkbuf_leaf_7_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 15810 1280 0 0 {name=xclkbuf_leaf_8_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 16330 1280 0 0 {name=xclkbuf_leaf_9_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 16850 1280 0 0 {name=xclkbuf_leaf_10_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 17370 1280 0 0 {name=xclkbuf_leaf_11_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 210 1400 0 0 {name=xclkbuf_leaf_12_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 730 1400 0 0 {name=xclkbuf_leaf_13_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 1250 1400 0 0 {name=xclkbuf_leaf_14_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 1770 1400 0 0 {name=xclkbuf_leaf_15_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 2290 1400 0 0 {name=xclkbuf_leaf_16_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 2810 1400 0 0 {name=xclkbuf_leaf_17_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 3330 1400 0 0 {name=xclkbuf_leaf_18_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 3850 1400 0 0 {name=xclkbuf_leaf_19_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 4370 1400 0 0 {name=xclkbuf_leaf_20_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 4890 1400 0 0 {name=xclkbuf_leaf_21_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 5410 1400 0 0 {name=xclkbuf_leaf_22_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 5930 1400 0 0 {name=xclkbuf_leaf_23_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 6450 1400 0 0 {name=xclkload3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 6970 1400 0 0 {name=xclkload4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_8.sym} 7490 1400 0 0 {name=xclkload6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 8010 1400 0 0 {name=xclkbuf_0_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 8530 1400 0 0 {name=xclkbuf_2_0__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 9050 1400 0 0 {name=xclkbuf_2_1__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 9570 1400 0 0 {name=xclkbuf_2_2__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkbuf_16.sym} 10090 1400 0 0 {name=xclkbuf_2_3__f_clk VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/clkinvlp_4.sym} 10610 1400 0 0 {name=xclkload1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11130 1400 0 0 {name=xfanout50 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11650 1400 0 0 {name=xfanout51 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12170 1400 0 0 {name=xfanout53 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12690 1400 0 0 {name=xfanout75 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13210 1400 0 0 {name=xfanout80 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13730 1400 0 0 {name=xfanout81 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14250 1400 0 0 {name=xfanout83 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14770 1400 0 0 {name=xfanout85 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15290 1400 0 0 {name=xfanout87 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15810 1400 0 0 {name=xfanout89 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16330 1400 0 0 {name=xfanout92 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16850 1400 0 0 {name=xfanout94 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17370 1400 0 0 {name=xfanout96 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 1520 0 0 {name=xfanout98 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 1520 0 0 {name=xfanout99 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 1520 0 0 {name=xfanout100 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 1520 0 0 {name=xhold102 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 1520 0 0 {name=xhold103 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 1520 0 0 {name=xhold104 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 1520 0 0 {name=xhold105 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1520 0 0 {name=xhold106 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1520 0 0 {name=xhold107 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 1520 0 0 {name=xhold108 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 1520 0 0 {name=xhold109 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 1520 0 0 {name=xhold110 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 1520 0 0 {name=xhold111 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 1520 0 0 {name=xhold112 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 1520 0 0 {name=xhold113 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8010 1520 0 0 {name=xhold114 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8530 1520 0 0 {name=xhold115 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9050 1520 0 0 {name=xhold116 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9570 1520 0 0 {name=xhold117 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10090 1520 0 0 {name=xhold118 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10610 1520 0 0 {name=xhold119 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11130 1520 0 0 {name=xhold120 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11650 1520 0 0 {name=xhold121 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12170 1520 0 0 {name=xhold122 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12690 1520 0 0 {name=xhold123 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13210 1520 0 0 {name=xhold124 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13730 1520 0 0 {name=xhold125 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14250 1520 0 0 {name=xhold126 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14770 1520 0 0 {name=xhold127 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15290 1520 0 0 {name=xhold128 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15810 1520 0 0 {name=xhold129 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16330 1520 0 0 {name=xhold130 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16850 1520 0 0 {name=xhold131 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17370 1520 0 0 {name=xhold132 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 1640 0 0 {name=xhold133 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 1640 0 0 {name=xhold134 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 1640 0 0 {name=xhold135 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 1640 0 0 {name=xhold136 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 1640 0 0 {name=xhold137 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 1640 0 0 {name=xhold138 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 1640 0 0 {name=xhold139 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1640 0 0 {name=xhold140 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1640 0 0 {name=xhold141 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 1640 0 0 {name=xhold142 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 1640 0 0 {name=xhold143 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 1640 0 0 {name=xhold144 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 1640 0 0 {name=xhold145 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 1640 0 0 {name=xhold146 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 1640 0 0 {name=xhold147 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8010 1640 0 0 {name=xhold148 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8530 1640 0 0 {name=xhold149 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9050 1640 0 0 {name=xhold150 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9570 1640 0 0 {name=xhold151 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10090 1640 0 0 {name=xhold152 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10610 1640 0 0 {name=xhold153 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11130 1640 0 0 {name=xhold154 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11650 1640 0 0 {name=xhold155 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12170 1640 0 0 {name=xhold156 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12690 1640 0 0 {name=xhold157 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13210 1640 0 0 {name=xhold158 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13730 1640 0 0 {name=xhold159 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14250 1640 0 0 {name=xhold160 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14770 1640 0 0 {name=xhold161 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15290 1640 0 0 {name=xhold162 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15810 1640 0 0 {name=xhold163 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16330 1640 0 0 {name=xhold164 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16850 1640 0 0 {name=xhold165 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17370 1640 0 0 {name=xhold166 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 1760 0 0 {name=xhold167 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 1760 0 0 {name=xhold168 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 1760 0 0 {name=xhold169 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 1760 0 0 {name=xhold170 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 1760 0 0 {name=xhold171 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 1760 0 0 {name=xhold172 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 1760 0 0 {name=xhold173 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1760 0 0 {name=xhold174 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1760 0 0 {name=xhold175 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 1760 0 0 {name=xhold176 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 1760 0 0 {name=xhold177 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 1760 0 0 {name=xhold178 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 1760 0 0 {name=xhold179 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 1760 0 0 {name=xhold180 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 1760 0 0 {name=xhold181 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8010 1760 0 0 {name=xhold182 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8530 1760 0 0 {name=xhold183 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9050 1760 0 0 {name=xhold184 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9570 1760 0 0 {name=xhold185 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10090 1760 0 0 {name=xhold186 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10610 1760 0 0 {name=xhold187 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11130 1760 0 0 {name=xhold188 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11650 1760 0 0 {name=xhold189 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12170 1760 0 0 {name=xhold190 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12690 1760 0 0 {name=xhold191 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13210 1760 0 0 {name=xhold192 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13730 1760 0 0 {name=xhold193 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14250 1760 0 0 {name=xhold194 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14770 1760 0 0 {name=xhold195 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15290 1760 0 0 {name=xhold196 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15810 1760 0 0 {name=xhold197 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16330 1760 0 0 {name=xhold198 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16850 1760 0 0 {name=xhold199 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17370 1760 0 0 {name=xhold200 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 1880 0 0 {name=xhold201 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 1880 0 0 {name=xhold202 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 1880 0 0 {name=xhold203 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 1880 0 0 {name=xhold204 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 1880 0 0 {name=xhold205 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 1880 0 0 {name=xhold206 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 1880 0 0 {name=xhold207 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 1880 0 0 {name=xhold208 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 1880 0 0 {name=xhold209 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 1880 0 0 {name=xhold210 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 1880 0 0 {name=xhold211 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 1880 0 0 {name=xhold212 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 1880 0 0 {name=xhold213 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 1880 0 0 {name=xhold214 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 1880 0 0 {name=xhold215 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8010 1880 0 0 {name=xhold216 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8530 1880 0 0 {name=xhold217 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9050 1880 0 0 {name=xhold218 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9570 1880 0 0 {name=xhold219 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10090 1880 0 0 {name=xhold220 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10610 1880 0 0 {name=xhold221 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11130 1880 0 0 {name=xhold222 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11650 1880 0 0 {name=xhold223 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12170 1880 0 0 {name=xhold224 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12690 1880 0 0 {name=xhold225 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13210 1880 0 0 {name=xhold226 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13730 1880 0 0 {name=xhold227 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14250 1880 0 0 {name=xhold228 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14770 1880 0 0 {name=xhold229 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15290 1880 0 0 {name=xhold230 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15810 1880 0 0 {name=xhold231 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16330 1880 0 0 {name=xhold232 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16850 1880 0 0 {name=xhold233 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17370 1880 0 0 {name=xhold234 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 2000 0 0 {name=xhold235 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 2000 0 0 {name=xhold236 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 2000 0 0 {name=xhold237 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 2000 0 0 {name=xhold238 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 2000 0 0 {name=xhold239 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 2000 0 0 {name=xhold240 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 2000 0 0 {name=xhold241 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 2000 0 0 {name=xhold242 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 2000 0 0 {name=xhold243 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 2000 0 0 {name=xhold244 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 2000 0 0 {name=xhold245 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 2000 0 0 {name=xhold246 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 2000 0 0 {name=xhold247 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 2000 0 0 {name=xhold248 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 2000 0 0 {name=xhold249 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8010 2000 0 0 {name=xhold250 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8530 2000 0 0 {name=xhold251 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9050 2000 0 0 {name=xhold252 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9570 2000 0 0 {name=xhold253 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10090 2000 0 0 {name=xhold254 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10610 2000 0 0 {name=xhold255 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11130 2000 0 0 {name=xhold256 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11650 2000 0 0 {name=xhold257 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12170 2000 0 0 {name=xhold258 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12690 2000 0 0 {name=xhold259 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13210 2000 0 0 {name=xhold260 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13730 2000 0 0 {name=xhold261 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14250 2000 0 0 {name=xhold262 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14770 2000 0 0 {name=xhold263 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15290 2000 0 0 {name=xhold264 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15810 2000 0 0 {name=xhold265 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16330 2000 0 0 {name=xhold266 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16850 2000 0 0 {name=xhold267 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17370 2000 0 0 {name=xhold268 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 2120 0 0 {name=xhold269 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 2120 0 0 {name=xhold270 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 2120 0 0 {name=xhold271 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 2120 0 0 {name=xhold272 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 2120 0 0 {name=xhold273 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 2120 0 0 {name=xhold274 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 2120 0 0 {name=xhold275 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 2120 0 0 {name=xhold276 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 2120 0 0 {name=xhold277 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 2120 0 0 {name=xhold278 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 2120 0 0 {name=xhold279 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 2120 0 0 {name=xhold280 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 2120 0 0 {name=xhold281 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 2120 0 0 {name=xhold282 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 2120 0 0 {name=xhold283 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8010 2120 0 0 {name=xhold284 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8530 2120 0 0 {name=xhold285 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9050 2120 0 0 {name=xhold286 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9570 2120 0 0 {name=xhold287 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10090 2120 0 0 {name=xhold288 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10610 2120 0 0 {name=xhold289 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11130 2120 0 0 {name=xhold290 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11650 2120 0 0 {name=xhold291 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12170 2120 0 0 {name=xhold292 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12690 2120 0 0 {name=xhold293 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13210 2120 0 0 {name=xhold294 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13730 2120 0 0 {name=xhold295 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14250 2120 0 0 {name=xhold296 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14770 2120 0 0 {name=xhold297 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15290 2120 0 0 {name=xhold298 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15810 2120 0 0 {name=xhold299 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16330 2120 0 0 {name=xhold300 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16850 2120 0 0 {name=xhold301 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17370 2120 0 0 {name=xhold302 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 2240 0 0 {name=xhold303 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 2240 0 0 {name=xhold304 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 2240 0 0 {name=xhold305 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 2240 0 0 {name=xhold306 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 2240 0 0 {name=xhold307 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 2240 0 0 {name=xhold308 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 2240 0 0 {name=xhold309 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 2240 0 0 {name=xhold310 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 2240 0 0 {name=xhold311 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 2240 0 0 {name=xhold312 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 2240 0 0 {name=xhold313 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 2240 0 0 {name=xhold314 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 2240 0 0 {name=xhold315 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 2240 0 0 {name=xhold316 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 2240 0 0 {name=xhold317 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8010 2240 0 0 {name=xhold318 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8530 2240 0 0 {name=xhold319 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9050 2240 0 0 {name=xhold320 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9570 2240 0 0 {name=xhold321 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10090 2240 0 0 {name=xhold322 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10610 2240 0 0 {name=xhold323 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11130 2240 0 0 {name=xhold324 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11650 2240 0 0 {name=xhold325 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12170 2240 0 0 {name=xhold326 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12690 2240 0 0 {name=xhold327 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13210 2240 0 0 {name=xhold328 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13730 2240 0 0 {name=xhold329 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14250 2240 0 0 {name=xhold330 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14770 2240 0 0 {name=xhold331 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15290 2240 0 0 {name=xhold332 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15810 2240 0 0 {name=xhold333 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16330 2240 0 0 {name=xhold334 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16850 2240 0 0 {name=xhold335 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17370 2240 0 0 {name=xhold336 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 2360 0 0 {name=xhold337 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 2360 0 0 {name=xhold338 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 2360 0 0 {name=xhold339 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1770 2360 0 0 {name=xhold340 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2290 2360 0 0 {name=xhold341 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 2810 2360 0 0 {name=xhold342 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3330 2360 0 0 {name=xinput1 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 3850 2360 0 0 {name=xinput2 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4370 2360 0 0 {name=xinput3 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 4890 2360 0 0 {name=xinput4 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5410 2360 0 0 {name=xinput5 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 5930 2360 0 0 {name=xinput6 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6450 2360 0 0 {name=xinput7 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 6970 2360 0 0 {name=xinput8 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 7490 2360 0 0 {name=xinput9 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8010 2360 0 0 {name=xinput10 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 8530 2360 0 0 {name=xinput11 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9050 2360 0 0 {name=xinput12 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 9570 2360 0 0 {name=xinput13 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10090 2360 0 0 {name=xinput14 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 10610 2360 0 0 {name=xinput15 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11130 2360 0 0 {name=xinput16 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 11650 2360 0 0 {name=xinput17 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12170 2360 0 0 {name=xinput18 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 12690 2360 0 0 {name=xinput19 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13210 2360 0 0 {name=xinput21 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 13730 2360 0 0 {name=xinput22 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14250 2360 0 0 {name=xinput23 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 14770 2360 0 0 {name=xinput24 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15290 2360 0 0 {name=xinput25 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 15810 2360 0 0 {name=xinput26 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16330 2360 0 0 {name=xinput27 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 16850 2360 0 0 {name=xinput28 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 17370 2360 0 0 {name=xinput29 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 210 2480 0 0 {name=xinput30 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 730 2480 0 0 {name=xinput31 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlygate4sd3_1.sym} 1250 2480 0 0 {name=xinput32 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlymetal6s2s_1.sym} 1770 2480 0 0 {name=xmax_cap61 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/dlymetal6s2s_1.sym} 2290 2480 0 0 {name=xwire64 VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 250 2810 0 0 {name=x_0686_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2bb2o_2.sym} 770 2810 0 0 {name=x_1043_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21bo_2.sym} 1290 2790 0 0 {name=x_0894_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 1810 2790 0 0 {name=x_0718_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 2330 2790 0 0 {name=x_0751_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 2850 2790 0 0 {name=x_0789_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 3370 2790 0 0 {name=x_0921_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 3890 2790 0 0 {name=x_0951_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 4410 2790 0 0 {name=x_0954_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 4930 2790 0 0 {name=x_1029_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21o_2.sym} 5450 2790 0 0 {name=x_1045_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 5970 2790 0 0 {name=x_0658_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 6490 2790 0 0 {name=x_0743_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 7010 2790 0 0 {name=x_0779_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 7530 2790 0 0 {name=x_0917_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 8050 2790 0 0 {name=x_0940_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 8570 2790 0 0 {name=x_0977_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 9090 2790 0 0 {name=x_0998_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 9610 2790 0 0 {name=x_1007_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a21oi_2.sym} 10130 2790 0 0 {name=x_1037_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 10650 2810 0 0 {name=x_0635_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 11170 2810 0 0 {name=x_0638_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 11690 2810 0 0 {name=x_0641_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 12210 2810 0 0 {name=x_0651_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 12730 2810 0 0 {name=x_0655_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 13250 2810 0 0 {name=x_0740_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 13770 2810 0 0 {name=x_0753_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 14290 2810 0 0 {name=x_0773_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 14810 2810 0 0 {name=x_0899_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 15330 2810 0 0 {name=x_0955_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22o_2.sym} 15850 2810 0 0 {name=x_1040_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a22oi_2.sym} 16370 2810 0 0 {name=x_1006_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 16890 2810 0 0 {name=x_0689_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 17410 2810 0 0 {name=x_0727_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 250 3110 0 0 {name=x_0735_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 770 3110 0 0 {name=x_0945_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 1290 3110 0 0 {name=x_0963_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 1810 3110 0 0 {name=x_0999_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 2330 3110 0 0 {name=x_1012_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31o_2.sym} 2850 3110 0 0 {name=x_1015_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a31oi_2.sym} 3370 3110 0 0 {name=x_0965_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 3890 3130 0 0 {name=x_0661_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 4410 3130 0 0 {name=x_0690_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 4930 3130 0 0 {name=x_0739_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 5450 3130 0 0 {name=x_0950_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 5970 3130 0 0 {name=x_0952_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 6490 3130 0 0 {name=x_0981_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 7010 3130 0 0 {name=x_0984_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 7530 3130 0 0 {name=x_0988_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 8050 3130 0 0 {name=x_0991_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 8570 3130 0 0 {name=x_1024_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 9090 3130 0 0 {name=x_1028_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 9610 3130 0 0 {name=x_1030_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a32o_2.sym} 10130 3130 0 0 {name=x_1033_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a41o_2.sym} 10650 3130 0 0 {name=x_0966_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 11170 3110 0 0 {name=x_0750_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a211o_2.sym} 11690 3110 0 0 {name=x_1044_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 12210 3130 0 0 {name=x_0663_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 12730 3130 0 0 {name=x_0756_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 13250 3130 0 0 {name=x_0777_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 13770 3130 0 0 {name=x_0794_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 14290 3130 0 0 {name=x_0800_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 14810 3130 0 0 {name=x_0806_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 15330 3130 0 0 {name=x_0812_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 15850 3130 0 0 {name=x_0818_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 16370 3130 0 0 {name=x_0824_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 16890 3130 0 0 {name=x_0830_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 17410 3130 0 0 {name=x_0836_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221o_2.sym} 250 3430 0 0 {name=x_1038_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a221oi_2.sym} 770 3430 0 0 {name=x_0653_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/a2111o_2.sym} 1290 3430 0 0 {name=x_0768_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 1790 3370 0 0 {name=x_0670_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 2310 3370 0 0 {name=x_0688_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 2830 3370 0 0 {name=x_0695_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 3350 3370 0 0 {name=x_0720_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 3870 3370 0 0 {name=x_0730_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 4390 3370 0 0 {name=x_0742_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 4910 3370 0 0 {name=x_0840_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5430 3370 0 0 {name=x_0884_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 5950 3370 0 0 {name=x_0892_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 6470 3370 0 0 {name=x_0908_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 6990 3370 0 0 {name=x_0914_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 7510 3370 0 0 {name=x_0937_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 8030 3370 0 0 {name=x_0994_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 8550 3370 0 0 {name=x_1009_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 9070 3370 0 0 {name=x_1025_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 9590 3370 0 0 {name=x_1031_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2_2.sym} 10110 3370 0 0 {name=x_1047_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 10630 3370 0 0 {name=x_0741_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 11150 3370 0 0 {name=x_0744_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 11670 3370 0 0 {name=x_0748_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 12190 3370 0 0 {name=x_0749_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 12710 3370 0 0 {name=x_0765_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 13230 3370 0 0 {name=x_0766_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 13750 3370 0 0 {name=x_0767_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 14270 3370 0 0 {name=x_0842_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and2b_2.sym} 14790 3370 0 0 {name=x_0898_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 15310 3390 0 0 {name=x_0669_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 15830 3390 0 0 {name=x_0684_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 16350 3390 0 0 {name=x_0698_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 16870 3390 0 0 {name=x_0707_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 17390 3390 0 0 {name=x_0716_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 230 3690 0 0 {name=x_0717_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 750 3690 0 0 {name=x_0725_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 1270 3690 0 0 {name=x_0726_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 1790 3690 0 0 {name=x_0734_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 2310 3690 0 0 {name=x_0736_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 2830 3690 0 0 {name=x_0785_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 3350 3690 0 0 {name=x_0841_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 3870 3690 0 0 {name=x_0866_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 4390 3690 0 0 {name=x_0916_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 4910 3690 0 0 {name=x_0939_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 5430 3690 0 0 {name=x_0947_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 5950 3690 0 0 {name=x_0959_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 6470 3690 0 0 {name=x_0967_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 6990 3690 0 0 {name=x_1000_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 7510 3690 0 0 {name=x_1002_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 8030 3690 0 0 {name=x_1005_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 8550 3690 0 0 {name=x_1013_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 9070 3690 0 0 {name=x_1021_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3_2.sym} 9590 3690 0 0 {name=x_1036_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 10110 3690 0 0 {name=x_0675_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 10630 3690 0 0 {name=x_0701_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 11150 3690 0 0 {name=x_0704_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 11670 3690 0 0 {name=x_0710_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 12190 3690 0 0 {name=x_0713_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 12710 3690 0 0 {name=x_0719_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 13230 3690 0 0 {name=x_0722_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 13750 3690 0 0 {name=x_0728_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 14270 3690 0 0 {name=x_0731_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 14790 3690 0 0 {name=x_0737_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 15310 3690 0 0 {name=x_0772_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 15830 3690 0 0 {name=x_0776_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 16350 3690 0 0 {name=x_0848_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 16870 3690 0 0 {name=x_0857_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 17390 3690 0 0 {name=x_1014_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and3b_2.sym} 230 3990 0 0 {name=x_1191_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 750 4010 0 0 {name=x_0650_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 1270 4010 0 0 {name=x_0667_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 1790 4010 0 0 {name=x_0702_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 2310 4010 0 0 {name=x_0711_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 2830 4010 0 0 {name=x_0764_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 3350 4010 0 0 {name=x_0986_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 3870 4010 0 0 {name=x_1008_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 4390 4010 0 0 {name=x_1010_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 4910 4010 0 0 {name=x_1016_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4_2.sym} 5430 4010 0 0 {name=x_1019_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4bb_2.sym} 5950 4010 0 0 {name=x_0681_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4bb_2.sym} 6470 4010 0 0 {name=x_0900_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/and4bb_2.sym} 6990 4010 0 0 {name=x_1182_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7490 3960 0 0 {name=x_0595_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8010 3960 0 0 {name=x_0596_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8530 3960 0 0 {name=x_0597_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 9050 3960 0 0 {name=x_0598_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 9570 3960 0 0 {name=x_0599_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 10090 3960 0 0 {name=x_0600_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 10610 3960 0 0 {name=x_0601_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 11130 3960 0 0 {name=x_0602_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 11650 3960 0 0 {name=x_0603_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 12170 3960 0 0 {name=x_0604_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 12690 3960 0 0 {name=x_0605_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 13210 3960 0 0 {name=x_0606_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 13730 3960 0 0 {name=x_0607_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 14250 3960 0 0 {name=x_0608_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 14770 3960 0 0 {name=x_0609_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 15290 3960 0 0 {name=x_0610_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 15810 3960 0 0 {name=x_0611_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 16330 3960 0 0 {name=x_0612_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 16850 3960 0 0 {name=x_0613_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 17370 3960 0 0 {name=x_0614_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 210 4260 0 0 {name=x_0615_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 730 4260 0 0 {name=x_0616_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1250 4260 0 0 {name=x_0617_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 1770 4260 0 0 {name=x_0618_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2290 4260 0 0 {name=x_0619_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 2810 4260 0 0 {name=x_0620_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3330 4260 0 0 {name=x_0621_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 3850 4260 0 0 {name=x_0622_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4370 4260 0 0 {name=x_0623_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 4890 4260 0 0 {name=x_0624_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5410 4260 0 0 {name=x_0625_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 5930 4260 0 0 {name=x_0626_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6450 4260 0 0 {name=x_0627_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 6970 4260 0 0 {name=x_0628_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 7490 4260 0 0 {name=x_0629_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8010 4260 0 0 {name=x_0631_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 8530 4260 0 0 {name=x_0633_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 9050 4260 0 0 {name=x_0652_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 9570 4260 0 0 {name=x_0673_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 10090 4260 0 0 {name=x_0677_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 10610 4260 0 0 {name=x_0786_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 11130 4260 0 0 {name=x_0905_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 11650 4260 0 0 {name=x_0944_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 12170 4260 0 0 {name=x_0962_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 12690 4260 0 0 {name=x_0987_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 13210 4260 0 0 {name=x_1001_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/inv_2.sym} 13730 4260 0 0 {name=x_1035_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14250 4270 0 0 {name=x_0793_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14770 4270 0 0 {name=x_0799_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15290 4270 0 0 {name=x_0805_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15810 4270 0 0 {name=x_0811_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16330 4270 0 0 {name=x_0817_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16850 4270 0 0 {name=x_0823_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 17370 4270 0 0 {name=x_0829_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 210 4570 0 0 {name=x_0835_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 730 4570 0 0 {name=x_0843_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1250 4570 0 0 {name=x_0844_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1770 4570 0 0 {name=x_0845_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2290 4570 0 0 {name=x_0846_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2810 4570 0 0 {name=x_0849_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3330 4570 0 0 {name=x_0850_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3850 4570 0 0 {name=x_0851_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4370 4570 0 0 {name=x_0852_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4890 4570 0 0 {name=x_0853_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5410 4570 0 0 {name=x_0854_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5930 4570 0 0 {name=x_0855_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6450 4570 0 0 {name=x_0856_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6970 4570 0 0 {name=x_0858_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7490 4570 0 0 {name=x_0859_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8010 4570 0 0 {name=x_0860_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8530 4570 0 0 {name=x_0861_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9050 4570 0 0 {name=x_0862_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9570 4570 0 0 {name=x_0863_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10090 4570 0 0 {name=x_0864_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10610 4570 0 0 {name=x_0865_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11130 4570 0 0 {name=x_0867_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11650 4570 0 0 {name=x_0868_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12170 4570 0 0 {name=x_0869_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12690 4570 0 0 {name=x_0870_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13210 4570 0 0 {name=x_0871_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13730 4570 0 0 {name=x_0872_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14250 4570 0 0 {name=x_0873_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14770 4570 0 0 {name=x_0874_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15290 4570 0 0 {name=x_0876_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15810 4570 0 0 {name=x_0877_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16330 4570 0 0 {name=x_0878_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16850 4570 0 0 {name=x_0879_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 17370 4570 0 0 {name=x_0880_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 210 4870 0 0 {name=x_0881_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 730 4870 0 0 {name=x_0882_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1250 4870 0 0 {name=x_0883_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1770 4870 0 0 {name=x_0887_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2290 4870 0 0 {name=x_0901_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2810 4870 0 0 {name=x_0925_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3330 4870 0 0 {name=x_0930_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3850 4870 0 0 {name=x_0948_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4370 4870 0 0 {name=x_0960_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4890 4870 0 0 {name=x_0968_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5410 4870 0 0 {name=x_0969_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5930 4870 0 0 {name=x_0970_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6450 4870 0 0 {name=x_0971_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6970 4870 0 0 {name=x_0972_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7490 4870 0 0 {name=x_0973_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8010 4870 0 0 {name=x_0974_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8530 4870 0 0 {name=x_0975_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9050 4870 0 0 {name=x_1020_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9570 4870 0 0 {name=x_1026_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10090 4870 0 0 {name=x_1048_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10610 4870 0 0 {name=x_1049_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11130 4870 0 0 {name=x_1050_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11650 4870 0 0 {name=x_1051_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12170 4870 0 0 {name=x_1052_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12690 4870 0 0 {name=x_1054_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13210 4870 0 0 {name=x_1055_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13730 4870 0 0 {name=x_1056_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14250 4870 0 0 {name=x_1057_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14770 4870 0 0 {name=x_1058_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15290 4870 0 0 {name=x_1059_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15810 4870 0 0 {name=x_1061_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16330 4870 0 0 {name=x_1062_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16850 4870 0 0 {name=x_1063_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 17370 4870 0 0 {name=x_1064_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 210 5170 0 0 {name=x_1065_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 730 5170 0 0 {name=x_1066_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1250 5170 0 0 {name=x_1068_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1770 5170 0 0 {name=x_1069_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2290 5170 0 0 {name=x_1070_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2810 5170 0 0 {name=x_1071_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3330 5170 0 0 {name=x_1072_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3850 5170 0 0 {name=x_1073_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4370 5170 0 0 {name=x_1075_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4890 5170 0 0 {name=x_1076_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5410 5170 0 0 {name=x_1077_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5930 5170 0 0 {name=x_1078_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6450 5170 0 0 {name=x_1079_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6970 5170 0 0 {name=x_1080_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7490 5170 0 0 {name=x_1082_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8010 5170 0 0 {name=x_1083_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8530 5170 0 0 {name=x_1084_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9050 5170 0 0 {name=x_1085_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9570 5170 0 0 {name=x_1086_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10090 5170 0 0 {name=x_1087_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10610 5170 0 0 {name=x_1089_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11130 5170 0 0 {name=x_1090_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11650 5170 0 0 {name=x_1091_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12170 5170 0 0 {name=x_1092_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12690 5170 0 0 {name=x_1093_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13210 5170 0 0 {name=x_1094_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13730 5170 0 0 {name=x_1096_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14250 5170 0 0 {name=x_1097_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14770 5170 0 0 {name=x_1100_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15290 5170 0 0 {name=x_1104_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15810 5170 0 0 {name=x_1105_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16330 5170 0 0 {name=x_1106_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16850 5170 0 0 {name=x_1107_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 17370 5170 0 0 {name=x_1108_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 210 5470 0 0 {name=x_1109_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 730 5470 0 0 {name=x_1110_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1250 5470 0 0 {name=x_1111_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1770 5470 0 0 {name=x_1113_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2290 5470 0 0 {name=x_1114_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2810 5470 0 0 {name=x_1115_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3330 5470 0 0 {name=x_1116_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3850 5470 0 0 {name=x_1117_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4370 5470 0 0 {name=x_1118_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4890 5470 0 0 {name=x_1119_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5410 5470 0 0 {name=x_1120_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5930 5470 0 0 {name=x_1122_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6450 5470 0 0 {name=x_1123_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6970 5470 0 0 {name=x_1124_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7490 5470 0 0 {name=x_1125_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8010 5470 0 0 {name=x_1126_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8530 5470 0 0 {name=x_1127_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9050 5470 0 0 {name=x_1128_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9570 5470 0 0 {name=x_1129_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10090 5470 0 0 {name=x_1130_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10610 5470 0 0 {name=x_1131_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11130 5470 0 0 {name=x_1132_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11650 5470 0 0 {name=x_1133_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12170 5470 0 0 {name=x_1134_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12690 5470 0 0 {name=x_1135_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13210 5470 0 0 {name=x_1136_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13730 5470 0 0 {name=x_1137_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14250 5470 0 0 {name=x_1139_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14770 5470 0 0 {name=x_1140_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15290 5470 0 0 {name=x_1141_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15810 5470 0 0 {name=x_1142_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16330 5470 0 0 {name=x_1143_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16850 5470 0 0 {name=x_1144_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 17370 5470 0 0 {name=x_1145_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 210 5770 0 0 {name=x_1146_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 730 5770 0 0 {name=x_1148_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1250 5770 0 0 {name=x_1149_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1770 5770 0 0 {name=x_1150_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2290 5770 0 0 {name=x_1151_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2810 5770 0 0 {name=x_1152_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3330 5770 0 0 {name=x_1153_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3850 5770 0 0 {name=x_1154_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4370 5770 0 0 {name=x_1155_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4890 5770 0 0 {name=x_1157_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5410 5770 0 0 {name=x_1158_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5930 5770 0 0 {name=x_1159_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6450 5770 0 0 {name=x_1160_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6970 5770 0 0 {name=x_1161_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7490 5770 0 0 {name=x_1162_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8010 5770 0 0 {name=x_1163_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8530 5770 0 0 {name=x_1164_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9050 5770 0 0 {name=x_1165_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9570 5770 0 0 {name=x_1166_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10090 5770 0 0 {name=x_1167_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 10610 5770 0 0 {name=x_1168_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11130 5770 0 0 {name=x_1169_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 11650 5770 0 0 {name=x_1170_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12170 5770 0 0 {name=x_1171_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 12690 5770 0 0 {name=x_1172_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13210 5770 0 0 {name=x_1174_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 13730 5770 0 0 {name=x_1175_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14250 5770 0 0 {name=x_1176_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 14770 5770 0 0 {name=x_1177_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15290 5770 0 0 {name=x_1178_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 15810 5770 0 0 {name=x_1179_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16330 5770 0 0 {name=x_1180_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 16850 5770 0 0 {name=x_1181_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 17370 5770 0 0 {name=x_1183_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 210 6070 0 0 {name=x_1184_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 730 6070 0 0 {name=x_1185_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1250 6070 0 0 {name=x_1186_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 1770 6070 0 0 {name=x_1187_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2290 6070 0 0 {name=x_1188_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 2810 6070 0 0 {name=x_1189_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3330 6070 0 0 {name=x_1190_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 3850 6070 0 0 {name=x_1192_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4370 6070 0 0 {name=x_1193_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 4890 6070 0 0 {name=x_1194_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5410 6070 0 0 {name=x_1195_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 5930 6070 0 0 {name=x_1196_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6450 6070 0 0 {name=x_1197_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 6970 6070 0 0 {name=x_1198_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 7490 6070 0 0 {name=x_1199_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8010 6070 0 0 {name=x_1200_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 8530 6070 0 0 {name=x_1201_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9050 6070 0 0 {name=x_1202_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux2_1.sym} 9570 6070 0 0 {name=x_1203_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 10090 6110 0 0 {name=x_0790_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 10610 6110 0 0 {name=x_0796_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 11130 6110 0 0 {name=x_0802_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 11650 6110 0 0 {name=x_0808_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 12170 6110 0 0 {name=x_0814_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 12690 6110 0 0 {name=x_0820_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 13210 6110 0 0 {name=x_0826_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 13730 6110 0 0 {name=x_0832_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 14250 6110 0 0 {name=x_1053_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 14770 6110 0 0 {name=x_1060_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 15290 6110 0 0 {name=x_1067_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 15810 6110 0 0 {name=x_1074_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 16330 6110 0 0 {name=x_1081_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 16850 6110 0 0 {name=x_1088_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 17370 6110 0 0 {name=x_1095_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 210 6410 0 0 {name=x_1098_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/mux4_2.sym} 730 6410 0 0 {name=x_1099_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 1270 6370 0 0 {name=x_0646_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 1790 6370 0 0 {name=x_0665_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 2310 6370 0 0 {name=x_0668_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 2830 6370 0 0 {name=x_0671_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 3350 6370 0 0 {name=x_0679_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 3870 6370 0 0 {name=x_0680_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 4390 6370 0 0 {name=x_0683_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 4910 6370 0 0 {name=x_0697_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5430 6370 0 0 {name=x_0700_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 5950 6370 0 0 {name=x_0705_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 6470 6370 0 0 {name=x_0709_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 6990 6370 0 0 {name=x_0714_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 7510 6370 0 0 {name=x_0723_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 8030 6370 0 0 {name=x_0733_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 8550 6370 0 0 {name=x_0782_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 9070 6370 0 0 {name=x_0784_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 9590 6370 0 0 {name=x_0787_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 10110 6370 0 0 {name=x_0875_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 10630 6370 0 0 {name=x_0906_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 11150 6370 0 0 {name=x_0907_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 11670 6370 0 0 {name=x_0912_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 12190 6370 0 0 {name=x_0928_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 12710 6370 0 0 {name=x_0958_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 13230 6370 0 0 {name=x_0961_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 13750 6370 0 0 {name=x_0979_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 14270 6370 0 0 {name=x_0982_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 14790 6370 0 0 {name=x_0985_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 15310 6370 0 0 {name=x_0990_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 15830 6370 0 0 {name=x_1004_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2_2.sym} 16350 6370 0 0 {name=x_1042_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 16870 6370 0 0 {name=x_0644_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 17390 6370 0 0 {name=x_0645_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 230 6670 0 0 {name=x_0648_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 750 6670 0 0 {name=x_0649_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 1270 6670 0 0 {name=x_0693_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 1790 6670 0 0 {name=x_0746_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 2310 6670 0 0 {name=x_0747_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 2830 6670 0 0 {name=x_0760_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 3350 6670 0 0 {name=x_0761_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 3870 6670 0 0 {name=x_0762_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 4390 6670 0 0 {name=x_0769_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 4910 6670 0 0 {name=x_0791_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 5430 6670 0 0 {name=x_0797_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 5950 6670 0 0 {name=x_0803_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 6470 6670 0 0 {name=x_0809_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 6990 6670 0 0 {name=x_0815_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 7510 6670 0 0 {name=x_0821_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 8030 6670 0 0 {name=x_0827_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 8550 6670 0 0 {name=x_0833_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 9070 6670 0 0 {name=x_0911_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 9590 6670 0 0 {name=x_1011_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand2b_2.sym} 10110 6670 0 0 {name=x_1034_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_1.sym} 10630 6690 0 0 {name=x_1156_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 11150 6690 0 0 {name=x_0660_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 11670 6690 0 0 {name=x_0666_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand3_2.sym} 12190 6690 0 0 {name=x_0926_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nand4_2.sym} 12710 6710 0 0 {name=x_0758_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 13230 6670 0 0 {name=x_0654_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 13750 6670 0 0 {name=x_0674_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 14270 6670 0 0 {name=x_0678_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 14790 6670 0 0 {name=x_0682_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 15310 6670 0 0 {name=x_0685_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 15830 6670 0 0 {name=x_0692_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 16350 6670 0 0 {name=x_0694_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 16870 6670 0 0 {name=x_0699_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 17390 6670 0 0 {name=x_0708_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 230 6970 0 0 {name=x_0757_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 750 6970 0 0 {name=x_0774_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1270 6970 0 0 {name=x_0781_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 1790 6970 0 0 {name=x_0847_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2310 6970 0 0 {name=x_0886_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 2830 6970 0 0 {name=x_0891_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3350 6970 0 0 {name=x_0903_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 3870 6970 0 0 {name=x_0909_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4390 6970 0 0 {name=x_0910_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 4910 6970 0 0 {name=x_0918_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 5430 6970 0 0 {name=x_0920_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 5950 6970 0 0 {name=x_0932_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 6470 6970 0 0 {name=x_0933_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 6990 6970 0 0 {name=x_0934_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 7510 6970 0 0 {name=x_0935_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 8030 6970 0 0 {name=x_0941_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 8550 6970 0 0 {name=x_0993_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 9070 6970 0 0 {name=x_0996_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor2_2.sym} 9590 6970 0 0 {name=x_1046_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor3_2.sym} 10110 6990 0 0 {name=x_1103_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/nor4_4.sym} 10630 7010 0 0 {name=x_1173_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 11170 7010 0 0 {name=x_1017_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2bb2a_2.sym} 11690 7010 0 0 {name=x_1022_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 12210 6990 0 0 {name=x_0640_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 12730 6990 0 0 {name=x_0643_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 13250 6990 0 0 {name=x_0738_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 13770 6990 0 0 {name=x_0755_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 14290 6990 0 0 {name=x_0770_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 14810 6990 0 0 {name=x_0795_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 15330 6990 0 0 {name=x_0801_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 15850 6990 0 0 {name=x_0807_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 16370 6990 0 0 {name=x_0813_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 16890 6990 0 0 {name=x_0819_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 17410 6990 0 0 {name=x_0825_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 250 7290 0 0 {name=x_0831_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 770 7290 0 0 {name=x_0837_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 1290 7290 0 0 {name=x_0838_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 1810 7290 0 0 {name=x_0889_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 2330 7290 0 0 {name=x_0953_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 2850 7290 0 0 {name=x_0956_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 3370 7290 0 0 {name=x_0964_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 3890 7290 0 0 {name=x_0978_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 4410 7290 0 0 {name=x_1018_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 4930 7290 0 0 {name=x_1023_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21a_2.sym} 5450 7290 0 0 {name=x_1102_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 5970 7290 0 0 {name=x_0662_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 6490 7290 0 0 {name=x_0780_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 7010 7290 0 0 {name=x_0839_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 7530 7290 0 0 {name=x_0885_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 8050 7290 0 0 {name=x_0896_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 8570 7290 0 0 {name=x_0946_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 9090 7290 0 0 {name=x_0995_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 9610 7290 0 0 {name=x_0997_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ai_2.sym} 10130 7290 0 0 {name=x_1039_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 10650 7290 0 0 {name=x_0792_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 11170 7290 0 0 {name=x_0798_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 11690 7290 0 0 {name=x_0804_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 12210 7290 0 0 {name=x_0810_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 12730 7290 0 0 {name=x_0816_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 13250 7290 0 0 {name=x_0822_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 13770 7290 0 0 {name=x_0828_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o21ba_2.sym} 14290 7290 0 0 {name=x_0834_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 14810 7310 0 0 {name=x_0639_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 15330 7310 0 0 {name=x_0642_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 15850 7310 0 0 {name=x_0657_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 16370 7310 0 0 {name=x_0745_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 16890 7310 0 0 {name=x_0754_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22a_2.sym} 17410 7310 0 0 {name=x_0771_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o22ai_2.sym} 250 7610 0 0 {name=x_0656_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o31a_2.sym} 770 7610 0 0 {name=x_0691_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o31a_2.sym} 1290 7610 0 0 {name=x_0759_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o31ai_4.sym} 1810 7610 0 0 {name=x_0664_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o41a_2.sym} 2330 7630 0 0 {name=x_0687_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 2850 7610 0 0 {name=x_0634_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 3370 7610 0 0 {name=x_0752_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o211a_2.sym} 3890 7610 0 0 {name=x_0976_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 4410 7630 0 0 {name=x_0637_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o221a_2.sym} 4930 7630 0 0 {name=x_0957_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o311a_2.sym} 5450 7630 0 0 {name=x_0778_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/o2111a_2.sym} 5970 7630 0 0 {name=x_0659_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 6470 7570 0 0 {name=x_0636_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 6990 7570 0 0 {name=x_0647_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 7510 7570 0 0 {name=x_0696_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 8030 7570 0 0 {name=x_0703_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 8550 7570 0 0 {name=x_0706_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 9070 7570 0 0 {name=x_0712_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 9590 7570 0 0 {name=x_0715_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 10110 7570 0 0 {name=x_0721_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 10630 7570 0 0 {name=x_0724_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 11150 7570 0 0 {name=x_0729_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 11670 7570 0 0 {name=x_0732_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 12190 7570 0 0 {name=x_0783_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 12710 7570 0 0 {name=x_0904_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 13230 7570 0 0 {name=x_0913_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 13750 7570 0 0 {name=x_0936_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 14270 7570 0 0 {name=x_0949_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 14790 7570 0 0 {name=x_0980_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 15310 7570 0 0 {name=x_0983_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 15830 7570 0 0 {name=x_0989_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 16350 7570 0 0 {name=x_0992_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 16870 7570 0 0 {name=x_1003_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 17390 7570 0 0 {name=x_1027_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 230 7870 0 0 {name=x_1032_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or2_2.sym} 750 7870 0 0 {name=x_1041_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 1270 7890 0 0 {name=x_0893_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 1790 7890 0 0 {name=x_0897_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 2310 7890 0 0 {name=x_0943_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3_2.sym} 2830 7890 0 0 {name=x_1101_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 3350 7890 0 0 {name=x_0788_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 3870 7890 0 0 {name=x_1121_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or3b_2.sym} 4390 7890 0 0 {name=x_1138_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 4910 7910 0 0 {name=x_0632_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 5430 7910 0 0 {name=x_0676_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4_2.sym} 5950 7910 0 0 {name=x_1112_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 6470 7910 0 0 {name=x_0630_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 6990 7910 0 0 {name=x_0672_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 7510 7910 0 0 {name=x_0927_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4b_2.sym} 8030 7910 0 0 {name=x_1147_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/or4bb_2.sym} 8550 7910 0 0 {name=x_0775_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 9070 7870 0 0 {name=x_0763_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 9590 7870 0 0 {name=x_0888_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 10110 7870 0 0 {name=x_0890_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 10630 7870 0 0 {name=x_0895_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 11150 7870 0 0 {name=x_0919_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 11670 7870 0 0 {name=x_0924_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xnor2_2.sym} 12190 7870 0 0 {name=x_0931_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 12710 7870 0 0 {name=x_0902_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 13230 7870 0 0 {name=x_0915_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 13750 7870 0 0 {name=x_0922_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 14270 7870 0 0 {name=x_0923_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 14790 7870 0 0 {name=x_0929_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 15310 7870 0 0 {name=x_0938_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {sky130_stdcells/xor2_2.sym} 15830 7870 0 0 {name=x_0942_ VGND=VGND VNB=VGND VPB=VPWR VPWR=VPWR prefix=sky130_fd_sc_hd__}
C {devices/lab_pin.sym} 170 10 0 0 {name=l1 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 170 30 0 0 {name=l2 lab=_0061_}
C {devices/lab_pin.sym} 170 50 0 0 {name=l3 lab=net95}
C {devices/lab_pin.sym} 350 10 0 1 {name=l4 lab=u_rxf_count_0_}
C {devices/lab_pin.sym} 690 10 0 0 {name=l5 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 690 30 0 0 {name=l6 lab=_0062_}
C {devices/lab_pin.sym} 690 50 0 0 {name=l7 lab=net95}
C {devices/lab_pin.sym} 870 10 0 1 {name=l8 lab=u_rxf_count_1_}
C {devices/lab_pin.sym} 1210 10 0 0 {name=l9 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 1210 30 0 0 {name=l10 lab=_0063_}
C {devices/lab_pin.sym} 1210 50 0 0 {name=l11 lab=net95}
C {devices/lab_pin.sym} 1390 10 0 1 {name=l12 lab=u_rxf_count_2_}
C {devices/lab_pin.sym} 1730 10 0 0 {name=l13 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 1730 30 0 0 {name=l14 lab=_0064_}
C {devices/lab_pin.sym} 1730 50 0 0 {name=l15 lab=net95}
C {devices/lab_pin.sym} 1910 10 0 1 {name=l16 lab=u_rxf_count_3_}
C {devices/lab_pin.sym} 2250 10 0 0 {name=l17 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 2250 30 0 0 {name=l18 lab=_0065_}
C {devices/lab_pin.sym} 2250 50 0 0 {name=l19 lab=net94}
C {devices/lab_pin.sym} 2430 10 0 1 {name=l20 lab=u_rxf_wptr_0_}
C {devices/lab_pin.sym} 2770 10 0 0 {name=l21 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 2770 30 0 0 {name=l22 lab=_0066_}
C {devices/lab_pin.sym} 2770 50 0 0 {name=l23 lab=net99}
C {devices/lab_pin.sym} 2950 10 0 1 {name=l24 lab=u_rxf_wptr_1_}
C {devices/lab_pin.sym} 3290 10 0 0 {name=l25 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 3290 30 0 0 {name=l26 lab=_0067_}
C {devices/lab_pin.sym} 3290 50 0 0 {name=l27 lab=net99}
C {devices/lab_pin.sym} 3470 10 0 1 {name=l28 lab=u_rxf_wptr_2_}
C {devices/lab_pin.sym} 3810 10 0 0 {name=l29 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 3810 30 0 0 {name=l30 lab=_0068_}
C {devices/lab_pin.sym} 3810 50 0 0 {name=l31 lab=net95}
C {devices/lab_pin.sym} 3990 10 0 1 {name=l32 lab=u_rxf_rptr_0_}
C {devices/lab_pin.sym} 4330 10 0 0 {name=l33 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 4330 30 0 0 {name=l34 lab=_0069_}
C {devices/lab_pin.sym} 4330 50 0 0 {name=l35 lab=net95}
C {devices/lab_pin.sym} 4510 10 0 1 {name=l36 lab=u_rxf_rptr_1_}
C {devices/lab_pin.sym} 4850 10 0 0 {name=l37 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 4850 30 0 0 {name=l38 lab=_0070_}
C {devices/lab_pin.sym} 4850 50 0 0 {name=l39 lab=net95}
C {devices/lab_pin.sym} 5030 10 0 1 {name=l40 lab=u_rxf_rptr_2_}
C {devices/lab_pin.sym} 5370 10 0 0 {name=l41 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 5370 30 0 0 {name=l42 lab=_0071_}
C {devices/lab_pin.sym} 5370 50 0 0 {name=l43 lab=net90}
C {devices/lab_pin.sym} 5550 10 0 1 {name=l44 lab=u_txf_count_0_}
C {devices/lab_pin.sym} 5890 10 0 0 {name=l45 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 5890 30 0 0 {name=l46 lab=_0072_}
C {devices/lab_pin.sym} 5890 50 0 0 {name=l47 lab=net90}
C {devices/lab_pin.sym} 6070 10 0 1 {name=l48 lab=u_txf_count_1_}
C {devices/lab_pin.sym} 6410 10 0 0 {name=l49 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 6410 30 0 0 {name=l50 lab=_0073_}
C {devices/lab_pin.sym} 6410 50 0 0 {name=l51 lab=net91}
C {devices/lab_pin.sym} 6590 10 0 1 {name=l52 lab=u_txf_count_2_}
C {devices/lab_pin.sym} 6930 10 0 0 {name=l53 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 6930 30 0 0 {name=l54 lab=_0074_}
C {devices/lab_pin.sym} 6930 50 0 0 {name=l55 lab=net91}
C {devices/lab_pin.sym} 7110 10 0 1 {name=l56 lab=u_txf_count_3_}
C {devices/lab_pin.sym} 7450 10 0 0 {name=l57 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 7450 30 0 0 {name=l58 lab=_0075_}
C {devices/lab_pin.sym} 7450 50 0 0 {name=l59 lab=net85}
C {devices/lab_pin.sym} 7630 10 0 1 {name=l60 lab=u_txf_wptr_0_}
C {devices/lab_pin.sym} 7970 10 0 0 {name=l61 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 7970 30 0 0 {name=l62 lab=_0076_}
C {devices/lab_pin.sym} 7970 50 0 0 {name=l63 lab=net85}
C {devices/lab_pin.sym} 8150 10 0 1 {name=l64 lab=u_txf_wptr_1_}
C {devices/lab_pin.sym} 8490 10 0 0 {name=l65 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 8490 30 0 0 {name=l66 lab=_0077_}
C {devices/lab_pin.sym} 8490 50 0 0 {name=l67 lab=net100}
C {devices/lab_pin.sym} 8670 10 0 1 {name=l68 lab=u_txf_wptr_2_}
C {devices/lab_pin.sym} 9010 10 0 0 {name=l69 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 9010 30 0 0 {name=l70 lab=_0078_}
C {devices/lab_pin.sym} 9010 50 0 0 {name=l71 lab=net92}
C {devices/lab_pin.sym} 9190 10 0 1 {name=l72 lab=u_txf_rptr_0_}
C {devices/lab_pin.sym} 9530 10 0 0 {name=l73 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 9530 30 0 0 {name=l74 lab=_0079_}
C {devices/lab_pin.sym} 9530 50 0 0 {name=l75 lab=net92}
C {devices/lab_pin.sym} 9710 10 0 1 {name=l76 lab=u_txf_rptr_1_}
C {devices/lab_pin.sym} 10050 10 0 0 {name=l77 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 10050 30 0 0 {name=l78 lab=_0080_}
C {devices/lab_pin.sym} 10050 50 0 0 {name=l79 lab=net93}
C {devices/lab_pin.sym} 10230 10 0 1 {name=l80 lab=u_txf_rptr_2_}
C {devices/lab_pin.sym} 10570 10 0 0 {name=l81 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 10570 30 0 0 {name=l82 lab=_0081_}
C {devices/lab_pin.sym} 10570 50 0 0 {name=l83 lab=net97}
C {devices/lab_pin.sym} 10750 10 0 1 {name=l84 lab=rx_scnt_0_}
C {devices/lab_pin.sym} 11090 10 0 0 {name=l85 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 11090 30 0 0 {name=l86 lab=_0082_}
C {devices/lab_pin.sym} 11090 50 0 0 {name=l87 lab=net97}
C {devices/lab_pin.sym} 11270 10 0 1 {name=l88 lab=rx_scnt_1_}
C {devices/lab_pin.sym} 11610 10 0 0 {name=l89 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 11610 30 0 0 {name=l90 lab=_0083_}
C {devices/lab_pin.sym} 11610 50 0 0 {name=l91 lab=net97}
C {devices/lab_pin.sym} 11790 10 0 1 {name=l92 lab=rx_scnt_2_}
C {devices/lab_pin.sym} 12130 10 0 0 {name=l93 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 12130 30 0 0 {name=l94 lab=_0084_}
C {devices/lab_pin.sym} 12130 50 0 0 {name=l95 lab=net97}
C {devices/lab_pin.sym} 12310 10 0 1 {name=l96 lab=rx_scnt_3_}
C {devices/lab_pin.sym} 12650 10 0 0 {name=l97 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 12650 30 0 0 {name=l98 lab=_0085_}
C {devices/lab_pin.sym} 12650 50 0 0 {name=l99 lab=net97}
C {devices/lab_pin.sym} 12830 10 0 1 {name=l100 lab=rx_bitn_0_}
C {devices/lab_pin.sym} 13170 10 0 0 {name=l101 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 13170 30 0 0 {name=l102 lab=_0086_}
C {devices/lab_pin.sym} 13170 50 0 0 {name=l103 lab=net97}
C {devices/lab_pin.sym} 13350 10 0 1 {name=l104 lab=rx_bitn_1_}
C {devices/lab_pin.sym} 13690 10 0 0 {name=l105 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 13690 30 0 0 {name=l106 lab=net322}
C {devices/lab_pin.sym} 13690 50 0 0 {name=l107 lab=net98}
C {devices/lab_pin.sym} 13870 10 0 1 {name=l108 lab=rx_bitn_2_}
C {devices/lab_pin.sym} 14210 10 0 0 {name=l109 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 14210 30 0 0 {name=l110 lab=_0088_}
C {devices/lab_pin.sym} 14210 50 0 0 {name=l111 lab=net89}
C {devices/lab_pin.sym} 14390 10 0 1 {name=l112 lab=rx_byte_0_}
C {devices/lab_pin.sym} 14730 10 0 0 {name=l113 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 14730 30 0 0 {name=l114 lab=_0089_}
C {devices/lab_pin.sym} 14730 50 0 0 {name=l115 lab=net89}
C {devices/lab_pin.sym} 14910 10 0 1 {name=l116 lab=rx_byte_1_}
C {devices/lab_pin.sym} 15250 10 0 0 {name=l117 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 15250 30 0 0 {name=l118 lab=_0090_}
C {devices/lab_pin.sym} 15250 50 0 0 {name=l119 lab=net91}
C {devices/lab_pin.sym} 15430 10 0 1 {name=l120 lab=rx_byte_2_}
C {devices/lab_pin.sym} 15770 10 0 0 {name=l121 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 15770 30 0 0 {name=l122 lab=_0091_}
C {devices/lab_pin.sym} 15770 50 0 0 {name=l123 lab=net91}
C {devices/lab_pin.sym} 15950 10 0 1 {name=l124 lab=rx_byte_3_}
C {devices/lab_pin.sym} 16290 10 0 0 {name=l125 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 16290 30 0 0 {name=l126 lab=_0092_}
C {devices/lab_pin.sym} 16290 50 0 0 {name=l127 lab=net91}
C {devices/lab_pin.sym} 16470 10 0 1 {name=l128 lab=rx_byte_4_}
C {devices/lab_pin.sym} 16810 10 0 0 {name=l129 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 16810 30 0 0 {name=l130 lab=_0093_}
C {devices/lab_pin.sym} 16810 50 0 0 {name=l131 lab=net92}
C {devices/lab_pin.sym} 16990 10 0 1 {name=l132 lab=rx_byte_5_}
C {devices/lab_pin.sym} 17330 10 0 0 {name=l133 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 17330 30 0 0 {name=l134 lab=_0094_}
C {devices/lab_pin.sym} 17330 50 0 0 {name=l135 lab=net92}
C {devices/lab_pin.sym} 17510 10 0 1 {name=l136 lab=rx_byte_6_}
C {devices/lab_pin.sym} 170 150 0 0 {name=l137 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 170 170 0 0 {name=l138 lab=_0095_}
C {devices/lab_pin.sym} 170 190 0 0 {name=l139 lab=net93}
C {devices/lab_pin.sym} 350 150 0 1 {name=l140 lab=rx_byte_7_}
C {devices/lab_pin.sym} 690 150 0 0 {name=l141 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 690 170 0 0 {name=l142 lab=_0096_}
C {devices/lab_pin.sym} 690 190 0 0 {name=l143 lab=net81}
C {devices/lab_pin.sym} 870 150 0 1 {name=l144 lab=tx_pcnt_0_}
C {devices/lab_pin.sym} 1210 150 0 0 {name=l145 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 1210 170 0 0 {name=l146 lab=_0097_}
C {devices/lab_pin.sym} 1210 190 0 0 {name=l147 lab=net82}
C {devices/lab_pin.sym} 1390 150 0 1 {name=l148 lab=tx_pcnt_1_}
C {devices/lab_pin.sym} 1730 150 0 0 {name=l149 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 1730 170 0 0 {name=l150 lab=_0098_}
C {devices/lab_pin.sym} 1730 190 0 0 {name=l151 lab=net82}
C {devices/lab_pin.sym} 1910 150 0 1 {name=l152 lab=tx_pcnt_2_}
C {devices/lab_pin.sym} 2250 150 0 0 {name=l153 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 2250 170 0 0 {name=l154 lab=_0099_}
C {devices/lab_pin.sym} 2250 190 0 0 {name=l155 lab=net82}
C {devices/lab_pin.sym} 2430 150 0 1 {name=l156 lab=tx_pcnt_3_}
C {devices/lab_pin.sym} 2770 150 0 0 {name=l157 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 2770 170 0 0 {name=l158 lab=_0100_}
C {devices/lab_pin.sym} 2770 190 0 0 {name=l159 lab=net82}
C {devices/lab_pin.sym} 2950 150 0 1 {name=l160 lab=tx_pcnt_4_}
C {devices/lab_pin.sym} 3290 150 0 0 {name=l161 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 3290 170 0 0 {name=l162 lab=_0101_}
C {devices/lab_pin.sym} 3290 190 0 0 {name=l163 lab=net82}
C {devices/lab_pin.sym} 3470 150 0 1 {name=l164 lab=tx_pcnt_5_}
C {devices/lab_pin.sym} 3810 150 0 0 {name=l165 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 3810 170 0 0 {name=l166 lab=_0102_}
C {devices/lab_pin.sym} 3810 190 0 0 {name=l167 lab=net82}
C {devices/lab_pin.sym} 3990 150 0 1 {name=l168 lab=tx_pcnt_6_}
C {devices/lab_pin.sym} 4330 150 0 0 {name=l169 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 4330 170 0 0 {name=l170 lab=_0103_}
C {devices/lab_pin.sym} 4330 190 0 0 {name=l171 lab=net88}
C {devices/lab_pin.sym} 4510 150 0 1 {name=l172 lab=tx_pcnt_7_}
C {devices/lab_pin.sym} 4850 150 0 0 {name=l173 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 4850 170 0 0 {name=l174 lab=_0104_}
C {devices/lab_pin.sym} 4850 190 0 0 {name=l175 lab=net91}
C {devices/lab_pin.sym} 5030 150 0 1 {name=l176 lab=tx_pcnt_8_}
C {devices/lab_pin.sym} 5370 150 0 0 {name=l177 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 5370 170 0 0 {name=l178 lab=_0105_}
C {devices/lab_pin.sym} 5370 190 0 0 {name=l179 lab=net91}
C {devices/lab_pin.sym} 5550 150 0 1 {name=l180 lab=tx_pcnt_9_}
C {devices/lab_pin.sym} 5890 150 0 0 {name=l181 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 5890 170 0 0 {name=l182 lab=_0106_}
C {devices/lab_pin.sym} 5890 190 0 0 {name=l183 lab=net85}
C {devices/lab_pin.sym} 6070 150 0 1 {name=l184 lab=tx_pcnt_10_}
C {devices/lab_pin.sym} 6410 150 0 0 {name=l185 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 6410 170 0 0 {name=l186 lab=_0107_}
C {devices/lab_pin.sym} 6410 190 0 0 {name=l187 lab=net85}
C {devices/lab_pin.sym} 6590 150 0 1 {name=l188 lab=tx_pcnt_11_}
C {devices/lab_pin.sym} 6930 150 0 0 {name=l189 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 6930 170 0 0 {name=l190 lab=_0108_}
C {devices/lab_pin.sym} 6930 190 0 0 {name=l191 lab=net88}
C {devices/lab_pin.sym} 7110 150 0 1 {name=l192 lab=tx_pcnt_12_}
C {devices/lab_pin.sym} 7450 150 0 0 {name=l193 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 7450 170 0 0 {name=l194 lab=_0109_}
C {devices/lab_pin.sym} 7450 190 0 0 {name=l195 lab=net88}
C {devices/lab_pin.sym} 7630 150 0 1 {name=l196 lab=tx_pcnt_13_}
C {devices/lab_pin.sym} 7970 150 0 0 {name=l197 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 7970 170 0 0 {name=l198 lab=_0110_}
C {devices/lab_pin.sym} 7970 190 0 0 {name=l199 lab=net88}
C {devices/lab_pin.sym} 8150 150 0 1 {name=l200 lab=tx_pcnt_14_}
C {devices/lab_pin.sym} 8490 150 0 0 {name=l201 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 8490 170 0 0 {name=l202 lab=net294}
C {devices/lab_pin.sym} 8490 190 0 0 {name=l203 lab=net88}
C {devices/lab_pin.sym} 8670 150 0 1 {name=l204 lab=tx_pcnt_15_}
C {devices/lab_pin.sym} 9010 150 0 0 {name=l205 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 9010 170 0 0 {name=l206 lab=_0112_}
C {devices/lab_pin.sym} 9010 190 0 0 {name=l207 lab=net81}
C {devices/lab_pin.sym} 9190 150 0 1 {name=l208 lab=tx_scnt_0_}
C {devices/lab_pin.sym} 9530 150 0 0 {name=l209 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 9530 170 0 0 {name=l210 lab=_0113_}
C {devices/lab_pin.sym} 9530 190 0 0 {name=l211 lab=net81}
C {devices/lab_pin.sym} 9710 150 0 1 {name=l212 lab=tx_scnt_1_}
C {devices/lab_pin.sym} 10050 150 0 0 {name=l213 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 10050 170 0 0 {name=l214 lab=_0114_}
C {devices/lab_pin.sym} 10050 190 0 0 {name=l215 lab=net81}
C {devices/lab_pin.sym} 10230 150 0 1 {name=l216 lab=tx_scnt_2_}
C {devices/lab_pin.sym} 10570 150 0 0 {name=l217 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 10570 170 0 0 {name=l218 lab=_0115_}
C {devices/lab_pin.sym} 10570 190 0 0 {name=l219 lab=net90}
C {devices/lab_pin.sym} 10750 150 0 1 {name=l220 lab=tx_scnt_3_}
C {devices/lab_pin.sym} 11090 150 0 0 {name=l221 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 11090 170 0 0 {name=l222 lab=_0116_}
C {devices/lab_pin.sym} 11090 190 0 0 {name=l223 lab=net90}
C {devices/lab_pin.sym} 11270 150 0 1 {name=l224 lab=tx_bits_0_}
C {devices/lab_pin.sym} 11610 150 0 0 {name=l225 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 11610 170 0 0 {name=l226 lab=_0117_}
C {devices/lab_pin.sym} 11610 190 0 0 {name=l227 lab=net89}
C {devices/lab_pin.sym} 11790 150 0 1 {name=l228 lab=tx_bits_1_}
C {devices/lab_pin.sym} 12130 150 0 0 {name=l229 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 12130 170 0 0 {name=l230 lab=_0118_}
C {devices/lab_pin.sym} 12130 190 0 0 {name=l231 lab=net90}
C {devices/lab_pin.sym} 12310 150 0 1 {name=l232 lab=tx_bits_2_}
C {devices/lab_pin.sym} 12650 150 0 0 {name=l233 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 12650 170 0 0 {name=l234 lab=_0119_}
C {devices/lab_pin.sym} 12650 190 0 0 {name=l235 lab=net90}
C {devices/lab_pin.sym} 12830 150 0 1 {name=l236 lab=tx_bits_3_}
C {devices/lab_pin.sym} 13170 150 0 0 {name=l237 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 13170 170 0 0 {name=l238 lab=_0021_}
C {devices/lab_pin.sym} 13170 190 0 0 {name=l239 lab=net96}
C {devices/lab_pin.sym} 13350 150 0 1 {name=l240 lab=rstate_1_}
C {devices/lab_pin.sym} 13690 150 0 0 {name=l241 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 13690 170 0 0 {name=l242 lab=_0022_}
C {devices/lab_pin.sym} 13690 190 0 0 {name=l243 lab=net96}
C {devices/lab_pin.sym} 13870 150 0 1 {name=l244 lab=rstate_2_}
C {devices/lab_pin.sym} 14210 150 0 0 {name=l245 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 14210 170 0 0 {name=l246 lab=_0023_}
C {devices/lab_pin.sym} 14210 190 0 0 {name=l247 lab=net94}
C {devices/lab_pin.sym} 14390 150 0 1 {name=l248 lab=rstate_3_}
C {devices/lab_pin.sym} 14730 150 0 0 {name=l249 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 14730 170 0 0 {name=l250 lab=_0024_}
C {devices/lab_pin.sym} 14730 190 0 0 {name=l251 lab=net96}
C {devices/lab_pin.sym} 14910 150 0 1 {name=l252 lab=rstate_4_}
C {devices/lab_pin.sym} 15250 150 0 0 {name=l253 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 15250 170 0 0 {name=l254 lab=_0000_}
C {devices/lab_pin.sym} 15250 190 0 0 {name=l255 lab=net98}
C {devices/lab_pin.sym} 15430 150 0 1 {name=l256 lab=net33}
C {devices/lab_pin.sym} 15770 150 0 0 {name=l257 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 15770 170 0 0 {name=l258 lab=_0001_}
C {devices/lab_pin.sym} 15770 190 0 0 {name=l259 lab=net98}
C {devices/lab_pin.sym} 15950 150 0 1 {name=l260 lab=net34}
C {devices/lab_pin.sym} 16290 150 0 0 {name=l261 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 16290 170 0 0 {name=l262 lab=_0018_}
C {devices/lab_pin.sym} 16290 190 0 0 {name=l263 lab=net98}
C {devices/lab_pin.sym} 16470 150 0 1 {name=l264 lab=rx_push}
C {devices/lab_pin.sym} 16810 150 0 0 {name=l265 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 16810 170 0 0 {name=l266 lab=_0002_}
C {devices/lab_pin.sym} 16810 190 0 0 {name=l267 lab=net84}
C {devices/lab_pin.sym} 16990 150 0 1 {name=l268 lab=rx_pcnt_0_}
C {devices/lab_pin.sym} 17330 150 0 0 {name=l269 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 17330 170 0 0 {name=l270 lab=_0009_}
C {devices/lab_pin.sym} 17330 190 0 0 {name=l271 lab=net84}
C {devices/lab_pin.sym} 17510 150 0 1 {name=l272 lab=rx_pcnt_1_}
C {devices/lab_pin.sym} 170 290 0 0 {name=l273 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 170 310 0 0 {name=l274 lab=_0010_}
C {devices/lab_pin.sym} 170 330 0 0 {name=l275 lab=net84}
C {devices/lab_pin.sym} 350 290 0 1 {name=l276 lab=rx_pcnt_2_}
C {devices/lab_pin.sym} 690 290 0 0 {name=l277 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 690 310 0 0 {name=l278 lab=_0011_}
C {devices/lab_pin.sym} 690 330 0 0 {name=l279 lab=net84}
C {devices/lab_pin.sym} 870 290 0 1 {name=l280 lab=rx_pcnt_3_}
C {devices/lab_pin.sym} 1210 290 0 0 {name=l281 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 1210 310 0 0 {name=l282 lab=_0012_}
C {devices/lab_pin.sym} 1210 330 0 0 {name=l283 lab=net84}
C {devices/lab_pin.sym} 1390 290 0 1 {name=l284 lab=rx_pcnt_4_}
C {devices/lab_pin.sym} 1730 290 0 0 {name=l285 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 1730 310 0 0 {name=l286 lab=_0013_}
C {devices/lab_pin.sym} 1730 330 0 0 {name=l287 lab=net84}
C {devices/lab_pin.sym} 1910 290 0 1 {name=l288 lab=rx_pcnt_5_}
C {devices/lab_pin.sym} 2250 290 0 0 {name=l289 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 2250 310 0 0 {name=l290 lab=_0014_}
C {devices/lab_pin.sym} 2250 330 0 0 {name=l291 lab=net83}
C {devices/lab_pin.sym} 2430 290 0 1 {name=l292 lab=rx_pcnt_6_}
C {devices/lab_pin.sym} 2770 290 0 0 {name=l293 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 2770 310 0 0 {name=l294 lab=_0015_}
C {devices/lab_pin.sym} 2770 330 0 0 {name=l295 lab=net83}
C {devices/lab_pin.sym} 2950 290 0 1 {name=l296 lab=rx_pcnt_7_}
C {devices/lab_pin.sym} 3290 290 0 0 {name=l297 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 3290 310 0 0 {name=l298 lab=_0016_}
C {devices/lab_pin.sym} 3290 330 0 0 {name=l299 lab=net83}
C {devices/lab_pin.sym} 3470 290 0 1 {name=l300 lab=rx_pcnt_8_}
C {devices/lab_pin.sym} 3810 290 0 0 {name=l301 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 3810 310 0 0 {name=l302 lab=_0017_}
C {devices/lab_pin.sym} 3810 330 0 0 {name=l303 lab=net83}
C {devices/lab_pin.sym} 3990 290 0 1 {name=l304 lab=rx_pcnt_9_}
C {devices/lab_pin.sym} 4330 290 0 0 {name=l305 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 4330 310 0 0 {name=l306 lab=_0003_}
C {devices/lab_pin.sym} 4330 330 0 0 {name=l307 lab=net86}
C {devices/lab_pin.sym} 4510 290 0 1 {name=l308 lab=rx_pcnt_10_}
C {devices/lab_pin.sym} 4850 290 0 0 {name=l309 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 4850 310 0 0 {name=l310 lab=_0004_}
C {devices/lab_pin.sym} 4850 330 0 0 {name=l311 lab=net86}
C {devices/lab_pin.sym} 5030 290 0 1 {name=l312 lab=rx_pcnt_11_}
C {devices/lab_pin.sym} 5370 290 0 0 {name=l313 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 5370 310 0 0 {name=l314 lab=_0005_}
C {devices/lab_pin.sym} 5370 330 0 0 {name=l315 lab=net86}
C {devices/lab_pin.sym} 5550 290 0 1 {name=l316 lab=rx_pcnt_12_}
C {devices/lab_pin.sym} 5890 290 0 0 {name=l317 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 5890 310 0 0 {name=l318 lab=_0006_}
C {devices/lab_pin.sym} 5890 330 0 0 {name=l319 lab=net86}
C {devices/lab_pin.sym} 6070 290 0 1 {name=l320 lab=rx_pcnt_13_}
C {devices/lab_pin.sym} 6410 290 0 0 {name=l321 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 6410 310 0 0 {name=l322 lab=_0007_}
C {devices/lab_pin.sym} 6410 330 0 0 {name=l323 lab=net86}
C {devices/lab_pin.sym} 6590 290 0 1 {name=l324 lab=rx_pcnt_14_}
C {devices/lab_pin.sym} 6930 290 0 0 {name=l325 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 6930 310 0 0 {name=l326 lab=_0008_}
C {devices/lab_pin.sym} 6930 330 0 0 {name=l327 lab=net86}
C {devices/lab_pin.sym} 7110 290 0 1 {name=l328 lab=rx_pcnt_15_}
C {devices/lab_pin.sym} 7450 290 0 0 {name=l329 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 7450 310 0 0 {name=l330 lab=_0019_}
C {devices/lab_pin.sym} 7450 330 0 0 {name=l331 lab=net90}
C {devices/lab_pin.sym} 7630 290 0 1 {name=l332 lab=tx_busy}
C {devices/lab_pin.sym} 7970 290 0 0 {name=l333 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 7970 310 0 0 {name=l334 lab=_0020_}
C {devices/lab_pin.sym} 7970 330 0 0 {name=l335 lab=net94}
C {devices/lab_pin.sym} 8150 290 0 1 {name=l336 lab=rstate_0_}
C {devices/lab_pin.sym} 8490 290 0 0 {name=l337 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 8490 310 0 0 {name=l338 lab=net22}
C {devices/lab_pin.sym} 8490 330 0 0 {name=l339 lab=net101}
C {devices/lab_pin.sym} 8670 290 0 1 {name=l340 lab=rxd_q_0_}
C {devices/lab_pin.sym} 9010 290 0 0 {name=l341 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 9010 310 0 0 {name=l342 lab=net102}
C {devices/lab_pin.sym} 9010 330 0 0 {name=l343 lab=net101}
C {devices/lab_pin.sym} 9190 290 0 1 {name=l344 lab=rxd_q_1_}
C {devices/lab_pin.sym} 9530 290 0 0 {name=l345 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 9530 310 0 0 {name=l346 lab=_0120_}
C {devices/lab_pin.sym} 9530 330 0 0 {name=l347 lab=net93}
C {devices/lab_pin.sym} 9710 290 0 1 {name=l348 lab=tx_sr_0_}
C {devices/lab_pin.sym} 10050 290 0 0 {name=l349 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 10050 310 0 0 {name=l350 lab=_0121_}
C {devices/lab_pin.sym} 10050 330 0 0 {name=l351 lab=net93}
C {devices/lab_pin.sym} 10230 290 0 1 {name=l352 lab=tx_sr_1_}
C {devices/lab_pin.sym} 10570 290 0 0 {name=l353 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 10570 310 0 0 {name=l354 lab=_0122_}
C {devices/lab_pin.sym} 10570 330 0 0 {name=l355 lab=net93}
C {devices/lab_pin.sym} 10750 290 0 1 {name=l356 lab=tx_sr_2_}
C {devices/lab_pin.sym} 11090 290 0 0 {name=l357 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 11090 310 0 0 {name=l358 lab=_0123_}
C {devices/lab_pin.sym} 11090 330 0 0 {name=l359 lab=net93}
C {devices/lab_pin.sym} 11270 290 0 1 {name=l360 lab=tx_sr_3_}
C {devices/lab_pin.sym} 11610 290 0 0 {name=l361 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 11610 310 0 0 {name=l362 lab=_0124_}
C {devices/lab_pin.sym} 11610 330 0 0 {name=l363 lab=net99}
C {devices/lab_pin.sym} 11790 290 0 1 {name=l364 lab=tx_sr_4_}
C {devices/lab_pin.sym} 12130 290 0 0 {name=l365 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 12130 310 0 0 {name=l366 lab=_0125_}
C {devices/lab_pin.sym} 12130 330 0 0 {name=l367 lab=net96}
C {devices/lab_pin.sym} 12310 290 0 1 {name=l368 lab=tx_sr_5_}
C {devices/lab_pin.sym} 12650 290 0 0 {name=l369 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 12650 310 0 0 {name=l370 lab=_0126_}
C {devices/lab_pin.sym} 12650 330 0 0 {name=l371 lab=net101}
C {devices/lab_pin.sym} 12830 290 0 1 {name=l372 lab=tx_sr_6_}
C {devices/lab_pin.sym} 13170 290 0 0 {name=l373 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 13170 310 0 0 {name=l374 lab=_0127_}
C {devices/lab_pin.sym} 13170 330 0 0 {name=l375 lab=net101}
C {devices/lab_pin.sym} 13350 290 0 1 {name=l376 lab=tx_sr_7_}
C {devices/lab_pin.sym} 13690 290 0 0 {name=l377 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 13690 310 0 0 {name=l378 lab=_0128_}
C {devices/lab_pin.sym} 13690 330 0 0 {name=l379 lab=net101}
C {devices/lab_pin.sym} 13870 290 0 1 {name=l380 lab=tx_sr_8_}
C {devices/lab_pin.sym} 14210 290 0 0 {name=l381 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 14210 310 0 0 {name=l382 lab=_0025_}
C {devices/lab_pin.sym} 14390 290 0 1 {name=l383 lab=u_txf_mem_3__4_}
C {devices/lab_pin.sym} 14730 290 0 0 {name=l384 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 14730 310 0 0 {name=l385 lab=_0026_}
C {devices/lab_pin.sym} 14910 290 0 1 {name=l386 lab=u_txf_mem_3__5_}
C {devices/lab_pin.sym} 15250 290 0 0 {name=l387 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 15250 310 0 0 {name=l388 lab=_0027_}
C {devices/lab_pin.sym} 15430 290 0 1 {name=l389 lab=u_txf_mem_3__6_}
C {devices/lab_pin.sym} 15770 290 0 0 {name=l390 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 15770 310 0 0 {name=l391 lab=_0028_}
C {devices/lab_pin.sym} 15950 290 0 1 {name=l392 lab=u_txf_mem_3__7_}
C {devices/lab_pin.sym} 16290 290 0 0 {name=l393 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 16290 310 0 0 {name=l394 lab=_0029_}
C {devices/lab_pin.sym} 16470 290 0 1 {name=l395 lab=u_txf_mem_4__0_}
C {devices/lab_pin.sym} 16810 290 0 0 {name=l396 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 16810 310 0 0 {name=l397 lab=_0030_}
C {devices/lab_pin.sym} 16990 290 0 1 {name=l398 lab=u_txf_mem_4__1_}
C {devices/lab_pin.sym} 17330 290 0 0 {name=l399 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 17330 310 0 0 {name=l400 lab=_0031_}
C {devices/lab_pin.sym} 17510 290 0 1 {name=l401 lab=u_txf_mem_4__2_}
C {devices/lab_pin.sym} 170 430 0 0 {name=l402 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 170 450 0 0 {name=l403 lab=_0032_}
C {devices/lab_pin.sym} 350 430 0 1 {name=l404 lab=u_txf_mem_4__3_}
C {devices/lab_pin.sym} 690 430 0 0 {name=l405 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 690 450 0 0 {name=l406 lab=_0033_}
C {devices/lab_pin.sym} 870 430 0 1 {name=l407 lab=u_txf_mem_4__4_}
C {devices/lab_pin.sym} 1210 430 0 0 {name=l408 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 1210 450 0 0 {name=l409 lab=_0034_}
C {devices/lab_pin.sym} 1390 430 0 1 {name=l410 lab=u_txf_mem_4__5_}
C {devices/lab_pin.sym} 1730 430 0 0 {name=l411 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 1730 450 0 0 {name=l412 lab=_0035_}
C {devices/lab_pin.sym} 1910 430 0 1 {name=l413 lab=u_txf_mem_4__6_}
C {devices/lab_pin.sym} 2250 430 0 0 {name=l414 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 2250 450 0 0 {name=l415 lab=_0036_}
C {devices/lab_pin.sym} 2430 430 0 1 {name=l416 lab=u_txf_mem_4__7_}
C {devices/lab_pin.sym} 2770 430 0 0 {name=l417 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 2770 450 0 0 {name=l418 lab=_0037_}
C {devices/lab_pin.sym} 2950 430 0 1 {name=l419 lab=u_txf_mem_5__0_}
C {devices/lab_pin.sym} 3290 430 0 0 {name=l420 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 3290 450 0 0 {name=l421 lab=_0038_}
C {devices/lab_pin.sym} 3470 430 0 1 {name=l422 lab=u_txf_mem_5__1_}
C {devices/lab_pin.sym} 3810 430 0 0 {name=l423 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 3810 450 0 0 {name=l424 lab=_0039_}
C {devices/lab_pin.sym} 3990 430 0 1 {name=l425 lab=u_txf_mem_5__2_}
C {devices/lab_pin.sym} 4330 430 0 0 {name=l426 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 4330 450 0 0 {name=l427 lab=_0040_}
C {devices/lab_pin.sym} 4510 430 0 1 {name=l428 lab=u_txf_mem_5__3_}
C {devices/lab_pin.sym} 4850 430 0 0 {name=l429 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 4850 450 0 0 {name=l430 lab=_0041_}
C {devices/lab_pin.sym} 5030 430 0 1 {name=l431 lab=u_txf_mem_5__4_}
C {devices/lab_pin.sym} 5370 430 0 0 {name=l432 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 5370 450 0 0 {name=l433 lab=_0042_}
C {devices/lab_pin.sym} 5550 430 0 1 {name=l434 lab=u_txf_mem_5__5_}
C {devices/lab_pin.sym} 5890 430 0 0 {name=l435 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 5890 450 0 0 {name=l436 lab=_0043_}
C {devices/lab_pin.sym} 6070 430 0 1 {name=l437 lab=u_txf_mem_5__6_}
C {devices/lab_pin.sym} 6410 430 0 0 {name=l438 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 6410 450 0 0 {name=l439 lab=_0044_}
C {devices/lab_pin.sym} 6590 430 0 1 {name=l440 lab=u_txf_mem_5__7_}
C {devices/lab_pin.sym} 6930 430 0 0 {name=l441 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 6930 450 0 0 {name=l442 lab=_0045_}
C {devices/lab_pin.sym} 7110 430 0 1 {name=l443 lab=u_txf_mem_6__0_}
C {devices/lab_pin.sym} 7450 430 0 0 {name=l444 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 7450 450 0 0 {name=l445 lab=_0046_}
C {devices/lab_pin.sym} 7630 430 0 1 {name=l446 lab=u_txf_mem_6__1_}
C {devices/lab_pin.sym} 7970 430 0 0 {name=l447 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 7970 450 0 0 {name=l448 lab=_0047_}
C {devices/lab_pin.sym} 8150 430 0 1 {name=l449 lab=u_txf_mem_6__2_}
C {devices/lab_pin.sym} 8490 430 0 0 {name=l450 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 8490 450 0 0 {name=l451 lab=_0048_}
C {devices/lab_pin.sym} 8670 430 0 1 {name=l452 lab=u_txf_mem_6__3_}
C {devices/lab_pin.sym} 9010 430 0 0 {name=l453 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 9010 450 0 0 {name=l454 lab=_0049_}
C {devices/lab_pin.sym} 9190 430 0 1 {name=l455 lab=u_txf_mem_6__4_}
C {devices/lab_pin.sym} 9530 430 0 0 {name=l456 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 9530 450 0 0 {name=l457 lab=_0050_}
C {devices/lab_pin.sym} 9710 430 0 1 {name=l458 lab=u_txf_mem_6__5_}
C {devices/lab_pin.sym} 10050 430 0 0 {name=l459 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 10050 450 0 0 {name=l460 lab=_0051_}
C {devices/lab_pin.sym} 10230 430 0 1 {name=l461 lab=u_txf_mem_6__6_}
C {devices/lab_pin.sym} 10570 430 0 0 {name=l462 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 10570 450 0 0 {name=l463 lab=_0052_}
C {devices/lab_pin.sym} 10750 430 0 1 {name=l464 lab=u_txf_mem_6__7_}
C {devices/lab_pin.sym} 11090 430 0 0 {name=l465 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 11090 450 0 0 {name=l466 lab=_0053_}
C {devices/lab_pin.sym} 11270 430 0 1 {name=l467 lab=u_txf_mem_7__0_}
C {devices/lab_pin.sym} 11610 430 0 0 {name=l468 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 11610 450 0 0 {name=l469 lab=_0054_}
C {devices/lab_pin.sym} 11790 430 0 1 {name=l470 lab=u_txf_mem_7__1_}
C {devices/lab_pin.sym} 12130 430 0 0 {name=l471 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 12130 450 0 0 {name=l472 lab=_0055_}
C {devices/lab_pin.sym} 12310 430 0 1 {name=l473 lab=u_txf_mem_7__2_}
C {devices/lab_pin.sym} 12650 430 0 0 {name=l474 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 12650 450 0 0 {name=l475 lab=_0056_}
C {devices/lab_pin.sym} 12830 430 0 1 {name=l476 lab=u_txf_mem_7__3_}
C {devices/lab_pin.sym} 13170 430 0 0 {name=l477 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 13170 450 0 0 {name=l478 lab=_0057_}
C {devices/lab_pin.sym} 13350 430 0 1 {name=l479 lab=u_txf_mem_7__4_}
C {devices/lab_pin.sym} 13690 430 0 0 {name=l480 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 13690 450 0 0 {name=l481 lab=_0058_}
C {devices/lab_pin.sym} 13870 430 0 1 {name=l482 lab=u_txf_mem_7__5_}
C {devices/lab_pin.sym} 14210 430 0 0 {name=l483 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 14210 450 0 0 {name=l484 lab=_0059_}
C {devices/lab_pin.sym} 14390 430 0 1 {name=l485 lab=u_txf_mem_7__6_}
C {devices/lab_pin.sym} 14730 430 0 0 {name=l486 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 14730 450 0 0 {name=l487 lab=_0060_}
C {devices/lab_pin.sym} 14910 430 0 1 {name=l488 lab=u_txf_mem_7__7_}
C {devices/lab_pin.sym} 15250 430 0 0 {name=l489 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 15250 450 0 0 {name=l490 lab=net197}
C {devices/lab_pin.sym} 15430 430 0 1 {name=l491 lab=u_rxf_mem_0__0_}
C {devices/lab_pin.sym} 15770 430 0 0 {name=l492 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 15770 450 0 0 {name=l493 lab=net232}
C {devices/lab_pin.sym} 15950 430 0 1 {name=l494 lab=u_rxf_mem_0__1_}
C {devices/lab_pin.sym} 16290 430 0 0 {name=l495 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 16290 450 0 0 {name=l496 lab=net149}
C {devices/lab_pin.sym} 16470 430 0 1 {name=l497 lab=u_rxf_mem_0__2_}
C {devices/lab_pin.sym} 16810 430 0 0 {name=l498 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 16810 450 0 0 {name=l499 lab=net221}
C {devices/lab_pin.sym} 16990 430 0 1 {name=l500 lab=u_rxf_mem_0__3_}
C {devices/lab_pin.sym} 17330 430 0 0 {name=l501 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 17330 450 0 0 {name=l502 lab=net223}
C {devices/lab_pin.sym} 17510 430 0 1 {name=l503 lab=u_rxf_mem_0__4_}
C {devices/lab_pin.sym} 170 570 0 0 {name=l504 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 170 590 0 0 {name=l505 lab=net119}
C {devices/lab_pin.sym} 350 570 0 1 {name=l506 lab=u_rxf_mem_0__5_}
C {devices/lab_pin.sym} 690 570 0 0 {name=l507 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 690 590 0 0 {name=l508 lab=net246}
C {devices/lab_pin.sym} 870 570 0 1 {name=l509 lab=u_rxf_mem_0__6_}
C {devices/lab_pin.sym} 1210 570 0 0 {name=l510 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 1210 590 0 0 {name=l511 lab=net122}
C {devices/lab_pin.sym} 1390 570 0 1 {name=l512 lab=u_rxf_mem_0__7_}
C {devices/lab_pin.sym} 1730 570 0 0 {name=l513 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 1730 590 0 0 {name=l514 lab=net138}
C {devices/lab_pin.sym} 1910 570 0 1 {name=l515 lab=u_rxf_mem_1__0_}
C {devices/lab_pin.sym} 2250 570 0 0 {name=l516 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 2250 590 0 0 {name=l517 lab=net155}
C {devices/lab_pin.sym} 2430 570 0 1 {name=l518 lab=u_rxf_mem_1__1_}
C {devices/lab_pin.sym} 2770 570 0 0 {name=l519 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 2770 590 0 0 {name=l520 lab=net131}
C {devices/lab_pin.sym} 2950 570 0 1 {name=l521 lab=u_rxf_mem_1__2_}
C {devices/lab_pin.sym} 3290 570 0 0 {name=l522 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 3290 590 0 0 {name=l523 lab=net136}
C {devices/lab_pin.sym} 3470 570 0 1 {name=l524 lab=u_rxf_mem_1__3_}
C {devices/lab_pin.sym} 3810 570 0 0 {name=l525 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 3810 590 0 0 {name=l526 lab=net153}
C {devices/lab_pin.sym} 3990 570 0 1 {name=l527 lab=u_rxf_mem_1__4_}
C {devices/lab_pin.sym} 4330 570 0 0 {name=l528 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 4330 590 0 0 {name=l529 lab=net127}
C {devices/lab_pin.sym} 4510 570 0 1 {name=l530 lab=u_rxf_mem_1__5_}
C {devices/lab_pin.sym} 4850 570 0 0 {name=l531 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 4850 590 0 0 {name=l532 lab=net124}
C {devices/lab_pin.sym} 5030 570 0 1 {name=l533 lab=u_rxf_mem_1__6_}
C {devices/lab_pin.sym} 5370 570 0 0 {name=l534 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 5370 590 0 0 {name=l535 lab=net194}
C {devices/lab_pin.sym} 5550 570 0 1 {name=l536 lab=u_rxf_mem_1__7_}
C {devices/lab_pin.sym} 5890 570 0 0 {name=l537 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 5890 590 0 0 {name=l538 lab=net258}
C {devices/lab_pin.sym} 6070 570 0 1 {name=l539 lab=u_rxf_mem_2__0_}
C {devices/lab_pin.sym} 6410 570 0 0 {name=l540 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 6410 590 0 0 {name=l541 lab=net209}
C {devices/lab_pin.sym} 6590 570 0 1 {name=l542 lab=u_rxf_mem_2__1_}
C {devices/lab_pin.sym} 6930 570 0 0 {name=l543 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 6930 590 0 0 {name=l544 lab=net252}
C {devices/lab_pin.sym} 7110 570 0 1 {name=l545 lab=u_rxf_mem_2__2_}
C {devices/lab_pin.sym} 7450 570 0 0 {name=l546 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 7450 590 0 0 {name=l547 lab=net263}
C {devices/lab_pin.sym} 7630 570 0 1 {name=l548 lab=u_rxf_mem_2__3_}
C {devices/lab_pin.sym} 7970 570 0 0 {name=l549 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 7970 590 0 0 {name=l550 lab=net206}
C {devices/lab_pin.sym} 8150 570 0 1 {name=l551 lab=u_rxf_mem_2__4_}
C {devices/lab_pin.sym} 8490 570 0 0 {name=l552 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 8490 590 0 0 {name=l553 lab=net190}
C {devices/lab_pin.sym} 8670 570 0 1 {name=l554 lab=u_rxf_mem_2__5_}
C {devices/lab_pin.sym} 9010 570 0 0 {name=l555 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 9010 590 0 0 {name=l556 lab=net181}
C {devices/lab_pin.sym} 9190 570 0 1 {name=l557 lab=u_rxf_mem_2__6_}
C {devices/lab_pin.sym} 9530 570 0 0 {name=l558 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 9530 590 0 0 {name=l559 lab=net177}
C {devices/lab_pin.sym} 9710 570 0 1 {name=l560 lab=u_rxf_mem_2__7_}
C {devices/lab_pin.sym} 10050 570 0 0 {name=l561 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 10050 590 0 0 {name=l562 lab=net273}
C {devices/lab_pin.sym} 10230 570 0 1 {name=l563 lab=u_rxf_mem_3__0_}
C {devices/lab_pin.sym} 10570 570 0 0 {name=l564 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 10570 590 0 0 {name=l565 lab=net239}
C {devices/lab_pin.sym} 10750 570 0 1 {name=l566 lab=u_rxf_mem_3__1_}
C {devices/lab_pin.sym} 11090 570 0 0 {name=l567 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 11090 590 0 0 {name=l568 lab=net211}
C {devices/lab_pin.sym} 11270 570 0 1 {name=l569 lab=u_rxf_mem_3__2_}
C {devices/lab_pin.sym} 11610 570 0 0 {name=l570 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 11610 590 0 0 {name=l571 lab=net236}
C {devices/lab_pin.sym} 11790 570 0 1 {name=l572 lab=u_rxf_mem_3__3_}
C {devices/lab_pin.sym} 12130 570 0 0 {name=l573 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 12130 590 0 0 {name=l574 lab=net228}
C {devices/lab_pin.sym} 12310 570 0 1 {name=l575 lab=u_rxf_mem_3__4_}
C {devices/lab_pin.sym} 12650 570 0 0 {name=l576 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 12650 590 0 0 {name=l577 lab=net129}
C {devices/lab_pin.sym} 12830 570 0 1 {name=l578 lab=u_rxf_mem_3__5_}
C {devices/lab_pin.sym} 13170 570 0 0 {name=l579 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 13170 590 0 0 {name=l580 lab=net267}
C {devices/lab_pin.sym} 13350 570 0 1 {name=l581 lab=u_rxf_mem_3__6_}
C {devices/lab_pin.sym} 13690 570 0 0 {name=l582 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 13690 590 0 0 {name=l583 lab=net277}
C {devices/lab_pin.sym} 13870 570 0 1 {name=l584 lab=u_rxf_mem_3__7_}
C {devices/lab_pin.sym} 14210 570 0 0 {name=l585 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 14210 590 0 0 {name=l586 lab=net226}
C {devices/lab_pin.sym} 14390 570 0 1 {name=l587 lab=u_rxf_mem_4__0_}
C {devices/lab_pin.sym} 14730 570 0 0 {name=l588 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 14730 590 0 0 {name=l589 lab=net186}
C {devices/lab_pin.sym} 14910 570 0 1 {name=l590 lab=u_rxf_mem_4__1_}
C {devices/lab_pin.sym} 15250 570 0 0 {name=l591 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 15250 590 0 0 {name=l592 lab=net170}
C {devices/lab_pin.sym} 15430 570 0 1 {name=l593 lab=u_rxf_mem_4__2_}
C {devices/lab_pin.sym} 15770 570 0 0 {name=l594 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 15770 590 0 0 {name=l595 lab=net188}
C {devices/lab_pin.sym} 15950 570 0 1 {name=l596 lab=u_rxf_mem_4__3_}
C {devices/lab_pin.sym} 16290 570 0 0 {name=l597 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 16290 590 0 0 {name=l598 lab=_0165_}
C {devices/lab_pin.sym} 16470 570 0 1 {name=l599 lab=u_rxf_mem_4__4_}
C {devices/lab_pin.sym} 16810 570 0 0 {name=l600 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 16810 590 0 0 {name=l601 lab=net179}
C {devices/lab_pin.sym} 16990 570 0 1 {name=l602 lab=u_rxf_mem_4__5_}
C {devices/lab_pin.sym} 17330 570 0 0 {name=l603 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 17330 590 0 0 {name=l604 lab=net165}
C {devices/lab_pin.sym} 17510 570 0 1 {name=l605 lab=u_rxf_mem_4__6_}
C {devices/lab_pin.sym} 170 710 0 0 {name=l606 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 170 730 0 0 {name=l607 lab=net172}
C {devices/lab_pin.sym} 350 710 0 1 {name=l608 lab=u_rxf_mem_4__7_}
C {devices/lab_pin.sym} 690 710 0 0 {name=l609 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 690 730 0 0 {name=l610 lab=net265}
C {devices/lab_pin.sym} 870 710 0 1 {name=l611 lab=u_rxf_mem_5__0_}
C {devices/lab_pin.sym} 1210 710 0 0 {name=l612 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 1210 730 0 0 {name=l613 lab=net249}
C {devices/lab_pin.sym} 1390 710 0 1 {name=l614 lab=u_rxf_mem_5__1_}
C {devices/lab_pin.sym} 1730 710 0 0 {name=l615 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 1730 730 0 0 {name=l616 lab=net286}
C {devices/lab_pin.sym} 1910 710 0 1 {name=l617 lab=u_rxf_mem_5__2_}
C {devices/lab_pin.sym} 2250 710 0 0 {name=l618 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 2250 730 0 0 {name=l619 lab=net279}
C {devices/lab_pin.sym} 2430 710 0 1 {name=l620 lab=u_rxf_mem_5__3_}
C {devices/lab_pin.sym} 2770 710 0 0 {name=l621 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 2770 730 0 0 {name=l622 lab=_0173_}
C {devices/lab_pin.sym} 2950 710 0 1 {name=l623 lab=u_rxf_mem_5__4_}
C {devices/lab_pin.sym} 3290 710 0 0 {name=l624 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 3290 730 0 0 {name=l625 lab=net203}
C {devices/lab_pin.sym} 3470 710 0 1 {name=l626 lab=u_rxf_mem_5__5_}
C {devices/lab_pin.sym} 3810 710 0 0 {name=l627 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 3810 730 0 0 {name=l628 lab=net217}
C {devices/lab_pin.sym} 3990 710 0 1 {name=l629 lab=u_rxf_mem_5__6_}
C {devices/lab_pin.sym} 4330 710 0 0 {name=l630 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 4330 730 0 0 {name=l631 lab=_0176_}
C {devices/lab_pin.sym} 4510 710 0 1 {name=l632 lab=u_rxf_mem_5__7_}
C {devices/lab_pin.sym} 4850 710 0 0 {name=l633 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 4850 730 0 0 {name=l634 lab=net241}
C {devices/lab_pin.sym} 5030 710 0 1 {name=l635 lab=u_rxf_mem_6__0_}
C {devices/lab_pin.sym} 5370 710 0 0 {name=l636 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 5370 730 0 0 {name=l637 lab=net161}
C {devices/lab_pin.sym} 5550 710 0 1 {name=l638 lab=u_rxf_mem_6__1_}
C {devices/lab_pin.sym} 5890 710 0 0 {name=l639 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 5890 730 0 0 {name=l640 lab=net140}
C {devices/lab_pin.sym} 6070 710 0 1 {name=l641 lab=u_rxf_mem_6__2_}
C {devices/lab_pin.sym} 6410 710 0 0 {name=l642 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 6410 730 0 0 {name=l643 lab=_0180_}
C {devices/lab_pin.sym} 6590 710 0 1 {name=l644 lab=u_rxf_mem_6__3_}
C {devices/lab_pin.sym} 6930 710 0 0 {name=l645 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 6930 730 0 0 {name=l646 lab=net201}
C {devices/lab_pin.sym} 7110 710 0 1 {name=l647 lab=u_rxf_mem_6__4_}
C {devices/lab_pin.sym} 7450 710 0 0 {name=l648 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 7450 730 0 0 {name=l649 lab=net151}
C {devices/lab_pin.sym} 7630 710 0 1 {name=l650 lab=u_rxf_mem_6__5_}
C {devices/lab_pin.sym} 7970 710 0 0 {name=l651 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 7970 730 0 0 {name=l652 lab=net142}
C {devices/lab_pin.sym} 8150 710 0 1 {name=l653 lab=u_rxf_mem_6__6_}
C {devices/lab_pin.sym} 8490 710 0 0 {name=l654 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 8490 730 0 0 {name=l655 lab=net144}
C {devices/lab_pin.sym} 8670 710 0 1 {name=l656 lab=u_rxf_mem_6__7_}
C {devices/lab_pin.sym} 9010 710 0 0 {name=l657 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 9010 730 0 0 {name=l658 lab=net219}
C {devices/lab_pin.sym} 9190 710 0 1 {name=l659 lab=u_rxf_mem_7__0_}
C {devices/lab_pin.sym} 9530 710 0 0 {name=l660 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 9530 730 0 0 {name=l661 lab=net234}
C {devices/lab_pin.sym} 9710 710 0 1 {name=l662 lab=u_rxf_mem_7__1_}
C {devices/lab_pin.sym} 10050 710 0 0 {name=l663 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 10050 730 0 0 {name=l664 lab=net255}
C {devices/lab_pin.sym} 10230 710 0 1 {name=l665 lab=u_rxf_mem_7__2_}
C {devices/lab_pin.sym} 10570 710 0 0 {name=l666 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 10570 730 0 0 {name=l667 lab=net213}
C {devices/lab_pin.sym} 10750 710 0 1 {name=l668 lab=u_rxf_mem_7__3_}
C {devices/lab_pin.sym} 11090 710 0 0 {name=l669 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 11090 730 0 0 {name=l670 lab=_0189_}
C {devices/lab_pin.sym} 11270 710 0 1 {name=l671 lab=u_rxf_mem_7__4_}
C {devices/lab_pin.sym} 11610 710 0 0 {name=l672 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 11610 730 0 0 {name=l673 lab=net270}
C {devices/lab_pin.sym} 11790 710 0 1 {name=l674 lab=u_rxf_mem_7__5_}
C {devices/lab_pin.sym} 12130 710 0 0 {name=l675 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 12130 730 0 0 {name=l676 lab=net174}
C {devices/lab_pin.sym} 12310 710 0 1 {name=l677 lab=u_rxf_mem_7__6_}
C {devices/lab_pin.sym} 12650 710 0 0 {name=l678 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 12650 730 0 0 {name=l679 lab=_0192_}
C {devices/lab_pin.sym} 12830 710 0 1 {name=l680 lab=u_rxf_mem_7__7_}
C {devices/lab_pin.sym} 13170 710 0 0 {name=l681 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 13170 730 0 0 {name=l682 lab=_0193_}
C {devices/lab_pin.sym} 13350 710 0 1 {name=l683 lab=u_txf_mem_0__0_}
C {devices/lab_pin.sym} 13690 710 0 0 {name=l684 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 13690 730 0 0 {name=l685 lab=_0194_}
C {devices/lab_pin.sym} 13870 710 0 1 {name=l686 lab=u_txf_mem_0__1_}
C {devices/lab_pin.sym} 14210 710 0 0 {name=l687 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 14210 730 0 0 {name=l688 lab=_0195_}
C {devices/lab_pin.sym} 14390 710 0 1 {name=l689 lab=u_txf_mem_0__2_}
C {devices/lab_pin.sym} 14730 710 0 0 {name=l690 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 14730 730 0 0 {name=l691 lab=_0196_}
C {devices/lab_pin.sym} 14910 710 0 1 {name=l692 lab=u_txf_mem_0__3_}
C {devices/lab_pin.sym} 15250 710 0 0 {name=l693 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 15250 730 0 0 {name=l694 lab=_0197_}
C {devices/lab_pin.sym} 15430 710 0 1 {name=l695 lab=u_txf_mem_0__4_}
C {devices/lab_pin.sym} 15770 710 0 0 {name=l696 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 15770 730 0 0 {name=l697 lab=_0198_}
C {devices/lab_pin.sym} 15950 710 0 1 {name=l698 lab=u_txf_mem_0__5_}
C {devices/lab_pin.sym} 16290 710 0 0 {name=l699 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 16290 730 0 0 {name=l700 lab=_0199_}
C {devices/lab_pin.sym} 16470 710 0 1 {name=l701 lab=u_txf_mem_0__6_}
C {devices/lab_pin.sym} 16810 710 0 0 {name=l702 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 16810 730 0 0 {name=l703 lab=_0200_}
C {devices/lab_pin.sym} 16990 710 0 1 {name=l704 lab=u_txf_mem_0__7_}
C {devices/lab_pin.sym} 17330 710 0 0 {name=l705 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 17330 730 0 0 {name=l706 lab=_0201_}
C {devices/lab_pin.sym} 17510 710 0 1 {name=l707 lab=u_txf_mem_1__0_}
C {devices/lab_pin.sym} 170 850 0 0 {name=l708 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 170 870 0 0 {name=l709 lab=_0202_}
C {devices/lab_pin.sym} 350 850 0 1 {name=l710 lab=u_txf_mem_1__1_}
C {devices/lab_pin.sym} 690 850 0 0 {name=l711 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 690 870 0 0 {name=l712 lab=_0203_}
C {devices/lab_pin.sym} 870 850 0 1 {name=l713 lab=u_txf_mem_1__2_}
C {devices/lab_pin.sym} 1210 850 0 0 {name=l714 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 1210 870 0 0 {name=l715 lab=_0204_}
C {devices/lab_pin.sym} 1390 850 0 1 {name=l716 lab=u_txf_mem_1__3_}
C {devices/lab_pin.sym} 1730 850 0 0 {name=l717 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 1730 870 0 0 {name=l718 lab=_0205_}
C {devices/lab_pin.sym} 1910 850 0 1 {name=l719 lab=u_txf_mem_1__4_}
C {devices/lab_pin.sym} 2250 850 0 0 {name=l720 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 2250 870 0 0 {name=l721 lab=_0206_}
C {devices/lab_pin.sym} 2430 850 0 1 {name=l722 lab=u_txf_mem_1__5_}
C {devices/lab_pin.sym} 2770 850 0 0 {name=l723 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 2770 870 0 0 {name=l724 lab=_0207_}
C {devices/lab_pin.sym} 2950 850 0 1 {name=l725 lab=u_txf_mem_1__6_}
C {devices/lab_pin.sym} 3290 850 0 0 {name=l726 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 3290 870 0 0 {name=l727 lab=_0208_}
C {devices/lab_pin.sym} 3470 850 0 1 {name=l728 lab=u_txf_mem_1__7_}
C {devices/lab_pin.sym} 3810 850 0 0 {name=l729 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 3810 870 0 0 {name=l730 lab=_0209_}
C {devices/lab_pin.sym} 3990 850 0 1 {name=l731 lab=u_txf_mem_2__0_}
C {devices/lab_pin.sym} 4330 850 0 0 {name=l732 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 4330 870 0 0 {name=l733 lab=_0210_}
C {devices/lab_pin.sym} 4510 850 0 1 {name=l734 lab=u_txf_mem_2__1_}
C {devices/lab_pin.sym} 4850 850 0 0 {name=l735 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 4850 870 0 0 {name=l736 lab=_0211_}
C {devices/lab_pin.sym} 5030 850 0 1 {name=l737 lab=u_txf_mem_2__2_}
C {devices/lab_pin.sym} 5370 850 0 0 {name=l738 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 5370 870 0 0 {name=l739 lab=_0212_}
C {devices/lab_pin.sym} 5550 850 0 1 {name=l740 lab=u_txf_mem_2__3_}
C {devices/lab_pin.sym} 5890 850 0 0 {name=l741 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 5890 870 0 0 {name=l742 lab=_0213_}
C {devices/lab_pin.sym} 6070 850 0 1 {name=l743 lab=u_txf_mem_2__4_}
C {devices/lab_pin.sym} 6410 850 0 0 {name=l744 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 6410 870 0 0 {name=l745 lab=_0214_}
C {devices/lab_pin.sym} 6590 850 0 1 {name=l746 lab=u_txf_mem_2__5_}
C {devices/lab_pin.sym} 6930 850 0 0 {name=l747 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 6930 870 0 0 {name=l748 lab=_0215_}
C {devices/lab_pin.sym} 7110 850 0 1 {name=l749 lab=u_txf_mem_2__6_}
C {devices/lab_pin.sym} 7450 850 0 0 {name=l750 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 7450 870 0 0 {name=l751 lab=_0216_}
C {devices/lab_pin.sym} 7630 850 0 1 {name=l752 lab=u_txf_mem_2__7_}
C {devices/lab_pin.sym} 7970 850 0 0 {name=l753 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 7970 870 0 0 {name=l754 lab=_0217_}
C {devices/lab_pin.sym} 8150 850 0 1 {name=l755 lab=u_txf_mem_3__0_}
C {devices/lab_pin.sym} 8490 850 0 0 {name=l756 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 8490 870 0 0 {name=l757 lab=_0218_}
C {devices/lab_pin.sym} 8670 850 0 1 {name=l758 lab=u_txf_mem_3__1_}
C {devices/lab_pin.sym} 9010 850 0 0 {name=l759 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 9010 870 0 0 {name=l760 lab=_0219_}
C {devices/lab_pin.sym} 9190 850 0 1 {name=l761 lab=u_txf_mem_3__2_}
C {devices/lab_pin.sym} 9530 850 0 0 {name=l762 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 9530 870 0 0 {name=l763 lab=_0220_}
C {devices/lab_pin.sym} 9710 850 0 1 {name=l764 lab=u_txf_mem_3__3_}
C {devices/lab_pin.sym} 170 1160 0 0 {name=l765 lab=net81}
C {devices/lab_pin.sym} 250 1160 0 1 {name=l766 lab=net82}
C {devices/lab_pin.sym} 690 1160 0 0 {name=l767 lab=net83}
C {devices/lab_pin.sym} 770 1160 0 1 {name=l768 lab=net84}
C {devices/lab_pin.sym} 1210 1160 0 0 {name=l769 lab=net92}
C {devices/lab_pin.sym} 1290 1160 0 1 {name=l770 lab=net93}
C {devices/lab_pin.sym} 1730 1160 0 0 {name=l771 lab=_0546_}
C {devices/lab_pin.sym} 1810 1160 0 1 {name=l772 lab=net49}
C {devices/lab_pin.sym} 2250 1160 0 0 {name=l773 lab=_0347_}
C {devices/lab_pin.sym} 2330 1160 0 1 {name=l774 lab=net66}
C {devices/lab_pin.sym} 2770 1160 0 0 {name=l775 lab=net85}
C {devices/lab_pin.sym} 2850 1160 0 1 {name=l776 lab=net86}
C {devices/lab_pin.sym} 3290 1160 0 0 {name=l777 lab=net87}
C {devices/lab_pin.sym} 3370 1160 0 1 {name=l778 lab=net88}
C {devices/lab_pin.sym} 3810 1160 0 0 {name=l779 lab=net94}
C {devices/lab_pin.sym} 3890 1160 0 1 {name=l780 lab=net95}
C {devices/lab_pin.sym} 4330 1160 0 0 {name=l781 lab=net96}
C {devices/lab_pin.sym} 4410 1160 0 1 {name=l782 lab=net97}
C {devices/lab_pin.sym} 4850 1160 0 0 {name=l783 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 4930 1160 0 1 {name=l784 lab=nc_clkload2_Y}
C {devices/lab_pin.sym} 5370 1160 0 0 {name=l785 lab=_0511_}
C {devices/lab_pin.sym} 5450 1160 0 1 {name=l786 lab=net52}
C {devices/lab_pin.sym} 5890 1160 0 0 {name=l787 lab=net55}
C {devices/lab_pin.sym} 5970 1160 0 1 {name=l788 lab=net54}
C {devices/lab_pin.sym} 6410 1160 0 0 {name=l789 lab=_0500_}
C {devices/lab_pin.sym} 6490 1160 0 1 {name=l790 lab=net58}
C {devices/lab_pin.sym} 6930 1160 0 0 {name=l791 lab=net68}
C {devices/lab_pin.sym} 7010 1160 0 1 {name=l792 lab=net67}
C {devices/lab_pin.sym} 7450 1160 0 0 {name=l793 lab=tx_busy}
C {devices/lab_pin.sym} 7530 1160 0 1 {name=l794 lab=net68}
C {devices/lab_pin.sym} 7970 1160 0 0 {name=l795 lab=u_txf_rptr_1_}
C {devices/lab_pin.sym} 8050 1160 0 1 {name=l796 lab=net69}
C {devices/lab_pin.sym} 8490 1160 0 0 {name=l797 lab=u_txf_rptr_0_}
C {devices/lab_pin.sym} 8570 1160 0 1 {name=l798 lab=net70}
C {devices/lab_pin.sym} 9010 1160 0 0 {name=l799 lab=u_txf_rptr_0_}
C {devices/lab_pin.sym} 9090 1160 0 1 {name=l800 lab=net71}
C {devices/lab_pin.sym} 9530 1160 0 0 {name=l801 lab=net73}
C {devices/lab_pin.sym} 9610 1160 0 1 {name=l802 lab=net72}
C {devices/lab_pin.sym} 10050 1160 0 0 {name=l803 lab=u_txf_rptr_0_}
C {devices/lab_pin.sym} 10130 1160 0 1 {name=l804 lab=net73}
C {devices/lab_pin.sym} 10570 1160 0 0 {name=l805 lab=u_rxf_rptr_1_}
C {devices/lab_pin.sym} 10650 1160 0 1 {name=l806 lab=net74}
C {devices/lab_pin.sym} 11090 1160 0 0 {name=l807 lab=u_rxf_rptr_1_}
C {devices/lab_pin.sym} 11170 1160 0 1 {name=l808 lab=net76}
C {devices/lab_pin.sym} 11610 1160 0 0 {name=l809 lab=net78}
C {devices/lab_pin.sym} 11690 1160 0 1 {name=l810 lab=net77}
C {devices/lab_pin.sym} 12130 1160 0 0 {name=l811 lab=u_rxf_rptr_0_}
C {devices/lab_pin.sym} 12210 1160 0 1 {name=l812 lab=net78}
C {devices/lab_pin.sym} 12650 1160 0 0 {name=l813 lab=u_rxf_rptr_0_}
C {devices/lab_pin.sym} 12730 1160 0 1 {name=l814 lab=net79}
C {devices/lab_pin.sym} 13170 1160 0 0 {name=l815 lab=net19}
C {devices/lab_pin.sym} 13250 1160 0 1 {name=l816 lab=net91}
C {devices/lab_pin.sym} 13690 1160 0 0 {name=l817 lab=rx_en}
C {devices/lab_pin.sym} 13770 1160 0 1 {name=l818 lab=net20}
C {devices/lab_pin.sym} 14210 1160 0 0 {name=l819 lab=net57}
C {devices/lab_pin.sym} 14290 1160 0 1 {name=l820 lab=net56}
C {devices/lab_pin.sym} 14730 1160 0 0 {name=l821 lab=_0225_}
C {devices/lab_pin.sym} 14810 1160 0 1 {name=l822 lab=net57}
C {devices/lab_pin.sym} 15250 1160 0 0 {name=l823 lab=net343}
C {devices/lab_pin.sym} 15330 1160 0 1 {name=l824 lab=net59}
C {devices/lab_pin.sym} 15770 1160 0 0 {name=l825 lab=net61}
C {devices/lab_pin.sym} 15850 1160 0 1 {name=l826 lab=net60}
C {devices/lab_pin.sym} 16290 1160 0 0 {name=l827 lab=net64}
C {devices/lab_pin.sym} 16370 1160 0 1 {name=l828 lab=net62}
C {devices/lab_pin.sym} 16810 1160 0 0 {name=l829 lab=net64}
C {devices/lab_pin.sym} 16890 1160 0 1 {name=l830 lab=net63}
C {devices/lab_pin.sym} 17330 1160 0 0 {name=l831 lab=_0444_}
C {devices/lab_pin.sym} 17410 1160 0 1 {name=l832 lab=net65}
C {devices/lab_pin.sym} 170 1280 0 0 {name=l833 lab=_0594_}
C {devices/lab_pin.sym} 250 1280 0 1 {name=l834 lab=net343}
C {devices/lab_pin.sym} 690 1280 0 0 {name=l835 lab=net33}
C {devices/lab_pin.sym} 770 1280 0 1 {name=l836 lab=frame_err}
C {devices/lab_pin.sym} 1210 1280 0 0 {name=l837 lab=net34}
C {devices/lab_pin.sym} 1290 1280 0 1 {name=l838 lab=overrun}
C {devices/lab_pin.sym} 1730 1280 0 0 {name=l839 lab=net35}
C {devices/lab_pin.sym} 1810 1280 0 1 {name=l840 lab=rx_empty}
C {devices/lab_pin.sym} 2250 1280 0 0 {name=l841 lab=net36}
C {devices/lab_pin.sym} 2330 1280 0 1 {name=l842 lab=rx_full}
C {devices/lab_pin.sym} 2770 1280 0 0 {name=l843 lab=net37}
C {devices/lab_pin.sym} 2850 1280 0 1 {name=l844 lab=rx_rdata[0]}
C {devices/lab_pin.sym} 3290 1280 0 0 {name=l845 lab=net38}
C {devices/lab_pin.sym} 3370 1280 0 1 {name=l846 lab=rx_rdata[1]}
C {devices/lab_pin.sym} 3810 1280 0 0 {name=l847 lab=net39}
C {devices/lab_pin.sym} 3890 1280 0 1 {name=l848 lab=rx_rdata[2]}
C {devices/lab_pin.sym} 4330 1280 0 0 {name=l849 lab=net40}
C {devices/lab_pin.sym} 4410 1280 0 1 {name=l850 lab=rx_rdata[3]}
C {devices/lab_pin.sym} 4850 1280 0 0 {name=l851 lab=net41}
C {devices/lab_pin.sym} 4930 1280 0 1 {name=l852 lab=rx_rdata[4]}
C {devices/lab_pin.sym} 5370 1280 0 0 {name=l853 lab=net42}
C {devices/lab_pin.sym} 5450 1280 0 1 {name=l854 lab=rx_rdata[5]}
C {devices/lab_pin.sym} 5890 1280 0 0 {name=l855 lab=net43}
C {devices/lab_pin.sym} 5970 1280 0 1 {name=l856 lab=rx_rdata[6]}
C {devices/lab_pin.sym} 6410 1280 0 0 {name=l857 lab=net44}
C {devices/lab_pin.sym} 6490 1280 0 1 {name=l858 lab=rx_rdata[7]}
C {devices/lab_pin.sym} 6930 1280 0 0 {name=l859 lab=net45}
C {devices/lab_pin.sym} 7010 1280 0 1 {name=l860 lab=tx_empty}
C {devices/lab_pin.sym} 7450 1280 0 0 {name=l861 lab=net46}
C {devices/lab_pin.sym} 7530 1280 0 1 {name=l862 lab=tx_full}
C {devices/lab_pin.sym} 7970 1280 0 0 {name=l863 lab=net47}
C {devices/lab_pin.sym} 8050 1280 0 1 {name=l864 lab=tx_idle}
C {devices/lab_pin.sym} 8490 1280 0 0 {name=l865 lab=net48}
C {devices/lab_pin.sym} 8570 1280 0 1 {name=l866 lab=txd}
C {devices/lab_pin.sym} 9010 1280 0 0 {name=l867 lab=_0296_}
C {devices/lab_pin.sym} 9090 1280 0 1 {name=l868 lab=net55}
C {devices/lab_pin.sym} 9530 1280 0 0 {name=l869 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 9610 1280 0 1 {name=l870 lab=nc_clkload0_X}
C {devices/lab_pin.sym} 10050 1280 0 0 {name=l871 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 10130 1280 0 1 {name=l872 lab=nc_clkload5_X}
C {devices/lab_pin.sym} 10570 1280 0 0 {name=l873 lab=net100}
C {devices/lab_pin.sym} 10650 1280 0 1 {name=l874 lab=net101}
C {devices/lab_pin.sym} 11090 1280 0 0 {name=l875 lab=net89}
C {devices/lab_pin.sym} 11170 1280 0 1 {name=l876 lab=net90}
C {devices/lab_pin.sym} 11610 1280 0 0 {name=l877 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 11690 1280 0 1 {name=l878 lab=clknet_leaf_0_clk}
C {devices/lab_pin.sym} 12130 1280 0 0 {name=l879 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 12210 1280 0 1 {name=l880 lab=clknet_leaf_1_clk}
C {devices/lab_pin.sym} 12650 1280 0 0 {name=l881 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 12730 1280 0 1 {name=l882 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 13170 1280 0 0 {name=l883 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 13250 1280 0 1 {name=l884 lab=clknet_leaf_3_clk}
C {devices/lab_pin.sym} 13690 1280 0 0 {name=l885 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 13770 1280 0 1 {name=l886 lab=clknet_leaf_4_clk}
C {devices/lab_pin.sym} 14210 1280 0 0 {name=l887 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 14290 1280 0 1 {name=l888 lab=clknet_leaf_5_clk}
C {devices/lab_pin.sym} 14730 1280 0 0 {name=l889 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 14810 1280 0 1 {name=l890 lab=clknet_leaf_6_clk}
C {devices/lab_pin.sym} 15250 1280 0 0 {name=l891 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 15330 1280 0 1 {name=l892 lab=clknet_leaf_7_clk}
C {devices/lab_pin.sym} 15770 1280 0 0 {name=l893 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 15850 1280 0 1 {name=l894 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 16290 1280 0 0 {name=l895 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 16370 1280 0 1 {name=l896 lab=clknet_leaf_9_clk}
C {devices/lab_pin.sym} 16810 1280 0 0 {name=l897 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 16890 1280 0 1 {name=l898 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 17330 1280 0 0 {name=l899 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 17410 1280 0 1 {name=l900 lab=clknet_leaf_11_clk}
C {devices/lab_pin.sym} 170 1400 0 0 {name=l901 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 250 1400 0 1 {name=l902 lab=clknet_leaf_12_clk}
C {devices/lab_pin.sym} 690 1400 0 0 {name=l903 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 770 1400 0 1 {name=l904 lab=clknet_leaf_13_clk}
C {devices/lab_pin.sym} 1210 1400 0 0 {name=l905 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 1290 1400 0 1 {name=l906 lab=clknet_leaf_14_clk}
C {devices/lab_pin.sym} 1730 1400 0 0 {name=l907 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 1810 1400 0 1 {name=l908 lab=clknet_leaf_15_clk}
C {devices/lab_pin.sym} 2250 1400 0 0 {name=l909 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 2330 1400 0 1 {name=l910 lab=clknet_leaf_16_clk}
C {devices/lab_pin.sym} 2770 1400 0 0 {name=l911 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 2850 1400 0 1 {name=l912 lab=clknet_leaf_17_clk}
C {devices/lab_pin.sym} 3290 1400 0 0 {name=l913 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 3370 1400 0 1 {name=l914 lab=clknet_leaf_18_clk}
C {devices/lab_pin.sym} 3810 1400 0 0 {name=l915 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 3890 1400 0 1 {name=l916 lab=clknet_leaf_19_clk}
C {devices/lab_pin.sym} 4330 1400 0 0 {name=l917 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 4410 1400 0 1 {name=l918 lab=clknet_leaf_20_clk}
C {devices/lab_pin.sym} 4850 1400 0 0 {name=l919 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 4930 1400 0 1 {name=l920 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 5370 1400 0 0 {name=l921 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 5450 1400 0 1 {name=l922 lab=clknet_leaf_22_clk}
C {devices/lab_pin.sym} 5890 1400 0 0 {name=l923 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 5970 1400 0 1 {name=l924 lab=clknet_leaf_23_clk}
C {devices/lab_pin.sym} 6410 1400 0 0 {name=l925 lab=clknet_leaf_2_clk}
C {devices/lab_pin.sym} 6490 1400 0 1 {name=l926 lab=nc_clkload3_X}
C {devices/lab_pin.sym} 6930 1400 0 0 {name=l927 lab=clknet_leaf_8_clk}
C {devices/lab_pin.sym} 7010 1400 0 1 {name=l928 lab=nc_clkload4_X}
C {devices/lab_pin.sym} 7450 1400 0 0 {name=l929 lab=clknet_leaf_10_clk}
C {devices/lab_pin.sym} 7530 1400 0 1 {name=l930 lab=nc_clkload6_X}
C {devices/lab_pin.sym} 7970 1400 0 0 {name=l931 lab=clk}
C {devices/lab_pin.sym} 8050 1400 0 1 {name=l932 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8490 1400 0 0 {name=l933 lab=clknet_0_clk}
C {devices/lab_pin.sym} 8570 1400 0 1 {name=l934 lab=clknet_2_0__leaf_clk}
C {devices/lab_pin.sym} 9010 1400 0 0 {name=l935 lab=clknet_0_clk}
C {devices/lab_pin.sym} 9090 1400 0 1 {name=l936 lab=clknet_2_1__leaf_clk}
C {devices/lab_pin.sym} 9530 1400 0 0 {name=l937 lab=clknet_0_clk}
C {devices/lab_pin.sym} 9610 1400 0 1 {name=l938 lab=clknet_2_2__leaf_clk}
C {devices/lab_pin.sym} 10050 1400 0 0 {name=l939 lab=clknet_0_clk}
C {devices/lab_pin.sym} 10130 1400 0 1 {name=l940 lab=clknet_2_3__leaf_clk}
C {devices/lab_pin.sym} 10570 1400 0 0 {name=l941 lab=clknet_leaf_21_clk}
C {devices/lab_pin.sym} 10650 1400 0 1 {name=l942 lab=nc_clkload1_Y}
C {devices/lab_pin.sym} 11090 1400 0 0 {name=l943 lab=_0316_}
C {devices/lab_pin.sym} 11170 1400 0 1 {name=l944 lab=net50}
C {devices/lab_pin.sym} 11610 1400 0 0 {name=l945 lab=_0316_}
C {devices/lab_pin.sym} 11690 1400 0 1 {name=l946 lab=net51}
C {devices/lab_pin.sym} 12130 1400 0 0 {name=l947 lab=_0511_}
C {devices/lab_pin.sym} 12210 1400 0 1 {name=l948 lab=net53}
C {devices/lab_pin.sym} 12650 1400 0 0 {name=l949 lab=u_rxf_rptr_1_}
C {devices/lab_pin.sym} 12730 1400 0 1 {name=l950 lab=net75}
C {devices/lab_pin.sym} 13170 1400 0 0 {name=l951 lab=u_rxf_rptr_0_}
C {devices/lab_pin.sym} 13250 1400 0 1 {name=l952 lab=net80}
C {devices/lab_pin.sym} 13690 1400 0 0 {name=l953 lab=net88}
C {devices/lab_pin.sym} 13770 1400 0 1 {name=l954 lab=net81}
C {devices/lab_pin.sym} 14210 1400 0 0 {name=l955 lab=net87}
C {devices/lab_pin.sym} 14290 1400 0 1 {name=l956 lab=net83}
C {devices/lab_pin.sym} 14730 1400 0 0 {name=l957 lab=net87}
C {devices/lab_pin.sym} 14810 1400 0 1 {name=l958 lab=net85}
C {devices/lab_pin.sym} 15250 1400 0 0 {name=l959 lab=net19}
C {devices/lab_pin.sym} 15330 1400 0 1 {name=l960 lab=net87}
C {devices/lab_pin.sym} 15770 1400 0 0 {name=l961 lab=net19}
C {devices/lab_pin.sym} 15850 1400 0 1 {name=l962 lab=net89}
C {devices/lab_pin.sym} 16290 1400 0 0 {name=l963 lab=net99}
C {devices/lab_pin.sym} 16370 1400 0 1 {name=l964 lab=net92}
C {devices/lab_pin.sym} 16810 1400 0 0 {name=l965 lab=net98}
C {devices/lab_pin.sym} 16890 1400 0 1 {name=l966 lab=net94}
C {devices/lab_pin.sym} 17330 1400 0 0 {name=l967 lab=net99}
C {devices/lab_pin.sym} 17410 1400 0 1 {name=l968 lab=net96}
C {devices/lab_pin.sym} 170 1520 0 0 {name=l969 lab=net99}
C {devices/lab_pin.sym} 250 1520 0 1 {name=l970 lab=net98}
C {devices/lab_pin.sym} 690 1520 0 0 {name=l971 lab=net100}
C {devices/lab_pin.sym} 770 1520 0 1 {name=l972 lab=net99}
C {devices/lab_pin.sym} 1210 1520 0 0 {name=l973 lab=net19}
C {devices/lab_pin.sym} 1290 1520 0 1 {name=l974 lab=net100}
C {devices/lab_pin.sym} 1730 1520 0 0 {name=l975 lab=rxd_q_0_}
C {devices/lab_pin.sym} 1810 1520 0 1 {name=l976 lab=net102}
C {devices/lab_pin.sym} 2250 1520 0 0 {name=l977 lab=u_txf_mem_6__4_}
C {devices/lab_pin.sym} 2330 1520 0 1 {name=l978 lab=net103}
C {devices/lab_pin.sym} 2770 1520 0 0 {name=l979 lab=u_txf_mem_0__0_}
C {devices/lab_pin.sym} 2850 1520 0 1 {name=l980 lab=net104}
C {devices/lab_pin.sym} 3290 1520 0 0 {name=l981 lab=u_txf_mem_6__5_}
C {devices/lab_pin.sym} 3370 1520 0 1 {name=l982 lab=net105}
C {devices/lab_pin.sym} 3810 1520 0 0 {name=l983 lab=u_txf_mem_0__4_}
C {devices/lab_pin.sym} 3890 1520 0 1 {name=l984 lab=net106}
C {devices/lab_pin.sym} 4330 1520 0 0 {name=l985 lab=u_txf_mem_0__5_}
C {devices/lab_pin.sym} 4410 1520 0 1 {name=l986 lab=net107}
C {devices/lab_pin.sym} 4850 1520 0 0 {name=l987 lab=u_txf_mem_2__5_}
C {devices/lab_pin.sym} 4930 1520 0 1 {name=l988 lab=net108}
C {devices/lab_pin.sym} 5370 1520 0 0 {name=l989 lab=u_txf_mem_1__0_}
C {devices/lab_pin.sym} 5450 1520 0 1 {name=l990 lab=net109}
C {devices/lab_pin.sym} 5890 1520 0 0 {name=l991 lab=u_txf_mem_4__2_}
C {devices/lab_pin.sym} 5970 1520 0 1 {name=l992 lab=net110}
C {devices/lab_pin.sym} 6410 1520 0 0 {name=l993 lab=u_txf_mem_2__4_}
C {devices/lab_pin.sym} 6490 1520 0 1 {name=l994 lab=net111}
C {devices/lab_pin.sym} 6930 1520 0 0 {name=l995 lab=u_txf_mem_4__5_}
C {devices/lab_pin.sym} 7010 1520 0 1 {name=l996 lab=net112}
C {devices/lab_pin.sym} 7450 1520 0 0 {name=l997 lab=u_txf_mem_5__0_}
C {devices/lab_pin.sym} 7530 1520 0 1 {name=l998 lab=net113}
C {devices/lab_pin.sym} 7970 1520 0 0 {name=l999 lab=u_txf_mem_3__4_}
C {devices/lab_pin.sym} 8050 1520 0 1 {name=l1000 lab=net114}
C {devices/lab_pin.sym} 8490 1520 0 0 {name=l1001 lab=u_txf_mem_4__1_}
C {devices/lab_pin.sym} 8570 1520 0 1 {name=l1002 lab=net115}
C {devices/lab_pin.sym} 9010 1520 0 0 {name=l1003 lab=u_txf_mem_2__3_}
C {devices/lab_pin.sym} 9090 1520 0 1 {name=l1004 lab=net116}
C {devices/lab_pin.sym} 9530 1520 0 0 {name=l1005 lab=u_txf_mem_4__7_}
C {devices/lab_pin.sym} 9610 1520 0 1 {name=l1006 lab=net117}
C {devices/lab_pin.sym} 10050 1520 0 0 {name=l1007 lab=u_rxf_mem_0__5_}
C {devices/lab_pin.sym} 10130 1520 0 1 {name=l1008 lab=net118}
C {devices/lab_pin.sym} 10570 1520 0 0 {name=l1009 lab=_0134_}
C {devices/lab_pin.sym} 10650 1520 0 1 {name=l1010 lab=net119}
C {devices/lab_pin.sym} 11090 1520 0 0 {name=l1011 lab=u_txf_mem_2__1_}
C {devices/lab_pin.sym} 11170 1520 0 1 {name=l1012 lab=net120}
C {devices/lab_pin.sym} 11610 1520 0 0 {name=l1013 lab=u_rxf_mem_0__7_}
C {devices/lab_pin.sym} 11690 1520 0 1 {name=l1014 lab=net121}
C {devices/lab_pin.sym} 12130 1520 0 0 {name=l1015 lab=_0136_}
C {devices/lab_pin.sym} 12210 1520 0 1 {name=l1016 lab=net122}
C {devices/lab_pin.sym} 12650 1520 0 0 {name=l1017 lab=u_rxf_mem_1__6_}
C {devices/lab_pin.sym} 12730 1520 0 1 {name=l1018 lab=net123}
C {devices/lab_pin.sym} 13170 1520 0 0 {name=l1019 lab=_0143_}
C {devices/lab_pin.sym} 13250 1520 0 1 {name=l1020 lab=net124}
C {devices/lab_pin.sym} 13690 1520 0 0 {name=l1021 lab=u_txf_mem_1__4_}
C {devices/lab_pin.sym} 13770 1520 0 1 {name=l1022 lab=net125}
C {devices/lab_pin.sym} 14210 1520 0 0 {name=l1023 lab=u_rxf_mem_1__5_}
C {devices/lab_pin.sym} 14290 1520 0 1 {name=l1024 lab=net126}
C {devices/lab_pin.sym} 14730 1520 0 0 {name=l1025 lab=_0142_}
C {devices/lab_pin.sym} 14810 1520 0 1 {name=l1026 lab=net127}
C {devices/lab_pin.sym} 15250 1520 0 0 {name=l1027 lab=u_rxf_mem_3__5_}
C {devices/lab_pin.sym} 15330 1520 0 1 {name=l1028 lab=net128}
C {devices/lab_pin.sym} 15770 1520 0 0 {name=l1029 lab=_0158_}
C {devices/lab_pin.sym} 15850 1520 0 1 {name=l1030 lab=net129}
C {devices/lab_pin.sym} 16290 1520 0 0 {name=l1031 lab=u_rxf_mem_1__2_}
C {devices/lab_pin.sym} 16370 1520 0 1 {name=l1032 lab=net130}
C {devices/lab_pin.sym} 16810 1520 0 0 {name=l1033 lab=_0139_}
C {devices/lab_pin.sym} 16890 1520 0 1 {name=l1034 lab=net131}
C {devices/lab_pin.sym} 17330 1520 0 0 {name=l1035 lab=u_txf_mem_6__0_}
C {devices/lab_pin.sym} 17410 1520 0 1 {name=l1036 lab=net132}
C {devices/lab_pin.sym} 170 1640 0 0 {name=l1037 lab=u_txf_mem_3__0_}
C {devices/lab_pin.sym} 250 1640 0 1 {name=l1038 lab=net133}
C {devices/lab_pin.sym} 690 1640 0 0 {name=l1039 lab=u_txf_mem_3__5_}
C {devices/lab_pin.sym} 770 1640 0 1 {name=l1040 lab=net134}
C {devices/lab_pin.sym} 1210 1640 0 0 {name=l1041 lab=u_rxf_mem_1__3_}
C {devices/lab_pin.sym} 1290 1640 0 1 {name=l1042 lab=net135}
C {devices/lab_pin.sym} 1730 1640 0 0 {name=l1043 lab=_0140_}
C {devices/lab_pin.sym} 1810 1640 0 1 {name=l1044 lab=net136}
C {devices/lab_pin.sym} 2250 1640 0 0 {name=l1045 lab=u_rxf_mem_1__0_}
C {devices/lab_pin.sym} 2330 1640 0 1 {name=l1046 lab=net137}
C {devices/lab_pin.sym} 2770 1640 0 0 {name=l1047 lab=_0137_}
C {devices/lab_pin.sym} 2850 1640 0 1 {name=l1048 lab=net138}
C {devices/lab_pin.sym} 3290 1640 0 0 {name=l1049 lab=u_rxf_mem_6__2_}
C {devices/lab_pin.sym} 3370 1640 0 1 {name=l1050 lab=net139}
C {devices/lab_pin.sym} 3810 1640 0 0 {name=l1051 lab=_0179_}
C {devices/lab_pin.sym} 3890 1640 0 1 {name=l1052 lab=net140}
C {devices/lab_pin.sym} 4330 1640 0 0 {name=l1053 lab=u_rxf_mem_6__6_}
C {devices/lab_pin.sym} 4410 1640 0 1 {name=l1054 lab=net141}
C {devices/lab_pin.sym} 4850 1640 0 0 {name=l1055 lab=_0183_}
C {devices/lab_pin.sym} 4930 1640 0 1 {name=l1056 lab=net142}
C {devices/lab_pin.sym} 5370 1640 0 0 {name=l1057 lab=u_rxf_mem_6__7_}
C {devices/lab_pin.sym} 5450 1640 0 1 {name=l1058 lab=net143}
C {devices/lab_pin.sym} 5890 1640 0 0 {name=l1059 lab=_0184_}
C {devices/lab_pin.sym} 5970 1640 0 1 {name=l1060 lab=net144}
C {devices/lab_pin.sym} 6410 1640 0 0 {name=l1061 lab=u_txf_mem_2__7_}
C {devices/lab_pin.sym} 6490 1640 0 1 {name=l1062 lab=net145}
C {devices/lab_pin.sym} 6930 1640 0 0 {name=l1063 lab=u_txf_mem_1__6_}
C {devices/lab_pin.sym} 7010 1640 0 1 {name=l1064 lab=net146}
C {devices/lab_pin.sym} 7450 1640 0 0 {name=l1065 lab=u_txf_mem_0__7_}
C {devices/lab_pin.sym} 7530 1640 0 1 {name=l1066 lab=net147}
C {devices/lab_pin.sym} 7970 1640 0 0 {name=l1067 lab=u_rxf_mem_0__2_}
C {devices/lab_pin.sym} 8050 1640 0 1 {name=l1068 lab=net148}
C {devices/lab_pin.sym} 8490 1640 0 0 {name=l1069 lab=_0131_}
C {devices/lab_pin.sym} 8570 1640 0 1 {name=l1070 lab=net149}
C {devices/lab_pin.sym} 9010 1640 0 0 {name=l1071 lab=u_rxf_mem_6__5_}
C {devices/lab_pin.sym} 9090 1640 0 1 {name=l1072 lab=net150}
C {devices/lab_pin.sym} 9530 1640 0 0 {name=l1073 lab=_0182_}
C {devices/lab_pin.sym} 9610 1640 0 1 {name=l1074 lab=net151}
C {devices/lab_pin.sym} 10050 1640 0 0 {name=l1075 lab=u_rxf_mem_1__4_}
C {devices/lab_pin.sym} 10130 1640 0 1 {name=l1076 lab=net152}
C {devices/lab_pin.sym} 10570 1640 0 0 {name=l1077 lab=_0141_}
C {devices/lab_pin.sym} 10650 1640 0 1 {name=l1078 lab=net153}
C {devices/lab_pin.sym} 11090 1640 0 0 {name=l1079 lab=u_rxf_mem_1__1_}
C {devices/lab_pin.sym} 11170 1640 0 1 {name=l1080 lab=net154}
C {devices/lab_pin.sym} 11610 1640 0 0 {name=l1081 lab=_0138_}
C {devices/lab_pin.sym} 11690 1640 0 1 {name=l1082 lab=net155}
C {devices/lab_pin.sym} 12130 1640 0 0 {name=l1083 lab=u_txf_mem_5__7_}
C {devices/lab_pin.sym} 12210 1640 0 1 {name=l1084 lab=net156}
C {devices/lab_pin.sym} 12650 1640 0 0 {name=l1085 lab=u_txf_mem_3__3_}
C {devices/lab_pin.sym} 12730 1640 0 1 {name=l1086 lab=net157}
C {devices/lab_pin.sym} 13170 1640 0 0 {name=l1087 lab=u_txf_mem_2__6_}
C {devices/lab_pin.sym} 13250 1640 0 1 {name=l1088 lab=net158}
C {devices/lab_pin.sym} 13690 1640 0 0 {name=l1089 lab=u_txf_mem_1__7_}
C {devices/lab_pin.sym} 13770 1640 0 1 {name=l1090 lab=net159}
C {devices/lab_pin.sym} 14210 1640 0 0 {name=l1091 lab=u_rxf_mem_6__1_}
C {devices/lab_pin.sym} 14290 1640 0 1 {name=l1092 lab=net160}
C {devices/lab_pin.sym} 14730 1640 0 0 {name=l1093 lab=_0178_}
C {devices/lab_pin.sym} 14810 1640 0 1 {name=l1094 lab=net161}
C {devices/lab_pin.sym} 15250 1640 0 0 {name=l1095 lab=u_txf_mem_5__1_}
C {devices/lab_pin.sym} 15330 1640 0 1 {name=l1096 lab=net162}
C {devices/lab_pin.sym} 15770 1640 0 0 {name=l1097 lab=u_txf_mem_0__1_}
C {devices/lab_pin.sym} 15850 1640 0 1 {name=l1098 lab=net163}
C {devices/lab_pin.sym} 16290 1640 0 0 {name=l1099 lab=u_rxf_mem_4__6_}
C {devices/lab_pin.sym} 16370 1640 0 1 {name=l1100 lab=net164}
C {devices/lab_pin.sym} 16810 1640 0 0 {name=l1101 lab=_0167_}
C {devices/lab_pin.sym} 16890 1640 0 1 {name=l1102 lab=net165}
C {devices/lab_pin.sym} 17330 1640 0 0 {name=l1103 lab=u_txf_mem_0__3_}
C {devices/lab_pin.sym} 17410 1640 0 1 {name=l1104 lab=net166}
C {devices/lab_pin.sym} 170 1760 0 0 {name=l1105 lab=u_txf_mem_4__3_}
C {devices/lab_pin.sym} 250 1760 0 1 {name=l1106 lab=net167}
C {devices/lab_pin.sym} 690 1760 0 0 {name=l1107 lab=u_txf_mem_0__2_}
C {devices/lab_pin.sym} 770 1760 0 1 {name=l1108 lab=net168}
C {devices/lab_pin.sym} 1210 1760 0 0 {name=l1109 lab=u_rxf_mem_4__2_}
C {devices/lab_pin.sym} 1290 1760 0 1 {name=l1110 lab=net169}
C {devices/lab_pin.sym} 1730 1760 0 0 {name=l1111 lab=_0163_}
C {devices/lab_pin.sym} 1810 1760 0 1 {name=l1112 lab=net170}
C {devices/lab_pin.sym} 2250 1760 0 0 {name=l1113 lab=u_rxf_mem_4__7_}
C {devices/lab_pin.sym} 2330 1760 0 1 {name=l1114 lab=net171}
C {devices/lab_pin.sym} 2770 1760 0 0 {name=l1115 lab=_0168_}
C {devices/lab_pin.sym} 2850 1760 0 1 {name=l1116 lab=net172}
C {devices/lab_pin.sym} 3290 1760 0 0 {name=l1117 lab=u_rxf_mem_7__6_}
C {devices/lab_pin.sym} 3370 1760 0 1 {name=l1118 lab=net173}
C {devices/lab_pin.sym} 3810 1760 0 0 {name=l1119 lab=_0191_}
C {devices/lab_pin.sym} 3890 1760 0 1 {name=l1120 lab=net174}
C {devices/lab_pin.sym} 4330 1760 0 0 {name=l1121 lab=u_txf_mem_7__4_}
C {devices/lab_pin.sym} 4410 1760 0 1 {name=l1122 lab=net175}
C {devices/lab_pin.sym} 4850 1760 0 0 {name=l1123 lab=u_rxf_mem_2__7_}
C {devices/lab_pin.sym} 4930 1760 0 1 {name=l1124 lab=net176}
C {devices/lab_pin.sym} 5370 1760 0 0 {name=l1125 lab=_0152_}
C {devices/lab_pin.sym} 5450 1760 0 1 {name=l1126 lab=net177}
C {devices/lab_pin.sym} 5890 1760 0 0 {name=l1127 lab=u_rxf_mem_4__5_}
C {devices/lab_pin.sym} 5970 1760 0 1 {name=l1128 lab=net178}
C {devices/lab_pin.sym} 6410 1760 0 0 {name=l1129 lab=_0166_}
C {devices/lab_pin.sym} 6490 1760 0 1 {name=l1130 lab=net179}
C {devices/lab_pin.sym} 6930 1760 0 0 {name=l1131 lab=u_rxf_mem_2__6_}
C {devices/lab_pin.sym} 7010 1760 0 1 {name=l1132 lab=net180}
C {devices/lab_pin.sym} 7450 1760 0 0 {name=l1133 lab=_0151_}
C {devices/lab_pin.sym} 7530 1760 0 1 {name=l1134 lab=net181}
C {devices/lab_pin.sym} 7970 1760 0 0 {name=l1135 lab=u_txf_mem_3__2_}
C {devices/lab_pin.sym} 8050 1760 0 1 {name=l1136 lab=net182}
C {devices/lab_pin.sym} 8490 1760 0 0 {name=l1137 lab=u_txf_mem_3__6_}
C {devices/lab_pin.sym} 8570 1760 0 1 {name=l1138 lab=net183}
C {devices/lab_pin.sym} 9010 1760 0 0 {name=l1139 lab=u_txf_mem_5__4_}
C {devices/lab_pin.sym} 9090 1760 0 1 {name=l1140 lab=net184}
C {devices/lab_pin.sym} 9530 1760 0 0 {name=l1141 lab=u_rxf_mem_4__1_}
C {devices/lab_pin.sym} 9610 1760 0 1 {name=l1142 lab=net185}
C {devices/lab_pin.sym} 10050 1760 0 0 {name=l1143 lab=_0162_}
C {devices/lab_pin.sym} 10130 1760 0 1 {name=l1144 lab=net186}
C {devices/lab_pin.sym} 10570 1760 0 0 {name=l1145 lab=u_rxf_mem_4__3_}
C {devices/lab_pin.sym} 10650 1760 0 1 {name=l1146 lab=net187}
C {devices/lab_pin.sym} 11090 1760 0 0 {name=l1147 lab=_0164_}
C {devices/lab_pin.sym} 11170 1760 0 1 {name=l1148 lab=net188}
C {devices/lab_pin.sym} 11610 1760 0 0 {name=l1149 lab=u_rxf_mem_2__5_}
C {devices/lab_pin.sym} 11690 1760 0 1 {name=l1150 lab=net189}
C {devices/lab_pin.sym} 12130 1760 0 0 {name=l1151 lab=_0150_}
C {devices/lab_pin.sym} 12210 1760 0 1 {name=l1152 lab=net190}
C {devices/lab_pin.sym} 12650 1760 0 0 {name=l1153 lab=u_txf_mem_5__3_}
C {devices/lab_pin.sym} 12730 1760 0 1 {name=l1154 lab=net191}
C {devices/lab_pin.sym} 13170 1760 0 0 {name=l1155 lab=u_txf_mem_7__1_}
C {devices/lab_pin.sym} 13250 1760 0 1 {name=l1156 lab=net192}
C {devices/lab_pin.sym} 13690 1760 0 0 {name=l1157 lab=u_rxf_mem_1__7_}
C {devices/lab_pin.sym} 13770 1760 0 1 {name=l1158 lab=net193}
C {devices/lab_pin.sym} 14210 1760 0 0 {name=l1159 lab=_0144_}
C {devices/lab_pin.sym} 14290 1760 0 1 {name=l1160 lab=net194}
C {devices/lab_pin.sym} 14730 1760 0 0 {name=l1161 lab=u_txf_mem_6__1_}
C {devices/lab_pin.sym} 14810 1760 0 1 {name=l1162 lab=net195}
C {devices/lab_pin.sym} 15250 1760 0 0 {name=l1163 lab=u_rxf_mem_0__0_}
C {devices/lab_pin.sym} 15330 1760 0 1 {name=l1164 lab=net196}
C {devices/lab_pin.sym} 15770 1760 0 0 {name=l1165 lab=_0129_}
C {devices/lab_pin.sym} 15850 1760 0 1 {name=l1166 lab=net197}
C {devices/lab_pin.sym} 16290 1760 0 0 {name=l1167 lab=u_txf_mem_7__5_}
C {devices/lab_pin.sym} 16370 1760 0 1 {name=l1168 lab=net198}
C {devices/lab_pin.sym} 16810 1760 0 0 {name=l1169 lab=u_txf_mem_3__1_}
C {devices/lab_pin.sym} 16890 1760 0 1 {name=l1170 lab=net199}
C {devices/lab_pin.sym} 17330 1760 0 0 {name=l1171 lab=u_rxf_mem_6__4_}
C {devices/lab_pin.sym} 17410 1760 0 1 {name=l1172 lab=net200}
C {devices/lab_pin.sym} 170 1880 0 0 {name=l1173 lab=_0181_}
C {devices/lab_pin.sym} 250 1880 0 1 {name=l1174 lab=net201}
C {devices/lab_pin.sym} 690 1880 0 0 {name=l1175 lab=u_rxf_mem_5__5_}
C {devices/lab_pin.sym} 770 1880 0 1 {name=l1176 lab=net202}
C {devices/lab_pin.sym} 1210 1880 0 0 {name=l1177 lab=_0174_}
C {devices/lab_pin.sym} 1290 1880 0 1 {name=l1178 lab=net203}
C {devices/lab_pin.sym} 1730 1880 0 0 {name=l1179 lab=u_rxf_mem_5__7_}
C {devices/lab_pin.sym} 1810 1880 0 1 {name=l1180 lab=net204}
C {devices/lab_pin.sym} 2250 1880 0 0 {name=l1181 lab=u_rxf_mem_2__4_}
C {devices/lab_pin.sym} 2330 1880 0 1 {name=l1182 lab=net205}
C {devices/lab_pin.sym} 2770 1880 0 0 {name=l1183 lab=_0149_}
C {devices/lab_pin.sym} 2850 1880 0 1 {name=l1184 lab=net206}
C {devices/lab_pin.sym} 3290 1880 0 0 {name=l1185 lab=u_txf_mem_3__7_}
C {devices/lab_pin.sym} 3370 1880 0 1 {name=l1186 lab=net207}
C {devices/lab_pin.sym} 3810 1880 0 0 {name=l1187 lab=u_rxf_mem_2__1_}
C {devices/lab_pin.sym} 3890 1880 0 1 {name=l1188 lab=net208}
C {devices/lab_pin.sym} 4330 1880 0 0 {name=l1189 lab=_0146_}
C {devices/lab_pin.sym} 4410 1880 0 1 {name=l1190 lab=net209}
C {devices/lab_pin.sym} 4850 1880 0 0 {name=l1191 lab=u_rxf_mem_3__2_}
C {devices/lab_pin.sym} 4930 1880 0 1 {name=l1192 lab=net210}
C {devices/lab_pin.sym} 5370 1880 0 0 {name=l1193 lab=_0155_}
C {devices/lab_pin.sym} 5450 1880 0 1 {name=l1194 lab=net211}
C {devices/lab_pin.sym} 5890 1880 0 0 {name=l1195 lab=u_rxf_mem_7__3_}
C {devices/lab_pin.sym} 5970 1880 0 1 {name=l1196 lab=net212}
C {devices/lab_pin.sym} 6410 1880 0 0 {name=l1197 lab=_0188_}
C {devices/lab_pin.sym} 6490 1880 0 1 {name=l1198 lab=net213}
C {devices/lab_pin.sym} 6930 1880 0 0 {name=l1199 lab=u_txf_mem_6__2_}
C {devices/lab_pin.sym} 7010 1880 0 1 {name=l1200 lab=net214}
C {devices/lab_pin.sym} 7450 1880 0 0 {name=l1201 lab=u_txf_mem_1__1_}
C {devices/lab_pin.sym} 7530 1880 0 1 {name=l1202 lab=net215}
C {devices/lab_pin.sym} 7970 1880 0 0 {name=l1203 lab=u_rxf_mem_5__6_}
C {devices/lab_pin.sym} 8050 1880 0 1 {name=l1204 lab=net216}
C {devices/lab_pin.sym} 8490 1880 0 0 {name=l1205 lab=_0175_}
C {devices/lab_pin.sym} 8570 1880 0 1 {name=l1206 lab=net217}
C {devices/lab_pin.sym} 9010 1880 0 0 {name=l1207 lab=u_rxf_mem_7__0_}
C {devices/lab_pin.sym} 9090 1880 0 1 {name=l1208 lab=net218}
C {devices/lab_pin.sym} 9530 1880 0 0 {name=l1209 lab=_0185_}
C {devices/lab_pin.sym} 9610 1880 0 1 {name=l1210 lab=net219}
C {devices/lab_pin.sym} 10050 1880 0 0 {name=l1211 lab=u_rxf_mem_0__3_}
C {devices/lab_pin.sym} 10130 1880 0 1 {name=l1212 lab=net220}
C {devices/lab_pin.sym} 10570 1880 0 0 {name=l1213 lab=_0132_}
C {devices/lab_pin.sym} 10650 1880 0 1 {name=l1214 lab=net221}
C {devices/lab_pin.sym} 11090 1880 0 0 {name=l1215 lab=u_rxf_mem_0__4_}
C {devices/lab_pin.sym} 11170 1880 0 1 {name=l1216 lab=net222}
C {devices/lab_pin.sym} 11610 1880 0 0 {name=l1217 lab=_0133_}
C {devices/lab_pin.sym} 11690 1880 0 1 {name=l1218 lab=net223}
C {devices/lab_pin.sym} 12130 1880 0 0 {name=l1219 lab=u_txf_mem_1__5_}
C {devices/lab_pin.sym} 12210 1880 0 1 {name=l1220 lab=net224}
C {devices/lab_pin.sym} 12650 1880 0 0 {name=l1221 lab=u_rxf_mem_4__0_}
C {devices/lab_pin.sym} 12730 1880 0 1 {name=l1222 lab=net225}
C {devices/lab_pin.sym} 13170 1880 0 0 {name=l1223 lab=_0161_}
C {devices/lab_pin.sym} 13250 1880 0 1 {name=l1224 lab=net226}
C {devices/lab_pin.sym} 13690 1880 0 0 {name=l1225 lab=u_rxf_mem_3__4_}
C {devices/lab_pin.sym} 13770 1880 0 1 {name=l1226 lab=net227}
C {devices/lab_pin.sym} 14210 1880 0 0 {name=l1227 lab=_0157_}
C {devices/lab_pin.sym} 14290 1880 0 1 {name=l1228 lab=net228}
C {devices/lab_pin.sym} 14730 1880 0 0 {name=l1229 lab=u_txf_mem_2__2_}
C {devices/lab_pin.sym} 14810 1880 0 1 {name=l1230 lab=net229}
C {devices/lab_pin.sym} 15250 1880 0 0 {name=l1231 lab=u_rxf_mem_7__4_}
C {devices/lab_pin.sym} 15330 1880 0 1 {name=l1232 lab=net230}
C {devices/lab_pin.sym} 15770 1880 0 0 {name=l1233 lab=u_rxf_mem_0__1_}
C {devices/lab_pin.sym} 15850 1880 0 1 {name=l1234 lab=net231}
C {devices/lab_pin.sym} 16290 1880 0 0 {name=l1235 lab=_0130_}
C {devices/lab_pin.sym} 16370 1880 0 1 {name=l1236 lab=net232}
C {devices/lab_pin.sym} 16810 1880 0 0 {name=l1237 lab=u_rxf_mem_7__1_}
C {devices/lab_pin.sym} 16890 1880 0 1 {name=l1238 lab=net233}
C {devices/lab_pin.sym} 17330 1880 0 0 {name=l1239 lab=_0186_}
C {devices/lab_pin.sym} 17410 1880 0 1 {name=l1240 lab=net234}
C {devices/lab_pin.sym} 170 2000 0 0 {name=l1241 lab=u_rxf_mem_3__3_}
C {devices/lab_pin.sym} 250 2000 0 1 {name=l1242 lab=net235}
C {devices/lab_pin.sym} 690 2000 0 0 {name=l1243 lab=_0156_}
C {devices/lab_pin.sym} 770 2000 0 1 {name=l1244 lab=net236}
C {devices/lab_pin.sym} 1210 2000 0 0 {name=l1245 lab=u_txf_mem_4__4_}
C {devices/lab_pin.sym} 1290 2000 0 1 {name=l1246 lab=net237}
C {devices/lab_pin.sym} 1730 2000 0 0 {name=l1247 lab=u_rxf_mem_3__1_}
C {devices/lab_pin.sym} 1810 2000 0 1 {name=l1248 lab=net238}
C {devices/lab_pin.sym} 2250 2000 0 0 {name=l1249 lab=_0154_}
C {devices/lab_pin.sym} 2330 2000 0 1 {name=l1250 lab=net239}
C {devices/lab_pin.sym} 2770 2000 0 0 {name=l1251 lab=u_rxf_mem_6__0_}
C {devices/lab_pin.sym} 2850 2000 0 1 {name=l1252 lab=net240}
C {devices/lab_pin.sym} 3290 2000 0 0 {name=l1253 lab=_0177_}
C {devices/lab_pin.sym} 3370 2000 0 1 {name=l1254 lab=net241}
C {devices/lab_pin.sym} 3810 2000 0 0 {name=l1255 lab=u_txf_mem_0__6_}
C {devices/lab_pin.sym} 3890 2000 0 1 {name=l1256 lab=net242}
C {devices/lab_pin.sym} 4330 2000 0 0 {name=l1257 lab=u_txf_mem_1__2_}
C {devices/lab_pin.sym} 4410 2000 0 1 {name=l1258 lab=net243}
C {devices/lab_pin.sym} 4850 2000 0 0 {name=l1259 lab=u_txf_mem_7__0_}
C {devices/lab_pin.sym} 4930 2000 0 1 {name=l1260 lab=net244}
C {devices/lab_pin.sym} 5370 2000 0 0 {name=l1261 lab=u_rxf_mem_0__6_}
C {devices/lab_pin.sym} 5450 2000 0 1 {name=l1262 lab=net245}
C {devices/lab_pin.sym} 5890 2000 0 0 {name=l1263 lab=_0135_}
C {devices/lab_pin.sym} 5970 2000 0 1 {name=l1264 lab=net246}
C {devices/lab_pin.sym} 6410 2000 0 0 {name=l1265 lab=u_txf_mem_1__3_}
C {devices/lab_pin.sym} 6490 2000 0 1 {name=l1266 lab=net247}
C {devices/lab_pin.sym} 6930 2000 0 0 {name=l1267 lab=u_rxf_mem_5__1_}
C {devices/lab_pin.sym} 7010 2000 0 1 {name=l1268 lab=net248}
C {devices/lab_pin.sym} 7450 2000 0 0 {name=l1269 lab=_0170_}
C {devices/lab_pin.sym} 7530 2000 0 1 {name=l1270 lab=net249}
C {devices/lab_pin.sym} 7970 2000 0 0 {name=l1271 lab=u_txf_mem_5__2_}
C {devices/lab_pin.sym} 8050 2000 0 1 {name=l1272 lab=net250}
C {devices/lab_pin.sym} 8490 2000 0 0 {name=l1273 lab=u_rxf_mem_2__2_}
C {devices/lab_pin.sym} 8570 2000 0 1 {name=l1274 lab=net251}
C {devices/lab_pin.sym} 9010 2000 0 0 {name=l1275 lab=_0147_}
C {devices/lab_pin.sym} 9090 2000 0 1 {name=l1276 lab=net252}
C {devices/lab_pin.sym} 9530 2000 0 0 {name=l1277 lab=u_rxf_mem_4__4_}
C {devices/lab_pin.sym} 9610 2000 0 1 {name=l1278 lab=net253}
C {devices/lab_pin.sym} 10050 2000 0 0 {name=l1279 lab=u_rxf_mem_7__2_}
C {devices/lab_pin.sym} 10130 2000 0 1 {name=l1280 lab=net254}
C {devices/lab_pin.sym} 10570 2000 0 0 {name=l1281 lab=_0187_}
C {devices/lab_pin.sym} 10650 2000 0 1 {name=l1282 lab=net255}
C {devices/lab_pin.sym} 11090 2000 0 0 {name=l1283 lab=u_txf_mem_7__2_}
C {devices/lab_pin.sym} 11170 2000 0 1 {name=l1284 lab=net256}
C {devices/lab_pin.sym} 11610 2000 0 0 {name=l1285 lab=u_rxf_mem_2__0_}
C {devices/lab_pin.sym} 11690 2000 0 1 {name=l1286 lab=net257}
C {devices/lab_pin.sym} 12130 2000 0 0 {name=l1287 lab=_0145_}
C {devices/lab_pin.sym} 12210 2000 0 1 {name=l1288 lab=net258}
C {devices/lab_pin.sym} 12650 2000 0 0 {name=l1289 lab=u_txf_mem_4__0_}
C {devices/lab_pin.sym} 12730 2000 0 1 {name=l1290 lab=net259}
C {devices/lab_pin.sym} 13170 2000 0 0 {name=l1291 lab=u_txf_mem_7__6_}
C {devices/lab_pin.sym} 13250 2000 0 1 {name=l1292 lab=net260}
C {devices/lab_pin.sym} 13690 2000 0 0 {name=l1293 lab=u_txf_mem_6__7_}
C {devices/lab_pin.sym} 13770 2000 0 1 {name=l1294 lab=net261}
C {devices/lab_pin.sym} 14210 2000 0 0 {name=l1295 lab=u_rxf_mem_2__3_}
C {devices/lab_pin.sym} 14290 2000 0 1 {name=l1296 lab=net262}
C {devices/lab_pin.sym} 14730 2000 0 0 {name=l1297 lab=_0148_}
C {devices/lab_pin.sym} 14810 2000 0 1 {name=l1298 lab=net263}
C {devices/lab_pin.sym} 15250 2000 0 0 {name=l1299 lab=u_rxf_mem_5__0_}
C {devices/lab_pin.sym} 15330 2000 0 1 {name=l1300 lab=net264}
C {devices/lab_pin.sym} 15770 2000 0 0 {name=l1301 lab=_0169_}
C {devices/lab_pin.sym} 15850 2000 0 1 {name=l1302 lab=net265}
C {devices/lab_pin.sym} 16290 2000 0 0 {name=l1303 lab=u_rxf_mem_3__6_}
C {devices/lab_pin.sym} 16370 2000 0 1 {name=l1304 lab=net266}
C {devices/lab_pin.sym} 16810 2000 0 0 {name=l1305 lab=_0159_}
C {devices/lab_pin.sym} 16890 2000 0 1 {name=l1306 lab=net267}
C {devices/lab_pin.sym} 17330 2000 0 0 {name=l1307 lab=u_txf_mem_2__0_}
C {devices/lab_pin.sym} 17410 2000 0 1 {name=l1308 lab=net268}
C {devices/lab_pin.sym} 170 2120 0 0 {name=l1309 lab=u_rxf_mem_7__5_}
C {devices/lab_pin.sym} 250 2120 0 1 {name=l1310 lab=net269}
C {devices/lab_pin.sym} 690 2120 0 0 {name=l1311 lab=_0190_}
C {devices/lab_pin.sym} 770 2120 0 1 {name=l1312 lab=net270}
C {devices/lab_pin.sym} 1210 2120 0 0 {name=l1313 lab=u_txf_mem_6__3_}
C {devices/lab_pin.sym} 1290 2120 0 1 {name=l1314 lab=net271}
C {devices/lab_pin.sym} 1730 2120 0 0 {name=l1315 lab=u_rxf_mem_3__0_}
C {devices/lab_pin.sym} 1810 2120 0 1 {name=l1316 lab=net272}
C {devices/lab_pin.sym} 2250 2120 0 0 {name=l1317 lab=_0153_}
C {devices/lab_pin.sym} 2330 2120 0 1 {name=l1318 lab=net273}
C {devices/lab_pin.sym} 2770 2120 0 0 {name=l1319 lab=u_rxf_mem_5__4_}
C {devices/lab_pin.sym} 2850 2120 0 1 {name=l1320 lab=net274}
C {devices/lab_pin.sym} 3290 2120 0 0 {name=l1321 lab=u_txf_mem_5__5_}
C {devices/lab_pin.sym} 3370 2120 0 1 {name=l1322 lab=net275}
C {devices/lab_pin.sym} 3810 2120 0 0 {name=l1323 lab=u_rxf_mem_3__7_}
C {devices/lab_pin.sym} 3890 2120 0 1 {name=l1324 lab=net276}
C {devices/lab_pin.sym} 4330 2120 0 0 {name=l1325 lab=_0160_}
C {devices/lab_pin.sym} 4410 2120 0 1 {name=l1326 lab=net277}
C {devices/lab_pin.sym} 4850 2120 0 0 {name=l1327 lab=u_rxf_mem_5__3_}
C {devices/lab_pin.sym} 4930 2120 0 1 {name=l1328 lab=net278}
C {devices/lab_pin.sym} 5370 2120 0 0 {name=l1329 lab=_0172_}
C {devices/lab_pin.sym} 5450 2120 0 1 {name=l1330 lab=net279}
C {devices/lab_pin.sym} 5890 2120 0 0 {name=l1331 lab=u_txf_mem_6__6_}
C {devices/lab_pin.sym} 5970 2120 0 1 {name=l1332 lab=net280}
C {devices/lab_pin.sym} 6410 2120 0 0 {name=l1333 lab=u_rxf_mem_6__3_}
C {devices/lab_pin.sym} 6490 2120 0 1 {name=l1334 lab=net281}
C {devices/lab_pin.sym} 6930 2120 0 0 {name=l1335 lab=u_txf_mem_7__3_}
C {devices/lab_pin.sym} 7010 2120 0 1 {name=l1336 lab=net282}
C {devices/lab_pin.sym} 7450 2120 0 0 {name=l1337 lab=u_txf_mem_7__7_}
C {devices/lab_pin.sym} 7530 2120 0 1 {name=l1338 lab=net283}
C {devices/lab_pin.sym} 7970 2120 0 0 {name=l1339 lab=u_rxf_mem_7__7_}
C {devices/lab_pin.sym} 8050 2120 0 1 {name=l1340 lab=net284}
C {devices/lab_pin.sym} 8490 2120 0 0 {name=l1341 lab=u_rxf_mem_5__2_}
C {devices/lab_pin.sym} 8570 2120 0 1 {name=l1342 lab=net285}
C {devices/lab_pin.sym} 9010 2120 0 0 {name=l1343 lab=_0171_}
C {devices/lab_pin.sym} 9090 2120 0 1 {name=l1344 lab=net286}
C {devices/lab_pin.sym} 9530 2120 0 0 {name=l1345 lab=u_txf_mem_5__6_}
C {devices/lab_pin.sym} 9610 2120 0 1 {name=l1346 lab=net287}
C {devices/lab_pin.sym} 10050 2120 0 0 {name=l1347 lab=u_txf_mem_4__6_}
C {devices/lab_pin.sym} 10130 2120 0 1 {name=l1348 lab=net288}
C {devices/lab_pin.sym} 10570 2120 0 0 {name=l1349 lab=tx_bits_3_}
C {devices/lab_pin.sym} 10650 2120 0 1 {name=l1350 lab=net289}
C {devices/lab_pin.sym} 11090 2120 0 0 {name=l1351 lab=u_txf_count_3_}
C {devices/lab_pin.sym} 11170 2120 0 1 {name=l1352 lab=net290}
C {devices/lab_pin.sym} 11610 2120 0 0 {name=l1353 lab=u_rxf_count_3_}
C {devices/lab_pin.sym} 11690 2120 0 1 {name=l1354 lab=net291}
C {devices/lab_pin.sym} 12130 2120 0 0 {name=l1355 lab=net34}
C {devices/lab_pin.sym} 12210 2120 0 1 {name=l1356 lab=net292}
C {devices/lab_pin.sym} 12650 2120 0 0 {name=l1357 lab=tx_pcnt_15_}
C {devices/lab_pin.sym} 12730 2120 0 1 {name=l1358 lab=net293}
C {devices/lab_pin.sym} 13170 2120 0 0 {name=l1359 lab=_0111_}
C {devices/lab_pin.sym} 13250 2120 0 1 {name=l1360 lab=net294}
C {devices/lab_pin.sym} 13690 2120 0 0 {name=l1361 lab=tx_scnt_2_}
C {devices/lab_pin.sym} 13770 2120 0 1 {name=l1362 lab=net295}
C {devices/lab_pin.sym} 14210 2120 0 0 {name=l1363 lab=net33}
C {devices/lab_pin.sym} 14290 2120 0 1 {name=l1364 lab=net296}
C {devices/lab_pin.sym} 14730 2120 0 0 {name=l1365 lab=u_txf_count_2_}
C {devices/lab_pin.sym} 14810 2120 0 1 {name=l1366 lab=net297}
C {devices/lab_pin.sym} 15250 2120 0 0 {name=l1367 lab=tx_scnt_3_}
C {devices/lab_pin.sym} 15330 2120 0 1 {name=l1368 lab=net298}
C {devices/lab_pin.sym} 15770 2120 0 0 {name=l1369 lab=tx_bits_1_}
C {devices/lab_pin.sym} 15850 2120 0 1 {name=l1370 lab=net299}
C {devices/lab_pin.sym} 16290 2120 0 0 {name=l1371 lab=tx_pcnt_3_}
C {devices/lab_pin.sym} 16370 2120 0 1 {name=l1372 lab=net300}
C {devices/lab_pin.sym} 16810 2120 0 0 {name=l1373 lab=tx_pcnt_2_}
C {devices/lab_pin.sym} 16890 2120 0 1 {name=l1374 lab=net301}
C {devices/lab_pin.sym} 17330 2120 0 0 {name=l1375 lab=u_rxf_wptr_0_}
C {devices/lab_pin.sym} 17410 2120 0 1 {name=l1376 lab=net302}
C {devices/lab_pin.sym} 170 2240 0 0 {name=l1377 lab=u_rxf_count_0_}
C {devices/lab_pin.sym} 250 2240 0 1 {name=l1378 lab=net303}
C {devices/lab_pin.sym} 690 2240 0 0 {name=l1379 lab=rx_scnt_2_}
C {devices/lab_pin.sym} 770 2240 0 1 {name=l1380 lab=net304}
C {devices/lab_pin.sym} 1210 2240 0 0 {name=l1381 lab=rxd_q_1_}
C {devices/lab_pin.sym} 1290 2240 0 1 {name=l1382 lab=net305}
C {devices/lab_pin.sym} 1730 2240 0 0 {name=l1383 lab=tx_pcnt_6_}
C {devices/lab_pin.sym} 1810 2240 0 1 {name=l1384 lab=net306}
C {devices/lab_pin.sym} 2250 2240 0 0 {name=l1385 lab=u_rxf_rptr_1_}
C {devices/lab_pin.sym} 2330 2240 0 1 {name=l1386 lab=net307}
C {devices/lab_pin.sym} 2770 2240 0 0 {name=l1387 lab=rstate_1_}
C {devices/lab_pin.sym} 2850 2240 0 1 {name=l1388 lab=net308}
C {devices/lab_pin.sym} 3290 2240 0 0 {name=l1389 lab=tx_scnt_1_}
C {devices/lab_pin.sym} 3370 2240 0 1 {name=l1390 lab=net309}
C {devices/lab_pin.sym} 3810 2240 0 0 {name=l1391 lab=rx_pcnt_15_}
C {devices/lab_pin.sym} 3890 2240 0 1 {name=l1392 lab=net310}
C {devices/lab_pin.sym} 4330 2240 0 0 {name=l1393 lab=tx_pcnt_14_}
C {devices/lab_pin.sym} 4410 2240 0 1 {name=l1394 lab=net311}
C {devices/lab_pin.sym} 4850 2240 0 0 {name=l1395 lab=rstate_3_}
C {devices/lab_pin.sym} 4930 2240 0 1 {name=l1396 lab=net312}
C {devices/lab_pin.sym} 5370 2240 0 0 {name=l1397 lab=rx_scnt_3_}
C {devices/lab_pin.sym} 5450 2240 0 1 {name=l1398 lab=net313}
C {devices/lab_pin.sym} 5890 2240 0 0 {name=l1399 lab=tx_pcnt_1_}
C {devices/lab_pin.sym} 5970 2240 0 1 {name=l1400 lab=net314}
C {devices/lab_pin.sym} 6410 2240 0 0 {name=l1401 lab=tx_pcnt_12_}
C {devices/lab_pin.sym} 6490 2240 0 1 {name=l1402 lab=net315}
C {devices/lab_pin.sym} 6930 2240 0 0 {name=l1403 lab=tx_pcnt_13_}
C {devices/lab_pin.sym} 7010 2240 0 1 {name=l1404 lab=net316}
C {devices/lab_pin.sym} 7450 2240 0 0 {name=l1405 lab=rx_bitn_0_}
C {devices/lab_pin.sym} 7530 2240 0 1 {name=l1406 lab=net317}
C {devices/lab_pin.sym} 7970 2240 0 0 {name=l1407 lab=rx_byte_4_}
C {devices/lab_pin.sym} 8050 2240 0 1 {name=l1408 lab=net318}
C {devices/lab_pin.sym} 8490 2240 0 0 {name=l1409 lab=rstate_2_}
C {devices/lab_pin.sym} 8570 2240 0 1 {name=l1410 lab=net319}
C {devices/lab_pin.sym} 9010 2240 0 0 {name=l1411 lab=rx_scnt_1_}
C {devices/lab_pin.sym} 9090 2240 0 1 {name=l1412 lab=net320}
C {devices/lab_pin.sym} 9530 2240 0 0 {name=l1413 lab=rx_bitn_2_}
C {devices/lab_pin.sym} 9610 2240 0 1 {name=l1414 lab=net321}
C {devices/lab_pin.sym} 10050 2240 0 0 {name=l1415 lab=_0087_}
C {devices/lab_pin.sym} 10130 2240 0 1 {name=l1416 lab=net322}
C {devices/lab_pin.sym} 10570 2240 0 0 {name=l1417 lab=tx_scnt_0_}
C {devices/lab_pin.sym} 10650 2240 0 1 {name=l1418 lab=net323}
C {devices/lab_pin.sym} 11090 2240 0 0 {name=l1419 lab=tx_sr_8_}
C {devices/lab_pin.sym} 11170 2240 0 1 {name=l1420 lab=net324}
C {devices/lab_pin.sym} 11610 2240 0 0 {name=l1421 lab=rx_byte_2_}
C {devices/lab_pin.sym} 11690 2240 0 1 {name=l1422 lab=net325}
C {devices/lab_pin.sym} 12130 2240 0 0 {name=l1423 lab=u_txf_count_0_}
C {devices/lab_pin.sym} 12210 2240 0 1 {name=l1424 lab=net326}
C {devices/lab_pin.sym} 12650 2240 0 0 {name=l1425 lab=tx_pcnt_4_}
C {devices/lab_pin.sym} 12730 2240 0 1 {name=l1426 lab=net327}
C {devices/lab_pin.sym} 13170 2240 0 0 {name=l1427 lab=u_rxf_count_1_}
C {devices/lab_pin.sym} 13250 2240 0 1 {name=l1428 lab=net328}
C {devices/lab_pin.sym} 13690 2240 0 0 {name=l1429 lab=tx_bits_0_}
C {devices/lab_pin.sym} 13770 2240 0 1 {name=l1430 lab=net329}
C {devices/lab_pin.sym} 14210 2240 0 0 {name=l1431 lab=u_rxf_count_2_}
C {devices/lab_pin.sym} 14290 2240 0 1 {name=l1432 lab=net330}
C {devices/lab_pin.sym} 14730 2240 0 0 {name=l1433 lab=tx_pcnt_5_}
C {devices/lab_pin.sym} 14810 2240 0 1 {name=l1434 lab=net331}
C {devices/lab_pin.sym} 15250 2240 0 0 {name=l1435 lab=rx_byte_5_}
C {devices/lab_pin.sym} 15330 2240 0 1 {name=l1436 lab=net332}
C {devices/lab_pin.sym} 15770 2240 0 0 {name=l1437 lab=rx_byte_7_}
C {devices/lab_pin.sym} 15850 2240 0 1 {name=l1438 lab=net333}
C {devices/lab_pin.sym} 16290 2240 0 0 {name=l1439 lab=u_txf_wptr_0_}
C {devices/lab_pin.sym} 16370 2240 0 1 {name=l1440 lab=net334}
C {devices/lab_pin.sym} 16810 2240 0 0 {name=l1441 lab=rx_byte_0_}
C {devices/lab_pin.sym} 16890 2240 0 1 {name=l1442 lab=net335}
C {devices/lab_pin.sym} 17330 2240 0 0 {name=l1443 lab=tx_pcnt_11_}
C {devices/lab_pin.sym} 17410 2240 0 1 {name=l1444 lab=net336}
C {devices/lab_pin.sym} 170 2360 0 0 {name=l1445 lab=tx_pcnt_9_}
C {devices/lab_pin.sym} 250 2360 0 1 {name=l1446 lab=net337}
C {devices/lab_pin.sym} 690 2360 0 0 {name=l1447 lab=u_txf_wptr_1_}
C {devices/lab_pin.sym} 770 2360 0 1 {name=l1448 lab=net338}
C {devices/lab_pin.sym} 1210 2360 0 0 {name=l1449 lab=rx_bitn_1_}
C {devices/lab_pin.sym} 1290 2360 0 1 {name=l1450 lab=net339}
C {devices/lab_pin.sym} 1730 2360 0 0 {name=l1451 lab=rx_byte_4_}
C {devices/lab_pin.sym} 1810 2360 0 1 {name=l1452 lab=net340}
C {devices/lab_pin.sym} 2250 2360 0 0 {name=l1453 lab=rx_byte_2_}
C {devices/lab_pin.sym} 2330 2360 0 1 {name=l1454 lab=net341}
C {devices/lab_pin.sym} 2770 2360 0 0 {name=l1455 lab=rx_byte_4_}
C {devices/lab_pin.sym} 2850 2360 0 1 {name=l1456 lab=net342}
C {devices/lab_pin.sym} 3290 2360 0 0 {name=l1457 lab=baud_div[0]}
C {devices/lab_pin.sym} 3370 2360 0 1 {name=l1458 lab=net1}
C {devices/lab_pin.sym} 3810 2360 0 0 {name=l1459 lab=baud_div[10]}
C {devices/lab_pin.sym} 3890 2360 0 1 {name=l1460 lab=net2}
C {devices/lab_pin.sym} 4330 2360 0 0 {name=l1461 lab=baud_div[11]}
C {devices/lab_pin.sym} 4410 2360 0 1 {name=l1462 lab=net3}
C {devices/lab_pin.sym} 4850 2360 0 0 {name=l1463 lab=baud_div[12]}
C {devices/lab_pin.sym} 4930 2360 0 1 {name=l1464 lab=net4}
C {devices/lab_pin.sym} 5370 2360 0 0 {name=l1465 lab=baud_div[13]}
C {devices/lab_pin.sym} 5450 2360 0 1 {name=l1466 lab=net5}
C {devices/lab_pin.sym} 5890 2360 0 0 {name=l1467 lab=baud_div[14]}
C {devices/lab_pin.sym} 5970 2360 0 1 {name=l1468 lab=net6}
C {devices/lab_pin.sym} 6410 2360 0 0 {name=l1469 lab=baud_div[15]}
C {devices/lab_pin.sym} 6490 2360 0 1 {name=l1470 lab=net7}
C {devices/lab_pin.sym} 6930 2360 0 0 {name=l1471 lab=baud_div[1]}
C {devices/lab_pin.sym} 7010 2360 0 1 {name=l1472 lab=net8}
C {devices/lab_pin.sym} 7450 2360 0 0 {name=l1473 lab=baud_div[2]}
C {devices/lab_pin.sym} 7530 2360 0 1 {name=l1474 lab=net9}
C {devices/lab_pin.sym} 7970 2360 0 0 {name=l1475 lab=baud_div[3]}
C {devices/lab_pin.sym} 8050 2360 0 1 {name=l1476 lab=net10}
C {devices/lab_pin.sym} 8490 2360 0 0 {name=l1477 lab=baud_div[4]}
C {devices/lab_pin.sym} 8570 2360 0 1 {name=l1478 lab=net11}
C {devices/lab_pin.sym} 9010 2360 0 0 {name=l1479 lab=baud_div[5]}
C {devices/lab_pin.sym} 9090 2360 0 1 {name=l1480 lab=net12}
C {devices/lab_pin.sym} 9530 2360 0 0 {name=l1481 lab=baud_div[6]}
C {devices/lab_pin.sym} 9610 2360 0 1 {name=l1482 lab=net13}
C {devices/lab_pin.sym} 10050 2360 0 0 {name=l1483 lab=baud_div[7]}
C {devices/lab_pin.sym} 10130 2360 0 1 {name=l1484 lab=net14}
C {devices/lab_pin.sym} 10570 2360 0 0 {name=l1485 lab=baud_div[8]}
C {devices/lab_pin.sym} 10650 2360 0 1 {name=l1486 lab=net15}
C {devices/lab_pin.sym} 11090 2360 0 0 {name=l1487 lab=baud_div[9]}
C {devices/lab_pin.sym} 11170 2360 0 1 {name=l1488 lab=net16}
C {devices/lab_pin.sym} 11610 2360 0 0 {name=l1489 lab=frame_err_clr}
C {devices/lab_pin.sym} 11690 2360 0 1 {name=l1490 lab=net17}
C {devices/lab_pin.sym} 12130 2360 0 0 {name=l1491 lab=overrun_clr}
C {devices/lab_pin.sym} 12210 2360 0 1 {name=l1492 lab=net18}
C {devices/lab_pin.sym} 12650 2360 0 0 {name=l1493 lab=rst_n}
C {devices/lab_pin.sym} 12730 2360 0 1 {name=l1494 lab=net19}
C {devices/lab_pin.sym} 13170 2360 0 0 {name=l1495 lab=rx_pop}
C {devices/lab_pin.sym} 13250 2360 0 1 {name=l1496 lab=net21}
C {devices/lab_pin.sym} 13690 2360 0 0 {name=l1497 lab=rxd}
C {devices/lab_pin.sym} 13770 2360 0 1 {name=l1498 lab=net22}
C {devices/lab_pin.sym} 14210 2360 0 0 {name=l1499 lab=tx_en}
C {devices/lab_pin.sym} 14290 2360 0 1 {name=l1500 lab=net23}
C {devices/lab_pin.sym} 14730 2360 0 0 {name=l1501 lab=tx_push}
C {devices/lab_pin.sym} 14810 2360 0 1 {name=l1502 lab=net24}
C {devices/lab_pin.sym} 15250 2360 0 0 {name=l1503 lab=tx_wdata[0]}
C {devices/lab_pin.sym} 15330 2360 0 1 {name=l1504 lab=net25}
C {devices/lab_pin.sym} 15770 2360 0 0 {name=l1505 lab=tx_wdata[1]}
C {devices/lab_pin.sym} 15850 2360 0 1 {name=l1506 lab=net26}
C {devices/lab_pin.sym} 16290 2360 0 0 {name=l1507 lab=tx_wdata[2]}
C {devices/lab_pin.sym} 16370 2360 0 1 {name=l1508 lab=net27}
C {devices/lab_pin.sym} 16810 2360 0 0 {name=l1509 lab=tx_wdata[3]}
C {devices/lab_pin.sym} 16890 2360 0 1 {name=l1510 lab=net28}
C {devices/lab_pin.sym} 17330 2360 0 0 {name=l1511 lab=tx_wdata[4]}
C {devices/lab_pin.sym} 17410 2360 0 1 {name=l1512 lab=net29}
C {devices/lab_pin.sym} 170 2480 0 0 {name=l1513 lab=tx_wdata[5]}
C {devices/lab_pin.sym} 250 2480 0 1 {name=l1514 lab=net30}
C {devices/lab_pin.sym} 690 2480 0 0 {name=l1515 lab=tx_wdata[6]}
C {devices/lab_pin.sym} 770 2480 0 1 {name=l1516 lab=net31}
C {devices/lab_pin.sym} 1210 2480 0 0 {name=l1517 lab=tx_wdata[7]}
C {devices/lab_pin.sym} 1290 2480 0 1 {name=l1518 lab=net32}
C {devices/lab_pin.sym} 1730 2480 0 0 {name=l1519 lab=net63}
C {devices/lab_pin.sym} 1810 2480 0 1 {name=l1520 lab=net61}
C {devices/lab_pin.sym} 2250 2480 0 0 {name=l1521 lab=_0226_}
C {devices/lab_pin.sym} 2330 2480 0 1 {name=l1522 lab=net64}
C {devices/lab_pin.sym} 170 2750 0 0 {name=l1523 lab=_0308_}
C {devices/lab_pin.sym} 170 2790 0 0 {name=l1524 lab=_0310_}
C {devices/lab_pin.sym} 170 2830 0 0 {name=l1525 lab=_0313_}
C {devices/lab_pin.sym} 170 2870 0 0 {name=l1526 lab=_0314_}
C {devices/lab_pin.sym} 330 2810 0 1 {name=l1527 lab=_0024_}
C {devices/lab_pin.sym} 690 2750 0 0 {name=l1528 lab=_0260_}
C {devices/lab_pin.sym} 690 2790 0 0 {name=l1529 lab=_0541_}
C {devices/lab_pin.sym} 690 2830 0 0 {name=l1530 lab=_0544_}
C {devices/lab_pin.sym} 690 2870 0 0 {name=l1531 lab=_0540_}
C {devices/lab_pin.sym} 850 2810 0 1 {name=l1532 lab=_0118_}
C {devices/lab_pin.sym} 1210 2750 0 0 {name=l1533 lab=net328}
C {devices/lab_pin.sym} 1210 2790 0 0 {name=l1534 lab=_0446_}
C {devices/lab_pin.sym} 1210 2830 0 0 {name=l1535 lab=_0451_}
C {devices/lab_pin.sym} 1370 2790 0 1 {name=l1536 lab=_0062_}
C {devices/lab_pin.sym} 1730 2750 0 0 {name=l1537 lab=rx_pcnt_7_}
C {devices/lab_pin.sym} 1730 2790 0 0 {name=l1538 lab=_0327_}
C {devices/lab_pin.sym} 1730 2830 0 0 {name=l1539 lab=rx_pcnt_8_}
C {devices/lab_pin.sym} 1890 2790 0 1 {name=l1540 lab=_0332_}
C {devices/lab_pin.sym} 2250 2750 0 0 {name=l1541 lab=_0349_}
C {devices/lab_pin.sym} 2250 2790 0 0 {name=l1542 lab=_0354_}
C {devices/lab_pin.sym} 2250 2830 0 0 {name=l1543 lab=_0348_}
C {devices/lab_pin.sym} 2410 2790 0 1 {name=l1544 lab=_0355_}
C {devices/lab_pin.sym} 2770 2750 0 0 {name=l1545 lab=net67}
C {devices/lab_pin.sym} 2770 2790 0 0 {name=l1546 lab=_0392_}
C {devices/lab_pin.sym} 2770 2830 0 0 {name=l1547 lab=_0346_}
C {devices/lab_pin.sym} 2930 2790 0 1 {name=l1548 lab=_0019_}
C {devices/lab_pin.sym} 3290 2750 0 0 {name=l1549 lab=_0230_}
C {devices/lab_pin.sym} 3290 2790 0 0 {name=l1550 lab=_0346_}
C {devices/lab_pin.sym} 3290 2830 0 0 {name=l1551 lab=_0469_}
C {devices/lab_pin.sym} 3450 2790 0 1 {name=l1552 lab=_0470_}
C {devices/lab_pin.sym} 3810 2750 0 0 {name=l1553 lab=rx_scnt_1_}
C {devices/lab_pin.sym} 3810 2790 0 0 {name=l1554 lab=rx_scnt_0_}
C {devices/lab_pin.sym} 3810 2830 0 0 {name=l1555 lab=rx_scnt_2_}
C {devices/lab_pin.sym} 3970 2790 0 1 {name=l1556 lab=_0488_}
C {devices/lab_pin.sym} 4330 2750 0 0 {name=l1557 lab=rx_scnt_3_}
C {devices/lab_pin.sym} 4330 2790 0 0 {name=l1558 lab=_0298_}
C {devices/lab_pin.sym} 4330 2830 0 0 {name=l1559 lab=_0489_}
C {devices/lab_pin.sym} 4490 2790 0 1 {name=l1560 lab=_0490_}
C {devices/lab_pin.sym} 4850 2750 0 0 {name=l1561 lab=tx_scnt_1_}
C {devices/lab_pin.sym} 4850 2790 0 0 {name=l1562 lab=tx_scnt_0_}
C {devices/lab_pin.sym} 4850 2830 0 0 {name=l1563 lab=tx_scnt_2_}
C {devices/lab_pin.sym} 5010 2790 0 1 {name=l1564 lab=_0535_}
C {devices/lab_pin.sym} 5370 2750 0 0 {name=l1565 lab=net289}
C {devices/lab_pin.sym} 5370 2790 0 0 {name=l1566 lab=_0545_}
C {devices/lab_pin.sym} 5370 2830 0 0 {name=l1567 lab=_0346_}
C {devices/lab_pin.sym} 5530 2790 0 1 {name=l1568 lab=_0119_}
C {devices/lab_pin.sym} 5890 2750 0 0 {name=l1569 lab=net14}
C {devices/lab_pin.sym} 5890 2790 0 0 {name=l1570 lab=_0238_}
C {devices/lab_pin.sym} 5890 2830 0 0 {name=l1571 lab=_0288_}
C {devices/lab_pin.sym} 6050 2790 0 1 {name=l1572 lab=_0290_}
C {devices/lab_pin.sym} 6410 2750 0 0 {name=l1573 lab=net23}
C {devices/lab_pin.sym} 6410 2790 0 0 {name=l1574 lab=_0265_}
C {devices/lab_pin.sym} 6410 2830 0 0 {name=l1575 lab=net68}
C {devices/lab_pin.sym} 6570 2790 0 1 {name=l1576 lab=_0347_}
C {devices/lab_pin.sym} 6930 2750 0 0 {name=l1577 lab=_0376_}
C {devices/lab_pin.sym} 6930 2790 0 0 {name=l1578 lab=_0381_}
C {devices/lab_pin.sym} 6930 2830 0 0 {name=l1579 lab=_0382_}
C {devices/lab_pin.sym} 7090 2790 0 1 {name=l1580 lab=_0383_}
C {devices/lab_pin.sym} 7450 2750 0 0 {name=l1581 lab=net80}
C {devices/lab_pin.sym} 7450 2790 0 0 {name=l1582 lab=_0443_}
C {devices/lab_pin.sym} 7450 2830 0 0 {name=l1583 lab=net307}
C {devices/lab_pin.sym} 7610 2790 0 1 {name=l1584 lab=_0468_}
C {devices/lab_pin.sym} 7970 2750 0 0 {name=l1585 lab=net72}
C {devices/lab_pin.sym} 7970 2790 0 0 {name=l1586 lab=_0346_}
C {devices/lab_pin.sym} 7970 2830 0 0 {name=l1587 lab=net69}
C {devices/lab_pin.sym} 8130 2790 0 1 {name=l1588 lab=_0481_}
C {devices/lab_pin.sym} 8490 2750 0 0 {name=l1589 lab=net67}
C {devices/lab_pin.sym} 8490 2790 0 0 {name=l1590 lab=tx_pcnt_0_}
C {devices/lab_pin.sym} 8490 2830 0 0 {name=l1591 lab=_0346_}
C {devices/lab_pin.sym} 8650 2790 0 1 {name=l1592 lab=_0501_}
C {devices/lab_pin.sym} 9010 2750 0 0 {name=l1593 lab=net306}
C {devices/lab_pin.sym} 9010 2790 0 0 {name=l1594 lab=_0513_}
C {devices/lab_pin.sym} 9010 2830 0 0 {name=l1595 lab=_0515_}
C {devices/lab_pin.sym} 9170 2790 0 1 {name=l1596 lab=_0102_}
C {devices/lab_pin.sym} 9530 2750 0 0 {name=l1597 lab=_0251_}
C {devices/lab_pin.sym} 9530 2790 0 0 {name=l1598 lab=_0520_}
C {devices/lab_pin.sym} 9530 2830 0 0 {name=l1599 lab=_0521_}
C {devices/lab_pin.sym} 9690 2790 0 1 {name=l1600 lab=_0105_}
C {devices/lab_pin.sym} 10050 2750 0 0 {name=l1601 lab=net67}
C {devices/lab_pin.sym} 10050 2790 0 0 {name=l1602 lab=_0538_}
C {devices/lab_pin.sym} 10050 2830 0 0 {name=l1603 lab=net52}
C {devices/lab_pin.sym} 10210 2790 0 1 {name=l1604 lab=_0541_}
C {devices/lab_pin.sym} 10570 2750 0 0 {name=l1605 lab=net9}
C {devices/lab_pin.sym} 10570 2790 0 0 {name=l1606 lab=_0243_}
C {devices/lab_pin.sym} 10570 2830 0 0 {name=l1607 lab=net8}
C {devices/lab_pin.sym} 10570 2870 0 0 {name=l1608 lab=_0244_}
C {devices/lab_pin.sym} 10730 2810 0 1 {name=l1609 lab=_0267_}
C {devices/lab_pin.sym} 11090 2750 0 0 {name=l1610 lab=net11}
C {devices/lab_pin.sym} 11090 2790 0 0 {name=l1611 lab=_0241_}
C {devices/lab_pin.sym} 11090 2830 0 0 {name=l1612 lab=net10}
C {devices/lab_pin.sym} 11090 2870 0 0 {name=l1613 lab=_0242_}
C {devices/lab_pin.sym} 11250 2810 0 1 {name=l1614 lab=_0270_}
C {devices/lab_pin.sym} 11610 2750 0 0 {name=l1615 lab=net13}
C {devices/lab_pin.sym} 11610 2790 0 0 {name=l1616 lab=_0239_}
C {devices/lab_pin.sym} 11610 2830 0 0 {name=l1617 lab=net12}
C {devices/lab_pin.sym} 11610 2870 0 0 {name=l1618 lab=_0240_}
C {devices/lab_pin.sym} 11770 2810 0 1 {name=l1619 lab=_0273_}
C {devices/lab_pin.sym} 12130 2750 0 0 {name=l1620 lab=_0231_}
C {devices/lab_pin.sym} 12130 2790 0 0 {name=l1621 lab=rx_pcnt_15_}
C {devices/lab_pin.sym} 12130 2830 0 0 {name=l1622 lab=_0232_}
C {devices/lab_pin.sym} 12130 2870 0 0 {name=l1623 lab=rx_pcnt_14_}
C {devices/lab_pin.sym} 12290 2810 0 1 {name=l1624 lab=_0283_}
C {devices/lab_pin.sym} 12650 2750 0 0 {name=l1625 lab=_0236_}
C {devices/lab_pin.sym} 12650 2790 0 0 {name=l1626 lab=rx_pcnt_9_}
C {devices/lab_pin.sym} 12650 2830 0 0 {name=l1627 lab=_0237_}
C {devices/lab_pin.sym} 12650 2870 0 0 {name=l1628 lab=rx_pcnt_8_}
C {devices/lab_pin.sym} 12810 2810 0 1 {name=l1629 lab=_0287_}
C {devices/lab_pin.sym} 13170 2750 0 0 {name=l1630 lab=net296}
C {devices/lab_pin.sym} 13170 2790 0 0 {name=l1631 lab=_0263_}
C {devices/lab_pin.sym} 13170 2830 0 0 {name=l1632 lab=_0301_}
C {devices/lab_pin.sym} 13170 2870 0 0 {name=l1633 lab=_0314_}
C {devices/lab_pin.sym} 13330 2810 0 1 {name=l1634 lab=_0000_}
C {devices/lab_pin.sym} 13690 2750 0 0 {name=l1635 lab=net9}
C {devices/lab_pin.sym} 13690 2790 0 0 {name=l1636 lab=_0256_}
C {devices/lab_pin.sym} 13690 2830 0 0 {name=l1637 lab=_0257_}
C {devices/lab_pin.sym} 13690 2870 0 0 {name=l1638 lab=net8}
C {devices/lab_pin.sym} 13850 2810 0 1 {name=l1639 lab=_0357_}
C {devices/lab_pin.sym} 14210 2750 0 0 {name=l1640 lab=_0236_}
C {devices/lab_pin.sym} 14210 2790 0 0 {name=l1641 lab=tx_pcnt_9_}
C {devices/lab_pin.sym} 14210 2830 0 0 {name=l1642 lab=tx_pcnt_8_}
C {devices/lab_pin.sym} 14210 2870 0 0 {name=l1643 lab=_0237_}
C {devices/lab_pin.sym} 14370 2810 0 1 {name=l1644 lab=_0377_}
C {devices/lab_pin.sym} 14730 2750 0 0 {name=l1645 lab=net330}
C {devices/lab_pin.sym} 14730 2790 0 0 {name=l1646 lab=_0446_}
C {devices/lab_pin.sym} 14730 2830 0 0 {name=l1647 lab=_0454_}
C {devices/lab_pin.sym} 14730 2870 0 0 {name=l1648 lab=_0455_}
C {devices/lab_pin.sym} 14890 2810 0 1 {name=l1649 lab=_0063_}
C {devices/lab_pin.sym} 15250 2750 0 0 {name=l1650 lab=net313}
C {devices/lab_pin.sym} 15250 2790 0 0 {name=l1651 lab=_0485_}
C {devices/lab_pin.sym} 15250 2830 0 0 {name=l1652 lab=_0486_}
C {devices/lab_pin.sym} 15250 2870 0 0 {name=l1653 lab=_0490_}
C {devices/lab_pin.sym} 15410 2810 0 1 {name=l1654 lab=_0084_}
C {devices/lab_pin.sym} 15770 2750 0 0 {name=l1655 lab=_0385_}
C {devices/lab_pin.sym} 15770 2790 0 0 {name=l1656 lab=_0540_}
C {devices/lab_pin.sym} 15770 2830 0 0 {name=l1657 lab=_0542_}
C {devices/lab_pin.sym} 15770 2870 0 0 {name=l1658 lab=net299}
C {devices/lab_pin.sym} 15930 2810 0 1 {name=l1659 lab=_0117_}
C {devices/lab_pin.sym} 16290 2750 0 0 {name=l1660 lab=_0251_}
C {devices/lab_pin.sym} 16290 2790 0 0 {name=l1661 lab=net58}
C {devices/lab_pin.sym} 16290 2830 0 0 {name=l1662 lab=net53}
C {devices/lab_pin.sym} 16290 2870 0 0 {name=l1663 lab=_0520_}
C {devices/lab_pin.sym} 16450 2810 0 1 {name=l1664 lab=_0521_}
C {devices/lab_pin.sym} 16810 2750 0 0 {name=l1665 lab=net20}
C {devices/lab_pin.sym} 16810 2790 0 0 {name=l1666 lab=net319}
C {devices/lab_pin.sym} 16810 2830 0 0 {name=l1667 lab=_0312_}
C {devices/lab_pin.sym} 16810 2870 0 0 {name=l1668 lab=_0315_}
C {devices/lab_pin.sym} 16970 2810 0 1 {name=l1669 lab=_0022_}
C {devices/lab_pin.sym} 17330 2750 0 0 {name=l1670 lab=rx_pcnt_10_}
C {devices/lab_pin.sym} 17330 2790 0 0 {name=l1671 lab=rx_pcnt_9_}
C {devices/lab_pin.sym} 17330 2830 0 0 {name=l1672 lab=_0331_}
C {devices/lab_pin.sym} 17330 2870 0 0 {name=l1673 lab=rx_pcnt_11_}
C {devices/lab_pin.sym} 17490 2810 0 1 {name=l1674 lab=_0338_}
C {devices/lab_pin.sym} 170 3050 0 0 {name=l1675 lab=rx_pcnt_13_}
C {devices/lab_pin.sym} 170 3090 0 0 {name=l1676 lab=rx_pcnt_12_}
C {devices/lab_pin.sym} 170 3130 0 0 {name=l1677 lab=_0337_}
C {devices/lab_pin.sym} 170 3170 0 0 {name=l1678 lab=rx_pcnt_14_}
C {devices/lab_pin.sym} 330 3110 0 1 {name=l1679 lab=_0343_}
C {devices/lab_pin.sym} 690 3050 0 0 {name=l1680 lab=net20}
C {devices/lab_pin.sym} 690 3090 0 0 {name=l1681 lab=_0248_}
C {devices/lab_pin.sym} 690 3130 0 0 {name=l1682 lab=_0482_}
C {devices/lab_pin.sym} 690 3170 0 0 {name=l1683 lab=_0315_}
C {devices/lab_pin.sym} 850 3110 0 1 {name=l1684 lab=_0484_}
C {devices/lab_pin.sym} 1210 3050 0 0 {name=l1685 lab=rx_bitn_0_}
C {devices/lab_pin.sym} 1210 3090 0 0 {name=l1686 lab=net54}
C {devices/lab_pin.sym} 1210 3130 0 0 {name=l1687 lab=_0492_}
C {devices/lab_pin.sym} 1210 3170 0 0 {name=l1688 lab=net339}
C {devices/lab_pin.sym} 1370 3110 0 1 {name=l1689 lab=_0497_}
C {devices/lab_pin.sym} 1730 3050 0 0 {name=l1690 lab=tx_pcnt_6_}
C {devices/lab_pin.sym} 1730 3090 0 0 {name=l1691 lab=net58}
C {devices/lab_pin.sym} 1730 3130 0 0 {name=l1692 lab=_0513_}
C {devices/lab_pin.sym} 1730 3170 0 0 {name=l1693 lab=tx_pcnt_7_}
C {devices/lab_pin.sym} 1890 3110 0 1 {name=l1694 lab=_0516_}
C {devices/lab_pin.sym} 2250 3050 0 0 {name=l1695 lab=tx_pcnt_9_}
C {devices/lab_pin.sym} 2250 3090 0 0 {name=l1696 lab=tx_pcnt_8_}
C {devices/lab_pin.sym} 2250 3130 0 0 {name=l1697 lab=_0517_}
C {devices/lab_pin.sym} 2250 3170 0 0 {name=l1698 lab=tx_pcnt_10_}
C {devices/lab_pin.sym} 2410 3110 0 1 {name=l1699 lab=_0526_}
C {devices/lab_pin.sym} 2770 3050 0 0 {name=l1700 lab=net336}
C {devices/lab_pin.sym} 2770 3090 0 0 {name=l1701 lab=net53}
C {devices/lab_pin.sym} 2770 3130 0 0 {name=l1702 lab=_0525_}
C {devices/lab_pin.sym} 2770 3170 0 0 {name=l1703 lab=_0527_}
C {devices/lab_pin.sym} 2930 3110 0 1 {name=l1704 lab=_0107_}
C {devices/lab_pin.sym} 3290 3050 0 0 {name=l1705 lab=net55}
C {devices/lab_pin.sym} 3290 3090 0 0 {name=l1706 lab=_0492_}
C {devices/lab_pin.sym} 3290 3130 0 0 {name=l1707 lab=_0495_}
C {devices/lab_pin.sym} 3290 3170 0 0 {name=l1708 lab=_0261_}
C {devices/lab_pin.sym} 3450 3110 0 1 {name=l1709 lab=_0498_}
C {devices/lab_pin.sym} 3810 3050 0 0 {name=l1710 lab=_0279_}
C {devices/lab_pin.sym} 3810 3090 0 0 {name=l1711 lab=_0282_}
C {devices/lab_pin.sym} 3810 3130 0 0 {name=l1712 lab=_0287_}
C {devices/lab_pin.sym} 3810 3170 0 0 {name=l1713 lab=_0280_}
C {devices/lab_pin.sym} 3810 3210 0 0 {name=l1714 lab=_0278_}
C {devices/lab_pin.sym} 3970 3130 0 1 {name=l1715 lab=_0293_}
C {devices/lab_pin.sym} 4330 3050 0 0 {name=l1716 lab=net308}
C {devices/lab_pin.sym} 4330 3090 0 0 {name=l1717 lab=net20}
C {devices/lab_pin.sym} 4330 3130 0 0 {name=l1718 lab=_0300_}
C {devices/lab_pin.sym} 4330 3170 0 0 {name=l1719 lab=_0307_}
C {devices/lab_pin.sym} 4330 3210 0 0 {name=l1720 lab=_0310_}
C {devices/lab_pin.sym} 4490 3130 0 1 {name=l1721 lab=_0021_}
C {devices/lab_pin.sym} 4850 3050 0 0 {name=l1722 lab=_0301_}
C {devices/lab_pin.sym} 4850 3090 0 0 {name=l1723 lab=_0302_}
C {devices/lab_pin.sym} 4850 3130 0 0 {name=l1724 lab=_0305_}
C {devices/lab_pin.sym} 4850 3170 0 0 {name=l1725 lab=_0262_}
C {devices/lab_pin.sym} 4850 3210 0 0 {name=l1726 lab=net292}
C {devices/lab_pin.sym} 5010 3130 0 1 {name=l1727 lab=_0001_}
C {devices/lab_pin.sym} 5370 3050 0 0 {name=l1728 lab=_0297_}
C {devices/lab_pin.sym} 5370 3090 0 0 {name=l1729 lab=_0486_}
C {devices/lab_pin.sym} 5370 3130 0 0 {name=l1730 lab=_0487_}
C {devices/lab_pin.sym} 5370 3170 0 0 {name=l1731 lab=_0485_}
C {devices/lab_pin.sym} 5370 3210 0 0 {name=l1732 lab=net320}
C {devices/lab_pin.sym} 5530 3130 0 1 {name=l1733 lab=_0082_}
C {devices/lab_pin.sym} 5890 3050 0 0 {name=l1734 lab=_0298_}
C {devices/lab_pin.sym} 5890 3090 0 0 {name=l1735 lab=_0486_}
C {devices/lab_pin.sym} 5890 3130 0 0 {name=l1736 lab=_0488_}
C {devices/lab_pin.sym} 5890 3170 0 0 {name=l1737 lab=_0485_}
C {devices/lab_pin.sym} 5890 3210 0 0 {name=l1738 lab=net304}
C {devices/lab_pin.sym} 6050 3130 0 1 {name=l1739 lab=_0083_}
C {devices/lab_pin.sym} 6410 3050 0 0 {name=l1740 lab=net58}
C {devices/lab_pin.sym} 6410 3090 0 0 {name=l1741 lab=_0502_}
C {devices/lab_pin.sym} 6410 3130 0 0 {name=l1742 lab=_0503_}
C {devices/lab_pin.sym} 6410 3170 0 0 {name=l1743 lab=net66}
C {devices/lab_pin.sym} 6410 3210 0 0 {name=l1744 lab=net314}
C {devices/lab_pin.sym} 6570 3130 0 1 {name=l1745 lab=_0097_}
C {devices/lab_pin.sym} 6930 3050 0 0 {name=l1746 lab=net58}
C {devices/lab_pin.sym} 6930 3090 0 0 {name=l1747 lab=_0504_}
C {devices/lab_pin.sym} 6930 3130 0 0 {name=l1748 lab=_0505_}
C {devices/lab_pin.sym} 6930 3170 0 0 {name=l1749 lab=net66}
C {devices/lab_pin.sym} 6930 3210 0 0 {name=l1750 lab=net301}
C {devices/lab_pin.sym} 7090 3130 0 1 {name=l1751 lab=_0098_}
C {devices/lab_pin.sym} 7450 3050 0 0 {name=l1752 lab=net58}
C {devices/lab_pin.sym} 7450 3090 0 0 {name=l1753 lab=_0506_}
C {devices/lab_pin.sym} 7450 3130 0 0 {name=l1754 lab=_0508_}
C {devices/lab_pin.sym} 7450 3170 0 0 {name=l1755 lab=net66}
C {devices/lab_pin.sym} 7450 3210 0 0 {name=l1756 lab=net300}
C {devices/lab_pin.sym} 7610 3130 0 1 {name=l1757 lab=_0099_}
C {devices/lab_pin.sym} 7970 3050 0 0 {name=l1758 lab=net58}
C {devices/lab_pin.sym} 7970 3090 0 0 {name=l1759 lab=_0509_}
C {devices/lab_pin.sym} 7970 3130 0 0 {name=l1760 lab=_0510_}
C {devices/lab_pin.sym} 7970 3170 0 0 {name=l1761 lab=net66}
C {devices/lab_pin.sym} 7970 3210 0 0 {name=l1762 lab=net327}
C {devices/lab_pin.sym} 8130 3130 0 1 {name=l1763 lab=_0100_}
C {devices/lab_pin.sym} 8490 3050 0 0 {name=l1764 lab=tx_pcnt_14_}
C {devices/lab_pin.sym} 8490 3090 0 0 {name=l1765 lab=tx_pcnt_13_}
C {devices/lab_pin.sym} 8490 3130 0 0 {name=l1766 lab=_0530_}
C {devices/lab_pin.sym} 8490 3170 0 0 {name=l1767 lab=_0532_}
C {devices/lab_pin.sym} 8490 3210 0 0 {name=l1768 lab=net293}
C {devices/lab_pin.sym} 8650 3130 0 1 {name=l1769 lab=_0111_}
C {devices/lab_pin.sym} 9010 3050 0 0 {name=l1770 lab=_0388_}
C {devices/lab_pin.sym} 9010 3090 0 0 {name=l1771 lab=_0533_}
C {devices/lab_pin.sym} 9010 3130 0 0 {name=l1772 lab=_0534_}
C {devices/lab_pin.sym} 9010 3170 0 0 {name=l1773 lab=net52}
C {devices/lab_pin.sym} 9010 3210 0 0 {name=l1774 lab=net309}
C {devices/lab_pin.sym} 9170 3130 0 1 {name=l1775 lab=_0113_}
C {devices/lab_pin.sym} 9530 3050 0 0 {name=l1776 lab=_0390_}
C {devices/lab_pin.sym} 9530 3090 0 0 {name=l1777 lab=_0533_}
C {devices/lab_pin.sym} 9530 3130 0 0 {name=l1778 lab=_0535_}
C {devices/lab_pin.sym} 9530 3170 0 0 {name=l1779 lab=net52}
C {devices/lab_pin.sym} 9530 3210 0 0 {name=l1780 lab=net295}
C {devices/lab_pin.sym} 9690 3130 0 1 {name=l1781 lab=_0114_}
C {devices/lab_pin.sym} 10050 3050 0 0 {name=l1782 lab=_0384_}
C {devices/lab_pin.sym} 10050 3090 0 0 {name=l1783 lab=_0536_}
C {devices/lab_pin.sym} 10050 3130 0 0 {name=l1784 lab=_0537_}
C {devices/lab_pin.sym} 10050 3170 0 0 {name=l1785 lab=net53}
C {devices/lab_pin.sym} 10050 3210 0 0 {name=l1786 lab=net298}
C {devices/lab_pin.sym} 10210 3130 0 1 {name=l1787 lab=_0115_}
C {devices/lab_pin.sym} 10570 3050 0 0 {name=l1788 lab=_0261_}
C {devices/lab_pin.sym} 10570 3090 0 0 {name=l1789 lab=net317}
C {devices/lab_pin.sym} 10570 3130 0 0 {name=l1790 lab=rx_bitn_1_}
C {devices/lab_pin.sym} 10570 3170 0 0 {name=l1791 lab=_0494_}
C {devices/lab_pin.sym} 10570 3200 0 0 {name=l1792 lab=_0498_}
C {devices/lab_pin.sym} 10730 3130 0 1 {name=l1793 lab=_0087_}
C {devices/lab_pin.sym} 11090 3050 0 0 {name=l1794 lab=_0350_}
C {devices/lab_pin.sym} 11090 3090 0 0 {name=l1795 lab=_0351_}
C {devices/lab_pin.sym} 11090 3130 0 0 {name=l1796 lab=_0352_}
C {devices/lab_pin.sym} 11090 3170 0 0 {name=l1797 lab=_0353_}
C {devices/lab_pin.sym} 11250 3110 0 1 {name=l1798 lab=_0354_}
C {devices/lab_pin.sym} 11610 3050 0 0 {name=l1799 lab=net67}
C {devices/lab_pin.sym} 11610 3090 0 0 {name=l1800 lab=_0538_}
C {devices/lab_pin.sym} 11610 3130 0 0 {name=l1801 lab=net52}
C {devices/lab_pin.sym} 11610 3170 0 0 {name=l1802 lab=_0386_}
C {devices/lab_pin.sym} 11770 3110 0 1 {name=l1803 lab=_0545_}
C {devices/lab_pin.sym} 12130 3050 0 0 {name=l1804 lab=_0284_}
C {devices/lab_pin.sym} 12130 3090 0 0 {name=l1805 lab=_0288_}
C {devices/lab_pin.sym} 12130 3130 0 0 {name=l1806 lab=_0294_}
C {devices/lab_pin.sym} 12130 3170 0 0 {name=l1807 lab=_0285_}
C {devices/lab_pin.sym} 12130 3210 0 0 {name=l1808 lab=_0286_}
C {devices/lab_pin.sym} 12290 3130 0 1 {name=l1809 lab=_0295_}
C {devices/lab_pin.sym} 12650 3050 0 0 {name=l1810 lab=net11}
C {devices/lab_pin.sym} 12650 3090 0 0 {name=l1811 lab=_0254_}
C {devices/lab_pin.sym} 12650 3130 0 0 {name=l1812 lab=_0255_}
C {devices/lab_pin.sym} 12650 3170 0 0 {name=l1813 lab=net10}
C {devices/lab_pin.sym} 12650 3210 0 0 {name=l1814 lab=_0353_}
C {devices/lab_pin.sym} 12810 3130 0 1 {name=l1815 lab=_0360_}
C {devices/lab_pin.sym} 13170 3050 0 0 {name=l1816 lab=_0235_}
C {devices/lab_pin.sym} 13170 3090 0 0 {name=l1817 lab=tx_pcnt_11_}
C {devices/lab_pin.sym} 13170 3130 0 0 {name=l1818 lab=_0368_}
C {devices/lab_pin.sym} 13170 3170 0 0 {name=l1819 lab=_0377_}
C {devices/lab_pin.sym} 13170 3210 0 0 {name=l1820 lab=_0380_}
C {devices/lab_pin.sym} 13330 3130 0 1 {name=l1821 lab=_0381_}
C {devices/lab_pin.sym} 13690 3050 0 0 {name=l1822 lab=_0394_}
C {devices/lab_pin.sym} 13690 3090 0 0 {name=l1823 lab=_0395_}
C {devices/lab_pin.sym} 13690 3130 0 0 {name=l1824 lab=_0396_}
C {devices/lab_pin.sym} 13690 3170 0 0 {name=l1825 lab=net74}
C {devices/lab_pin.sym} 13690 3210 0 0 {name=l1826 lab=u_rxf_rptr_2_}
C {devices/lab_pin.sym} 13850 3130 0 1 {name=l1827 lab=_0397_}
C {devices/lab_pin.sym} 14210 3050 0 0 {name=l1828 lab=_0399_}
C {devices/lab_pin.sym} 14210 3090 0 0 {name=l1829 lab=_0400_}
C {devices/lab_pin.sym} 14210 3130 0 0 {name=l1830 lab=_0401_}
C {devices/lab_pin.sym} 14210 3170 0 0 {name=l1831 lab=net74}
C {devices/lab_pin.sym} 14210 3210 0 0 {name=l1832 lab=u_rxf_rptr_2_}
C {devices/lab_pin.sym} 14370 3130 0 1 {name=l1833 lab=_0402_}
C {devices/lab_pin.sym} 14730 3050 0 0 {name=l1834 lab=_0404_}
C {devices/lab_pin.sym} 14730 3090 0 0 {name=l1835 lab=_0405_}
C {devices/lab_pin.sym} 14730 3130 0 0 {name=l1836 lab=_0406_}
C {devices/lab_pin.sym} 14730 3170 0 0 {name=l1837 lab=net74}
C {devices/lab_pin.sym} 14730 3210 0 0 {name=l1838 lab=u_rxf_rptr_2_}
C {devices/lab_pin.sym} 14890 3130 0 1 {name=l1839 lab=_0407_}
C {devices/lab_pin.sym} 15250 3050 0 0 {name=l1840 lab=_0409_}
C {devices/lab_pin.sym} 15250 3090 0 0 {name=l1841 lab=_0410_}
C {devices/lab_pin.sym} 15250 3130 0 0 {name=l1842 lab=_0411_}
C {devices/lab_pin.sym} 15250 3170 0 0 {name=l1843 lab=net75}
C {devices/lab_pin.sym} 15250 3210 0 0 {name=l1844 lab=u_rxf_rptr_2_}
C {devices/lab_pin.sym} 15410 3130 0 1 {name=l1845 lab=_0412_}
C {devices/lab_pin.sym} 15770 3050 0 0 {name=l1846 lab=_0414_}
C {devices/lab_pin.sym} 15770 3090 0 0 {name=l1847 lab=_0415_}
C {devices/lab_pin.sym} 15770 3130 0 0 {name=l1848 lab=_0416_}
C {devices/lab_pin.sym} 15770 3170 0 0 {name=l1849 lab=net75}
C {devices/lab_pin.sym} 15770 3210 0 0 {name=l1850 lab=u_rxf_rptr_2_}
C {devices/lab_pin.sym} 15930 3130 0 1 {name=l1851 lab=_0417_}
C {devices/lab_pin.sym} 16290 3050 0 0 {name=l1852 lab=_0419_}
C {devices/lab_pin.sym} 16290 3090 0 0 {name=l1853 lab=_0420_}
C {devices/lab_pin.sym} 16290 3130 0 0 {name=l1854 lab=_0421_}
C {devices/lab_pin.sym} 16290 3170 0 0 {name=l1855 lab=net76}
C {devices/lab_pin.sym} 16290 3210 0 0 {name=l1856 lab=u_rxf_rptr_2_}
C {devices/lab_pin.sym} 16450 3130 0 1 {name=l1857 lab=_0422_}
C {devices/lab_pin.sym} 16810 3050 0 0 {name=l1858 lab=_0424_}
C {devices/lab_pin.sym} 16810 3090 0 0 {name=l1859 lab=_0425_}
C {devices/lab_pin.sym} 16810 3130 0 0 {name=l1860 lab=_0426_}
C {devices/lab_pin.sym} 16810 3170 0 0 {name=l1861 lab=net76}
C {devices/lab_pin.sym} 16810 3210 0 0 {name=l1862 lab=u_rxf_rptr_2_}
C {devices/lab_pin.sym} 16970 3130 0 1 {name=l1863 lab=_0427_}
C {devices/lab_pin.sym} 17330 3050 0 0 {name=l1864 lab=_0429_}
C {devices/lab_pin.sym} 17330 3090 0 0 {name=l1865 lab=_0430_}
C {devices/lab_pin.sym} 17330 3130 0 0 {name=l1866 lab=_0431_}
C {devices/lab_pin.sym} 17330 3170 0 0 {name=l1867 lab=net76}
C {devices/lab_pin.sym} 17330 3210 0 0 {name=l1868 lab=u_rxf_rptr_2_}
C {devices/lab_pin.sym} 17490 3130 0 1 {name=l1869 lab=_0432_}
C {devices/lab_pin.sym} 170 3350 0 0 {name=l1870 lab=net67}
C {devices/lab_pin.sym} 170 3390 0 0 {name=l1871 lab=_0538_}
C {devices/lab_pin.sym} 170 3430 0 0 {name=l1872 lab=_0540_}
C {devices/lab_pin.sym} 170 3470 0 0 {name=l1873 lab=tx_bits_0_}
C {devices/lab_pin.sym} 170 3510 0 0 {name=l1874 lab=net52}
C {devices/lab_pin.sym} 330 3430 0 1 {name=l1875 lab=_0542_}
C {devices/lab_pin.sym} 690 3350 0 0 {name=l1876 lab=_0233_}
C {devices/lab_pin.sym} 690 3390 0 0 {name=l1877 lab=rx_pcnt_13_}
C {devices/lab_pin.sym} 690 3430 0 0 {name=l1878 lab=_0234_}
C {devices/lab_pin.sym} 690 3470 0 0 {name=l1879 lab=rx_pcnt_12_}
C {devices/lab_pin.sym} 690 3510 0 0 {name=l1880 lab=_0283_}
C {devices/lab_pin.sym} 850 3430 0 1 {name=l1881 lab=_0285_}
C {devices/lab_pin.sym} 1210 3350 0 0 {name=l1882 lab=_0234_}
C {devices/lab_pin.sym} 1210 3390 0 0 {name=l1883 lab=tx_pcnt_12_}
C {devices/lab_pin.sym} 1210 3430 0 0 {name=l1884 lab=_0369_}
C {devices/lab_pin.sym} 1210 3470 0 0 {name=l1885 lab=_0370_}
C {devices/lab_pin.sym} 1210 3510 0 0 {name=l1886 lab=_0371_}
C {devices/lab_pin.sym} 1370 3430 0 1 {name=l1887 lab=_0372_}
C {devices/lab_pin.sym} 1730 3350 0 0 {name=l1888 lab=rxd_q_1_}
C {devices/lab_pin.sym} 1730 3390 0 0 {name=l1889 lab=net20}
C {devices/lab_pin.sym} 1850 3370 0 1 {name=l1890 lab=_0302_}
C {devices/lab_pin.sym} 2250 3350 0 0 {name=l1891 lab=rstate_3_}
C {devices/lab_pin.sym} 2250 3390 0 0 {name=l1892 lab=_0314_}
C {devices/lab_pin.sym} 2370 3370 0 1 {name=l1893 lab=_0315_}
C {devices/lab_pin.sym} 2770 3350 0 0 {name=l1894 lab=_0245_}
C {devices/lab_pin.sym} 2770 3390 0 0 {name=l1895 lab=net50}
C {devices/lab_pin.sym} 2890 3370 0 1 {name=l1896 lab=_0002_}
C {devices/lab_pin.sym} 3290 3350 0 0 {name=l1897 lab=rx_pcnt_9_}
C {devices/lab_pin.sym} 3290 3390 0 0 {name=l1898 lab=_0331_}
C {devices/lab_pin.sym} 3410 3370 0 1 {name=l1899 lab=_0333_}
C {devices/lab_pin.sym} 3810 3350 0 0 {name=l1900 lab=rx_pcnt_12_}
C {devices/lab_pin.sym} 3810 3390 0 0 {name=l1901 lab=_0337_}
C {devices/lab_pin.sym} 3930 3370 0 1 {name=l1902 lab=_0340_}
C {devices/lab_pin.sym} 4330 3350 0 0 {name=l1903 lab=_0265_}
C {devices/lab_pin.sym} 4330 3390 0 0 {name=l1904 lab=_0345_}
C {devices/lab_pin.sym} 4450 3370 0 1 {name=l1905 lab=_0346_}
C {devices/lab_pin.sym} 4850 3350 0 0 {name=l1906 lab=u_txf_wptr_0_}
C {devices/lab_pin.sym} 4850 3390 0 0 {name=l1907 lab=_0433_}
C {devices/lab_pin.sym} 4970 3370 0 1 {name=l1908 lab=_0435_}
C {devices/lab_pin.sym} 5370 3350 0 0 {name=l1909 lab=net21}
C {devices/lab_pin.sym} 5370 3390 0 0 {name=l1910 lab=_0306_}
C {devices/lab_pin.sym} 5490 3370 0 1 {name=l1911 lab=_0443_}
C {devices/lab_pin.sym} 5890 3350 0 0 {name=l1912 lab=u_rxf_count_0_}
C {devices/lab_pin.sym} 5890 3390 0 0 {name=l1913 lab=_0448_}
C {devices/lab_pin.sym} 6010 3370 0 1 {name=l1914 lab=_0450_}
C {devices/lab_pin.sym} 6410 3350 0 0 {name=l1915 lab=u_rxf_wptr_1_}
C {devices/lab_pin.sym} 6410 3390 0 0 {name=l1916 lab=_0458_}
C {devices/lab_pin.sym} 6530 3370 0 1 {name=l1917 lab=_0462_}
C {devices/lab_pin.sym} 6930 3350 0 0 {name=l1918 lab=_0465_}
C {devices/lab_pin.sym} 6930 3390 0 0 {name=l1919 lab=_0466_}
C {devices/lab_pin.sym} 7050 3370 0 1 {name=l1920 lab=_0067_}
C {devices/lab_pin.sym} 7450 3350 0 0 {name=l1921 lab=_0442_}
C {devices/lab_pin.sym} 7450 3390 0 0 {name=l1922 lab=_0479_}
C {devices/lab_pin.sym} 7570 3370 0 1 {name=l1923 lab=_0077_}
C {devices/lab_pin.sym} 7970 3350 0 0 {name=l1924 lab=tx_pcnt_5_}
C {devices/lab_pin.sym} 7970 3390 0 0 {name=l1925 lab=_0512_}
C {devices/lab_pin.sym} 8090 3370 0 1 {name=l1926 lab=_0513_}
C {devices/lab_pin.sym} 8490 3350 0 0 {name=l1927 lab=tx_pcnt_10_}
C {devices/lab_pin.sym} 8490 3390 0 0 {name=l1928 lab=_0522_}
C {devices/lab_pin.sym} 8610 3370 0 1 {name=l1929 lab=_0523_}
C {devices/lab_pin.sym} 9010 3350 0 0 {name=l1930 lab=net67}
C {devices/lab_pin.sym} 9010 3390 0 0 {name=l1931 lab=_0384_}
C {devices/lab_pin.sym} 9130 3370 0 1 {name=l1932 lab=_0533_}
C {devices/lab_pin.sym} 9530 3350 0 0 {name=l1933 lab=net67}
C {devices/lab_pin.sym} 9530 3390 0 0 {name=l1934 lab=_0391_}
C {devices/lab_pin.sym} 9650 3370 0 1 {name=l1935 lab=_0536_}
C {devices/lab_pin.sym} 10050 3350 0 0 {name=l1936 lab=net68}
C {devices/lab_pin.sym} 10050 3390 0 0 {name=l1937 lab=tx_sr_1_}
C {devices/lab_pin.sym} 10170 3370 0 1 {name=l1938 lab=_0547_}
C {devices/lab_pin.sym} 10570 3350 0 0 {name=l1939 lab=net67}
C {devices/lab_pin.sym} 10570 3390 0 0 {name=l1940 lab=net23}
C {devices/lab_pin.sym} 10690 3370 0 1 {name=l1941 lab=_0345_}
C {devices/lab_pin.sym} 11090 3350 0 0 {name=l1942 lab=tx_pcnt_7_}
C {devices/lab_pin.sym} 11090 3390 0 0 {name=l1943 lab=net14}
C {devices/lab_pin.sym} 11210 3370 0 1 {name=l1944 lab=_0348_}
C {devices/lab_pin.sym} 11610 3350 0 0 {name=l1945 lab=tx_pcnt_6_}
C {devices/lab_pin.sym} 11610 3390 0 0 {name=l1946 lab=net13}
C {devices/lab_pin.sym} 11730 3370 0 1 {name=l1947 lab=_0352_}
C {devices/lab_pin.sym} 12130 3350 0 0 {name=l1948 lab=tx_pcnt_5_}
C {devices/lab_pin.sym} 12130 3390 0 0 {name=l1949 lab=net12}
C {devices/lab_pin.sym} 12250 3370 0 1 {name=l1950 lab=_0353_}
C {devices/lab_pin.sym} 12650 3350 0 0 {name=l1951 lab=net7}
C {devices/lab_pin.sym} 12650 3390 0 0 {name=l1952 lab=tx_pcnt_15_}
C {devices/lab_pin.sym} 12770 3370 0 1 {name=l1953 lab=_0369_}
C {devices/lab_pin.sym} 13170 3350 0 0 {name=l1954 lab=net6}
C {devices/lab_pin.sym} 13170 3390 0 0 {name=l1955 lab=tx_pcnt_14_}
C {devices/lab_pin.sym} 13290 3370 0 1 {name=l1956 lab=_0370_}
C {devices/lab_pin.sym} 13690 3350 0 0 {name=l1957 lab=net5}
C {devices/lab_pin.sym} 13690 3390 0 0 {name=l1958 lab=tx_pcnt_13_}
C {devices/lab_pin.sym} 13810 3370 0 1 {name=l1959 lab=_0371_}
C {devices/lab_pin.sym} 14210 3350 0 0 {name=l1960 lab=u_txf_wptr_2_}
C {devices/lab_pin.sym} 14210 3390 0 0 {name=l1961 lab=_0436_}
C {devices/lab_pin.sym} 14330 3370 0 1 {name=l1962 lab=_0437_}
C {devices/lab_pin.sym} 14730 3350 0 0 {name=l1963 lab=_0446_}
C {devices/lab_pin.sym} 14730 3390 0 0 {name=l1964 lab=_0453_}
C {devices/lab_pin.sym} 14850 3370 0 1 {name=l1965 lab=_0455_}
C {devices/lab_pin.sym} 15250 3350 0 0 {name=l1966 lab=rstate_1_}
C {devices/lab_pin.sym} 15250 3390 0 0 {name=l1967 lab=net54}
C {devices/lab_pin.sym} 15250 3430 0 0 {name=l1968 lab=_0299_}
C {devices/lab_pin.sym} 15370 3390 0 1 {name=l1969 lab=_0301_}
C {devices/lab_pin.sym} 15770 3350 0 0 {name=l1970 lab=rstate_2_}
C {devices/lab_pin.sym} 15770 3390 0 0 {name=l1971 lab=net54}
C {devices/lab_pin.sym} 15770 3430 0 0 {name=l1972 lab=_0311_}
C {devices/lab_pin.sym} 15890 3390 0 1 {name=l1973 lab=_0313_}
C {devices/lab_pin.sym} 16290 3350 0 0 {name=l1974 lab=net50}
C {devices/lab_pin.sym} 16290 3390 0 0 {name=l1975 lab=_0317_}
C {devices/lab_pin.sym} 16290 3430 0 0 {name=l1976 lab=_0318_}
C {devices/lab_pin.sym} 16410 3390 0 1 {name=l1977 lab=_0009_}
C {devices/lab_pin.sym} 16810 3350 0 0 {name=l1978 lab=net50}
C {devices/lab_pin.sym} 16810 3390 0 0 {name=l1979 lab=_0323_}
C {devices/lab_pin.sym} 16810 3430 0 0 {name=l1980 lab=_0324_}
C {devices/lab_pin.sym} 16930 3390 0 1 {name=l1981 lab=_0012_}
C {devices/lab_pin.sym} 17330 3350 0 0 {name=l1982 lab=net50}
C {devices/lab_pin.sym} 17330 3390 0 0 {name=l1983 lab=_0329_}
C {devices/lab_pin.sym} 17330 3430 0 0 {name=l1984 lab=_0330_}
C {devices/lab_pin.sym} 17450 3390 0 1 {name=l1985 lab=_0015_}
C {devices/lab_pin.sym} 170 3650 0 0 {name=l1986 lab=rx_pcnt_8_}
C {devices/lab_pin.sym} 170 3690 0 0 {name=l1987 lab=rx_pcnt_7_}
C {devices/lab_pin.sym} 170 3730 0 0 {name=l1988 lab=_0327_}
C {devices/lab_pin.sym} 290 3690 0 1 {name=l1989 lab=_0331_}
C {devices/lab_pin.sym} 690 3650 0 0 {name=l1990 lab=net51}
C {devices/lab_pin.sym} 690 3690 0 0 {name=l1991 lab=_0335_}
C {devices/lab_pin.sym} 690 3730 0 0 {name=l1992 lab=_0336_}
C {devices/lab_pin.sym} 810 3690 0 1 {name=l1993 lab=_0003_}
C {devices/lab_pin.sym} 1210 3650 0 0 {name=l1994 lab=rx_pcnt_11_}
C {devices/lab_pin.sym} 1210 3690 0 0 {name=l1995 lab=rx_pcnt_10_}
C {devices/lab_pin.sym} 1210 3730 0 0 {name=l1996 lab=_0333_}
C {devices/lab_pin.sym} 1330 3690 0 1 {name=l1997 lab=_0337_}
C {devices/lab_pin.sym} 1730 3650 0 0 {name=l1998 lab=net51}
C {devices/lab_pin.sym} 1730 3690 0 0 {name=l1999 lab=_0341_}
C {devices/lab_pin.sym} 1730 3730 0 0 {name=l2000 lab=_0342_}
C {devices/lab_pin.sym} 1850 3690 0 1 {name=l2001 lab=_0006_}
C {devices/lab_pin.sym} 2250 3650 0 0 {name=l2002 lab=rx_pcnt_14_}
C {devices/lab_pin.sym} 2250 3690 0 0 {name=l2003 lab=rx_pcnt_13_}
C {devices/lab_pin.sym} 2250 3730 0 0 {name=l2004 lab=_0340_}
C {devices/lab_pin.sym} 2370 3690 0 1 {name=l2005 lab=_0344_}
C {devices/lab_pin.sym} 2770 3650 0 0 {name=l2006 lab=tx_scnt_1_}
C {devices/lab_pin.sym} 2770 3690 0 0 {name=l2007 lab=tx_scnt_0_}
C {devices/lab_pin.sym} 2770 3730 0 0 {name=l2008 lab=tx_scnt_2_}
C {devices/lab_pin.sym} 2890 3690 0 1 {name=l2009 lab=_0389_}
C {devices/lab_pin.sym} 3290 3650 0 0 {name=l2010 lab=u_txf_wptr_0_}
C {devices/lab_pin.sym} 3290 3690 0 0 {name=l2011 lab=u_txf_wptr_1_}
C {devices/lab_pin.sym} 3290 3730 0 0 {name=l2012 lab=_0433_}
C {devices/lab_pin.sym} 3410 3690 0 1 {name=l2013 lab=_0436_}
C {devices/lab_pin.sym} 3810 3650 0 0 {name=l2014 lab=u_txf_wptr_2_}
C {devices/lab_pin.sym} 3810 3690 0 0 {name=l2015 lab=u_txf_wptr_1_}
C {devices/lab_pin.sym} 3810 3730 0 0 {name=l2016 lab=_0438_}
C {devices/lab_pin.sym} 3930 3690 0 1 {name=l2017 lab=_0441_}
C {devices/lab_pin.sym} 4330 3650 0 0 {name=l2018 lab=net80}
C {devices/lab_pin.sym} 4330 3690 0 0 {name=l2019 lab=net76}
C {devices/lab_pin.sym} 4330 3730 0 0 {name=l2020 lab=_0443_}
C {devices/lab_pin.sym} 4450 3690 0 1 {name=l2021 lab=_0467_}
C {devices/lab_pin.sym} 4850 3650 0 0 {name=l2022 lab=net72}
C {devices/lab_pin.sym} 4850 3690 0 0 {name=l2023 lab=net69}
C {devices/lab_pin.sym} 4850 3730 0 0 {name=l2024 lab=_0346_}
C {devices/lab_pin.sym} 4970 3690 0 1 {name=l2025 lab=_0480_}
C {devices/lab_pin.sym} 5370 3650 0 0 {name=l2026 lab=net54}
C {devices/lab_pin.sym} 5370 3690 0 0 {name=l2027 lab=_0482_}
C {devices/lab_pin.sym} 5370 3730 0 0 {name=l2028 lab=_0484_}
C {devices/lab_pin.sym} 5490 3690 0 1 {name=l2029 lab=_0486_}
C {devices/lab_pin.sym} 5890 3650 0 0 {name=l2030 lab=rx_scnt_3_}
C {devices/lab_pin.sym} 5890 3690 0 0 {name=l2031 lab=net54}
C {devices/lab_pin.sym} 5890 3730 0 0 {name=l2032 lab=_0492_}
C {devices/lab_pin.sym} 6010 3690 0 1 {name=l2033 lab=_0494_}
C {devices/lab_pin.sym} 6410 3650 0 0 {name=l2034 lab=net55}
C {devices/lab_pin.sym} 6410 3690 0 0 {name=l2035 lab=_0299_}
C {devices/lab_pin.sym} 6410 3730 0 0 {name=l2036 lab=_0307_}
C {devices/lab_pin.sym} 6530 3690 0 1 {name=l2037 lab=_0499_}
C {devices/lab_pin.sym} 6930 3650 0 0 {name=l2038 lab=tx_pcnt_7_}
C {devices/lab_pin.sym} 6930 3690 0 0 {name=l2039 lab=tx_pcnt_6_}
C {devices/lab_pin.sym} 6930 3730 0 0 {name=l2040 lab=_0513_}
C {devices/lab_pin.sym} 7050 3690 0 1 {name=l2041 lab=_0517_}
C {devices/lab_pin.sym} 7450 3650 0 0 {name=l2042 lab=net52}
C {devices/lab_pin.sym} 7450 3690 0 0 {name=l2043 lab=_0516_}
C {devices/lab_pin.sym} 7450 3730 0 0 {name=l2044 lab=_0518_}
C {devices/lab_pin.sym} 7570 3690 0 1 {name=l2045 lab=_0103_}
C {devices/lab_pin.sym} 7970 3650 0 0 {name=l2046 lab=net52}
C {devices/lab_pin.sym} 7970 3690 0 0 {name=l2047 lab=_0519_}
C {devices/lab_pin.sym} 7970 3730 0 0 {name=l2048 lab=_0520_}
C {devices/lab_pin.sym} 8090 3690 0 1 {name=l2049 lab=_0104_}
C {devices/lab_pin.sym} 8490 3650 0 0 {name=l2050 lab=net53}
C {devices/lab_pin.sym} 8490 3690 0 0 {name=l2051 lab=_0525_}
C {devices/lab_pin.sym} 8490 3730 0 0 {name=l2052 lab=_0526_}
C {devices/lab_pin.sym} 8610 3690 0 1 {name=l2053 lab=_0106_}
C {devices/lab_pin.sym} 9010 3650 0 0 {name=l2054 lab=tx_pcnt_13_}
C {devices/lab_pin.sym} 9010 3690 0 0 {name=l2055 lab=tx_pcnt_12_}
C {devices/lab_pin.sym} 9010 3730 0 0 {name=l2056 lab=_0528_}
C {devices/lab_pin.sym} 9130 3690 0 1 {name=l2057 lab=_0531_}
C {devices/lab_pin.sym} 9530 3650 0 0 {name=l2058 lab=net67}
C {devices/lab_pin.sym} 9530 3690 0 0 {name=l2059 lab=_0384_}
C {devices/lab_pin.sym} 9530 3730 0 0 {name=l2060 lab=_0539_}
C {devices/lab_pin.sym} 9650 3690 0 1 {name=l2061 lab=_0540_}
C {devices/lab_pin.sym} 10050 3650 0 0 {name=l2062 lab=_0305_}
C {devices/lab_pin.sym} 10050 3690 0 0 {name=l2063 lab=_0302_}
C {devices/lab_pin.sym} 10050 3730 0 0 {name=l2064 lab=_0301_}
C {devices/lab_pin.sym} 10170 3690 0 1 {name=l2065 lab=_0018_}
C {devices/lab_pin.sym} 10570 3650 0 0 {name=l2066 lab=_0319_}
C {devices/lab_pin.sym} 10570 3690 0 0 {name=l2067 lab=_0320_}
C {devices/lab_pin.sym} 10570 3730 0 0 {name=l2068 lab=net50}
C {devices/lab_pin.sym} 10690 3690 0 1 {name=l2069 lab=_0010_}
C {devices/lab_pin.sym} 11090 3650 0 0 {name=l2070 lab=_0321_}
C {devices/lab_pin.sym} 11090 3690 0 0 {name=l2071 lab=_0322_}
C {devices/lab_pin.sym} 11090 3730 0 0 {name=l2072 lab=net50}
C {devices/lab_pin.sym} 11210 3690 0 1 {name=l2073 lab=_0011_}
C {devices/lab_pin.sym} 11610 3650 0 0 {name=l2074 lab=_0325_}
C {devices/lab_pin.sym} 11610 3690 0 0 {name=l2075 lab=_0326_}
C {devices/lab_pin.sym} 11610 3730 0 0 {name=l2076 lab=net50}
C {devices/lab_pin.sym} 11730 3690 0 1 {name=l2077 lab=_0013_}
C {devices/lab_pin.sym} 12130 3650 0 0 {name=l2078 lab=_0327_}
C {devices/lab_pin.sym} 12130 3690 0 0 {name=l2079 lab=_0328_}
C {devices/lab_pin.sym} 12130 3730 0 0 {name=l2080 lab=net50}
C {devices/lab_pin.sym} 12250 3690 0 1 {name=l2081 lab=_0014_}
C {devices/lab_pin.sym} 12650 3650 0 0 {name=l2082 lab=_0331_}
C {devices/lab_pin.sym} 12650 3690 0 0 {name=l2083 lab=_0332_}
C {devices/lab_pin.sym} 12650 3730 0 0 {name=l2084 lab=net50}
C {devices/lab_pin.sym} 12770 3690 0 1 {name=l2085 lab=_0016_}
C {devices/lab_pin.sym} 13170 3650 0 0 {name=l2086 lab=_0333_}
C {devices/lab_pin.sym} 13170 3690 0 0 {name=l2087 lab=_0334_}
C {devices/lab_pin.sym} 13170 3730 0 0 {name=l2088 lab=net50}
C {devices/lab_pin.sym} 13290 3690 0 1 {name=l2089 lab=_0017_}
C {devices/lab_pin.sym} 13690 3650 0 0 {name=l2090 lab=_0337_}
C {devices/lab_pin.sym} 13690 3690 0 0 {name=l2091 lab=_0338_}
C {devices/lab_pin.sym} 13690 3730 0 0 {name=l2092 lab=net51}
C {devices/lab_pin.sym} 13810 3690 0 1 {name=l2093 lab=_0004_}
C {devices/lab_pin.sym} 14210 3650 0 0 {name=l2094 lab=_0340_}
C {devices/lab_pin.sym} 14210 3690 0 0 {name=l2095 lab=net51}
C {devices/lab_pin.sym} 14210 3730 0 0 {name=l2096 lab=_0339_}
C {devices/lab_pin.sym} 14330 3690 0 1 {name=l2097 lab=_0005_}
C {devices/lab_pin.sym} 14730 3650 0 0 {name=l2098 lab=_0344_}
C {devices/lab_pin.sym} 14730 3690 0 0 {name=l2099 lab=net51}
C {devices/lab_pin.sym} 14730 3730 0 0 {name=l2100 lab=_0343_}
C {devices/lab_pin.sym} 14850 3690 0 1 {name=l2101 lab=_0007_}
C {devices/lab_pin.sym} 15250 3650 0 0 {name=l2102 lab=_0372_}
C {devices/lab_pin.sym} 15250 3690 0 0 {name=l2103 lab=_0374_}
C {devices/lab_pin.sym} 15250 3730 0 0 {name=l2104 lab=_0375_}
C {devices/lab_pin.sym} 15370 3690 0 1 {name=l2105 lab=_0376_}
C {devices/lab_pin.sym} 15770 3650 0 0 {name=l2106 lab=net2}
C {devices/lab_pin.sym} 15770 3690 0 0 {name=l2107 lab=tx_pcnt_10_}
C {devices/lab_pin.sym} 15770 3730 0 0 {name=l2108 lab=_0366_}
C {devices/lab_pin.sym} 15890 3690 0 1 {name=l2109 lab=_0380_}
C {devices/lab_pin.sym} 16290 3650 0 0 {name=l2110 lab=u_txf_wptr_1_}
C {devices/lab_pin.sym} 16290 3690 0 0 {name=l2111 lab=_0438_}
C {devices/lab_pin.sym} 16290 3730 0 0 {name=l2112 lab=u_txf_wptr_2_}
C {devices/lab_pin.sym} 16410 3690 0 1 {name=l2113 lab=_0439_}
C {devices/lab_pin.sym} 16810 3650 0 0 {name=l2114 lab=u_txf_wptr_1_}
C {devices/lab_pin.sym} 16810 3690 0 0 {name=l2115 lab=_0435_}
C {devices/lab_pin.sym} 16810 3730 0 0 {name=l2116 lab=u_txf_wptr_2_}
C {devices/lab_pin.sym} 16930 3690 0 1 {name=l2117 lab=_0440_}
C {devices/lab_pin.sym} 17330 3650 0 0 {name=l2118 lab=tx_pcnt_11_}
C {devices/lab_pin.sym} 17330 3690 0 0 {name=l2119 lab=net58}
C {devices/lab_pin.sym} 17330 3730 0 0 {name=l2120 lab=_0524_}
C {devices/lab_pin.sym} 17450 3690 0 1 {name=l2121 lab=_0527_}
C {devices/lab_pin.sym} 170 3950 0 0 {name=l2122 lab=u_txf_wptr_2_}
C {devices/lab_pin.sym} 170 3990 0 0 {name=l2123 lab=u_txf_wptr_1_}
C {devices/lab_pin.sym} 170 4030 0 0 {name=l2124 lab=_0438_}
C {devices/lab_pin.sym} 290 3990 0 1 {name=l2125 lab=_0228_}
C {devices/lab_pin.sym} 690 3950 0 0 {name=l2126 lab=_0276_}
C {devices/lab_pin.sym} 690 3990 0 0 {name=l2127 lab=_0277_}
C {devices/lab_pin.sym} 690 4030 0 0 {name=l2128 lab=_0280_}
C {devices/lab_pin.sym} 690 4070 0 0 {name=l2129 lab=_0281_}
C {devices/lab_pin.sym} 810 4010 0 1 {name=l2130 lab=_0282_}
C {devices/lab_pin.sym} 1210 3950 0 0 {name=l2131 lab=rx_scnt_1_}
C {devices/lab_pin.sym} 1210 3990 0 0 {name=l2132 lab=rx_scnt_0_}
C {devices/lab_pin.sym} 1210 4030 0 0 {name=l2133 lab=rx_scnt_2_}
C {devices/lab_pin.sym} 1210 4070 0 0 {name=l2134 lab=rx_scnt_3_}
C {devices/lab_pin.sym} 1330 4010 0 1 {name=l2135 lab=_0299_}
C {devices/lab_pin.sym} 1730 3950 0 0 {name=l2136 lab=rx_pcnt_3_}
C {devices/lab_pin.sym} 1730 3990 0 0 {name=l2137 lab=rx_pcnt_2_}
C {devices/lab_pin.sym} 1730 4030 0 0 {name=l2138 lab=rx_pcnt_1_}
C {devices/lab_pin.sym} 1730 4070 0 0 {name=l2139 lab=rx_pcnt_0_}
C {devices/lab_pin.sym} 1850 4010 0 1 {name=l2140 lab=_0321_}
C {devices/lab_pin.sym} 2250 3950 0 0 {name=l2141 lab=rx_pcnt_6_}
C {devices/lab_pin.sym} 2250 3990 0 0 {name=l2142 lab=rx_pcnt_5_}
C {devices/lab_pin.sym} 2250 4030 0 0 {name=l2143 lab=rx_pcnt_4_}
C {devices/lab_pin.sym} 2250 4070 0 0 {name=l2144 lab=_0321_}
C {devices/lab_pin.sym} 2370 4010 0 1 {name=l2145 lab=_0327_}
C {devices/lab_pin.sym} 2770 3950 0 0 {name=l2146 lab=_0364_}
C {devices/lab_pin.sym} 2770 3990 0 0 {name=l2147 lab=_0365_}
C {devices/lab_pin.sym} 2770 4030 0 0 {name=l2148 lab=_0366_}
C {devices/lab_pin.sym} 2770 4070 0 0 {name=l2149 lab=_0367_}
C {devices/lab_pin.sym} 2890 4010 0 1 {name=l2150 lab=_0368_}
C {devices/lab_pin.sym} 3290 3950 0 0 {name=l2151 lab=tx_pcnt_3_}
C {devices/lab_pin.sym} 3290 3990 0 0 {name=l2152 lab=tx_pcnt_2_}
C {devices/lab_pin.sym} 3290 4030 0 0 {name=l2153 lab=tx_pcnt_1_}
C {devices/lab_pin.sym} 3290 4070 0 0 {name=l2154 lab=tx_pcnt_0_}
C {devices/lab_pin.sym} 3410 4010 0 1 {name=l2155 lab=_0507_}
C {devices/lab_pin.sym} 3810 3950 0 0 {name=l2156 lab=tx_pcnt_9_}
C {devices/lab_pin.sym} 3810 3990 0 0 {name=l2157 lab=tx_pcnt_8_}
C {devices/lab_pin.sym} 3810 4030 0 0 {name=l2158 lab=tx_pcnt_7_}
C {devices/lab_pin.sym} 3810 4070 0 0 {name=l2159 lab=tx_pcnt_5_}
C {devices/lab_pin.sym} 3930 4010 0 1 {name=l2160 lab=_0522_}
C {devices/lab_pin.sym} 4330 3950 0 0 {name=l2161 lab=tx_pcnt_6_}
C {devices/lab_pin.sym} 4330 3990 0 0 {name=l2162 lab=tx_pcnt_4_}
C {devices/lab_pin.sym} 4330 4030 0 0 {name=l2163 lab=_0507_}
C {devices/lab_pin.sym} 4330 4070 0 0 {name=l2164 lab=_0523_}
C {devices/lab_pin.sym} 4450 4010 0 1 {name=l2165 lab=_0524_}
C {devices/lab_pin.sym} 4850 3950 0 0 {name=l2166 lab=tx_pcnt_11_}
C {devices/lab_pin.sym} 4850 3990 0 0 {name=l2167 lab=tx_pcnt_6_}
C {devices/lab_pin.sym} 4850 4030 0 0 {name=l2168 lab=_0512_}
C {devices/lab_pin.sym} 4850 4070 0 0 {name=l2169 lab=_0523_}
C {devices/lab_pin.sym} 4970 4010 0 1 {name=l2170 lab=_0528_}
C {devices/lab_pin.sym} 5370 3950 0 0 {name=l2171 lab=tx_pcnt_12_}
C {devices/lab_pin.sym} 5370 3990 0 0 {name=l2172 lab=tx_pcnt_11_}
C {devices/lab_pin.sym} 5370 4030 0 0 {name=l2173 lab=_0500_}
C {devices/lab_pin.sym} 5370 4070 0 0 {name=l2174 lab=_0524_}
C {devices/lab_pin.sym} 5490 4010 0 1 {name=l2175 lab=_0530_}
C {devices/lab_pin.sym} 5890 3950 0 0 {name=l2176 lab=_0261_}
C {devices/lab_pin.sym} 5890 3990 0 0 {name=l2177 lab=_0309_}
C {devices/lab_pin.sym} 5890 4030 0 0 {name=l2178 lab=net54}
C {devices/lab_pin.sym} 5890 4070 0 0 {name=l2179 lab=_0299_}
C {devices/lab_pin.sym} 6010 4010 0 1 {name=l2180 lab=_0310_}
C {devices/lab_pin.sym} 6410 3950 0 0 {name=l2181 lab=u_rxf_count_2_}
C {devices/lab_pin.sym} 6410 3990 0 0 {name=l2182 lab=rx_push}
C {devices/lab_pin.sym} 6410 4030 0 0 {name=l2183 lab=_0306_}
C {devices/lab_pin.sym} 6410 4070 0 0 {name=l2184 lab=net21}
C {devices/lab_pin.sym} 6530 4010 0 1 {name=l2185 lab=_0456_}
C {devices/lab_pin.sym} 6930 3950 0 0 {name=l2186 lab=u_txf_wptr_2_}
C {devices/lab_pin.sym} 6930 3990 0 0 {name=l2187 lab=u_txf_wptr_1_}
C {devices/lab_pin.sym} 6930 4030 0 0 {name=l2188 lab=_0433_}
C {devices/lab_pin.sym} 6930 4070 0 0 {name=l2189 lab=u_txf_wptr_0_}
C {devices/lab_pin.sym} 7050 4010 0 1 {name=l2190 lab=_0227_}
C {devices/lab_pin.sym} 7450 3960 0 0 {name=l2191 lab=u_rxf_wptr_0_}
C {devices/lab_pin.sym} 7530 3960 0 1 {name=l2192 lab=_0229_}
C {devices/lab_pin.sym} 7970 3960 0 0 {name=l2193 lab=net24}
C {devices/lab_pin.sym} 8050 3960 0 1 {name=l2194 lab=_0230_}
C {devices/lab_pin.sym} 8490 3960 0 0 {name=l2195 lab=net7}
C {devices/lab_pin.sym} 8570 3960 0 1 {name=l2196 lab=_0231_}
C {devices/lab_pin.sym} 9010 3960 0 0 {name=l2197 lab=net6}
C {devices/lab_pin.sym} 9090 3960 0 1 {name=l2198 lab=_0232_}
C {devices/lab_pin.sym} 9530 3960 0 0 {name=l2199 lab=net5}
C {devices/lab_pin.sym} 9610 3960 0 1 {name=l2200 lab=_0233_}
C {devices/lab_pin.sym} 10050 3960 0 0 {name=l2201 lab=net4}
C {devices/lab_pin.sym} 10130 3960 0 1 {name=l2202 lab=_0234_}
C {devices/lab_pin.sym} 10570 3960 0 0 {name=l2203 lab=net3}
C {devices/lab_pin.sym} 10650 3960 0 1 {name=l2204 lab=_0235_}
C {devices/lab_pin.sym} 11090 3960 0 0 {name=l2205 lab=net16}
C {devices/lab_pin.sym} 11170 3960 0 1 {name=l2206 lab=_0236_}
C {devices/lab_pin.sym} 11610 3960 0 0 {name=l2207 lab=net15}
C {devices/lab_pin.sym} 11690 3960 0 1 {name=l2208 lab=_0237_}
C {devices/lab_pin.sym} 12130 3960 0 0 {name=l2209 lab=rx_pcnt_7_}
C {devices/lab_pin.sym} 12210 3960 0 1 {name=l2210 lab=_0238_}
C {devices/lab_pin.sym} 12650 3960 0 0 {name=l2211 lab=rx_pcnt_6_}
C {devices/lab_pin.sym} 12730 3960 0 1 {name=l2212 lab=_0239_}
C {devices/lab_pin.sym} 13170 3960 0 0 {name=l2213 lab=rx_pcnt_5_}
C {devices/lab_pin.sym} 13250 3960 0 1 {name=l2214 lab=_0240_}
C {devices/lab_pin.sym} 13690 3960 0 0 {name=l2215 lab=rx_pcnt_4_}
C {devices/lab_pin.sym} 13770 3960 0 1 {name=l2216 lab=_0241_}
C {devices/lab_pin.sym} 14210 3960 0 0 {name=l2217 lab=rx_pcnt_3_}
C {devices/lab_pin.sym} 14290 3960 0 1 {name=l2218 lab=_0242_}
C {devices/lab_pin.sym} 14730 3960 0 0 {name=l2219 lab=rx_pcnt_2_}
C {devices/lab_pin.sym} 14810 3960 0 1 {name=l2220 lab=_0243_}
C {devices/lab_pin.sym} 15250 3960 0 0 {name=l2221 lab=rx_pcnt_1_}
C {devices/lab_pin.sym} 15330 3960 0 1 {name=l2222 lab=_0244_}
C {devices/lab_pin.sym} 15770 3960 0 0 {name=l2223 lab=rx_pcnt_0_}
C {devices/lab_pin.sym} 15850 3960 0 1 {name=l2224 lab=_0245_}
C {devices/lab_pin.sym} 16290 3960 0 0 {name=l2225 lab=net20}
C {devices/lab_pin.sym} 16370 3960 0 1 {name=l2226 lab=_0246_}
C {devices/lab_pin.sym} 16810 3960 0 0 {name=l2227 lab=u_rxf_rptr_2_}
C {devices/lab_pin.sym} 16890 3960 0 1 {name=l2228 lab=_0247_}
C {devices/lab_pin.sym} 17330 3960 0 0 {name=l2229 lab=rstate_3_}
C {devices/lab_pin.sym} 17410 3960 0 1 {name=l2230 lab=_0248_}
C {devices/lab_pin.sym} 170 4260 0 0 {name=l2231 lab=rstate_4_}
C {devices/lab_pin.sym} 250 4260 0 1 {name=l2232 lab=_0249_}
C {devices/lab_pin.sym} 690 4260 0 0 {name=l2233 lab=rstate_2_}
C {devices/lab_pin.sym} 770 4260 0 1 {name=l2234 lab=_0250_}
C {devices/lab_pin.sym} 1210 4260 0 0 {name=l2235 lab=net337}
C {devices/lab_pin.sym} 1290 4260 0 1 {name=l2236 lab=_0251_}
C {devices/lab_pin.sym} 1730 4260 0 0 {name=l2237 lab=tx_pcnt_7_}
C {devices/lab_pin.sym} 1810 4260 0 1 {name=l2238 lab=_0252_}
C {devices/lab_pin.sym} 2250 4260 0 0 {name=l2239 lab=tx_pcnt_6_}
C {devices/lab_pin.sym} 2330 4260 0 1 {name=l2240 lab=_0253_}
C {devices/lab_pin.sym} 2770 4260 0 0 {name=l2241 lab=tx_pcnt_4_}
C {devices/lab_pin.sym} 2850 4260 0 1 {name=l2242 lab=_0254_}
C {devices/lab_pin.sym} 3290 4260 0 0 {name=l2243 lab=tx_pcnt_3_}
C {devices/lab_pin.sym} 3370 4260 0 1 {name=l2244 lab=_0255_}
C {devices/lab_pin.sym} 3810 4260 0 0 {name=l2245 lab=tx_pcnt_2_}
C {devices/lab_pin.sym} 3890 4260 0 1 {name=l2246 lab=_0256_}
C {devices/lab_pin.sym} 4330 4260 0 0 {name=l2247 lab=tx_pcnt_1_}
C {devices/lab_pin.sym} 4410 4260 0 1 {name=l2248 lab=_0257_}
C {devices/lab_pin.sym} 4850 4260 0 0 {name=l2249 lab=tx_pcnt_0_}
C {devices/lab_pin.sym} 4930 4260 0 1 {name=l2250 lab=_0258_}
C {devices/lab_pin.sym} 5370 4260 0 0 {name=l2251 lab=net329}
C {devices/lab_pin.sym} 5450 4260 0 1 {name=l2252 lab=_0259_}
C {devices/lab_pin.sym} 5890 4260 0 0 {name=l2253 lab=tx_bits_2_}
C {devices/lab_pin.sym} 5970 4260 0 1 {name=l2254 lab=_0260_}
C {devices/lab_pin.sym} 6410 4260 0 0 {name=l2255 lab=net321}
C {devices/lab_pin.sym} 6490 4260 0 1 {name=l2256 lab=_0261_}
C {devices/lab_pin.sym} 6930 4260 0 0 {name=l2257 lab=net18}
C {devices/lab_pin.sym} 7010 4260 0 1 {name=l2258 lab=_0262_}
C {devices/lab_pin.sym} 7450 4260 0 0 {name=l2259 lab=net17}
C {devices/lab_pin.sym} 7530 4260 0 1 {name=l2260 lab=_0263_}
C {devices/lab_pin.sym} 7970 4260 0 0 {name=l2261 lab=_0264_}
C {devices/lab_pin.sym} 8050 4260 0 1 {name=l2262 lab=net46}
C {devices/lab_pin.sym} 8490 4260 0 0 {name=l2263 lab=_0265_}
C {devices/lab_pin.sym} 8570 4260 0 1 {name=l2264 lab=net45}
C {devices/lab_pin.sym} 9010 4260 0 0 {name=l2265 lab=_0283_}
C {devices/lab_pin.sym} 9090 4260 0 1 {name=l2266 lab=_0284_}
C {devices/lab_pin.sym} 9530 4260 0 0 {name=l2267 lab=_0304_}
C {devices/lab_pin.sym} 9610 4260 0 1 {name=l2268 lab=net36}
C {devices/lab_pin.sym} 10050 4260 0 0 {name=l2269 lab=_0306_}
C {devices/lab_pin.sym} 10130 4260 0 1 {name=l2270 lab=net35}
C {devices/lab_pin.sym} 10570 4260 0 0 {name=l2271 lab=_0389_}
C {devices/lab_pin.sym} 10650 4260 0 1 {name=l2272 lab=_0390_}
C {devices/lab_pin.sym} 11090 4260 0 0 {name=l2273 lab=_0459_}
C {devices/lab_pin.sym} 11170 4260 0 1 {name=l2274 lab=_0460_}
C {devices/lab_pin.sym} 11610 4260 0 0 {name=l2275 lab=_0482_}
C {devices/lab_pin.sym} 11690 4260 0 1 {name=l2276 lab=_0483_}
C {devices/lab_pin.sym} 12130 4260 0 0 {name=l2277 lab=_0495_}
C {devices/lab_pin.sym} 12210 4260 0 1 {name=l2278 lab=_0496_}
C {devices/lab_pin.sym} 12650 4260 0 0 {name=l2279 lab=_0507_}
C {devices/lab_pin.sym} 12730 4260 0 1 {name=l2280 lab=_0508_}
C {devices/lab_pin.sym} 13170 4260 0 0 {name=l2281 lab=_0517_}
C {devices/lab_pin.sym} 13250 4260 0 1 {name=l2282 lab=_0518_}
C {devices/lab_pin.sym} 13690 4260 0 0 {name=l2283 lab=_0538_}
C {devices/lab_pin.sym} 13770 4260 0 1 {name=l2284 lab=_0539_}
C {devices/lab_pin.sym} 14210 4250 0 0 {name=l2285 lab=u_rxf_mem_2__0_}
C {devices/lab_pin.sym} 14210 4290 0 0 {name=l2286 lab=u_rxf_mem_3__0_}
C {devices/lab_pin.sym} 14210 4330 1 0 {name=l2287 lab=net77}
C {devices/lab_pin.sym} 14290 4270 0 1 {name=l2288 lab=_0396_}
C {devices/lab_pin.sym} 14730 4250 0 0 {name=l2289 lab=u_rxf_mem_2__1_}
C {devices/lab_pin.sym} 14730 4290 0 0 {name=l2290 lab=u_rxf_mem_3__1_}
C {devices/lab_pin.sym} 14730 4330 1 0 {name=l2291 lab=net77}
C {devices/lab_pin.sym} 14810 4270 0 1 {name=l2292 lab=_0401_}
C {devices/lab_pin.sym} 15250 4250 0 0 {name=l2293 lab=u_rxf_mem_2__2_}
C {devices/lab_pin.sym} 15250 4290 0 0 {name=l2294 lab=u_rxf_mem_3__2_}
C {devices/lab_pin.sym} 15250 4330 1 0 {name=l2295 lab=net77}
C {devices/lab_pin.sym} 15330 4270 0 1 {name=l2296 lab=_0406_}
C {devices/lab_pin.sym} 15770 4250 0 0 {name=l2297 lab=u_rxf_mem_2__3_}
C {devices/lab_pin.sym} 15770 4290 0 0 {name=l2298 lab=u_rxf_mem_3__3_}
C {devices/lab_pin.sym} 15770 4330 1 0 {name=l2299 lab=net78}
C {devices/lab_pin.sym} 15850 4270 0 1 {name=l2300 lab=_0411_}
C {devices/lab_pin.sym} 16290 4250 0 0 {name=l2301 lab=u_rxf_mem_2__4_}
C {devices/lab_pin.sym} 16290 4290 0 0 {name=l2302 lab=u_rxf_mem_3__4_}
C {devices/lab_pin.sym} 16290 4330 1 0 {name=l2303 lab=u_rxf_rptr_0_}
C {devices/lab_pin.sym} 16370 4270 0 1 {name=l2304 lab=_0416_}
C {devices/lab_pin.sym} 16810 4250 0 0 {name=l2305 lab=u_rxf_mem_2__5_}
C {devices/lab_pin.sym} 16810 4290 0 0 {name=l2306 lab=u_rxf_mem_3__5_}
C {devices/lab_pin.sym} 16810 4330 1 0 {name=l2307 lab=net79}
C {devices/lab_pin.sym} 16890 4270 0 1 {name=l2308 lab=_0421_}
C {devices/lab_pin.sym} 17330 4250 0 0 {name=l2309 lab=u_rxf_mem_2__6_}
C {devices/lab_pin.sym} 17330 4290 0 0 {name=l2310 lab=u_rxf_mem_3__6_}
C {devices/lab_pin.sym} 17330 4330 1 0 {name=l2311 lab=net79}
C {devices/lab_pin.sym} 17410 4270 0 1 {name=l2312 lab=_0426_}
C {devices/lab_pin.sym} 170 4550 0 0 {name=l2313 lab=u_rxf_mem_2__7_}
C {devices/lab_pin.sym} 170 4590 0 0 {name=l2314 lab=u_rxf_mem_3__7_}
C {devices/lab_pin.sym} 170 4630 1 0 {name=l2315 lab=net80}
C {devices/lab_pin.sym} 250 4570 0 1 {name=l2316 lab=_0431_}
C {devices/lab_pin.sym} 690 4550 0 0 {name=l2317 lab=net114}
C {devices/lab_pin.sym} 690 4590 0 0 {name=l2318 lab=net29}
C {devices/lab_pin.sym} 690 4630 1 0 {name=l2319 lab=_0437_}
C {devices/lab_pin.sym} 770 4570 0 1 {name=l2320 lab=_0025_}
C {devices/lab_pin.sym} 1210 4550 0 0 {name=l2321 lab=net134}
C {devices/lab_pin.sym} 1210 4590 0 0 {name=l2322 lab=net30}
C {devices/lab_pin.sym} 1210 4630 1 0 {name=l2323 lab=_0437_}
C {devices/lab_pin.sym} 1290 4570 0 1 {name=l2324 lab=_0026_}
C {devices/lab_pin.sym} 1730 4550 0 0 {name=l2325 lab=net183}
C {devices/lab_pin.sym} 1730 4590 0 0 {name=l2326 lab=net31}
C {devices/lab_pin.sym} 1730 4630 1 0 {name=l2327 lab=_0437_}
C {devices/lab_pin.sym} 1810 4570 0 1 {name=l2328 lab=_0027_}
C {devices/lab_pin.sym} 2250 4550 0 0 {name=l2329 lab=net207}
C {devices/lab_pin.sym} 2250 4590 0 0 {name=l2330 lab=net32}
C {devices/lab_pin.sym} 2250 4630 1 0 {name=l2331 lab=_0437_}
C {devices/lab_pin.sym} 2330 4570 0 1 {name=l2332 lab=_0028_}
C {devices/lab_pin.sym} 2770 4550 0 0 {name=l2333 lab=net259}
C {devices/lab_pin.sym} 2770 4590 0 0 {name=l2334 lab=net25}
C {devices/lab_pin.sym} 2770 4630 1 0 {name=l2335 lab=_0439_}
C {devices/lab_pin.sym} 2850 4570 0 1 {name=l2336 lab=_0029_}
C {devices/lab_pin.sym} 3290 4550 0 0 {name=l2337 lab=net115}
C {devices/lab_pin.sym} 3290 4590 0 0 {name=l2338 lab=net26}
C {devices/lab_pin.sym} 3290 4630 1 0 {name=l2339 lab=_0439_}
C {devices/lab_pin.sym} 3370 4570 0 1 {name=l2340 lab=_0030_}
C {devices/lab_pin.sym} 3810 4550 0 0 {name=l2341 lab=net110}
C {devices/lab_pin.sym} 3810 4590 0 0 {name=l2342 lab=net27}
C {devices/lab_pin.sym} 3810 4630 1 0 {name=l2343 lab=_0439_}
C {devices/lab_pin.sym} 3890 4570 0 1 {name=l2344 lab=_0031_}
C {devices/lab_pin.sym} 4330 4550 0 0 {name=l2345 lab=net167}
C {devices/lab_pin.sym} 4330 4590 0 0 {name=l2346 lab=net28}
C {devices/lab_pin.sym} 4330 4630 1 0 {name=l2347 lab=_0439_}
C {devices/lab_pin.sym} 4410 4570 0 1 {name=l2348 lab=_0032_}
C {devices/lab_pin.sym} 4850 4550 0 0 {name=l2349 lab=net237}
C {devices/lab_pin.sym} 4850 4590 0 0 {name=l2350 lab=net29}
C {devices/lab_pin.sym} 4850 4630 1 0 {name=l2351 lab=_0439_}
C {devices/lab_pin.sym} 4930 4570 0 1 {name=l2352 lab=_0033_}
C {devices/lab_pin.sym} 5370 4550 0 0 {name=l2353 lab=net112}
C {devices/lab_pin.sym} 5370 4590 0 0 {name=l2354 lab=net30}
C {devices/lab_pin.sym} 5370 4630 1 0 {name=l2355 lab=_0439_}
C {devices/lab_pin.sym} 5450 4570 0 1 {name=l2356 lab=_0034_}
C {devices/lab_pin.sym} 5890 4550 0 0 {name=l2357 lab=net288}
C {devices/lab_pin.sym} 5890 4590 0 0 {name=l2358 lab=net31}
C {devices/lab_pin.sym} 5890 4630 1 0 {name=l2359 lab=_0439_}
C {devices/lab_pin.sym} 5970 4570 0 1 {name=l2360 lab=_0035_}
C {devices/lab_pin.sym} 6410 4550 0 0 {name=l2361 lab=net117}
C {devices/lab_pin.sym} 6410 4590 0 0 {name=l2362 lab=net32}
C {devices/lab_pin.sym} 6410 4630 1 0 {name=l2363 lab=_0439_}
C {devices/lab_pin.sym} 6490 4570 0 1 {name=l2364 lab=_0036_}
C {devices/lab_pin.sym} 6930 4550 0 0 {name=l2365 lab=net113}
C {devices/lab_pin.sym} 6930 4590 0 0 {name=l2366 lab=net25}
C {devices/lab_pin.sym} 6930 4630 1 0 {name=l2367 lab=_0440_}
C {devices/lab_pin.sym} 7010 4570 0 1 {name=l2368 lab=_0037_}
C {devices/lab_pin.sym} 7450 4550 0 0 {name=l2369 lab=net162}
C {devices/lab_pin.sym} 7450 4590 0 0 {name=l2370 lab=net26}
C {devices/lab_pin.sym} 7450 4630 1 0 {name=l2371 lab=_0440_}
C {devices/lab_pin.sym} 7530 4570 0 1 {name=l2372 lab=_0038_}
C {devices/lab_pin.sym} 7970 4550 0 0 {name=l2373 lab=net250}
C {devices/lab_pin.sym} 7970 4590 0 0 {name=l2374 lab=net27}
C {devices/lab_pin.sym} 7970 4630 1 0 {name=l2375 lab=_0440_}
C {devices/lab_pin.sym} 8050 4570 0 1 {name=l2376 lab=_0039_}
C {devices/lab_pin.sym} 8490 4550 0 0 {name=l2377 lab=net191}
C {devices/lab_pin.sym} 8490 4590 0 0 {name=l2378 lab=net28}
C {devices/lab_pin.sym} 8490 4630 1 0 {name=l2379 lab=_0440_}
C {devices/lab_pin.sym} 8570 4570 0 1 {name=l2380 lab=_0040_}
C {devices/lab_pin.sym} 9010 4550 0 0 {name=l2381 lab=net184}
C {devices/lab_pin.sym} 9010 4590 0 0 {name=l2382 lab=net29}
C {devices/lab_pin.sym} 9010 4630 1 0 {name=l2383 lab=_0440_}
C {devices/lab_pin.sym} 9090 4570 0 1 {name=l2384 lab=_0041_}
C {devices/lab_pin.sym} 9530 4550 0 0 {name=l2385 lab=net275}
C {devices/lab_pin.sym} 9530 4590 0 0 {name=l2386 lab=net30}
C {devices/lab_pin.sym} 9530 4630 1 0 {name=l2387 lab=_0440_}
C {devices/lab_pin.sym} 9610 4570 0 1 {name=l2388 lab=_0042_}
C {devices/lab_pin.sym} 10050 4550 0 0 {name=l2389 lab=net287}
C {devices/lab_pin.sym} 10050 4590 0 0 {name=l2390 lab=net31}
C {devices/lab_pin.sym} 10050 4630 1 0 {name=l2391 lab=_0440_}
C {devices/lab_pin.sym} 10130 4570 0 1 {name=l2392 lab=_0043_}
C {devices/lab_pin.sym} 10570 4550 0 0 {name=l2393 lab=net156}
C {devices/lab_pin.sym} 10570 4590 0 0 {name=l2394 lab=net32}
C {devices/lab_pin.sym} 10570 4630 1 0 {name=l2395 lab=_0440_}
C {devices/lab_pin.sym} 10650 4570 0 1 {name=l2396 lab=_0044_}
C {devices/lab_pin.sym} 11090 4550 0 0 {name=l2397 lab=net132}
C {devices/lab_pin.sym} 11090 4590 0 0 {name=l2398 lab=net25}
C {devices/lab_pin.sym} 11090 4630 1 0 {name=l2399 lab=_0441_}
C {devices/lab_pin.sym} 11170 4570 0 1 {name=l2400 lab=_0045_}
C {devices/lab_pin.sym} 11610 4550 0 0 {name=l2401 lab=net195}
C {devices/lab_pin.sym} 11610 4590 0 0 {name=l2402 lab=net26}
C {devices/lab_pin.sym} 11610 4630 1 0 {name=l2403 lab=_0441_}
C {devices/lab_pin.sym} 11690 4570 0 1 {name=l2404 lab=_0046_}
C {devices/lab_pin.sym} 12130 4550 0 0 {name=l2405 lab=net214}
C {devices/lab_pin.sym} 12130 4590 0 0 {name=l2406 lab=net27}
C {devices/lab_pin.sym} 12130 4630 1 0 {name=l2407 lab=_0441_}
C {devices/lab_pin.sym} 12210 4570 0 1 {name=l2408 lab=_0047_}
C {devices/lab_pin.sym} 12650 4550 0 0 {name=l2409 lab=net271}
C {devices/lab_pin.sym} 12650 4590 0 0 {name=l2410 lab=net28}
C {devices/lab_pin.sym} 12650 4630 1 0 {name=l2411 lab=_0441_}
C {devices/lab_pin.sym} 12730 4570 0 1 {name=l2412 lab=_0048_}
C {devices/lab_pin.sym} 13170 4550 0 0 {name=l2413 lab=net103}
C {devices/lab_pin.sym} 13170 4590 0 0 {name=l2414 lab=net29}
C {devices/lab_pin.sym} 13170 4630 1 0 {name=l2415 lab=_0441_}
C {devices/lab_pin.sym} 13250 4570 0 1 {name=l2416 lab=_0049_}
C {devices/lab_pin.sym} 13690 4550 0 0 {name=l2417 lab=net105}
C {devices/lab_pin.sym} 13690 4590 0 0 {name=l2418 lab=net30}
C {devices/lab_pin.sym} 13690 4630 1 0 {name=l2419 lab=_0441_}
C {devices/lab_pin.sym} 13770 4570 0 1 {name=l2420 lab=_0050_}
C {devices/lab_pin.sym} 14210 4550 0 0 {name=l2421 lab=net280}
C {devices/lab_pin.sym} 14210 4590 0 0 {name=l2422 lab=net31}
C {devices/lab_pin.sym} 14210 4630 1 0 {name=l2423 lab=_0441_}
C {devices/lab_pin.sym} 14290 4570 0 1 {name=l2424 lab=_0051_}
C {devices/lab_pin.sym} 14730 4550 0 0 {name=l2425 lab=net261}
C {devices/lab_pin.sym} 14730 4590 0 0 {name=l2426 lab=net32}
C {devices/lab_pin.sym} 14730 4630 1 0 {name=l2427 lab=_0441_}
C {devices/lab_pin.sym} 14810 4570 0 1 {name=l2428 lab=_0052_}
C {devices/lab_pin.sym} 15250 4550 0 0 {name=l2429 lab=net25}
C {devices/lab_pin.sym} 15250 4590 0 0 {name=l2430 lab=net244}
C {devices/lab_pin.sym} 15250 4630 1 0 {name=l2431 lab=_0442_}
C {devices/lab_pin.sym} 15330 4570 0 1 {name=l2432 lab=_0053_}
C {devices/lab_pin.sym} 15770 4550 0 0 {name=l2433 lab=net26}
C {devices/lab_pin.sym} 15770 4590 0 0 {name=l2434 lab=net192}
C {devices/lab_pin.sym} 15770 4630 1 0 {name=l2435 lab=_0442_}
C {devices/lab_pin.sym} 15850 4570 0 1 {name=l2436 lab=_0054_}
C {devices/lab_pin.sym} 16290 4550 0 0 {name=l2437 lab=net27}
C {devices/lab_pin.sym} 16290 4590 0 0 {name=l2438 lab=net256}
C {devices/lab_pin.sym} 16290 4630 1 0 {name=l2439 lab=_0442_}
C {devices/lab_pin.sym} 16370 4570 0 1 {name=l2440 lab=_0055_}
C {devices/lab_pin.sym} 16810 4550 0 0 {name=l2441 lab=net28}
C {devices/lab_pin.sym} 16810 4590 0 0 {name=l2442 lab=net282}
C {devices/lab_pin.sym} 16810 4630 1 0 {name=l2443 lab=_0442_}
C {devices/lab_pin.sym} 16890 4570 0 1 {name=l2444 lab=_0056_}
C {devices/lab_pin.sym} 17330 4550 0 0 {name=l2445 lab=net29}
C {devices/lab_pin.sym} 17330 4590 0 0 {name=l2446 lab=net175}
C {devices/lab_pin.sym} 17330 4630 1 0 {name=l2447 lab=_0442_}
C {devices/lab_pin.sym} 17410 4570 0 1 {name=l2448 lab=_0057_}
C {devices/lab_pin.sym} 170 4850 0 0 {name=l2449 lab=net30}
C {devices/lab_pin.sym} 170 4890 0 0 {name=l2450 lab=net198}
C {devices/lab_pin.sym} 170 4930 1 0 {name=l2451 lab=_0442_}
C {devices/lab_pin.sym} 250 4870 0 1 {name=l2452 lab=_0058_}
C {devices/lab_pin.sym} 690 4850 0 0 {name=l2453 lab=net31}
C {devices/lab_pin.sym} 690 4890 0 0 {name=l2454 lab=net260}
C {devices/lab_pin.sym} 690 4930 1 0 {name=l2455 lab=_0442_}
C {devices/lab_pin.sym} 770 4870 0 1 {name=l2456 lab=_0059_}
C {devices/lab_pin.sym} 1210 4850 0 0 {name=l2457 lab=net32}
C {devices/lab_pin.sym} 1210 4890 0 0 {name=l2458 lab=net283}
C {devices/lab_pin.sym} 1210 4930 1 0 {name=l2459 lab=_0442_}
C {devices/lab_pin.sym} 1290 4870 0 1 {name=l2460 lab=_0060_}
C {devices/lab_pin.sym} 1730 4850 0 0 {name=l2461 lab=_0444_}
C {devices/lab_pin.sym} 1730 4890 0 0 {name=l2462 lab=rx_push}
C {devices/lab_pin.sym} 1730 4930 1 0 {name=l2463 lab=_0443_}
C {devices/lab_pin.sym} 1810 4870 0 1 {name=l2464 lab=_0446_}
C {devices/lab_pin.sym} 2250 4850 0 0 {name=l2465 lab=_0445_}
C {devices/lab_pin.sym} 2250 4890 0 0 {name=l2466 lab=_0456_}
C {devices/lab_pin.sym} 2250 4930 1 0 {name=l2467 lab=_0453_}
C {devices/lab_pin.sym} 2330 4870 0 1 {name=l2468 lab=_0457_}
C {devices/lab_pin.sym} 2770 4850 0 0 {name=l2469 lab=u_txf_count_1_}
C {devices/lab_pin.sym} 2770 4890 0 0 {name=l2470 lab=_0472_}
C {devices/lab_pin.sym} 2770 4930 1 0 {name=l2471 lab=_0470_}
C {devices/lab_pin.sym} 2850 4870 0 1 {name=l2472 lab=_0072_}
C {devices/lab_pin.sym} 3290 4850 0 0 {name=l2473 lab=_0474_}
C {devices/lab_pin.sym} 3290 4890 0 0 {name=l2474 lab=_0473_}
C {devices/lab_pin.sym} 3290 4930 1 0 {name=l2475 lab=u_txf_count_2_}
C {devices/lab_pin.sym} 3370 4870 0 1 {name=l2476 lab=_0476_}
C {devices/lab_pin.sym} 3810 4850 0 0 {name=l2477 lab=_0486_}
C {devices/lab_pin.sym} 3810 4890 0 0 {name=l2478 lab=_0485_}
C {devices/lab_pin.sym} 3810 4930 1 0 {name=l2479 lab=rx_scnt_0_}
C {devices/lab_pin.sym} 3890 4870 0 1 {name=l2480 lab=_0081_}
C {devices/lab_pin.sym} 4330 4850 0 0 {name=l2481 lab=_0494_}
C {devices/lab_pin.sym} 4330 4890 0 0 {name=l2482 lab=_0493_}
C {devices/lab_pin.sym} 4330 4930 1 0 {name=l2483 lab=net317}
C {devices/lab_pin.sym} 4410 4870 0 1 {name=l2484 lab=_0085_}
C {devices/lab_pin.sym} 4850 4850 0 0 {name=l2485 lab=net335}
C {devices/lab_pin.sym} 4850 4890 0 0 {name=l2486 lab=rx_byte_1_}
C {devices/lab_pin.sym} 4850 4930 1 0 {name=l2487 lab=_0499_}
C {devices/lab_pin.sym} 4930 4870 0 1 {name=l2488 lab=_0088_}
C {devices/lab_pin.sym} 5370 4850 0 0 {name=l2489 lab=rx_byte_1_}
C {devices/lab_pin.sym} 5370 4890 0 0 {name=l2490 lab=net325}
C {devices/lab_pin.sym} 5370 4930 1 0 {name=l2491 lab=_0499_}
C {devices/lab_pin.sym} 5450 4870 0 1 {name=l2492 lab=_0089_}
C {devices/lab_pin.sym} 5890 4850 0 0 {name=l2493 lab=net341}
C {devices/lab_pin.sym} 5890 4890 0 0 {name=l2494 lab=rx_byte_3_}
C {devices/lab_pin.sym} 5890 4930 1 0 {name=l2495 lab=_0499_}
C {devices/lab_pin.sym} 5970 4870 0 1 {name=l2496 lab=_0090_}
C {devices/lab_pin.sym} 6410 4850 0 0 {name=l2497 lab=rx_byte_3_}
C {devices/lab_pin.sym} 6410 4890 0 0 {name=l2498 lab=net318}
C {devices/lab_pin.sym} 6410 4930 1 0 {name=l2499 lab=_0499_}
C {devices/lab_pin.sym} 6490 4870 0 1 {name=l2500 lab=_0091_}
C {devices/lab_pin.sym} 6930 4850 0 0 {name=l2501 lab=net342}
C {devices/lab_pin.sym} 6930 4890 0 0 {name=l2502 lab=net332}
C {devices/lab_pin.sym} 6930 4930 1 0 {name=l2503 lab=_0499_}
C {devices/lab_pin.sym} 7010 4870 0 1 {name=l2504 lab=_0092_}
C {devices/lab_pin.sym} 7450 4850 0 0 {name=l2505 lab=rx_byte_5_}
C {devices/lab_pin.sym} 7450 4890 0 0 {name=l2506 lab=rx_byte_6_}
C {devices/lab_pin.sym} 7450 4930 1 0 {name=l2507 lab=_0499_}
C {devices/lab_pin.sym} 7530 4870 0 1 {name=l2508 lab=_0093_}
C {devices/lab_pin.sym} 7970 4850 0 0 {name=l2509 lab=rx_byte_6_}
C {devices/lab_pin.sym} 7970 4890 0 0 {name=l2510 lab=net333}
C {devices/lab_pin.sym} 7970 4930 1 0 {name=l2511 lab=_0499_}
C {devices/lab_pin.sym} 8050 4870 0 1 {name=l2512 lab=_0094_}
C {devices/lab_pin.sym} 8490 4850 0 0 {name=l2513 lab=rx_byte_7_}
C {devices/lab_pin.sym} 8490 4890 0 0 {name=l2514 lab=rxd_q_1_}
C {devices/lab_pin.sym} 8490 4930 1 0 {name=l2515 lab=_0499_}
C {devices/lab_pin.sym} 8570 4870 0 1 {name=l2516 lab=_0095_}
C {devices/lab_pin.sym} 9010 4850 0 0 {name=l2517 lab=_0530_}
C {devices/lab_pin.sym} 9010 4890 0 0 {name=l2518 lab=_0529_}
C {devices/lab_pin.sym} 9010 4930 1 0 {name=l2519 lab=net316}
C {devices/lab_pin.sym} 9090 4870 0 1 {name=l2520 lab=_0109_}
C {devices/lab_pin.sym} 9530 4850 0 0 {name=l2521 lab=_0533_}
C {devices/lab_pin.sym} 9530 4890 0 0 {name=l2522 lab=net52}
C {devices/lab_pin.sym} 9530 4930 1 0 {name=l2523 lab=net323}
C {devices/lab_pin.sym} 9610 4870 0 1 {name=l2524 lab=_0112_}
C {devices/lab_pin.sym} 10050 4850 0 0 {name=l2525 lab=tx_sr_0_}
C {devices/lab_pin.sym} 10050 4890 0 0 {name=l2526 lab=_0547_}
C {devices/lab_pin.sym} 10050 4930 1 0 {name=l2527 lab=_0546_}
C {devices/lab_pin.sym} 10130 4870 0 1 {name=l2528 lab=_0120_}
C {devices/lab_pin.sym} 10570 4850 0 0 {name=l2529 lab=u_txf_mem_2__0_}
C {devices/lab_pin.sym} 10570 4890 0 0 {name=l2530 lab=u_txf_mem_3__0_}
C {devices/lab_pin.sym} 10570 4930 1 0 {name=l2531 lab=net72}
C {devices/lab_pin.sym} 10650 4870 0 1 {name=l2532 lab=_0548_}
C {devices/lab_pin.sym} 11090 4850 0 0 {name=l2533 lab=u_txf_mem_0__0_}
C {devices/lab_pin.sym} 11090 4890 0 0 {name=l2534 lab=u_txf_mem_1__0_}
C {devices/lab_pin.sym} 11090 4930 1 0 {name=l2535 lab=net72}
C {devices/lab_pin.sym} 11170 4870 0 1 {name=l2536 lab=_0549_}
C {devices/lab_pin.sym} 11610 4850 0 0 {name=l2537 lab=u_txf_mem_4__0_}
C {devices/lab_pin.sym} 11610 4890 0 0 {name=l2538 lab=u_txf_mem_5__0_}
C {devices/lab_pin.sym} 11610 4930 1 0 {name=l2539 lab=net72}
C {devices/lab_pin.sym} 11690 4870 0 1 {name=l2540 lab=_0550_}
C {devices/lab_pin.sym} 12130 4850 0 0 {name=l2541 lab=u_txf_mem_6__0_}
C {devices/lab_pin.sym} 12130 4890 0 0 {name=l2542 lab=u_txf_mem_7__0_}
C {devices/lab_pin.sym} 12130 4930 1 0 {name=l2543 lab=net72}
C {devices/lab_pin.sym} 12210 4870 0 1 {name=l2544 lab=_0551_}
C {devices/lab_pin.sym} 12650 4850 0 0 {name=l2545 lab=_0552_}
C {devices/lab_pin.sym} 12650 4890 0 0 {name=l2546 lab=tx_sr_2_}
C {devices/lab_pin.sym} 12650 4930 1 0 {name=l2547 lab=net68}
C {devices/lab_pin.sym} 12730 4870 0 1 {name=l2548 lab=_0553_}
C {devices/lab_pin.sym} 13170 4850 0 0 {name=l2549 lab=tx_sr_1_}
C {devices/lab_pin.sym} 13170 4890 0 0 {name=l2550 lab=_0553_}
C {devices/lab_pin.sym} 13170 4930 1 0 {name=l2551 lab=_0546_}
C {devices/lab_pin.sym} 13250 4870 0 1 {name=l2552 lab=_0121_}
C {devices/lab_pin.sym} 13690 4850 0 0 {name=l2553 lab=u_txf_mem_6__1_}
C {devices/lab_pin.sym} 13690 4890 0 0 {name=l2554 lab=u_txf_mem_7__1_}
C {devices/lab_pin.sym} 13690 4930 1 0 {name=l2555 lab=net70}
C {devices/lab_pin.sym} 13770 4870 0 1 {name=l2556 lab=_0554_}
C {devices/lab_pin.sym} 14210 4850 0 0 {name=l2557 lab=u_txf_mem_4__1_}
C {devices/lab_pin.sym} 14210 4890 0 0 {name=l2558 lab=u_txf_mem_5__1_}
C {devices/lab_pin.sym} 14210 4930 1 0 {name=l2559 lab=net70}
C {devices/lab_pin.sym} 14290 4870 0 1 {name=l2560 lab=_0555_}
C {devices/lab_pin.sym} 14730 4850 0 0 {name=l2561 lab=u_txf_mem_2__1_}
C {devices/lab_pin.sym} 14730 4890 0 0 {name=l2562 lab=u_txf_mem_3__1_}
C {devices/lab_pin.sym} 14730 4930 1 0 {name=l2563 lab=net70}
C {devices/lab_pin.sym} 14810 4870 0 1 {name=l2564 lab=_0556_}
C {devices/lab_pin.sym} 15250 4850 0 0 {name=l2565 lab=u_txf_mem_0__1_}
C {devices/lab_pin.sym} 15250 4890 0 0 {name=l2566 lab=u_txf_mem_1__1_}
C {devices/lab_pin.sym} 15250 4930 1 0 {name=l2567 lab=net70}
C {devices/lab_pin.sym} 15330 4870 0 1 {name=l2568 lab=_0557_}
C {devices/lab_pin.sym} 15770 4850 0 0 {name=l2569 lab=_0558_}
C {devices/lab_pin.sym} 15770 4890 0 0 {name=l2570 lab=tx_sr_3_}
C {devices/lab_pin.sym} 15770 4930 1 0 {name=l2571 lab=net68}
C {devices/lab_pin.sym} 15850 4870 0 1 {name=l2572 lab=_0559_}
C {devices/lab_pin.sym} 16290 4850 0 0 {name=l2573 lab=tx_sr_2_}
C {devices/lab_pin.sym} 16290 4890 0 0 {name=l2574 lab=_0559_}
C {devices/lab_pin.sym} 16290 4930 1 0 {name=l2575 lab=_0546_}
C {devices/lab_pin.sym} 16370 4870 0 1 {name=l2576 lab=_0122_}
C {devices/lab_pin.sym} 16810 4850 0 0 {name=l2577 lab=u_txf_mem_6__2_}
C {devices/lab_pin.sym} 16810 4890 0 0 {name=l2578 lab=u_txf_mem_7__2_}
C {devices/lab_pin.sym} 16810 4930 1 0 {name=l2579 lab=net70}
C {devices/lab_pin.sym} 16890 4870 0 1 {name=l2580 lab=_0560_}
C {devices/lab_pin.sym} 17330 4850 0 0 {name=l2581 lab=u_txf_mem_4__2_}
C {devices/lab_pin.sym} 17330 4890 0 0 {name=l2582 lab=u_txf_mem_5__2_}
C {devices/lab_pin.sym} 17330 4930 1 0 {name=l2583 lab=net70}
C {devices/lab_pin.sym} 17410 4870 0 1 {name=l2584 lab=_0561_}
C {devices/lab_pin.sym} 170 5150 0 0 {name=l2585 lab=u_txf_mem_2__2_}
C {devices/lab_pin.sym} 170 5190 0 0 {name=l2586 lab=u_txf_mem_3__2_}
C {devices/lab_pin.sym} 170 5230 1 0 {name=l2587 lab=net70}
C {devices/lab_pin.sym} 250 5170 0 1 {name=l2588 lab=_0562_}
C {devices/lab_pin.sym} 690 5150 0 0 {name=l2589 lab=u_txf_mem_0__2_}
C {devices/lab_pin.sym} 690 5190 0 0 {name=l2590 lab=u_txf_mem_1__2_}
C {devices/lab_pin.sym} 690 5230 1 0 {name=l2591 lab=net70}
C {devices/lab_pin.sym} 770 5170 0 1 {name=l2592 lab=_0563_}
C {devices/lab_pin.sym} 1210 5150 0 0 {name=l2593 lab=_0564_}
C {devices/lab_pin.sym} 1210 5190 0 0 {name=l2594 lab=tx_sr_4_}
C {devices/lab_pin.sym} 1210 5230 1 0 {name=l2595 lab=net68}
C {devices/lab_pin.sym} 1290 5170 0 1 {name=l2596 lab=_0565_}
C {devices/lab_pin.sym} 1730 5150 0 0 {name=l2597 lab=tx_sr_3_}
C {devices/lab_pin.sym} 1730 5190 0 0 {name=l2598 lab=_0565_}
C {devices/lab_pin.sym} 1730 5230 1 0 {name=l2599 lab=net49}
C {devices/lab_pin.sym} 1810 5170 0 1 {name=l2600 lab=_0123_}
C {devices/lab_pin.sym} 2250 5150 0 0 {name=l2601 lab=u_txf_mem_2__3_}
C {devices/lab_pin.sym} 2250 5190 0 0 {name=l2602 lab=u_txf_mem_3__3_}
C {devices/lab_pin.sym} 2250 5230 1 0 {name=l2603 lab=net72}
C {devices/lab_pin.sym} 2330 5170 0 1 {name=l2604 lab=_0566_}
C {devices/lab_pin.sym} 2770 5150 0 0 {name=l2605 lab=u_txf_mem_0__3_}
C {devices/lab_pin.sym} 2770 5190 0 0 {name=l2606 lab=u_txf_mem_1__3_}
C {devices/lab_pin.sym} 2770 5230 1 0 {name=l2607 lab=net72}
C {devices/lab_pin.sym} 2850 5170 0 1 {name=l2608 lab=_0567_}
C {devices/lab_pin.sym} 3290 5150 0 0 {name=l2609 lab=u_txf_mem_4__3_}
C {devices/lab_pin.sym} 3290 5190 0 0 {name=l2610 lab=u_txf_mem_5__3_}
C {devices/lab_pin.sym} 3290 5230 1 0 {name=l2611 lab=net73}
C {devices/lab_pin.sym} 3370 5170 0 1 {name=l2612 lab=_0568_}
C {devices/lab_pin.sym} 3810 5150 0 0 {name=l2613 lab=u_txf_mem_6__3_}
C {devices/lab_pin.sym} 3810 5190 0 0 {name=l2614 lab=u_txf_mem_7__3_}
C {devices/lab_pin.sym} 3810 5230 1 0 {name=l2615 lab=net72}
C {devices/lab_pin.sym} 3890 5170 0 1 {name=l2616 lab=_0569_}
C {devices/lab_pin.sym} 4330 5150 0 0 {name=l2617 lab=_0570_}
C {devices/lab_pin.sym} 4330 5190 0 0 {name=l2618 lab=tx_sr_5_}
C {devices/lab_pin.sym} 4330 5230 1 0 {name=l2619 lab=net68}
C {devices/lab_pin.sym} 4410 5170 0 1 {name=l2620 lab=_0571_}
C {devices/lab_pin.sym} 4850 5150 0 0 {name=l2621 lab=tx_sr_4_}
C {devices/lab_pin.sym} 4850 5190 0 0 {name=l2622 lab=_0571_}
C {devices/lab_pin.sym} 4850 5230 1 0 {name=l2623 lab=net49}
C {devices/lab_pin.sym} 4930 5170 0 1 {name=l2624 lab=_0124_}
C {devices/lab_pin.sym} 5370 5150 0 0 {name=l2625 lab=u_txf_mem_2__4_}
C {devices/lab_pin.sym} 5370 5190 0 0 {name=l2626 lab=u_txf_mem_3__4_}
C {devices/lab_pin.sym} 5370 5230 1 0 {name=l2627 lab=net73}
C {devices/lab_pin.sym} 5450 5170 0 1 {name=l2628 lab=_0572_}
C {devices/lab_pin.sym} 5890 5150 0 0 {name=l2629 lab=u_txf_mem_0__4_}
C {devices/lab_pin.sym} 5890 5190 0 0 {name=l2630 lab=u_txf_mem_1__4_}
C {devices/lab_pin.sym} 5890 5230 1 0 {name=l2631 lab=net73}
C {devices/lab_pin.sym} 5970 5170 0 1 {name=l2632 lab=_0573_}
C {devices/lab_pin.sym} 6410 5150 0 0 {name=l2633 lab=u_txf_mem_4__4_}
C {devices/lab_pin.sym} 6410 5190 0 0 {name=l2634 lab=u_txf_mem_5__4_}
C {devices/lab_pin.sym} 6410 5230 1 0 {name=l2635 lab=net73}
C {devices/lab_pin.sym} 6490 5170 0 1 {name=l2636 lab=_0574_}
C {devices/lab_pin.sym} 6930 5150 0 0 {name=l2637 lab=u_txf_mem_6__4_}
C {devices/lab_pin.sym} 6930 5190 0 0 {name=l2638 lab=u_txf_mem_7__4_}
C {devices/lab_pin.sym} 6930 5230 1 0 {name=l2639 lab=net73}
C {devices/lab_pin.sym} 7010 5170 0 1 {name=l2640 lab=_0575_}
C {devices/lab_pin.sym} 7450 5150 0 0 {name=l2641 lab=_0576_}
C {devices/lab_pin.sym} 7450 5190 0 0 {name=l2642 lab=tx_sr_6_}
C {devices/lab_pin.sym} 7450 5230 1 0 {name=l2643 lab=net68}
C {devices/lab_pin.sym} 7530 5170 0 1 {name=l2644 lab=_0577_}
C {devices/lab_pin.sym} 7970 5150 0 0 {name=l2645 lab=tx_sr_5_}
C {devices/lab_pin.sym} 7970 5190 0 0 {name=l2646 lab=_0577_}
C {devices/lab_pin.sym} 7970 5230 1 0 {name=l2647 lab=net49}
C {devices/lab_pin.sym} 8050 5170 0 1 {name=l2648 lab=_0125_}
C {devices/lab_pin.sym} 8490 5150 0 0 {name=l2649 lab=u_txf_mem_6__5_}
C {devices/lab_pin.sym} 8490 5190 0 0 {name=l2650 lab=u_txf_mem_7__5_}
C {devices/lab_pin.sym} 8490 5230 1 0 {name=l2651 lab=net70}
C {devices/lab_pin.sym} 8570 5170 0 1 {name=l2652 lab=_0578_}
C {devices/lab_pin.sym} 9010 5150 0 0 {name=l2653 lab=u_txf_mem_4__5_}
C {devices/lab_pin.sym} 9010 5190 0 0 {name=l2654 lab=u_txf_mem_5__5_}
C {devices/lab_pin.sym} 9010 5230 1 0 {name=l2655 lab=net70}
C {devices/lab_pin.sym} 9090 5170 0 1 {name=l2656 lab=_0579_}
C {devices/lab_pin.sym} 9530 5150 0 0 {name=l2657 lab=u_txf_mem_2__5_}
C {devices/lab_pin.sym} 9530 5190 0 0 {name=l2658 lab=u_txf_mem_3__5_}
C {devices/lab_pin.sym} 9530 5230 1 0 {name=l2659 lab=net71}
C {devices/lab_pin.sym} 9610 5170 0 1 {name=l2660 lab=_0580_}
C {devices/lab_pin.sym} 10050 5150 0 0 {name=l2661 lab=u_txf_mem_0__5_}
C {devices/lab_pin.sym} 10050 5190 0 0 {name=l2662 lab=u_txf_mem_1__5_}
C {devices/lab_pin.sym} 10050 5230 1 0 {name=l2663 lab=net71}
C {devices/lab_pin.sym} 10130 5170 0 1 {name=l2664 lab=_0581_}
C {devices/lab_pin.sym} 10570 5150 0 0 {name=l2665 lab=_0582_}
C {devices/lab_pin.sym} 10570 5190 0 0 {name=l2666 lab=tx_sr_7_}
C {devices/lab_pin.sym} 10570 5230 1 0 {name=l2667 lab=tx_busy}
C {devices/lab_pin.sym} 10650 5170 0 1 {name=l2668 lab=_0583_}
C {devices/lab_pin.sym} 11090 5150 0 0 {name=l2669 lab=tx_sr_6_}
C {devices/lab_pin.sym} 11090 5190 0 0 {name=l2670 lab=_0583_}
C {devices/lab_pin.sym} 11090 5230 1 0 {name=l2671 lab=net49}
C {devices/lab_pin.sym} 11170 5170 0 1 {name=l2672 lab=_0126_}
C {devices/lab_pin.sym} 11610 5150 0 0 {name=l2673 lab=u_txf_mem_6__6_}
C {devices/lab_pin.sym} 11610 5190 0 0 {name=l2674 lab=u_txf_mem_7__6_}
C {devices/lab_pin.sym} 11610 5230 1 0 {name=l2675 lab=net71}
C {devices/lab_pin.sym} 11690 5170 0 1 {name=l2676 lab=_0584_}
C {devices/lab_pin.sym} 12130 5150 0 0 {name=l2677 lab=u_txf_mem_4__6_}
C {devices/lab_pin.sym} 12130 5190 0 0 {name=l2678 lab=u_txf_mem_5__6_}
C {devices/lab_pin.sym} 12130 5230 1 0 {name=l2679 lab=net71}
C {devices/lab_pin.sym} 12210 5170 0 1 {name=l2680 lab=_0585_}
C {devices/lab_pin.sym} 12650 5150 0 0 {name=l2681 lab=u_txf_mem_2__6_}
C {devices/lab_pin.sym} 12650 5190 0 0 {name=l2682 lab=u_txf_mem_3__6_}
C {devices/lab_pin.sym} 12650 5230 1 0 {name=l2683 lab=net71}
C {devices/lab_pin.sym} 12730 5170 0 1 {name=l2684 lab=_0586_}
C {devices/lab_pin.sym} 13170 5150 0 0 {name=l2685 lab=u_txf_mem_0__6_}
C {devices/lab_pin.sym} 13170 5190 0 0 {name=l2686 lab=u_txf_mem_1__6_}
C {devices/lab_pin.sym} 13170 5230 1 0 {name=l2687 lab=net71}
C {devices/lab_pin.sym} 13250 5170 0 1 {name=l2688 lab=_0587_}
C {devices/lab_pin.sym} 13690 5150 0 0 {name=l2689 lab=_0588_}
C {devices/lab_pin.sym} 13690 5190 0 0 {name=l2690 lab=tx_sr_8_}
C {devices/lab_pin.sym} 13690 5230 1 0 {name=l2691 lab=tx_busy}
C {devices/lab_pin.sym} 13770 5170 0 1 {name=l2692 lab=_0589_}
C {devices/lab_pin.sym} 14210 5150 0 0 {name=l2693 lab=tx_sr_7_}
C {devices/lab_pin.sym} 14210 5190 0 0 {name=l2694 lab=_0589_}
C {devices/lab_pin.sym} 14210 5230 1 0 {name=l2695 lab=net49}
C {devices/lab_pin.sym} 14290 5170 0 1 {name=l2696 lab=_0127_}
C {devices/lab_pin.sym} 14730 5150 0 0 {name=l2697 lab=_0591_}
C {devices/lab_pin.sym} 14730 5190 0 0 {name=l2698 lab=_0590_}
C {devices/lab_pin.sym} 14730 5230 1 0 {name=l2699 lab=u_txf_rptr_2_}
C {devices/lab_pin.sym} 14810 5170 0 1 {name=l2700 lab=_0592_}
C {devices/lab_pin.sym} 15250 5150 0 0 {name=l2701 lab=net196}
C {devices/lab_pin.sym} 15250 5190 0 0 {name=l2702 lab=rx_byte_0_}
C {devices/lab_pin.sym} 15250 5230 1 0 {name=l2703 lab=net59}
C {devices/lab_pin.sym} 15330 5170 0 1 {name=l2704 lab=_0129_}
C {devices/lab_pin.sym} 15770 5150 0 0 {name=l2705 lab=net231}
C {devices/lab_pin.sym} 15770 5190 0 0 {name=l2706 lab=rx_byte_1_}
C {devices/lab_pin.sym} 15770 5230 1 0 {name=l2707 lab=net59}
C {devices/lab_pin.sym} 15850 5170 0 1 {name=l2708 lab=_0130_}
C {devices/lab_pin.sym} 16290 5150 0 0 {name=l2709 lab=net148}
C {devices/lab_pin.sym} 16290 5190 0 0 {name=l2710 lab=rx_byte_2_}
C {devices/lab_pin.sym} 16290 5230 1 0 {name=l2711 lab=net59}
C {devices/lab_pin.sym} 16370 5170 0 1 {name=l2712 lab=_0131_}
C {devices/lab_pin.sym} 16810 5150 0 0 {name=l2713 lab=net220}
C {devices/lab_pin.sym} 16810 5190 0 0 {name=l2714 lab=rx_byte_3_}
C {devices/lab_pin.sym} 16810 5230 1 0 {name=l2715 lab=net59}
C {devices/lab_pin.sym} 16890 5170 0 1 {name=l2716 lab=_0132_}
C {devices/lab_pin.sym} 17330 5150 0 0 {name=l2717 lab=net222}
C {devices/lab_pin.sym} 17330 5190 0 0 {name=l2718 lab=rx_byte_4_}
C {devices/lab_pin.sym} 17330 5230 1 0 {name=l2719 lab=net343}
C {devices/lab_pin.sym} 17410 5170 0 1 {name=l2720 lab=_0133_}
C {devices/lab_pin.sym} 170 5450 0 0 {name=l2721 lab=net118}
C {devices/lab_pin.sym} 170 5490 0 0 {name=l2722 lab=rx_byte_5_}
C {devices/lab_pin.sym} 170 5530 1 0 {name=l2723 lab=net343}
C {devices/lab_pin.sym} 250 5470 0 1 {name=l2724 lab=_0134_}
C {devices/lab_pin.sym} 690 5450 0 0 {name=l2725 lab=net245}
C {devices/lab_pin.sym} 690 5490 0 0 {name=l2726 lab=rx_byte_6_}
C {devices/lab_pin.sym} 690 5530 1 0 {name=l2727 lab=net343}
C {devices/lab_pin.sym} 770 5470 0 1 {name=l2728 lab=_0135_}
C {devices/lab_pin.sym} 1210 5450 0 0 {name=l2729 lab=net121}
C {devices/lab_pin.sym} 1210 5490 0 0 {name=l2730 lab=rx_byte_7_}
C {devices/lab_pin.sym} 1210 5530 1 0 {name=l2731 lab=_0594_}
C {devices/lab_pin.sym} 1290 5470 0 1 {name=l2732 lab=_0136_}
C {devices/lab_pin.sym} 1730 5450 0 0 {name=l2733 lab=rx_byte_0_}
C {devices/lab_pin.sym} 1730 5490 0 0 {name=l2734 lab=net137}
C {devices/lab_pin.sym} 1730 5530 1 0 {name=l2735 lab=_0221_}
C {devices/lab_pin.sym} 1810 5470 0 1 {name=l2736 lab=_0137_}
C {devices/lab_pin.sym} 2250 5450 0 0 {name=l2737 lab=rx_byte_1_}
C {devices/lab_pin.sym} 2250 5490 0 0 {name=l2738 lab=net154}
C {devices/lab_pin.sym} 2250 5530 1 0 {name=l2739 lab=_0221_}
C {devices/lab_pin.sym} 2330 5470 0 1 {name=l2740 lab=_0138_}
C {devices/lab_pin.sym} 2770 5450 0 0 {name=l2741 lab=rx_byte_2_}
C {devices/lab_pin.sym} 2770 5490 0 0 {name=l2742 lab=net130}
C {devices/lab_pin.sym} 2770 5530 1 0 {name=l2743 lab=_0221_}
C {devices/lab_pin.sym} 2850 5470 0 1 {name=l2744 lab=_0139_}
C {devices/lab_pin.sym} 3290 5450 0 0 {name=l2745 lab=rx_byte_3_}
C {devices/lab_pin.sym} 3290 5490 0 0 {name=l2746 lab=net135}
C {devices/lab_pin.sym} 3290 5530 1 0 {name=l2747 lab=_0221_}
C {devices/lab_pin.sym} 3370 5470 0 1 {name=l2748 lab=_0140_}
C {devices/lab_pin.sym} 3810 5450 0 0 {name=l2749 lab=rx_byte_4_}
C {devices/lab_pin.sym} 3810 5490 0 0 {name=l2750 lab=net152}
C {devices/lab_pin.sym} 3810 5530 1 0 {name=l2751 lab=_0221_}
C {devices/lab_pin.sym} 3890 5470 0 1 {name=l2752 lab=_0141_}
C {devices/lab_pin.sym} 4330 5450 0 0 {name=l2753 lab=rx_byte_5_}
C {devices/lab_pin.sym} 4330 5490 0 0 {name=l2754 lab=net126}
C {devices/lab_pin.sym} 4330 5530 1 0 {name=l2755 lab=_0221_}
C {devices/lab_pin.sym} 4410 5470 0 1 {name=l2756 lab=_0142_}
C {devices/lab_pin.sym} 4850 5450 0 0 {name=l2757 lab=rx_byte_6_}
C {devices/lab_pin.sym} 4850 5490 0 0 {name=l2758 lab=net123}
C {devices/lab_pin.sym} 4850 5530 1 0 {name=l2759 lab=_0221_}
C {devices/lab_pin.sym} 4930 5470 0 1 {name=l2760 lab=_0143_}
C {devices/lab_pin.sym} 5370 5450 0 0 {name=l2761 lab=rx_byte_7_}
C {devices/lab_pin.sym} 5370 5490 0 0 {name=l2762 lab=net193}
C {devices/lab_pin.sym} 5370 5530 1 0 {name=l2763 lab=_0221_}
C {devices/lab_pin.sym} 5450 5470 0 1 {name=l2764 lab=_0144_}
C {devices/lab_pin.sym} 5890 5450 0 0 {name=l2765 lab=rx_byte_0_}
C {devices/lab_pin.sym} 5890 5490 0 0 {name=l2766 lab=net257}
C {devices/lab_pin.sym} 5890 5530 1 0 {name=l2767 lab=_0222_}
C {devices/lab_pin.sym} 5970 5470 0 1 {name=l2768 lab=_0145_}
C {devices/lab_pin.sym} 6410 5450 0 0 {name=l2769 lab=rx_byte_1_}
C {devices/lab_pin.sym} 6410 5490 0 0 {name=l2770 lab=net208}
C {devices/lab_pin.sym} 6410 5530 1 0 {name=l2771 lab=_0222_}
C {devices/lab_pin.sym} 6490 5470 0 1 {name=l2772 lab=_0146_}
C {devices/lab_pin.sym} 6930 5450 0 0 {name=l2773 lab=rx_byte_2_}
C {devices/lab_pin.sym} 6930 5490 0 0 {name=l2774 lab=net251}
C {devices/lab_pin.sym} 6930 5530 1 0 {name=l2775 lab=_0222_}
C {devices/lab_pin.sym} 7010 5470 0 1 {name=l2776 lab=_0147_}
C {devices/lab_pin.sym} 7450 5450 0 0 {name=l2777 lab=rx_byte_3_}
C {devices/lab_pin.sym} 7450 5490 0 0 {name=l2778 lab=net262}
C {devices/lab_pin.sym} 7450 5530 1 0 {name=l2779 lab=_0222_}
C {devices/lab_pin.sym} 7530 5470 0 1 {name=l2780 lab=_0148_}
C {devices/lab_pin.sym} 7970 5450 0 0 {name=l2781 lab=rx_byte_4_}
C {devices/lab_pin.sym} 7970 5490 0 0 {name=l2782 lab=net205}
C {devices/lab_pin.sym} 7970 5530 1 0 {name=l2783 lab=_0222_}
C {devices/lab_pin.sym} 8050 5470 0 1 {name=l2784 lab=_0149_}
C {devices/lab_pin.sym} 8490 5450 0 0 {name=l2785 lab=rx_byte_5_}
C {devices/lab_pin.sym} 8490 5490 0 0 {name=l2786 lab=net189}
C {devices/lab_pin.sym} 8490 5530 1 0 {name=l2787 lab=_0222_}
C {devices/lab_pin.sym} 8570 5470 0 1 {name=l2788 lab=_0150_}
C {devices/lab_pin.sym} 9010 5450 0 0 {name=l2789 lab=rx_byte_6_}
C {devices/lab_pin.sym} 9010 5490 0 0 {name=l2790 lab=net180}
C {devices/lab_pin.sym} 9010 5530 1 0 {name=l2791 lab=_0222_}
C {devices/lab_pin.sym} 9090 5470 0 1 {name=l2792 lab=_0151_}
C {devices/lab_pin.sym} 9530 5450 0 0 {name=l2793 lab=rx_byte_7_}
C {devices/lab_pin.sym} 9530 5490 0 0 {name=l2794 lab=net176}
C {devices/lab_pin.sym} 9530 5530 1 0 {name=l2795 lab=_0222_}
C {devices/lab_pin.sym} 9610 5470 0 1 {name=l2796 lab=_0152_}
C {devices/lab_pin.sym} 10050 5450 0 0 {name=l2797 lab=rx_byte_0_}
C {devices/lab_pin.sym} 10050 5490 0 0 {name=l2798 lab=net272}
C {devices/lab_pin.sym} 10050 5530 1 0 {name=l2799 lab=_0464_}
C {devices/lab_pin.sym} 10130 5470 0 1 {name=l2800 lab=_0153_}
C {devices/lab_pin.sym} 10570 5450 0 0 {name=l2801 lab=rx_byte_1_}
C {devices/lab_pin.sym} 10570 5490 0 0 {name=l2802 lab=net238}
C {devices/lab_pin.sym} 10570 5530 1 0 {name=l2803 lab=_0464_}
C {devices/lab_pin.sym} 10650 5470 0 1 {name=l2804 lab=_0154_}
C {devices/lab_pin.sym} 11090 5450 0 0 {name=l2805 lab=rx_byte_2_}
C {devices/lab_pin.sym} 11090 5490 0 0 {name=l2806 lab=net210}
C {devices/lab_pin.sym} 11090 5530 1 0 {name=l2807 lab=_0464_}
C {devices/lab_pin.sym} 11170 5470 0 1 {name=l2808 lab=_0155_}
C {devices/lab_pin.sym} 11610 5450 0 0 {name=l2809 lab=rx_byte_3_}
C {devices/lab_pin.sym} 11610 5490 0 0 {name=l2810 lab=net235}
C {devices/lab_pin.sym} 11610 5530 1 0 {name=l2811 lab=_0464_}
C {devices/lab_pin.sym} 11690 5470 0 1 {name=l2812 lab=_0156_}
C {devices/lab_pin.sym} 12130 5450 0 0 {name=l2813 lab=rx_byte_4_}
C {devices/lab_pin.sym} 12130 5490 0 0 {name=l2814 lab=net227}
C {devices/lab_pin.sym} 12130 5530 1 0 {name=l2815 lab=_0464_}
C {devices/lab_pin.sym} 12210 5470 0 1 {name=l2816 lab=_0157_}
C {devices/lab_pin.sym} 12650 5450 0 0 {name=l2817 lab=rx_byte_5_}
C {devices/lab_pin.sym} 12650 5490 0 0 {name=l2818 lab=net128}
C {devices/lab_pin.sym} 12650 5530 1 0 {name=l2819 lab=_0464_}
C {devices/lab_pin.sym} 12730 5470 0 1 {name=l2820 lab=_0158_}
C {devices/lab_pin.sym} 13170 5450 0 0 {name=l2821 lab=rx_byte_6_}
C {devices/lab_pin.sym} 13170 5490 0 0 {name=l2822 lab=net266}
C {devices/lab_pin.sym} 13170 5530 1 0 {name=l2823 lab=_0464_}
C {devices/lab_pin.sym} 13250 5470 0 1 {name=l2824 lab=_0159_}
C {devices/lab_pin.sym} 13690 5450 0 0 {name=l2825 lab=rx_byte_7_}
C {devices/lab_pin.sym} 13690 5490 0 0 {name=l2826 lab=net276}
C {devices/lab_pin.sym} 13690 5530 1 0 {name=l2827 lab=_0464_}
C {devices/lab_pin.sym} 13770 5470 0 1 {name=l2828 lab=_0160_}
C {devices/lab_pin.sym} 14210 5450 0 0 {name=l2829 lab=rx_byte_0_}
C {devices/lab_pin.sym} 14210 5490 0 0 {name=l2830 lab=net225}
C {devices/lab_pin.sym} 14210 5530 1 0 {name=l2831 lab=_0223_}
C {devices/lab_pin.sym} 14290 5470 0 1 {name=l2832 lab=_0161_}
C {devices/lab_pin.sym} 14730 5450 0 0 {name=l2833 lab=rx_byte_1_}
C {devices/lab_pin.sym} 14730 5490 0 0 {name=l2834 lab=net185}
C {devices/lab_pin.sym} 14730 5530 1 0 {name=l2835 lab=_0223_}
C {devices/lab_pin.sym} 14810 5470 0 1 {name=l2836 lab=_0162_}
C {devices/lab_pin.sym} 15250 5450 0 0 {name=l2837 lab=rx_byte_2_}
C {devices/lab_pin.sym} 15250 5490 0 0 {name=l2838 lab=net169}
C {devices/lab_pin.sym} 15250 5530 1 0 {name=l2839 lab=_0223_}
C {devices/lab_pin.sym} 15330 5470 0 1 {name=l2840 lab=_0163_}
C {devices/lab_pin.sym} 15770 5450 0 0 {name=l2841 lab=rx_byte_3_}
C {devices/lab_pin.sym} 15770 5490 0 0 {name=l2842 lab=net187}
C {devices/lab_pin.sym} 15770 5530 1 0 {name=l2843 lab=_0223_}
C {devices/lab_pin.sym} 15850 5470 0 1 {name=l2844 lab=_0164_}
C {devices/lab_pin.sym} 16290 5450 0 0 {name=l2845 lab=net340}
C {devices/lab_pin.sym} 16290 5490 0 0 {name=l2846 lab=net253}
C {devices/lab_pin.sym} 16290 5530 1 0 {name=l2847 lab=_0223_}
C {devices/lab_pin.sym} 16370 5470 0 1 {name=l2848 lab=_0165_}
C {devices/lab_pin.sym} 16810 5450 0 0 {name=l2849 lab=rx_byte_5_}
C {devices/lab_pin.sym} 16810 5490 0 0 {name=l2850 lab=net178}
C {devices/lab_pin.sym} 16810 5530 1 0 {name=l2851 lab=_0223_}
C {devices/lab_pin.sym} 16890 5470 0 1 {name=l2852 lab=_0166_}
C {devices/lab_pin.sym} 17330 5450 0 0 {name=l2853 lab=rx_byte_6_}
C {devices/lab_pin.sym} 17330 5490 0 0 {name=l2854 lab=net164}
C {devices/lab_pin.sym} 17330 5530 1 0 {name=l2855 lab=_0223_}
C {devices/lab_pin.sym} 17410 5470 0 1 {name=l2856 lab=_0167_}
C {devices/lab_pin.sym} 170 5750 0 0 {name=l2857 lab=rx_byte_7_}
C {devices/lab_pin.sym} 170 5790 0 0 {name=l2858 lab=net171}
C {devices/lab_pin.sym} 170 5830 1 0 {name=l2859 lab=_0223_}
C {devices/lab_pin.sym} 250 5770 0 1 {name=l2860 lab=_0168_}
C {devices/lab_pin.sym} 690 5750 0 0 {name=l2861 lab=rx_byte_0_}
C {devices/lab_pin.sym} 690 5790 0 0 {name=l2862 lab=net264}
C {devices/lab_pin.sym} 690 5830 1 0 {name=l2863 lab=_0224_}
C {devices/lab_pin.sym} 770 5770 0 1 {name=l2864 lab=_0169_}
C {devices/lab_pin.sym} 1210 5750 0 0 {name=l2865 lab=rx_byte_1_}
C {devices/lab_pin.sym} 1210 5790 0 0 {name=l2866 lab=net248}
C {devices/lab_pin.sym} 1210 5830 1 0 {name=l2867 lab=_0224_}
C {devices/lab_pin.sym} 1290 5770 0 1 {name=l2868 lab=_0170_}
C {devices/lab_pin.sym} 1730 5750 0 0 {name=l2869 lab=rx_byte_2_}
C {devices/lab_pin.sym} 1730 5790 0 0 {name=l2870 lab=net285}
C {devices/lab_pin.sym} 1730 5830 1 0 {name=l2871 lab=_0224_}
C {devices/lab_pin.sym} 1810 5770 0 1 {name=l2872 lab=_0171_}
C {devices/lab_pin.sym} 2250 5750 0 0 {name=l2873 lab=rx_byte_3_}
C {devices/lab_pin.sym} 2250 5790 0 0 {name=l2874 lab=net278}
C {devices/lab_pin.sym} 2250 5830 1 0 {name=l2875 lab=_0224_}
C {devices/lab_pin.sym} 2330 5770 0 1 {name=l2876 lab=_0172_}
C {devices/lab_pin.sym} 2770 5750 0 0 {name=l2877 lab=net342}
C {devices/lab_pin.sym} 2770 5790 0 0 {name=l2878 lab=net274}
C {devices/lab_pin.sym} 2770 5830 1 0 {name=l2879 lab=_0224_}
C {devices/lab_pin.sym} 2850 5770 0 1 {name=l2880 lab=_0173_}
C {devices/lab_pin.sym} 3290 5750 0 0 {name=l2881 lab=rx_byte_5_}
C {devices/lab_pin.sym} 3290 5790 0 0 {name=l2882 lab=net202}
C {devices/lab_pin.sym} 3290 5830 1 0 {name=l2883 lab=_0224_}
C {devices/lab_pin.sym} 3370 5770 0 1 {name=l2884 lab=_0174_}
C {devices/lab_pin.sym} 3810 5750 0 0 {name=l2885 lab=rx_byte_6_}
C {devices/lab_pin.sym} 3810 5790 0 0 {name=l2886 lab=net216}
C {devices/lab_pin.sym} 3810 5830 1 0 {name=l2887 lab=_0224_}
C {devices/lab_pin.sym} 3890 5770 0 1 {name=l2888 lab=_0175_}
C {devices/lab_pin.sym} 4330 5750 0 0 {name=l2889 lab=rx_byte_7_}
C {devices/lab_pin.sym} 4330 5790 0 0 {name=l2890 lab=net204}
C {devices/lab_pin.sym} 4330 5830 1 0 {name=l2891 lab=_0224_}
C {devices/lab_pin.sym} 4410 5770 0 1 {name=l2892 lab=_0176_}
C {devices/lab_pin.sym} 4850 5750 0 0 {name=l2893 lab=rx_byte_0_}
C {devices/lab_pin.sym} 4850 5790 0 0 {name=l2894 lab=net240}
C {devices/lab_pin.sym} 4850 5830 1 0 {name=l2895 lab=net56}
C {devices/lab_pin.sym} 4930 5770 0 1 {name=l2896 lab=_0177_}
C {devices/lab_pin.sym} 5370 5750 0 0 {name=l2897 lab=rx_byte_1_}
C {devices/lab_pin.sym} 5370 5790 0 0 {name=l2898 lab=net160}
C {devices/lab_pin.sym} 5370 5830 1 0 {name=l2899 lab=net56}
C {devices/lab_pin.sym} 5450 5770 0 1 {name=l2900 lab=_0178_}
C {devices/lab_pin.sym} 5890 5750 0 0 {name=l2901 lab=rx_byte_2_}
C {devices/lab_pin.sym} 5890 5790 0 0 {name=l2902 lab=net139}
C {devices/lab_pin.sym} 5890 5830 1 0 {name=l2903 lab=net56}
C {devices/lab_pin.sym} 5970 5770 0 1 {name=l2904 lab=_0179_}
C {devices/lab_pin.sym} 6410 5750 0 0 {name=l2905 lab=rx_byte_3_}
C {devices/lab_pin.sym} 6410 5790 0 0 {name=l2906 lab=net281}
C {devices/lab_pin.sym} 6410 5830 1 0 {name=l2907 lab=net57}
C {devices/lab_pin.sym} 6490 5770 0 1 {name=l2908 lab=_0180_}
C {devices/lab_pin.sym} 6930 5750 0 0 {name=l2909 lab=rx_byte_4_}
C {devices/lab_pin.sym} 6930 5790 0 0 {name=l2910 lab=net200}
C {devices/lab_pin.sym} 6930 5830 1 0 {name=l2911 lab=net57}
C {devices/lab_pin.sym} 7010 5770 0 1 {name=l2912 lab=_0181_}
C {devices/lab_pin.sym} 7450 5750 0 0 {name=l2913 lab=rx_byte_5_}
C {devices/lab_pin.sym} 7450 5790 0 0 {name=l2914 lab=net150}
C {devices/lab_pin.sym} 7450 5830 1 0 {name=l2915 lab=net57}
C {devices/lab_pin.sym} 7530 5770 0 1 {name=l2916 lab=_0182_}
C {devices/lab_pin.sym} 7970 5750 0 0 {name=l2917 lab=rx_byte_6_}
C {devices/lab_pin.sym} 7970 5790 0 0 {name=l2918 lab=net141}
C {devices/lab_pin.sym} 7970 5830 1 0 {name=l2919 lab=_0225_}
C {devices/lab_pin.sym} 8050 5770 0 1 {name=l2920 lab=_0183_}
C {devices/lab_pin.sym} 8490 5750 0 0 {name=l2921 lab=rx_byte_7_}
C {devices/lab_pin.sym} 8490 5790 0 0 {name=l2922 lab=net143}
C {devices/lab_pin.sym} 8490 5830 1 0 {name=l2923 lab=_0225_}
C {devices/lab_pin.sym} 8570 5770 0 1 {name=l2924 lab=_0184_}
C {devices/lab_pin.sym} 9010 5750 0 0 {name=l2925 lab=rx_byte_0_}
C {devices/lab_pin.sym} 9010 5790 0 0 {name=l2926 lab=net218}
C {devices/lab_pin.sym} 9010 5830 1 0 {name=l2927 lab=_0465_}
C {devices/lab_pin.sym} 9090 5770 0 1 {name=l2928 lab=_0185_}
C {devices/lab_pin.sym} 9530 5750 0 0 {name=l2929 lab=rx_byte_1_}
C {devices/lab_pin.sym} 9530 5790 0 0 {name=l2930 lab=net233}
C {devices/lab_pin.sym} 9530 5830 1 0 {name=l2931 lab=_0465_}
C {devices/lab_pin.sym} 9610 5770 0 1 {name=l2932 lab=_0186_}
C {devices/lab_pin.sym} 10050 5750 0 0 {name=l2933 lab=rx_byte_2_}
C {devices/lab_pin.sym} 10050 5790 0 0 {name=l2934 lab=net254}
C {devices/lab_pin.sym} 10050 5830 1 0 {name=l2935 lab=_0465_}
C {devices/lab_pin.sym} 10130 5770 0 1 {name=l2936 lab=_0187_}
C {devices/lab_pin.sym} 10570 5750 0 0 {name=l2937 lab=rx_byte_3_}
C {devices/lab_pin.sym} 10570 5790 0 0 {name=l2938 lab=net212}
C {devices/lab_pin.sym} 10570 5830 1 0 {name=l2939 lab=_0465_}
C {devices/lab_pin.sym} 10650 5770 0 1 {name=l2940 lab=_0188_}
C {devices/lab_pin.sym} 11090 5750 0 0 {name=l2941 lab=net340}
C {devices/lab_pin.sym} 11090 5790 0 0 {name=l2942 lab=net230}
C {devices/lab_pin.sym} 11090 5830 1 0 {name=l2943 lab=_0465_}
C {devices/lab_pin.sym} 11170 5770 0 1 {name=l2944 lab=_0189_}
C {devices/lab_pin.sym} 11610 5750 0 0 {name=l2945 lab=rx_byte_5_}
C {devices/lab_pin.sym} 11610 5790 0 0 {name=l2946 lab=net269}
C {devices/lab_pin.sym} 11610 5830 1 0 {name=l2947 lab=_0465_}
C {devices/lab_pin.sym} 11690 5770 0 1 {name=l2948 lab=_0190_}
C {devices/lab_pin.sym} 12130 5750 0 0 {name=l2949 lab=rx_byte_6_}
C {devices/lab_pin.sym} 12130 5790 0 0 {name=l2950 lab=net173}
C {devices/lab_pin.sym} 12130 5830 1 0 {name=l2951 lab=_0465_}
C {devices/lab_pin.sym} 12210 5770 0 1 {name=l2952 lab=_0191_}
C {devices/lab_pin.sym} 12650 5750 0 0 {name=l2953 lab=rx_byte_7_}
C {devices/lab_pin.sym} 12650 5790 0 0 {name=l2954 lab=net284}
C {devices/lab_pin.sym} 12650 5830 1 0 {name=l2955 lab=_0465_}
C {devices/lab_pin.sym} 12730 5770 0 1 {name=l2956 lab=_0192_}
C {devices/lab_pin.sym} 13170 5750 0 0 {name=l2957 lab=net104}
C {devices/lab_pin.sym} 13170 5790 0 0 {name=l2958 lab=net25}
C {devices/lab_pin.sym} 13170 5830 1 0 {name=l2959 lab=net63}
C {devices/lab_pin.sym} 13250 5770 0 1 {name=l2960 lab=_0193_}
C {devices/lab_pin.sym} 13690 5750 0 0 {name=l2961 lab=net163}
C {devices/lab_pin.sym} 13690 5790 0 0 {name=l2962 lab=net26}
C {devices/lab_pin.sym} 13690 5830 1 0 {name=l2963 lab=net64}
C {devices/lab_pin.sym} 13770 5770 0 1 {name=l2964 lab=_0194_}
C {devices/lab_pin.sym} 14210 5750 0 0 {name=l2965 lab=net168}
C {devices/lab_pin.sym} 14210 5790 0 0 {name=l2966 lab=net27}
C {devices/lab_pin.sym} 14210 5830 1 0 {name=l2967 lab=net62}
C {devices/lab_pin.sym} 14290 5770 0 1 {name=l2968 lab=_0195_}
C {devices/lab_pin.sym} 14730 5750 0 0 {name=l2969 lab=net166}
C {devices/lab_pin.sym} 14730 5790 0 0 {name=l2970 lab=net28}
C {devices/lab_pin.sym} 14730 5830 1 0 {name=l2971 lab=net63}
C {devices/lab_pin.sym} 14810 5770 0 1 {name=l2972 lab=_0196_}
C {devices/lab_pin.sym} 15250 5750 0 0 {name=l2973 lab=net106}
C {devices/lab_pin.sym} 15250 5790 0 0 {name=l2974 lab=net29}
C {devices/lab_pin.sym} 15250 5830 1 0 {name=l2975 lab=net61}
C {devices/lab_pin.sym} 15330 5770 0 1 {name=l2976 lab=_0197_}
C {devices/lab_pin.sym} 15770 5750 0 0 {name=l2977 lab=net107}
C {devices/lab_pin.sym} 15770 5790 0 0 {name=l2978 lab=net30}
C {devices/lab_pin.sym} 15770 5830 1 0 {name=l2979 lab=net60}
C {devices/lab_pin.sym} 15850 5770 0 1 {name=l2980 lab=_0198_}
C {devices/lab_pin.sym} 16290 5750 0 0 {name=l2981 lab=net242}
C {devices/lab_pin.sym} 16290 5790 0 0 {name=l2982 lab=net31}
C {devices/lab_pin.sym} 16290 5830 1 0 {name=l2983 lab=net60}
C {devices/lab_pin.sym} 16370 5770 0 1 {name=l2984 lab=_0199_}
C {devices/lab_pin.sym} 16810 5750 0 0 {name=l2985 lab=net147}
C {devices/lab_pin.sym} 16810 5790 0 0 {name=l2986 lab=net32}
C {devices/lab_pin.sym} 16810 5830 1 0 {name=l2987 lab=net62}
C {devices/lab_pin.sym} 16890 5770 0 1 {name=l2988 lab=_0200_}
C {devices/lab_pin.sym} 17330 5750 0 0 {name=l2989 lab=net109}
C {devices/lab_pin.sym} 17330 5790 0 0 {name=l2990 lab=net25}
C {devices/lab_pin.sym} 17330 5830 1 0 {name=l2991 lab=_0227_}
C {devices/lab_pin.sym} 17410 5770 0 1 {name=l2992 lab=_0201_}
C {devices/lab_pin.sym} 170 6050 0 0 {name=l2993 lab=net215}
C {devices/lab_pin.sym} 170 6090 0 0 {name=l2994 lab=net26}
C {devices/lab_pin.sym} 170 6130 1 0 {name=l2995 lab=_0227_}
C {devices/lab_pin.sym} 250 6070 0 1 {name=l2996 lab=_0202_}
C {devices/lab_pin.sym} 690 6050 0 0 {name=l2997 lab=net243}
C {devices/lab_pin.sym} 690 6090 0 0 {name=l2998 lab=net27}
C {devices/lab_pin.sym} 690 6130 1 0 {name=l2999 lab=_0227_}
C {devices/lab_pin.sym} 770 6070 0 1 {name=l3000 lab=_0203_}
C {devices/lab_pin.sym} 1210 6050 0 0 {name=l3001 lab=net247}
C {devices/lab_pin.sym} 1210 6090 0 0 {name=l3002 lab=net28}
C {devices/lab_pin.sym} 1210 6130 1 0 {name=l3003 lab=_0227_}
C {devices/lab_pin.sym} 1290 6070 0 1 {name=l3004 lab=_0204_}
C {devices/lab_pin.sym} 1730 6050 0 0 {name=l3005 lab=net125}
C {devices/lab_pin.sym} 1730 6090 0 0 {name=l3006 lab=net29}
C {devices/lab_pin.sym} 1730 6130 1 0 {name=l3007 lab=_0227_}
C {devices/lab_pin.sym} 1810 6070 0 1 {name=l3008 lab=_0205_}
C {devices/lab_pin.sym} 2250 6050 0 0 {name=l3009 lab=net224}
C {devices/lab_pin.sym} 2250 6090 0 0 {name=l3010 lab=net30}
C {devices/lab_pin.sym} 2250 6130 1 0 {name=l3011 lab=_0227_}
C {devices/lab_pin.sym} 2330 6070 0 1 {name=l3012 lab=_0206_}
C {devices/lab_pin.sym} 2770 6050 0 0 {name=l3013 lab=net146}
C {devices/lab_pin.sym} 2770 6090 0 0 {name=l3014 lab=net31}
C {devices/lab_pin.sym} 2770 6130 1 0 {name=l3015 lab=_0227_}
C {devices/lab_pin.sym} 2850 6070 0 1 {name=l3016 lab=_0207_}
C {devices/lab_pin.sym} 3290 6050 0 0 {name=l3017 lab=net159}
C {devices/lab_pin.sym} 3290 6090 0 0 {name=l3018 lab=net32}
C {devices/lab_pin.sym} 3290 6130 1 0 {name=l3019 lab=_0227_}
C {devices/lab_pin.sym} 3370 6070 0 1 {name=l3020 lab=_0208_}
C {devices/lab_pin.sym} 3810 6050 0 0 {name=l3021 lab=net268}
C {devices/lab_pin.sym} 3810 6090 0 0 {name=l3022 lab=net25}
C {devices/lab_pin.sym} 3810 6130 1 0 {name=l3023 lab=_0228_}
C {devices/lab_pin.sym} 3890 6070 0 1 {name=l3024 lab=_0209_}
C {devices/lab_pin.sym} 4330 6050 0 0 {name=l3025 lab=net120}
C {devices/lab_pin.sym} 4330 6090 0 0 {name=l3026 lab=net26}
C {devices/lab_pin.sym} 4330 6130 1 0 {name=l3027 lab=_0228_}
C {devices/lab_pin.sym} 4410 6070 0 1 {name=l3028 lab=_0210_}
C {devices/lab_pin.sym} 4850 6050 0 0 {name=l3029 lab=net229}
C {devices/lab_pin.sym} 4850 6090 0 0 {name=l3030 lab=net27}
C {devices/lab_pin.sym} 4850 6130 1 0 {name=l3031 lab=_0228_}
C {devices/lab_pin.sym} 4930 6070 0 1 {name=l3032 lab=_0211_}
C {devices/lab_pin.sym} 5370 6050 0 0 {name=l3033 lab=net116}
C {devices/lab_pin.sym} 5370 6090 0 0 {name=l3034 lab=net28}
C {devices/lab_pin.sym} 5370 6130 1 0 {name=l3035 lab=_0228_}
C {devices/lab_pin.sym} 5450 6070 0 1 {name=l3036 lab=_0212_}
C {devices/lab_pin.sym} 5890 6050 0 0 {name=l3037 lab=net111}
C {devices/lab_pin.sym} 5890 6090 0 0 {name=l3038 lab=net29}
C {devices/lab_pin.sym} 5890 6130 1 0 {name=l3039 lab=_0228_}
C {devices/lab_pin.sym} 5970 6070 0 1 {name=l3040 lab=_0213_}
C {devices/lab_pin.sym} 6410 6050 0 0 {name=l3041 lab=net108}
C {devices/lab_pin.sym} 6410 6090 0 0 {name=l3042 lab=net30}
C {devices/lab_pin.sym} 6410 6130 1 0 {name=l3043 lab=_0228_}
C {devices/lab_pin.sym} 6490 6070 0 1 {name=l3044 lab=_0214_}
C {devices/lab_pin.sym} 6930 6050 0 0 {name=l3045 lab=net158}
C {devices/lab_pin.sym} 6930 6090 0 0 {name=l3046 lab=net31}
C {devices/lab_pin.sym} 6930 6130 1 0 {name=l3047 lab=_0228_}
C {devices/lab_pin.sym} 7010 6070 0 1 {name=l3048 lab=_0215_}
C {devices/lab_pin.sym} 7450 6050 0 0 {name=l3049 lab=net145}
C {devices/lab_pin.sym} 7450 6090 0 0 {name=l3050 lab=net32}
C {devices/lab_pin.sym} 7450 6130 1 0 {name=l3051 lab=_0228_}
C {devices/lab_pin.sym} 7530 6070 0 1 {name=l3052 lab=_0216_}
C {devices/lab_pin.sym} 7970 6050 0 0 {name=l3053 lab=net133}
C {devices/lab_pin.sym} 7970 6090 0 0 {name=l3054 lab=net25}
C {devices/lab_pin.sym} 7970 6130 1 0 {name=l3055 lab=_0437_}
C {devices/lab_pin.sym} 8050 6070 0 1 {name=l3056 lab=_0217_}
C {devices/lab_pin.sym} 8490 6050 0 0 {name=l3057 lab=net199}
C {devices/lab_pin.sym} 8490 6090 0 0 {name=l3058 lab=net26}
C {devices/lab_pin.sym} 8490 6130 1 0 {name=l3059 lab=_0437_}
C {devices/lab_pin.sym} 8570 6070 0 1 {name=l3060 lab=_0218_}
C {devices/lab_pin.sym} 9010 6050 0 0 {name=l3061 lab=net182}
C {devices/lab_pin.sym} 9010 6090 0 0 {name=l3062 lab=net27}
C {devices/lab_pin.sym} 9010 6130 1 0 {name=l3063 lab=_0437_}
C {devices/lab_pin.sym} 9090 6070 0 1 {name=l3064 lab=_0219_}
C {devices/lab_pin.sym} 9530 6050 0 0 {name=l3065 lab=net157}
C {devices/lab_pin.sym} 9530 6090 0 0 {name=l3066 lab=net28}
C {devices/lab_pin.sym} 9530 6130 1 0 {name=l3067 lab=_0437_}
C {devices/lab_pin.sym} 9610 6070 0 1 {name=l3068 lab=_0220_}
C {devices/lab_pin.sym} 10050 6050 3 0 {name=l3069 lab=u_rxf_mem_4__0_}
C {devices/lab_pin.sym} 10050 6090 0 0 {name=l3070 lab=u_rxf_mem_5__0_}
C {devices/lab_pin.sym} 10050 6130 0 0 {name=l3071 lab=u_rxf_mem_6__0_}
C {devices/lab_pin.sym} 10050 6170 1 0 {name=l3072 lab=u_rxf_mem_7__0_}
C {devices/lab_pin.sym} 10050 6210 1 0 {name=l3073 lab=net77}
C {devices/lab_pin.sym} 10050 6240 1 0 {name=l3074 lab=net74}
C {devices/lab_pin.sym} 10130 6110 0 1 {name=l3075 lab=_0393_}
C {devices/lab_pin.sym} 10570 6050 3 0 {name=l3076 lab=u_rxf_mem_4__1_}
C {devices/lab_pin.sym} 10570 6090 0 0 {name=l3077 lab=u_rxf_mem_5__1_}
C {devices/lab_pin.sym} 10570 6130 0 0 {name=l3078 lab=u_rxf_mem_6__1_}
C {devices/lab_pin.sym} 10570 6170 1 0 {name=l3079 lab=u_rxf_mem_7__1_}
C {devices/lab_pin.sym} 10570 6210 1 0 {name=l3080 lab=net77}
C {devices/lab_pin.sym} 10570 6240 1 0 {name=l3081 lab=net74}
C {devices/lab_pin.sym} 10650 6110 0 1 {name=l3082 lab=_0398_}
C {devices/lab_pin.sym} 11090 6050 3 0 {name=l3083 lab=u_rxf_mem_4__2_}
C {devices/lab_pin.sym} 11090 6090 0 0 {name=l3084 lab=u_rxf_mem_5__2_}
C {devices/lab_pin.sym} 11090 6130 0 0 {name=l3085 lab=u_rxf_mem_6__2_}
C {devices/lab_pin.sym} 11090 6170 1 0 {name=l3086 lab=u_rxf_mem_7__2_}
C {devices/lab_pin.sym} 11090 6210 1 0 {name=l3087 lab=net77}
C {devices/lab_pin.sym} 11090 6240 1 0 {name=l3088 lab=net74}
C {devices/lab_pin.sym} 11170 6110 0 1 {name=l3089 lab=_0403_}
C {devices/lab_pin.sym} 11610 6050 3 0 {name=l3090 lab=u_rxf_mem_4__3_}
C {devices/lab_pin.sym} 11610 6090 0 0 {name=l3091 lab=u_rxf_mem_5__3_}
C {devices/lab_pin.sym} 11610 6130 0 0 {name=l3092 lab=u_rxf_mem_6__3_}
C {devices/lab_pin.sym} 11610 6170 1 0 {name=l3093 lab=u_rxf_mem_7__3_}
C {devices/lab_pin.sym} 11610 6210 1 0 {name=l3094 lab=net78}
C {devices/lab_pin.sym} 11610 6240 1 0 {name=l3095 lab=net74}
C {devices/lab_pin.sym} 11690 6110 0 1 {name=l3096 lab=_0408_}
C {devices/lab_pin.sym} 12130 6050 3 0 {name=l3097 lab=u_rxf_mem_4__4_}
C {devices/lab_pin.sym} 12130 6090 0 0 {name=l3098 lab=u_rxf_mem_5__4_}
C {devices/lab_pin.sym} 12130 6130 0 0 {name=l3099 lab=u_rxf_mem_6__4_}
C {devices/lab_pin.sym} 12130 6170 1 0 {name=l3100 lab=u_rxf_mem_7__4_}
C {devices/lab_pin.sym} 12130 6210 1 0 {name=l3101 lab=net78}
C {devices/lab_pin.sym} 12130 6240 1 0 {name=l3102 lab=net75}
C {devices/lab_pin.sym} 12210 6110 0 1 {name=l3103 lab=_0413_}
C {devices/lab_pin.sym} 12650 6050 3 0 {name=l3104 lab=u_rxf_mem_4__5_}
C {devices/lab_pin.sym} 12650 6090 0 0 {name=l3105 lab=u_rxf_mem_5__5_}
C {devices/lab_pin.sym} 12650 6130 0 0 {name=l3106 lab=u_rxf_mem_6__5_}
C {devices/lab_pin.sym} 12650 6170 1 0 {name=l3107 lab=u_rxf_mem_7__5_}
C {devices/lab_pin.sym} 12650 6210 1 0 {name=l3108 lab=net79}
C {devices/lab_pin.sym} 12650 6240 1 0 {name=l3109 lab=net76}
C {devices/lab_pin.sym} 12730 6110 0 1 {name=l3110 lab=_0418_}
C {devices/lab_pin.sym} 13170 6050 3 0 {name=l3111 lab=u_rxf_mem_4__6_}
C {devices/lab_pin.sym} 13170 6090 0 0 {name=l3112 lab=u_rxf_mem_5__6_}
C {devices/lab_pin.sym} 13170 6130 0 0 {name=l3113 lab=u_rxf_mem_6__6_}
C {devices/lab_pin.sym} 13170 6170 1 0 {name=l3114 lab=u_rxf_mem_7__6_}
C {devices/lab_pin.sym} 13170 6210 1 0 {name=l3115 lab=net79}
C {devices/lab_pin.sym} 13170 6240 1 0 {name=l3116 lab=net76}
C {devices/lab_pin.sym} 13250 6110 0 1 {name=l3117 lab=_0423_}
C {devices/lab_pin.sym} 13690 6050 3 0 {name=l3118 lab=u_rxf_mem_4__7_}
C {devices/lab_pin.sym} 13690 6090 0 0 {name=l3119 lab=u_rxf_mem_5__7_}
C {devices/lab_pin.sym} 13690 6130 0 0 {name=l3120 lab=u_rxf_mem_6__7_}
C {devices/lab_pin.sym} 13690 6170 1 0 {name=l3121 lab=u_rxf_mem_7__7_}
C {devices/lab_pin.sym} 13690 6210 1 0 {name=l3122 lab=net79}
C {devices/lab_pin.sym} 13690 6240 1 0 {name=l3123 lab=net76}
C {devices/lab_pin.sym} 13770 6110 0 1 {name=l3124 lab=_0428_}
C {devices/lab_pin.sym} 14210 6050 3 0 {name=l3125 lab=_0549_}
C {devices/lab_pin.sym} 14210 6090 0 0 {name=l3126 lab=_0550_}
C {devices/lab_pin.sym} 14210 6130 0 0 {name=l3127 lab=_0548_}
C {devices/lab_pin.sym} 14210 6170 1 0 {name=l3128 lab=_0551_}
C {devices/lab_pin.sym} 14210 6210 1 0 {name=l3129 lab=u_txf_rptr_2_}
C {devices/lab_pin.sym} 14210 6240 1 0 {name=l3130 lab=net69}
C {devices/lab_pin.sym} 14290 6110 0 1 {name=l3131 lab=_0552_}
C {devices/lab_pin.sym} 14730 6050 3 0 {name=l3132 lab=_0557_}
C {devices/lab_pin.sym} 14730 6090 0 0 {name=l3133 lab=_0556_}
C {devices/lab_pin.sym} 14730 6130 0 0 {name=l3134 lab=_0555_}
C {devices/lab_pin.sym} 14730 6170 1 0 {name=l3135 lab=_0554_}
C {devices/lab_pin.sym} 14730 6210 1 0 {name=l3136 lab=net69}
C {devices/lab_pin.sym} 14730 6240 1 0 {name=l3137 lab=u_txf_rptr_2_}
C {devices/lab_pin.sym} 14810 6110 0 1 {name=l3138 lab=_0558_}
C {devices/lab_pin.sym} 15250 6050 3 0 {name=l3139 lab=_0563_}
C {devices/lab_pin.sym} 15250 6090 0 0 {name=l3140 lab=_0562_}
C {devices/lab_pin.sym} 15250 6130 0 0 {name=l3141 lab=_0561_}
C {devices/lab_pin.sym} 15250 6170 1 0 {name=l3142 lab=_0560_}
C {devices/lab_pin.sym} 15250 6210 1 0 {name=l3143 lab=net69}
C {devices/lab_pin.sym} 15250 6240 1 0 {name=l3144 lab=u_txf_rptr_2_}
C {devices/lab_pin.sym} 15330 6110 0 1 {name=l3145 lab=_0564_}
C {devices/lab_pin.sym} 15770 6050 3 0 {name=l3146 lab=_0567_}
C {devices/lab_pin.sym} 15770 6090 0 0 {name=l3147 lab=_0568_}
C {devices/lab_pin.sym} 15770 6130 0 0 {name=l3148 lab=_0566_}
C {devices/lab_pin.sym} 15770 6170 1 0 {name=l3149 lab=_0569_}
C {devices/lab_pin.sym} 15770 6210 1 0 {name=l3150 lab=u_txf_rptr_2_}
C {devices/lab_pin.sym} 15770 6240 1 0 {name=l3151 lab=net69}
C {devices/lab_pin.sym} 15850 6110 0 1 {name=l3152 lab=_0570_}
C {devices/lab_pin.sym} 16290 6050 3 0 {name=l3153 lab=_0573_}
C {devices/lab_pin.sym} 16290 6090 0 0 {name=l3154 lab=_0574_}
C {devices/lab_pin.sym} 16290 6130 0 0 {name=l3155 lab=_0572_}
C {devices/lab_pin.sym} 16290 6170 1 0 {name=l3156 lab=_0575_}
C {devices/lab_pin.sym} 16290 6210 1 0 {name=l3157 lab=u_txf_rptr_2_}
C {devices/lab_pin.sym} 16290 6240 1 0 {name=l3158 lab=u_txf_rptr_1_}
C {devices/lab_pin.sym} 16370 6110 0 1 {name=l3159 lab=_0576_}
C {devices/lab_pin.sym} 16810 6050 3 0 {name=l3160 lab=_0581_}
C {devices/lab_pin.sym} 16810 6090 0 0 {name=l3161 lab=_0580_}
C {devices/lab_pin.sym} 16810 6130 0 0 {name=l3162 lab=_0579_}
C {devices/lab_pin.sym} 16810 6170 1 0 {name=l3163 lab=_0578_}
C {devices/lab_pin.sym} 16810 6210 1 0 {name=l3164 lab=net69}
C {devices/lab_pin.sym} 16810 6240 1 0 {name=l3165 lab=u_txf_rptr_2_}
C {devices/lab_pin.sym} 16890 6110 0 1 {name=l3166 lab=_0582_}
C {devices/lab_pin.sym} 17330 6050 3 0 {name=l3167 lab=_0587_}
C {devices/lab_pin.sym} 17330 6090 0 0 {name=l3168 lab=_0586_}
C {devices/lab_pin.sym} 17330 6130 0 0 {name=l3169 lab=_0585_}
C {devices/lab_pin.sym} 17330 6170 1 0 {name=l3170 lab=_0584_}
C {devices/lab_pin.sym} 17330 6210 1 0 {name=l3171 lab=net69}
C {devices/lab_pin.sym} 17330 6240 1 0 {name=l3172 lab=u_txf_rptr_2_}
C {devices/lab_pin.sym} 17410 6110 0 1 {name=l3173 lab=_0588_}
C {devices/lab_pin.sym} 170 6350 3 0 {name=l3174 lab=u_txf_mem_4__7_}
C {devices/lab_pin.sym} 170 6390 0 0 {name=l3175 lab=u_txf_mem_5__7_}
C {devices/lab_pin.sym} 170 6430 0 0 {name=l3176 lab=u_txf_mem_6__7_}
C {devices/lab_pin.sym} 170 6470 1 0 {name=l3177 lab=u_txf_mem_7__7_}
C {devices/lab_pin.sym} 170 6510 1 0 {name=l3178 lab=net71}
C {devices/lab_pin.sym} 170 6540 1 0 {name=l3179 lab=net69}
C {devices/lab_pin.sym} 250 6410 0 1 {name=l3180 lab=_0590_}
C {devices/lab_pin.sym} 690 6350 3 0 {name=l3181 lab=u_txf_mem_0__7_}
C {devices/lab_pin.sym} 690 6390 0 0 {name=l3182 lab=u_txf_mem_1__7_}
C {devices/lab_pin.sym} 690 6430 0 0 {name=l3183 lab=u_txf_mem_2__7_}
C {devices/lab_pin.sym} 690 6470 1 0 {name=l3184 lab=u_txf_mem_3__7_}
C {devices/lab_pin.sym} 690 6510 1 0 {name=l3185 lab=net71}
C {devices/lab_pin.sym} 690 6540 1 0 {name=l3186 lab=net69}
C {devices/lab_pin.sym} 770 6410 0 1 {name=l3187 lab=_0591_}
C {devices/lab_pin.sym} 1210 6350 0 0 {name=l3188 lab=_0276_}
C {devices/lab_pin.sym} 1210 6390 0 0 {name=l3189 lab=_0277_}
C {devices/lab_pin.sym} 1330 6370 0 1 {name=l3190 lab=_0278_}
C {devices/lab_pin.sym} 1730 6350 0 0 {name=l3191 lab=rx_scnt_1_}
C {devices/lab_pin.sym} 1730 6390 0 0 {name=l3192 lab=rx_scnt_0_}
C {devices/lab_pin.sym} 1850 6370 0 1 {name=l3193 lab=_0297_}
C {devices/lab_pin.sym} 2250 6350 0 0 {name=l3194 lab=net54}
C {devices/lab_pin.sym} 2250 6390 0 0 {name=l3195 lab=_0299_}
C {devices/lab_pin.sym} 2370 6370 0 1 {name=l3196 lab=_0300_}
C {devices/lab_pin.sym} 2770 6350 0 0 {name=l3197 lab=net305}
C {devices/lab_pin.sym} 2770 6390 0 0 {name=l3198 lab=net20}
C {devices/lab_pin.sym} 2890 6370 0 1 {name=l3199 lab=_0303_}
C {devices/lab_pin.sym} 3290 6350 0 0 {name=l3200 lab=net20}
C {devices/lab_pin.sym} 3290 6390 0 0 {name=l3201 lab=rstate_4_}
C {devices/lab_pin.sym} 3410 6370 0 1 {name=l3202 lab=_0308_}
C {devices/lab_pin.sym} 3810 6350 0 0 {name=l3203 lab=rx_bitn_0_}
C {devices/lab_pin.sym} 3810 6390 0 0 {name=l3204 lab=rx_bitn_1_}
C {devices/lab_pin.sym} 3930 6370 0 1 {name=l3205 lab=_0309_}
C {devices/lab_pin.sym} 4330 6350 0 0 {name=l3206 lab=net54}
C {devices/lab_pin.sym} 4330 6390 0 0 {name=l3207 lab=_0311_}
C {devices/lab_pin.sym} 4450 6370 0 1 {name=l3208 lab=_0312_}
C {devices/lab_pin.sym} 4850 6350 0 0 {name=l3209 lab=rx_pcnt_1_}
C {devices/lab_pin.sym} 4850 6390 0 0 {name=l3210 lab=rx_pcnt_0_}
C {devices/lab_pin.sym} 4970 6370 0 1 {name=l3211 lab=_0318_}
C {devices/lab_pin.sym} 5370 6350 0 0 {name=l3212 lab=_0243_}
C {devices/lab_pin.sym} 5370 6390 0 0 {name=l3213 lab=_0318_}
C {devices/lab_pin.sym} 5490 6370 0 1 {name=l3214 lab=_0320_}
C {devices/lab_pin.sym} 5890 6350 0 0 {name=l3215 lab=rx_pcnt_4_}
C {devices/lab_pin.sym} 5890 6390 0 0 {name=l3216 lab=_0321_}
C {devices/lab_pin.sym} 6010 6370 0 1 {name=l3217 lab=_0323_}
C {devices/lab_pin.sym} 6410 6350 0 0 {name=l3218 lab=_0240_}
C {devices/lab_pin.sym} 6410 6390 0 0 {name=l3219 lab=_0323_}
C {devices/lab_pin.sym} 6530 6370 0 1 {name=l3220 lab=_0326_}
C {devices/lab_pin.sym} 6930 6350 0 0 {name=l3221 lab=rx_pcnt_7_}
C {devices/lab_pin.sym} 6930 6390 0 0 {name=l3222 lab=_0327_}
C {devices/lab_pin.sym} 7050 6370 0 1 {name=l3223 lab=_0329_}
C {devices/lab_pin.sym} 7450 6350 0 0 {name=l3224 lab=rx_pcnt_10_}
C {devices/lab_pin.sym} 7450 6390 0 0 {name=l3225 lab=_0333_}
C {devices/lab_pin.sym} 7570 6370 0 1 {name=l3226 lab=_0335_}
C {devices/lab_pin.sym} 7970 6350 0 0 {name=l3227 lab=rx_pcnt_13_}
C {devices/lab_pin.sym} 7970 6390 0 0 {name=l3228 lab=_0340_}
C {devices/lab_pin.sym} 8090 6370 0 1 {name=l3229 lab=_0342_}
C {devices/lab_pin.sym} 8490 6350 0 0 {name=l3230 lab=_0260_}
C {devices/lab_pin.sym} 8490 6390 0 0 {name=l3231 lab=_0385_}
C {devices/lab_pin.sym} 8610 6370 0 1 {name=l3232 lab=_0386_}
C {devices/lab_pin.sym} 9010 6350 0 0 {name=l3233 lab=tx_scnt_1_}
C {devices/lab_pin.sym} 9010 6390 0 0 {name=l3234 lab=tx_scnt_0_}
C {devices/lab_pin.sym} 9130 6370 0 1 {name=l3235 lab=_0388_}
C {devices/lab_pin.sym} 9530 6350 0 0 {name=l3236 lab=tx_scnt_3_}
C {devices/lab_pin.sym} 9530 6390 0 0 {name=l3237 lab=_0389_}
C {devices/lab_pin.sym} 9650 6370 0 1 {name=l3238 lab=_0391_}
C {devices/lab_pin.sym} 10050 6350 0 0 {name=l3239 lab=u_txf_wptr_2_}
C {devices/lab_pin.sym} 10050 6390 0 0 {name=l3240 lab=_0436_}
C {devices/lab_pin.sym} 10170 6370 0 1 {name=l3241 lab=_0442_}
C {devices/lab_pin.sym} 10570 6350 0 0 {name=l3242 lab=net302}
C {devices/lab_pin.sym} 10570 6390 0 0 {name=l3243 lab=net65}
C {devices/lab_pin.sym} 10690 6370 0 1 {name=l3244 lab=_0461_}
C {devices/lab_pin.sym} 11090 6350 0 0 {name=l3245 lab=_0459_}
C {devices/lab_pin.sym} 11090 6390 0 0 {name=l3246 lab=_0461_}
C {devices/lab_pin.sym} 11210 6370 0 1 {name=l3247 lab=_0065_}
C {devices/lab_pin.sym} 11610 6350 0 0 {name=l3248 lab=u_rxf_wptr_2_}
C {devices/lab_pin.sym} 11610 6390 0 0 {name=l3249 lab=_0462_}
C {devices/lab_pin.sym} 11730 6370 0 1 {name=l3250 lab=_0465_}
C {devices/lab_pin.sym} 12130 6350 0 0 {name=l3251 lab=_0473_}
C {devices/lab_pin.sym} 12130 6390 0 0 {name=l3252 lab=_0474_}
C {devices/lab_pin.sym} 12250 6370 0 1 {name=l3253 lab=_0475_}
C {devices/lab_pin.sym} 12650 6350 0 0 {name=l3254 lab=net54}
C {devices/lab_pin.sym} 12650 6390 0 0 {name=l3255 lab=_0492_}
C {devices/lab_pin.sym} 12770 6370 0 1 {name=l3256 lab=_0493_}
C {devices/lab_pin.sym} 13170 6350 0 0 {name=l3257 lab=rstate_4_}
C {devices/lab_pin.sym} 13170 6390 0 0 {name=l3258 lab=_0309_}
C {devices/lab_pin.sym} 13290 6370 0 1 {name=l3259 lab=_0495_}
C {devices/lab_pin.sym} 13690 6350 0 0 {name=l3260 lab=tx_pcnt_1_}
C {devices/lab_pin.sym} 13690 6390 0 0 {name=l3261 lab=tx_pcnt_0_}
C {devices/lab_pin.sym} 13810 6370 0 1 {name=l3262 lab=_0502_}
C {devices/lab_pin.sym} 14210 6350 0 0 {name=l3263 lab=_0256_}
C {devices/lab_pin.sym} 14210 6390 0 0 {name=l3264 lab=_0502_}
C {devices/lab_pin.sym} 14330 6370 0 1 {name=l3265 lab=_0504_}
C {devices/lab_pin.sym} 14730 6350 0 0 {name=l3266 lab=_0255_}
C {devices/lab_pin.sym} 14730 6390 0 0 {name=l3267 lab=_0505_}
C {devices/lab_pin.sym} 14850 6370 0 1 {name=l3268 lab=_0506_}
C {devices/lab_pin.sym} 15250 6350 0 0 {name=l3269 lab=tx_pcnt_4_}
C {devices/lab_pin.sym} 15250 6390 0 0 {name=l3270 lab=_0507_}
C {devices/lab_pin.sym} 15370 6370 0 1 {name=l3271 lab=_0510_}
C {devices/lab_pin.sym} 15770 6350 0 0 {name=l3272 lab=tx_pcnt_8_}
C {devices/lab_pin.sym} 15770 6390 0 0 {name=l3273 lab=_0517_}
C {devices/lab_pin.sym} 15890 6370 0 1 {name=l3274 lab=_0520_}
C {devices/lab_pin.sym} 16290 6350 0 0 {name=l3275 lab=_0386_}
C {devices/lab_pin.sym} 16290 6390 0 0 {name=l3276 lab=_0543_}
C {devices/lab_pin.sym} 16410 6370 0 1 {name=l3277 lab=_0544_}
C {devices/lab_pin.sym} 16810 6350 0 0 {name=l3278 lab=net3}
C {devices/lab_pin.sym} 16810 6390 0 0 {name=l3279 lab=rx_pcnt_11_}
C {devices/lab_pin.sym} 16930 6370 0 1 {name=l3280 lab=_0276_}
C {devices/lab_pin.sym} 17330 6350 0 0 {name=l3281 lab=net2}
C {devices/lab_pin.sym} 17330 6390 0 0 {name=l3282 lab=rx_pcnt_10_}
C {devices/lab_pin.sym} 17450 6370 0 1 {name=l3283 lab=_0277_}
C {devices/lab_pin.sym} 170 6650 0 0 {name=l3284 lab=rx_pcnt_11_}
C {devices/lab_pin.sym} 170 6690 0 0 {name=l3285 lab=net3}
C {devices/lab_pin.sym} 290 6670 0 1 {name=l3286 lab=_0280_}
C {devices/lab_pin.sym} 690 6650 0 0 {name=l3287 lab=rx_pcnt_10_}
C {devices/lab_pin.sym} 690 6690 0 0 {name=l3288 lab=net2}
C {devices/lab_pin.sym} 810 6670 0 1 {name=l3289 lab=_0281_}
C {devices/lab_pin.sym} 1210 6650 0 0 {name=l3290 lab=tx_sr_0_}
C {devices/lab_pin.sym} 1210 6690 0 0 {name=l3291 lab=net68}
C {devices/lab_pin.sym} 1330 6670 0 1 {name=l3292 lab=net48}
C {devices/lab_pin.sym} 1730 6650 0 0 {name=l3293 lab=net11}
C {devices/lab_pin.sym} 1730 6690 0 0 {name=l3294 lab=tx_pcnt_4_}
C {devices/lab_pin.sym} 1850 6670 0 1 {name=l3295 lab=_0350_}
C {devices/lab_pin.sym} 2250 6650 0 0 {name=l3296 lab=net12}
C {devices/lab_pin.sym} 2250 6690 0 0 {name=l3297 lab=tx_pcnt_5_}
C {devices/lab_pin.sym} 2370 6670 0 1 {name=l3298 lab=_0351_}
C {devices/lab_pin.sym} 2770 6650 0 0 {name=l3299 lab=net3}
C {devices/lab_pin.sym} 2770 6690 0 0 {name=l3300 lab=tx_pcnt_11_}
C {devices/lab_pin.sym} 2890 6670 0 1 {name=l3301 lab=_0364_}
C {devices/lab_pin.sym} 3290 6650 0 0 {name=l3302 lab=tx_pcnt_9_}
C {devices/lab_pin.sym} 3290 6690 0 0 {name=l3303 lab=net16}
C {devices/lab_pin.sym} 3410 6670 0 1 {name=l3304 lab=_0365_}
C {devices/lab_pin.sym} 3810 6650 0 0 {name=l3305 lab=tx_pcnt_11_}
C {devices/lab_pin.sym} 3810 6690 0 0 {name=l3306 lab=net3}
C {devices/lab_pin.sym} 3930 6670 0 1 {name=l3307 lab=_0366_}
C {devices/lab_pin.sym} 4330 6650 0 0 {name=l3308 lab=tx_pcnt_15_}
C {devices/lab_pin.sym} 4330 6690 0 0 {name=l3309 lab=net7}
C {devices/lab_pin.sym} 4450 6670 0 1 {name=l3310 lab=_0373_}
C {devices/lab_pin.sym} 4850 6650 0 0 {name=l3311 lab=u_rxf_mem_1__0_}
C {devices/lab_pin.sym} 4850 6690 0 0 {name=l3312 lab=net77}
C {devices/lab_pin.sym} 4970 6670 0 1 {name=l3313 lab=_0394_}
C {devices/lab_pin.sym} 5370 6650 0 0 {name=l3314 lab=u_rxf_mem_1__1_}
C {devices/lab_pin.sym} 5370 6690 0 0 {name=l3315 lab=net77}
C {devices/lab_pin.sym} 5490 6670 0 1 {name=l3316 lab=_0399_}
C {devices/lab_pin.sym} 5890 6650 0 0 {name=l3317 lab=u_rxf_mem_1__2_}
C {devices/lab_pin.sym} 5890 6690 0 0 {name=l3318 lab=net78}
C {devices/lab_pin.sym} 6010 6670 0 1 {name=l3319 lab=_0404_}
C {devices/lab_pin.sym} 6410 6650 0 0 {name=l3320 lab=u_rxf_mem_1__3_}
C {devices/lab_pin.sym} 6410 6690 0 0 {name=l3321 lab=net78}
C {devices/lab_pin.sym} 6530 6670 0 1 {name=l3322 lab=_0409_}
C {devices/lab_pin.sym} 6930 6650 0 0 {name=l3323 lab=u_rxf_mem_1__4_}
C {devices/lab_pin.sym} 6930 6690 0 0 {name=l3324 lab=net78}
C {devices/lab_pin.sym} 7050 6670 0 1 {name=l3325 lab=_0414_}
C {devices/lab_pin.sym} 7450 6650 0 0 {name=l3326 lab=u_rxf_mem_1__5_}
C {devices/lab_pin.sym} 7450 6690 0 0 {name=l3327 lab=net79}
C {devices/lab_pin.sym} 7570 6670 0 1 {name=l3328 lab=_0419_}
C {devices/lab_pin.sym} 7970 6650 0 0 {name=l3329 lab=u_rxf_mem_1__6_}
C {devices/lab_pin.sym} 7970 6690 0 0 {name=l3330 lab=net79}
C {devices/lab_pin.sym} 8090 6670 0 1 {name=l3331 lab=_0424_}
C {devices/lab_pin.sym} 8490 6650 0 0 {name=l3332 lab=u_rxf_mem_1__7_}
C {devices/lab_pin.sym} 8490 6690 0 0 {name=l3333 lab=net79}
C {devices/lab_pin.sym} 8610 6670 0 1 {name=l3334 lab=_0429_}
C {devices/lab_pin.sym} 9010 6650 0 0 {name=l3335 lab=u_rxf_wptr_2_}
C {devices/lab_pin.sym} 9010 6690 0 0 {name=l3336 lab=_0462_}
C {devices/lab_pin.sym} 9130 6670 0 1 {name=l3337 lab=_0464_}
C {devices/lab_pin.sym} 9530 6650 0 0 {name=l3338 lab=net66}
C {devices/lab_pin.sym} 9530 6690 0 0 {name=l3339 lab=_0524_}
C {devices/lab_pin.sym} 9650 6670 0 1 {name=l3340 lab=_0525_}
C {devices/lab_pin.sym} 10050 6650 0 0 {name=l3341 lab=_0391_}
C {devices/lab_pin.sym} 10050 6690 0 0 {name=l3342 lab=_0387_}
C {devices/lab_pin.sym} 10170 6670 0 1 {name=l3343 lab=_0538_}
C {devices/lab_pin.sym} 10570 6650 0 0 {name=l3344 lab=u_rxf_wptr_2_}
C {devices/lab_pin.sym} 10570 6690 0 0 {name=l3345 lab=u_rxf_wptr_1_}
C {devices/lab_pin.sym} 10570 6730 0 0 {name=l3346 lab=_0460_}
C {devices/lab_pin.sym} 10690 6690 0 1 {name=l3347 lab=_0225_}
C {devices/lab_pin.sym} 11090 6650 0 0 {name=l3348 lab=_0282_}
C {devices/lab_pin.sym} 11090 6690 0 0 {name=l3349 lab=_0285_}
C {devices/lab_pin.sym} 11090 6730 0 0 {name=l3350 lab=_0291_}
C {devices/lab_pin.sym} 11210 6690 0 1 {name=l3351 lab=_0292_}
C {devices/lab_pin.sym} 11610 6650 0 0 {name=l3352 lab=rx_scnt_1_}
C {devices/lab_pin.sym} 11610 6690 0 0 {name=l3353 lab=rx_scnt_0_}
C {devices/lab_pin.sym} 11610 6730 0 0 {name=l3354 lab=rx_scnt_2_}
C {devices/lab_pin.sym} 11730 6690 0 1 {name=l3355 lab=_0298_}
C {devices/lab_pin.sym} 12130 6650 0 0 {name=l3356 lab=u_txf_count_0_}
C {devices/lab_pin.sym} 12130 6690 0 0 {name=l3357 lab=u_txf_count_1_}
C {devices/lab_pin.sym} 12130 6730 0 0 {name=l3358 lab=_0469_}
C {devices/lab_pin.sym} 12250 6690 0 1 {name=l3359 lab=_0473_}
C {devices/lab_pin.sym} 12650 6650 0 0 {name=l3360 lab=_0349_}
C {devices/lab_pin.sym} 12650 6690 0 0 {name=l3361 lab=_0350_}
C {devices/lab_pin.sym} 12650 6730 0 0 {name=l3362 lab=_0351_}
C {devices/lab_pin.sym} 12650 6770 0 0 {name=l3363 lab=_0361_}
C {devices/lab_pin.sym} 12770 6710 0 1 {name=l3364 lab=_0362_}
C {devices/lab_pin.sym} 13170 6650 0 0 {name=l3365 lab=_0231_}
C {devices/lab_pin.sym} 13170 6690 0 0 {name=l3366 lab=rx_pcnt_15_}
C {devices/lab_pin.sym} 13290 6670 0 1 {name=l3367 lab=_0286_}
C {devices/lab_pin.sym} 13690 6650 0 0 {name=l3368 lab=net21}
C {devices/lab_pin.sym} 13690 6690 0 0 {name=l3369 lab=_0304_}
C {devices/lab_pin.sym} 13810 6670 0 1 {name=l3370 lab=_0305_}
C {devices/lab_pin.sym} 14210 6650 0 0 {name=l3371 lab=_0246_}
C {devices/lab_pin.sym} 14210 6690 0 0 {name=l3372 lab=_0249_}
C {devices/lab_pin.sym} 14330 6670 0 1 {name=l3373 lab=_0307_}
C {devices/lab_pin.sym} 14730 6650 0 0 {name=l3374 lab=rx_scnt_3_}
C {devices/lab_pin.sym} 14730 6690 0 0 {name=l3375 lab=_0298_}
C {devices/lab_pin.sym} 14850 6670 0 1 {name=l3376 lab=_0311_}
C {devices/lab_pin.sym} 15250 6650 0 0 {name=l3377 lab=rxd_q_1_}
C {devices/lab_pin.sym} 15250 6690 0 0 {name=l3378 lab=_0246_}
C {devices/lab_pin.sym} 15370 6670 0 1 {name=l3379 lab=_0314_}
C {devices/lab_pin.sym} 15770 6650 0 0 {name=l3380 lab=net67}
C {devices/lab_pin.sym} 15770 6690 0 0 {name=l3381 lab=_0265_}
C {devices/lab_pin.sym} 15890 6670 0 1 {name=l3382 lab=net47}
C {devices/lab_pin.sym} 16290 6650 0 0 {name=l3383 lab=_0296_}
C {devices/lab_pin.sym} 16290 6690 0 0 {name=l3384 lab=_0315_}
C {devices/lab_pin.sym} 16410 6670 0 1 {name=l3385 lab=_0316_}
C {devices/lab_pin.sym} 16810 6650 0 0 {name=l3386 lab=_0243_}
C {devices/lab_pin.sym} 16810 6690 0 0 {name=l3387 lab=_0318_}
C {devices/lab_pin.sym} 16930 6670 0 1 {name=l3388 lab=_0319_}
C {devices/lab_pin.sym} 17330 6650 0 0 {name=l3389 lab=_0240_}
C {devices/lab_pin.sym} 17330 6690 0 0 {name=l3390 lab=_0323_}
C {devices/lab_pin.sym} 17450 6670 0 1 {name=l3391 lab=_0325_}
C {devices/lab_pin.sym} 170 6950 0 0 {name=l3392 lab=_0348_}
C {devices/lab_pin.sym} 170 6990 0 0 {name=l3393 lab=_0352_}
C {devices/lab_pin.sym} 290 6970 0 1 {name=l3394 lab=_0361_}
C {devices/lab_pin.sym} 690 6950 0 0 {name=l3395 lab=_0237_}
C {devices/lab_pin.sym} 690 6990 0 0 {name=l3396 lab=tx_pcnt_8_}
C {devices/lab_pin.sym} 810 6970 0 1 {name=l3397 lab=_0378_}
C {devices/lab_pin.sym} 1210 6950 0 0 {name=l3398 lab=tx_bits_0_}
C {devices/lab_pin.sym} 1210 6990 0 0 {name=l3399 lab=tx_bits_1_}
C {devices/lab_pin.sym} 1330 6970 0 1 {name=l3400 lab=_0385_}
C {devices/lab_pin.sym} 1730 6950 0 0 {name=l3401 lab=u_txf_wptr_0_}
C {devices/lab_pin.sym} 1730 6990 0 0 {name=l3402 lab=_0434_}
C {devices/lab_pin.sym} 1850 6970 0 1 {name=l3403 lab=_0438_}
C {devices/lab_pin.sym} 2250 6950 0 0 {name=l3404 lab=_0443_}
C {devices/lab_pin.sym} 2250 6990 0 0 {name=l3405 lab=_0444_}
C {devices/lab_pin.sym} 2370 6970 0 1 {name=l3406 lab=_0445_}
C {devices/lab_pin.sym} 2770 6950 0 0 {name=l3407 lab=u_rxf_count_0_}
C {devices/lab_pin.sym} 2770 6990 0 0 {name=l3408 lab=_0448_}
C {devices/lab_pin.sym} 2890 6970 0 1 {name=l3409 lab=_0449_}
C {devices/lab_pin.sym} 3290 6950 0 0 {name=l3410 lab=_0229_}
C {devices/lab_pin.sym} 3290 6990 0 0 {name=l3411 lab=net65}
C {devices/lab_pin.sym} 3410 6970 0 1 {name=l3412 lab=_0458_}
C {devices/lab_pin.sym} 3810 6950 0 0 {name=l3413 lab=u_rxf_wptr_1_}
C {devices/lab_pin.sym} 3810 6990 0 0 {name=l3414 lab=_0458_}
C {devices/lab_pin.sym} 3930 6970 0 1 {name=l3415 lab=_0463_}
C {devices/lab_pin.sym} 4330 6950 0 0 {name=l3416 lab=_0462_}
C {devices/lab_pin.sym} 4330 6990 0 0 {name=l3417 lab=_0463_}
C {devices/lab_pin.sym} 4450 6970 0 1 {name=l3418 lab=_0066_}
C {devices/lab_pin.sym} 4850 6950 0 0 {name=l3419 lab=_0467_}
C {devices/lab_pin.sym} 4850 6990 0 0 {name=l3420 lab=_0468_}
C {devices/lab_pin.sym} 4970 6970 0 1 {name=l3421 lab=_0069_}
C {devices/lab_pin.sym} 5370 6950 0 0 {name=l3422 lab=_0346_}
C {devices/lab_pin.sym} 5370 6990 0 0 {name=l3423 lab=_0434_}
C {devices/lab_pin.sym} 5490 6970 0 1 {name=l3424 lab=_0469_}
C {devices/lab_pin.sym} 5890 6950 0 0 {name=l3425 lab=net334}
C {devices/lab_pin.sym} 5890 6990 0 0 {name=l3426 lab=_0433_}
C {devices/lab_pin.sym} 6010 6970 0 1 {name=l3427 lab=_0477_}
C {devices/lab_pin.sym} 6410 6950 0 0 {name=l3428 lab=_0435_}
C {devices/lab_pin.sym} 6410 6990 0 0 {name=l3429 lab=_0477_}
C {devices/lab_pin.sym} 6530 6970 0 1 {name=l3430 lab=_0075_}
C {devices/lab_pin.sym} 6930 6950 0 0 {name=l3431 lab=net338}
C {devices/lab_pin.sym} 6930 6990 0 0 {name=l3432 lab=_0435_}
C {devices/lab_pin.sym} 7050 6970 0 1 {name=l3433 lab=_0478_}
C {devices/lab_pin.sym} 7450 6950 0 0 {name=l3434 lab=_0436_}
C {devices/lab_pin.sym} 7450 6990 0 0 {name=l3435 lab=_0478_}
C {devices/lab_pin.sym} 7570 6970 0 1 {name=l3436 lab=_0076_}
C {devices/lab_pin.sym} 7970 6950 0 0 {name=l3437 lab=_0480_}
C {devices/lab_pin.sym} 7970 6990 0 0 {name=l3438 lab=_0481_}
C {devices/lab_pin.sym} 8090 6970 0 1 {name=l3439 lab=_0079_}
C {devices/lab_pin.sym} 8490 6950 0 0 {name=l3440 lab=net66}
C {devices/lab_pin.sym} 8490 6990 0 0 {name=l3441 lab=_0510_}
C {devices/lab_pin.sym} 8610 6970 0 1 {name=l3442 lab=_0512_}
C {devices/lab_pin.sym} 9010 6950 0 0 {name=l3443 lab=_0513_}
C {devices/lab_pin.sym} 9010 6990 0 0 {name=l3444 lab=_0514_}
C {devices/lab_pin.sym} 9130 6970 0 1 {name=l3445 lab=_0101_}
C {devices/lab_pin.sym} 9530 6950 0 0 {name=l3446 lab=net53}
C {devices/lab_pin.sym} 9530 6990 0 0 {name=l3447 lab=_0536_}
C {devices/lab_pin.sym} 9650 6970 0 1 {name=l3448 lab=_0546_}
C {devices/lab_pin.sym} 10050 6950 0 0 {name=l3449 lab=u_rxf_wptr_2_}
C {devices/lab_pin.sym} 10050 6990 0 0 {name=l3450 lab=u_rxf_wptr_1_}
C {devices/lab_pin.sym} 10050 7030 0 0 {name=l3451 lab=_0459_}
C {devices/lab_pin.sym} 10170 6990 0 1 {name=l3452 lab=_0594_}
C {devices/lab_pin.sym} 10570 6950 0 0 {name=l3453 lab=u_txf_wptr_0_}
C {devices/lab_pin.sym} 10570 6990 0 0 {name=l3454 lab=u_txf_wptr_2_}
C {devices/lab_pin.sym} 10570 7030 0 0 {name=l3455 lab=u_txf_wptr_1_}
C {devices/lab_pin.sym} 10570 7070 0 0 {name=l3456 lab=_0434_}
C {devices/lab_pin.sym} 10690 7010 0 1 {name=l3457 lab=_0226_}
C {devices/lab_pin.sym} 11090 6950 0 0 {name=l3458 lab=tx_pcnt_12_}
C {devices/lab_pin.sym} 11090 6990 0 0 {name=l3459 lab=_0528_}
C {devices/lab_pin.sym} 11090 7030 0 0 {name=l3460 lab=net58}
C {devices/lab_pin.sym} 11090 7070 0 0 {name=l3461 lab=_0347_}
C {devices/lab_pin.sym} 11250 7010 0 1 {name=l3462 lab=_0529_}
C {devices/lab_pin.sym} 11610 6950 0 0 {name=l3463 lab=tx_pcnt_14_}
C {devices/lab_pin.sym} 11610 6990 0 0 {name=l3464 lab=_0531_}
C {devices/lab_pin.sym} 11610 7030 0 0 {name=l3465 lab=_0500_}
C {devices/lab_pin.sym} 11610 7070 0 0 {name=l3466 lab=_0347_}
C {devices/lab_pin.sym} 11770 7010 0 1 {name=l3467 lab=_0532_}
C {devices/lab_pin.sym} 12130 6950 0 0 {name=l3468 lab=_0269_}
C {devices/lab_pin.sym} 12130 6990 0 0 {name=l3469 lab=_0270_}
C {devices/lab_pin.sym} 12130 7030 0 0 {name=l3470 lab=_0271_}
C {devices/lab_pin.sym} 12290 6990 0 1 {name=l3471 lab=_0272_}
C {devices/lab_pin.sym} 12650 6950 0 0 {name=l3472 lab=_0272_}
C {devices/lab_pin.sym} 12650 6990 0 0 {name=l3473 lab=_0273_}
C {devices/lab_pin.sym} 12650 7030 0 0 {name=l3474 lab=_0274_}
C {devices/lab_pin.sym} 12810 6990 0 1 {name=l3475 lab=_0275_}
C {devices/lab_pin.sym} 13170 6950 0 0 {name=l3476 lab=net310}
C {devices/lab_pin.sym} 13170 6990 0 0 {name=l3477 lab=_0344_}
C {devices/lab_pin.sym} 13170 7030 0 0 {name=l3478 lab=net51}
C {devices/lab_pin.sym} 13330 6990 0 1 {name=l3479 lab=_0008_}
C {devices/lab_pin.sym} 13690 6950 0 0 {name=l3480 lab=_0356_}
C {devices/lab_pin.sym} 13690 6990 0 0 {name=l3481 lab=_0357_}
C {devices/lab_pin.sym} 13690 7030 0 0 {name=l3482 lab=_0358_}
C {devices/lab_pin.sym} 13850 6990 0 1 {name=l3483 lab=_0359_}
C {devices/lab_pin.sym} 14210 6950 0 0 {name=l3484 lab=_0234_}
C {devices/lab_pin.sym} 14210 6990 0 0 {name=l3485 lab=tx_pcnt_12_}
C {devices/lab_pin.sym} 14210 7030 0 0 {name=l3486 lab=_0373_}
C {devices/lab_pin.sym} 14370 6990 0 1 {name=l3487 lab=_0374_}
C {devices/lab_pin.sym} 14730 6950 0 0 {name=l3488 lab=_0247_}
C {devices/lab_pin.sym} 14730 6990 0 0 {name=l3489 lab=_0393_}
C {devices/lab_pin.sym} 14730 7030 0 0 {name=l3490 lab=_0397_}
C {devices/lab_pin.sym} 14890 6990 0 1 {name=l3491 lab=net37}
C {devices/lab_pin.sym} 15250 6950 0 0 {name=l3492 lab=_0247_}
C {devices/lab_pin.sym} 15250 6990 0 0 {name=l3493 lab=_0398_}
C {devices/lab_pin.sym} 15250 7030 0 0 {name=l3494 lab=_0402_}
C {devices/lab_pin.sym} 15410 6990 0 1 {name=l3495 lab=net38}
C {devices/lab_pin.sym} 15770 6950 0 0 {name=l3496 lab=_0247_}
C {devices/lab_pin.sym} 15770 6990 0 0 {name=l3497 lab=_0403_}
C {devices/lab_pin.sym} 15770 7030 0 0 {name=l3498 lab=_0407_}
C {devices/lab_pin.sym} 15930 6990 0 1 {name=l3499 lab=net39}
C {devices/lab_pin.sym} 16290 6950 0 0 {name=l3500 lab=_0247_}
C {devices/lab_pin.sym} 16290 6990 0 0 {name=l3501 lab=_0408_}
C {devices/lab_pin.sym} 16290 7030 0 0 {name=l3502 lab=_0412_}
C {devices/lab_pin.sym} 16450 6990 0 1 {name=l3503 lab=net40}
C {devices/lab_pin.sym} 16810 6950 0 0 {name=l3504 lab=_0247_}
C {devices/lab_pin.sym} 16810 6990 0 0 {name=l3505 lab=_0413_}
C {devices/lab_pin.sym} 16810 7030 0 0 {name=l3506 lab=_0417_}
C {devices/lab_pin.sym} 16970 6990 0 1 {name=l3507 lab=net41}
C {devices/lab_pin.sym} 17330 6950 0 0 {name=l3508 lab=_0247_}
C {devices/lab_pin.sym} 17330 6990 0 0 {name=l3509 lab=_0418_}
C {devices/lab_pin.sym} 17330 7030 0 0 {name=l3510 lab=_0422_}
C {devices/lab_pin.sym} 17490 6990 0 1 {name=l3511 lab=net42}
C {devices/lab_pin.sym} 170 7250 0 0 {name=l3512 lab=_0247_}
C {devices/lab_pin.sym} 170 7290 0 0 {name=l3513 lab=_0423_}
C {devices/lab_pin.sym} 170 7330 0 0 {name=l3514 lab=_0427_}
C {devices/lab_pin.sym} 330 7290 0 1 {name=l3515 lab=net43}
C {devices/lab_pin.sym} 690 7250 0 0 {name=l3516 lab=_0247_}
C {devices/lab_pin.sym} 690 7290 0 0 {name=l3517 lab=_0428_}
C {devices/lab_pin.sym} 690 7330 0 0 {name=l3518 lab=_0432_}
C {devices/lab_pin.sym} 850 7290 0 1 {name=l3519 lab=net44}
C {devices/lab_pin.sym} 1210 7250 0 0 {name=l3520 lab=_0264_}
C {devices/lab_pin.sym} 1210 7290 0 0 {name=l3521 lab=_0345_}
C {devices/lab_pin.sym} 1210 7330 0 0 {name=l3522 lab=net24}
C {devices/lab_pin.sym} 1370 7290 0 1 {name=l3523 lab=_0433_}
C {devices/lab_pin.sym} 1730 7250 0 0 {name=l3524 lab=net21}
C {devices/lab_pin.sym} 1730 7290 0 0 {name=l3525 lab=_0444_}
C {devices/lab_pin.sym} 1730 7330 0 0 {name=l3526 lab=u_rxf_count_1_}
C {devices/lab_pin.sym} 1890 7290 0 1 {name=l3527 lab=_0447_}
C {devices/lab_pin.sym} 2250 7250 0 0 {name=l3528 lab=rstate_1_}
C {devices/lab_pin.sym} 2250 7290 0 0 {name=l3529 lab=rstate_4_}
C {devices/lab_pin.sym} 2250 7330 0 0 {name=l3530 lab=_0311_}
C {devices/lab_pin.sym} 2410 7290 0 1 {name=l3531 lab=_0489_}
C {devices/lab_pin.sym} 2770 7250 0 0 {name=l3532 lab=rstate_4_}
C {devices/lab_pin.sym} 2770 7290 0 0 {name=l3533 lab=rstate_2_}
C {devices/lab_pin.sym} 2770 7330 0 0 {name=l3534 lab=net20}
C {devices/lab_pin.sym} 2930 7290 0 1 {name=l3535 lab=_0491_}
C {devices/lab_pin.sym} 3290 7250 0 0 {name=l3536 lab=_0493_}
C {devices/lab_pin.sym} 3290 7290 0 0 {name=l3537 lab=_0496_}
C {devices/lab_pin.sym} 3290 7330 0 0 {name=l3538 lab=_0497_}
C {devices/lab_pin.sym} 3450 7290 0 1 {name=l3539 lab=_0086_}
C {devices/lab_pin.sym} 3810 7250 0 0 {name=l3540 lab=tx_pcnt_0_}
C {devices/lab_pin.sym} 3810 7290 0 0 {name=l3541 lab=net58}
C {devices/lab_pin.sym} 3810 7330 0 0 {name=l3542 lab=_0501_}
C {devices/lab_pin.sym} 3970 7290 0 1 {name=l3543 lab=_0096_}
C {devices/lab_pin.sym} 4330 7250 0 0 {name=l3544 lab=net315}
C {devices/lab_pin.sym} 4330 7290 0 0 {name=l3545 lab=_0528_}
C {devices/lab_pin.sym} 4330 7330 0 0 {name=l3546 lab=_0529_}
C {devices/lab_pin.sym} 4490 7290 0 1 {name=l3547 lab=_0108_}
C {devices/lab_pin.sym} 4850 7250 0 0 {name=l3548 lab=net311}
C {devices/lab_pin.sym} 4850 7290 0 0 {name=l3549 lab=_0531_}
C {devices/lab_pin.sym} 4850 7330 0 0 {name=l3550 lab=_0532_}
C {devices/lab_pin.sym} 5010 7290 0 1 {name=l3551 lab=_0110_}
C {devices/lab_pin.sym} 5370 7250 0 0 {name=l3552 lab=net324}
C {devices/lab_pin.sym} 5370 7290 0 0 {name=l3553 lab=net49}
C {devices/lab_pin.sym} 5370 7330 0 0 {name=l3554 lab=_0593_}
C {devices/lab_pin.sym} 5530 7290 0 1 {name=l3555 lab=_0128_}
C {devices/lab_pin.sym} 5890 7250 0 0 {name=l3556 lab=_0234_}
C {devices/lab_pin.sym} 5890 7290 0 0 {name=l3557 lab=rx_pcnt_12_}
C {devices/lab_pin.sym} 5890 7330 0 0 {name=l3558 lab=_0293_}
C {devices/lab_pin.sym} 6050 7290 0 1 {name=l3559 lab=_0294_}
C {devices/lab_pin.sym} 6410 7250 0 0 {name=l3560 lab=_0363_}
C {devices/lab_pin.sym} 6410 7290 0 0 {name=l3561 lab=_0379_}
C {devices/lab_pin.sym} 6410 7330 0 0 {name=l3562 lab=_0383_}
C {devices/lab_pin.sym} 6570 7290 0 1 {name=l3563 lab=_0384_}
C {devices/lab_pin.sym} 6930 7250 0 0 {name=l3564 lab=_0264_}
C {devices/lab_pin.sym} 6930 7290 0 0 {name=l3565 lab=_0345_}
C {devices/lab_pin.sym} 6930 7330 0 0 {name=l3566 lab=net24}
C {devices/lab_pin.sym} 7090 7290 0 1 {name=l3567 lab=_0434_}
C {devices/lab_pin.sym} 7450 7250 0 0 {name=l3568 lab=net21}
C {devices/lab_pin.sym} 7450 7290 0 0 {name=l3569 lab=_0304_}
C {devices/lab_pin.sym} 7450 7330 0 0 {name=l3570 lab=rx_push}
C {devices/lab_pin.sym} 7610 7290 0 1 {name=l3571 lab=_0444_}
C {devices/lab_pin.sym} 7970 7250 0 0 {name=l3572 lab=_0447_}
C {devices/lab_pin.sym} 7970 7290 0 0 {name=l3573 lab=_0450_}
C {devices/lab_pin.sym} 7970 7330 0 0 {name=l3574 lab=_0452_}
C {devices/lab_pin.sym} 8130 7290 0 1 {name=l3575 lab=_0453_}
C {devices/lab_pin.sym} 8490 7250 0 0 {name=l3576 lab=net54}
C {devices/lab_pin.sym} 8490 7290 0 0 {name=l3577 lab=_0483_}
C {devices/lab_pin.sym} 8490 7330 0 0 {name=l3578 lab=_0484_}
C {devices/lab_pin.sym} 8650 7290 0 1 {name=l3579 lab=_0485_}
C {devices/lab_pin.sym} 9010 7250 0 0 {name=l3580 lab=net331}
C {devices/lab_pin.sym} 9010 7290 0 0 {name=l3581 lab=_0512_}
C {devices/lab_pin.sym} 9010 7330 0 0 {name=l3582 lab=net52}
C {devices/lab_pin.sym} 9170 7290 0 1 {name=l3583 lab=_0514_}
C {devices/lab_pin.sym} 9530 7250 0 0 {name=l3584 lab=tx_pcnt_6_}
C {devices/lab_pin.sym} 9530 7290 0 0 {name=l3585 lab=_0513_}
C {devices/lab_pin.sym} 9530 7330 0 0 {name=l3586 lab=net52}
C {devices/lab_pin.sym} 9690 7290 0 1 {name=l3587 lab=_0515_}
C {devices/lab_pin.sym} 10050 7250 0 0 {name=l3588 lab=_0259_}
C {devices/lab_pin.sym} 10050 7290 0 0 {name=l3589 lab=_0540_}
C {devices/lab_pin.sym} 10050 7330 0 0 {name=l3590 lab=_0542_}
C {devices/lab_pin.sym} 10210 7290 0 1 {name=l3591 lab=_0116_}
C {devices/lab_pin.sym} 10570 7250 0 0 {name=l3592 lab=net77}
C {devices/lab_pin.sym} 10570 7290 0 0 {name=l3593 lab=u_rxf_mem_0__0_}
C {devices/lab_pin.sym} 10570 7330 0 0 {name=l3594 lab=net74}
C {devices/lab_pin.sym} 10730 7290 0 1 {name=l3595 lab=_0395_}
C {devices/lab_pin.sym} 11090 7250 0 0 {name=l3596 lab=net77}
C {devices/lab_pin.sym} 11090 7290 0 0 {name=l3597 lab=u_rxf_mem_0__1_}
C {devices/lab_pin.sym} 11090 7330 0 0 {name=l3598 lab=net74}
C {devices/lab_pin.sym} 11250 7290 0 1 {name=l3599 lab=_0400_}
C {devices/lab_pin.sym} 11610 7250 0 0 {name=l3600 lab=net78}
C {devices/lab_pin.sym} 11610 7290 0 0 {name=l3601 lab=u_rxf_mem_0__2_}
C {devices/lab_pin.sym} 11610 7330 0 0 {name=l3602 lab=net74}
C {devices/lab_pin.sym} 11770 7290 0 1 {name=l3603 lab=_0405_}
C {devices/lab_pin.sym} 12130 7250 0 0 {name=l3604 lab=net78}
C {devices/lab_pin.sym} 12130 7290 0 0 {name=l3605 lab=u_rxf_mem_0__3_}
C {devices/lab_pin.sym} 12130 7330 0 0 {name=l3606 lab=net75}
C {devices/lab_pin.sym} 12290 7290 0 1 {name=l3607 lab=_0410_}
C {devices/lab_pin.sym} 12650 7250 0 0 {name=l3608 lab=net78}
C {devices/lab_pin.sym} 12650 7290 0 0 {name=l3609 lab=u_rxf_mem_0__4_}
C {devices/lab_pin.sym} 12650 7330 0 0 {name=l3610 lab=net75}
C {devices/lab_pin.sym} 12810 7290 0 1 {name=l3611 lab=_0415_}
C {devices/lab_pin.sym} 13170 7250 0 0 {name=l3612 lab=net79}
C {devices/lab_pin.sym} 13170 7290 0 0 {name=l3613 lab=u_rxf_mem_0__5_}
C {devices/lab_pin.sym} 13170 7330 0 0 {name=l3614 lab=net76}
C {devices/lab_pin.sym} 13330 7290 0 1 {name=l3615 lab=_0420_}
C {devices/lab_pin.sym} 13690 7250 0 0 {name=l3616 lab=net79}
C {devices/lab_pin.sym} 13690 7290 0 0 {name=l3617 lab=u_rxf_mem_0__6_}
C {devices/lab_pin.sym} 13690 7330 0 0 {name=l3618 lab=net76}
C {devices/lab_pin.sym} 13850 7290 0 1 {name=l3619 lab=_0425_}
C {devices/lab_pin.sym} 14210 7250 0 0 {name=l3620 lab=net80}
C {devices/lab_pin.sym} 14210 7290 0 0 {name=l3621 lab=u_rxf_mem_0__7_}
C {devices/lab_pin.sym} 14210 7330 0 0 {name=l3622 lab=net76}
C {devices/lab_pin.sym} 14370 7290 0 1 {name=l3623 lab=_0430_}
C {devices/lab_pin.sym} 14730 7250 0 0 {name=l3624 lab=net12}
C {devices/lab_pin.sym} 14730 7290 0 0 {name=l3625 lab=_0240_}
C {devices/lab_pin.sym} 14730 7330 0 0 {name=l3626 lab=net11}
C {devices/lab_pin.sym} 14730 7370 0 0 {name=l3627 lab=_0241_}
C {devices/lab_pin.sym} 14890 7310 0 1 {name=l3628 lab=_0271_}
C {devices/lab_pin.sym} 15250 7250 0 0 {name=l3629 lab=net14}
C {devices/lab_pin.sym} 15250 7290 0 0 {name=l3630 lab=_0238_}
C {devices/lab_pin.sym} 15250 7330 0 0 {name=l3631 lab=net13}
C {devices/lab_pin.sym} 15250 7370 0 0 {name=l3632 lab=_0239_}
C {devices/lab_pin.sym} 15410 7310 0 1 {name=l3633 lab=_0274_}
C {devices/lab_pin.sym} 15770 7250 0 0 {name=l3634 lab=_0231_}
C {devices/lab_pin.sym} 15770 7290 0 0 {name=l3635 lab=rx_pcnt_15_}
C {devices/lab_pin.sym} 15770 7330 0 0 {name=l3636 lab=_0234_}
C {devices/lab_pin.sym} 15770 7370 0 0 {name=l3637 lab=rx_pcnt_12_}
C {devices/lab_pin.sym} 15930 7310 0 1 {name=l3638 lab=_0289_}
C {devices/lab_pin.sym} 16290 7250 0 0 {name=l3639 lab=net14}
C {devices/lab_pin.sym} 16290 7290 0 0 {name=l3640 lab=_0252_}
C {devices/lab_pin.sym} 16290 7330 0 0 {name=l3641 lab=_0253_}
C {devices/lab_pin.sym} 16290 7370 0 0 {name=l3642 lab=net13}
C {devices/lab_pin.sym} 16450 7310 0 1 {name=l3643 lab=_0349_}
C {devices/lab_pin.sym} 16810 7250 0 0 {name=l3644 lab=net10}
C {devices/lab_pin.sym} 16810 7290 0 0 {name=l3645 lab=_0255_}
C {devices/lab_pin.sym} 16810 7330 0 0 {name=l3646 lab=_0256_}
C {devices/lab_pin.sym} 16810 7370 0 0 {name=l3647 lab=net9}
C {devices/lab_pin.sym} 16970 7310 0 1 {name=l3648 lab=_0358_}
C {devices/lab_pin.sym} 17330 7250 0 0 {name=l3649 lab=_0232_}
C {devices/lab_pin.sym} 17330 7290 0 0 {name=l3650 lab=tx_pcnt_14_}
C {devices/lab_pin.sym} 17330 7330 0 0 {name=l3651 lab=tx_pcnt_13_}
C {devices/lab_pin.sym} 17330 7370 0 0 {name=l3652 lab=_0233_}
C {devices/lab_pin.sym} 17490 7310 0 1 {name=l3653 lab=_0375_}
C {devices/lab_pin.sym} 170 7550 0 0 {name=l3654 lab=_0232_}
C {devices/lab_pin.sym} 170 7590 0 0 {name=l3655 lab=rx_pcnt_14_}
C {devices/lab_pin.sym} 170 7630 0 0 {name=l3656 lab=_0233_}
C {devices/lab_pin.sym} 170 7670 0 0 {name=l3657 lab=rx_pcnt_13_}
C {devices/lab_pin.sym} 330 7610 0 1 {name=l3658 lab=_0288_}
C {devices/lab_pin.sym} 690 7550 0 0 {name=l3659 lab=_0246_}
C {devices/lab_pin.sym} 690 7590 0 0 {name=l3660 lab=rstate_0_}
C {devices/lab_pin.sym} 690 7630 0 0 {name=l3661 lab=_0301_}
C {devices/lab_pin.sym} 690 7670 0 0 {name=l3662 lab=_0303_}
C {devices/lab_pin.sym} 850 7610 0 1 {name=l3663 lab=_0020_}
C {devices/lab_pin.sym} 1210 7550 0 0 {name=l3664 lab=_0359_}
C {devices/lab_pin.sym} 1210 7590 0 0 {name=l3665 lab=_0360_}
C {devices/lab_pin.sym} 1210 7630 0 0 {name=l3666 lab=_0362_}
C {devices/lab_pin.sym} 1210 7670 0 0 {name=l3667 lab=_0355_}
C {devices/lab_pin.sym} 1370 7610 0 1 {name=l3668 lab=_0363_}
C {devices/lab_pin.sym} 1730 7550 0 0 {name=l3669 lab=_0275_}
C {devices/lab_pin.sym} 1730 7590 0 0 {name=l3670 lab=_0287_}
C {devices/lab_pin.sym} 1730 7630 0 0 {name=l3671 lab=_0292_}
C {devices/lab_pin.sym} 1730 7670 0 0 {name=l3672 lab=_0295_}
C {devices/lab_pin.sym} 1890 7610 0 1 {name=l3673 lab=_0296_}
C {devices/lab_pin.sym} 2250 7550 0 0 {name=l3674 lab=net312}
C {devices/lab_pin.sym} 2250 7590 0 0 {name=l3675 lab=rstate_0_}
C {devices/lab_pin.sym} 2250 7630 0 0 {name=l3676 lab=_0301_}
C {devices/lab_pin.sym} 2250 7670 0 0 {name=l3677 lab=_0313_}
C {devices/lab_pin.sym} 2250 7710 0 0 {name=l3678 lab=_0302_}
C {devices/lab_pin.sym} 2410 7630 0 1 {name=l3679 lab=_0023_}
C {devices/lab_pin.sym} 2770 7550 0 0 {name=l3680 lab=net8}
C {devices/lab_pin.sym} 2770 7590 0 0 {name=l3681 lab=_0244_}
C {devices/lab_pin.sym} 2770 7630 0 0 {name=l3682 lab=net1}
C {devices/lab_pin.sym} 2770 7670 0 0 {name=l3683 lab=_0245_}
C {devices/lab_pin.sym} 2930 7610 0 1 {name=l3684 lab=_0266_}
C {devices/lab_pin.sym} 3290 7550 0 0 {name=l3685 lab=net8}
C {devices/lab_pin.sym} 3290 7590 0 0 {name=l3686 lab=_0257_}
C {devices/lab_pin.sym} 3290 7630 0 0 {name=l3687 lab=_0258_}
C {devices/lab_pin.sym} 3290 7670 0 0 {name=l3688 lab=net1}
C {devices/lab_pin.sym} 3450 7610 0 1 {name=l3689 lab=_0356_}
C {devices/lab_pin.sym} 3810 7550 0 0 {name=l3690 lab=_0363_}
C {devices/lab_pin.sym} 3810 7590 0 0 {name=l3691 lab=_0379_}
C {devices/lab_pin.sym} 3810 7630 0 0 {name=l3692 lab=_0383_}
C {devices/lab_pin.sym} 3810 7670 0 0 {name=l3693 lab=net68}
C {devices/lab_pin.sym} 3970 7610 0 1 {name=l3694 lab=_0500_}
C {devices/lab_pin.sym} 4330 7550 0 0 {name=l3695 lab=net10}
C {devices/lab_pin.sym} 4330 7590 0 0 {name=l3696 lab=_0242_}
C {devices/lab_pin.sym} 4330 7630 0 0 {name=l3697 lab=_0266_}
C {devices/lab_pin.sym} 4330 7670 0 0 {name=l3698 lab=_0267_}
C {devices/lab_pin.sym} 4330 7710 0 0 {name=l3699 lab=_0268_}
C {devices/lab_pin.sym} 4490 7630 0 1 {name=l3700 lab=_0269_}
C {devices/lab_pin.sym} 4850 7550 0 0 {name=l3701 lab=_0249_}
C {devices/lab_pin.sym} 4850 7590 0 0 {name=l3702 lab=_0299_}
C {devices/lab_pin.sym} 4850 7630 0 0 {name=l3703 lab=_0311_}
C {devices/lab_pin.sym} 4850 7670 0 0 {name=l3704 lab=_0250_}
C {devices/lab_pin.sym} 4850 7710 0 0 {name=l3705 lab=_0491_}
C {devices/lab_pin.sym} 5010 7630 0 1 {name=l3706 lab=_0492_}
C {devices/lab_pin.sym} 5370 7550 0 0 {name=l3707 lab=_0369_}
C {devices/lab_pin.sym} 5370 7590 0 0 {name=l3708 lab=_0370_}
C {devices/lab_pin.sym} 5370 7630 0 0 {name=l3709 lab=_0375_}
C {devices/lab_pin.sym} 5370 7670 0 0 {name=l3710 lab=_0373_}
C {devices/lab_pin.sym} 5370 7710 0 0 {name=l3711 lab=_0372_}
C {devices/lab_pin.sym} 5530 7630 0 1 {name=l3712 lab=_0382_}
C {devices/lab_pin.sym} 5890 7550 0 0 {name=l3713 lab=_0237_}
C {devices/lab_pin.sym} 5890 7590 0 0 {name=l3714 lab=rx_pcnt_8_}
C {devices/lab_pin.sym} 5890 7630 0 0 {name=l3715 lab=_0279_}
C {devices/lab_pin.sym} 5890 7670 0 0 {name=l3716 lab=_0289_}
C {devices/lab_pin.sym} 5890 7710 0 0 {name=l3717 lab=_0290_}
C {devices/lab_pin.sym} 6050 7630 0 1 {name=l3718 lab=_0291_}
C {devices/lab_pin.sym} 6410 7550 0 0 {name=l3719 lab=net9}
C {devices/lab_pin.sym} 6410 7590 0 0 {name=l3720 lab=_0243_}
C {devices/lab_pin.sym} 6530 7570 0 1 {name=l3721 lab=_0268_}
C {devices/lab_pin.sym} 6930 7550 0 0 {name=l3722 lab=_0236_}
C {devices/lab_pin.sym} 6930 7590 0 0 {name=l3723 lab=rx_pcnt_9_}
C {devices/lab_pin.sym} 7050 7570 0 1 {name=l3724 lab=_0279_}
C {devices/lab_pin.sym} 7450 7550 0 0 {name=l3725 lab=rx_pcnt_1_}
C {devices/lab_pin.sym} 7450 7590 0 0 {name=l3726 lab=rx_pcnt_0_}
C {devices/lab_pin.sym} 7570 7570 0 1 {name=l3727 lab=_0317_}
C {devices/lab_pin.sym} 7970 7550 0 0 {name=l3728 lab=rx_pcnt_3_}
C {devices/lab_pin.sym} 7970 7590 0 0 {name=l3729 lab=_0319_}
C {devices/lab_pin.sym} 8090 7570 0 1 {name=l3730 lab=_0322_}
C {devices/lab_pin.sym} 8490 7550 0 0 {name=l3731 lab=rx_pcnt_4_}
C {devices/lab_pin.sym} 8490 7590 0 0 {name=l3732 lab=_0321_}
C {devices/lab_pin.sym} 8610 7570 0 1 {name=l3733 lab=_0324_}
C {devices/lab_pin.sym} 9010 7550 0 0 {name=l3734 lab=rx_pcnt_6_}
C {devices/lab_pin.sym} 9010 7590 0 0 {name=l3735 lab=_0325_}
C {devices/lab_pin.sym} 9130 7570 0 1 {name=l3736 lab=_0328_}
C {devices/lab_pin.sym} 9530 7550 0 0 {name=l3737 lab=rx_pcnt_7_}
C {devices/lab_pin.sym} 9530 7590 0 0 {name=l3738 lab=_0327_}
C {devices/lab_pin.sym} 9650 7570 0 1 {name=l3739 lab=_0330_}
C {devices/lab_pin.sym} 10050 7550 0 0 {name=l3740 lab=rx_pcnt_9_}
C {devices/lab_pin.sym} 10050 7590 0 0 {name=l3741 lab=_0331_}
C {devices/lab_pin.sym} 10170 7570 0 1 {name=l3742 lab=_0334_}
C {devices/lab_pin.sym} 10570 7550 0 0 {name=l3743 lab=rx_pcnt_10_}
C {devices/lab_pin.sym} 10570 7590 0 0 {name=l3744 lab=_0333_}
C {devices/lab_pin.sym} 10690 7570 0 1 {name=l3745 lab=_0336_}
C {devices/lab_pin.sym} 11090 7550 0 0 {name=l3746 lab=rx_pcnt_12_}
C {devices/lab_pin.sym} 11090 7590 0 0 {name=l3747 lab=_0337_}
C {devices/lab_pin.sym} 11210 7570 0 1 {name=l3748 lab=_0339_}
C {devices/lab_pin.sym} 11610 7550 0 0 {name=l3749 lab=rx_pcnt_13_}
C {devices/lab_pin.sym} 11610 7590 0 0 {name=l3750 lab=_0340_}
C {devices/lab_pin.sym} 11730 7570 0 1 {name=l3751 lab=_0341_}
C {devices/lab_pin.sym} 12130 7550 0 0 {name=l3752 lab=tx_bits_3_}
C {devices/lab_pin.sym} 12130 7590 0 0 {name=l3753 lab=_0386_}
C {devices/lab_pin.sym} 12250 7570 0 1 {name=l3754 lab=_0387_}
C {devices/lab_pin.sym} 12650 7550 0 0 {name=l3755 lab=u_rxf_wptr_0_}
C {devices/lab_pin.sym} 12650 7590 0 0 {name=l3756 lab=net65}
C {devices/lab_pin.sym} 12770 7570 0 1 {name=l3757 lab=_0459_}
C {devices/lab_pin.sym} 13170 7550 0 0 {name=l3758 lab=u_rxf_wptr_2_}
C {devices/lab_pin.sym} 13170 7590 0 0 {name=l3759 lab=_0462_}
C {devices/lab_pin.sym} 13290 7570 0 1 {name=l3760 lab=_0466_}
C {devices/lab_pin.sym} 13690 7550 0 0 {name=l3761 lab=u_txf_wptr_2_}
C {devices/lab_pin.sym} 13690 7590 0 0 {name=l3762 lab=_0436_}
C {devices/lab_pin.sym} 13810 7570 0 1 {name=l3763 lab=_0479_}
C {devices/lab_pin.sym} 14210 7550 0 0 {name=l3764 lab=rx_scnt_1_}
C {devices/lab_pin.sym} 14210 7590 0 0 {name=l3765 lab=rx_scnt_0_}
C {devices/lab_pin.sym} 14330 7570 0 1 {name=l3766 lab=_0487_}
C {devices/lab_pin.sym} 14730 7550 0 0 {name=l3767 lab=tx_pcnt_1_}
C {devices/lab_pin.sym} 14730 7590 0 0 {name=l3768 lab=tx_pcnt_0_}
C {devices/lab_pin.sym} 14850 7570 0 1 {name=l3769 lab=_0503_}
C {devices/lab_pin.sym} 15250 7550 0 0 {name=l3770 lab=_0256_}
C {devices/lab_pin.sym} 15250 7590 0 0 {name=l3771 lab=_0502_}
C {devices/lab_pin.sym} 15370 7570 0 1 {name=l3772 lab=_0505_}
C {devices/lab_pin.sym} 15770 7550 0 0 {name=l3773 lab=tx_pcnt_4_}
C {devices/lab_pin.sym} 15770 7590 0 0 {name=l3774 lab=_0507_}
C {devices/lab_pin.sym} 15890 7570 0 1 {name=l3775 lab=_0509_}
C {devices/lab_pin.sym} 16290 7550 0 0 {name=l3776 lab=net66}
C {devices/lab_pin.sym} 16290 7590 0 0 {name=l3777 lab=net58}
C {devices/lab_pin.sym} 16410 7570 0 1 {name=l3778 lab=_0511_}
C {devices/lab_pin.sym} 16810 7550 0 0 {name=l3779 lab=tx_pcnt_8_}
C {devices/lab_pin.sym} 16810 7590 0 0 {name=l3780 lab=_0517_}
C {devices/lab_pin.sym} 16930 7570 0 1 {name=l3781 lab=_0519_}
C {devices/lab_pin.sym} 17330 7550 0 0 {name=l3782 lab=tx_scnt_1_}
C {devices/lab_pin.sym} 17330 7590 0 0 {name=l3783 lab=tx_scnt_0_}
C {devices/lab_pin.sym} 17450 7570 0 1 {name=l3784 lab=_0534_}
C {devices/lab_pin.sym} 170 7850 0 0 {name=l3785 lab=tx_scnt_3_}
C {devices/lab_pin.sym} 170 7890 0 0 {name=l3786 lab=_0389_}
C {devices/lab_pin.sym} 290 7870 0 1 {name=l3787 lab=_0537_}
C {devices/lab_pin.sym} 690 7850 0 0 {name=l3788 lab=_0260_}
C {devices/lab_pin.sym} 690 7890 0 0 {name=l3789 lab=_0385_}
C {devices/lab_pin.sym} 810 7870 0 1 {name=l3790 lab=_0543_}
C {devices/lab_pin.sym} 1210 7850 0 0 {name=l3791 lab=_0446_}
C {devices/lab_pin.sym} 1210 7890 0 0 {name=l3792 lab=_0449_}
C {devices/lab_pin.sym} 1210 7930 0 0 {name=l3793 lab=_0450_}
C {devices/lab_pin.sym} 1330 7890 0 1 {name=l3794 lab=_0451_}
C {devices/lab_pin.sym} 1730 7850 0 0 {name=l3795 lab=_0447_}
C {devices/lab_pin.sym} 1730 7890 0 0 {name=l3796 lab=_0450_}
C {devices/lab_pin.sym} 1730 7930 0 0 {name=l3797 lab=_0452_}
C {devices/lab_pin.sym} 1850 7890 0 1 {name=l3798 lab=_0454_}
C {devices/lab_pin.sym} 2250 7850 0 0 {name=l3799 lab=rstate_1_}
C {devices/lab_pin.sym} 2250 7890 0 0 {name=l3800 lab=rstate_4_}
C {devices/lab_pin.sym} 2250 7930 0 0 {name=l3801 lab=rstate_2_}
C {devices/lab_pin.sym} 2370 7890 0 1 {name=l3802 lab=_0482_}
C {devices/lab_pin.sym} 2770 7850 0 0 {name=l3803 lab=tx_busy}
C {devices/lab_pin.sym} 2770 7890 0 0 {name=l3804 lab=_0347_}
C {devices/lab_pin.sym} 2770 7930 0 0 {name=l3805 lab=_0592_}
C {devices/lab_pin.sym} 2890 7890 0 1 {name=l3806 lab=_0593_}
C {devices/lab_pin.sym} 3290 7850 0 0 {name=l3807 lab=_0387_}
C {devices/lab_pin.sym} 3290 7890 0 0 {name=l3808 lab=_0391_}
C {devices/lab_pin.sym} 3290 7930 0 0 {name=l3809 lab=_0384_}
C {devices/lab_pin.sym} 3410 7890 0 1 {name=l3810 lab=_0392_}
C {devices/lab_pin.sym} 3810 7850 0 0 {name=l3811 lab=_0459_}
C {devices/lab_pin.sym} 3810 7890 0 0 {name=l3812 lab=u_rxf_wptr_2_}
C {devices/lab_pin.sym} 3810 7930 0 0 {name=l3813 lab=u_rxf_wptr_1_}
C {devices/lab_pin.sym} 3930 7890 0 1 {name=l3814 lab=_0222_}
C {devices/lab_pin.sym} 4330 7850 0 0 {name=l3815 lab=u_rxf_wptr_1_}
C {devices/lab_pin.sym} 4330 7890 0 0 {name=l3816 lab=_0459_}
C {devices/lab_pin.sym} 4330 7930 0 0 {name=l3817 lab=u_rxf_wptr_2_}
C {devices/lab_pin.sym} 4450 7890 0 1 {name=l3818 lab=_0223_}
C {devices/lab_pin.sym} 4850 7850 0 0 {name=l3819 lab=u_txf_count_0_}
C {devices/lab_pin.sym} 4850 7890 0 0 {name=l3820 lab=u_txf_count_1_}
C {devices/lab_pin.sym} 4850 7930 0 0 {name=l3821 lab=u_txf_count_2_}
C {devices/lab_pin.sym} 4850 7970 0 0 {name=l3822 lab=u_txf_count_3_}
C {devices/lab_pin.sym} 4970 7910 0 1 {name=l3823 lab=_0265_}
C {devices/lab_pin.sym} 5370 7850 0 0 {name=l3824 lab=u_rxf_count_0_}
C {devices/lab_pin.sym} 5370 7890 0 0 {name=l3825 lab=u_rxf_count_1_}
C {devices/lab_pin.sym} 5370 7930 0 0 {name=l3826 lab=u_rxf_count_2_}
C {devices/lab_pin.sym} 5370 7970 0 0 {name=l3827 lab=u_rxf_count_3_}
C {devices/lab_pin.sym} 5490 7910 0 1 {name=l3828 lab=_0306_}
C {devices/lab_pin.sym} 5890 7850 0 0 {name=l3829 lab=_0229_}
C {devices/lab_pin.sym} 5890 7890 0 0 {name=l3830 lab=u_rxf_wptr_2_}
C {devices/lab_pin.sym} 5890 7930 0 0 {name=l3831 lab=u_rxf_wptr_1_}
C {devices/lab_pin.sym} 5890 7970 0 0 {name=l3832 lab=net65}
C {devices/lab_pin.sym} 6010 7910 0 1 {name=l3833 lab=_0221_}
C {devices/lab_pin.sym} 6410 7850 0 0 {name=l3834 lab=u_txf_count_0_}
C {devices/lab_pin.sym} 6410 7890 0 0 {name=l3835 lab=u_txf_count_1_}
C {devices/lab_pin.sym} 6410 7930 0 0 {name=l3836 lab=u_txf_count_2_}
C {devices/lab_pin.sym} 6410 7970 0 0 {name=l3837 lab=u_txf_count_3_}
C {devices/lab_pin.sym} 6530 7910 0 1 {name=l3838 lab=_0264_}
C {devices/lab_pin.sym} 6930 7850 0 0 {name=l3839 lab=u_rxf_count_0_}
C {devices/lab_pin.sym} 6930 7890 0 0 {name=l3840 lab=u_rxf_count_1_}
C {devices/lab_pin.sym} 6930 7930 0 0 {name=l3841 lab=u_rxf_count_2_}
C {devices/lab_pin.sym} 6930 7970 0 0 {name=l3842 lab=u_rxf_count_3_}
C {devices/lab_pin.sym} 7050 7910 0 1 {name=l3843 lab=_0304_}
C {devices/lab_pin.sym} 7450 7850 0 0 {name=l3844 lab=u_txf_count_0_}
C {devices/lab_pin.sym} 7450 7890 0 0 {name=l3845 lab=u_txf_count_1_}
C {devices/lab_pin.sym} 7450 7930 0 0 {name=l3846 lab=net24}
C {devices/lab_pin.sym} 7450 7970 0 0 {name=l3847 lab=_0346_}
C {devices/lab_pin.sym} 7570 7910 0 1 {name=l3848 lab=_0474_}
C {devices/lab_pin.sym} 7970 7850 0 0 {name=l3849 lab=_0229_}
C {devices/lab_pin.sym} 7970 7890 0 0 {name=l3850 lab=u_rxf_wptr_1_}
C {devices/lab_pin.sym} 7970 7930 0 0 {name=l3851 lab=net65}
C {devices/lab_pin.sym} 7970 7970 0 0 {name=l3852 lab=u_rxf_wptr_2_}
C {devices/lab_pin.sym} 8090 7910 0 1 {name=l3853 lab=_0224_}
C {devices/lab_pin.sym} 8490 7850 0 0 {name=l3854 lab=_0378_}
C {devices/lab_pin.sym} 8490 7890 0 0 {name=l3855 lab=_0377_}
C {devices/lab_pin.sym} 8490 7930 0 0 {name=l3856 lab=_0376_}
C {devices/lab_pin.sym} 8490 7970 0 0 {name=l3857 lab=_0368_}
C {devices/lab_pin.sym} 8610 7910 0 1 {name=l3858 lab=_0379_}
C {devices/lab_pin.sym} 9010 7850 0 0 {name=l3859 lab=net2}
C {devices/lab_pin.sym} 9010 7890 0 0 {name=l3860 lab=tx_pcnt_10_}
C {devices/lab_pin.sym} 9130 7870 0 1 {name=l3861 lab=_0367_}
C {devices/lab_pin.sym} 9530 7850 0 0 {name=l3862 lab=net303}
C {devices/lab_pin.sym} 9530 7890 0 0 {name=l3863 lab=_0446_}
C {devices/lab_pin.sym} 9650 7870 0 1 {name=l3864 lab=_0061_}
C {devices/lab_pin.sym} 10050 7850 0 0 {name=l3865 lab=u_rxf_count_1_}
C {devices/lab_pin.sym} 10050 7890 0 0 {name=l3866 lab=_0445_}
C {devices/lab_pin.sym} 10170 7870 0 1 {name=l3867 lab=_0448_}
C {devices/lab_pin.sym} 10570 7850 0 0 {name=l3868 lab=u_rxf_count_2_}
C {devices/lab_pin.sym} 10570 7890 0 0 {name=l3869 lab=_0445_}
C {devices/lab_pin.sym} 10690 7870 0 1 {name=l3870 lab=_0452_}
C {devices/lab_pin.sym} 11090 7850 0 0 {name=l3871 lab=_0247_}
C {devices/lab_pin.sym} 11090 7890 0 0 {name=l3872 lab=_0467_}
C {devices/lab_pin.sym} 11210 7870 0 1 {name=l3873 lab=_0070_}
C {devices/lab_pin.sym} 11610 7850 0 0 {name=l3874 lab=u_txf_count_0_}
C {devices/lab_pin.sym} 11610 7890 0 0 {name=l3875 lab=_0471_}
C {devices/lab_pin.sym} 11730 7870 0 1 {name=l3876 lab=_0472_}
C {devices/lab_pin.sym} 12130 7850 0 0 {name=l3877 lab=net290}
C {devices/lab_pin.sym} 12130 7890 0 0 {name=l3878 lab=_0476_}
C {devices/lab_pin.sym} 12250 7870 0 1 {name=l3879 lab=_0074_}
C {devices/lab_pin.sym} 12650 7850 0 0 {name=l3880 lab=net291}
C {devices/lab_pin.sym} 12650 7890 0 0 {name=l3881 lab=_0457_}
C {devices/lab_pin.sym} 12770 7870 0 1 {name=l3882 lab=_0064_}
C {devices/lab_pin.sym} 13170 7850 0 0 {name=l3883 lab=net80}
C {devices/lab_pin.sym} 13170 7890 0 0 {name=l3884 lab=_0443_}
C {devices/lab_pin.sym} 13290 7870 0 1 {name=l3885 lab=_0068_}
C {devices/lab_pin.sym} 13690 7850 0 0 {name=l3886 lab=net326}
C {devices/lab_pin.sym} 13690 7890 0 0 {name=l3887 lab=_0470_}
C {devices/lab_pin.sym} 13810 7870 0 1 {name=l3888 lab=_0071_}
C {devices/lab_pin.sym} 14210 7850 0 0 {name=l3889 lab=u_txf_count_1_}
C {devices/lab_pin.sym} 14210 7890 0 0 {name=l3890 lab=_0469_}
C {devices/lab_pin.sym} 14330 7870 0 1 {name=l3891 lab=_0471_}
C {devices/lab_pin.sym} 14730 7850 0 0 {name=l3892 lab=net297}
C {devices/lab_pin.sym} 14730 7890 0 0 {name=l3893 lab=_0475_}
C {devices/lab_pin.sym} 14850 7870 0 1 {name=l3894 lab=_0073_}
C {devices/lab_pin.sym} 15250 7850 0 0 {name=l3895 lab=net72}
C {devices/lab_pin.sym} 15250 7890 0 0 {name=l3896 lab=_0346_}
C {devices/lab_pin.sym} 15370 7870 0 1 {name=l3897 lab=_0078_}
C {devices/lab_pin.sym} 15770 7850 0 0 {name=l3898 lab=u_txf_rptr_2_}
C {devices/lab_pin.sym} 15770 7890 0 0 {name=l3899 lab=_0480_}
C {devices/lab_pin.sym} 15890 7870 0 1 {name=l3900 lab=_0080_}
