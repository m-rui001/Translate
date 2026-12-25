// 图 3.58 理想低通与实际可实现的抗混叠滤波器响应
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 248 / 448, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(448, 248, wcm: 12)
  bg()
  // 坐标轴
  arr(40, 170, 430, 170, lw: 1.0, scale: 0.35)
  arr(50, 170, 50, 20, lw: 1.0, scale: 0.35)
  txt(434, 188, $f$, px: 22, style: "italic")
  txt(64, 24, [Attenuation], px: 21)
  // 理想滤波器：蓝色虚线矩形
  ln(50, 86, 230, 86, stroke: rgb("#2b4fa8"), lw: 1.3, dash: (6pt, 4pt))
  ln(230, 86, 230, 170, stroke: rgb("#2b4fa8"), lw: 1.3, dash: (6pt, 4pt))
  ln(230, 170, 420, 170, stroke: rgb("#2b4fa8"), lw: 1.3, dash: (6pt, 4pt))
  // 可实现滤波器：红色虚线平滑过渡
  let pts = ()
  for i in range(71) {
    let x = 50 + i / 70 * 370
    let y = 170 - 84 / (1 + calc.exp((x - 230) / 22))
    pts.push((x, y))
  }
  curve(pts, stroke: red, lw: 1.2)
  // 标注
  txt(290, 62, [ideal filter], px: 20)
  pl(((290, 74), (235, 86)), lw: 0.7, dash: (2pt, 2pt))
  txt(110, 130, [realizable], px: 20)
  txt(100, 154, [filter], px: 20)
  arr(130, 154, 200, 144, lw: 0.7, scale: 0.3)
  txt(222, 204, $f_s \/ 2$, px: 21, style: "italic")
  ln(230, 170, 230, 190, lw: 0.8, dash: (3pt, 2pt))
  txt(350, 204, $f_s$, px: 21, style: "italic")
  ln(356, 170, 356, 190, lw: 0.8, dash: (3pt, 2pt))
})
