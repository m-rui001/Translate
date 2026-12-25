// 图 15.2　自旋回波/自旋翻转分子束实验示意与自旋回波时序
// 四个分图：(a) 分子束沿时间轴 t 的演化与两个自旋翻转区；(b) 电极结构与 f(x) 波形、探测器（125 mm/275 mm）；
// (c) 自旋回波时序（0, t1, t2, t3, t 五条时间线，MW 与 spin flip 脉冲）；(d) 装置三维示意（近似绘制，小字按源码可辨度近似）。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1463
#let H = 424
#let w-cm = 15
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.2pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let polys(pts, fill, stroke: none, sw: 0.8pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
}
#let curve(pts, stroke, close: false, fill: none) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: close, fill: fill, stroke: stroke)
}
// 椭圆（用 48 段折线近似）
#let ellipse(cx, cy, rx, ry, fill: none, stroke: none, sw: 0.6pt) = {
  let pts = range(0, 49).map(i => {
    let a = 2 * calc.pi * i / 48
    (cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  })
  curve(pts, sw + stroke, close: true, fill: fill)
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#222222")
  let blue = rgb("#2f78d0")
  let gray = rgb("#b2b2b2")

  // ============ 外框与分栏 ============
  let fst = 0.7pt + rgb("#333333")
  draw.line(P(6.5, 6.5), P(1455, 6.5), stroke: fst)
  draw.line(P(6.5, 416.5), P(1455, 416.5), stroke: fst)
  draw.line(P(6.5, 6.5), P(6.5, 416.5), stroke: fst)
  for sx in (380.5, 760.5, 1110.5) {
    draw.line(P(sx, 6.5), P(sx, 416.5), stroke: fst)
  }
  // 分图编号
  let tag(x, t) = draw.content(P(x, 47), text(size: 11pt)[#t])
  tag(28, "a"); tag(405, "b"); tag(779, "c"); tag(1127, "d")

  // ============ (a) 分子束演化立体示意（近似） ============
  let bx(x, y) = P(x, y)
  // 蓝色束带：左侧竖鳍
  polys(((49, 57), (70, 62), (95, 112), (100, 145), (84, 140), (62, 105), (49, 80)), rgb("#5f9fbf"), stroke: rgb("#2f6f92"), sw: 0.8pt)
  // 左上方折起部分
  polys(((92, 46), (128, 46), (152, 82), (158, 128), (152, 160), (126, 158), (102, 126), (90, 90)), rgb("#79b6d4"), stroke: rgb("#2f6f92"), sw: 0.8pt)
  // 中部主束带（沿对角线下行）
  polys(((150, 152), (180, 168), (220, 200), (260, 235), (300, 270), (346, 316), (350, 338), (310, 348), (270, 318), (230, 278), (190, 238), (150, 195), (126, 165)), rgb("#8cc2dd"), stroke: rgb("#2f6f92"), sw: 0.8pt)
  // 束带内部暗色折痕
  curve(((150, 166), (190, 210), (230, 250), (270, 288), (306, 322)), 1.0pt + rgb("#3c7d9f"))
  curve(((120, 150), (160, 190), (200, 230), (240, 268), (280, 304)), 0.9pt + rgb("#3c7d9f"))
  // 右端上翘的端部
  polys(((300, 272), (348, 300), (364, 326), (352, 342), (320, 347), (304, 320)), rgb("#68a8c8"), stroke: rgb("#2f6f92"), sw: 0.8pt)
  polys(((336, 304), (360, 300), (364, 330), (344, 338)), rgb("#9dd0e6"), stroke: rgb("#2f6f92"), sw: 0.6pt)
  // 第一处鞍形区的竖向波纹与暗斑
  let w1 = range(0, 31).map(i => (122 + 5 * calc.sin(i * 0.45), 98 + i * 1.55))
  curve(w1, 1.2pt + rgb("#1f5f8f"))
  polys(((112, 128), (135, 122), (142, 140), (118, 146)), rgb("#2f6f92"))
  // 第二处鞍形区（亮蓝小鳍与暗斑）
  polys(((254, 242), (266, 232), (274, 246), (286, 236), (292, 256), (280, 270), (262, 266)), rgb("#a8d8ea"), stroke: rgb("#3c7d9f"), sw: 0.6pt)
  polys(((250, 262), (290, 258), (296, 278), (256, 280)), rgb("#3c7d9f"))
  let w2 = range(0, 23).map(i => (262 + 4 * calc.sin(i * 0.5), 234 + i * 1.5))
  curve(w2, 1.0pt + rgb("#1f5f8f"))
  // 末端竖向波纹
  let w3 = range(0, 21).map(i => (331 + 6 * calc.sin(i * 0.55), 310 + i * 1.4))
  curve(w3, 1.0pt + rgb("#1f5f8f"))
  // 红色框（束路径上的三个位置）
  let red = rgb("#d02020")
  draw.line(P(76, 127), P(98, 127), P(110, 152), P(88, 152), close: true, stroke: 1.1pt + red)
  draw.line(P(76, 127), P(88, 152), stroke: 1.1pt + red)
  draw.line(P(98, 127), P(110, 152), stroke: 1.1pt + red)
  draw.line(P(230, 272), P(248, 272), P(252, 286), P(234, 286), close: true, stroke: 1.1pt + red)
  // 末端灰色方块（红边）
  polys(((303, 345), (350, 357), (346, 391), (299, 380)), rgb("#bdbdbd"), stroke: red, sw: 1.2pt)
  curve(((303, 345), (322, 365), (346, 391)), 0.8pt + rgb("#666666"))
  // 品红色小球
  draw.circle(P(123, 140), radius: 6 * u, fill: rgb("#e01fc0"), stroke: rgb("#801080"))
  draw.circle(P(121, 138), radius: 2 * u, fill: rgb("#f8a8f0"), stroke: none)
  // 坐标三轴 x', y', z'
  draw.line(P(190, 146), P(190, 127), stroke: 0.7pt + ink, mark: (end: "stealth", fill: ink, scale: 0.35))
  draw.line(P(190, 146), P(164, 147), stroke: 0.7pt + ink, mark: (end: "stealth", fill: ink, scale: 0.35))
  draw.line(P(190, 146), P(213, 158), stroke: 0.7pt + ink, mark: (end: "stealth", fill: ink, scale: 0.35))
  draw.content(P(196, 133), text(size: 5.4pt)[z'])
  draw.content(P(170, 152), text(size: 5.4pt)[y'])
  draw.content(P(216, 162), text(size: 5.4pt)[x'])
  // 时间轴（灰色带箭头）与刻度
  let ax0 = (26, 135)
  let ax1 = (302, 390)
  draw.line(P(26, 135), P(302, 390), stroke: 0.7pt + gray, mark: (end: "stealth", fill: gray, scale: 0.5))
  let ticks = (80, 122, 162, 203, 243, 283)
  for tx in ticks {
    let ty = 135 + (tx - 26) * 255 / 276
    // 垂直于轴的短刻度
    draw.line(P(tx - 4, ty + 4), P(tx + 4, ty - 4), stroke: 0.8pt + gray)
  }
  // 轴上的时间标签（原图为极小斜体）
  let tl = ((56, 188, [$t_0$]), (100, 213, [$t_1$]), (145, 247, [$t_2$]), (187, 281, [$t_3$]), (212, 322, [$t_4$]), (246, 359, [$t$]))
  for (lx, ly, t) in tl {
    draw.content(P(lx, ly), text(size: 5.6pt)[#t])
  }

  // ============ (b) 电极结构与 f(x) 波形 ============
  let ev = rgb("#151515")
  let blk = 0.95pt + ev
  // 上下水平线
  draw.line(P(462, 55.5), P(657, 55.5), stroke: blk)
  draw.line(P(462, 136.5), P(657, 136.5), stroke: blk)
  // 两条竖直线（电极极板）
  draw.line(P(522, 48), P(522, 146), stroke: blk)
  draw.line(P(602, 49), P(602, 144), stroke: blk)
  // 左右两个半椭圆（瓣）
  let lobe(cx, rx, ry, a0, a1) = range(0, 25).map(i => {
    let a = (a0 + (a1 - a0) * i / 24) * calc.pi / 180
    (cx + rx * calc.cos(a), 96 + ry * calc.sin(a))
  })
  curve(lobe(522, 26, 45, 90, 270), blk)
  curve(lobe(602, 22, 43, -90, 90), blk)
  // 中间收腰的两条曲线
  let waist_top = ((522, 58), (530, 66.5), (540, 79.5), (550, 85.5), (558, 87.5), (562, 87.5), (566, 87), (575, 81.5), (585, 71.5), (595, 59), (602, 56.5))
  let waist_bot = ((522, 136.5), (530, 126.5), (540, 114.5), (550, 109), (558, 104.5), (562, 104.5), (566, 105), (575, 111.5), (585, 121.5), (595, 133.5), (602, 136.5))
  curve(waist_top, blk)
  curve(waist_bot, blk)
  // 中心小球与向下的竖直箭头
  draw.circle(P(562, 96), radius: 5 * u, fill: ev, stroke: none)
  draw.line(P(559.5, 104), P(559.5, 146), stroke: 1.1pt + ev, mark: (end: "stealth", fill: ev, scale: 0.45))
  draw.content(P(570, 119), text(size: 5.4pt)[θ])
  // f(x) 波形坐标系
  draw.line(P(452.5, 173), P(452.5, 239), stroke: 1.0pt + ev)
  draw.line(P(452.5, 230.5), P(511, 230.5), stroke: 1.0pt + ev)
  draw.content(P(431, 182), text(size: 5.6pt)[$f(x)$])
  draw.content(P(494, 238), text(size: 5.6pt)[$x$])
  // 截断正弦波形 + 探测器矩形
  let wav = range(0, 193).map(i => {
    let x = 463 + i
    (x, 203 + 23 * calc.cos(2 * calc.pi * (x - 474.5) / 30))
  })
  curve(wav, 0.8pt + rgb("#3a3a3a"))
  draw.rect(P(655, 164), P(665, 242), stroke: blk, fill: white)
  // 尺寸标注 125 mm / 275 mm
  draw.line(P(680, 97), P(680, 310), stroke: 0.7pt + ev)
  for (yy, ya, yb) in ((97, 97, 97), (204, 204, 204), (310, 310, 310)) {
    draw.line(P(674, yy), P(686, yy), stroke: 0.7pt + ev)
  }
  draw.content(P(697, 148), text(size: 5.6pt)[125 mm], anchor: "west")
  draw.content(P(697, 258), text(size: 5.6pt)[275 mm], anchor: "west")
  // 底部水平横梁与下方安装座
  draw.rect(P(463, 313), P(657, 322), stroke: 0.8pt + ev, fill: rgb("#868686"))
  polys(((565, 327), (596, 327), (617, 349), (617, 389), (544, 389), (544, 349)), white, stroke: rgb("#666666"), sw: 1.1pt)

  // ============ (c) 自旋回波时序 ============
  let bnd = rgb("#8fb4d8")
  // 竖直虚线时间轴
  for i in range(0, 11) {
    draw.line(P(801, 108 + i * 24), P(801, 120 + i * 24), stroke: (paint: bnd, thickness: 1.6pt))
  }
  // 左侧时间标签
  let tlab(y, t) = draw.content(P(795, y), text(size: 5.4pt)[#t], anchor: "east")
  tlab(107, "0"); tlab(185, [$t_1$]); tlab(246, [$t_2$]); tlab(309, [$t_3$]); tlab(351, [$t$])
  // 四条时间线
  let lines = (((801, 108), (1060, 57)), ((801, 185), (1060, 128)), ((801, 246), (1060, 193)), ((801, 309), (1060, 251)))
  for ((x0, y0), (x1, y1)) in lines {
    draw.line(P(x0, y0), P(x1, y1), stroke: 0.9pt + rgb("#b0b0b0"))
    draw.circle(P(x1, y1), radius: 4.2 * u, fill: ev, stroke: none)
  }
  draw.content(P(1068, 51), text(size: 5.6pt)[$t$])
  // 初态 |δ⟩ 与叠加态分式
  draw.content(P(848, 57), text(size: 5.6pt)[|δ⟩])
  draw.content(P(914, 47), text(size: 5.4pt)[|+1⟩+|−1⟩])
  draw.line(P(878, 62), P(952, 62), stroke: 0.8pt + ev)
  draw.content(P(915, 72), text(size: 5.4pt)[√2])
  // 蓝色竖直/水平箭头与 θ、φ、∂B̄/∂x
  let barrow(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: 1.0pt + blue, mark: (end: "stealth", fill: blue, scale: 0.42))
  barrow(982, 68, 982, 99)
  barrow(1005, 70, 1049, 65)
  draw.content(P(972, 82), text(size: 5.6pt)[θ])
  draw.content(P(995, 103), text(size: 5.6pt)[φ])
  draw.content(P(1028, 81), text(size: 5.2pt)[∂B])
  draw.line(P(1024, 74), P(1036, 74), stroke: 0.7pt + ev)
  draw.line(P(1013, 91), P(1043, 91), stroke: 0.7pt + ev)
  draw.content(P(1028, 101), text(size: 5.2pt)[∂x])
  // 自旋小球（含高光）
  let sphere(x, y) = {
    draw.circle(P(x, y), radius: 6.4 * u, fill: rgb("#2a2a2a"), stroke: rgb("#111111"))
    draw.circle(P(x - 1.8, y - 1.8), radius: 2.2 * u, fill: rgb("#8a8a8a"), stroke: none)
  }
  sphere(860, 162); sphere(958, 141); sphere(842, 233); sphere(973, 203); sphere(887, 281)
  // 各时刻的态标记
  draw.content(P(853, 147), text(size: 5.6pt)[|−1⟩])
  draw.content(P(963, 124), text(size: 5.6pt)[|+1⟩])
  draw.content(P(848, 215), text(size: 5.6pt)[|+1⟩])
  draw.content(P(973, 188), text(size: 5.6pt)[|−1⟩])
  // 沿时间线的小蓝箭头
  barrow(842, 169, 826, 172)
  barrow(973, 136, 995, 132)
  barrow(850, 227, 875, 224)
  barrow(962, 206, 946, 208)
  // 蓝色粗块箭头（向上）：spin flip / MW
  let block-up(cx, tip, base, w, hw) = {
    polys(((cx, tip), (cx + hw, tip + 10), (cx + w, tip + 10), (cx + w, base), (cx - w, base), (cx - w, tip + 10), (cx - hw, tip + 10)), rgb("#2f6ce0"), stroke: rgb("#1d4aa8"), sw: 0.6pt)
  }
  block-up(897, 162, 186, 4.5, 10)
  block-up(897, 231, 254, 4.5, 10)
  block-up(885, 289, 312, 4, 7)
  draw.content(P(932, 176), text(size: 4.8pt)[自旋翻转])
  draw.content(P(932, 240), text(size: 4.8pt)[自旋翻转])
  draw.content(P(879, 322), text(size: 5.2pt)[微波])
  // 探测器（锥形阴影近似）
  polys(((925, 293), (936, 297), (950, 313), (944, 328), (922, 332), (912, 323), (915, 306)), rgb("#3a3a3a"))
  polys(((927, 296), (937, 300), (946, 313), (940, 324), (925, 326), (918, 317), (920, 305)), rgb("#6a6a6a"))
  polys(((929, 300), (936, 303), (941, 313), (936, 320), (926, 320), (922, 313), (923, 304)), rgb("#1a1a1a"))
  curve(((942, 326), (956, 338), (975, 350)), 1.3pt + rgb("#222222"))
  draw.content(P(988, 316), text(size: 4.8pt)[探测器])

  // ============ (d) 装置三维示意（近似绘制；原图小字极小，文字按可辨轮廓近似） ============
  // 蓝色椭圆底盘
  ellipse(1258, 224, 127, 24, fill: rgb("#2c6cb4"), stroke: rgb("#1c4c86"), sw: 0.9pt)
  ellipse(1258, 220, 105, 14, fill: rgb("#3b7cc4"))
  // 暗色多层圆台
  let stack(cx, cy, rx, ry, col) = ellipse(cx, cy, rx, ry, fill: col, stroke: rgb("#555555"), sw: 0.5pt)
  stack(1262, 197, 90, 15, rgb("#2f2f2f"))
  stack(1261, 184, 82, 14, rgb("#383838"))
  stack(1260, 171, 72, 13, rgb("#2f2f2f"))
  stack(1261, 158, 58, 12, rgb("#3a3a3a"))
  stack(1262, 146, 38, 9, rgb("#2c2c2c"))
  // 顶部黄绿色环与垂直彩色细线
  ellipse(1262, 147, 25, 5, fill: rgb("#a3a81e"))
  ellipse(1262, 177, 36, 4, fill: rgb("#b2b829"))
  for (lx, c) in ((1256, rgb("#d0d620")), (1266, rgb("#3a9cd8")), (1276, rgb("#60b040")), (1288, rgb("#e0c020"))) {
    draw.line(P(lx, 140), P(lx, 204), stroke: 1.1pt + c)
  }
  draw.line(P(1270, 150), P(1270, 204), stroke: 1.0pt + rgb("#999999"))
  // 底部引线（黑色曲线）与右侧绿线、黑方块
  curve(((1234, 196), (1214, 210), (1192, 220), (1168, 229)), 1.6pt + rgb("#222222"))
  curve(((1250, 199), (1238, 214), (1222, 224)), 1.4pt + rgb("#222222"))
  curve(((1284, 203), (1298, 214), (1312, 230)), 1.5pt + rgb("#50b040"))
  draw.line(P(1312, 230), P(1318, 247), stroke: 1.5pt + rgb("#222222"))
  draw.rect(P(1315, 248), P(1324, 256), fill: rgb("#1a1a1a"), stroke: none)
  draw.circle(P(1292, 206), radius: 3 * u, fill: rgb("#58c8e8"), stroke: none)
  // 底部一排黄色箭头（向上）
  for k in range(0, 7) {
    let ax = 1181 + k * 40.5
    polys(((ax, 274), (ax + 4.5, 285), (ax + 2.5, 294), (ax, 296), (ax - 2.5, 294), (ax - 4.5, 285)), rgb("#f2e51c"))
  }
  // 小字注释（灰黑色，按原图位置与行数近似）
  let note(x, y, t, lines: 1) = {
    draw.content(P(x, y), text(size: 3.2pt, fill: rgb("#444444"))[#t])
  }
  note(1262, 107, "分子束")
  note(1262, 116, "（两种自旋态）")
  note(1320, 110, "自旋回波序列")
  note(1206, 131, "磁场")
  note(1206, 140, "控制区")
  note(1362, 134, "自旋操控")
  note(1362, 143, "与探测")
  note(1192, 171, "磁屏蔽")
  note(1192, 180, "（真空室）")
  note(1358, 167, "自由演化")
  note(1358, 177, "（重力 + 场）")
  note(1215, 216, "隔振")
  note(1312, 218, "场控制")
  note(1162, 241, "磁屏蔽")
  note(1162, 250, "内层")
  note(1400, 243, "隔振")
  note(1400, 252, "")
  note(1265, 249, "飞行时间")
  note(1265, 258, "探测")
  note(1335, 253, "探测束")
  note(1258, 300, "静磁场")
})
