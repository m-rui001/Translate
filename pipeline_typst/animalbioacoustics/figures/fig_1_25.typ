// 图 1.25 声谱分析仪屏幕截图（矢量重绘：蓝色边框、彩色声谱与振幅波形）
#set page(width: 12cm, height: 10.56cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 854
#let H = 752
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(35)
#let navy = rgb("#1b2540")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#e9f0f8"), stroke: none)
  // 屏幕外框
  draw.rect(P(18, 18), P(838, 650), fill: rgb("#dfe9f5"), stroke: 2.0pt + navy)
  // 顶部标题栏
  draw.rect(P(20, 20), P(836, 70), fill: rgb("#e6edf6"), stroke: none)
  draw.line(P(20, 70), P(836, 70), stroke: 1.0pt + navy)
  draw.content(P(170, 46), anchor: "center", text(size: 7pt, fill: ink)[17])
  draw.content(P(345, 46), anchor: "center", text(size: 7pt, fill: ink)[512])
  draw.content(P(425, 46), anchor: "center", text(size: 7pt, fill: ink)[256])
  draw.content(P(505, 46), anchor: "center", text(size: 7pt, fill: ink)[1])
  draw.content(P(585, 46), anchor: "center", text(size: 7pt, fill: ink)[32])
  draw.content(P(665, 46), anchor: "center", text(size: 7pt, fill: ink)[8])
  // 左上角标识
  draw.content(P(145, 105), anchor: "west", text(size: 6.4pt, fill: ink)[OPSAR])
  draw.content(P(145, 130), anchor: "west", text(size: 7.4pt, fill: ink)[撒丁鹧鸪])
  // 频率轴
  for i in range(9) {
    let y = 205 + i * 30
    draw.line(P(135, y), P(155, y), stroke: 0.5pt + ink)
    draw.line(P(740, y), P(760, y), stroke: 0.5pt + ink)
  }
  draw.content(P(82, 190), anchor: "east", text(size: 7pt, fill: ink)[8])
  draw.content(P(82, 212), anchor: "east", text(size: 6.6pt, fill: ink)[KHz])
  // 时间基线
  draw.line(P(135, 450), P(765, 450), stroke: 0.6pt + ink)
  for i in range(21) {
    let x = 140 + i * 30
    draw.line(P(x, 450), P(x, 460), stroke: 0.5pt + ink)
  }
  draw.content(P(770, 482), anchor: "east", text(size: 7pt, fill: ink)[625 ms])

  // 彩色声谱能量块（红/橙/蓝叠加）
  let cols = (rgb("#c94a3a"), rgb("#d98a3a"), rgb("#4a7ac9"), rgb("#b23a5a"))
  // 第一段（左侧长音）
  for i in range(46) {
    let x = 210 + i * 8.2
    let t = i / 45
    let y = 255 + 20 * calc.sin(t * 6)
    draw.line(P(x, y), P(x + 10, y + 4), stroke: 2.2pt + cols.at(calc.rem(i, 3)))
    draw.line(P(x, y + 55), P(x + 11, y + 58), stroke: 1.8pt + cols.at(calc.rem(i + 1, 3)))
    draw.line(P(x, y + 90), P(x + 9, y + 92), stroke: 1.4pt + cols.at(2))
  }
  // 第二段（右侧短促双音）
  for i in range(12) {
    let x = 580 + i * 8
    for j in range(4) {
      let yy = 225 + j * 36 + 3 * calc.sin(i * 1.3 + j)
      draw.line(P(x, yy), P(x + 7, yy + 8), stroke: 2.0pt + cols.at(calc.rem(j, 3)))
    }
  }
  // 振幅波形（下方）
  draw.line(P(100, 540), P(800, 540), stroke: 0.4pt + luma(120))
  for i in range(160) {
    let x = 195 + i * 3.8
    let env = 0
    if x < 485 { env = 18 * (0.4 + 0.6 * calc.sin((x - 195) * 0.09)) }
    else if x > 510 and x < 700 { env = 15 * (0.5 + 0.5 * calc.sin((x - 510) * 0.16)) }
    if env > 1 {
      draw.line(P(x, 540 - env), P(x, 540 + env * 0.7), stroke: 0.55pt + luma(40))
    }
  }
  // 底部状态栏与色标
  draw.rect(P(18, 650), P(838, 735), fill: rgb("#16233d"), stroke: none)
  let cbar = (rgb("#8fa6c0"), rgb("#c9c08f"), rgb("#d99a6a"), rgb("#c95a4a"), rgb("#7a7ab0"), rgb("#3a6ab0"))
  for i in range(6) {
    draw.rect(P(30 + i * 82, 682), P(108 + i * 82, 724), fill: cbar.at(i), stroke: 0.4pt + luma(90))
  }
  draw.rect(P(770, 668), P(800, 730), fill: rgb("#e8e8e8"), stroke: 0.4pt + luma(60))
  draw.rect(P(786, 668), P(800, 730), fill: rgb("#c94a3a"), stroke: none)
  // 右下角小字
  draw.content(P(800, 620), anchor: "east", text(size: 6pt, fill: ink)[1])
  // 屏幕下边缘与阴影
  draw.rect(P(18, 735), P(838, 752), fill: rgb("#16233d"), stroke: none)
})
