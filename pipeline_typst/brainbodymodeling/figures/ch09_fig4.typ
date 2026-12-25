// =============================================================
// 图 ch09_fig4 —— 两层/四层圆形与 8 字形 μCoil 沿神经的切向与法向感应电场
// 原图：ch09_fig4.jpg（1200×673）
// 说明：沿脊柱 z 轴的归一化电场剖面按原图曲线形状手工量取。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 673
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let xs = (150,170,190,205,220,230,235,240,250,260,280,300)
  let tang = ((0,0.002,0.01,0.03,0.08,0.20,0.43,0.46,0.10,0.02,0.004,0), (0,0.001,0.004,0.01,0.02,0.035,0.07,0.12,0.025,0.008,0.002,0), (0,0.001,0.002,0.005,0.01,0.015,0.03,0.065,0.018,0.005,0.001,0))
  let norm = ((0,0.005,0.02,0.04,0.10,0.40,0.52,0.50,0.16,0.03,0.006,0), (0,0.004,0.015,0.03,0.08,0.28,0.47,0.42,0.12,0.02,0.005,0), (0,0.002,0.008,0.02,0.06,0.22,0.38,0.35,0.10,0.018,0.004,0))
  // 左图
  let ml = mapf(75,35,580,590,(150,300),(0,0.55))
  axes(k, 75,35,580,590,(150,300),(0,0.55), xticks: (150,200,250,300), yticks: (0,0.05,0.1,0.15,0.2,0.25,0.3,0.35,0.4,0.45,0.5,0.55), xlabel: "神经路径位置 (mm)", ylabel: "V/m", label-size: 9.6pt, tick-size: 8.0pt, ylab-pad: 55, xlab-pad: 35)
  txt(330, 15, "切向电场", size: 10.4pt, weight: "bold", style: "italic")
  dline(k, ml, xs, tang.at(0), col: rgb("#111111"), t: 2pt)
  dline(k, ml, xs, tang.at(1), col: rgb("#777777"), t: 1.5pt)
  dline(k, ml, xs, tang.at(2), col: rgb("#999999"), t: 1.5pt)
  // 右图
  let mr = mapf(660,35,1165,590,(150,300),(0,0.55))
  axes(k, 660,35,1165,590,(150,300),(0,0.55), xticks: (150,200,250,300), yticks: (0,0.05,0.1,0.15,0.2,0.25,0.3,0.35,0.4,0.45,0.5,0.55), xlabel: "神经路径位置 (mm)", ylabel: "V/m", label-size: 9.6pt, tick-size: 8.0pt, ylab-pad: 55, xlab-pad: 35)
  txt(910, 15, "法向电场", size: 10.4pt, weight: "bold", style: "italic")
  dline(k, mr, xs, norm.at(0), col: rgb("#111111"), t: 2pt)
  dline(k, mr, xs, norm.at(1), col: rgb("#777777"), t: 1.5pt)
  dline(k, mr, xs, norm.at(2), col: rgb("#999999"), t: 1.5pt)
  // 左侧小示意图与标注
  for (i, lab) in ((0, "8 字形线圈"), (1, "圆形四层线圈"), (2, "圆形双层线圈")) {
    let yy = 70 + i * 170
    ell(k, 125, yy+55, 20, 65, fill: rgb("#e8d7bf"), stroke: st(rgb("#c7ad8a"), 0.8pt))
    ell(k, 128, yy+85, 5, 8, fill: rgb("#a38b3a"), stroke: none)
    txt(90, yy+45, lab, size: 6.4pt, angle: -90deg)
    arr((145, yy+85), (245, yy+60), col: rgb("#777777"), t: 1.2pt, scale: 0.7)
  }
})
