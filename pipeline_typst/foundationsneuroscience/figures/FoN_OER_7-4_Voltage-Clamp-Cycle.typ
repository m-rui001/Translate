// ============================================================
//  图：电压钳周期（FoN_OER_7-4_Voltage-Clamp-Cycle，1281x~500）
//  设定目标电位 → 测量 → 比较 → 注入电流使实测等于目标 →
//  反复循环（负反馈）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 520 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let electrode(x, ytop, ybot) = {
  draw.line(..(P(x, ytop), P(x + 30, ytop), P(x - 10, ybot), P(x - 20, ybot)), close: true, fill: black, stroke: 1.4pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 520), fill: white, stroke: none)

  // 膜与轴突
  let wave = (P(20, 330),)
  for i in range(12) {
    let x = 20 + i * 100
    wave.push(P(x + 50, 305))
    wave.push(P(x + 100, 330))
  }
  draw.line(..wave, stroke: 1.8pt + black)
  draw.rect(P(360, 375), P(920, 450), radius: 0.12, fill: white, stroke: 2pt + black)
  draw.circle(P(360, 412), radius: (14 * u, 38 * u), fill: white, stroke: 2pt + black)
  draw.circle(P(360, 412), radius: (7 * u, 22 * u), fill: white, stroke: 1.4pt + black)

  // 顶部流程文字
  T(P(620, 35), [设定目标], size: 15pt)
  T(P(620, 63), [膜电位], size: 15pt)
  T(P(340, 105), [测量膜], size: 15pt, anchor: "end")
  T(P(340, 133), [电位], size: 15pt, anchor: "end")
  T(P(820, 100), [比较测量值], size: 15pt, anchor: "start")
  T(P(820, 128), [膜电位], size: 15pt, anchor: "start")
  T(P(820, 156), [与目标电位], size: 15pt, anchor: "start")
  T(P(820, 235), [使测量值], size: 15pt, anchor: "start")
  T(P(820, 263), [膜电位], size: 15pt, anchor: "start")
  T(P(820, 291), [等于目标电位], size: 15pt, anchor: "start")

  // 循环箭头
  // 上：设定 → 比较
  draw.line(P(690, 35), P(760, 35), stroke: 2.4pt + black)
  draw.line(P(760, 35), P(745, 25), stroke: 2.4pt + black)
  draw.line(P(760, 35), P(745, 45), stroke: 2.4pt + black)
  // 右：比较 → 注入电流（向下）
  draw.line(P(1090, 110), P(1150, 180), P(1150, 270), P(1090, 330), stroke: 2.4pt + black)
  draw.line(P(1150, 270), P(1140, 290), stroke: 2.4pt + black)
  draw.line(P(1150, 270), P(1160, 290), stroke: 2.4pt + black)
  // 下：注入电流 → 测量（向左）
  draw.line(P(870, 360), P(300, 360), stroke: 2.4pt + black)
  draw.line(P(300, 360), P(320, 350), stroke: 2.4pt + black)
  draw.line(P(300, 360), P(320, 370), stroke: 2.4pt + black)
  // 左：测量 → 设定（向上）
  draw.line(P(200, 330), P(200, 120), P(220, 40), P(300, 35), stroke: 2.4pt + black)
  draw.line(P(240, 60), P(290, 35), stroke: 2.4pt + black)

  // 电极
  electrode(380, 270, 410)
  electrode(720, 270, 430)
  electrode(870, 270, 440)
  T(P(370, 260), [参考], size: 13pt, anchor: "end")
  T(P(370, 288), [电极], size: 13pt, anchor: "end")
  T(P(745, 232), [记录], size: 13pt, anchor: "start")
  T(P(745, 260), [电极], size: 13pt, anchor: "start")
  T(P(930, 232), [通电流], size: 13pt, anchor: "start")
  T(P(930, 260), [电极], size: 13pt, anchor: "start")
})
