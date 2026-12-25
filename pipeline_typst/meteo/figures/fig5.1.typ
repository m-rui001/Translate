// =====================================================================
// 图 5.1 —— 物理模态与计算模态示意（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig5.1.png（1065×415 px）
//
// 蓝色圆点与弧线：物理模态（u=1 在偶数步，从 n 指向 n+2）；
// 红色圆点与弧线：计算模态（u=-1 在奇数步）；
// 黑线：两模态未耦合时的合成解，每个时间步变号。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1065
#let H = 415
#let u = 13.2 / W
#set page(width: 13.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let rtext(angle, body) = text(rotate(angle, reflow: true, body))

#let c-ink = rgb("#1a1a1a")
#let c-blue = rgb("#2f5597")
#let c-red = rgb("#d62728")

// 蓝色弧线（物理模态）：从 (xa,90) 到 (xb,90)，向上拱起
#let up-arc(xa, xb) = {
  let pts = ()
  for i in range(0, 41) {
    let t = i / 40
    let x = xa + (xb - xa) * t
    let y = 90 - 58 * 4 * t * (1 - t)
    pts.push(P(x, y))
  }
  pts
}
// 红色弧线（计算模态）：从 (xa,230) 到 (xb,230)，向下拱起
#let dn-arc(xa, xb) = {
  let pts = ()
  for i in range(0, 41) {
    let t = i / 40
    let x = xa + (xb - xa) * t
    let y = 230 + 58 * 4 * t * (1 - t)
    pts.push(P(x, y))
  }
  pts
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(158, 360), P(158, 22), stroke: 1.2pt + c-ink, mark: (end: (symbol: ">", fill: c-ink)))
  draw.line(P(158, 360), P(1046, 360), stroke: 1.2pt + c-ink, mark: (end: (symbol: ">", fill: c-ink)))
  draw.content(P(100, 28), text(size: 14pt)[$u_n$])
  draw.content(P(1020, 385), text(size: 14pt)[$n$])

  // ---- 水平虚线：u=1 与 u=-1 ----
  let dash = (paint: c-ink, thickness: 1pt, dash: (array: (4pt, 4pt)))
  draw.line(P(158, 90), P(1010, 90), stroke: dash)
  draw.line(P(158, 230), P(1010, 230), stroke: dash)

  // ---- 坐标刻度 ----
  for k in range(0, 9) {
    let x = 158 + 100.5 * k
    draw.line(P(x, 352), P(x, 368), stroke: 1pt + c-ink)
    draw.content(P(x, 390), text(size: 12pt)[#k])
  }
  draw.content(P(140, 90), text(size: 12pt)[$1$], anchor: "east")
  draw.content(P(140, 230), text(size: 12pt)[$-1$], anchor: "east")

  // ---- 黑色折线（合成解） ----
  let zig = ()
  for k in range(0, 9) {
    let x = 158 + 100.5 * k
    let y = if calc.rem(k, 2) == 0 { 90 } else { 230 }
    zig.push(P(x, y))
  }
  draw.line(..zig, stroke: 1.4pt + c-ink)

  // ---- 蓝色弧线与圆点（物理模态） ----
  for k in (0, 2, 4, 6) {
    let xa = 158 + 100.5 * k
    let xb = 158 + 100.5 * (k + 2)
    draw.line(..up-arc(xa + 4, xb - 4), stroke: 1.4pt + c-blue, mark: (end: (symbol: ">", fill: c-blue)))
  }
  for k in (0, 2, 4, 6, 8) {
    let x = 158 + 100.5 * k
    draw.circle(P(x, 90), radius: 9 * u, fill: c-blue, stroke: none)
  }
  // ---- 红色弧线与圆点（计算模态） ----
  for k in (1, 3, 5, 7) {
    let xa = 158 + 100.5 * k
    let xb = 158 + 100.5 * (k + 2)
    draw.line(..dn-arc(xa + 4, xb - 4), stroke: 1.4pt + c-red, mark: (end: (symbol: ">", fill: c-red)))
  }
  for k in (1, 3, 5, 7) {
    let x = 158 + 100.5 * k
    draw.circle(P(x, 230), radius: 9 * u, fill: c-red, stroke: none)
  }

  // ---- Δt 双向箭头 ----
  draw.line(P(160, 315), P(256, 315), stroke: 1.2pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))
  draw.content(P(208, 290), text(size: 14pt)[$Delta t$])
})
