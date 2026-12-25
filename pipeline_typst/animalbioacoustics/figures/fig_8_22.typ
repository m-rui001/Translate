// 图 8.22 隐马尔可夫模型（HMM）状态序列与观测波形：start→状态链→end，自环与跨状态转移，虚线对应声学事件
#set page(width: 13cm, height: 6.37cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 956
#let H = 468
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let grey = luma(170)

// 状态圆
#let state(cx, cy, r: 17, fill: luma(170)) = {
  draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: 2.0pt + ink)
}
// 自环（上方小弧 + 箭头）
#let selfloop(cx, cy) = {
  draw.line(P(cx - 7, cy - 17), P(cx - 10, cy - 42), P(cx + 10, cy - 42), P(cx + 7, cy - 17), stroke: 1.6pt + ink)
  draw.line(..(P(cx + 7, cy - 17), P(cx + 4, cy - 25), P(cx + 13, cy - 22)), close: true, fill: ink, stroke: none)
}
// 水平箭头
#let harrow(x0, x1, y) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.8pt + ink)
  draw.line(..(P(x1, y), P(x1 - 12, y - 6), P(x1 - 12, y + 6)), close: true, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== HMM 状态链 =====
  let y = 62
  // start / end 节点
  state(34, y, fill: luma(200))
  draw.content(P(24, y + 30), anchor: "west", text(size: 15pt, fill: ink)[起点])
  harrow(52, 96, y)
  // 状态 1..5
  let xs = (120, 176, 232, 288, 344)
  for x in xs {
    state(x, y)
    selfloop(x, y)
  }
  harrow(361, 395, y)
  // 虚线省略
  draw.line(P(392, y), P(458, y), stroke: (paint: ink, thickness: 2.4pt, dash: (6pt, 4pt)))
  harrow(456, 492, y)
  // 状态 7..11
  let xs2 = (516, 572, 628, 684, 740)
  for x in xs2 {
    state(x, y)
    selfloop(x, y)
  }
  harrow(757, 800, y)
  state(826, y, fill: luma(200))
  draw.content(P(840, y + 30), anchor: "west", text(size: 15pt, fill: ink)[终点])
  // 跨状态转移（下方弧线箭头）
  for (x1, x2) in ((120, 232), (176, 288), (232, 344), (516, 628), (572, 684), (628, 740)) {
    let yb = y + 44
    draw.line(..(P(x1, y + 16), P(x1, yb), P(x2 - 8, yb)), stroke: 1.6pt + ink)
    draw.line(..(P(x2 - 8, yb), P(x2 - 16, yb - 5), P(x2 - 16, yb + 5)), close: true, fill: ink, stroke: none)
    // 竖直虚线向下
    draw.line(P((x1 + x2) / 2, yb), P((x1 + x2) / 2, yb + 80), stroke: (paint: ink, thickness: 1.4pt, dash: (5pt, 5pt)))
  }
  // 每个状态的竖直虚线到波形
  for x in xs + xs2 {
    draw.line(P(x, y + 18), P(x, 300), stroke: (paint: ink, thickness: 1.2pt, dash: (4pt, 5pt)))
  }
  // 斜向虚线箭头到下方
  for x in xs + xs2 {
    draw.line(P(x, y + 18), P(x - 22, y + 96), stroke: (paint: ink, thickness: 1.2pt, dash: (4pt, 4pt)))
    draw.line(..(P(x - 22, y + 96), P(x - 12, y + 90), P(x - 22, y + 84)), close: true, fill: ink, stroke: none)
  }

  // ===== 底：波形 =====
  let wx0 = 90
  let wx1 = 880
  let wy0 = 342
  let wy1 = 448
  draw.rect(P(wx0, wy0), P(wx1, wy1), fill: white, stroke: 0.4pt + luma(150))
  // 波形包络：左小、中后大、右侧再一坨
  let ym = (wy0 + wy1) / 2
  for i in range(0, 780) {
    let t = i / 780
    let env = 0.04 + 0.42 * calc.exp(-calc.pow((t - 0.50) / 0.20, 2)) + 0.30 * calc.exp(-calc.pow((t - 0.80) / 0.07, 2)) + 0.10 * calc.exp(-calc.pow((t - 0.30) / 0.10, 2))
    let a = env * (0.55 + 0.45 * calc.sin(i * 1.7)) * (0.6 + 0.4 * calc.sin(i * 0.35))
    draw.line(P(wx0 + t * (wx1 - wx0), ym - a * 44), P(wx0 + t * (wx1 - wx0), ym + a * 44), stroke: 0.45pt + ink)
  }
  draw.content(P((wx0 + wx1) / 2, 462), anchor: "center", text(size: 13pt, fill: ink)[时间])
})
