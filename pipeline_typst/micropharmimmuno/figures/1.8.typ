// =====================================================================
// 图 1.8 —— 干扰素（interferon）的信号作用：邻近未感染细胞、感染细胞与免疫细胞
// 原图：1.8.jpg（504×420）
// 布局：左侧病毒感染细胞释放干扰素，三条灰色箭头分别指向右上（未感染细胞）、
//       右中（感染细胞）与右下（免疫细胞）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 504
#let H = 420
#let k = kit(W, H, wcm: 10.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 10.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let cell-fill = rgb("#f8e6c4")
#let cell-edge = rgb("#d8a94e")
#let nuc = rgb("#9a5ab8")
#let nuc-l = rgb("#b984d4")
#let vir = rgb("#58b6c8")
#let vir-d = rgb("#2a7f90")
#let arrow-c = rgb("#8e8e8e")

// 圆润细胞（可指定变形系数做不规则胞体）
#let cell(cx, cy, rx, ry, fill: cell-fill, edge: cell-edge, wob: 0.05) = {
  let pts = range(40).map(i => {
    let t = i / 40 * 2 * calc.pi
    let r = 1 + wob * calc.sin(3 * t + 0.7) + 0.4 * wob * calc.cos(5 * t)
    (cx + rx * r * calc.cos(t), cy + ry * r * calc.sin(t))
  })
  curve(pts, fill: fill, stroke: st(edge, 1.6pt), close: true)
}
// 细胞核（椭圆 + 高光）
#let nucleus(cx, cy, rx, ry, rot: 0deg) = {
  let a = rot / 1rad
  let pts = range(28).map(i => {
    let t = i / 28 * 2 * calc.pi
    let lx = rx * calc.cos(t)
    let ly = ry * calc.sin(t)
    (cx + lx * calc.cos(a) - ly * calc.sin(a), cy + lx * calc.sin(a) + ly * calc.cos(a))
  })
  curve(pts, fill: nuc, stroke: rgb("#6e3c8c") + 0.9pt, close: true)
  circle(cx - rx * 0.25, cy - ry * 0.25, rx * 0.45, fill: nuc-l, stroke: none)
}
// 病毒颗粒（蓝绿色圆形带刺）
#let virus(x, y, r: 13) = {
  circle(x, y, r, fill: vir, stroke: vir-d + 1.2pt)
  for i in range(10) {
    let a = i * 36deg
    let x1 = x + r * calc.cos(a)
    let y1 = y + r * calc.sin(a)
    let x2 = x + (r + 5) * calc.cos(a)
    let y2 = y + (r + 5) * calc.sin(a)
    draw.line(P(x1, y1), P(x2, y2), stroke: vir-d + 1.4pt)
  }
  circle(x - r * 0.25, y - r * 0.25, r * 0.4, fill: rgb("#a8e0ea"), stroke: none)
}
// 细胞膜上的绿色受体（小弧叉）
#let receptor(x, y, rot: 0deg) = {
  let a = rot / 1rad
  let rotp(px, py) = (x + px * calc.cos(a) - py * calc.sin(a), y + px * calc.sin(a) + py * calc.cos(a))
  let p0 = rotp(0, 6)
  let p1 = rotp(0, -6)
  let p2 = rotp(-5, -10)
  let p3 = rotp(5, -10)
  draw.line(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)), stroke: rgb("#3f9a4a") + 1.6pt)
  draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: rgb("#3f9a4a") + 1.5pt)
  draw.line(P(p1.at(0), p1.at(1)), P(p3.at(0), p3.at(1)), stroke: rgb("#3f9a4a") + 1.5pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左侧：被病毒感染的细胞 ----
  cell(80, 218, 70, 66)
  nucleus(58, 206, 26, 30)
  virus(48, 170)
  virus(35, 228)
  virus(92, 148)
  // 胞内高尔基体/囊泡，释放红色干扰素颗粒
  curve(((96, 218), (110, 204), (128, 208), (134, 224), (126, 238), (108, 238), (96, 226)),
        fill: rgb("#f2c8a0"), stroke: st(rgb("#c8834a"), 1.2pt), close: true)
  for (x, y) in ((112, 212), (120, 222), (112, 228), (124, 232)) {
    circle(x, y, 2.6, fill: rgb("#c8323a"), stroke: none)
  }
  // 细胞右侧开口释放的干扰素小点
  for (x, y) in ((150, 208), (159, 214), (166, 220), (172, 226), (178, 220)) {
    circle(x, y, 2.6, fill: rgb("#c8323a"), stroke: none)
  }

  // ---- 三条灰色粗箭头 ----
  draw.line(P(162, 214), P(245, 128), stroke: st(arrow-c, 4.2pt),
    mark: (end: "triangle", fill: arrow-c, scale: 2.0))
  draw.line(P(176, 220), P(265, 222), stroke: st(arrow-c, 4.2pt),
    mark: (end: "triangle", fill: arrow-c, scale: 2.0))
  draw.line(P(162, 244), P(236, 314), stroke: st(arrow-c, 4.2pt),
    mark: (end: "triangle", fill: arrow-c, scale: 2.0))

  // ---- 右上：未感染的邻近细胞（接受信号）----
  cell(340, 66, 54, 52)
  nucleus(332, 70, 20, 22)
  receptor(322, 116, rot: 90deg)

  // ---- 右中：被感染的邻近细胞（将发生凋亡）----
  cell(360, 220, 52, 50)
  nucleus(368, 224, 20, 22)
  virus(338, 188, r: 11)
  virus(368, 176, r: 10)
  receptor(306, 220, rot: 180deg)

  // ---- 右下：免疫细胞（不规则）----
  cell(352, 370, 52, 46, wob: 0.09)
  nucleus(354, 372, 18, 20)
  receptor(316, 324, rot: 90deg)

  // ---- 标注文字 ----
  txt(75, 56, [病毒], size: 8.4pt)
  draw.line(P(75, 66), P(90, 130), stroke: st(ink, 0.9pt))
  txt(40, 328, [干扰素], size: 8.4pt)
  draw.line(P(62, 312), P(92, 262), stroke: st(ink, 0.9pt))

  // 右侧三段说明（与三条箭头分别对应）
  txt(408, 26, [向邻近细胞发出信号], size: 7.3pt, anchor: "west")
  txt(408, 42, [未感染细胞，], size: 7.3pt, anchor: "west")
  txt(408, 58, [破坏 RNA 和], size: 7.3pt, anchor: "west")
  txt(408, 74, [减少蛋白], size: 7.3pt, anchor: "west")
  txt(408, 90, [合成], size: 7.3pt, anchor: "west")

  txt(408, 192, [向邻近细胞发出信号], size: 7.3pt, anchor: "west")
  txt(408, 208, [感染细胞，], size: 7.3pt, anchor: "west")
  txt(408, 224, [发生凋亡], size: 7.3pt, anchor: "west")

  txt(352, 386, [激活], size: 8pt)
  txt(352, 402, [免疫细胞], size: 8pt)
})
