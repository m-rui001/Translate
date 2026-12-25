// 图 13.7 三种蟋蟀听觉中间神经元 AN1 的标准化调谐曲线：P. podagrosus（P.p.，高噪声环境）、G. bimaculatus（G.b.）、G. campestris（G.c.）
#set page(width: 10cm, height: 7.46cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 563
#let H = 420
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 70
  let x1 = 480
  let y0 = 30
  let y1 = 350
  // x: 标准化频率 -1.5..1.5 kHz；y: 相对阈值 0..35 dB
  let fx(v) = x0 + (v + 1.5) / 3 * (x1 - x0)
  let fy(v) = y1 - v / 35 * (y1 - y0)
  for v in (0, 5, 10, 15, 20, 25, 30, 35) {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.28pt + luma(218))
    draw.line(P(x0 - 5, fy(v)), P(x0, fy(v)), stroke: 0.6pt + ink)
    draw.content(P(x0 - 8, fy(v)), anchor: "east", text(size: 7.4pt, fill: ink)[#v])
  }
  for v in (-1.5, -1.0, -0.5, 0.0, 0.5, 1.0, 1.5) {
    draw.line(P(fx(v), y1), P(fx(v), y1 + 5), stroke: 0.6pt + ink)
    draw.content(P(fx(v), y1 + 16), anchor: "center", text(size: 7.4pt, fill: ink)[#v])
  }
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.9pt + ink)
  draw.line(P(x0, y1), P(x1, y1), stroke: 0.9pt + ink)
  draw.content(P((x0 + x1) / 2, y1 + 44), anchor: "center", text(size: 8.6pt, fill: ink)[Standardized frequency [kHz]])
  draw.content(P(20, (y0 + y1) / 2), anchor: "center", text(size: 8.6pt, fill: ink, rotate(-90deg, reflow: true)[Relative threshold [dB]]))
  // 调谐曲线（V 形，最低点在 0）
  // P.p.：右侧陡、左侧较宽
  let pp = ((-1.5, 33), (-1.2, 26), (-0.9, 18), (-0.6, 9), (-0.3, 2), (0, 0), (0.25, 6), (0.45, 13), (0.65, 22), (0.85, 30), (1.05, 35))
  // G.b.：中等
  let gb = ((-1.5, 27), (-1.1, 22), (-0.7, 13), (-0.35, 4), (0, 0), (0.35, 4), (0.7, 10), (1.0, 17), (1.3, 22), (1.5, 25))
  // G.c.：最平缓
  let gc = ((-1.5, 22), (-1.1, 17), (-0.7, 11), (-0.35, 3), (0, 0), (0.35, 3), (0.7, 7), (1.0, 11), (1.3, 13), (1.5, 14))
  let toP(pts) = pts.map(((a, b)) => P(fx(a), fy(b)))
  draw.line(..toP(pp), stroke: 1.6pt + rgb("#2a7a2a"))
  draw.line(..toP(gb), stroke: 1.6pt + rgb("#1a1a1a"))
  draw.line(..toP(gc), stroke: 1.6pt + rgb("#6a6aa8"))
  // 标签
  draw.content(P(430, 52), anchor: "west", text(size: 8pt, fill: rgb("#2a7a2a"))[P.p.])
  draw.content(P(434, 150), anchor: "west", text(size: 8pt, fill: ink)[G.b.])
  draw.content(P(440, 250), anchor: "west", text(size: 8pt, fill: rgb("#6a6aa8"))[G.c.])
})
