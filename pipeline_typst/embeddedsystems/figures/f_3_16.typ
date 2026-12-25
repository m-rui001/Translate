// 图 3.16 两种功率曲线 P1(t) 与 P0(t) 的能量对比
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 558 / 590, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(590, 558, wcm: 14)
  bg()
  // 坐标系
  arr(60, 360, 560, 360, lw: 0.9, scale: 0.35)
  arr(60, 360, 60, 40, lw: 0.9, scale: 0.35)
  txt(285, 24, [more power; less energy?], px: 22)
  // P0(t) 灰色面积（较低平滑曲线）
  let p0 = ()
  for i in range(61) {
    let x = 70 + i / 60 * 430
    let y = 300 - 40 * calc.sin(i / 60 * PI) - i * 0.12
    p0.push((x, y))
  }
  let area = ((72, 360), ..p0, (500, 360))
  pl(area, close: true, fill: rgb("#d9d9d9"), stroke: none)
  pl(p0, stroke: rgb("#444444"), lw: 0.9)
  txt(200, 325, $P_0(t)$, px: 21, style: "italic")
  // P1(t) 红色曲线（略高，脉冲状）
  let p1 = ()
  for i in range(61) {
    let x = 70 + i / 60 * 430
    let y = 278 - 46 * calc.sin(i / 60 * PI) - i * 0.1 + 6 * calc.sin(i * 1.7)
    p1.push((x, y))
  }
  pl(p1, stroke: red, lw: 1.0)
  txt(180, 240, $P_1(t)$, px: 21, style: "italic")
  // t0 / t1 标记
  ln(490, 350, 490, 368, lw: 0.8)
  txt(510, 376, $t_0$, px: 21, style: "italic")
  txt(472, 376, $t_1$, px: 21, style: "italic")
  txt(500, 300, $E_1$, px: 21, style: "italic")
  txt(540, 320, $E_0$, px: 21, style: "italic")
  // 公式
  txt(160, 470, $E_1 = integral_0^(t_1) P_1 (t) dif t$, px: 26)
})
