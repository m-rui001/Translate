// =====================================================================
// 图 cheesemaze —— 奶酪迷宫（手绘彩色插图近似）
// 原图：figures/cheesemaze.png（2018×1384）
// 迷宫墙、奶酪块与路径示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 2018
#let H = 1384
#let k = kit(W, H, wcm: 13.0)
#let (P, rect, circle, ln, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.pl, k.curve, k.txt)

#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#fdf6e3"), stroke: none)
  // 迷宫外墙
  rect(80, 80, 1938, 1304, fill: rgb("#f7e7b0"), stroke: st(rgb("#a0782c"), 5pt))
  // 若干迷宫墙
  let walls = (
    (260, 80, 260, 760), (260, 760, 760, 760), (760, 760, 760, 360),
    (760, 360, 1260, 360), (1260, 360, 1260, 980), (1260, 980, 1750, 980),
    (1750, 980, 1750, 80), (480, 1304, 480, 980), (480, 980, 980, 980),
    (980, 980, 980, 620), (980, 620, 1510, 620), (1510, 620, 1510, 1304),
  )
  for (x0, y0, x1, y1) in walls { ln((x0, y0), (x1, y1), stroke: st(rgb("#a0782c"), 5pt)) }
  // 奶酪块（起点/终点）
  pl(((130, 1100), (360, 1120), (390, 1260), (150, 1260)), fill: rgb("#f2c230"), stroke: st(rgb("#b8860b"), 3pt), close: true)
  circle(220, 1160, 16, fill: rgb("#e0a800"), stroke: none)
  circle(300, 1210, 12, fill: rgb("#e0a800"), stroke: none)
  // 老鼠（简单轮廓）与路径
  curve(((250, 1150), (520, 900), (760, 820), (980, 720), (1180, 560), (1400, 500), (1600, 430)),
    stroke: st(rgb("#4f86bf"), 4pt))
  circle(250, 1150, 30, fill: rgb("#888888"), stroke: st(rgb("#444444"), 2pt))
})
