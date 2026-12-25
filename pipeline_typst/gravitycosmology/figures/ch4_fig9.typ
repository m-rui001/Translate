// 图 4.9：模型 I、II、III 下 Schwarzschild 带吸积盘黑洞的观测光度与光学外观
#set page(width: 15cm, height: (15 * 583 / 1138) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1138
#let H = 583
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 上排：三个光度曲线面板
  for ci in range(0, 3) {
    let ox = 50 + ci * 370
    let oy = 30
    let w = 320
    let h = 200
    let Xp = (v) => ox + (v - 1) / 14 * w
    let Yp = (v) => oy + (0.62 - v) / 0.62 * h
    axis-box(P, ox, oy, ox + w, oy + h, (2, 4, 6, 8, 10, 12, 14), (0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6), fs: 6pt)
    if ci == 0 {
      plot-line(Xp, Yp, P, ((1.0, 1.0), (4.2, 1.0), (5.25, 1.0), (5.28, 0.4), (5.35, 0.0), (5.6, 1.0), (5.62, 0.2), (5.7, 0.05), (6.0, 0.0), (6.8, 1.0), (7.0, 0.38), (7.2, 0.25), (8.0, 0.14), (9.0, 0.08), (11.0, 0.04), (14.0, 0.02)), blue, smooth: false, w: 1pt)
      draw.content(P(ox + 220, oy - 10), text(size: 7pt)[$I^"I"_"GB" (b)$])
    } else if ci == 1 {
      plot-line(Xp, Yp, P, ((1.0, 0.62), (4.0, 0.62), (4.05, 0.24), (4.5, 0.17), (5.0, 0.12), (5.25, 0.08), (5.27, 0.28), (5.35, 0.12), (5.6, 0.05), (6.5, 0.02), (9.0, 0.01), (14.0, 0.0)), blue, smooth: false, w: 1pt)
      draw.content(P(ox + 200, oy - 10), text(size: 7pt)[$I^"II"_"GB" (b)$])
    } else {
      plot-line(Xp, Yp, P, ((1.0, 0.62), (3.2, 0.62), (4.0, 0.55), (4.5, 0.44), (5.0, 0.42), (5.4, 0.38), (5.5, 0.53), (5.6, 0.36), (6.0, 0.28), (7.0, 0.18), (9.0, 0.08), (11.0, 0.04), (14.0, 0.02)), blue, smooth: true, w: 1pt)
      draw.content(P(ox + 200, oy - 10), text(size: 7pt)[$I^"III"_"GB" (b)$])
    }
    draw.content(P(ox + w + 8, oy + h), text(size: 6pt)[$b$])
    // 下排：圆形吸积盘图像
    let iy = 270
    let cx = ox + w / 2
    let cy = iy + 130
    draw.rect(P(ox, iy), P(ox + w, iy + 260), stroke: 0.5pt + rgb("#cccccc"))
    // 黑色盘背景与红黄发光环
    draw.circle(P(cx, cy), radius: 118 * u, fill: rgb("#0e0e0e"), stroke: none)
    for k in range(0, 14) {
      let rr = 118 - k * 3.4
      let col = if k < 3 { rgb("#1a0000") } else if k < 7 { rgb("#6b0000") } else if k < 10 { rgb("#c02010") } else if k < 12 { rgb("#f08020") } else { rgb("#50d050") }
      draw.circle(P(cx, cy), radius: rr * u, fill: col, stroke: none)
    }
    draw.circle(P(cx, cy), radius: 70 * u, fill: rgb("#180000"), stroke: none)
    draw.circle(P(cx, cy), radius: 70 * u, stroke: 0.8pt + rgb("#f08020"))
    // 右侧色标
    let cbx = ox + w + 10
    for k in range(0, 10) {
      let t = k / 9
      let col = if t < 0.3 { rgb("#1a0000") } else if t < 0.5 { rgb("#6b0000") } else if t < 0.7 { rgb("#c02010") } else if t < 0.85 { rgb("#f08020") } else { rgb("#50d050") }
      draw.rect(P(cbx, iy + 220 - k * 20), P(cbx + 10, iy + 240 - k * 20), fill: col, stroke: none)
    }
    draw.rect(P(cbx, iy + 20), P(cbx + 10, iy + 240), stroke: 0.5pt + ink)
    for v in (0, 0.2, 0.4, 0.6) { draw.content(P(cbx + 13, iy + 240 - v / 0.6 * 220), anchor: "west", text(size: 5pt, str(v))) }
  }
})
