// =====================================================================
// 图 7.1 —— 超声波在收缩-扩张通道（R 段）中的传播示意
// 原图：figures/fig_7.1.png（600×171 px）
//   左侧“Ultrasound →”指明入射方向；通道上下壁面呈曲面，A、B 为垂直截面位置
// 坐标沿用原图像素（左上原点，y 向下）；壁面用采样曲线绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 600
#let H = 171
#let u = 13 / W
#set page(width: 13cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 上壁面：从 (118,6) 缓慢下凹至 (365,40) 再回升到 (590,11)
  let top = ()
  for i in range(0, 121) {
    let t = i / 120
    let x = 118 + 472 * t
    let y = 6 + 36 * calc.pow(calc.sin(calc.pi * t), 1.4) - 4 * t
    top.push((x, y))
  }
  draw.line(..top.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt)

  // 下壁面：从 (130,150) 上凸至 (365,106) 再降到 (585,133)
  let bot = ()
  for i in range(0, 121) {
    let t = i / 120
    let x = 130 + 455 * t
    let y = 150 - 44 * calc.pow(calc.sin(calc.pi * t), 1.3) - 17 * t
    bot.push((x, y))
  }
  draw.line(..bot.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt)

  // 垂直截面 AB 两侧竖线（A 在左，B 在右）
  draw.line(P(252, 41), P(252, 121), stroke: 1.6pt)
  draw.line(P(490, 35), P(490, 108), stroke: 1.6pt)

  // 标注
  draw.content(P(64, 88), text(size: 12pt, weight: "bold")[超声], anchor: "center")
  // 实心箭头（Ultrasound →）
  draw.line(P(138, 88), P(184, 88), stroke: 2.2pt)
  draw.line(P(196, 88), P(176, 80), stroke: 2.2pt)
  draw.line(P(196, 88), P(176, 96), stroke: 2.2pt)
  draw.content(P(278, 163), text(size: 12pt, weight: "bold")[A], anchor: "center")
  draw.content(P(512, 163), text(size: 12pt, weight: "bold")[B], anchor: "center")
  draw.content(P(370, 88), text(size: 12pt, weight: "bold")[R], anchor: "center")
})
