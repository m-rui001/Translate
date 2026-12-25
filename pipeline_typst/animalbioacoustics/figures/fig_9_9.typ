// 图 9.9 每分钟声音数量随样本序号的变化：散点（左）与折线（右）
#set page(width: 12cm, height: 6.69cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 823
#let H = 459
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(225)
#let green = rgb("#5a9a4a")
#let blue = rgb("#4a6a9a")

// 数据点（sample 5..62，每分钟声音数量）
#let data = ((5, 0.2), (7, 0), (8, 0.3), (10, 0.1), (11, 0.2), (12, 0.1), (14, 0.1), (14, 2.0), (16, 1.8), (17, 4.0), (17, 4.8), (18, 1.0), (18, 8.0), (19, 16.5), (24, 9.8), (26, 2.5), (26, 14.3), (27, 0.2), (29, 1.2), (31, 0.1), (32, 0.5), (34, 1.5), (38, 3.2), (39, 0.2), (40, 5.9), (41, 0.6), (44, 0.2), (45, 0.8), (46, 0.2), (48, 1.5), (49, 3.2), (51, 2.2), (52, 6.8), (53, 8.3), (54, 20.1), (55, 26.9), (56, 2.2), (57, 0.1), (58, 0.1), (59, 0.1), (60, 3.2), (61, 0.1), (62, 0.5))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 两个面板
  let panels = ((30, 345), (430, 745))
  for (pi, (px0, px1)) in panels.enumerate() {
    let y0 = 20
    let y1 = 380
    draw.rect(P(px0, y0), P(px1, y1), fill: white, stroke: 0.9pt + ink)
    let fx(s) = px0 + s / 65 * (px1 - px0)
    let fy(v) = y1 - v / 28 * (y1 - y0)
    for v in (0, 5, 10, 15, 20, 25) {
      draw.line(P(px0 - 5, fy(v)), P(px0, fy(v)), stroke: 0.7pt + ink)
      draw.content(P(px0 - 10, fy(v)), anchor: "east", text(size: 11pt, fill: ink)[#v])
    }
    for s in (0, 10, 20, 30, 40, 50, 60) {
      draw.line(P(fx(s), y1), P(fx(s), y1 + 5), stroke: 0.7pt + ink)
      draw.content(P(fx(s), y1 + 18), anchor: "center", text(size: 11pt, fill: ink)[#s])
    }
    draw.content(P((px0 + px1) / 2, y1 + 40), anchor: "center", text(size: 13pt, fill: ink)[样本])
    draw.content(P(16, (y0 + y1) / 2), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[每分钟声音数]))
    if pi == 0 {
      for (s, v) in data {
        draw.circle(P(fx(s), fy(v)), radius: 5.5 * u, fill: green, stroke: 1.2pt + ink)
      }
    } else {
      // 折线：在 sample 14-20 与 52-62 处有峰
      let series = ((8, 0.2), (10, 1.0), (12, 2.0), (13, 4.5), (14, 3.0), (15, 2.0), (16, 16.5), (17, 1.5), (19, 0.8), (20, 9.8), (21, 1.2), (23, 0.5), (24, 2.8), (25, 1.0), (26, 14.3), (27, 0.8), (29, 1.2), (31, 0.2), (33, 1.0), (35, 0.3), (38, 0.6), (40, 3.2), (41, 0.5), (45, 0.2), (47, 1.5), (49, 2.5), (50, 0.8), (52, 6.8), (53, 2.5), (54, 20.1), (55, 2.0), (56, 27.0), (57, 0.8), (58, 2.2), (59, 0.5), (60, 3.2), (61, 0.5), (62, 0.2))
      draw.line(..series.map(((s, v)) => P(fx(s), fy(v))), stroke: 1.4pt + blue)
    }
  }
})
