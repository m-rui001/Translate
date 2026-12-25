// 图 3.51 权电阻网络 DAC 与运算放大器积分电路
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 241 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 241, wcm: 14)
  bg()
  // 数字输入 x3..x0 与权电阻（从上到下）
  let rows = (
    (38, "x3", "R", 0),
    (88, "x2", "R*2", 1),
    (138, "x1", "R*4", 2),
    (188, "x0", "R*8", 3),
  )
  for r in rows {
    let (y, lab, res, k) = r
    txt(40, y - 8, lab, px: 21, style: "italic")
    // 输入线与电阻
    ln(6, y, 146, y, lw: 0.8)
    rect(146, y - 8, 214, y + 8, fill: white, stroke: ink, lw: 0.8)
    txt(180, y, res, px: 17)
    ln(214, y, 252, y, lw: 0.8)
    pl(((252, y), (252, 80)), lw: 0.8)
  }
  txt(80, 190, [LSB], px: 20)
  txt(16, 106, [MSB], px: 19)
  // 参考电压 Vref 支路
  txt(20, 150, [V], px: 22, style: "italic")
  txt(34, 154, [ref], px: 16, style: "italic")
  ln(42, 150, 42, 128, lw: 0.8)
  // 电流汇流到运放反相端
  ln(252, 46, 252, 208, lw: 0.9)
  txt(238, 100, $I$, px: 22, style: "italic")
  arr(252, 112, 300, 112, lw: 0.9, scale: 0.35)
  txt(268, 96, $I'$, px: 22, style: "italic")
  // 运放三角形
  pl(((300, 76), (300, 162), (382, 119)), close: true, fill: white, stroke: ink, lw: 0.9)
  txt(318, 104, [−], px: 22)
  txt(318, 138, [+], px: 22)
  txt(286, 184, [Operational], px: 18)
  txt(310, 206, [Amplifier], px: 18)
  // 反馈电阻 R1 与电容
  rect(312, 26, 360, 46, fill: white, stroke: ink, lw: 0.8)
  txt(336, 36, $R_1$, px: 16)
  pl(((300, 106), (300, 36), (312, 36)), lw: 0.8)
  pl(((360, 36), (376, 36), (376, 119)), lw: 0.8)
  ln(300, 146, 376, 146, lw: 0.8)
  ln(376, 146, 376, 119, lw: 0.8)
  // 输出 y
  arr(382, 119, 492, 119, lw: 0.9, scale: 0.35)
  txt(504, 132, [y], px: 22, style: "italic")
  // 接地
  ln(60, 208, 110, 208, lw: 0.8)
  ln(75, 208, 75, 190, lw: 0.8)
  ln(75, 190, 92, 190, lw: 0.8)
  ln(92, 190, 92, 208, lw: 0.8)
})
