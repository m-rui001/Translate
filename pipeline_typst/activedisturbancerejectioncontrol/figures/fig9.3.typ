// =====================================================================
// 图 9.3 —— 带增量限幅与自身限幅的抗饱和（AW）离散实现结构
// 原图：figures/fig9.3.png（671×296）
// u → 求和（−）→ Δu 限速器 → 求和 → u 限幅器 → u_lim；
// 输出经 z^-1 反馈到两个求和点，与增量限幅器的输出相减。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 671
#let kit = kit(671, 296, wcm: 11.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 11.0cm, height: 296 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let beige = rgb("#e9e0c8")
#let caxis = rgb("#1a1a1a")
#let cgray = rgb("#8a8a86")
#let fn = 0.85pt

// 饱和限幅器图标（S 形折线 + 坐标轴）
#let sat(x0, y0, x1, y1) = {
  rect(x0, y0, x1, y1, fill: white, stroke: st(caxis, 1.0pt), radius: 1.5pt)
  let cx = (x0 + x1) / 2
  let cy = (y0 + y1) / 2
  draw.line(P(cx, y0 + 10), P(cx, y1 - 10), stroke: st(caxis, 0.8pt))
  draw.line(P(x0 + 10, cy), P(x1 - 10, cy), stroke: st(caxis, 0.8pt))
  draw.catmull(P(x0 + 12, y1 - 16), P(cx - 8, y1 - 16), P(cx, cy), P(cx + 8, y0 + 16), P(x1 - 12, y0 + 16), stroke: st(caxis, 1.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, 296), fill: white, stroke: none)
  // 背景框
  rect(78, 8, 608, 250, fill: beige, stroke: none, radius: 12pt)

  // 输入 u
  txt(22, 60, [$u$], size: 11pt)
  arr((8, 72), (108, 72), col: caxis, t: 0.95pt, scale: 0.42)
  // 求和点 1
  circle(120, 72, 11, fill: white, stroke: st(caxis, fn))
  arr((131, 72), (176, 72), col: caxis, t: 0.95pt, scale: 0.42)
  txt(140, 100, [$-$], size: 10pt)
  // 增量限幅器
  sat(176, 42, 232, 100)
  arr((232, 72), (308, 72), col: caxis, t: 0.95pt, scale: 0.42)
  // 求和点 2
  circle(320, 72, 11, fill: white, stroke: st(caxis, fn))
  arr((331, 72), (395, 72), col: caxis, t: 0.95pt, scale: 0.42)
  // u 限幅器
  sat(395, 40, 452, 100)
  // 输出 u_lim
  draw.line(P(452, 72), P(600, 72), stroke: st(caxis, 0.95pt))
  draw.circle(P(530, 72), radius: 4.5 * u, fill: caxis, stroke: none)
  arr((600, 72), (636, 72), col: caxis, t: 0.95pt, scale: 0.42)
  txt(612, 54, [$u_("lim")$], size: 11pt)

  // 上方灰色标注
  draw.content(P(250, 30), text(size: 10pt, fill: cgray)[$Δ u_("max")$])
  draw.content(P(250, 46), text(size: 10pt, fill: cgray)[$u_("min")$])
  txt(310, 36, [$dot T_("S")$], size: 10pt, fill: cgray)
  draw.content(P(436, 26), text(size: 10pt, fill: cgray)[$u_("max")$])
  draw.content(P(436, 42), text(size: 10pt, fill: cgray)[$u_("min")$])

  // z^-1 反馈块
  rect(390, 172, 436, 228, fill: white, stroke: st(caxis, 1.0pt), radius: 1.5pt)
  txt(413, 200, [$z^(-1)$], size: 12pt)
  // 输出 → z^-1
  draw.line(P(530, 72), P(530, 200), P(436, 200), stroke: st(caxis, 0.95pt))
  arr((458, 200), (436, 200), col: caxis, t: 0.95pt, scale: 0.42)
  // z^-1 输出 → 两个求和点（下方反馈线）
  draw.line(P(390, 200), P(114, 200), P(114, 83), stroke: st(caxis, 0.95pt))
  draw.circle(P(308, 200), radius: 4.5 * u, fill: caxis, stroke: none)
  draw.line(P(308, 200), P(308, 83), stroke: st(caxis, 0.95pt))
  arr((114, 96), (114, 83), col: caxis, t: 0.9pt, scale: 0.4)
  arr((308, 96), (308, 83), col: caxis, t: 0.9pt, scale: 0.4)
})
