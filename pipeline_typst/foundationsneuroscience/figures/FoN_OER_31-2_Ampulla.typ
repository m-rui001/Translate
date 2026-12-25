// ============================================================
//  图：壶腹与杯状嵴（FoN_OER_31-2_Ampulla，1281x~450）
//  左：静息（At rest）——壶腹、杯状帽、内淋巴与毛细胞；
//  右：头向左转——内淋巴流动使杯状帽与毛束偏转。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 450 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 壶腹剖面：x0,y0 为方框左上角，w,h 方框尺寸；bend 毛束偏转（度）
#let ampulla(x0, y0, w, h, bend: 0) = {
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: white, stroke: 2pt + black)
  let cx = x0 + w / 2
  // 壶腹腔（浅黄）
  draw.bezier(P(x0 + 20, y0 + 150), P(cx, y0 + 110), P(x0 + 70, y0 + 130), P(cx - 40, y0 + 110), stroke: 2pt + black)
  draw.bezier(P(cx, y0 + 110), P(x0 + w - 20, y0 + 150), P(cx + 40, y0 + 110), P(x0 + w - 70, y0 + 130), stroke: 2pt + black)
  draw.bezier(P(x0 + 20, y0 + 150), P(x0 + 20, y0 + 260), P(x0 + 15, y0 + 200), P(x0 + 15, y0 + 230), stroke: 2pt + black)
  draw.bezier(P(x0 + w - 20, y0 + 150), P(x0 + w - 20, y0 + 260), P(x0 + w - 15, y0 + 230), P(x0 + w - 15, y0 + 200), stroke: 2pt + black)
  // 壶腹底壁
  draw.bezier(P(x0 + 20, y0 + 260), P(cx, y0 + 280), P(x0 + 70, y0 + 270), P(cx - 40, y0 + 280), stroke: 2pt + black)
  draw.bezier(P(cx, y0 + 280), P(x0 + w - 20, y0 + 260), P(cx + 40, y0 + 280), P(x0 + w - 70, y0 + 270), stroke: 2pt + black)
  // 杯状帽（紫色高柱）
  let tilt = bend * 0.5
  draw.line(..(P(cx - 22, y0 + 120), P(cx - 22, y0 + 190), P(cx + 22, y0 + 190), P(cx + 22, y0 + 120), P(cx + 10 + tilt * 0.4, y0 + 85), P(cx - 10 + tilt * 0.4, y0 + 85)), close: true, fill: rgb("#c8a0c8"), stroke: 2pt + black)
  // 毛细胞（蓝绿色，三枚）
  for dx in (-14, 0, 14) {
    draw.rect(P(cx + dx - 6, y0 + 200), P(cx + dx + 6, y0 + 240), fill: rgb("#4aa8b8"), stroke: 1.4pt + black, radius: 0.04)
    // 毛束（细线）
    draw.line(P(cx + dx, y0 + 200), P(cx + dx + bend * 0.5, y0 + 150), stroke: 1.2pt + black)
  }
  // 前庭神经纤维（黄色，向下）
  for dx in (-12, 0, 12) {
    draw.line(P(cx + dx, y0 + 240), P(cx + dx, y0 + 290), stroke: 5pt + rgb("#f0d060"))
    draw.line(P(cx + dx, y0 + 240), P(cx + dx, y0 + 290), stroke: 1.2pt + black)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 450), fill: white, stroke: none)

  // 左上小图：内耳（半规管 + 耳蜗）
  draw.circle(P(100, 250), radius: 50 * u, fill: rgb("#f4d0c8"), stroke: 2pt + black)
  for i in range(2) {
    draw.arc(P(100, 250), start: 0deg, stop: 330deg, radius: (34 - i * 14) * u, stroke: 1.6pt + black)
  }
  draw.bezier(P(90, 200), P(60, 120), P(80, 160), P(65, 135), stroke: 2pt + black)
  draw.bezier(P(60, 120), P(120, 110), P(85, 110), P(105, 105), stroke: 2pt + black)
  draw.bezier(P(120, 110), P(140, 195), P(135, 150), P(140, 175), stroke: 2pt + black)
  draw.bezier(P(70, 205), P(25, 215), P(45, 210), P(32, 215), stroke: 2pt + black)
  draw.bezier(P(25, 215), P(45, 270), P(20, 245), P(32, 262), stroke: 2pt + black)
  draw.bezier(P(45, 270), P(95, 285), P(65, 280), P(82, 285), stroke: 2pt + black)
  // 放大框
  draw.rect(P(45, 195), P(105, 270), fill: none, stroke: 1.4pt + black)
  draw.line(P(105, 225), P(150, 225), stroke: 1.4pt + black)
  draw.line(P(105, 265), P(150, 360), stroke: 1.4pt + black)

  // 两幅壶腹图
  ampulla(160, 140, 320, 160, bend: 0)
  ampulla(560, 140, 320, 160, bend: 30)
  // 右图内淋巴流动箭头（左右各一）
  ARR(P(590, 250), P(700, 240), stroke: 1.8pt + black, scale: 0.42)
  ARR(P(760, 245), P(850, 250), stroke: 1.8pt + black, scale: 0.42)

  // ---------- 标签 ----------
  T(P(320, 90), [壶腹], size: 13pt)
  draw.line(P(320, 105), P(320, 135), stroke: 1.8pt + black)
  T(P(560, 90), [壶腹帽], size: 13pt)
  draw.line(P(560, 108), P(490, 170), stroke: 1.8pt + black)
  T(P(900, 90), [壶腹帽], size: 13pt)
  draw.line(P(900, 108), P(900, 150), stroke: 1.8pt + black)
  draw.line(P(900, 150), P(815, 160), stroke: 1.8pt + black)

  T(P(90, 340), [内淋巴], size: 13pt, anchor: "end")
  draw.line(P(95, 330), P(150, 280), stroke: 1.8pt + black)
  T(P(150, 403), [前庭], size: 12pt, anchor: "start")
  T(P(150, 430), [神经纤维], size: 12pt, anchor: "start")

  T(P(520, 403), [毛细胞], size: 13pt)
  draw.line(P(490, 395), P(460, 350), stroke: 1.8pt + black)
  T(P(580, 403), [内淋巴], size: 12pt, anchor: "start")
  T(P(580, 430), [流], size: 12pt, anchor: "start")
  ARR(P(590, 395), P(640, 280), stroke: 1.8pt + black, scale: 0.4)
  T(P(880, 403), [弯曲毛], size: 12pt, anchor: "start")
  T(P(880, 430), [束], size: 12pt, anchor: "start")
  draw.line(P(880, 395), P(810, 290), stroke: 1.8pt + black)

  T(P(320, 375), [静息], size: 14pt)
  T(P(700, 375), [头向左旋转], size: 14pt)
})
