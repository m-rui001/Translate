// 图 6.8 不同传播模型下传播损失随距离的变化（球面/柱面/混合/含吸收）
#set page(width: 12.5cm, height: 10.09cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 818
#let H = 660
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let blue = rgb("#1f6fb5")
#let red = rgb("#c94a1a")
#let orange = rgb("#e0a01a")
#let purple = rgb("#7a2a9a")
#let green = rgb("#2a8a2a")
#let cyan = rgb("#2a9ac9")
#let gl = luma(215)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 100
  let x1 = 790
  let y0 = 20
  let y1 = 590
  // 映射：x 对数 1..1e5；y 0..100 dB
  let fx(r) = x0 + calc.log(r, base: 10) / 5 * (x1 - x0)
  let fy(db) = y1 - db / 100 * (y1 - y0)
  // 网格
  for e in range(0, 6) {
    draw.line(P(fx(calc.pow(10, e)), y0), P(fx(calc.pow(10, e)), y1), stroke: 0.35pt + gl)
  }
  for db in range(0, 11).map(i => i * 10) {
    draw.line(P(x0, fy(db)), P(x1, fy(db)), stroke: 0.35pt + gl)
  }
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 0.9pt + ink)
  // 轴刻度标签
  let xlbls = ([10#super[0]], [10#super[1]], [10#super[2]], [10#super[3]], [10#super[4]], [10#super[5]])
  for (e, lbl) in xlbls.enumerate() {
    draw.content(P(fx(calc.pow(10, e)), y1 + 22), anchor: "center", text(size: 9.5pt, fill: ink)[#lbl])
  }
  for db in range(0, 11).map(i => i * 10) {
    draw.content(P(x0 - 12, fy(db)), anchor: "east", text(size: 9pt, fill: ink)[#db])
  }
  draw.content(P((x0 + x1) / 2, y1 + 58), anchor: "center", text(size: 11.5pt, fill: ink)[距离（m）])
  draw.content(P(36, (y0 + y1) / 2), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[传播损失（dB）]))

  // 曲线函数
  let sph(r) = 20 * calc.log(r, base: 10)
  let cyl(r) = 10 * calc.log(r, base: 10)
  let mix(r) = if r <= 100 { 20 * calc.log(r, base: 10) } else { 40 + 10 * calc.log(r / 100, base: 10) }
  let withabs(f, alpha) = r => sph(r) + alpha * (r - 1) / 1000
  let curves = (
    (sph, blue, [球面扩展]),
    (cyl, red, [柱面扩展]),
    (mix, orange, [混合，$R_t = 100$ m]),
    (withabs(1000, 0.06), purple, [球面 + 吸收，$f = 1$ kHz]),
    (withabs(10000, 0.60), green, [球面 + 吸收，$f = 10$ kHz]),
    (withabs(100000, 30.0), cyan, [球面 + 吸收，$f = 100$ kHz]),
  )
  for (fn, col, txt) in curves {
    let pts = ()
    for i in range(0, 601) {
      let e = i / 600 * 5
      let r = calc.pow(10, e)
      let v = fn(r)
      if v <= 100.5 { pts.push(P(fx(r), fy(calc.min(100, v)))) }
    }
    draw.line(..pts, stroke: 1.8pt + col)
  }
  // 图例
  draw.rect(P(140, 40), P(430, 208), fill: white, stroke: 0.8pt + ink)
  for (i, (fn, col, txt)) in curves.enumerate() {
    let y = 62 + i * 24
    draw.line(P(154, y), P(212, y), stroke: 1.8pt + col)
    draw.content(P(222, y), anchor: "west", text(size: 9pt, fill: ink)[#txt])
  }
})
