// 图 3.23 浮点数格式：符号位、整数位宽 iwl、小数位宽 fwl、总宽 wl
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 201 / 279, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(279, 201, wcm: 14)
  bg()
  // 位串矩形（左符号位，其余 8 格）
  rect(28, 72, 262, 118, fill: white, stroke: ink, lw: 0.9)
  txt(46, 95, $s$, px: 23, style: "italic")
  for i in range(1, 9) {
    ln(28 + i * 26, 72, 28 + i * 26, 118, lw: 0.8)
  }
  // 标签
  txt(32, 38, [sign], px: 22)
  arr(46, 44, 46, 68, lw: 0.9, scale: 0.35)
  txt(225, 30, [binary point], px: 22)
  arr(212, 48, 212, 122, lw: 0.9, scale: 0.35)
  // 二进制小数点
  circ(212, 118, 6, fill: black, stroke: none)
  // iwl / fwl / wl 双向箭头
  arr(28, 142, 212, 142, lw: 0.8, both: true, scale: 0.3)
  txt(120, 162, $i w l$, px: 23, style: "italic")
  arr(212, 142, 262, 142, lw: 0.8, both: true, scale: 0.3)
  txt(238, 162, $f w l$, px: 23, style: "italic")
  arr(28, 182, 262, 182, lw: 0.8, both: true, scale: 0.3)
  txt(150, 200, $w l$, px: 23, style: "italic")
})
