// 图 7.6 五个地址区间（A–E）的访问范围随时间变化
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 248 / 799, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(799, 248, wcm: 14)
  bg()
  // 五个小坐标图
  let panel(x0, y0, lab, col, shape) = {
    arr(x0, y0 + 60, x0 + 180, y0 + 60, lw: 0.8, scale: 0.3)
    arr(x0, y0 + 60, x0, y0, lw: 0.8, scale: 0.3)
    txt(x0 + 186, y0 + 64, $t$, px: 16, style: "italic")
    txt(x0 + 40, y0 + 16, lab, px: 20)
    // 彩色轮廓
    pl(((x0 + 40, y0 + 52), (x0 + 60, y0 + 16), (x0 + 88, y0 + 22), (x0 + 110, y0 + 54), (x0 + 70, y0 + 58)), close: true, fill: col, stroke: col, lw: 0.8)
  }
  panel(20, 20, $&A$, rgb("#e8a0a0"), 0)
  panel(290, 20, $&B$, rgb("#f2e21a"), 1)
  panel(560, 20, $&C$, rgb("#2ca02c"), 2)
  panel(20, 140, $&D$, rgb("#7fb3d5"), 3)
  panel(290, 140, $&E$, rgb("#b07cc6"), 4)
  txt(20, 14, [addresses], px: 19)
})
