// =====================================================================
// 图 hydro_cartpole_downright —— 小车倒立摆处于下垂状态（仿真截图近似）
// 原图：data/hydro_cartpole_downright.png（500×855）
// 蓝色渐变背景、绿色小车、红色摆杆、灰色轨道；摆杆指向右下方。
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
  // 轨道
  ln((30, 700), (470, 700), stroke: st(rgb("#555555"), 5pt))
  // 小车
  rect(170, 625, 330, 700, fill: rgb("#2f7d32"), stroke: st(rgb("#1b4d1e"), 3pt), radius: 8pt)
  circle(195, 705, 22, fill: rgb("#222222"), stroke: none)
  circle(305, 705, 22, fill: rgb("#222222"), stroke: none)
  // 摆杆（向右下垂）
  ln((250, 650), (370, 820), stroke: st(rgb("#c62828"), 16pt))
  circle(250, 650, 16, fill: rgb("#444444"), stroke: none)
  circle(370, 820, 24, fill: rgb("#c62828"), stroke: none)
  // 重力/不确定度箭头示意
  arr((400, 120), (400, 230), col: rgb("#1565c0"), t: 5pt, scale: 0.6)
})
