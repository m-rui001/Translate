// 图 1.11：正态分布曲线下 68%、95%、99.7% 面积与 ±1σ、±2σ、±3σ 区间
#set page(width: 14cm, height: 5.0cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 880
#let H = 314
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

// 中心 x=445，尺度：1σ = 125 px，基线 y=285，峰值高度 220
#let cx = 445
#let base = 285
#let sig = 125
#let gauss(x) = base - 220 * calc.exp(-0.5 * calc.pow((x - cx) / sig, 2))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 基线
  draw.line(P(8, base), P(872, base), stroke: 1.8pt + ink)
  // 正态曲线
  let pts = range(8, 873).map(x => P(x, gauss(x)))
  draw.line(..pts, stroke: 2pt + ink)
  // 两侧外边界竖线
  draw.line(P(40, 30), P(40, base), stroke: 1.4pt + ink)
  draw.line(P(850, 30), P(850, base), stroke: 1.4pt + ink)
  // ±1σ 虚线
  for s in (-1, 1) {
    let x = cx + s * sig
    draw.line(P(x, base), P(x, gauss(x)), stroke: (paint: ink, thickness: 1.4pt, dash: (5pt, 4pt)))
  }
  // ±2σ 竖线
  for s in (-2, 2) {
    let x = cx + s * sig
    draw.line(P(x, 55), P(x, base - 6), stroke: 1.5pt + ink)
  }
  // 顶部 99.7% 双箭头
  draw.line(P(42, 22), P(422, 22), stroke: 1.4pt + ink)
  draw.line(P(42, 22), P(56, 16), stroke: 1.4pt + ink)
  draw.line(P(42, 22), P(56, 28), stroke: 1.4pt + ink)
  draw.line(P(468, 22), P(848, 22), stroke: 1.4pt + ink)
  draw.line(P(848, 22), P(834, 16), stroke: 1.4pt + ink)
  draw.line(P(848, 22), P(834, 28), stroke: 1.4pt + ink)
  draw.content(P(cx, 38), anchor: "center", text(size: 15pt, fill: ink)[面积 99.7%])
  // 95% 双箭头
  draw.line(P(212, 82), P(412, 82), stroke: 1.4pt + ink)
  draw.line(P(212, 82), P(226, 76), stroke: 1.4pt + ink)
  draw.line(P(212, 82), P(226, 88), stroke: 1.4pt + ink)
  draw.line(P(478, 82), P(678, 82), stroke: 1.4pt + ink)
  draw.line(P(678, 82), P(664, 76), stroke: 1.4pt + ink)
  draw.line(P(678, 82), P(664, 88), stroke: 1.4pt + ink)
  draw.content(P(cx, 88), anchor: "center", text(size: 15pt, fill: ink)[面积 95%])
  // 68% 面积文字
  draw.content(P(cx, 240), anchor: "center", text(size: 15pt, fill: ink)[面积 68%])
  // 底部 σ 标签
  for k in range(-3, 4) {
    let x = cx + k * sig
    let lab = if k == 0 { "0σ" } else if k > 0 { "+#kσ" } else { "−#(-k)σ" }
    draw.line(P(x, base), P(x, base + 8), stroke: 1.4pt + ink)
    draw.content(P(x, 306), anchor: "center", text(size: 14pt, fill: ink)[#lab])
  }
})
