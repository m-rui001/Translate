// 图 13.3：混响室声能输入、液面平均声级与壁面/流体吸收的声功率平衡示意
#set page(width: 14cm, height: 10.16cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 16pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 544
#let H = 395
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左上文字
  draw.content(P(4, 22), anchor: "west", text(size: 17pt, fill: ink)[声功率])
  draw.content(P(8, 52), anchor: "west", text(size: 17pt, fill: ink)[液滴])
  // 右上文字
  draw.content(P(350, 20), anchor: "west", text(size: 17pt, fill: ink)[声功率])
  draw.content(P(368, 52), anchor: "west", text(size: 17pt, fill: ink)[输入装置])

  // 声输入装置（矩形与两条斜线）
  draw.rect(P(261, 17), P(290, 64), stroke: 1.6pt + ink)
  draw.line(P(242, 4), P(258, 20), stroke: 1.6pt + ink)
  draw.line(P(242, 60), P(258, 45), stroke: 1.6pt + ink)

  // 入射液滴（黑圆点）与箭头
  let drops = ((245, 36), (215, 60), (201, 88), (201, 117))
  for (x, y) in drops {
    draw.circle(P(x, y), radius: 9 * u, fill: ink, stroke: none)
  }
  draw.line(P(165, 56), P(190, 79), stroke: 1.8pt + ink)
  draw.line(P(190, 79), P(180, 76), stroke: 1.8pt + ink)
  draw.line(P(190, 79), P(186, 68), stroke: 1.8pt + ink)

  // 容器（开口槽，底部中央开孔喷出）
  draw.line(P(150, 95), P(150, 250), P(200, 250), stroke: 1.8pt + ink)
  draw.line(P(222, 250), P(260, 250), P(260, 95), stroke: 1.8pt + ink)
  // 底部喷出的液滴流（点阵）
  for i in range(0, 7) {
    for j in range(0, 4) {
      draw.circle(P(200 + i * 3.6, 255 + j * 11), radius: 1.4 * u, fill: luma(80), stroke: none)
    }
  }
  // 液面波纹（三条正弦起伏）
  let wave = range(0, 111).map(i => {
    let x = 150 + i
    let y = 148 - 7 * calc.sin(2 * calc.pi * (x - 150) / 37)
    P(x, y)
  })
  draw.line(..wave, stroke: 1.4pt + ink)

  // 平均声级标尺
  draw.line(P(280, 148), P(376, 148), stroke: 1.2pt + ink)
  draw.line(P(283, 250), P(376, 250), stroke: 1.2pt + ink)
  draw.line(P(322, 155), P(322, 243), stroke: 1.6pt + ink)
  draw.line(P(322, 152), P(314, 168), stroke: 1.6pt + ink)
  draw.line(P(322, 152), P(330, 168), stroke: 1.6pt + ink)
  draw.line(P(322, 246), P(314, 230), stroke: 1.6pt + ink)
  draw.line(P(322, 246), P(330, 230), stroke: 1.6pt + ink)
  draw.content(P(368, 188), anchor: "center", text(size: 17pt, fill: ink)[平均])
  draw.content(P(392, 220), anchor: "center", text(size: 17pt, fill: ink)[声级])

  // 下方吸收的声功率
  draw.circle(P(205, 326), radius: 9 * u, fill: ink, stroke: none)
  draw.circle(P(205, 356), radius: 9 * u, fill: ink, stroke: none)
  draw.line(P(275, 326), P(228, 326), stroke: 1.8pt + ink)
  draw.line(P(228, 326), P(242, 320), stroke: 1.8pt + ink)
  draw.line(P(228, 326), P(242, 332), stroke: 1.8pt + ink)
  draw.content(P(322, 300), anchor: "west", text(size: 17pt, fill: ink)[被壁面或流体])
  draw.content(P(310, 332), anchor: "west", text(size: 17pt, fill: ink)[介质吸收的])
  draw.content(P(342, 364), anchor: "west", text(size: 17pt, fill: ink)[声功率])
})
