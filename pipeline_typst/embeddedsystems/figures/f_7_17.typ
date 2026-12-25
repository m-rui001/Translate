// 图 7.17 各类基准程序的性能/能量柱状对比
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 377 / 913, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(913, 377, wcm: 14)
  bg()
  // 网格与轴
  for i in range(6) {
    let y = 300 - i * 50
    ln(50, y, 890, y, stroke: rgb("#dddddd"), lw: 0.6)
  }
  arr(50, 300, 890, 300, lw: 0.9, scale: 0.3)
  arr(50, 300, 50, 20, lw: 0.9, scale: 0.3)
  // 柱状（约 26 个基准）
  let vals = (215, 120, 205, 150, 225, 135, 250, 245, 190, 240, 160, 225, 230, 220, 255, 210, 265, 250, 245, 260, 235, 265, 255, 245, 240, 250)
  for i in range(vals.len()) {
    let x = 58 + i * 32
    let h = vals.at(i)
    rect(x, 300 - h, x + 16, 300, fill: rgb("#7b8fb5"), stroke: ink, lw: 0.4)
  }
  // 横轴标签（旋转）
  let names = ("adpcm", "biquad", "complex", "convolution", "dot", "fir", "gcd", "idct", "iiir", "insert", "fleat", "jpeg", "matrix", "matmul", "motion", "mpeg2", "pcm", "progress", "radar", "rotation", "sha", "subtitle", "trim", "updown", "engine", "deskew")
  for i in range(names.len()) {
    txt(66 + i * 32, 326, names.at(i), px: 13, angle: 65deg)
  }
})
