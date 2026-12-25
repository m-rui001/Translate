// 图 17.23 线粒体蛋白转运机制
#import "_kit.typ": *

#fig(1275, 959, (u, P) => {
  let fs(n) = fpt(n, u) * 0.7015
  let red = rgb(235, 20, 20)
  let blu = rgb(20, 40, 220)
  let org = rgb(240, 110, 40)
  let grn = rgb(40, 130, 20)
  txt(P(640, 48), "线粒体蛋白质输入", size: fs(62), weight: "bold")
  // 步骤 1 文字
  txt(P(20, 100), "1.", size: fs(40), weight: "bold", anchor: "left")
  txt(P(65, 100), "线粒体蛋白质", size: fs(40), weight: "bold", fill: red, anchor: "left")
  txt(P(65, 140), "绑定", size: fs(40), weight: "bold", anchor: "left")
  txt(P(160, 140), "受体", size: fs(40), weight: "bold", fill: blu, anchor: "left")
  txt(P(345, 140), "在外膜上", size: fs(40), weight: "bold", anchor: "left")
  // 顶部折叠蛋白（红色曲线）
  let prot_top = ((230, 240), (190, 220), (175, 250), (185, 285), (220, 300), (250, 280), (270, 255), (300, 250), (320, 280), (305, 315), (270, 325), (300, 340), (330, 330), (335, 300))
  poly(prot_top.map(t => P(t.at(0), t.at(1))), lw: 5pt, color: red)
  // 延伸部分 + 信号肽（绿）
  poly((P(335, 300), P(330, 345), P(315, 385), P(300, 410)), lw: 5pt, color: red)
  seg(P(300, 410), P(282, 440), lw: 7pt, color: grn)
  // 绿色信号肽标注与箭头
  txtl(P(60, 315), ("信号", "肽"), size: fs(38), lh: 1.02, weight: "bold", fill: rgb(50, 90, 40), style: "italic")
  arrow(P(195, 345), P(285, 420), lw: 2pt, color: black, head: 12)
  // 受体（蓝色漏斗）
  poly((P(235, 420), P(325, 420), P(290, 515), P(265, 515)), close: true, fill: rgb(20, 30, 220), color: rgb(20, 30, 220), lw: 1pt)
  txt(P(282, 560), "受体", size: fs(42), weight: "bold", fill: blu)
  // 线粒体膜曲线
  let cm = ((15, 440), (150, 520), (280, 560), (450, 540), (700, 610), (920, 690), (1120, 790), (1230, 860))
  poly(cm.map(t => P(t.at(0), t.at(1))), lw: 1.5pt, color: rgb(120, 120, 120))
  txtl(P(15, 505), ("嵴", "膜", "(CM)"), size: fs(32), lh: 1.02, weight: "bold", anchor: "left")
  let om = ((530, 440), (700, 490), (850, 560), (980, 650), (1100, 740), (1230, 810))
  poly(om.map(t => P(t.at(0), t.at(1))), lw: 1.5pt, color: rgb(120, 120, 120))
  txtl(P(1100, 500), ("外层", "膜", "(OM)"), size: fs(34), lh: 1.05, weight: "bold", rot: 40deg)
  txt(P(1040, 355), "胞质", size: fs(50), weight: "bold")
  txt(P(55, 720), "基质", size: fs(50), weight: "bold", anchor: "left")
  // 步骤 2
  txt(P(345, 225), "2. HSP70 结合结合，", size: fs(40), weight: "bold", anchor: "left")
  txt(P(400, 260), "线粒体蛋白质", size: fs(40), weight: "bold", fill: red, anchor: "left")
  arrow(P(350, 285), P(675, 345), lw: 3pt, color: black, head: 16)
  txt(P(860, 260), "HSP70:", size: fs(44), weight: "bold")
  // HSP70 黑色弧
  let arc70(x, y) = {
    arc(P(x, y), 26, 22, 185, 355, lw: 5pt, color: black)
  }
  arc70(710, 345); arc70(780, 360); arc70(860, 345); arc70(920, 340)
  seg(P(720, 330), P(740, 300), lw: 1.5pt, color: black)
  seg(P(800, 330), P(810, 295), lw: 1.5pt, color: black)
  seg(P(870, 330), P(860, 300), lw: 1.5pt, color: black)
  seg(P(925, 325), P(930, 305), lw: 1.5pt, color: black)
  // 红色蛋白链（从顶部一直穿过膜）
  let chain = ((720, 320), (700, 380), (710, 420), (745, 440), (750, 480), (720, 520), (700, 560), (715, 610), (740, 650), (735, 700), (710, 730), (690, 765), (700, 800), (730, 820), (760, 835))
  poly(chain.map(t => P(t.at(0), t.at(1))), lw: 5pt, color: red, close: false)
  // 膜接触蛋白（橙色椭圆）
  for (x, y, rot) in ((690, 415, -15), (700, 490, -10), (740, 420, 10), (748, 490, 5)) {
    oval(P(x, y), 16, 40, fill: org, color: rgb(170, 50, 10), lw: 1.5pt)
  }
  txtl(P(900, 415), ("膜", "接触", "蛋白质"), size: fs(34), lh: 1.05, weight: "bold", fill: org)
  seg(P(820, 425), P(755, 430), lw: 1.5pt, color: black)
  seg(P(820, 465), P(755, 465), lw: 1.5pt, color: black)
  // 步骤 3
  txt(P(320, 415), "3.", size: fs(40), weight: "bold", anchor: "left")
  txt(P(370, 415), "展开", size: fs(40), weight: "bold", anchor: "left")
  txt(P(570, 415), "蛋白质", size: fs(40), weight: "bold", fill: red, anchor: "left")
  txt(P(370, 450), "移入", size: fs(40), weight: "bold", anchor: "left")
  txt(P(370, 485), "线粒体", size: fs(40), weight: "bold", anchor: "left")
  // 信号肽（绿色，在下方链末端）
  seg(P(760, 835), P(790, 830), lw: 7pt, color: grn)
  txt(P(800, 780), "信号肽", size: fs(40), weight: "bold", fill: rgb(40, 110, 20), style: "italic")
  // 步骤 4
  txt(P(840, 700), "4.", size: fs(40), weight: "bold", anchor: "left")
  txt(P(890, 700), "线粒体信号", size: fs(40), weight: "bold", anchor: "left")
  txt(P(890, 735), "肽酶切割", size: fs(40), weight: "bold", anchor: "left")
  txt(P(845, 770), "信号肽", size: fs(40), weight: "bold", fill: rgb(40, 110, 20), anchor: "left")
  // 裂解箭头与游离绿肽
  arrow(P(790, 790), P(895, 850), lw: 3pt, color: black, head: 14)
  seg(P(905, 855), P(935, 845), lw: 7pt, color: grn)
  seg(P(935, 845), P(930, 820), lw: 7pt, color: grn)
  // 基质内 HSP70（黑色弧）与蛋白重折叠
  let arc70b(x, y) = { arc(P(x, y), 30, 24, 185, 355, lw: 5pt, color: black) }
  arc70b(335, 640); arc70b(370, 625); arc70b(455, 620); arc70b(510, 635); arc70b(330, 670)
  arrow(P(315, 655), P(320, 725), lw: 3pt, color: black, head: 12)
  arrow(P(350, 655), P(410, 725), lw: 3pt, color: black, head: 12)
  // 底部重折叠红色蛋白团
  let fold = ((300, 750), (250, 740), (220, 780), (240, 830), (290, 850), (350, 860), (410, 840), (440, 810), (430, 785), (400, 800), (420, 830), (380, 845), (330, 820), (290, 810), (255, 825), (265, 790), (310, 780), (350, 800), (370, 825))
  poly(fold.map(t => P(t.at(0), t.at(1))), lw: 5pt, color: red)
  // HSP70 底部弧
  let arc70c(x, y) = { arc(P(x, y), 30, 24, 185, 355, lw: 5pt, color: black) }
  arc70c(250, 880); arc70c(310, 895); arc70c(370, 890); arc70c(420, 870); arc70c(280, 900)
  // 步骤 5 文字
  txt(P(480, 760), "5. 线粒体", size: fs(40), weight: "bold", anchor: "left")
  txt(P(525, 795), "HSP70 实现", size: fs(40), weight: "bold", anchor: "left")
  txt(P(510, 830), "蛋白质重折叠", size: fs(40), weight: "bold", anchor: "left")
  // 箭头从链到重折叠
  bez((P(930, 700), P(910, 760), P(790, 890), P(640, 895)), lw: 3pt, color: black)
  arrow(P(655, 895), P(635, 895), lw: 3pt, color: black, head: 14)
})
