// 图 2.23 层次状态：单子状态与双子状态（守卫条件 x≤20 / x>10）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 179 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 179, wcm: 14)
  bg()
  // 左：单子状态
  rect(18, 34, 200, 140, fill: white, stroke: ink, lw: 0.8, radius: 0.25cm)
  circ(100, 82, 26, fill: white, lw: 0.8)
  txt(100, 82, [A], px: 20, style: "italic")
  arr(128, 82, 184, 82, lw: 0.8, scale: 0.35)
  arr(100, 108, 100, 160, lw: 0.8, scale: 0.35)
  txt(112, 148, [A], px: 18, style: "italic")

  // 右：两个子状态
  rect(232, 34, 518, 140, fill: white, stroke: ink, lw: 0.8, radius: 0.25cm)
  circ(310, 82, 24, fill: white, lw: 0.8)
  circ(440, 82, 24, fill: white, lw: 0.8)
  // 从左侧子状态出发的守卫转移
  arr(310, 106, 310, 150, lw: 0.8, scale: 0.35)
  txt(310, 162, [x≤20], px: 17)
  arr(440, 106, 440, 150, lw: 0.8, scale: 0.35)
  txt(440, 162, [x>10], px: 17)
})
