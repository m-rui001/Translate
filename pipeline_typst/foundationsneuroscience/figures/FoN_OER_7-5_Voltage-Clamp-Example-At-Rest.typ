// ============================================================
//  图：电压钳示例——静息状态（FoN_OER_7-5_Voltage-Clamp-Example-At-Rest，1281x~400）
//  轴突处于 -65 mV 静息电位，用参考电极与记录电极测量膜电位。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 400 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let electrode(x, ytop, ybot) = {
  draw.line(..(P(x, ytop), P(x + 30, ytop), P(x - 10, ybot), P(x - 20, ybot)), close: true, fill: black, stroke: 1.4pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 400), fill: white, stroke: none)

  // 红色文字：静息在 -65 mV
  T(P(310, 70), [静息细胞], size: 16pt, fill: rgb("#c0302a"), anchor: "end")
  T(P(310, 98), [-65 mV 时], size: 16pt, fill: rgb("#c0302a"), anchor: "end")
  draw.line(P(270, 115), P(270, 180), stroke: 1.4pt + black)
  draw.line(P(270, 180), P(180, 230), stroke: 1.4pt + black)
  draw.line(P(270, 180), P(360, 230), stroke: 1.4pt + black)

  // 膜
  let wave = (P(20, 260),)
  for i in range(12) {
    let x = 20 + i * 100
    wave.push(P(x + 50, 235))
    wave.push(P(x + 100, 260))
  }
  draw.line(..wave, stroke: 1.8pt + black)
  // 轴突
  draw.rect(P(330, 300), P(900, 380), radius: 0.12, fill: white, stroke: 2pt + black)
  draw.circle(P(330, 340), radius: (14 * u, 40 * u), fill: white, stroke: 2pt + black)
  draw.circle(P(330, 340), radius: (7 * u, 24 * u), fill: white, stroke: 1.4pt + black)

  // 电极
  electrode(290, 215, 340)
  electrode(540, 215, 360)
  T(P(280, 205), [参考], size: 15pt, anchor: "end")
  T(P(280, 233), [电极], size: 15pt, anchor: "end")
  T(P(560, 205), [记录], size: 15pt, anchor: "start")
  T(P(560, 233), [电极], size: 15pt, anchor: "start")
})
