// 图 7.8 两处站点的长时间声谱图对比：(a)(b) 蓝色背景上的宽频噪声与水平带
#set page(width: 14cm, height: 6.46cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1136
#let H = 524
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let bg = rgb("#2a3a9a")
#let cyan = rgb("#5ac9d8")
#let yellow = rgb("#d8d05a")

// 声谱面板
#let sp(x0, y0, x1, y1, label, seed) = {
  // 深蓝底
  draw.rect(P(x0, y0), P(x1, y1), fill: bg, stroke: 0.8pt + ink)
  // 深蓝-紫的底部低频带
  draw.rect(P(x0 + 1, y1 - 40), P(x1 - 1, y1 - 1), fill: rgb("#3a2a8a"), stroke: none)
  // 水平持续弱带
  for (yy, col, th) in ((y1 - 120, cyan, 3.0), (y1 - 180, cyan, 2.0), (y1 - 240, rgb("#4a9ac9"), 1.8)) {
    for i in range(0, 120) {
      let x = x0 + 6 + i * (x1 - x0 - 12) / 120
      draw.line(P(x, yy + 3 * calc.sin(i * 0.3 + seed)), P(x + 6, yy + 3 * calc.sin(i * 0.3 + seed + 0.4)), stroke: th * 1pt + col)
    }
  }
  // 垂直瞬态亮条（青/黄）
  for i in range(0, 70) {
    let x = x0 + 8 + calc.rem(calc.abs(calc.sin(i * 12.9898 + seed) * 431), x1 - x0 - 16)
    let y0b = y1 - 60 - calc.rem(calc.abs(calc.sin(i * 7.233 + seed)), 1) * (y1 - y0 - 80)
    let len = 30 + calc.rem(calc.abs(calc.sin(i * 3.1 + seed)) * 140, 120)
    let col = if calc.rem(i, 5) == 0 { yellow } else if calc.rem(i, 3) == 0 { cyan } else { rgb("#4a8ac9") }
    draw.line(P(x, y0b), P(x, calc.max(y0 + 6, y0b - len)), stroke: 1.4pt + col)
  }
  // 中频亮雾区（成片浅蓝）
  for i in range(0, 500) {
    let x = x0 + 10 + calc.rem(calc.abs(calc.sin(i * 12.9898 + seed * 2) * 431), x1 - x0 - 20)
    let y = y0 + 30 + calc.rem(calc.abs(calc.sin(i * 78.233 + seed)) * 431, (y1 - y0 - 70))
    draw.line(P(x, y), P(x + 10, y + 2), stroke: 1.6pt + rgb("#4a9ac9").transparentize(55%))
  }
  // 标签
  draw.content(P(x0 + 18, y0 + 22), anchor: "west", text(size: 12pt, weight: "bold", fill: white)[#label])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 两幅面板：左 60..560，右 600..1100
  sp(62, 20, 556, 452, "a", 1.0)
  sp(612, 20, 1106, 452, "b", 2.7)
  // 频率轴 0..20 kHz
  draw.content(P(40, (20 + 452) / 2), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[频率（kHz）]))
  for (v, y) in ((0, 452), (5, 344), (10, 236), (15, 128), (20, 20)) {
    draw.content(P(50, y), anchor: "east", text(size: 10pt, fill: ink)[#v])
  }
  // 时间刻度（两图共用）
  for (i, s) in ((0, "12"), (1, "16"), (2, "20"), (3, "00"), (4, "04"), (5, "08")) {
    draw.content(P(88 + i * 78, 478), anchor: "center", text(size: 10pt, fill: ink)[#s])
    draw.content(P(638 + i * 78, 478), anchor: "center", text(size: 10pt, fill: ink)[#s])
  }
  draw.content(P(309, 502), anchor: "center", text(size: 12pt, fill: ink)[时间（h）])
  draw.content(P(859, 502), anchor: "center", text(size: 12pt, fill: ink)[时间（h）])
})
