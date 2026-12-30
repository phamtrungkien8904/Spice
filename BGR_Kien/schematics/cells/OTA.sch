v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 70 210 70 100 {}
N 70 450 70 360 {}
N 70 300 70 210 {}
N 70 360 70 330 {}
N 70 210 160 210 {}
N 110 330 160 330 {}
N 160 330 160 210 {}
N 70 450 220 450 {}
N 220 290 220 -0 {}
N 220 -60 220 -120 {}
N 220 350 220 290 {}
N 220 450 220 410 {}
N 220 -30 220 -60 {}
N 220 410 220 380 {}
N 260 -30 320 -30 {}
N 320 60 320 -30 {}
N 220 290 340 290 {}
N 260 380 340 380 {}
N 340 380 340 290 {}
N 300 160 380 160 {}
N 320 -30 380 -30 {}
N 220 -120 420 -120 {}
N 320 60 420 60 {}
N 420 130 420 60 {}
N 420 60 420 -0 {}
N 420 -60 420 -120 {}
N 420 240 420 190 {}
N 420 -30 420 -60 {}
N 160 330 510 330 {}
N 220 450 550 450 {}
T {VSS} 520 443 0 0 0.23 0.23 {layer=1}
N 420 240 550 240 {}
N 550 450 550 360 {}
N 550 300 550 240 {}
N 550 360 550 330 {}
T {VSS} 550 170 0 0 0.23 0.23 {layer=1}
N 420 160 670 160 {}
N 420 -120 670 -120 {}
N 550 240 670 240 {}
N 670 130 670 60 {}
N 670 60 670 -0 {}
N 670 -60 670 -120 {}
N 670 240 670 190 {}
N 670 -30 670 -60 {}
N 670 60 770 60 {}
N 710 -30 770 -30 {}
N 770 60 770 -30 {}
N 710 160 780 160 {}
N 340 380 820 380 {}
N 770 -30 820 -30 {}
N 550 450 860 450 {}
N 670 -120 860 -120 {}
N 860 350 860 110 {}
N 860 110 860 -0 {}
N 860 -60 860 -120 {}
N 860 450 860 410 {}
N 860 410 860 380 {}
N 860 -30 860 -60 {}
N 860 -120 950 -120 {}
N 860 110 960 110 {}
N 860 450 970 450 {}
N 410 -260 420 -260 {}
N 420 -260 420 -270 {}
N 360 -270 420 -270 {}
N 360 -230 360 -270 {}
N 360 -230 370 -230 {}
N 410 -200 410 -230 {}
N 410 -190 410 -200 {}
N 360 -190 410 -190 {}
N 360 -190 360 -230 {}
N 420 -190 420 -260 {}
N 410 -190 420 -190 {}
N 520 -260 530 -260 {}
N 530 -200 530 -230 {}
N 520 -200 530 -200 {}
N 520 -260 520 -270 {}
N 470 -270 520 -270 {}
N 470 -230 470 -270 {}
N 470 -230 480 -230 {}
N 480 -190 480 -230 {}
N 480 -190 520 -190 {}
N 520 -190 520 -200 {}
N 530 -230 530 -260 {}
N 520 -230 530 -230 {}
N 570 -230 580 -230 {}
N 570 -230 570 -270 {}
N 570 -270 630 -270 {}
N 630 -260 630 -270 {}
N 620 -260 630 -260 {}
N 620 -230 620 -260 {}
N 620 -200 620 -230 {}
N 630 -200 630 -260 {}
N 620 -200 630 -200 {}
N 570 -190 570 -230 {}
N 570 -190 620 -190 {}
N 620 -190 620 -200 {}
N 680 -230 690 -230 {}
N 680 -190 680 -230 {}
N 680 -190 740 -190 {}
N 740 -190 740 -200 {}
N 730 -200 740 -200 {}
N 730 -230 740 -230 {}
N 740 -200 740 -230 {}
N 730 -260 740 -260 {}
N 740 -230 740 -260 {}
N 680 -230 680 -270 {}
N 680 -270 740 -270 {}
N 740 -260 740 -270 {}
T {VDD} 390 -277 0 0 0.23 0.23 {layer=1}
T {VSS} 500 -277 0 0 0.23 0.23 {layer=1}
T {VSS} 600 -277 0 0 0.23 0.23 {layer=1}
T {VSS} 710 -277 0 0 0.23 0.23 {layer=1}
C {devices/ipin.sym} 780 160 0 1 {name=PIN2 lab=VINP}
C {devices/ipin.sym} 300 160 0 0 {name=PIN1 lab=VINN}
C {devices/ipin.sym} 70 100 1 0 {name=PIN5 lab=IBIAS}
C {pdk/symbols/gpdk090_nmos2v.sym} 690 -230 0 0 {name=M11 as=300f ad=300f ps=2.6u pd=2.6u w=1u l=5u m=4}
C {pdk/symbols/gpdk090_nmos2v.sym} 580 -230 0 0 {name=M10 as=300f ad=300f ps=2.6u pd=2.6u w=1u l=1u m=4}
C {pdk/symbols/gpdk090_nmos2v.sym} 480 -230 0 0 {name=M9 as=900f ad=900f ps=6.6u pd=6.6u w=3u l=1u m=4}
C {pdk/symbols/gpdk090_nmos2v.sym} 820 380 0 0 {name=M8 as=300f ad=300f ps=2.6u pd=2.6u w=1u l=5u m=2}
C {pdk/symbols/gpdk090_nmos2v.sym} 710 160 0 1 {name=M2 as=900f ad=900f ps=6.6u pd=6.6u w=3u l=1u m=2}
C {pdk/symbols/gpdk090_nmos2v.sym} 510 330 0 0 {name=MB as=300f ad=300f ps=2.6u pd=2.6u w=1u l=1u m=4}
C {pdk/symbols/gpdk090_nmos2v.sym} 380 160 0 0 {name=M1 as=900f ad=900f ps=6.6u pd=6.6u w=3u l=1u m=2}
C {pdk/symbols/gpdk090_nmos2v.sym} 260 380 0 1 {name=M7 as=300f ad=300f ps=2.6u pd=2.6u w=1u l=5u m=2}
C {pdk/symbols/gpdk090_nmos2v.sym} 110 330 0 1 {name=M00 as=300f ad=300f ps=2.6u pd=2.6u w=1u l=1u m=2}
C {pdk/symbols/gpdk090_pmos2v.sym} 370 -230 0 0 {name=M0 as=750f ad=750f ps=5.6u pd=5.6u w=2.5u l=1u m=4}
C {pdk/symbols/gpdk090_pmos2v.sym} 820 -30 0 0 {name=M6 as=750f ad=750f ps=5.6u pd=5.6u w=2.5u l=1u m=4}
C {pdk/symbols/gpdk090_pmos2v.sym} 710 -30 0 1 {name=M4 as=750f ad=750f ps=5.6u pd=5.6u w=2.5u l=1u m=4}
C {pdk/symbols/gpdk090_pmos2v.sym} 380 -30 0 0 {name=M3 as=750f ad=750f ps=5.6u pd=5.6u w=2.5u l=1u m=4}
C {pdk/symbols/gpdk090_pmos2v.sym} 260 -30 0 1 {name=M5 as=750f ad=750f ps=5.6u pd=5.6u w=2.5u l=1u m=4}
C {devices/opin.sym} 960 110 0 0 {name=PIN0 lab=VOUT}
C {devices/iopin.sym} 970 450 0 1 {name=PIN4 lab=VSS}
C {devices/iopin.sym} 950 -120 0 1 {name=PIN3 lab=VDD}
C {schematics/support/oa_net.sym} 70 450 0 0 {name=oa1 lab=VSS}
C {schematics/support/oa_net.sym} 70 360 0 0 {name=oa2 lab=VSS}
C {schematics/support/oa_net.sym} 70 330 0 0 {name=oa3 lab=VSS}
C {schematics/support/oa_net.sym} 70 300 0 0 {name=oa4 lab=IBIAS}
C {schematics/support/oa_net.sym} 70 210 0 0 {name=oa5 lab=IBIAS}
C {schematics/support/oa_net.sym} 70 100 0 0 {name=oa6 lab=IBIAS}
C {schematics/support/oa_net.sym} 110 330 0 0 {name=oa7 lab=IBIAS}
C {schematics/support/oa_net.sym} 160 330 0 0 {name=oa8 lab=IBIAS}
C {schematics/support/oa_net.sym} 160 210 0 0 {name=oa9 lab=IBIAS}
C {schematics/support/oa_net.sym} 220 450 0 0 {name=oa10 lab=VSS}
C {schematics/support/oa_net.sym} 220 410 0 0 {name=oa11 lab=VSS}
C {schematics/support/oa_net.sym} 220 380 0 0 {name=oa12 lab=VSS}
C {schematics/support/oa_net.sym} 220 350 0 0 {name=oa13 lab=net100}
C {schematics/support/oa_net.sym} 220 290 0 0 {name=oa14 lab=net100}
C {schematics/support/oa_net.sym} 220 -0 0 0 {name=oa15 lab=net100}
C {schematics/support/oa_net.sym} 220 -30 0 0 {name=oa16 lab=VDD}
C {schematics/support/oa_net.sym} 220 -60 0 0 {name=oa17 lab=VDD}
C {schematics/support/oa_net.sym} 220 -120 0 0 {name=oa18 lab=VDD}
C {schematics/support/oa_net.sym} 260 380 0 0 {name=oa19 lab=net100}
C {schematics/support/oa_net.sym} 260 -30 0 0 {name=oa20 lab=net101}
C {schematics/support/oa_net.sym} 300 160 0 0 {name=oa21 lab=VINN}
C {schematics/support/oa_net.sym} 320 60 0 0 {name=oa22 lab=net101}
C {schematics/support/oa_net.sym} 320 -30 0 0 {name=oa23 lab=net101}
C {schematics/support/oa_net.sym} 340 380 0 0 {name=oa24 lab=net100}
C {schematics/support/oa_net.sym} 340 290 0 0 {name=oa25 lab=net100}
C {schematics/support/oa_net.sym} 360 -190 0 0 {name=oa26 lab=VDD}
C {schematics/support/oa_net.sym} 360 -230 0 0 {name=oa27 lab=VDD}
C {schematics/support/oa_net.sym} 360 -270 0 0 {name=oa28 lab=VDD}
C {schematics/support/oa_net.sym} 370 -230 0 0 {name=oa29 lab=VDD}
C {schematics/support/oa_net.sym} 380 160 0 0 {name=oa30 lab=VINN}
C {schematics/support/oa_net.sym} 380 -30 0 0 {name=oa31 lab=net101}
C {schematics/support/oa_net.sym} 410 -190 0 0 {name=oa32 lab=VDD}
C {schematics/support/oa_net.sym} 410 -200 0 0 {name=oa33 lab=VDD}
C {schematics/support/oa_net.sym} 410 -230 0 0 {name=oa34 lab=VDD}
C {schematics/support/oa_net.sym} 410 -260 0 0 {name=oa35 lab=VDD}
C {schematics/support/oa_net.sym} 420 240 0 0 {name=oa36 lab=net95}
C {schematics/support/oa_net.sym} 420 190 0 0 {name=oa37 lab=net95}
C {schematics/support/oa_net.sym} 420 160 0 0 {name=oa38 lab=VSS}
C {schematics/support/oa_net.sym} 420 130 0 0 {name=oa39 lab=net101}
C {schematics/support/oa_net.sym} 420 60 0 0 {name=oa40 lab=net101}
C {schematics/support/oa_net.sym} 420 -0 0 0 {name=oa41 lab=net101}
C {schematics/support/oa_net.sym} 420 -30 0 0 {name=oa42 lab=VDD}
C {schematics/support/oa_net.sym} 420 -60 0 0 {name=oa43 lab=VDD}
C {schematics/support/oa_net.sym} 420 -120 0 0 {name=oa44 lab=VDD}
C {schematics/support/oa_net.sym} 420 -190 0 0 {name=oa45 lab=VDD}
C {schematics/support/oa_net.sym} 420 -260 0 0 {name=oa46 lab=VDD}
C {schematics/support/oa_net.sym} 420 -270 0 0 {name=oa47 lab=VDD}
C {schematics/support/oa_net.sym} 470 -230 0 0 {name=oa48 lab=VSS}
C {schematics/support/oa_net.sym} 470 -270 0 0 {name=oa49 lab=VSS}
C {schematics/support/oa_net.sym} 480 -190 0 0 {name=oa50 lab=VSS}
C {schematics/support/oa_net.sym} 480 -230 0 0 {name=oa51 lab=VSS}
C {schematics/support/oa_net.sym} 510 330 0 0 {name=oa52 lab=IBIAS}
C {schematics/support/oa_net.sym} 520 -190 0 0 {name=oa53 lab=VSS}
C {schematics/support/oa_net.sym} 520 -200 0 0 {name=oa54 lab=VSS}
C {schematics/support/oa_net.sym} 520 -230 0 0 {name=oa55 lab=VSS}
C {schematics/support/oa_net.sym} 520 -260 0 0 {name=oa56 lab=VSS}
C {schematics/support/oa_net.sym} 520 -270 0 0 {name=oa57 lab=VSS}
C {schematics/support/oa_net.sym} 530 -200 0 0 {name=oa58 lab=VSS}
C {schematics/support/oa_net.sym} 530 -230 0 0 {name=oa59 lab=VSS}
C {schematics/support/oa_net.sym} 530 -260 0 0 {name=oa60 lab=VSS}
C {schematics/support/oa_net.sym} 550 450 0 0 {name=oa61 lab=VSS}
C {schematics/support/oa_net.sym} 550 360 0 0 {name=oa62 lab=VSS}
C {schematics/support/oa_net.sym} 550 330 0 0 {name=oa63 lab=VSS}
C {schematics/support/oa_net.sym} 550 300 0 0 {name=oa64 lab=net95}
C {schematics/support/oa_net.sym} 550 240 0 0 {name=oa65 lab=net95}
C {schematics/support/oa_net.sym} 570 -190 0 0 {name=oa66 lab=VSS}
C {schematics/support/oa_net.sym} 570 -230 0 0 {name=oa67 lab=VSS}
C {schematics/support/oa_net.sym} 570 -270 0 0 {name=oa68 lab=VSS}
C {schematics/support/oa_net.sym} 580 -230 0 0 {name=oa69 lab=VSS}
C {schematics/support/oa_net.sym} 620 -190 0 0 {name=oa70 lab=VSS}
C {schematics/support/oa_net.sym} 620 -200 0 0 {name=oa71 lab=VSS}
C {schematics/support/oa_net.sym} 620 -230 0 0 {name=oa72 lab=VSS}
C {schematics/support/oa_net.sym} 620 -260 0 0 {name=oa73 lab=VSS}
C {schematics/support/oa_net.sym} 630 -200 0 0 {name=oa74 lab=VSS}
C {schematics/support/oa_net.sym} 630 -260 0 0 {name=oa75 lab=VSS}
C {schematics/support/oa_net.sym} 630 -270 0 0 {name=oa76 lab=VSS}
C {schematics/support/oa_net.sym} 670 240 0 0 {name=oa77 lab=net95}
C {schematics/support/oa_net.sym} 670 190 0 0 {name=oa78 lab=net95}
C {schematics/support/oa_net.sym} 670 160 0 0 {name=oa79 lab=VSS}
C {schematics/support/oa_net.sym} 670 130 0 0 {name=oa80 lab=net98}
C {schematics/support/oa_net.sym} 670 60 0 0 {name=oa81 lab=net98}
C {schematics/support/oa_net.sym} 670 -0 0 0 {name=oa82 lab=net98}
C {schematics/support/oa_net.sym} 670 -30 0 0 {name=oa83 lab=VDD}
C {schematics/support/oa_net.sym} 670 -60 0 0 {name=oa84 lab=VDD}
C {schematics/support/oa_net.sym} 670 -120 0 0 {name=oa85 lab=VDD}
C {schematics/support/oa_net.sym} 680 -190 0 0 {name=oa86 lab=VSS}
C {schematics/support/oa_net.sym} 680 -230 0 0 {name=oa87 lab=VSS}
C {schematics/support/oa_net.sym} 680 -270 0 0 {name=oa88 lab=VSS}
C {schematics/support/oa_net.sym} 690 -230 0 0 {name=oa89 lab=VSS}
C {schematics/support/oa_net.sym} 710 160 0 0 {name=oa90 lab=VINP}
C {schematics/support/oa_net.sym} 710 -30 0 0 {name=oa91 lab=net98}
C {schematics/support/oa_net.sym} 730 -200 0 0 {name=oa92 lab=VSS}
C {schematics/support/oa_net.sym} 730 -230 0 0 {name=oa93 lab=VSS}
C {schematics/support/oa_net.sym} 730 -260 0 0 {name=oa94 lab=VSS}
C {schematics/support/oa_net.sym} 740 -190 0 0 {name=oa95 lab=VSS}
C {schematics/support/oa_net.sym} 740 -200 0 0 {name=oa96 lab=VSS}
C {schematics/support/oa_net.sym} 740 -230 0 0 {name=oa97 lab=VSS}
C {schematics/support/oa_net.sym} 740 -260 0 0 {name=oa98 lab=VSS}
C {schematics/support/oa_net.sym} 740 -270 0 0 {name=oa99 lab=VSS}
C {schematics/support/oa_net.sym} 770 60 0 0 {name=oa100 lab=net98}
C {schematics/support/oa_net.sym} 770 -30 0 0 {name=oa101 lab=net98}
C {schematics/support/oa_net.sym} 780 160 0 0 {name=oa102 lab=VINP}
C {schematics/support/oa_net.sym} 820 380 0 0 {name=oa103 lab=net100}
C {schematics/support/oa_net.sym} 820 -30 0 0 {name=oa104 lab=net98}
C {schematics/support/oa_net.sym} 860 450 0 0 {name=oa105 lab=VSS}
C {schematics/support/oa_net.sym} 860 410 0 0 {name=oa106 lab=VSS}
C {schematics/support/oa_net.sym} 860 380 0 0 {name=oa107 lab=VSS}
C {schematics/support/oa_net.sym} 860 350 0 0 {name=oa108 lab=VOUT}
C {schematics/support/oa_net.sym} 860 110 0 0 {name=oa109 lab=VOUT}
C {schematics/support/oa_net.sym} 860 -0 0 0 {name=oa110 lab=VOUT}
C {schematics/support/oa_net.sym} 860 -30 0 0 {name=oa111 lab=VDD}
C {schematics/support/oa_net.sym} 860 -60 0 0 {name=oa112 lab=VDD}
C {schematics/support/oa_net.sym} 860 -120 0 0 {name=oa113 lab=VDD}
C {schematics/support/oa_net.sym} 950 -120 0 0 {name=oa114 lab=VDD}
C {schematics/support/oa_net.sym} 960 110 0 0 {name=oa115 lab=VOUT}
C {schematics/support/oa_net.sym} 970 450 0 0 {name=oa116 lab=VSS}
