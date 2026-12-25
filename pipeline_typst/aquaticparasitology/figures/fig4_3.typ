// =====================================================================
// 图 4.3  螯虾体内寄生性真菌（树枝状菌落）生活史示意图
// 原图 1250 x 1041 px；坐标沿用原图像素（左上原点，y 向下）。
// 中央：螯虾体内树枝状（dendritic）菌落；外围 1~6 各期放大圆图：
// 1 水体中具刺孢子；2 体壁附着与萌发；3 组织内菌丝；4 菌落分枝；
// 5 组织内菌丝与产孢簇；6 水体中具刺孢子。
// =====================================================================
#set page(width: 16cm, height: 13.325cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1041
#let u = 16cm / W
#let px = u
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, anchor: "center") = draw.content(P(x, y), text(size: size, body), anchor: anchor)
#let circ(x, y, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 1pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke }, angle: angle)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: 1.2pt + rgb("#333333"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.2pt + rgb("#333333")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 水体圆图（蓝灰底 + 白色水纹）
#let water(cx, cy, r, rim: none) = {
  circ(cx, cy, r, fill: rgb("#9fb6bd"), stroke: rim, sw: 4pt)
  for k in range(6) {
    let a = (18 + k * 60) * 1deg
    let x0 = cx + calc.cos(a) * r * 0.55
    let y0 = cy + calc.sin(a) * r * 0.55
    curve(((x0 - 40, y0), (x0 - 10, y0 - 12), (x0 + 16, y0 + 8), (x0 + 44, y0 - 6)), stroke: 3pt + rgb("#c4d6da").transparentize(30%))
  }
}
// 具刺孢子（灰色圆体 + 14 枚锥刺 + 小点）
#let spiky(cx, cy, r) = {
  for k in range(14) {
    let a = (k * 360 / 14 + 8) * calc.pi / 180
    let x1 = cx + calc.cos(a) * r * 0.9
    let y1 = cy + calc.sin(a) * r * 0.9
    let x2 = cx + calc.cos(a + 0.09) * r * 1.38
    let y2 = cy + calc.sin(a + 0.09) * r * 1.38
    let x3 = cx + calc.cos(a - 0.09) * r * 1.38
    let y3 = cy + calc.sin(a - 0.09) * r * 1.38
    draw.line(P(x1, y1), P(x2, y2), P(x3, y3), close: true, fill: rgb("#b4b4b0"), stroke: 1.2pt + rgb("#3e3e3c"))
  }
  circ(cx, cy, r, fill: rgb("#c8c8c4"), stroke: rgb("#3e3e3c"), sw: 1.6pt)
  for k in range(7) {
    let a = k * 2.1 + 0.5
    circ(cx + calc.cos(a) * r * 0.48, cy + calc.sin(a) * r * 0.48, r * 0.1, fill: rgb("#6e6e6a"))
  }
}
// 组织内菌丝带（灰褐色宽带 + 小点）
#let band(x, y, len, wid, ang, col: rgb("#8a7f78")) = {
  let r = if type(ang) == angle { ang / 1deg * calc.pi / 180 } else { ang }
  let dx = calc.cos(r) * len / 2
  let dy = calc.sin(r) * len / 2
  let nx = -calc.sin(r) * wid / 2
  let ny = calc.cos(r) * wid / 2
  draw.line(P(x - dx + nx, y - dy + ny), P(x + dx + nx, y + dy + ny), P(x + dx - nx, y + dy - ny), P(x - dx - nx, y - dy - ny), close: true, fill: col.transparentize(40%), stroke: 1.2pt + col.transparentize(20%))
  for k in range(int(len / 46)) {
    let t = (k + 0.5) / int(len / 46) - 0.5
    circ(x + dx * 2 * t + calc.rem(k * 7, 8) - 4, y + dy * 2 * t + calc.rem(k * 5, 10) - 5, 3, fill: rgb("#4e463e"))
  }
}
// 产孢簇（放射状小梗 + 端部小球）
#let rosette(cx, cy, r, n: 13, col: rgb("#8a8078")) = {
  for k in range(n) {
    let a = (k * 360 / n) * 1deg
    let x1 = cx + calc.cos(a) * r * 0.18
    let y1 = cy + calc.sin(a) * r * 0.18
    curve(((x1, y1), (cx + calc.cos(a) * r * 0.6, cy + calc.sin(a) * r * 0.6 + 3), (cx + calc.cos(a) * r, cy + calc.sin(a) * r)), stroke: 2pt + col)
    circ(cx + calc.cos(a) * r, cy + calc.sin(a) * r, r * 0.085, fill: rgb("#c8c8c2"), stroke: rgb("#3e3e3c"), sw: 1.1pt)
  }
}
// 树状分枝（递归）：用于中央菌落与第 4 期离体菌落
#let dend(x, y, ang, len, depth, sw: 2.4pt, col: rgb("#e2622c")) = {
  let a = ang / 1deg * calc.pi / 180
  let x2 = x + calc.cos(a) * len
  let y2 = y - calc.sin(a) * len
  draw.line(P(x, y), P(x2, y2), stroke: (sw * (0.62 + depth * 0.14)) + col)
  if depth > 0 {
    dend(x2, y2, ang - 24deg, len * 0.74, depth - 1, sw: sw, col: col)
    dend(x2, y2, ang + 20deg, len * 0.72, depth - 1, sw: sw, col: col)
    if depth > 1 { dend(x2, y2, ang + 52deg, len * 0.58, depth - 2, sw: sw, col: col) }
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (16cm, -13.325cm), fill: white, stroke: none)

  // ===================== 中央：螯虾体内树枝状菌落 =====================
  // 蓝灰大圆（宿主组织/血腔示意）
  circ(680, 480, 252, fill: rgb("#7e98a4"), stroke: rgb("#4e6672"), sw: 2pt)
  for k in range(7) {
    let a = (10 + k * 51) * 1deg
    curve(((680 + calc.cos(a) * 170, 480 + calc.sin(a) * 150), (680 + calc.cos(a) * 200 + 14, 480 + calc.sin(a) * 170 - 10), (680 + calc.cos(a) * 232, 480 + calc.sin(a) * 200 + 6)), stroke: 3pt + rgb("#a8c0c8").transparentize(40%))
  }
  // 橙色菌落：主干 + 多次分枝（成扇形树冠）
  dend(628, 700, 84deg, 78, 1, sw: 4pt, col: rgb("#f0822e"))
  // 多主干扇形展开
  for (i, a0) in ((-4, 24deg), (-3, 42deg), (-2, 62deg), (-1, 80deg), (0, 98deg), (1, 114deg), (2, 128deg), (3, 140deg), (4, 150deg)) {
    dend(640 + i * 8, 610 - calc.rem(i * i, 3) * 8, a0, 92 - calc.rem(i * 3, 4) * 8, 4, sw: 2.2pt, col: rgb("#e86e2a"))
  }
  // 外围细枝（形成珊瑚状轮廓）
  for k in range(34) {
    let a = (18 + k * 4.3) * calc.pi / 180
    let rr = 205 + 20 * calc.sin(k * 1.7)
    let x1 = 680 + calc.cos(a) * 170
    let y1 = 500 - calc.sin(a) * 160
    let x2 = 680 + calc.cos(a) * rr
    let y2 = 500 - calc.sin(a) * (rr * 0.95)
    draw.line(P(x1, y1), P(x2, y2), stroke: 1.3pt + rgb("#f29a4a"))
    draw.line(P(x2, y2), P(x2 + 16 * calc.cos(a + 0.9), y2 + 16 * calc.sin(a + 0.9)), stroke: 1pt + rgb("#f2a86a"))
    draw.line(P(x2, y2), P(x2 + 14 * calc.cos(a - 0.8), y2 + 14 * calc.sin(a - 0.8)), stroke: 1pt + rgb("#f2a86a"))
  }
  // 蓝色小圆圈（指示取材部位）与引线 → 第 2 期圆图
  circ(600, 572, 22, fill: none, stroke: rgb("#3e5e8a"), sw: 3pt)
  draw.line(P(600, 594), P(352, 760), stroke: 2.6pt + rgb("#3e5e8a"))

  // ===================== 第 4 期：离体珊瑚状菌落（顶部） =====================
  for (i, a0) in ((-3, 56deg), (-2, 74deg), (-1, 90deg), (0, 106deg), (1, 120deg), (2, 134deg)) {
    dend(700 + i * 5, 250, a0, 62, 3, sw: 1.8pt, col: rgb("#e86a2e"))
  }
  for k in range(26) {
    let a = (24 + k * 5.4) * calc.pi / 180
    let rr = 96 + 14 * calc.sin(k * 2)
    let x1 = 700 + calc.cos(a) * 74
    let y1 = 200 - calc.sin(a) * 72
    let x2 = 700 + calc.cos(a) * rr
    let y2 = 200 - calc.sin(a) * (rr * 0.9)
    draw.line(P(x1, y1), P(x2, y2), stroke: 1.1pt + rgb("#f09850"))
    draw.line(P(x2, y2), P(x2 + 11 * calc.cos(a + 0.9), y2 + 11 * calc.sin(a + 0.9)), stroke: 0.9pt + rgb("#f2a86a"))
  }
  curve(((700, 272), (696, 244), (700, 214)), stroke: 3.4pt + rgb("#e2622c"))
  // 菌落间的 5 个白色小孢子
  for p in ((624, 100, 20, 15, -30deg), (726, 76, 18, 14, 20deg), (716, 172, 16, 13, 0deg), (636, 208, 16, 13, -30deg), (686, 250, 16, 12, 0deg)) {
    ell(p.at(0), p.at(1), p.at(2), p.at(3), fill: rgb("#e4e6e4"), stroke: rgb("#7a7a76"), sw: 1pt, angle: p.at(4))
  }

  // ===================== 第 3 期：组织内菌丝（左上圆图） =====================
  T(70, 42, [3], size: 13pt)
  T(540, 28, [4], size: 13pt)
  circ(225, 245, 195, fill: rgb("#f0d8c8"), stroke: rgb("#c4a898"), sw: 2pt)
  for (p) in ((210, 140, 300, 32, 62deg, rgb("#8a8078")), (150, 260, 330, 30, -68deg, rgb("#948a82")), (260, 330, 300, 34, 40deg, rgb("#8a8078")), (140, 160, 280, 28, 18deg, rgb("#9a9088")), (280, 200, 320, 32, 122deg, rgb("#8a8078")), (240, 380, 260, 30, -24deg, rgb("#948a82")), (160, 340, 250, 28, 8deg, rgb("#8a8078")), (190, 90, 240, 26, 150deg, rgb("#8a8078"))) {
    band(p.at(0), p.at(1), p.at(2), p.at(3), p.at(4), col: p.at(5))
  }
  // 少量青绿色细丝
  for p in ((140, 240, 215, 500, 14deg), (310, 180, 190, 470, 118deg)) {
    band(p.at(0), p.at(1), p.at(2), 14, p.at(3), col: rgb("#78a08e"))
  }

  // ===================== 第 5 期：组织内菌丝 + 产孢簇（右上圆图） =====================
  T(930, 112, [5], size: 13pt)
  circ(1060, 250, 182, fill: rgb("#f0d8c8"), stroke: rgb("#c4a898"), sw: 2pt)
  for p in ((1030, 170, 320, 30, 24deg), (1090, 300, 300, 32, -32deg), (1040, 360, 280, 30, 150deg), (1120, 150, 280, 28, -60deg), (1000, 270, 260, 28, 82deg), (1150, 250, 260, 28, 124deg), (1070, 230, 280, 26, 4deg)) {
    band(p.at(0), p.at(1), p.at(2), p.at(3), p.at(4), col: rgb("#8a8078"))
  }
  // 圆内产孢簇
  rosette(1142, 292, 44, n: 13)
  circ(1142, 292, 9, fill: rgb("#c8c8c2"), stroke: rgb("#3e3e3c"), sw: 1.2pt)
  // 圆外产孢簇（自组织释出）
  rosette(1022, 408, 38, n: 12)
  // 游离孢子
  spiky(1032, 470, 13)

  // ===================== 第 6 期：水中具刺孢子（右中圆图） =====================
  T(988, 630, [6], size: 13pt)
  water(1085, 748, 140)
  circ(1085, 748, 140, fill: none, stroke: rgb("#9fb6bd"), sw: 1.5pt)
  spiky(1018, 700, 30)
  spiky(1128, 716, 30)
  spiky(1066, 810, 42)
  spiky(1090, 650, 20)

  // ===================== 第 2 期：体壁附着与萌发（左下圆图） =====================
  T(72, 650, [2], size: 13pt)
  water(232, 800, 186, rim: rgb("#3e5e8a"))
  // 体壁（橙红色斜带）
  draw.line(P(30, 880), P(200, 846), P(360, 832), P(480, 812), P(490, 852), P(360, 872), P(200, 896), P(40, 916), close: true, fill: rgb("#e88a3a"), stroke: 1.6pt + rgb("#8a4a1e"))
  // 附着于体壁表面的灰色孢子（顶部）
  spiky(160, 648, 24)
  // 萌发结构（橙色角状/管状）
  blob(((120, 838), (104, 760), (112, 706), (124, 690), (132, 760), (140, 700), (152, 684), (158, 760), (178, 700), (192, 706), (182, 768), (168, 838)), fill: rgb("#e89a50"), stroke: 1.8pt + rgb("#8a4a1e"))
  // 体壁内孢子 + 浅色晕
  blob(((130, 800), (156, 788), (182, 800), (184, 822), (160, 834), (134, 822)), fill: rgb("#d8d8d4"), stroke: 1.4pt + rgb("#4e4e4a"))
  spiky(158, 810, 15)
  // 体壁表面另一萌发冠（橙色放射帽）
  for k in range(9) {
    let a = (-150 + k * 36) * 1deg
    curve(((282 + calc.cos(a) * 8, 832 + calc.sin(a) * 6), (282 + calc.cos(a) * 28, 832 + calc.sin(a) * 20), (282 + calc.cos(a) * 44, 832 + calc.sin(a) * 36)), stroke: 3pt + rgb("#e89a50"))
  }
  circ(282, 832, 12, fill: rgb("#e89a50"), stroke: rgb("#8a4a1e"), sw: 1.4pt)

  // ===================== 第 1 期：落叶上的具刺孢子（中下圆图） =====================
  T(548, 718, [1], size: 13pt)
  water(688, 892, 172)
  // 枝条
  curve(((430, 900), (520, 890), (600, 872), (660, 850)), stroke: 2.4pt + rgb("#6e6252"))
  for p in ((540, 884, 520, 800), (600, 870, 610, 812), (560, 880, 620, 930), (490, 892, 440, 830)) {
    curve(((p.at(0), p.at(1)), ((p.at(0) + p.at(2)) / 2 + 6, (p.at(1) + p.at(3)) / 2 - 6), (p.at(2), p.at(3))), stroke: 1.8pt + rgb("#6e6252"))
  }
  // 三片橙色落叶（带叶脉）
  let leaf1 = ((566, 812), (600, 762), (656, 748), (704, 764), (716, 792), (676, 812), (620, 830), (584, 828))
  let leaf2 = ((576, 848), (620, 818), (676, 822), (720, 850), (712, 880), (660, 888), (606, 880))
  let leaf3 = ((556, 872), (594, 906), (614, 952), (580, 982), (538, 966), (528, 918), (536, 888))
  for lf in (leaf1, leaf2, leaf3) {
    blob(lf, fill: rgb("#c87a36"), stroke: 1.4pt + rgb("#7a4a1e"))
  }
  curve(((586, 820), (630, 800), (680, 778)), stroke: 1.4pt + rgb("#e4c8a0"))
  curve(((588, 852), (640, 850), (700, 862)), stroke: 1.4pt + rgb("#e4c8a0"))
  curve(((556, 890), (560, 930), (574, 966)), stroke: 1.4pt + rgb("#e4c8a0"))
  // 叶上具刺孢子
  spiky(614, 786, 22)
  spiky(690, 860, 22)
  spiky(568, 900, 20)

  // ===================== 蓝绿色循环箭头 =====================
  let teal = rgb("#6ab4ae")
  // 顶部：3 → 4
  curve(((315, 88), (380, 62), (450, 52), (505, 50)), stroke: 5pt + teal)
  draw.line(P(505, 50), P(478, 32), P(484, 62), close: true, fill: teal, stroke: none)
  // 顶部：4 → 5
  curve(((798, 56), (860, 66), (930, 82), (982, 96)), stroke: 5pt + teal)
  draw.line(P(982, 96), P(948, 82), P(954, 112), close: true, fill: teal, stroke: none)
  // 右侧：5 → 6
  curve(((1138, 412), (1134, 490), (1120, 566), (1104, 610)), stroke: 5pt + teal)
  draw.line(P(1104, 610), P(1098, 578), P(1130, 588), close: true, fill: teal, stroke: none)
  // 底部：1 → 2
  curve(((506, 876), (470, 886), (430, 884), (398, 874)), stroke: 5pt + teal)
  draw.line(P(398, 874), P(428, 858), P(430, 888), close: true, fill: teal, stroke: none)
  // 左侧：2 → 3
  curve(((140, 592), (130, 540), (132, 490), (144, 448)), stroke: 5pt + teal)
  draw.line(P(144, 448), P(130, 478), P(160, 480), close: true, fill: teal, stroke: none)
})
