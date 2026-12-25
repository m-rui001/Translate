// 图 7.7 存储槽中的彩色数据块与重用间隔
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 8cm, height: 8cm * 292 / 234, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(234, 292, wcm: 8)
  bg()
  // 三层水平线
  for y in (40, 105, 170, 235) { ln(20, y, 220, y, lw: 0.9) }
  // 红色块
  pl(((60, 40), (100, 40), (130, 105), (90, 105)), close: true, fill: rgb("#e03030"), stroke: ink, lw: 0.7)
  // 黄色块
  pl(((130, 150), (180, 150), (200, 190), (150, 190)), close: true, fill: rgb("#f2e21a"), stroke: ink, lw: 0.7)
  // 绿色块
  pl(((120, 195), (160, 195), (170, 230), (130, 230)), close: true, fill: rgb("#2ca02c"), stroke: ink, lw: 0.7)
  // 蓝色块
  pl(((40, 240), (90, 240), (110, 265), (60, 265)), close: true, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.7)
  // 紫色块
  pl(((160, 250), (205, 250), (215, 285), (170, 285)), close: true, fill: rgb("#b07cc6"), stroke: ink, lw: 0.7)
  // 双向箭头
  arr(115, 70, 115, 145, lw: 0.8, both: true, scale: 0.25)
  arr(160, 120, 160, 190, lw: 0.8, both: true, scale: 0.25)
  arr(75, 180, 75, 235, lw: 0.8, both: true, scale: 0.25)
  arr(190, 215, 190, 250, lw: 0.8, both: true, scale: 0.25)
  arr(30, 20, 30, 288, lw: 0.9, scale: 0.3)
})
