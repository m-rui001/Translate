// 图 2.61 两个串联的 MOS 管（局部电路）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 5cm, height: 5cm * 277 / 70, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(70, 277, wcm: 5)
  bg()
  // 上管
  circ(32, 18, 5, fill: black, stroke: none)
  ln(32, 23, 32, 60, lw: 0.9)
  ln(18, 60, 32, 60, lw: 0.9)
  ln(12, 48, 12, 76, lw: 1.2)
  ln(18, 60, 18, 44, lw: 0.8)
  ln(18, 76, 18, 92, lw: 0.8)
  ln(18, 92, 32, 92, lw: 0.9)
  ln(32, 92, 32, 140, lw: 0.9)
  // 下管
  circ(32, 140, 5, fill: black, stroke: none)
  ln(32, 145, 32, 182, lw: 0.9)
  ln(18, 182, 32, 182, lw: 0.9)
  ln(12, 168, 12, 196, lw: 1.2)
  ln(18, 182, 18, 164, lw: 0.8)
  ln(18, 196, 18, 212, lw: 0.8)
  ln(18, 212, 32, 212, lw: 0.9)
  ln(32, 212, 32, 240, lw: 0.9)
  circ(32, 246, 5, fill: black, stroke: none)
  // 顶部电源线
  ln(14, 340, 14, 340, lw: 0.1)
  ln(0, 8, 70, 8, lw: 0.1)
})
