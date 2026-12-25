// =====================================================================
// 图 23.1  临界区引起的空闲时间
// 原图：pipeline_typst/parallelprogramming/figures/omp-idle.png（1294×625 px）
// 四条线程时间线：蓝色 = 有效工作；红色 = 临界区内串行工作；
// 绿色斜纹 = 等待进入临界区造成的空闲。横轴为时间。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1294
#let H = 625 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let blue = rgb("#2f7ff0")
#let red = rgb("#ff0000")
#let hcol = rgb("#1f9a1f")

// 绿色斜纹空闲段
#let idle(x0, x1, y0, y1) = {
  rc(P(x0, y0), P(x1, y1), fill: white, stroke: 1.4pt + hcol)
  let h = y1 - y0
  let c = x0
  while c < x1 + h {
    draw.line(P(c, y0), P(c + h, y1), stroke: (paint: hcol, thickness: 1.2pt))
    c += 10
  }
  rc(P(x0, y0), P(x1, y1), fill: none, stroke: 1.4pt + hcol)
}

// 一行：蓝 - 红 - 斜纹空闲 - 蓝
#let row(y0, y1, red-end, idle-end) = {
  rc(P(43, y0), P(red-end, y1), fill: blue, stroke: none)
  if idle-end > red-end {
    rc(P(red-end, y0), P(idle-end, y1), fill: red, stroke: none)
  }
  idle(idle-end, idle-end + 100, y0, y1)
  rc(P(idle-end + 100, y0), P(1253, y1), fill: blue, stroke: none)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1294, 625), fill: white, stroke: none)
  ln(P(43, 15), P(43, 468), thick: 2pt)
  ln(P(1253, 15), P(1253, 468), thick: 2pt)
  row(61, 120, 403, 403)
  row(176, 235, 403, 503)
  row(291, 350, 403, 702)
  row(406, 466, 403, 602)
  tx(P(400, 560), "时间", size: 18pt, weight: "bold")
  ln(P(565, 555), P(700, 555), thick: 2pt, arrow: true, scale: 0.8)
})
