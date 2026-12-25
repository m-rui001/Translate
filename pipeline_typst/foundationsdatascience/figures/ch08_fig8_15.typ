// 图 8.15：增长型（growth）与静态（static）无限分量比例随 δ 的变化
#set page(width: 14cm, height: 7cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1018.0
#let PH = 509.0
#let u = 14cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(295, 20), P(295, 430), stroke: 1.2pt)
  draw.line(P(295, 430), P(995, 430), stroke: 1.2pt)

  // growth 曲线：在 δ=1/8 处从 0 上升，逐渐变缓
  let growth = range(0, 51).map(i => {
    let t = i / 50
    P(400 + t * 580, 430 - 60 * t - 190 * calc.sqrt(t))
  })
  draw.line(..growth, stroke: 1.2pt)

  // static 曲线：在 δ=1/4 处从 0 上升，逐渐变缓
  let static = range(0, 51).map(i => {
    let t = i / 50
    P(525 + t * 470, 430 - 40 * t - 310 * calc.sqrt(t))
  })
  draw.line(..static, stroke: 1.2pt)

  // 刻度与标签
  draw.content(P(290, 30), anchor: "center", text(size: 14pt)[$1$])
  draw.content(P(290, 430), anchor: "center", text(size: 14pt)[$0$])
  draw.content(P(425, 470), anchor: "center", text(size: 14pt)[$1/8$])
  draw.content(P(550, 470), anchor: "center", text(size: 14pt)[$1/4$])
  draw.content(P(980, 480), anchor: "center", text(size: 15pt)[$delta$])

  draw.content(P(135, 130), anchor: "center", text(size: 15pt)[
    无限分量 \
    的占比
  ])

  // growth 与 static 文字与箭头
  draw.content(P(360, 230), anchor: "center", text(size: 15pt)[增长型])
  draw.line(P(455, 250), P(490, 300), stroke: 1.3pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(700, 330), anchor: "center", text(size: 15pt)[静态])
  draw.line(P(660, 330), P(600, 330), stroke: 1.3pt, mark: (end: "stealth", fill: black, scale: 0.7))
})
