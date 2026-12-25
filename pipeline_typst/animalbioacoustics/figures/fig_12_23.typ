// 图 12.21 海豚不同行为情境下每秒咔哒声数随时间变化：A 攻击、B 接近、C 联络、D 编队、E 抚理
#set page(width: 13.5cm, height: 6.1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1080
#let H = 490
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 行为条件数据：时间分段上的点击率水平段 (t0, t1, rate dB-ish)
#let series = (
  ("A 争斗", rgb("#c03020"), ((0.0, 0.5, 18), (0.5, 1.2, 85), (1.2, 1.8, 42), (1.8, 2.5, 96), (2.5, 3.2, 30))),
  ("B 接近", rgb("#e08a20"), ((0.0, 0.8, 24), (0.8, 1.6, 58), (1.6, 2.2, 78), (2.2, 3.0, 36))),
  ("C 接触", rgb("#2a7a3a"), ((0.0, 0.7, 12), (0.7, 1.4, 24), (1.4, 2.1, 10), (2.1, 3.0, 20))),
  ("D 梯队", rgb("#2a5aa8"), ((0.0, 0.9, 8), (0.9, 1.7, 16), (1.7, 2.4, 10), (2.4, 3.0, 14))),
  ("E 理毛", rgb("#8a4aa8"), ((0.0, 0.6, 14), (0.6, 1.3, 22), (1.3, 2.0, 12), (2.0, 3.0, 18))),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 110
  let x1 = 1030
  let y0 = 30
  let y1 = 400
  let fx(t) = x0 + t / 3.0 * (x1 - x0)
  let fy(v) = y1 - v / 100 * (y1 - y0)
  // 坐标轴
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.0pt + ink)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.0pt + ink)
  for v in (0, 20, 40, 60, 80, 100) {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.28pt + luma(218))
    draw.line(P(x0 - 5, fy(v)), P(x0, fy(v)), stroke: 0.7pt + ink)
    draw.content(P(x0 - 9, fy(v)), anchor: "east", text(size: 7pt, fill: ink)[#v])
  }
  for t in (0, 0.5, 1.0, 1.5, 2.0, 2.5, 3.0) {
    draw.line(P(fx(t), y1), P(fx(t), y1 + 5), stroke: 0.7pt + ink)
    draw.content(P(fx(t), y1 + 16), anchor: "center", text(size: 7pt, fill: ink)[#t])
  }
  draw.content(P((x0 + x1) / 2, y1 + 42), anchor: "center", text(size: 9pt, fill: ink)[时间（min）])
  draw.content(P(26, (y0 + y1) / 2), anchor: "center", text(size: 9pt, fill: ink, rotate(-90deg, reflow: true)[每秒咔哒数]))
  // 5 条阶梯线（上下偏移避免重叠）
  for (i, (name, col, segs)) in series.enumerate() {
    let dy = i * 0.0
    for (t0, t1, v) in segs {
      draw.line(P(fx(t0), fy(v + dy)), P(fx(t1), fy(v + dy)), stroke: 2.4pt + col)
    }
    draw.content(P(x0 + 14, 44 + i * 22), anchor: "west", text(size: 7.8pt, fill: col)[#name])
  }
})
