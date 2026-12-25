// 图 2.42 数据流图：A、B、D 与单位权重边
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 175 / 489, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(489, 175, wcm: 14)
  bg()
  circ(122, 92, 32, fill: white, lw: 0.9)
  txt(122, 92, [A], px: 26)
  circ(300, 88, 32, fill: white, lw: 0.9)
  txt(300, 88, [B], px: 26)
  txt(430, 88, [D], px: 26)
  // 左上与左下的三黑点输入
  for i in range(3) {
    circ(30 + i * 18, 20, 5, fill: black, stroke: none)
    circ(22 + i * 18, 140, 5, fill: black, stroke: none)
  }
  arr(72, 38, 106, 68, lw: 0.8, scale: 0.35)
  arr(68, 122, 104, 106, lw: 0.8, scale: 0.35)
  txt(92, 52, [1], px: 19)
  txt(84, 132, [1], px: 19)
  // A -> B
  arr(154, 88, 268, 88, lw: 0.8, scale: 0.35)
  txt(220, 68, [1], px: 19)
  // B -> D
  arr(332, 88, 400, 88, lw: 0.8, scale: 0.35)
  txt(365, 68, [1], px: 19)
  // D -> B 反馈
  pl(((430, 110), (430, 150), (300, 150), (300, 122)), lw: 0.8)
  arr(300, 122, 300, 118, lw: 0.8, scale: 0.35)
  txt(300, 164, [1], px: 19)
  // B 自环
  pl(((278, 118), (278, 150), (322, 150), (322, 118)), lw: 0.8)
  arr(322, 120, 322, 118, lw: 0.8, scale: 0.35)
})
