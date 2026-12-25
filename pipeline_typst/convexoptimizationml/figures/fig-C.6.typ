// 图 C.6 准确率随轮数变化
#set page(width: 12.6cm, height: 8.34cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 625
#let Hpx = 414
#let u = 12.6cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)

  // 坐标框（与原图一致：x 97..600，y 32..359）
  box-rect(97, 32, 503, 327, fill: none, stroke-color: ink, thick: 1.4pt)

  // 准确率曲线（20 个轮次）
  let vals = (0.99925, 0.9981, 0.99895, 0.9976, 0.9993, 0.99845, 0.9985, 0.99985, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 0.9980, 0.99705, 0.99955, 0.99993, 0.99998, 1.0)
  let pts = ()
  for (i, v) in vals.enumerate() {
    let xx = 97 + i * 503 / 19
    let yy = 359 - (v - 0.9970) / 0.0030 * 327
    pts.push(P(xx, yy))
  }
  draw.line(..pts, stroke: (paint: rgb("#2b7bb5"), thickness: 2.2pt))

  // 标题与轴标签
  lbl(350, 14, [模型准确率], size: 15pt)
  lbl(350, 400, [轮数], size: 13pt)
  lbl(26, 200, [准确率], size: 12pt, rot: -90deg)

  // x 轴刻度
  for (k, xv) in ((0, "0"), (1, "2.5"), (2, "5"), (3, "7.5"), (4, "10"), (5, "12.5"), (6, "15"), (7, "17.5")) {
    let xp = 97 + k * 503 / 7
    seg(xp, 359, xp, 367, color: ink, thick: 0.9pt)
    lbl(xp, 382, xv, size: 9pt)
  }
  // y 轴刻度（固定四位小数，避免浮点误差显示过长）
  let ylabs = ("0.9970", "0.9975", "0.9980", "0.9985", "0.9990", "0.9995", "1.0000")
  for k in range(0, 7) {
    let yp = 359 - k * 327 / 6
    seg(89, yp, 97, yp, color: ink, thick: 0.9pt)
    lbl(84, yp, ylabs.at(k), size: 9pt, anchor: "east")
  }
})
