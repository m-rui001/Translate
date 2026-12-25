// 图 2.17：两个频率略有差异的简谐波叠加产生的拍频波形
// 原图 fig_2_17.png 上部还截入了图 2.16 的波形及其英文图注（该书另有图 2.16），
// 此处只保留本图对应的拍频波形，避免重复插图与残留英文。
#set page(width: 14cm, height: 5.0cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 400
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 拍频/调制波形：包络在 40 与 140 之间缓慢起伏
  let beat = range(0, 11200).map(i => {
    let x = i * 0.1
    let env = 95 - 45 * calc.cos(2 * calc.pi * x / 420)
    P(x, 200 - env * calc.sin(2 * calc.pi * x / 20))
  })
  draw.line(..beat, stroke: 1.3pt + ink)
})
