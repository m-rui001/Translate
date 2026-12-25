// =====================================================================
// 图 4.19 —— 点阵单胞 A、B、C 在竖向载荷下的承载与可打印性
// 原图：figures/fig4.19.jpg（677×302）
// 结构：三个菱形框：A 仅外框（弱）；B 加水平杆（强但难打印，箭头
//       指向左右顶点）；C 加竖直杆（强且易打印，箭头指向左右）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 302
#let kit = kit(W, H, wcm: 13.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let linec = rgb("#2a2a2a")
#let arrc = rgb("#9a9a9a")
#let arrs = rgb("#6a6a6a")

// 竖向箭头（上向下 / 下向上）
#let v箭头(x, y0, y1, up: false) = {
  if up {
    ln((x, y0), (x, y1), stroke: st(arrc, 9pt))
    pl(((x - 14, y1 + 2), (x + 14, y1 + 2), (x, y1 - 22)), close: true, fill: arrc, stroke: 0.6pt + arrs)
  } else {
    ln((x, y0), (x, y1), stroke: st(arrc, 9pt))
    pl(((x - 14, y1 - 2), (x + 14, y1 - 2), (x, y1 + 22)), close: true, fill: arrc, stroke: 0.6pt + arrs)
  }
}
// 水平箭头（指向左 / 右）
#let h箭头(y, x0, x1) = {
  ln((x0, y), (x1, y), stroke: st(arrc, 9pt))
  let d = if x1 > x0 { 1 } else { -1 }
  pl(((x1 - d * 2, y - 14), (x1 - d * 2, y + 14), (x1 + d * 22, y)), close: true, fill: arrc, stroke: 0.6pt + arrs)
}

#let diamond(cx, cy, w, h) = {
  pl(((cx, cy - h), (cx + w, cy), (cx, cy + h), (cx - w, cy)), close: true, fill: white, stroke: st(linec, 3.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- A：仅外框 ----
  let cxA = 86
  diamond(cxA, 156, 74, 122)
  v箭头(cxA, 4, 34)
  v箭头(cxA, 278, 306, up: true)
  txt(cxA, 330, [$A$], size: 15pt, fill: black)

  // ---- B：加水平杆 ----
  let cxB = 270
  diamond(cxB, 156, 74, 122)
  ln((cxB - 74, 156), (cxB + 74, 156), stroke: st(linec, 3.4pt))
  v箭头(cxB, 4, 34)
  v箭头(cxB, 278, 306, up: true)
  txt(cxB, 330, [$B$], size: 15pt, fill: black)

  // ---- C：加竖直杆 ----
  let cxC = 520
  diamond(cxC, 156, 74, 122)
  ln((cxC, 34), (cxC, 278), stroke: st(linec, 3.4pt))
  h箭头(156, 420, 446)
  h箭头(156, 620, 594)
  txt(cxC, 330, [$C$], size: 15pt, fill: black)
})
