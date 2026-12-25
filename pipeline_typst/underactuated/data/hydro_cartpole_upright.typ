// =====================================================================
// 图 hydro_cartpole_upright —— 小车倒立摆处于直立状态（仿真截图近似）
// 原图：data/hydro_cartpole_upright.png（500×855）
// 摆杆竖直向上。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 500
#let H = 855
#let k = kit(W, H, wcm: 6.0)
#let (P, circle, rect, pl, ln, arr, txt) = (k.P, k.circle, k.rect, k.pl, k.ln, k.arr, k.txt)

#set page(width: 6.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#d7e9f7"), stroke: none)
  rect(0, 0, W, 160, fill: rgb("#bfdcf2"), stroke: none)
  ln((30, 700), (470, 700), stroke: st(rgb("#555555"), 5pt))
  rect(170, 625, 330, 700, fill: rgb("#2f7d32"), stroke: st(rgb("#1b4d1e"), 3pt), radius: 8pt)
  circle(195, 705, 22, fill: rgb("#222222"), stroke: none)
  circle(305, 705, 22, fill: rgb("#222222"), stroke: none)
  // 摆杆竖直向上
  ln((250, 650), (250, 250), stroke: st(rgb("#c62828"), 16pt))
  circle(250, 650, 16, fill: rgb("#444444"), stroke: none)
  circle(250, 250, 24, fill: rgb("#c62828"), stroke: none)
  arr((400, 120), (400, 230), col: rgb("#1565c0"), t: 5pt, scale: 0.6)
})
