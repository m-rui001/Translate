// 图 5.33 两组缓存抽象的交/并结果（并集 + 最小年龄）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 155 / 695, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(695, 155, wcm: 14)
  bg()
  let a = ("{e}", "{f}", "{a}", "{d}")
  for i in range(4) {
    rect(20 + i * 62, 24, 72 + i * 62, 62, fill: white, stroke: ink, lw: 0.8)
    txt(46 + i * 62, 43, a.at(i), px: 18)
  }
  let b = ("{d}", "{}", "{c,f}", "{g}")
  for i in range(4) {
    rect(20 + i * 62, 80, 72 + i * 62, 118, fill: white, stroke: ink, lw: 0.8)
    txt(46 + i * 62, 99, b.at(i), px: 18)
  }
  // 合流箭头
  pl(((270, 43), (420, 66)), lw: 0.8)
  pl(((270, 99), (420, 76)), lw: 0.8)
  arr(418, 66, 432, 70, lw: 0.8, scale: 0.3)
  arr(418, 76, 432, 72, lw: 0.8, scale: 0.3)
  // 结果四格
  for i in range(4) {
    rect(440 + i * 62, 52, 492 + i * 62, 90, fill: white, stroke: ink, lw: 0.8)
  }
})
