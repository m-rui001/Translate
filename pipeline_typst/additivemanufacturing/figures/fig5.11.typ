// =====================================================================
// 图 5.11 —— 拓扑优化结果的后处理方法
// 原图：figures/fig5.11.jpg（778×263）
// 结构：三幅支架并排：原始（棕色带锯齿内表面）、平滑网格
//       （灰色平滑网格）、NURBS 解释（银灰光滑曲面）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 263
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let brown = rgb("#6a4a48")
#let grey = rgb("#c8c8c8")
#let grey2 = rgb("#8a8a8a")
#let silver = rgb("#9a9a9a")

// 支架轮廓（中间开孔，支腿）
#let bracket(cx, col, stroke-col, width: 1.0, smooth: true) = {
  let top = ((cx - 66, 24), (cx + 66, 24))
  let body = (
    (cx - 62, 32), (cx - 42, 60), (cx - 50, 92), (cx - 30, 116),
    (cx - 44, 152), (cx - 36, 176), (cx - 56, 206), (cx - 46, 218),
    (cx - 26, 218), (cx - 16, 188), (cx - 4, 150), (cx, 120),
    (cx + 6, 150), (cx + 16, 190), (cx + 24, 218), (cx + 46, 218),
    (cx + 42, 196), (cx + 46, 148), (cx + 36, 100), (cx + 60, 58),
    (cx + 62, 32),
  )
  // 顶板
  draw.rect(P(cx - 74, 18), P(cx + 74, 28), fill: col, stroke: 0.7pt + stroke-col)
  // 底板
  draw.rect(P(cx - 68, 216), P(cx + 68, 228), fill: col, stroke: 0.7pt + stroke-col)
  // 主体
  if smooth {
    draw.line(..body.map(p => P(p.at(0), p.at(1))), close: true, fill: col, stroke: st(stroke-col, width * 0.6pt), radius: 3pt)
  } else {
    pl(body, close: true, fill: col, stroke: st(stroke-col, width * 0.6pt))
  }
  // 中央孔（白色椭圆）
  ell(cx, 136, 17, 28, fill: white, stroke: st(stroke-col, width * 0.5pt))
  // 上方两个小孔
  ell(cx - 22, 62, 8, 13, fill: white, stroke: st(stroke-col, width * 0.5pt))
  ell(cx + 22, 62, 8, 13, fill: white, stroke: st(stroke-col, width * 0.5pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 原始（棕色，带锯齿/像素化边缘）----
  bracket(126, brown, rgb("#3a2624"), width: 1.4, smooth: false)
  // 用一串小锯齿表现优化结果的锯齿边界（沿左右两侧）
  for k in range(6) {
    let y = 80 + k * 20
    pl(((84, y), (78, y + 6), (86, y + 9), (80, y + 15), (88, y + 18)), stroke: st(brown, 2.2pt))
    pl(((170, y), (176, y + 6), (168, y + 9), (174, y + 15), (166, y + 18)), stroke: st(brown, 2.2pt))
  }
  txt(126, 250, [原始], size: 11pt, fill: black)

  // ---- 平滑网格（浅灰平滑）----
  bracket(388, grey, rgb("#7a7a7a"), width: 1.0, smooth: true)
  // 网格线示意（表面淡线）
  for k in range(4) {
    let y = 48 + k * 42
    ln((330, y), (446, y), stroke: st(rgb("#e0e0e0"), 0.6pt))
  }
  txt(388, 250, [平滑网格], size: 11pt, fill: black)

  // ---- NURBS 解释（银灰金属感，渐变用整体灰）----
  bracket(648, silver, rgb("#555555"), width: 1.0, smooth: true)
  // 高光（白色细条）
  pl(((610, 40), (616, 80), (606, 120), (616, 160), (606, 200)), stroke: st(rgb("#e8e8e8"), 2.2pt))
  pl(((680, 40), (686, 80), (676, 120), (686, 160), (676, 200)), stroke: st(rgb("#e8e8e8"), 2.2pt))
  txt(648, 250, [NURBS 解释], size: 11pt, fill: black)

  // ---- 三个小坐标轴 ----
  for (cx, cy) in ((16, 200), (286, 200), (544, 200)) {
    ln((cx, cy), (cx + 16, cy), stroke: st(rgb("#d83a2a"), 1.2pt))
    ln((cx, cy), (cx, cy - 16), stroke: st(rgb("#3a9a3a"), 1.2pt))
    ln((cx, cy), (cx - 8, cy + 10), stroke: st(rgb("#3a5ac8"), 1.2pt))
  }
  // 顶部与底部红色小箭头（约束/载荷）
  for cx in (126, 388, 648) {
    ln((cx, 4), (cx, 16), stroke: st(rgb("#c83a2a"), 1.2pt))
    pl(((cx - 4, 10), (cx + 4, 10), (cx, 16)), close: true, fill: rgb("#c83a2a"), stroke: none)
    ln((cx, 232), (cx, 240), stroke: st(rgb("#c83a2a"), 1.2pt))
  }
})
