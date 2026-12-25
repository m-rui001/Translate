// 图 6.38 三维性能-节能空间中的设计点分布
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 778 / 1033, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1033, 778, wcm: 14)
  bg()
  let g = rgb("#9a9a9a")
  // 三维坐标轴
  arr(40, 120, 340, 40, lw: 0.9, scale: 0.35)
  arr(40, 120, 40, 330, lw: 0.9, scale: 0.35)
  arr(40, 120, 430, 560, lw: 0.9, scale: 0.35)
  txt(430, 590, [Performance for backbone network], px: 22)
  txt(10, 360, [Performance for access network], px: 22, angle: 90deg)
  txt(500, 70, [savings], px: 22)
  // 轴刻度 0,0
  txt(20, 120, [0], px: 18)
  txt(360, 40, [0], px: 18)
  txt(480, 560, [0], px: 18)
  // 平台底座（灰色）
  pl(((60, 130), (420, 60), (900, 420), (520, 560)), close: true, fill: rgb("#c8c8c8"), stroke: g, lw: 0.8)
  // 阶梯状柱体（用多边形示意）
  for i in range(6) {
    let x = 110 + i * 28
    let y = 140 + i * 14
    let h = 150 - i * 18
    pl(((x, y), (x + 150, y - 34), (x + 150, y + h - 34), (x, y + h)), close: true, fill: rgb("#b0b0b0"), stroke: rgb("#888888"), lw: 0.6)
  }
  // 散点（黑点）若干
  for i in range(60) {
    let x = 150 + calc.rem(i * 71, 600)
    let y = 130 + calc.rem(i * 43, 200) - (x - 150) * 0.12
    circ(x, y, 4, fill: ink, stroke: none)
  }
  // 标注 a/b/c
  txt(430, 520, [a], px: 24)
  txt(470, 160, [b], px: 24)
  txt(180, 180, [c], px: 24)
  // 虚线引导
  pl(((80, 120), (500, 540)), lw: 0.8, dash: (4pt, 3pt))
  pl(((480, 180), (500, 540)), lw: 0.8, dash: (4pt, 3pt))
})
