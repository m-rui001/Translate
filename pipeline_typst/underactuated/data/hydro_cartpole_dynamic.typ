// =====================================================================
// 图 hydro_cartpole_dynamic —— 小车倒立摆动态摆动（仿真截图近似）
// 原图：data/hydro_cartpole_dynamic.png（500×855）
// 摆杆斜向右上，带运动轨迹与不确定度示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 500
#let H = 855
#let k = kit(W, H, wcm: 6.0)
#let (P, circle, rect, pl, ln, arr, curve, txt) = (k.P, k.circle, k.rect, k.pl, k.ln, k.arr, k.curve, k.txt)

#set page(width: 6.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#d7e9f7"), stroke: none)
  rect(0, 0, W, 160, fill: rgb("#bfdcf2"), stroke: none)
  ln((30, 700), (470, 700), stroke: st(rgb("#555555"), 5pt))
  // 小车居中偏左
  rect(150, 625, 310, 700, fill: rgb("#2f7d32"), stroke: st(rgb("#1b4d1e"), 3pt), radius: 8pt)
  circle(175, 705, 22, fill: rgb("#222222"), stroke: none)
  circle(285, 705, 22, fill: rgb("#222222"), stroke: none)
  // 摆杆斜向右上
  ln((230, 650), (360, 290), stroke: st(rgb("#c62828"), 16pt))
  circle(230, 650, 16, fill: rgb("#444444"), stroke: none)
  circle(360, 290, 24, fill: rgb("#c62828"), stroke: none)
  // 运动弧形轨迹
  curve(((110, 560), (160, 470), (250, 420), (350, 430)), stroke: st(rgb("#1565c0"), 3pt))
  arr((400, 120), (400, 230), col: rgb("#1565c0"), t: 5pt, scale: 0.6)
})
