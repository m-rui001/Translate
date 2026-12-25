// =====================================================================
// 表 1.5 第 3 部分 —— 细胞因子作用方式：内分泌（经血管到达远端响应细胞）
// 原图：table-1.5-part-3-274x300.jpeg（274×258）
// 内容：分泌细胞释放的细胞因子进入血管，随血流到达远端响应细胞
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 274
#let H = 258
#let k = kit(W, H, wcm: 7.8)
#let (P, circle, pl, curve, txt, u) = (k.P, k.circle, k.pl, k.curve, k.txt, k.u)
#set page(width: 7.8cm, height: H * k.u * 1cm, margin: 0pt)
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
#let receptor(x, y) = {
  draw.line(P(x, y), P(x, y - 13), stroke: st(rgb("#4f9a3a"), 1.4pt))
  draw.circle(P(x - 4, y - 13), radius: 3 * u, fill: none, stroke: st(rgb("#4f9a3a"), 1.3pt))
  draw.circle(P(x, y - 13), radius: 3 * u, fill: none, stroke: st(rgb("#4f9a3a"), 1.3pt))
  draw.circle(P(x + 4, y - 13), radius: 3 * u, fill: none, stroke: st(rgb("#4f9a3a"), 1.3pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶部远端分泌细胞 ----
  blob(138, 45, 46, 36)
  blob(138, 45, 28, 20, fill: fill-nuc, stroke: none)

  // ---- 血管（橙黄色弯曲管状）----
  let vessel = ((56, 100), (78, 102), (108, 112), (140, 117), (172, 118), (196, 113), (214, 106))
  curve(vessel, stroke: st(rgb("#a8641c"), 12pt))
  curve(vessel, stroke: st(rgb("#d68a2c"), 8.5pt))

  // ---- 细胞因子颗粒（血管上方与下方）----
  for (x, y) in ((92, 81), (111, 87), (128, 80), (150, 91), (170, 84), (187, 94),
                 (88, 126), (105, 133), (122, 124), (142, 136), (160, 128), (178, 137)) { dot(x, y) }

  // ---- 向下两根粗箭头 ----
  big-arrow((112, 130), (105, 156))
  big-arrow((150, 130), (157, 156))

  // ---- 底部远端响应细胞 ----
  circle(130, 208, 35, fill: fill-rcell, stroke: st(stroke-rcell, 1.3pt))
  circle(130, 208, 22, fill: fill-nuc, stroke: none)
  receptor(123, 174)
  receptor(138, 174)

  // ---- 右侧血管引线与标签 ----
  draw.line(P(188, 106), P(200, 106), stroke: st(ink, 0.9pt))
  txt(204, 100, [血液], size: 8.6pt, anchor: "west")
  txt(204, 116, [血管], size: 8.6pt, anchor: "west")

  // ---- 左侧远端响应细胞引线与标签 ----
  draw.line(P(24, 212), P(89, 212), stroke: st(ink, 0.9pt))
  txt(21, 202, [远端], size: 10pt, anchor: "east")
  txt(21, 220, [应答], size: 10pt, anchor: "east")
  txt(21, 238, [细胞], size: 10pt, anchor: "east")
})
