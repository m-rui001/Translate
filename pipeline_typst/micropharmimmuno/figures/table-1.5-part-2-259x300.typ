// =====================================================================
// 表 1.5 第 2 部分 —— 细胞因子作用方式：旁分泌（secreting cell → nearby responding cell）
// 原图：table-1.5-part-2-259x300.jpeg（255×300）
// 内容：上方分泌细胞释放细胞因子，扩散至下方邻近的响应细胞表面受体
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 255
#let H = 300
#let k = kit(W, H, wcm: 7.4)
#let (P, circle, pl, curve, txt, u) = (k.P, k.circle, k.pl, k.curve, k.txt, k.u)
#set page(width: 7.4cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")

#let fill-cell = rgb("#c3d2cb")
#let stroke-cell = rgb("#6aa89a")
#let fill-nuc = rgb("#8d6cc4")
#let fill-cyt = rgb("#e08050")
#let stroke-cyt = rgb("#8c3b1e")
#let gray-arrow = rgb("#8e8e8e")
#let fill-rcell = rgb("#f3e4d4")
#let stroke-rcell = rgb("#d8b98f")

#let blob(cx, cy, rx, ry, fill: fill-cell, stroke: stroke-cell, sw: 1.2pt) = {
  let pts = range(36).map(i => {
    let t = i / 36 * 2 * calc.pi
    let r = 1 + 0.07 * calc.sin(3 * t + 0.6) + 0.03 * calc.cos(5 * t)
    (cx + rx * r * calc.cos(t), cy + ry * r * calc.sin(t))
  })
  curve(pts, fill: fill, stroke: if stroke == none { none } else { st(stroke, sw) }, close: true)
}
#let dot(x, y, r: 3.0) = circle(x, y, r, fill: fill-cyt, stroke: st(stroke-cyt, 0.7pt))
#let big-arrow(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(gray-arrow, 4.4pt),
    mark: (end: "triangle", fill: gray-arrow, scale: 2.4))
}
// 响应细胞上的 Y 形受体（绿色）
#let receptor(x, y) = {
  draw.line(P(x, y), P(x, y - 13), stroke: st(rgb("#4f9a3a"), 1.4pt))
  draw.circle(P(x - 4, y - 13), radius: 3 * u, fill: none, stroke: st(rgb("#4f9a3a"), 1.3pt))
  draw.circle(P(x, y - 13), radius: 3 * u, fill: none, stroke: st(rgb("#4f9a3a"), 1.3pt))
  draw.circle(P(x + 4, y - 13), radius: 3 * u, fill: none, stroke: st(rgb("#4f9a3a"), 1.3pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 上方分泌细胞 ----
  blob(128, 52, 48, 38)
  blob(128, 52, 29, 21, fill: fill-nuc, stroke: none)

  // ---- 分泌细胞引线与标签 ----
  draw.line(P(160, 40), P(190, 20), stroke: st(ink, 0.9pt))
  txt(193, 18, [分泌], size: 10.5pt, anchor: "west")
  txt(193, 36, [细胞], size: 10.5pt, anchor: "west")

  // ---- 中部细胞因子颗粒 ----
  for (x, y) in (
    (92, 104), (119, 97), (140, 108), (159, 91), (123, 116),
    (88, 128), (110, 126), (136, 127), (156, 121), (100, 147), (134, 151),
  ) { dot(x, y) }

  // ---- 下方两根灰色粗箭头指向响应细胞 ----
  big-arrow((104, 162), (99, 190))
  big-arrow((148, 162), (153, 190))

  // ---- 下方邻近响应细胞（圆形，淡棕黄）----
  circle(126, 240, 42, fill: fill-rcell, stroke: st(stroke-rcell, 1.3pt))
  circle(126, 240, 26, fill: fill-nuc, stroke: none)
  receptor(118, 198)
  receptor(134, 198)

  // ---- 左侧受体引线与标签 ----
  draw.line(P(70, 203), P(112, 203), stroke: st(ink, 0.9pt))
  txt(66, 204, [受体], size: 10pt, anchor: "east")

  // ---- 底部标签 ----
  txt(126, 290, [邻近应答细胞], size: 10pt)
})
