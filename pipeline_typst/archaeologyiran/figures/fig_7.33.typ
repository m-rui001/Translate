// =====================================================================
// 图 7.33 —— 刻纹泥板、印章与纹样线描图录（Cat.21–45、TY.1–17）
// 原图：figures/fig_7.33.jpg（1084×441）
// 说明：左上：TY.11-Cat.38、TY.24-Cat.21；中上：Cat.40（蝎与线纹）、Cat.41、
//       Cat.42、Cat.43；左中：TY.11-Cat.28（卵形板，羽状枝纹）、TY.6-Cat.29、
//       TY.27-Cat.31、TY.3-Cat.32（船形，中央叶纹）；左下：TY.7-Cat.35、
//       TY.1-Cat.34、TY.2-Cat.36、Cat.45（圆形印，同心波带）；
//       右：19-Cat.27（上，山羊与几何纹）、TY.13-Cat.26（大泥板，人物与兽）、
//       TY.16-Cat.23（杯形器）、TY.17-Cat.22（筒形带纹）；底部 0–5 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1084
#let H = 441
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let ink = rgb("#151515")
#let grey = rgb("#c8c8c8")
#let ln = (paint: ink, thickness: 0.8pt)
#let med = (paint: ink, thickness: 1.1pt)
#let thin = (paint: ink, thickness: 0.5pt)

