// =====================================================================
// 图 3.36 —— 丝杠位置与闭合高度对压力（力）的影响
// 原图：figures/fig03-36.png（979×434 px）
// (a) 上丝杠位置 (mm)–下丝杠位置 (mm) 平面上由 P1–P4 围成的弯曲
//     阴影可行域（灰度由左下深→右上浅示意），右侧附机构运动简图；
// (b) 行程高度 (mm)–闭合高度 (mm) 矩形域灰度云图（左浅右深），
//     右侧色标“力 (MN)”范围 1.6–16。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 979
#let H = 434
#let u = 15.0 / W
#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#1a1a1a")
#let gline = rgb("#e2e2e2")
#let lw = (paint: ink, thickness: 0.8pt)
#let thin = (paint: ink, thickness: 0.5pt)

#let txt(x, y, body, size: 10pt, anchor: "center", angle: 0deg) = {
  let c = text(font: ("Times New Roman", "Noto Sans SC"), size: size, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}
#let ln(a, b, s: lw) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s)
#let gray-v(v) = rgb(int(calc.round(v * 255)), int(calc.round(v * 255)), int(calc.round(v * 255)))
// 三次贝塞尔取点
#let bez(p0, p1, p2, p3, t) = {
  let mt = 1 - t
  let a = mt * mt * mt
  let b = 3 * mt * mt * t
  let c = 3 * mt * t * t
  let d = t * t * t
  (a * p0.at(0) + b * p1.at(0) + c * p2.at(0) + d * p3.at(0),
   a * p0.at(1) + b * p1.at(1) + c * p2.at(1) + d * p3.at(1))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 左图：弯曲可行域 =================
  // 坐标轴与网格
  for (gy, lab) in ((58, "−400"), (116, "−600"), (178, "−800"), (238, "−1000"), (294, "−1200")) {
    ln((113, gy), (455, gy), s: (paint: gline, thickness: 0.45pt))
    ln((113, gy), (119, gy), s: thin)
    txt(106, gy, lab, size: 11pt, anchor: "east")
  }
  for (gx, lab) in ((153, "0"), (241, "500"), (325, "1000")) {
    ln((gx, 28), (gx, 319), s: (paint: gline, thickness: 0.45pt))
    ln((gx, 319), (gx, 325), s: thin)
    txt(gx, 338, lab, size: 11pt)
  }
  ln((119, 28), (119, 319), s: lw)
  ln((119, 319), (455, 319), s: lw)
  txt(32, 173, [下丝杠位置 (mm)], size: 11pt, angle: -90deg)
  txt(272, 374, [上丝杠位置 (mm)], size: 11pt)
  txt(272, 400, [(a)], size: 11pt)

  // 弯曲四边形灰度网格：上边 P2→P1，下边 P4→P3，右端 P1–P3 连边
  let P2 = (178, 91)
  let P1 = (325, 34)
  let P4 = (128, 238)
  let P3 = (259, 181)
  let n = 28
  for i in range(n) {
    let t0 = i / n
    let t1 = (i + 1) / n
    let a0 = bez(P2, (215, 58), (275, 36), P1, t0)
    let a1 = bez(P2, (215, 58), (275, 36), P1, t1)
    let b0 = bez(P4, (170, 215), (225, 195), P3, t0)
    let b1 = bez(P4, (170, 215), (225, 195), P3, t1)
    let v = 0.18 + 0.80 * ((t0 + t1) / 2)
    draw.line(P(a0.at(0), a0.at(1)), P(a1.at(0), a1.at(1)), P(b1.at(0), b1.at(1)), P(b0.at(0), b0.at(1)), close: true, fill: gray-v(v), stroke: none)
  }
  // 边界曲线
  draw.catmull(P(178, 91), P(215, 62), P(260, 42), P(300, 35), P(325, 34), stroke: thin)
  draw.catmull(P(325, 34), P(305, 95), P(278, 150), P(259, 181), stroke: thin)
  draw.catmull(P(128, 238), P(168, 218), P(215, 198), P(242, 189), P(259, 181), stroke: thin)
  draw.catmull(P(128, 238), P(148, 172), P(163, 125), P(178, 91), stroke: thin)
  // 四个顶点与标签
  for (pt, lab, lx, ly) in ((P1, "P1", 346, 22), (P2, "P2", 158, 78), (P3, "P3", 282, 176), (P4, "P4", 158, 252)) {
    draw.circle(P(pt.at(0), pt.at(1)), radius: 7 * u, fill: ink, stroke: none)
    txt(lx, ly, lab, size: 11pt)
  }
  // 右侧机构运动简图（浅灰示意）
  let lg = (paint: rgb("#b6b6b6"), thickness: 0.8pt)
  // 机架线条
  ln((335, 200), (378, 165), s: lg)
  ln((378, 165), (403, 205), s: lg)
  ln((403, 205), (438, 175), s: lg)
  // 三角形支座
  for (sx, sy) in ((352, 230), (398, 282), (438, 195)) {
    draw.line(P(sx, sy), P(sx - 12, sy + 16), P(sx + 12, sy + 16), close: true, stroke: lg, fill: rgb("#f3f3f3"))
  }
  // 竖直杆件与箭头
  ln((370, 150), (370, 270), s: lg)
  ln((405, 140), (405, 195), s: lg)
  ln((438, 150), (438, 245), s: lg)
  draw.line(P(438, 150), P(420, 145), P(440, 135), close: true, fill: rgb("#d0d0d0"), stroke: lg)
  ln((445, 250), (445, 225), s: lg)
  draw.line(P(445, 225), P(439, 236), P(451, 236), close: true, fill: rgb("#b6b6b6"), stroke: none)
  // 虚线小椭圆
  draw.circle(P(390, 150), radius: 14 * u, fill: rgb("#e0e0e0"), stroke: (paint: rgb("#999999"), thickness: 0.5pt, dash: (3pt, 2pt)))

  // ================= (b) 右图：矩形灰度云图 =================
  // 坐标框
  for (gy, lab) in ((53, "700"), (112, "650"), (172, "600"), (232, "550"), (290, "500")) {
    ln((575, gy), (835, gy), s: (paint: gline, thickness: 0.45pt))
    ln((569, gy), (575, gy), s: thin)
    txt(560, gy, lab, size: 11pt, anchor: "east")
  }
  for (gx, lab) in ((585, "20"), (645, "40"), (705, "60"), (765, "80"), (825, "100")) {
    ln((gx, 53), (gx, 290), s: (paint: gline, thickness: 0.45pt))
    ln((gx, 290), (gx, 296), s: thin)
    txt(gx, 326, lab, size: 11pt)
  }
  ln((575, 53), (575, 290), s: lw)
  ln((575, 290), (835, 290), s: lw)
  // 灰度云图：竖向细条，从左白到右黑
  let x0 = 577
  let x1 = 830
  let strips = 64
  for i in range(strips) {
    let f0 = i / strips
    let f1 = (i + 1) / strips
    let v = 0.97 - 0.85 * f0
    draw.rect(P(x0 + (x1 - x0) * f0, 55), P(x0 + (x1 - x0) * f1 + 0.5, 288), fill: gray-v(v), stroke: none)
  }
  // 四顶点标记与标签
  for (pt, lab, lx, ly) in (((575, 53), "P1", 592, 38), ((830, 53), "P2", 815, 38), ((575, 290), "P3", 592, 304), ((830, 290), "P4", 815, 304)) {
    draw.rect(P(pt.at(0) - 7, pt.at(1) - 7), P(pt.at(0) + 7, pt.at(1) + 7), fill: ink, stroke: none)
    txt(lx, ly, lab, size: 11pt)
  }
  txt(493, 173, [闭合高度 (mm)], size: 11pt, angle: -90deg)
  txt(705, 352, [行程高度 (mm)], size: 11pt)
  txt(705, 388, [(b)], size: 11pt)

  // 色标（白→黑，自上而下）
  let cb-x0 = 860
  let cb-x1 = 873
  let cb-y0 = 34
  let cb-y1 = 292
  for i in range(48) {
    let f0 = i / 48
    let f1 = (i + 1) / 48
    let v = 1 - f0
    draw.rect(P(cb-x0, cb-y0 + (cb-y1 - cb-y0) * f0), P(cb-x1, cb-y0 + (cb-y1 - cb-y0) * f1 + 0.5), fill: gray-v(v), stroke: none)
  }
  draw.rect(P(cb-x0, cb-y0), P(cb-x1, cb-y1), fill: none, stroke: thin)
  for (yy, lab) in ((34, "16"), (77, "13.6"), (120, "11.2"), (163, "8.8"), (206, "6.4"), (249, "4"), (292, "1.6")) {
    txt(884, yy, lab, size: 11pt, anchor: "west")
  }
  txt(950, 163, [力 (MN)], size: 11pt, angle: -90deg)
})
