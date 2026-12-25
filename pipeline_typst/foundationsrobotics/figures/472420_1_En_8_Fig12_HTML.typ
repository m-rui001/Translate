// 图 8.12  滚转、俯仰和偏航（Roll / Pitch / Yaw）
// 原图 591×549
#import "_kit.typ": *
#fig(591, 549, wcm: 9, h => {
  let (P, txt, ln, pl, curve, arr, arc) = (h.P, h.txt, h.ln, h.pl, h.curve, h.arr, h.arc)
  let axis = rgb("#4a86c8")
  let orange = rgb("#f5a623")
  let dark = rgb("#1f4e79")
  // 中央飞行器平板（青色轮廓菱形）
  let plate = ((196, 188), (346, 182), (456, 286), (336, 350), (198, 300))
  pl(plate, fill: rgb("#f2f8fb"), stroke: st(rgb("#35a8c8"), 4pt), close: true)
  // 三条机身轴线
  ln((0, 92), (156, 180), stroke: st(axis, 2.2pt))
  ln((132, 300), (252, 210), stroke: st(axis, 2.2pt))
  ln((366, 130), (566, 228), stroke: st(axis, 2.2pt))
  ln((352, 350), (520, 420), stroke: st(axis, 2.2pt))
  // 竖直轴（上、下）
  ln((318, 60), (318, 160), stroke: st(axis, 2.2pt))
  ln((318, 360), (318, 506), stroke: st(axis, 2.2pt))
  // 箭头端点
  arr((22, 108), (0, 94), col: axis, t: 2.2pt, scale: 0.55)
  arr((150, 306), (128, 312), col: axis, t: 2.2pt, scale: 0.55)
  arr((568, 230), (566, 226), col: axis, t: 2.2pt, scale: 0.55)
  arr((322, 76), (318, 48), col: axis, t: 2.2pt, scale: 0.55)
  // Roll 弧（左上，橙色粗弧）
  arc(140, 105, 78, -150, -40, stroke: st(orange, 9pt))
  pl(((140, 172), (180, 176), (162, 208)), fill: orange, stroke: none, close: true)
  // Pitch 弧（左下）
  arc(130, 388, 68, -150, -35, stroke: st(orange, 9pt))
  pl(((148, 442), (184, 438), (172, 470)), fill: orange, stroke: none, close: true)
  // Yaw 弧（底部水平弧）
  arc(318, 438, 62, 20, 130, stroke: st(orange, 9pt))
  pl(((350, 482), (322, 500), (318, 470)), fill: orange, stroke: none, close: true)
  // 文字
  txt(122, 22, [横滚], size: 17pt, weight: "bold", fill: dark)
  txt(120, 522, [俯仰], size: 17pt, weight: "bold", fill: dark)
  txt(448, 390, [偏航], size: 17pt, weight: "bold", fill: dark)
})