#let cap(x, y, s, sz: 7pt) = draw.content(P(x, y), text(size: sz)[#s], anchor: "center")
// 残片外形
#let shard(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: ln)
// 点状遗存（细密小点）
#let speck(x0, y0, x1, y1, n: 16) = {
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + 0.13)
    let fy = calc.fract(i * 0.7548776 + 0.31)
    draw.circle(P(x0 + (x1 - x0) * fx, y0 + (y1 - y0) * fy), radius: 1 * u, fill: rgb("#555555"), stroke: none)
  }
}
// 简笔山羊
#let goat(cx, cy, s: 1, flip: 1) = {
  draw.line(P(cx - 18 * s * flip, cy - 4 * s), P(cx - 2 * s * flip, cy - 12 * s), P(cx + 18 * s * flip, cy - 6 * s),
    P(cx + 24 * s * flip, cy + 4 * s), P(cx + 10 * s * flip, cy + 8 * s), P(cx - 12 * s * flip, cy + 8 * s),
    close: true, fill: white, stroke: med)
  for dx in (-14, -4, 8, 16) {
    draw.line(P(cx + dx * s * flip, cy + 8 * s), P(cx + (dx - 3) * s * flip, cy + 22 * s), stroke: med)
  }
  draw.line(P(cx + 22 * s * flip, cy), P(cx + 32 * s * flip, cy - 8 * s), stroke: med)
  // 长角
  draw.hobby(P(cx + 28 * s * flip, cy - 10 * s), P(cx + 22 * s * flip, cy - 28 * s),
    P(cx + 4 * s * flip, cy - 32 * s), P(cx - 8 * s * flip, cy - 22 * s), stroke: (paint: ink, thickness: 1.4pt))
  draw.circle(P(cx + 27 * s * flip, cy - 6 * s), radius: 1.3 * s * u, fill: ink, stroke: none)
}
// 简笔人形
#let person(cx, cy, s: 1, sit: false) = {
  draw.circle(P(cx, cy - 16 * s), radius: 6 * s * u, fill: white, stroke: med)
  draw.line(P(cx, cy - 10 * s), P(cx, cy + 10 * s), stroke: med)
  draw.line(P(cx, cy - 6 * s), P(cx - 12 * s, cy + 2 * s), stroke: med)
  draw.line(P(cx, cy - 6 * s), P(cx + 12 * s, cy + 2 * s), stroke: med)
  if sit {
    draw.line(P(cx, cy + 10 * s), P(cx - 14 * s, cy + 14 * s), P(cx - 18 * s, cy + 24 * s), stroke: med)
    draw.line(P(cx, cy + 10 * s), P(cx + 14 * s, cy + 14 * s), P(cx + 18 * s, cy + 24 * s), stroke: med)
  } else {
    draw.line(P(cx, cy + 10 * s), P(cx - 8 * s, cy + 28 * s), stroke: med)
    draw.line(P(cx, cy + 10 * s), P(cx + 8 * s, cy + 28 * s), stroke: med)
  }
}
// 羽状/枝纹
#let feather(x0, y0, x1, y1, n: 5) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: med)
  for k in range(n) {
    let t = (k + 0.5) / n
    let x = x0 + (x1 - x0) * t
    let y = y0 + (y1 - y0) * t
    draw.line(P(x - 6, y - 10), P(x, y), P(x + 8, y + 8), stroke: thin)
    draw.line(P(x + 6, y - 10), P(x, y), P(x - 8, y + 8), stroke: thin)
  }
}
// 方形螺旋
#let square_spiral(cx, cy, r) = {
  draw.line(P(cx - r, cy - r), P(cx + r, cy - r), P(cx + r, cy + r), P(cx - r, cy + r),
    P(cx - r, cy - r * 0.3), P(cx + r * 0.5, cy - r * 0.3), P(cx + r * 0.5, cy + r * 0.5),
    P(cx - r * 0.4, cy + r * 0.5), P(cx - r * 0.4, cy), stroke: med)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：TY.11-Cat.38、TY.24-Cat.21 =================
  cap(44, 12, "TY.11-编号38")
  shard(((22, 36), (44, 28), (66, 36), (72, 62), (62, 88), (40, 92), (22, 76), (16, 52)))
  draw.line(P(38, 44), P(52, 42), P(54, 58), stroke: med)
  draw.line(P(32, 60), P(48, 64), P(46, 78), stroke: thin)
  draw.circle(P(42, 70), radius: 5 * u, fill: none, stroke: thin)
  cap(122, 12, "TY.24-编号21")
  // 小卵石 + 动物
  shard(((96, 46), (110, 32), (138, 30), (158, 44), (160, 64), (146, 80), (118, 84), (98, 70)))
  goat(128, 54, s: 0.85, flip: 1)
  draw.line(P(104, 66), P(120, 74), P(142, 72), stroke: thin)

  // ================= 中上：Cat.40、Cat.41、Cat.42、Cat.43 =================
  // Cat.40：蝎 + 线纹 + 箭头
  cap(240, 12, "编号40")
  draw.line(P(190, 64), P(230, 56), P(270, 72), P(300, 66), stroke: med)
  draw.line(P(196, 78), P(240, 74), P(268, 86), stroke: med)
  draw.line(P(226, 46), P(250, 38), P(262, 52), P(246, 62), close: true, stroke: med)
  draw.line(P(250, 38), P(262, 26), P(274, 34), stroke: med)
  for k in range(3) { draw.line(P(230 + k * 8, 62), P(224 + k * 8, 76), stroke: thin) }
  // 箭头
  draw.line(P(272, 40), P(292, 28), stroke: (paint: ink, thickness: 2pt))
  draw.line(P(292, 28), P(286, 42), P(280, 30), close: true, fill: ink, stroke: none)

  // Cat.41：不规则残片 + 角形/钩线
  cap(356, 12, "编号41")
  shard(((320, 40), (350, 32), (382, 40), (392, 64), (380, 88), (350, 92), (324, 82), (314, 62)))
  draw.line(P(334, 50), P(352, 44), P(360, 58), P(346, 66), close: true, stroke: med)
  draw.line(P(362, 60), P(376, 70), P(370, 82), stroke: med)
  draw.line(P(340, 74), P(358, 78), stroke: thin)
  draw.line(P(330, 60), P(344, 56), stroke: thin)

  // Cat.42：竖长残片 + 曲线
  cap(432, 12, "编号42")
  shard(((430, 34), (448, 28), (464, 36), (468, 74), (458, 96), (440, 98), (430, 80), (426, 54)))
  draw.line(P(438, 46), P(456, 42), P(458, 58), P(444, 62), close: true, stroke: med)
  draw.line(P(442, 70), P(454, 82), stroke: med)
  draw.line(P(438, 84), P(450, 88), stroke: thin)

  // Cat.43：高残片 + 三角/线纹
  cap(510, 12, "编号43")
  shard(((490, 32), (512, 26), (532, 38), (538, 78), (532, 108), (510, 112), (492, 100), (486, 66)))
  draw.line(P(500, 46), P(522, 42), P(520, 58), P(502, 62), close: true, fill: rgb("#dedede"), stroke: thin)
  draw.line(P(500, 72), P(524, 68), stroke: med)
  draw.line(P(498, 84), P(526, 80), stroke: med)
  draw.line(P(504, 96), P(520, 92), stroke: thin)

  // ================= 左中：TY.11-Cat.28 =================
  cap(100, 124, "TY.11-编号28")
  // 大卵形残片，内有羽状枝 + 小符
  shard(((12, 168), (40, 144), (90, 134), (140, 142), (178, 170), (194, 208), (184, 242),
    (150, 262), (96, 268), (48, 260), (18, 236), (6, 200)))
  // 羽状枝（斜向）
  feather(44, 226, 158, 184, n: 5)
  draw.line(P(58, 232), P(78, 242), stroke: med)
  draw.line(P(82, 240), P(94, 230), stroke: med)
  draw.line(P(112, 220), P(128, 224), stroke: med)
  draw.circle(P(148, 250), radius: 5 * u, fill: none, stroke: med)
  draw.line(P(30, 200), P(44, 188), P(54, 196), stroke: thin)
  speck(26, 160, 60, 220, n: 10)

  // ================= TY.6-Cat.29 =================
  cap(232, 132, "TY.6-编号29")
  shard(((196, 172), (222, 158), (252, 162), (266, 180), (262, 202), (238, 218), (206, 216), (188, 196)))
  draw.line(P(210, 174), P(222, 166), P(226, 180), close: true, stroke: med)
  draw.line(P(234, 170), P(246, 180), stroke: med)
  draw.line(P(214, 192), P(230, 200), P(248, 194), stroke: med)
  draw.circle(P(244, 204), radius: 3.5 * u, fill: ink, stroke: none)

  // ================= TY.27-Cat.31 =================
  cap(348, 132, "TY.27-编号31")
  shard(((300, 214), (318, 184), (352, 172), (386, 186), (394, 214), (380, 240), (342, 250), (308, 240)))
  draw.line(P(322, 202), P(340, 196), P(350, 214), P(336, 220), close: true, stroke: med)
  draw.line(P(360, 200), P(378, 210), P(372, 228), stroke: med)
  draw.circle(P(346, 232), radius: 4 * u, fill: none, stroke: thin)

  // ================= TY.3-Cat.32 =================
  cap(452, 132, "TY.3-编号32")
  shard(((432, 160), (454, 152), (476, 162), (488, 204), (482, 244), (462, 256), (440, 244), (428, 204)))
  // 中央叶/舟形
  draw.line(P(446, 172), P(466, 180), P(470, 222), P(454, 242), P(440, 222), P(438, 186), close: true,
    stroke: med)
  for k in range(4) { draw.line(P(444 + k * 5, 180 + k * 2), P(448 + k * 5, 230 - k * 2), stroke: thin) }

  // ================= 左下：TY.7-Cat.35、TY.1-Cat.34、TY.2-Cat.36、Cat.45 =================
  cap(46, 266, "TY.7-编号35")
  // 三角残片 + 嵌套折线
  shard(((16, 300), (74, 288), (86, 326), (76, 356), (42, 362), (12, 340)))
  for k in range(3) {
    draw.line(P(30 + k * 4, 312 + k * 4), P(46 + k * 4, 304 + k * 4), P(62 + k * 4, 316 + k * 4), stroke: med)
  }
  draw.line(P(24, 332), P(40, 324), P(62, 336), stroke: thin)

  cap(124, 266, "TY.1-编号34")
  // 残片 + 回纹/螺旋
  shard(((88, 290), (128, 282), (164, 292), (176, 322), (160, 350), (120, 360), (90, 344)))
  square_spiral(126, 320, 22)
  draw.line(P(98, 336), P(112, 348), P(134, 350), stroke: thin)

  cap(210, 266, "TY.2-编号36")
  // 残片 + 折线/方块
  shard(((176, 300), (214, 286), (248, 294), (262, 322), (250, 352), (218, 366), (186, 356), (170, 332)))
  draw.line(P(196, 320), P(216, 306), P(236, 318), P(230, 340), P(206, 346), P(194, 332), stroke: med)
  draw.line(P(216, 324), P(224, 330), stroke: thin)
  draw.line(P(238, 324), P(250, 336), P(242, 350), stroke: med)

  cap(282, 280, "编号45")
  // 圆形印（同心波带）
  draw.circle(P(280, 330), radius: 28 * u, fill: white, stroke: ln)
  for r in (22, 16, 10) {
    let pts = ()
    for k in range(30) {
      let a = k * 12deg
      pts.push(P(280 + r * calc.cos(a) * (1 + 0.08 * calc.sin(k * 2.1)), 330 + r * calc.sin(a)))
    }
    draw.line(..pts, close: true, stroke: thin)
  }
  draw.circle(P(280, 330), radius: 4 * u, fill: ink, stroke: none)

  // ================= 右上：19-Cat.27（山羊与几何纹） =================
  cap(918, 14, "TY.7, 8, 9, 10, 15, 与 18-编号27", sz: 8pt)
  shard(((796, 48), (844, 34), (904, 30), (962, 38), (1012, 52), (1040, 76), (1042, 108),
    (1002, 122), (940, 128), (878, 126), (822, 118), (792, 96)))
  // 三只山羊 + 植物/网格
  goat(840, 72, s: 1.15, flip: 1)
  goat(900, 62, s: 1.15, flip: 1)
  goat(986, 72, s: 1.1, flip: 1)
  // 植物/几何枝叶
  feather(864, 108, 902, 92, n: 3)
  feather(950, 110, 992, 96, n: 3)
  // 网格方块与折线
  for k in range(3) { for j in range(2) {
    draw.line(P(912 + k * 12, 92 + j * 8), P(920 + k * 12, 92 + j * 8), stroke: thin)
    draw.line(P(912 + k * 12, 92 + j * 8), P(912 + k * 12, 100 + j * 8), stroke: thin)
  } }
  draw.line(P(804, 92), P(820, 104), P(836, 94), stroke: thin)

  // ================= 右中：TY.13-Cat.26（大泥板，人物与兽） =================
  cap(760, 96, "TY.13-编号26")
  // 大不规则残片
  shard(((560, 240), (574, 188), (612, 152), (672, 132), (744, 130), (806, 150), (850, 190),
    (876, 246), (884, 310), (864, 360), (806, 388), (732, 394), (664, 380), (612, 354),
    (574, 316), (556, 274)))
  // 内部：左侧坐者/卧者（大人物）+ 兽 + 建筑/台
  // 卧姿人物（带长须/头饰）
  draw.circle(P(696, 196), radius: 14 * u, fill: white, stroke: med)
  draw.line(P(678, 204), P(660, 236), P(652, 280), stroke: (paint: ink, thickness: 2pt))
  draw.line(P(696, 210), P(668, 252), P(662, 286), stroke: (paint: ink, thickness: 2pt))
  draw.line(P(712, 206), P(748, 232), P(760, 270), P(742, 296), stroke: (paint: ink, thickness: 2pt))
  // 坐姿人物（右）
  person(790, 270, s: 1.8, sit: true)
  // 小兽（左下）
  goat(624, 296, s: 1.1, flip: 1)
  // 上方动物（牛/羊）与台架
  goat(660, 168, s: 1.0, flip: 1)
  goat(780, 168, s: 1.0, flip: -1)
  // 竖线与器物
  for k in range(3) { draw.line(P(602 + k * 10, 240), P(600 + k * 10, 286), stroke: med) }
  draw.line(P(722, 238), P(724, 300), stroke: med)
  draw.rect(P(732, 306), P(772, 322), fill: white, stroke: med)
  draw.line(P(640, 340), P(720, 350), P(800, 336), stroke: med)
  // 斑点
  speck(620, 320, 700, 368, n: 12)

  // ================= 右下：TY.16-Cat.23（杯形器） =================
  cap(920, 244, "TY.16-编号23")
  // 杯：两侧竖棱，中间人字/斜带纹
  draw.line(P(906, 262), P(980, 258), P(984, 306), P(976, 328), P(916, 330), P(904, 312), close: true,
    fill: white, stroke: ln)
  draw.line(P(906, 262), P(916, 330), stroke: (paint: ink, thickness: 4pt))
  draw.line(P(980, 258), P(976, 328), stroke: (paint: ink, thickness: 4pt))
  // 中间折线竖带
  for k in range(3) { draw.line(P(926 + k * 16, 266), P(934 + k * 16, 326), stroke: med) }
  for k in range(4) { draw.line(P(922, 274 + k * 12), P(972, 268 + k * 12), stroke: thin) }

  // ================= 右下：TY.17-Cat.22（筒形带纹） =================
  cap(950, 352, "TY.17-编号22")
  draw.rect(P(900, 368), P(1008, 408), fill: white, stroke: ln)
  // 左段竖线
  for k in range(4) { draw.line(P(906 + k * 8, 372), P(906 + k * 8, 404), stroke: med) }
  // 中段大三角/人字
  for k in range(2) {
    draw.line(P(948 + k * 30, 402), P(962 + k * 30, 374), P(978 + k * 30, 402), stroke: (paint: ink, thickness: 2pt))
    for j in range(3) { draw.line(P(954 + k * 30 + j * 6, 396), P(964 + k * 30, 380), stroke: thin) }
  }
  // 右段平行斜线
  for k in range(4) { draw.line(P(986 + k * 5, 404), P(1000 + k * 5, 372), stroke: med) }

  // ================= 比例尺 0–5 cm =================
  let sx0 = 514
  let sy = 422
  let seg = 28
  for k in range(5) {
    draw.rect(P(sx0 + k * seg, sy), P(sx0 + (k + 1) * seg, sy + 6),
      fill: if calc.even(k) { ink } else { white }, stroke: (paint: ink, thickness: 0.5pt))
  }
  draw.content(P(sx0 - 4, sy - 9), text(size: 8pt)[0], anchor: "center")
  draw.content(P(sx0 + 5 * seg + 12, sy - 9), text(size: 8pt)[5 cm], anchor: "center")
})
