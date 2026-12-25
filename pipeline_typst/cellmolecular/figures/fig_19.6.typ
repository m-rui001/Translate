// 图 19.6 标记有丝分裂细胞百分比随追逐时间的变化曲线
#import "_kit.typ": *

#fig(1008, 512, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5838
  let blue = rgb(20, 60, 220)
  let pur = rgb(190, 20, 190)
  let red = rgb(235, 20, 20)
  txt(P(505, 45), "Plot the # of labeled mitotic cells vs chase time:", size: fs(46), weight: "bold")
  // 蓝色强调部分用蓝色单独叠加
  txt(P(505, 45), "标记的有丝分裂细胞", size: fs(46), weight: "bold", fill: blue)
  // 坐标轴
  seg(P(225, 92), P(225, 430), lw: 2pt, color: black)
  seg(P(225, 430), P(915, 430), lw: 2pt, color: black)
  // 曲线：两个峰
  let curve_pts = (
    (228, 425), (255, 420), (280, 405), (300, 360), (315, 270), (330, 180), (350, 125), (375, 100), (400, 105),
    (425, 150), (445, 240), (460, 330), (480, 400), (505, 418), (545, 420), (600, 421), (650, 420), (670, 390),
    (685, 300), (700, 200), (720, 130), (745, 95), (770, 90), (795, 110), (815, 170), (830, 270), (845, 355),
    (865, 410), (890, 418), (930, 420),
  )
  poly(curve_pts.map(t => P(t.at(0), t.at(1))), lw: 4pt, color: blue)
  // 右侧收尾
  poly((P(895, 420), P(940, 420)), lw: 4pt, color: blue)
  // Y 轴标签
  txt(P(50, 200), "标记的百分比", size: fs(38), weight: "bold")
  txt(P(50, 245), "有丝分裂细胞", size: fs(38), weight: "bold", style: "italic")
  // 5' pulse 标注与弧线箭头
  txtl(P(110, 340), ("5’脉冲", "与 ³H-T"), size: fs(32), lh: 1.08, weight: "bold", anchor: "left")
  txt(P(205, 365), "³H-T", size: fs(34), weight: "bold", fill: red, anchor: "left")
  bez((P(150, 370), P(205, 385), P(240, 405), P(255, 420)), lw: 3pt, color: black)
  arrow(P(248, 414), P(262, 425), lw: 3pt, color: black, head: 12)
  // 紫色标记
  // 1 小括号（脉冲期）
  seg(P(255, 385), P(255, 398), lw: 4pt, color: pur)
  seg(P(255, 398), P(290, 398), lw: 4pt, color: pur)
  seg(P(290, 398), P(290, 385), lw: 4pt, color: pur)
  seg(P(272, 398), P(272, 410), lw: 4pt, color: pur)
  txt(P(265, 350), "1", size: fs(44), weight: "bold", fill: pur)
  // 2 水平双向箭头（峰间距）
  seg(P(395, 120), P(395, 175), lw: 4pt, color: pur)
  seg(P(780, 105), P(780, 165), lw: 4pt, color: pur)
  seg(P(398, 145), P(778, 145), lw: 4pt, color: pur)
  arrow(P(410, 145), P(395, 145), lw: 4pt, color: pur, head: 14)
  arrow(P(766, 145), P(781, 145), lw: 4pt, color: pur, head: 14)
  txt(P(590, 135), "2", size: fs(46), weight: "bold", fill: pur)
  // 3 与 4 水平箭头
  seg(P(305, 390), P(305, 420), lw: 4pt, color: pur)
  seg(P(490, 390), P(490, 420), lw: 4pt, color: pur)
  seg(P(308, 402), P(488, 402), lw: 4pt, color: pur)
  arrow(P(332, 402), P(306, 402), lw: 4pt, color: pur, head: 14)
  arrow(P(465, 402), P(490, 402), lw: 4pt, color: pur, head: 14)
  txt(P(400, 392), "3", size: fs(42), weight: "bold", fill: pur)
  seg(P(545, 390), P(545, 420), lw: 4pt, color: pur)
  seg(P(675, 390), P(675, 420), lw: 4pt, color: pur)
  seg(P(548, 402), P(673, 402), lw: 4pt, color: pur)
  arrow(P(572, 402), P(546, 402), lw: 4pt, color: pur, head: 14)
  arrow(P(650, 402), P(676, 402), lw: 4pt, color: pur, head: 14)
  txt(P(610, 392), "4", size: fs(42), weight: "bold", fill: pur)
  // X 轴刻度与标签
  let ticks = ((240, "0"), (355, "5"), (470, "10"), (590, "15"), (700, "20"), (785, "25"), (875, "30"), (955, "35"), (1005, "40"))
  for (x, s) in ticks {
    seg(P(x, 430), P(x, 455), lw: 2pt, color: black)
    txt(P(x, 480), s, size: fs(34), weight: "bold")
  }
  txt(P(610, 495), "追踪时间（小时）", size: fs(42), weight: "bold")
})
