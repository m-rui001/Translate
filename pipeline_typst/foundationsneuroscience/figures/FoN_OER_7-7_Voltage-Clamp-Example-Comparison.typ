// ============================================================
//  图：电压钳示例——比较（FoN_OER_7-7_Voltage-Clamp-Example-Comparison，1281x~400）
//  细胞静息于 -65 mV，目标电位 0 mV，比较后判断实际电位过低、
//  需要去极化。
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

  // 红字
  let red = rgb("#c0302a")
  T(P(300, 60), [静息细胞], size: 15pt, fill: red, anchor: "end")
  T(P(300, 88), [-65 mV 时], size: 15pt, fill: red, anchor: "end")
  T(P(720, 50), [目标电位：], size: 15pt, fill: red)
  T(P(720, 78), [0 mV], size: 15pt, fill: red)
  T(P(900, 110), [实际电位], size: 15pt, fill: red, anchor: "start")
  T(P(900, 138), [过低；], size: 15pt, fill: red, anchor: "start")
  T(P(900, 166), [必须去极化], size: 15pt, fill: red, anchor: "start")
  draw.line(P(720, 100), P(720, 140), P(770, 140), stroke: 1.8pt + black)
  draw.line(P(770, 140), P(770, 100), stroke: 1.8pt + black)
  draw.line(P(770, 140), P(900, 140), stroke: 1.4pt + black)

  // 设备连线
  draw.line(P(260, 100), P(260, 150), stroke: 1.4pt + black)
  draw.line(P(260, 150), P(170, 210), stroke: 1.4pt + black)
  draw.line(P(260, 150), P(350, 210), stroke: 1.4pt + black)

  // 膜
  let wave = (P(20, 250),)
  for i in range(12) {
    let x = 20 + i * 100
    wave.push(P(x + 50, 225))
    wave.push(P(x + 100, 250))
  }
  draw.line(..wave, stroke: 1.8pt + black)
  // 轴突
  draw.rect(P(340, 290), P(920, 370), radius: 0.12, fill: white, stroke: 2pt + black)
  draw.circle(P(340, 330), radius: (14 * u, 40 * u), fill: white, stroke: 2pt + black)
  draw.circle(P(340, 330), radius: (7 * u, 24 * u), fill: white, stroke: 1.4pt + black)
  // 电极
  electrode(300, 205, 330)
  electrode(550, 205, 350)
  T(P(290, 195), [参考], size: 14pt, anchor: "end")
  T(P(290, 223), [电极], size: 14pt, anchor: "end")
  T(P(570, 195), [记录], size: 14pt, anchor: "start")
  T(P(570, 223), [电极], size: 14pt, anchor: "start")
})
