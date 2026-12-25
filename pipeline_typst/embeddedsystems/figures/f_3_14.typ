// 图 3.14 A/D 转换器体系结构与输入带宽范围
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 214 / 735, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(735, 214, wcm: 14)
  bg()
  // 对数带宽横轴
  ln(10, 130, 660, 130, lw: 1.0)
  arr(658, 130, 690, 130, lw: 1.0, scale: 0.35)
  txt(580, 150, [Input bandwidth (MHz)], px: 20)
  for (x, lab) in ((25, "0.001"), (86, "0.01"), (150, "0.1"), (215, "1"), (280, "10"), (345, "100")) {
    ln(x, 124, x, 136, lw: 0.8)
    txt(x, 156, lab, px: 17)
  }
  // 体系结构色块（梯形）
  // 逐次逼近：绿色
  pl(((120, 58), (215, 58), (185, 28), (100, 28)), close: true, fill: rgb("#3bb143"), stroke: none)
  txt(105, 70, [Successive\nApproximation], px: 17)
  // 流水线：青色
  pl(((215, 58), (360, 58), (380, 16), (235, 16)), close: true, fill: rgb("#2fb5c4"), stroke: none)
  txt(330, 42, [Pipeline], px: 17)
  // 折叠：洋红
  pl(((190, 96), (270, 96), (240, 58), (205, 58)), close: true, fill: rgb("#b0209a"), stroke: none)
  txt(228, 106, [Folding], px: 17)
  // 闪存式：黄色
  pl(((280, 112), (490, 112), (390, 58), (270, 58)), close: true, fill: rgb("#f2e21a"), stroke: none)
  txt(410, 96, [Flash], px: 17)
})
