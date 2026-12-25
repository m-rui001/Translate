// ============================================================
//  图：设定目标膜电位（FoN_OER_7-6_Setting-the-Target-Membrane-Potential-1，1281x~450）
//  细胞静息于 -65 mV；设定期望电位为 0 mV，准备通过电流注入
//  使膜电位达到目标。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 450 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let electrode(x, ytop, ybot) = {
  draw.line(..(P(x, ytop), P(x + 30, ytop), P(x - 10, ybot), P(x - 20, ybot)), close: true, fill: black, stroke: 1.4pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 450), fill: white, stroke: none)

  // 左：细胞静息
  T(P(300, 70), [静息细胞], size: 16pt, fill: rgb("#c0302a"), anchor: "end")
  T(P(300, 98), [-65 mV 时], size: 16pt, fill: rgb("#c0302a"), anchor: "end")
  draw.line(P(260, 115), P(260, 170), stroke: 1.4pt + black)
  draw.line(P(260, 170), P(170, 220), stroke: 1.4pt + black)
  draw.line(P(260, 170), P(350, 220), stroke: 1.4pt + black)

  // 右：目标电位
  T(P(720, 70), [目标电位：], size: 16pt, fill: rgb("#c0302a"))
  T(P(720, 98), [0 mV], size: 16pt, fill: rgb("#c0302a"))
  draw.line(P(680, 115), P(680, 160), P(730, 160), stroke: 1.8pt + black)
  draw.line(P(730, 160), P(730, 120), stroke: 1.8pt + black)

  // 膜
  let wave = (P(20, 290),)
  for i in range(12) {
    let x = 20 + i * 100
    wave.push(P(x + 50, 265))
    wave.push(P(x + 100, 290))
  }
  draw.line(..wave, stroke: 1.8pt + black)
  // 轴突
  draw.rect(P(360, 330), P(900, 410), radius: 0.12, fill: white, stroke: 2pt + black)
  draw.circle(P(360, 370), radius: (14 * u, 40 * u), fill: white, stroke: 2pt + black)
  draw.circle(P(360, 370), radius: (7 * u, 24 * u), fill: white, stroke: 1.4pt + black)

  // 电极
  electrode(320, 245, 370)
  electrode(560, 245, 390)
  T(P(310, 235), [参考], size: 15pt, anchor: "end")
  T(P(310, 263), [电极], size: 15pt, anchor: "end")
  T(P(580, 235), [记录], size: 15pt, anchor: "start")
  T(P(580, 263), [电极], size: 15pt, anchor: "start")
})
