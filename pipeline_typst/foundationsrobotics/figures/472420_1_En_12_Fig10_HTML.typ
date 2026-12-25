// 图 12.10  铰链装配图（主视图、俯视图、侧视图、A-A 剖视图、轴测图与标题栏）
// 原图 1358×959
#import "_kit.typ": *
#fig(1358, 959, wcm: 14, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr)
  let blk = rgb("#111111")
  let lw = st(blk, 2.8pt)
  let thin = st(blk, 1.1pt)
  let fnt = "Consolas"
  // 外边框
  rect(32, 22, 1330, 900, fill: white, stroke: st(blk, 2pt))
  // ============ 俯视图（顶部居中）============
  // 销轴与铰链臂投影：细长胶囊 + 阶梯
  rect(512, 92, 720, 130, fill: white, stroke: lw, radius: 10pt)
  rect(524, 78, 690, 92, fill: white, stroke: lw, radius: 5pt)
  ln((802, 104), (802, 150), stroke: lw)
  ln((700, 108), (795, 108), stroke: lw)
  ln((700, 142), (795, 142), stroke: lw)
  // 俯视图尺寸 21.29 与 5
  arr((432, 78), (432, 148), col: blk, t: 1.2pt, scale: 0.4, both: true)
  ln((410, 78), (445, 78), stroke: thin)
  ln((410, 148), (445, 148), stroke: thin)
  txt(400, 114, "21.29", size: 16pt, anchor: "east", font: fnt)
  ln((802, 92), (850, 92), stroke: thin)
  ln((802, 118), (850, 118), stroke: thin)
  arr((838, 96), (838, 146), col: blk, t: 1.1pt, scale: 0.35, both: true)
  txt(842, 166, "5", size: 16pt, anchor: "west", font: fnt)
  // 俯视图中心线
  ln((470, 122), (880, 122), stroke: st(blk, 1pt, dash: "dashed"))
  // ============ 主视图（中央）============
  let hub = (595, 432)
  // 竖向下臂
  rect(548, 470, 646, 690, fill: white, stroke: lw, radius: 26pt)
  circle(592, 602, 16, fill: white, stroke: lw)
  circle(592, 648, 16, fill: white, stroke: lw)
  // 向上倾斜的上臂（指向右上）
  let arm-dir = (0.83, -0.56)
  let arm-n = (0.56, 0.83)
  let arm-end = (hub.at(0) + arm-dir.at(0) * 205, hub.at(1) + arm-dir.at(1) * 205)
  let bend(pt, off) = (pt.at(0) + arm-n.at(0) * off, pt.at(1) + arm-n.at(1) * off)
  pl((bend(hub, 36), bend(arm-end, 36), bend(arm-end, -36), bend(hub, -36)), fill: white, stroke: lw, close: true)
  circle(arm-end.at(0), arm-end.at(1), 38, fill: white, stroke: lw)
  // 覆盖控制点处的交叠线（简化）
  circle(hub.at(0), hub.at(1), 62, fill: white, stroke: lw)
  circle(hub.at(0), hub.at(1), 34, fill: white, stroke: lw)
  // 铰链臂上的两个销孔
  circle(592 + arm-dir.at(0) * 150, 432 + arm-dir.at(1) * 150, 17, fill: white, stroke: lw)
  circle(592 + arm-dir.at(0) * 192, 432 + arm-dir.at(1) * 192, 17, fill: white, stroke: lw)
  // 主视图中心线与剖切线 A-A
  ln((595, 250), (595, 760), stroke: st(blk, 1pt, dash: "dashed"))
  ln((450, 432), (760, 432), stroke: st(blk, 1pt, dash: "dashed"))
  // A-A 剖切符号
  arr((540, 250), (596, 250), col: blk, t: 2pt, scale: 0.6)
  txt(528, 250, "A", size: 20pt, anchor: "east", font: fnt)
  arr((540, 740), (596, 740), col: blk, t: 2pt, scale: 0.6)
  txt(528, 740, "A", size: 20pt, anchor: "east", font: fnt)
  // 尺寸 60（斜向，沿上臂方向）
  arr((560, 406), (732, 290), col: blk, t: 1.2pt, scale: 0.4, both: true)
  ln((552, 392), (572, 420), stroke: thin)
  ln((724, 276), (744, 304), stroke: thin)
  txt(628, 330, "60", size: 16pt, anchor: "center", font: fnt, angle: -25deg)
  // 尺寸 60（竖直）
  arr((452, 432), (452, 648), col: blk, t: 1.2pt, scale: 0.4, both: true)
  ln((440, 432), (470, 432), stroke: thin)
  ln((440, 648), (470, 648), stroke: thin)
  txt(448, 540, "60", size: 16pt, anchor: "east", font: fnt)
  // R20 与 R12.5 引线
  ln((505, 392), (440, 396), stroke: thin)
  txt(436, 396, "R20", size: 16pt, anchor: "east", font: fnt)
  arr((436, 396), (504, 392), col: blk, t: 1.1pt, scale: 0.35)
  ln((646, 690), (700, 726), stroke: thin)
  arr((688, 718), (648, 690), col: blk, t: 1.1pt, scale: 0.35)
  txt(704, 728, "R12.5", size: 16pt, anchor: "west", font: fnt)
  // ============ 侧视图（右中）============
  // 竖臂（正面）
  rect(892, 316, 918, 680, fill: white, stroke: lw, radius: 12pt)
  // 叠层圆盘侧影
  rect(872, 408, 892, 504, fill: white, stroke: lw)
  rect(918, 408, 938, 504, fill: white, stroke: lw)
  ln((848, 448), (962, 448), stroke: st(blk, 1pt, dash: "dashed"))
  ln((902, 290), (902, 720), stroke: st(blk, 1pt, dash: "dashed"))
  // ============ A-A 剖视图（左侧）============
  // 简化的剖面：叠置的销、帽、衬套、两个臂
  let hat = {
    // 上臂剖面
    rect(206, 422, 272, 480, fill: white, stroke: lw)
    // 销帽
    rect(250, 480, 272, 600, fill: white, stroke: lw)
    // 销轴
    rect(238, 500, 250, 590, fill: white, stroke: lw)
    // 下臂/衬套
    rect(226, 560, 238, 690, fill: white, stroke: lw)
    // 垫片
    rect(210, 480, 238, 500, fill: white, stroke: lw)
  }
  hat
  // 剖面线（斜线填充示意）
  for i in range(0, 14) {
    ln((210 + i * 4, 486), (224 + i * 4, 494), stroke: st(blk, 0.8pt))
  }
  for i in range(0, 8) {
    ln((250, 486 + i * 12), (262, 492 + i * 12), stroke: st(blk, 0.8pt))
  }
  // 零件序号气泡 1..5
  let ball(cx, cy, label, target) = {
    circle(cx, cy, 34, fill: white, stroke: st(blk, 1.4pt))
    txt(cx, cy, label, size: 20pt, font: fnt)
    arr((cx, cy), target, col: blk, t: 1.2pt, scale: 0.45)
  }
  ball(140, 300, "5", (252, 476))
  ball(322, 288, "1", (262, 420))
  ball(140, 424, "3", (224, 520))
  ball(356, 408, "4", (258, 510))
  ball(140, 530, "2", (232, 620))
  txt(238, 760, "A-A 剖视", size: 19pt, font: fnt)
  txt(238, 786, "比例 1:1", size: 17pt, font: fnt)
  // ============ 轴测图（右上）============
  let c1 = rgb("#7a7a7a")
  let c2 = rgb("#4f4f4f")
  let c3 = rgb("#9a9a9a")
  // 叠层圆盘
  ellipse(1112, 286, 62, 82, fill: c2, stroke: none)
  ellipse(1108, 280, 62, 78, fill: c3, stroke: none)
  ellipse(1106, 276, 42, 54, fill: c2, stroke: none)
  ellipse(1102, 272, 42, 52, fill: rgb("#cfcfcf"), stroke: none)
  // 上臂（斜向右上）
  pl(((1100, 222), (1240, 92), (1272, 110), (1150, 250)), fill: c1, stroke: none, close: true)
  ellipse(1236, 100, 20, 16, fill: c1, stroke: none)
  // 两个销孔
  ellipse(1194, 150, 11, 14, fill: rgb("#d0d0d0"), stroke: none)
  ellipse(1222, 120, 11, 14, fill: rgb("#d0d0d0"), stroke: none)
  // 下臂（竖直向下）
  pl(((1072, 346), (1122, 352), (1120, 500), (1100, 516), (1074, 498)), fill: c1, stroke: none, close: true)
  ellipse(1096, 410, 11, 14, fill: rgb("#d0d0d0"), stroke: none)
  ellipse(1096, 462, 11, 14, fill: rgb("#d0d0d0"), stroke: none)
  txt(1140, 520, "透视图", size: 20pt, anchor: "center", font: fnt)
  // ============ 注释 ============
  txt(72, 846, "注：4 号零件压入", size: 15pt, anchor: "west", font: fnt)
  txt(72, 872, "3 号零件。", size: 15pt, anchor: "west", font: fnt)
  // ============ 标题栏 ============
  let tx0 = 497
  let tx1 = 1330
  let ty0 = 776
  let ty1 = 928
  rect(tx0, ty0, tx1, ty1, fill: white, stroke: st(blk, 2pt))
  ln((tx0, ty0 + 62), (tx1, ty0 + 62), stroke: st(blk, 1.4pt))
  ln((tx0, ty0 + 114), (tx1, ty0 + 114), stroke: st(blk, 1.4pt))
  ln((tx0 + 300, ty0), (tx0 + 300, ty1), stroke: st(blk, 1.4pt))
  ln((tx0 + 430, ty0 + 62), (tx0 + 430, ty1), stroke: st(blk, 1.4pt))
  ln((tx0 + 640, ty0 + 114), (tx0 + 640, ty1), stroke: st(blk, 1.4pt))
  ln((tx0 + 740, ty0 + 114), (tx0 + 740, ty1), stroke: st(blk, 1.4pt))
  ln((tx0 + 800, ty0 + 114), (tx0 + 800, ty1), stroke: st(blk, 1.4pt))
  // 投影符号
  circle(tx0 + 100, ty0 + 32, 20, fill: white, stroke: st(blk, 1.6pt))
  circle(tx0 + 100, ty0 + 32, 9, fill: white, stroke: st(blk, 1.6pt))
  pl(((tx0 + 152, ty0 + 12), (tx0 + 206, ty0 + 20), (tx0 + 206, ty0 + 44), (tx0 + 152, ty0 + 52)), stroke: st(blk, 1.6pt), close: true)
  txt(tx0 + 14, ty0 + 32, "不按比例", size: 15pt, anchor: "west", font: fnt)
  let tn = ("UNLESS OTHERWISE STATED:", "- GENERAL TOLERANCES TO BE ± 0.2", "- ALL DIMENSIONS IN MILLIMETERS", "- DRAWN TO AS1100")
  for (i, s) in tn.enumerate() {
    txt(tx0 + 14, ty0 + 80 + i * 21, s, size: 12pt, anchor: "west", font: fnt)
  }
  txt(tx0 + 316, ty0 + 12, "名称", size: 10pt, anchor: "west", font: fnt)
  txt((tx0 + 300 + tx1) / 2, ty0 + 40, "堪培拉大学", size: 21pt, anchor: "center", font: fnt)
  txt(tx0 + 316, ty0 + 74, "标题", size: 10pt, anchor: "west", font: fnt)
  txt((tx0 + 300 + tx1) / 2, ty0 + 98, "铰链装配", size: 22pt, anchor: "center", font: fnt)
  txt(tx0 + 318, ty0 + 128, "比例", size: 10pt, anchor: "west", font: fnt)
  txt(tx0 + 385, ty0 + 140, "1:1", size: 14pt, anchor: "center", font: fnt)
  txt(tx0 + 446, ty0 + 128, "日期", size: 10pt, anchor: "west", font: fnt)
  txt(tx0 + 540, ty0 + 140, "25-8-2021", size: 14pt, anchor: "center", font: fnt)
  txt(tx0 + 652, ty0 + 128, "图号", size: 10pt, anchor: "west", font: fnt)
  txt(tx0 + 700, ty0 + 140, "第 1 页，共 7 页", size: 13pt, anchor: "center", font: fnt)
  txt(tx0 + 760, ty0 + 142, "A3", size: 20pt, anchor: "center", font: fnt)
})
