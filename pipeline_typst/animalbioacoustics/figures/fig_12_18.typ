// 图 12.17 四种齿鲸的听觉阈值曲线（Risso's dolphin、Killer whale、Harbor porpoise、White-beaked dolphin）：阈值 dB re 20 µPa 随频率（kHz）变化
#set page(width: 11cm, height: 8.4cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 760
#let H = 580
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#let c_ri = rgb("#4a6aa8")
#let c_ka = rgb("#d08020")
#let c_hp = rgb("#2a9a4a")
#let c_wb = rgb("#b04040")

// 阈值数据（kHz, dB）
#let data = (
  (c_ri, "花纹海豚", ((1, 86), (2, 70), (5, 50), (10, 38), (20, 28), (40, 22), (60, 26))),
  (c_ka, "虎鲸", ((0.8, 80), (1.5, 66), (3, 55), (8, 38), (15, 24), (30, 22), (50, 40), (80, 62), (100, 78))),
  (c_hp, "港湾鼠海豚", ((1, 55), (2, 42), (5, 30), (10, 28), (20, 20), (40, 16), (80, 18), (120, 22))),
  (c_wb, "白喙斑纹海豚", ((0.8, 78), (1.5, 60), (4, 36), (10, 26), (20, 18), (40, 12), (80, 20), (110, 34))),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 90
  let x1 = 720
  let y0 = 30
  let y1 = 500
  let fx(f) = x0 + (calc.log(f, base: 10) - calc.log(0.7, base: 10)) / (calc.log(150, base: 10) - calc.log(0.7, base: 10)) * (x1 - x0)
  let fy(v) = y1 - v / 100 * (y1 - y0)
  // 网格
  for v in range(0, 11).map(i => i * 10) {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.28pt + luma(218))
    draw.line(P(x0 - 5, fy(v)), P(x0, fy(v)), stroke: 0.6pt + ink)
    draw.content(P(x0 - 8, fy(v)), anchor: "east", text(size: 7pt, fill: ink)[#v])
  }
  for f in (1, 2, 5, 10, 20, 50, 100) {
    draw.line(P(fx(f), y0), P(fx(f), y1), stroke: 0.35pt + luma(220))
    draw.line(P(fx(f), y1), P(fx(f), y1 + 5), stroke: 0.6pt + ink)
    draw.content(P(fx(f), y1 + 16), anchor: "center", text(size: 7pt, fill: ink)[#f])
  }
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.9pt + ink)
  draw.line(P(x0, y1), P(x1, y1), stroke: 0.9pt + ink)
  draw.content(P((x0 + x1) / 2, y1 + 42), anchor: "center", text(size: 9pt, fill: ink)[频率（kHz）])
  draw.content(P(24, (y0 + y1) / 2), anchor: "center", text(size: 9pt, fill: ink, rotate(-90deg, reflow: true)[听阈（dB re 20 µPa）]))
  // 四条曲线
  for (col, name, pts) in data {
    let pp = pts.map(((f, v)) => P(fx(f), fy(v)))
    draw.line(..pp, stroke: 1.6pt + col)
    for (f, v) in pts {
      let xx = fx(f)
      let yy = fy(v)
      draw.circle(P(xx, yy), radius: 4.2 * u, fill: white, stroke: 1.4pt + col)
    }
  }
  // 图例（右上）
  for (i, (col, name, _)) in data.enumerate() {
    let lx = 470
    let ly = 60 + i * 24
    draw.line(P(lx, ly), P(lx + 36, ly), stroke: 1.6pt + col)
    draw.circle(P(lx + 18, ly), radius: 4 * u, fill: white, stroke: 1.4pt + col)
    draw.content(P(lx + 44, ly), anchor: "west", text(size: 7.4pt, fill: ink)[#name])
  }
})
