// 图 8.26 蝙蝠回声定位脉冲的声谱图（上）与时间-振幅波形（下）
#set page(width: 10.5cm, height: 8.18cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 563
#let H = 439
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 紫色调声谱面板
#let spec(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#6a5a8a"), stroke: 0.8pt + ink)
  // 紫-蓝灰噪声
  for i in range(0, 260) {
    let x = x0 + 4 + calc.rem(calc.abs(calc.sin(i * 12.9898) * 437), x1 - x0 - 8)
    let y = y0 + 4 + calc.rem(calc.abs(calc.sin(i * 78.233) * 437), y1 - y0 - 8)
    let g = 90 + calc.floor(calc.abs(calc.sin(i * 3.2)) * 80)
    draw.line(P(x, y), P(x + 12, y + 1), stroke: 2.4pt + rgb(g, g + 8, g + 25))
  }
  // 多条谐波上扫轨迹：y 转换：f 0..36 kHz
  let fx(t) = x0 + t / 350 * (x1 - x0)
  let fy(f) = y1 - f / 36 * (y1 - y0)
  let traces = (
    ((50, 4), (100, 7), (150, 11), (200, 15), (250, 18), (258, 19)),
    ((50, 11), (100, 13), (150, 18), (200, 22), (250, 26), (258, 27)),
    ((50, 18), (100, 21), (150, 27), (200, 32), (250, 35)),
    ((265, 8), (300, 9), (340, 11), (350, 11)),
    ((265, 14), (300, 15), (340, 17)),
    ((265, 20), (300, 22), (340, 24)),
  )
  for tr in traces {
    draw.line(..tr.map(((t, f)) => P(fx(t), fy(f))), stroke: 5pt + luma(35))
    draw.line(..tr.map(((t, f)) => P(fx(t), fy(f))), stroke: 2.2pt + luma(15))
  }
  // 低频噪声带
  for i in range(0, 60) {
    let x = x0 + 6 + i * (x1 - x0 - 12) / 60
    draw.line(P(x, y1 - 22), P(x + 4, y1 - 26), stroke: 2.0pt + luma(60))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 上：声谱 =====
  let x0 = 48
  let x1 = 548
  let y0 = 8
  let y1 = 260
  spec(x0, y0, x1, y1)
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 0.8pt + ink)
  // y 轴 0,5,10,15,20 kHz
  for f in (0, 5, 10, 15, 20) {
    let y = y1 - f / 20 * (y1 - y0)
    draw.line(P(x0 - 4, y), P(x0, y), stroke: 0.6pt + ink)
    draw.content(P(x0 - 8, y), anchor: "east", text(size: 11pt, fill: ink)[#f])
  }
  draw.content(P(22, (y0 + y1) / 2), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[kHz]))
  // x 轴 0,50,100,...,350 ms
  for t in (0, 50, 100, 150, 200, 250, 300, 350) {
    let x = x0 + t / 350 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 + 4), stroke: 0.6pt + ink)
    draw.content(P(x, y1 + 16), anchor: "center", text(size: 10pt, fill: ink)[#t])
  }

  // ===== 下：波形 =====
  let wy0 = 300
  let wy1 = 420
  draw.rect(P(x0, wy0), P(x1, wy1), fill: white, stroke: 0.8pt + ink)
  let wm = (wy0 + wy1) / 2
  // 高频振荡波形：前段不规则，后段（68ms 后）等幅
  for i in range(0, 600) {
    let t = i / 600
    let env = if t < 0.42 { 0.30 + 0.18 * calc.sin(i * 0.7) + 0.12 * calc.sin(i * 1.9) } else if t < 0.47 { 0.75 } else { 0.62 }
    let a = env * calc.sin(i * 1.7)
    draw.line(P(x0 + 8 + t * (x1 - x0 - 16), wm - a * 44), P(x0 + 8 + t * (x1 - x0 - 16), wm + a * 44), stroke: 0.5pt + ink)
  }
  // y 轴刻度 -1,-0.5,0,0.5,1
  for (v, s) in ((-1, "-1"), (-0.5, "-0.5"), (0, "0"), (0.5, "0.5"), (1, "1")) {
    let y = wm + v * 44
    draw.line(P(x0 - 4, y), P(x0, y), stroke: 0.6pt + ink)
    draw.content(P(x0 - 8, y), anchor: "east", text(size: 10pt, fill: ink)[#s])
  }
  draw.content(P(22, wm), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[相对振幅]))
  // x 轴刻度 62..72 Ms
  for (t, s) in ((62, "62"), (64, "64"), (66, "66"), (68, "68"), (70, "70"), (72, "72")) {
    let x = x0 + (t - 61) / 12 * (x1 - x0)
    draw.content(P(x, wy1 + 18), anchor: "center", text(size: 10pt, fill: ink)[#s])
  }
  draw.content(P((x0 + x1) / 2, wy1 + 40), anchor: "center", text(size: 12pt, fill: ink)[时间（ms）])
})
