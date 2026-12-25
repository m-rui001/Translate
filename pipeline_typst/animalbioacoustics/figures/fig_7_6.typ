// 图 7.6 水下（water）与陆上（land）记录的声谱图对比：(A)(B) 两组
#set page(width: 14cm, height: 4.40cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1136
#let H = 357
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(120)

// 灰度声谱面板：x0..x1, y0..y1，水段与陆段之间留空白
#let spec(x0, y0, x1, y1, label, mode) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + ink)
  let mid = x0 + (x1 - x0) * 0.47
  // 水段背景噪声（浅灰点）
  for i in range(0, 360) {
    let x = x0 + 4 + calc.rem(calc.abs(calc.sin(i * 12.9898) * 431), (mid - x0 - 8))
    let y = y0 + 4 + calc.rem(calc.abs(calc.sin(i * 78.233) * 431), (y1 - y0 - 8))
    draw.line(P(x, y), P(x + 3, y + 1), stroke: 0.5pt + luma(180))
  }
  if mode == "A" {
    // 水段：低频宽带 + 向上扩散的脉冲
    for i in range(0, 90) {
      let x = x0 + 8 + i * 2.5
      let h = 26 + 12 * calc.sin(i * 0.3) + 8 * calc.sin(i * 0.9)
      draw.line(P(x, y1 - 8), P(x, y1 - 8 - h), stroke: 1.4pt + luma(60 + calc.floor(calc.abs(calc.sin(i)) * 60)))
    }
    for i in range(0, 40) {
      let x = x0 + 16 + i * 5.2
      let yb = y0 + 30 + calc.rem(calc.abs(calc.sin(i * 2.1)) * 100, 110)
      draw.line(P(x, yb), P(x, yb + 44), stroke: 1.0pt + luma(110))
    }
    // 陆段：水平谐波带
    for (y, th) in ((62, 3), (95, 2), (128, 2), (160, 2), (186, 1.6)) {
      for i in range(0, 90) {
        let x = mid + 16 + i * 2.5
        draw.line(P(x, y + 4 * calc.sin(i * 0.4)), P(x + 2.5, y + 4 * calc.sin(i * 0.4 + 0.5)), stroke: th * 1pt + luma(70))
      }
    }
  } else {
    // B 图：水段：低频强带 + 中频宽带
    for (y, th) in ((y1 - 50, 8), (y1 - 78, 5), (y1 - 100, 4)) {
      for i in range(0, 86) {
        let x = x0 + 8 + i * 2.6
        draw.line(P(x, y + 4 * calc.sin(i * 0.25)), P(x + 2.6, y + 4 * calc.sin(i * 0.25 + 0.4)), stroke: th * 1pt + luma(65))
      }
    }
    for i in range(0, 70) {
      let x = x0 + 10 + i * 3.1
      let y = y1 - 120 - calc.rem(calc.abs(calc.sin(i * 1.7)) * 110, 110)
      draw.line(P(x, y), P(x, y - 18), stroke: 0.9pt + luma(150))
    }
    // 陆段：密集水平谐波（约 15 条）
    for k in range(0, 15) {
      let y = y1 - 40 - k * 10
      let th = 2.4 - k * 0.08
      for i in range(0, 100) {
        let x = mid + 12 + i * 2.6
        draw.line(P(x, y + 3.5 * calc.sin(i * 0.5 + k)), P(x + 2.6, y + 3.5 * calc.sin(i * 0.5 + 0.5 + k)), stroke: th * 1pt + luma(70 + k * 3))
      }
    }
    // 陆段上部的低频强带
    for i in range(0, 100) {
      let x = mid + 12 + i * 2.6
      draw.line(P(x, y1 - 155 + 3 * calc.sin(i * 0.3)), P(x + 2.6, y1 - 155 + 3 * calc.sin(i * 0.3 + 0.4)), stroke: 5pt + luma(95))
    }
  }
  // 面板编号
  draw.content(P(x0 + 22, y0 + 20), anchor: "west", text(size: 12pt, fill: ink)[#label])
  // 水/陆标注
  draw.content(P((x0 + mid) / 2, y1 + 16), anchor: "center", text(size: 13pt, fill: ink)[水])
  draw.content(P((mid + x1) / 2, y1 + 16), anchor: "center", text(size: 13pt, fill: ink)[陆地])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  spec(76, 22, 580, 296, "A", "A")
  spec(624, 22, 1128, 296, "B", "B")
  // 轴标签
  draw.content(P(24, (22 + 296) / 2), anchor: "center", text(size: 13pt, fill: ink, rotate(-90deg, reflow: true)[Frequency [Hz]]))
  draw.content(P(42, 14), anchor: "east", text(size: 11pt, fill: ink)[2000])
  draw.content(P(42, 300), anchor: "east", text(size: 11pt, fill: ink)[0])
  draw.content(P(596, 14), anchor: "east", text(size: 11pt, fill: ink)[2000])
  draw.content(P(596, 300), anchor: "east", text(size: 11pt, fill: ink)[0])
  draw.content(P(46, 330), anchor: "east", text(size: 11pt, fill: ink)[0])
  draw.content(P(580, 330), anchor: "center", text(size: 11pt, fill: ink)[5.773])
  draw.content(P(320, 332), anchor: "center", text(size: 13pt, fill: ink)[Time [s]])
  draw.content(P(602, 330), anchor: "east", text(size: 11pt, fill: ink)[0])
  draw.content(P(1128, 330), anchor: "center", text(size: 11pt, fill: ink)[5.773])
  draw.content(P(876, 332), anchor: "center", text(size: 13pt, fill: ink)[Time [s]])
})
