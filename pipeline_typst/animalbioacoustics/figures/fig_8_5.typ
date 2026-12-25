// 图 8.5 复合鸣声序列的声谱图：Theme 25a/25b/26b/28a/29/30b 与 Phrase/Phase、Unit 局部放大
#set page(width: 9cm, height: 14.27cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 956
#let H = 1516
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

// 灰度声谱面板
#let grayspec(x0, y0, x1, y1, seed, ndark) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: luma(232), stroke: 0.4pt + luma(150))
  // 噪声背景
  for i in range(200) {
    let x = x0 + 3 + calc.rem(calc.abs(calc.sin(i * 12.9898 + seed) * 437), x1 - x0 - 6)
    let y = y0 + 3 + calc.rem(calc.abs(calc.sin(i * 78.233 + seed) * 437), y1 - y0 - 6)
    let g = calc.floor(195 + calc.abs(calc.sin(i * 3.7)) * 50)
    draw.line(P(x, y), P(x + 6, y), stroke: 1.3pt + luma(g))
  }
  // 低频水平带
  for k in range(0, 4) {
    let yy = y1 - 12 - k * 10
    for i in range(0, 30) {
      let x = x0 + 4 + i * (x1 - x0 - 8) / 30
      draw.line(P(x, yy), P(x + 8, yy), stroke: 1.6pt + luma(90 + k * 20))
    }
  }
  // 深色发声单元
  for j in range(0, ndark) {
    let cx = x0 + 14 + j * (x1 - x0 - 28) / calc.max(1, ndark - 1)
    let h = (y1 - y0) * 0.16
    let cy = y1 - (y1 - y0) * 0.30 - h * (calc.rem(j, 3)) * 0.5
    draw.line(P(cx - 8, cy + h * 0.5), P(cx, cy - h * 0.4), P(cx + 8, cy + h * 0.2), stroke: 2.4pt + luma(50))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部小图 Unit（局部放大）
  grayspec(520, 20, 790, 210, 1.0, 3)
  draw.rect(P(520, 20), P(790, 210), fill: none, stroke: 1.4pt + ink)
  draw.content(P(516, 22), anchor: "east", text(size: 11pt, fill: ink)[单元])
  // 引线到主图
  draw.line(P(520, 30), P(430, 250), stroke: 2pt + ink)
  draw.line(P(760, 210), P(470, 250), stroke: 2pt + ink)

  // 上半：Phrase（主声谱）与 Theme 25a/25b/26b
  grayspec(80, 250, 640, 760, 2.0, 6)
  draw.rect(P(80, 250), P(640, 760), fill: none, stroke: 1.6pt + ink)
  draw.content(P(30, 500), anchor: "center", text(size: 13pt, fill: ink, rotate(-90deg, reflow: true)[乐句]))
  // 上方分段标注
  draw.content(P(120, 232), anchor: "west", text(size: 10pt, fill: ink)[Theme 25a / Phase 1])
  draw.content(P(660, 300), anchor: "west", text(size: 10pt, fill: ink)[Theme 26b])
  draw.content(P(660, 330), anchor: "west", text(size: 10pt, fill: ink)[阶段 1])
  // 频率刻度
  for (v, y) in ((5, 250), (4, 352), (3, 454), (2, 556), (1, 658)) {
    draw.content(P(72, y), anchor: "east", text(size: 10pt, fill: ink)[#v])
  }
  // 轴标签
  draw.content(P(40, 800), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[频率（kHz）]))

  // 中部：Theme 25b / 28a / 29
  grayspec(80, 800, 640, 1140, 3.2, 4)
  draw.rect(P(80, 800), P(640, 1140), fill: none, stroke: 1.6pt + ink)
  draw.content(P(660, 840), anchor: "west", text(size: 10pt, fill: ink)[Theme 25b])
  draw.content(P(660, 866), anchor: "west", text(size: 10pt, fill: ink)[阶段 1])
  draw.content(P(660, 960), anchor: "west", text(size: 10pt, fill: ink)[Theme 28a])
  draw.content(P(660, 986), anchor: "west", text(size: 10pt, fill: ink)[阶段 1])
  draw.content(P(660, 1080), anchor: "west", text(size: 10pt, fill: ink)[Theme 29])
  draw.content(P(660, 1106), anchor: "west", text(size: 10pt, fill: ink)[阶段 1])

  // 下部：Theme 30b（两段）
  grayspec(80, 1180, 640, 1470, 4.5, 7)
  draw.rect(P(80, 1180), P(640, 1470), fill: none, stroke: 1.6pt + ink)
  draw.content(P(660, 1210), anchor: "west", text(size: 10pt, fill: ink)[Theme 30b])
  draw.content(P(660, 1236), anchor: "west", text(size: 10pt, fill: ink)[阶段 1])
  draw.content(P(660, 1380), anchor: "west", text(size: 10pt, fill: ink)[Theme 30b])
  draw.content(P(660, 1406), anchor: "west", text(size: 10pt, fill: ink)[阶段 2])
  // 底部时间刻度 0..80 s（示意）
  for t in (0, 10, 20, 30, 40, 50, 60, 70, 80) {
    draw.content(P(80 + t / 80 * 560, 1492), anchor: "center", text(size: 9pt, fill: ink)[#t])
  }
  draw.content(P(850, 1492), anchor: "center", text(size: 10pt, fill: ink)[时间（s）])
})
