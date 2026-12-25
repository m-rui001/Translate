// 图 1.24 凤头百灵（Galerida theklae）鸣声的声谱与振幅包络（两层对比）
#set page(width: 13.5cm, height: 7.25cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1136
#let H = 610
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(40)
#let grey = luma(120)

// 绘制一层声谱图（y0 为层顶部，contour 为 0..1 频率归一化，amp 为包络）
#let spectro(y0, contour, amp) = {
  // 频率轴刻度
  for i in range(5) {
    draw.content(P(48, y0 + 210 - i * 42), anchor: "east", text(size: 6.6pt, fill: ink)[#(i + 1)])
  }
  draw.content(P(32, y0 + 16), anchor: "east", text(size: 6.4pt, fill: ink)[KHz])
  // 曲线
  let pts = contour.map(((x, f)) => P(x, y0 + 210 - f * 168))
  draw.line(..pts, stroke: 2.2pt + luma(55))
  // 基线
  draw.line(P(80, y0 + 232), P(1100, y0 + 232), stroke: 0.6pt + ink)
  // 80 ms 分格刻度
  for i in range(30) {
    let x = 80 + i * 34
    draw.line(P(x, y0 + 232), P(x, y0 + 240), stroke: 0.4pt + ink)
  }
  draw.content(P(100, y0 + 262), anchor: "west", text(size: 7pt, fill: ink)[每格 80 ms])
  // 振幅包络（以零线为轴的黑色波形）
  draw.line(P(80, y0 + 300), P(1100, y0 + 300), stroke: 0.5pt + ink)
  let n = 700
  for i in range(n) {
    let x = 85 + i * (1010 / n)
    let a = amp.at(calc.floor(i * amp.len() / n))
    draw.line(P(x, y0 + 300 - a * 34), P(x, y0 + 300 + a * 16), stroke: 0.55pt + luma(35))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(120, 24), anchor: "west", text(size: 7.4pt, fill: ink)[凤头百灵（Galerida theklae）])
  // 顶部说明
  

  // 上层：5 个主音节的频率轮廓
  let c1 = ((90, 0.62), (115, 0.60), (130, 0.55), (140, 0.50))
  let c2 = ((180, 0.62), (200, 0.55), (215, 0.42), (230, 0.28))
  let c3 = ((250, 0.62), (300, 0.60), (350, 0.58), (380, 0.48), (400, 0.32))
  let c4 = ((430, 0.62), (445, 0.58), (455, 0.50), (460, 0.40))
  let c5 = ((490, 0.52), (530, 0.58), (580, 0.60), (620, 0.58), (650, 0.50), (700, 0.42), (740, 0.38))
  let c6 = ((810, 0.60), (830, 0.52), (850, 0.32))
  let c7 = ((880, 0.32), (900, 0.40), (925, 0.55), (945, 0.68), (970, 0.72), (1010, 0.68), (1060, 0.62), (1100, 0.50))
  let y0 = 22
  // 各音节曲线
  for c in (c1, c2, c3, c4, c5, c6, c7) {
    draw.line(..c.map(((x, f)) => P(x, y0 + 210 - f * 168)), stroke: 2.4pt + luma(55))
  }
  // 频率刻度（上层）
  for i in range(5) {
    draw.content(P(48, y0 + 210 - i * 42), anchor: "east", text(size: 6.6pt, fill: ink)[#(i + 1)])
  }
  draw.content(P(32, y0 + 16), anchor: "east", text(size: 6.4pt, fill: ink)[KHz])

  // 中间振幅包络
  draw.line(P(80, 300), P(1100, 300), stroke: 0.5pt + ink)
  for i in range(850) {
    let x = 85 + i * (1010 / 850)
    // 由各音节位置生成包络
    let a = 0
    for (cx, w, h) in ((110, 25, 10), (200, 25, 12), (310, 70, 22), (450, 22, 10), (600, 120, 24), (835, 22, 11), (980, 110, 24)) {
      let d = calc.abs(x - cx) / w
      if d < 1 { a = calc.max(a, h * (1 - d * d)) }
    }
    if a > 0.5 { draw.line(P(x, 300 - a), P(x, 300 + a * 0.35), stroke: 0.5pt + luma(35)) }
  }
  // 分格刻度与文字
  for i in range(30) {
    let x = 80 + i * 34
    draw.line(P(x, 258), P(x, 246), stroke: 0.4pt + ink)
  }
  draw.content(P(125, 245), anchor: "west", text(size: 7pt, fill: ink)[每格 80 ms])
  draw.content(P(450, 245), anchor: "west", text(size: 7pt, fill: ink)[阈值 −45 dB])

  // 下层：频率轮廓（细线）
  let y1 = 320
  for i in range(5) {
    draw.content(P(48, y1 + 170 - i * 36), anchor: "east", text(size: 6.6pt, fill: ink)[#(i + 1)])
  }
  draw.content(P(32, y1 + 8), anchor: "east", text(size: 6.4pt, fill: ink)[KHz])
  let c1 = ((90, 0.60), (140, 0.55), (170, 0.50))
  let c2 = ((190, 0.52), (220, 0.40), (245, 0.24))
  let c3 = ((265, 0.55), (320, 0.50), (360, 0.42), (390, 0.28))
  let c4 = ((430, 0.52), (445, 0.46), (455, 0.32))
  let c5 = ((480, 0.42), (530, 0.55), (580, 0.62), (620, 0.55), (700, 0.42), (760, 0.32))
  let c6 = ((800, 0.52), (825, 0.42), (850, 0.28))
  let c7 = ((880, 0.25), (910, 0.40), (935, 0.65), (965, 0.70), (1010, 0.64), (1070, 0.55), (1105, 0.45))
  for c in (c1, c2, c3, c4, c5, c6, c7) {
    draw.line(..c.map(((x, f)) => P(x, y1 + 170 - f * 150)), stroke: 0.7pt + luma(60))
  }
  // 下基线
  draw.line(P(80, 510), P(1100, 510), stroke: 0.6pt + ink)
  for i in range(30) {
    let x = 80 + i * 34
    draw.line(P(x, 510), P(x, 520), stroke: 0.4pt + ink)
  }
  draw.content(P(100, 545), anchor: "west", text(size: 7pt, fill: ink)[每格 80 ms])
  draw.content(P(300, 545), anchor: "west", text(size: 7pt, fill: ink)[阈值 −50 dB])
  // 底部弱背景波形
  let prev = P(80, 585)
  for i in range(1, 200) {
    let x = 80 + i * 5.1
    let y = 585 - 12 * (0.5 + 0.5 * calc.sin(i * 0.45)) * (0.6 + 0.4 * calc.sin(i * 0.13))
    draw.line(prev, P(x, y), stroke: 0.4pt + luma(70))
    prev = P(x, y)
  }
})
