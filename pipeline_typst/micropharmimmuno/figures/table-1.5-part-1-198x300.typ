// =====================================================================
// 表 1.5 第 1 部分 —— 细胞因子作用方式：自分泌 / 旁分泌示意（部分）
// 原图：table-1.5-part-1-198x300.jpeg（146×271）
// 内容：单个分泌细胞释放细胞因子，灰色弯曲箭头表示作用于细胞自身或邻近细胞
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 146
#let H = 271
#let k = kit(W, H, wcm: 5.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: 5.2cm, height: 271 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")

#let fill-cell = rgb("#c3d2cb")
#let stroke-cell = rgb("#6aa89a")
#let fill-nuc = rgb("#8d6cc4")
#let fill-cyt = rgb("#e08050")
#let stroke-cyt = rgb("#8c3b1e")
#let gray-arrow = rgb("#8e8e8e")

// 平滑闭合细胞轮廓（以中心+半径的 36 点样条）
#let blob(cx, cy, rx, ry, fill: fill-cell, stroke: stroke-cell, sw: 1.2pt) = {
  let pts = range(36).map(i => {
    let t = i / 36 * 2 * calc.pi
    let r = 1 + 0.07 * calc.sin(3 * t + 0.6) + 0.03 * calc.cos(5 * t)
    (cx + rx * r * calc.cos(t), cy + ry * r * calc.sin(t))
  })
  curve(pts, fill: fill, stroke: if stroke == none { none } else { st(stroke, sw) }, close: true)
}
#let dot(x, y, r: 3.2) = {
  circle(x, y, r, fill: fill-cyt, stroke: st(stroke-cyt, 0.7pt))
}
// 粗弯箭头（catmull 曲线 + 末端实心三角）
#let big-arrow(pts, tip, dir) = {
  curve(pts, stroke: st(gray-arrow, 4.6pt))
  let n = (dir.at(0), dir.at(1))
  let l = calc.sqrt(n.at(0) * n.at(0) + n.at(1) * n.at(1))
  let (dx, dy) = (n.at(0) / l, n.at(1) / l)
  let (px, py) = (-dy, dx)
  let s = 12.0
  let (bx, by) = (tip.at(0) - dx * s, tip.at(1) - dy * s)
  let a = (bx + px * s * 0.85, by + py * s * 0.85)
  let b = (bx - px * s * 0.85, by - py * s * 0.85)
  pl((tip, a, b), fill: gray-arrow, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶部：分泌细胞（灰绿胞体 + 紫色细胞核）----
  blob(68, 55, 50, 38)
  blob(68, 54, 29, 21, fill: fill-nuc, stroke: none)

  // ---- 细胞膜下方两个绿色 Y 形受体 ----
  for (rx, ry) in ((62, 103), (88, 103)) {
    draw.line(P(rx, ry), P(rx, ry + 16), stroke: st(rgb("#4f9a3a"), 1.4pt))
    draw.circle(P(rx - 4, ry + 16), radius: 3 * u, fill: none, stroke: st(rgb("#4f9a3a"), 1.3pt))
    draw.circle(P(rx, ry + 16), radius: 3 * u, fill: none, stroke: st(rgb("#4f9a3a"), 1.3pt))
    draw.circle(P(rx + 4, ry + 16), radius: 3 * u, fill: none, stroke: st(rgb("#4f9a3a"), 1.3pt))
  }

  // ---- 细胞因子颗粒（橙红小圆点）----
  for (x, y) in (
    (24, 138), (38, 142), (55, 128), (64, 136), (74, 120), (88, 130),
    (104, 116), (116, 122), (109, 141), (72, 152), (43, 169), (96, 165), (84, 182),
  ) { dot(x, y) }

  // ---- 左侧向下的粗弯箭头（作用于自身/邻近细胞）----
  big-arrow(((22, 76), (12, 92), (6, 112), (4, 138)), (2, 152), (-0.25, 1))
  // ---- 右侧向上的粗弯箭头（回流至细胞）----
  big-arrow(((78, 148), (110, 170), (126, 132), (126, 96), (120, 74)), (118, 62), (-0.2, -1))

  // ---- 底部：V 形引出线指向 cytokines ----
  draw.line(P(28, 196), P(72, 250), stroke: st(ink, 1.3pt))
  draw.line(P(118, 196), P(72, 250), stroke: st(ink, 1.3pt))
  dot(28, 196) ; dot(118, 196)

  // ---- 文字标签 ----
  txt(72, 258, [细胞因子], size: 13pt)
})
