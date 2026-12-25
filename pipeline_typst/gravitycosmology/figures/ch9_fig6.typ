// 图 9.6：不同模型下随机引力波背景（F 弦与普通弦）
#set page(width: 15cm, height: (15 * 633 / 1077) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1077
#let H = 633
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 100
  let x1 = 960
  let y0 = 30
  let y1 = 510
  let Xp = (v) => x0 + (v + 10) / 10 * (x1 - x0)
  let Yp = (v) => y0 + (-7 - v) / 6 * (y1 - y0)
  axis-box(P, x0, y0, x1, y1, (-10, -8, -6, -4, -2, 0), (-12, -10, -8), xfmt: v => $10^(#v)$, yfmt: v => $10^(#v)$, fs: 8pt)
  draw.content(P((x0 + x1) / 2, y1 + 34), text(size: 11pt)[$f ("Hz")$])
  draw.content(P(x0 - 55, (y0 + y1) / 2), text(size: 11pt, rotate(-90deg, reflow: true)[$Omega_"gw" h^2$]))
  // 紫色：全模型；绿色：F 弦；橙虚线：P=0.3 普通弦
  plot-line(Xp, Yp, P, ((-7.6, -12.2), (-7.5, -10.5), (-7.2, -10.35), (-7.0, -10.5), (-6.5, -11.0), (-6.3, -10.9), (-6.1, -9.5), (-5.8, -8.4), (-5.4, -7.9), (-5.1, -7.75), (-4.7, -7.85), (-4.0, -8.25), (-3.0, -9.0), (-2.0, -9.55), (-1.0, -9.85), (0.5, -10.05)), purple, smooth: true, w: 1.3pt)
  plot-line(Xp, Yp, P, ((-7.3, -10.3), (-7.2, -9.9), (-7.0, -8.7), (-6.5, -8.15), (-5.9, -8.05), (-5.6, -8.35), (-5.3, -8.25), (-4.8, -8.35), (-4.0, -8.65), (-3.0, -9.3), (-2.0, -9.75), (-1.0, -9.95), (0.5, -10.12)), green, smooth: true, w: 1.3pt)
  plot-line(Xp, Yp, P, ((-5.9, -9.8), (-5.75, -8.0), (-5.35, -7.9), (-4.8, -8.35), (-4.0, -8.7), (-3.0, -9.35), (-2.0, -9.78), (-1.0, -9.97), (0.5, -10.14)), rgb("#e67e22"), smooth: true, w: 1.1pt, dash: "dashed")
})
