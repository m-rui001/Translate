// 图 1.32 标准高斯分布 N(0,1) 的累积分布函数 Φ(x)
#set page(width: 13.2cm, height: 8.02cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 838
#let Hpx = 509
#let u = 13.2cm / Wpx

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let cBlue = rgb("#2b7bb5")

  // 高斯曲线参数：均值 375，峰值高度 315，标准差对应宽度约 135
  let mu = 375
  let sigma = 132
  let baseY = 436
  let peak = 315
  let f(x) = baseY - peak * calc.exp(-0.5 * ((x - mu) / sigma) * ((x - mu) / sigma))

  // 曲线下方面积（x 从 55 到 572 的阴影填充）
  let pts = ((55, baseY),)
  for i in range(0, 88) {
    let xx = 55 + i * (517 / 87)
    pts.push((xx, f(xx)))
  }
  pts.push((572, baseY))
  let pp = ()
  for p in pts { pp.push(P(p.at(0), p.at(1))) }
  draw.line(..pp, close: true, fill: rgb("#f4f4f4"), stroke: none)

  // 斜线阴影（约 45° 的剖线）
  for k in range(0, 26) {
    let x_at = 75 + k * 22
    // 计算该斜线与曲线/底线的交点
    let ytop = calc.min(baseY, f(calc.min(572, x_at + 95)))
    let x1 = x_at
    let y1 = baseY
    let x2 = calc.min(572, x_at + 95)
    let y2 = f(x2)
    if y2 < baseY {
      seg(x1, y1, x2, y2, color: ink, thick: 0.55pt)
    }
  }

  // 曲线本体
  let cpts = ()
  for i in range(0, 100) {
    let xx = 55 + i * (640 / 99)
    cpts.push(P(xx, f(xx)))
  }
  draw.line(..cpts, stroke: (paint: cBlue, thickness: 1.7pt))

  // 坐标轴与刻度
  arr(45, 436, 810, 436, color: lgray, thick: 0.8pt, dash: "dashed", scale: 0.28)
  lbl(790, 455, [$t$], size: 13pt)
  for k in range(0, 9) {
    let xx = 55 + k * 80
    seg(xx, 436, xx, 442, color: lgray, thick: 0.6pt)
    lbl(xx, 455, [#(k * 100)], size: 8pt, fill: gray)
  }
  // 竖直虚线 x = x
  seg(572, 436, 572, f(572) - 10, color: lgray, thick: 0.8pt, dash: "dashed")
  seg(374, 436, 374, 30, color: lgray, thick: 0.8pt, dash: "dashed")

  // 粗竖线标出 x 与 Φ(x)
  seg(572, 318, 572, 436, color: ink, thick: 2.4pt)
  lbl(572, 462, [$x$], size: 13pt)
  lbl(374, 285, [$Phi(x)$], size: 18pt)

  // 右上角公式
  lbl(545, 30, [$1 / sqrt(2 pi) exp(-1/2 t^2)$], size: 13pt, anchor: "west")
  lbl(745, 18, [$cal(N)(0, 1)$], size: 14pt, anchor: "west")
})
