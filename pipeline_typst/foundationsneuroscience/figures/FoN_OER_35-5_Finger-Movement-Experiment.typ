// ============================================================
//  图：手指运动与想象实验（FoN_OER_35-5_Finger-Movement-Experiment，1281x~450）
//  上排为任务；下排为脑活动：实际按顺序动手指时辅助运动区（内侧）
//  与初级运动皮层激活；想象动手指时仅辅助运动区激活。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 450 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 大脑外侧面（简版）
#let brain-lat(cx, cy, sc: 1) = {
  draw.bezier(P(cx - 120 * sc, cy + 40 * sc), P(cx - 100 * sc, cy - 60 * sc), P(cx - 115 * sc, cy - 10 * sc), P(cx - 105 * sc, cy - 40 * sc), stroke: 2pt + black)
  draw.bezier(P(cx - 100 * sc, cy - 60 * sc), P(cx - 10 * sc, cy - 80 * sc), P(cx - 60 * sc, cy - 80 * sc), P(cx - 30 * sc, cy - 82 * sc), stroke: 2pt + black)
  draw.bezier(P(cx - 10 * sc, cy - 80 * sc), P(cx + 90 * sc, cy - 45 * sc), P(cx + 40 * sc, cy - 80 * sc), P(cx + 70 * sc, cy - 65 * sc), stroke: 2pt + black)
  draw.bezier(P(cx + 90 * sc, cy - 45 * sc), P(cx + 120 * sc, cy + 15 * sc), P(cx + 115 * sc, cy - 20 * sc), P(cx + 120 * sc, cy - 5 * sc), stroke: 2pt + black)
  draw.bezier(P(cx + 120 * sc, cy + 15 * sc), P(cx + 100 * sc, cy + 70 * sc), P(cx + 115 * sc, cy + 45 * sc), P(cx + 108 * sc, cy + 60 * sc), stroke: 2pt + black)
  draw.bezier(P(cx + 100 * sc, cy + 70 * sc), P(cx + 20 * sc, cy + 95 * sc), P(cx + 70 * sc, cy + 90 * sc), P(cx + 45 * sc, cy + 95 * sc), stroke: 2pt + black)
  draw.bezier(P(cx + 20 * sc, cy + 95 * sc), P(cx - 60 * sc, cy + 85 * sc), P(cx - 20 * sc, cy + 95 * sc), P(cx - 45 * sc, cy + 90 * sc), stroke: 2pt + black)
  draw.bezier(P(cx - 60 * sc, cy + 85 * sc), P(cx - 120 * sc, cy + 40 * sc), P(cx - 90 * sc, cy + 70 * sc), P(cx - 108 * sc, cy + 58 * sc), stroke: 2pt + black)
  // 中央前回（深青色条）
  draw.line(..(P(cx + 10 * sc, cy - 70 * sc), P(cx + 40 * sc, cy - 62 * sc), P(cx + 10 * sc, cy + 25 * sc), P(cx - 35 * sc, cy + 45 * sc), P(cx - 25 * sc, cy - 25 * sc)), close: true, fill: rgb("#0d7a96"))
  // 辅助运动区（隐藏在内侧，浅青小块）
  draw.circle(P(cx - 10 * sc, cy - 50 * sc), radius: (14 * u * sc, 18 * u * sc), fill: rgb("#8ac8d8"), stroke: 1.2pt + black)
  // 小脑
  draw.circle(P(cx + 70 * sc, cy + 75 * sc), radius: (40 * u * sc, 24 * u * sc), fill: rgb("#e8e8e8"), stroke: 1.8pt + black)
  for i in range(5) {
    draw.bezier(P(cx + 40 * sc + i * 12 * sc, cy + 60 * sc), P(cx + 45 * sc + i * 12 * sc, cy + 95 * sc), P(cx + 40 * sc + i * 12 * sc, cy + 75 * sc), P(cx + 43 * sc + i * 12 * sc, cy + 88 * sc), stroke: 1.1pt + rgb("#555555"))
  }
}
// 大脑内侧面（简版）
#let brain-med(cx, cy, sc: 1) = {
  draw.bezier(P(cx - 100 * sc, cy + 40 * sc), P(cx - 80 * sc, cy - 60 * sc), P(cx - 95 * sc, cy - 10 * sc), P(cx - 88 * sc, cy - 40 * sc), stroke: 2pt + black)
  draw.bezier(P(cx - 80 * sc, cy - 60 * sc), P(cx + 20 * sc, cy - 80 * sc), P(cx - 35 * sc, cy - 75 * sc), P(cx - 10 * sc, cy - 80 * sc), stroke: 2pt + black)
  draw.bezier(P(cx + 20 * sc, cy - 80 * sc), P(cx + 90 * sc, cy - 40 * sc), P(cx + 60 * sc, cy - 65 * sc), P(cx + 80 * sc, cy - 52 * sc), stroke: 2pt + black)
  draw.bezier(P(cx + 90 * sc, cy - 40 * sc), P(cx + 110 * sc, cy + 20 * sc), P(cx + 108 * sc, cy - 10 * sc), P(cx + 110 * sc, cy + 5 * sc), stroke: 2pt + black)
  draw.bezier(P(cx + 110 * sc, cy + 20 * sc), P(cx + 80 * sc, cy + 70 * sc), P(cx + 100 * sc, cy + 50 * sc), P(cx + 92 * sc, cy + 62 * sc), stroke: 2pt + black)
  draw.bezier(P(cx + 80 * sc, cy + 70 * sc), P(cx - 20 * sc, cy + 85 * sc), P(cx + 40 * sc, cy + 85 * sc), P(cx + 10 * sc, cy + 88 * sc), stroke: 2pt + black)
  draw.bezier(P(cx - 20 * sc, cy + 85 * sc), P(cx - 100 * sc, cy + 40 * sc), P(cx - 60 * sc, cy + 70 * sc), P(cx - 85 * sc, cy + 55 * sc), stroke: 2pt + black)
  // 胼胝体
  draw.circle(P(cx, cy + 5 * sc), radius: (75 * u * sc, 20 * u * sc), fill: rgb("#9a9a9a"), stroke: 1.8pt + black)
  // 辅助运动区（浅青）
  draw.line(..(P(cx - 10 * sc, cy - 70 * sc), P(cx - 45 * sc, cy - 55 * sc), P(cx - 55 * sc, cy - 20 * sc), P(cx - 15 * sc, cy - 25 * sc), P(cx, cy - 45 * sc)), close: true, fill: rgb("#8ac8d8"), stroke: 1.2pt + black)
  // 小脑 + 脑干
  draw.circle(P(cx + 40 * sc, cy + 70 * sc), radius: (34 * u * sc, 22 * u * sc), fill: rgb("#e8e8e8"), stroke: 1.8pt + black)
  draw.bezier(P(cx - 5 * sc, cy + 25 * sc), P(cx + 20 * sc, cy + 100 * sc), P(cx + 5 * sc, cy + 60 * sc), P(cx + 15 * sc, cy + 90 * sc), stroke: 2pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 450), fill: white, stroke: none)

  // 表格线
  draw.line(P(0, 85), P(1281, 85), stroke: 1.6pt + black)
  draw.line(P(0, 130), P(1281, 130), stroke: 1.6pt + black)
  draw.line(P(200, 0), P(200, 520), stroke: 1.6pt + black)
  draw.line(P(640, 0), P(640, 520), stroke: 1.6pt + black)

  T(P(100, 85), [任务], size: 15pt)
  T(P(420, 75), [按图案移动手指], size: 15pt)
  T(P(950, 60), [想象移动], size: 15pt)
  T(P(950, 88), [手指按图案], size: 15pt)
  T(P(100, 300), [大脑], size: 15pt)
  T(P(100, 328), [活动], size: 15pt)

  // 左：实际运动
  brain-lat(430, 290)
  T(P(340, 160), [辅助], size: 13pt, anchor: "end")
  T(P(340, 188), [运动区], size: 13pt, anchor: "end")
  T(P(340, 216), [（隐藏； 上], size: 13pt, anchor: "end")
  T(P(340, 244), [内侧）], size: 13pt, anchor: "end")
  draw.line(P(345, 180), P(405, 225), stroke: 1.8pt + black)
  T(P(560, 160), [初级运动], size: 13pt, anchor: "start")
  T(P(560, 188), [皮层], size: 13pt, anchor: "start")
  draw.line(P(555, 175), P(470, 230), stroke: 1.8pt + black)

  // 右：想象运动
  brain-med(900, 290)
  T(P(820, 160), [辅助], size: 13pt, anchor: "end")
  T(P(820, 188), [运动区], size: 13pt, anchor: "end")
  draw.line(P(825, 180), P(855, 225), stroke: 1.8pt + black)
})
