// 图 7.15 六个站点/时段的声谱图比较（a-f），示水平谐波与垂直脉冲特征
#set page(width: 13cm, height: 14.77cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1133
#let H = 1287
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let bg = rgb("#2a3a9a")

#let spec(x0, y0, x1, y1, label, seed, mode) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: bg, stroke: 0.8pt + ink)
  // 底部低频暗带
  draw.rect(P(x0 + 1, y1 - 60), P(x1 - 1, y1 - 1), fill: rgb("#3a2a8a"), stroke: none)
  // 水平谐波带（数量/亮度按 mode 变化）
  let nb = if mode == 0 { 5 } else if mode == 1 { 8 } else { 4 }
  for k in range(nb) {
    let yy = y1 - 70 - k * 34
    let col = if k < 2 { rgb("#d8d05a") } else { rgb("#4a9ac9") }
    for i in range(0, 80) {
      let x = x0 + 8 + i * (x1 - x0 - 16) / 80
      draw.line(P(x, yy + 3 * calc.sin(i * 0.35 + seed + k)), P(x + 7, yy + 3 * calc.sin(i * 0.35 + seed + k + 0.4)), stroke: (if k < 2 { 4pt } else { 2.2pt }) + col)
    }
  }
  // 垂直脉冲
  for i in range(0, 35) {
    let x = x0 + 12 + calc.rem(calc.abs(calc.sin(i * 12.9898 + seed) * 431), x1 - x0 - 24)
    let yb = y1 - 60 - calc.rem(calc.abs(calc.sin(i * 7.233 + seed)) * 431, y1 - y0 - 100)
    let len = 40 + calc.rem(calc.abs(calc.sin(i * 3.1 + seed)) * 150, 100)
    draw.line(P(x, yb), P(x, calc.max(y0 + 8, yb - len)), stroke: 1.2pt + (if calc.rem(i, 4) == 0 { rgb("#d8d05a") } else { rgb("#5ac9d8") }))
  }
  // 噪声底
  for i in range(0, 200) {
    let x = x0 + 4 + calc.rem(calc.abs(calc.sin(i * 12.9898 + seed * 3) * 431), x1 - x0 - 8)
    let y = y0 + 4 + calc.rem(calc.abs(calc.sin(i * 78.233 + seed)) * 431, y1 - y0 - 8)
    draw.line(P(x, y), P(x + 4, y + 1), stroke: 0.8pt + rgb("#4a7ab5").transparentize(50%))
  }
  draw.content(P(x0 + 18, y0 + 20), anchor: "west", text(size: 11pt, weight: "bold", fill: white)[#label])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 2 列 × 3 行
  let labels = ("a", "b", "c", "d", "e", "f")
  let modes = (0, 1, 2, 1, 0, 2)
  for k in range(6) {
    let col = calc.rem(k, 2)
    let row = calc.floor(k / 2)
    let x0 = 70 + col * 545
    let y0 = 20 + row * 415
    spec(x0, y0, x0 + 510, y0 + 360, labels.at(k), 1.3 + k * 1.7, modes.at(k))
  }
  // 坐标轴标注（左列每行频率、底部时间）
  for row in range(3) {
    let y0 = 20 + row * 415
    draw.content(P(40, y0 + 180), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[频率（kHz）]))
    for (v, frac) in ((20, 0.0), (15, 0.25), (10, 0.5), (5, 0.75), (0, 1.0)) {
      draw.content(P(58, y0 + frac * 355), anchor: "east", text(size: 9.4pt, fill: ink)[#v])
    }
    draw.content(P(325, y0 + 388), anchor: "center", text(size: 11pt, fill: ink)[时间（h）])
    draw.content(P(870, y0 + 388), anchor: "center", text(size: 11pt, fill: ink)[时间（h）])
  }
})
