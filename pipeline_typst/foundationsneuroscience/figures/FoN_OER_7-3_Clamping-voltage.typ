// ============================================================
//  图：电压钳记录装置（FoN_OER_7-3_Clamping-voltage，1281x~500）
//  离体轴突：参考电极（胞外）、记录电极（胞内）、电流注入电极（胞内）；
//  上方示设定、测量、比较并注入电流以维持目标电位的流程。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 520 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 电极：x 为顶部，向右下倾斜插入；fill 黑色
#let electrode(x, ytop, ybot) = {
  draw.line(..(P(x, ytop), P(x + 30, ytop), P(x - 10, ybot), P(x - 20, ybot)), close: true, fill: black, stroke: 1.4pt + black)
}
#let axon-and-membrane() = {
  // 膜波浪
  let wave = (P(20, 320),)
  for i in range(12) {
    let x = 20 + i * 100
    wave.push(P(x + 50, 295))
    wave.push(P(x + 100, 320))
  }
  draw.line(..wave, stroke: 1.8pt + black)
  // 轴突
  draw.rect(P(360, 365), P(920, 440), radius: 0.12, fill: white, stroke: 2pt + black)
  draw.circle(P(360, 402), radius: (14 * u, 38 * u), fill: white, stroke: 2pt + black)
  draw.circle(P(360, 402), radius: (7 * u, 22 * u), fill: white, stroke: 1.4pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 520), fill: white, stroke: none)

  axon-and-membrane()

  // --- 顶部文字 ---
  T(P(560, 55), [设定目标], size: 16pt)
  T(P(560, 83), [膜电位], size: 16pt)
  draw.line(P(560, 100), P(560, 150), stroke: 1.4pt + black)
  T(P(330, 160), [测量膜], size: 16pt, anchor: "end")
  T(P(330, 188), [电位], size: 16pt, anchor: "end")
  T(P(800, 145), [比较测量值], size: 16pt, anchor: "start")
  T(P(800, 173), [膜电位], size: 16pt, anchor: "start")
  T(P(800, 201), [与目标电位], size: 16pt, anchor: "start")
  T(P(800, 290), [使测量值], size: 16pt, anchor: "start")
  T(P(800, 318), [膜电位], size: 16pt, anchor: "start")
  T(P(800, 346), [等于目标电位], size: 16pt, anchor: "start")
  draw.line(P(575, 160), P(650, 200), P(750, 200), stroke: 1.4pt + black)
  draw.line(P(900, 230), P(900, 270), stroke: 1.4pt + black)
  draw.line(P(900, 360), P(900, 280), stroke: 1.4pt + black)

  // 参考、记录、电流电极
  electrode(380, 260, 400)
  electrode(720, 260, 420)
  electrode(870, 260, 430)
  T(P(370, 250), [参考], size: 14pt, anchor: "end")
  T(P(370, 278), [电极], size: 14pt, anchor: "end")
  T(P(745, 222), [记录], size: 14pt, anchor: "start")
  T(P(745, 250), [电极], size: 14pt, anchor: "start")
  T(P(930, 250), [通电流], size: 14pt, anchor: "start")
  T(P(930, 278), [电极], size: 14pt, anchor: "start")
  // 记录电极导线
  draw.line(P(500, 150), P(385, 260), stroke: 1.4pt + black)
  draw.line(P(500, 150), P(725, 260), stroke: 1.4pt + black)
})
