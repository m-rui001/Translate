// ============================================================
//  图：电压钳示例——注入电流（FoN_OER_7-8_Voltage-Clamp-Example-Current，1281x~450）
//  向细胞内注入正电流使膜电位由 -65 mV 去极化至 0 mV；
//  右侧曲线示膜电位阶跃。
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

  let red = rgb("#c0302a")
  // 红字
  T(P(300, 60), [静息细胞], size: 14pt, fill: red, anchor: "end")
  T(P(300, 88), [-65 mV 时], size: 14pt, fill: red, anchor: "end")
  T(P(660, 50), [目标电位：], size: 14pt, fill: red)
  T(P(660, 78), [0 mV], size: 14pt, fill: red)
  T(P(860, 110), [实际电位], size: 14pt, fill: red, anchor: "start")
  T(P(860, 138), [过低；], size: 14pt, fill: red, anchor: "start")
  T(P(860, 166), [必须去极化], size: 14pt, fill: red, anchor: "start")
  T(P(860, 240), [注入正], size: 14pt, fill: red, anchor: "start")
  T(P(860, 268), [电流至], size: 14pt, fill: red, anchor: "start")
  T(P(860, 296), [细胞], size: 14pt, fill: red, anchor: "start")
  draw.line(P(660, 100), P(660, 140), P(710, 140), stroke: 1.8pt + black)
  draw.line(P(710, 140), P(710, 100), stroke: 1.8pt + black)
  draw.line(P(710, 140), P(860, 140), stroke: 1.4pt + black)
  draw.line(P(800, 200), P(800, 250), stroke: 1.4pt + black)
  draw.line(P(770, 200), P(770, 250), stroke: 1.4pt + black)

  // 膜与轴突
  let wave = (P(20, 330),)
  for i in range(12) {
    let x = 20 + i * 100
    wave.push(P(x + 50, 305))
    wave.push(P(x + 100, 330))
  }
  draw.line(..wave, stroke: 1.8pt + black)
  draw.rect(P(340, 370), P(900, 440), radius: 0.12, fill: white, stroke: 2pt + black)
  draw.circle(P(340, 405), radius: (14 * u, 36 * u), fill: white, stroke: 2pt + black)
  draw.circle(P(340, 405), radius: (7 * u, 21 * u), fill: white, stroke: 1.4pt + black)

  // 三电极
  electrode(300, 200, 370)
  electrode(550, 200, 400)
  electrode(800, 240, 420)
  T(P(290, 190), [参考], size: 14pt, anchor: "end")
  T(P(290, 218), [电极], size: 14pt, anchor: "end")
  T(P(570, 190), [记录], size: 14pt, anchor: "start")
  T(P(570, 218), [电极], size: 14pt, anchor: "start")

  // ---------- 右侧：电流阶跃曲线 ----------
  let gx = 1080
  let gy = 100
  T(P(1140, 110), [电流开启], size: 13pt)
  // 箭头
  draw.line(P(1140, 125), P(1140, 160), stroke: 2pt + black)
  draw.line(P(1140, 160), P(1130, 145), stroke: 2pt + black)
  draw.line(P(1140, 160), P(1150, 145), stroke: 2pt + black)
  // 坐标轴
  draw.line(P(gx, gy + 190), P(gx, gy + 30), P(gx + 200, gy + 30), stroke: 1.8pt + black)
  T(P(gx - 10, gy + 80), [0], size: 13pt, anchor: "end")
  T(P(gx - 10, gy + 160), [-65], size: 13pt, anchor: "end")
  draw.content(P(gx - 40, gy + 110), stack(dir: ttb, .."Membrane Potential (mV)".clusters().map(c => text(size: 12pt, c))))
  T(P(gx + 100, gy + 225), [时间（msec）], size: 13pt)
  // 蓝色阶跃曲线
  draw.line(P(gx + 10, gy + 160), P(gx + 70, gy + 160), stroke: 3pt + rgb("#2a6ad0"))
  draw.line(P(gx + 70, gy + 160), P(gx + 80, gy + 80), stroke: 3pt + rgb("#2a6ad0"))
  draw.line(P(gx + 80, gy + 80), P(gx + 195, gy + 80), stroke: 3pt + rgb("#2a6ad0"))
})
