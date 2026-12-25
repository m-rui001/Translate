// 图 2.16：受迫阻尼谐振子在其固有频率 ω_o 驱动下的增长（左）与关闭驱动后的自由衰减（右）
#set page(width: 14cm, height: 4.0cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 320
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左：驱动增长段（x 0..530）：幅度从 15 增长到约 135
  let grow = range(0, 2651).map(i => {
    let x = i * 0.2
    let env = 15 + 125 * calc.pow(x / 530, 0.75)
    P(x, 170 - env * calc.sin(2 * calc.pi * x / 12.5))
  })
  draw.line(..grow, stroke: 1.3pt + ink)
  // 右：关闭驱动后衰减（x 600..1120）：先小幅上升至 x=830 处最大，再缓慢衰减
  let decay = range(0, 2601).map(i => {
    let x = 600 + i * 0.2
    let env = if x <= 830 {
      25 + 120 * calc.pow((x - 600) / 230, 0.8)
    } else {
      12 + 133 * calc.exp(-(x - 830) / 260)
    }
    P(x, 170 - env * calc.sin(2 * calc.pi * (x - 600) / 12.3))
  })
  draw.line(..decay, stroke: 1.3pt + ink)
})
