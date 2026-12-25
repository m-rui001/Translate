// =============================================================
// 图 ch07_fig4 —— IDLPFC 8 通道配置下最大通道/总电流约束与目标场强关系
// 原图：ch07_fig4.jpg（1200×1321）
// 说明：示意结构按原图量取；曲线/示意形态为手工编码的矢量近似。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 1321
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.2pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let xs = (0.0078, 0.011, 0.041)
  // (a)
  let ma = mapf(95, 35, 1185, 385, (0.007, 0.042), (0.05, 0.16))
  axes(k, 95, 35, 1185, 385, (0.007, 0.042), (0.05, 0.16), xticks: (0.010,0.015,0.020,0.025,0.030,0.035,0.040), yticks: (0.06,0.08,0.10,0.12,0.14,0.16), xlabel: "颅骨电导率 σ (S/m)", ylabel: "法向电场 ⟨En⟩ (V/m)", label-size: 8.5pt, tick-size: 7.2pt, ylab-pad: 70, xlab-pad: 45)
  dline(k, ma, xs, (0.115, 0.126, 0.156), col: rgb("#1f5fbf"), t: 1.4pt, dash: "dashed")
  dline(k, ma, xs, (0.079, 0.086, 0.123), col: rgb("#1f5fbf"), t: 1.4pt, dash: "dotted")
  dline(k, ma, xs, (0.078, 0.076, 0.077), col: rgb("#1f5fbf"), t: 1.4pt)
  dline(k, ma, xs, (0.056, 0.062, 0.078), col: rgb("#1f5fbf"), t: 1.4pt, dash: "dotted")
  txt(15, 38, "a", size: 13.0pt, weight: "bold")
  // (b)
  let mb = mapf(95, 410, 1185, 820, (0.007, 0.042), (1.4, 4.1))
  axes(k, 95, 410, 1185, 820, (0.007, 0.042), (1.4, 4.1), xticks: (0.010,0.015,0.020,0.025,0.030,0.035,0.040), yticks: (1.5,2.0,2.5,3.0,3.5,4.0), xlabel: "颅骨电导率 σ (S/m)", ylabel: "总电流上限 (mA)", label-size: 8.5pt, tick-size: 7.2pt, ylab-pad: 70, xlab-pad: 45)
  dline(k, mb, xs, (3.86, 2.85, 1.60), col: rgb("#1f5fbf"), t: 1.4pt)
  dline(k, mb, xs, (4.02, 4.00, 3.02), col: rgb("#1f5fbf"), t: 1.4pt, dash: "dashed")
  dline(k, mb, xs, (2.00, 2.00, 1.50), col: rgb("#1f5fbf"), t: 1.4pt, dash: "dotted")
  dline(k, mb, xs, (2.00, 2.00, 2.00), col: rgb("#1f5fbf"), t: 1.4pt, dash: "dash-dotted")
  rect(700, 430, 1185, 610, fill: rgb("#f7f7f7"), stroke: st(rgb("#999999"), 0.8pt), radius: 4pt)
  let leg = ("(2 mA, 4 mA)，目标 En = 0.25 V/m", "(2 mA, 4 mA)，目标 En = 0.50 V/m", "(1 mA, 2 mA)，目标 En = 0.25 V/m", "(1 mA, 2 mA)，目标 En = 0.50 V/m")
  let dashes = (none, "dashed", "dotted", "dash-dotted")
  for i in range(4) {
    let yy = 445 + i * 42
    ln((715, yy), (770, yy), stroke: st(rgb("#1f5fbf"), 1.5pt, dash: dashes.at(i)))
    circle(742, yy, 4, fill: rgb("#1f5fbf"))
    txt(785, yy, leg.at(i), size: 8.2pt, anchor: "west")
  }
  txt(15, 420, "b", size: 13.0pt, weight: "bold")
})
