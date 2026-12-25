// =====================================================================
// 图 2.29 —— 弦的离散化：两种节点划分方式（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_29.png（952×249 px）
//
// 左：弦在中间分为两段（节点位于弦的折点处），标出节点位移 x1、x2；
// 右：弦分为三段，中间带一个可动质量节点，标出 x1、x2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 952
#let H = 249
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.4pt)

// 斜线阴影矩形（墙）
#let hatch(x0, y0, x1, y1, step: 12) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: st, fill: white)
  let hh = y1 - y0
  let c = x0 - hh
  while c < x1 {
    let xa = calc.max(x0, c)
    let xb = calc.min(x1, c + hh)
    if xb > xa + 0.1 {
      draw.line(P(xa, y1 - (xa - c)), P(xb, y1 - (xb - c)), stroke: stroke(paint: ink, thickness: 0.9pt))
    }
    c += step
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图 =================
  // 左右固定墙
  hatch(0, 190, 14, 246, step: 11)
  hatch(448, 190, 464, 246, step: 11)
  // 弦：左墙 → 节点1 → 节点2 → 右墙
  draw.line(P(14, 208), P(140, 12), P(265, 12), P(450, 222), stroke: st)
  draw.circle(P(140, 12), radius: 8 * u, fill: ink, stroke: none)
  draw.circle(P(265, 12), radius: 8 * u, fill: ink, stroke: none)
  // 底部水平参考线
  draw.line(P(0, 238), P(448, 238), stroke: st)
  draw.content(P(152, 230), text(size: 9pt, fill: ink, $x_1$), anchor: "center")
  draw.content(P(295, 230), text(size: 9pt, fill: ink, $x_2$), anchor: "center")

  // ================= 右图 =================
  // 左右固定墙
  hatch(490, 78, 506, 134, step: 11)
  hatch(936, 78, 952, 134, step: 11)
  // 弦：左墙 → 上节点 → 下节点 → 右墙
  draw.line(P(506, 108), P(628, 12), P(790, 225), P(936, 108), stroke: st)
  draw.circle(P(628, 12), radius: 8 * u, fill: ink, stroke: none)
  draw.circle(P(790, 225), radius: 8 * u, fill: ink, stroke: none)
  // 水平参考线
  draw.line(P(506, 120), P(936, 120), stroke: stroke(paint: ink, thickness: 1.1pt))
  draw.content(P(648, 140), text(size: 9pt, fill: ink, $x_1$), anchor: "center")
  draw.content(P(812, 140), text(size: 9pt, fill: ink, $x_2$), anchor: "center")
})
