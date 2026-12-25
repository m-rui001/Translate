// 图 3.11 逐次逼近型 A/D 转换器框图
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 318 / 638, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(638, 318, wcm: 14)
  bg()
  // 比较器三角
  pl(((15, 22), (15, 72), (62, 47)), close: true, fill: white, stroke: ink, lw: 0.9)
  txt(16, 40, [+], px: 17)
  txt(16, 58, [−], px: 17)
  // 控制逻辑 + SAR
  rect(100, 18, 404, 94, fill: white, stroke: ink, lw: 0.9)
  ln(100, 50, 404, 50, lw: 0.8)
  txt(250, 34, [control logic], px: 21)
  txt(250, 72, [successive approximation register], px: 20)
  // D/A 转换
  rect(100, 128, 404, 170, fill: white, stroke: ink, lw: 0.9)
  txt(250, 149, [D/A-conversion], px: 22)
  // 输出数字
  txt(470, 74, [digital output], px: 21)
  txt(470, 102, $w(t)$, px: 22, style: "italic")
  for i in range(5) {
    arr(404, 58 + i * 6, 470, 58 + i * 10, lw: 0.7, scale: 0.25)
  }
  // 反馈 V-
  txt(70, 190, $V^-$, px: 22, style: "italic")
  arr(62, 47, 98, 47, lw: 0.8, scale: 0.3)
  pl(((62, 190), (62, 250), (62, 250)), lw: 0.9)
  arr(62, 190, 98, 190, lw: 0.8, scale: 0.3)
  ln(62, 190, 62, 250, lw: 0.9)
  pl(((62, 250), (62, 235), (62, 235)), lw: 0.9)
  // 下方输入 V
  txt(300, 214, [V], px: 24, style: "italic")
  arr(300, 232, 300, 198, lw: 0.9, scale: 0.35)
  // DAC 到比较器
  pl(((100, 149), (62, 149), (62, 47)), lw: 0.9)
  // 控制信号到 DAC
  arr(180, 94, 180, 126, lw: 0.8, scale: 0.3)
  arr(300, 94, 300, 126, lw: 0.8, scale: 0.3)
})
