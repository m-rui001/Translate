// ============================================================
//  图：离体轴突（FoN_OER_7-1_In-vitro-Axon，1281x~500）
//  A：神经元与有髓轴突，小框标出一段无髓轴突；
//  B：离体分离的轴突段，上方示沿轴突记录到的膜电位波动。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 500 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 神经元（简版，与 6-2 类似）
#let neuron(cx, cy, sc: 1) = {
  draw.bezier(P(cx - 30 * sc, cy - 40 * sc), P(cx, cy - 90 * sc), P(cx - 20 * sc, cy - 60 * sc), P(cx - 8 * sc, cy - 80 * sc), stroke: 2pt + black)
  draw.bezier(P(cx, cy - 90 * sc), P(cx + 40 * sc, cy - 70 * sc), P(cx + 20 * sc, cy - 85 * sc), P(cx + 30 * sc, cy - 75 * sc), stroke: 2pt + black)
  draw.bezier(P(cx + 40 * sc, cy - 70 * sc), P(cx + 45 * sc, cy), P(cx + 45 * sc, cy - 40 * sc), P(cx + 46 * sc, cy - 20 * sc), stroke: 2pt + black)
  draw.bezier(P(cx + 45 * sc, cy), P(cx + 30 * sc, cy + 50 * sc), P(cx + 42 * sc, cy + 30 * sc), P(cx + 36 * sc, cy + 45 * sc), stroke: 2pt + black)
  draw.bezier(P(cx + 30 * sc, cy + 50 * sc), P(cx - 20 * sc, cy + 55 * sc), P(cx + 10 * sc, cy + 58 * sc), P(cx - 6 * sc, cy + 55 * sc), stroke: 2pt + black)
  draw.bezier(P(cx - 20 * sc, cy + 55 * sc), P(cx - 35 * sc, cy + 10 * sc), P(cx - 28 * sc, cy + 40 * sc), P(cx - 32 * sc, cy + 25 * sc), stroke: 2pt + black)
  draw.bezier(P(cx - 35 * sc, cy + 10 * sc), P(cx - 30 * sc, cy - 40 * sc), P(cx - 40 * sc, cy - 15 * sc), P(cx - 35 * sc, cy - 30 * sc), stroke: 2pt + black)
  draw.circle(P(cx + 5 * sc, cy), radius: (14 * u * sc, 11 * u * sc), fill: white, stroke: 1.6pt + black)
  // 树突分支
  for (dx, dy) in ((-70, -60), (-90, -10), (-70, 40), (-20, -90), (40, -95), (85, -40), (80, 30), (40, 80)) {
    draw.bezier(P(cx + dx * 0.4 * sc, cy + dy * 0.4 * sc), P(cx + dx * sc, cy + dy * sc), P(cx + dx * 0.6 * sc, cy + dy * 0.6 * sc), P(cx + dx * sc, cy + dy * sc), stroke: 1.8pt + black)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 500), fill: white, stroke: none)

  // ---------- A ----------
  T(P(40, 50), [A], size: 18pt)
  neuron(240, 260)
  // 轴突与髓鞘
  draw.bezier(P(290, 300), P(420, 380), P(340, 330), P(390, 365), stroke: 2.2pt + black)
  let segs = ((370, 355), (450, 385), (530, 405))
  for (x, y) in segs {
    draw.rect(P(x - 26, y - 14), P(x + 26, y + 14), radius: 0.2, fill: rgb("#9a9a9a"), stroke: 1.8pt + black)
  }
  // 末梢
  for (dx, dy) in ((30, -50), (55, -15), (60, 25), (40, 55)) {
    draw.bezier(P(560, 405), P(600 + dx, 405 + dy), P(580, 405), P(600 + dx, 405 + dy), stroke: 1.8pt + black)
    draw.circle(P(600 + dx, 405 + dy), radius: 0.05, fill: white, stroke: 1.8pt + black)
  }
  // 小框（轴突无髓段）
  draw.rect(P(450, 300), P(530, 360), fill: none, stroke: 1.6pt + black)
  // 放大线
  draw.line(P(450, 300), P(300, 110), stroke: 1.4pt + black)
  draw.line(P(530, 360), P(300, 200), stroke: 1.4pt + black)
  // 放大框（轴突圆柱）
  draw.line(..(P(300, 110), P(360, 110), P(360, 145), P(300, 145)), close: true, stroke: 1.4pt + black)
  draw.line(P(215, 115), P(215, 150), stroke: 1.6pt + black)
  draw.bezier(P(280, 118), P(320, 110), P(300, 112), P(310, 110), stroke: 1.8pt + black)
  // 放大框虚线（到右侧放大圆柱）
  draw.line(P(360, 145), P(430, 290), stroke: 1.4pt + black)

  // ---------- B ----------
  draw.line(P(560, 30), P(560, 480), stroke: 1.6pt + black)
  T(P(590, 50), [B], size: 18pt)
  // 轴突圆柱
  draw.rect(P(670, 220), P(940, 280), radius: 0.12, fill: white, stroke: 2pt + black)
  draw.circle(P(670, 250), radius: (12 * u, 30 * u), fill: white, stroke: 2pt + black)
  draw.circle(P(670, 250), radius: (6 * u, 18 * u), fill: white, stroke: 1.4pt + black)
  // 电位波动曲线（上方）
  let wave(xs, ys, n) = {
    for i in range(n) {
      let x = xs + i * 75
      draw.bezier(P(x, ys), P(x + 25, ys - 40), P(x + 10, ys - 25), P(x + 20, ys - 35), stroke: 2pt + black)
      draw.bezier(P(x + 25, ys - 40), P(x + 55, ys), P(x + 40, ys - 35), P(x + 50, ys - 10), stroke: 2pt + black)
    }
  }
  wave(600, 140, 5)
  wave(600, 90, 1)
})
