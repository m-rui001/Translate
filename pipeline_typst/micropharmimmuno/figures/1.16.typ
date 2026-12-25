// =====================================================================
// 图 1.16 —— 先天免疫识别：吞噬体内的核酸、细胞膜上的脂肽/鞭毛蛋白/肽聚糖受体
// 原图：1.16.jpg（644×534）
// 布局：细胞轮廓（双分子层圆环）；胞内吞噬体、细胞核（DNA）；右侧三个跨膜受体；
//       灰色弯箭头表示信号汇入细胞核；底部箭头指向抗病毒干扰素与细胞因子分泌。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 644
#let H = 534
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let cyt = rgb("#f4e6c2")
#let cyt-d = rgb("#d9c28a")
#let memb = rgb("#dcc79a")
#let memb-d = rgb("#a88a52")
#let nuc = rgb("#b9a9c9")
#let nuc-d = rgb("#7f6c98")
#let green = rgb("#6aa84f")
#let green-d = rgb("#3f7a2a")
#let arr-c = rgb("#8a8a8a")

// 双分子层圆环（沿椭圆排列的两圈小圆）
#let membrane(cx, cy, rx, ry) = {
  for i in range(120) {
    let t = i / 120 * 2 * calc.pi
    let x = cx + rx * calc.cos(t)
    let y = cy + ry * calc.sin(t)
    circle(x, y, 5.2, fill: rgb("#f7edcf"), stroke: st(memb-d, 0.9pt))
  }
  for i in range(120) {
    let t = (i + 0.5) / 120 * 2 * calc.pi
    let x = cx + (rx - 9) * calc.cos(t)
    let y = cy + (ry - 9) * calc.sin(t)
    circle(x, y, 4.6, fill: memb, stroke: st(memb-d, 0.8pt))
  }
}
// 绿色 Y 形跨膜受体
#let receptor(cx, cy, rot: 0deg) = {
  let a = rot / 1rad
  let rp(x, y) = (cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a))
  let seg(pts, t) = {
    for i in range(pts.len() - 1) {
      let p1 = rp(pts.at(i).at(0), pts.at(i).at(1))
      let p2 = rp(pts.at(i + 1).at(0), pts.at(i + 1).at(1))
      draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(2 - 1)), stroke: st(green-d, t))
    }
  }
  // 主干
  seg(((0, 30), (0, 0)), 9pt)
  seg(((0, 30), (0, 0)), 6.6pt)
  // 两叉
  seg(((0, 0), (-18, -22)), 8pt)
  seg(((0, 0), (-18, -22)), 5.8pt)
  seg(((0, 0), (14, -22)), 8pt)
  seg(((0, 0), (14, -22)), 5.8pt)
}
#let curved-arrow(pts, tip, dir) = {
  curve(pts, stroke: st(arr-c, 3.4pt))
  let l = calc.sqrt(dir.at(0) * dir.at(0) + dir.at(1) * dir.at(1))
  let (dx, dy) = (dir.at(0) / l, dir.at(1) / l)
  let (px, py) = (-dy, dx)
  let s = 10
  let bx = tip.at(0) - dx * s
  let by = tip.at(1) - dy * s
  pl((tip, (bx + px * s * 0.75, by + py * s * 0.75), (bx - px * s * 0.75, by - py * s * 0.75)),
     fill: arr-c, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 细胞轮廓：双分子层 + 胞质 ----
  // 胞质填充
  let p = range(80).map(i => {
    let t = i / 80 * 2 * calc.pi
    (268 + 234 * calc.cos(t), 268 + 214 * calc.sin(t))
  })
  curve(p, fill: cyt, stroke: none, close: true)
  membrane(268, 268, 236, 216)

  // ---- 顶部文字 ----
  txt(320, 12, [细胞外], size: 8.6pt)

  // ---- 吞噬体（双层点状膜的小圆）----
  for i in range(44) {
    let t = i / 44 * 2 * calc.pi
    circle(230 + 44 * calc.cos(t), 140 + 42 * calc.sin(t), 3.0, fill: rgb("#f7edcf"), stroke: st(memb-d, 0.7pt))
  }
  for i in range(44) {
    let t = (i + 0.5) / 44 * 2 * calc.pi
    circle(230 + 38 * calc.cos(t), 140 + 36 * calc.sin(t), 2.6, fill: memb, stroke: st(memb-d, 0.6pt))
  }
  // 吞噬体内：绿色核酸短杆 + 红色三角
  draw.line(P(200, 150), P(228, 134), stroke: st(green, 3.2pt))
  draw.line(P(212, 132), P(240, 152), stroke: st(green, 3.2pt))
  draw.line(P(222, 156), P(250, 140), stroke: st(green, 3.2pt))
  pl(((272, 136), (288, 164), (256, 162)), fill: rgb("#e88a7a"), stroke: st(rgb("#a85040"), 1pt), close: true)
  txt(222, 76, [吞噬体], size: 8.4pt)

  // ---- 胞质与核酸受体标签 ----
  txt(50, 288, [细胞质], size: 8.4pt)
  txt(126, 102, [核酸], size: 8.2pt)
  txt(112, 120, [酸], size: 8.2pt)
  txt(126, 138, [受体], size: 8.2pt)
  // 受体的绿色短杆
  draw.line(P(148, 146), P(178, 152), stroke: st(green, 3.4pt))
  draw.line(P(150, 160), P(180, 160), stroke: st(green, 3.4pt))
  txt(240, 222, [核酸], size: 8.2pt)
  txt(240, 238, [酸], size: 8.2pt)
  draw.line(P(210, 232), P(186, 172), stroke: st(ink, 0.9pt))

  // ---- 细胞核（双分子层小圆环绕 + DNA 双螺旋）----
  for i in range(56) {
    let t = i / 56 * 2 * calc.pi
    circle(196 + 60 * calc.cos(t), 366 + 58 * calc.sin(t), 3.2, fill: rgb("#e9e2f2"), stroke: st(nuc-d, 0.8pt))
  }
  circle(196, 366, 55, fill: nuc, stroke: st(nuc-d, 1pt))
  // DNA 双螺旋
  for i in range(15) {
    let x = 158 + i * 5.2
    let y = 366 + 7 * calc.sin(i * 0.6)
    circle(x, y, 3.2, fill: if calc.rem(i, 2) == 0 { rgb("#5a8fd0") } else { rgb("#d06a6a") }, stroke: none)
  }
  draw.line(P(158, 360), P(232, 372), stroke: st(rgb("#3a6aa8"), 1.4pt))
  draw.line(P(158, 372), P(232, 360), stroke: st(rgb("#a84a4a"), 1.4pt))
  txt(196, 396, [DNA], size: 8.4pt)
  txt(134, 360, [细胞核], size: 8.2pt, anchor: "east")

  // ---- 右侧三个跨膜受体及对应配体 ----
  // 脂肽受体（右上方）
  receptor(462, 146, rot: -32deg)
  // 配体：蓝色方块
  pl(((508, 58), (532, 48), (548, 70), (524, 80)), fill: rgb("#a8d0ec"), stroke: st(rgb("#4a82b0"), 1.4pt), close: true)
  // 黄色星芒（配体-受体结合）
  for i in range(5) {
    let a = i * 72deg
    draw.line(P(486 + 8 * calc.cos(a), 68 + 8 * calc.sin(a)), P(486 + 18 * calc.cos(a), 68 + 18 * calc.sin(a)),
              stroke: st(rgb("#f0c040"), 2pt))
  }
  txt(496, 50, [脂肽], size: 7.8pt, anchor: "east")
  txt(496, 66, [受体], size: 7.8pt, anchor: "east")
  txt(626, 66, [脂肽], size: 8.2pt, anchor: "east")
  draw.line(P(558, 62), P(556, 62), stroke: st(ink, 0.8pt))

  // 鞭毛蛋白受体
  receptor(466, 236, rot: -48deg)
  circle(540, 190, 15, fill: rgb("#f2a0b8"), stroke: st(rgb("#c06080"), 1.4pt))
  for i in range(5) {
    let a = i * 72deg
    draw.line(P(486 + 8 * calc.cos(a), 196 + 8 * calc.sin(a)), P(486 + 18 * calc.cos(a), 196 + 18 * calc.sin(a)),
              stroke: st(rgb("#f0c040"), 2pt))
  }
  txt(506, 250, [鞭毛蛋白], size: 7.8pt)
  txt(506, 266, [受体], size: 7.8pt)
  txt(620, 208, [鞭毛蛋白], size: 8.2pt, anchor: "east")

  // 肽聚糖受体
  receptor(468, 372, rot: -85deg)
  // 黄色六边形配体
  let hex = range(6).map(i => (538 + 18 * calc.cos(i * 60deg), 324 + 18 * calc.sin(i * 60deg)))
  pl(hex, fill: rgb("#f0ca68"), stroke: st(rgb("#b08a30"), 1.4pt), close: true)
  for i in range(5) {
    let a = i * 72deg
    draw.line(P(502 + 8 * calc.cos(a), 348 + 8 * calc.sin(a)), P(502 + 18 * calc.cos(a), 348 + 18 * calc.sin(a)),
              stroke: st(rgb("#f0c040"), 2pt))
  }
  txt(500, 404, [肽聚糖], size: 7.8pt)
  txt(500, 420, [受体], size: 7.8pt)
  txt(636, 344, [肽聚糖], size: 8.2pt, anchor: "east")

  // ---- 信号汇入胞核的灰色弯箭头 ----
  curved-arrow(((150, 176), (146, 206), (160, 244), (178, 284)), (186, 300), (0.4, 1))
  curved-arrow(((438, 176), (406, 210), (330, 250), (266, 310)), (250, 310), (-0.6, 0.8))
  curved-arrow(((438, 250), (404, 268), (330, 300), (264, 332)), (250, 328), (-0.7, 0.7))
  curved-arrow(((440, 366), (410, 356), (336, 340), (264, 348)), (250, 344), (-1, 0.1))

  // ---- 胞核 → 胞外：干扰素与细胞因子分泌 ----
  curved-arrow(((230, 430), (206, 452), (188, 472), (184, 486)), (183, 496), (-0.1, 1))
  txt(336, 504, [产生并分泌抗病毒], size: 8.4pt)
  txt(336, 522, [干扰素及其他细胞因子], size: 8.4pt)
})
