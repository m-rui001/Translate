// 图 3.8 抗混叠滤波器的频率响应（实际与理想低通）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 270 / 434, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(434, 270, wcm: 14)
  bg()
  // 上方方框：anti-aliasing
  box(20, 28, 190, 100, [anti-\naliasing], px: 24)
  txt(6, 64, [e(t)], px: 22, style: "italic", anchor: "west")
  arr(0, 78, 18, 78, lw: 0.9, scale: 0.35)
  txt(220, 60, [g(t)], px: 22, style: "italic")
  arr(190, 78, 218, 78, lw: 0.9, scale: 0.35)
  // 下方频率响应坐标
  arr(20, 230, 410, 230, lw: 0.9, scale: 0.35)
  arr(20, 230, 20, 145, lw: 0.9, scale: 0.35)
  txt(412, 238, [f], px: 20, style: "italic")
  // 理想低通：蓝色虚线矩形
  ln(20, 168, 210, 168, stroke: rgb("#2b6cb0"), lw: 1.2, dash: (7pt, 4pt))
  ln(210, 168, 210, 230, stroke: rgb("#2b6cb0"), lw: 1.2, dash: (7pt, 4pt))
  ln(210, 230, 410, 230, stroke: rgb("#2b6cb0"), lw: 1.2, dash: (7pt, 4pt))
  // 实际滤波器：红色平滑下降曲线
  let pts = ()
  for i in range(61) {
    let x = 20 + i / 60 * 360
    let y = 230 - 58 / (1 + calc.exp((x - 230) / 26))
    pts.push((x, y))
  }
  curve(pts, stroke: rgb("#d62728"), lw: 1.1)
  // 坐标标注
  txt(210, 250, $f_s \/ 2$, px: 19)
  txt(340, 250, $f_s$, px: 19)
  txt(360, 155, [ideal filter], px: 20)
  pl(((330, 172), (255, 178)), lw: 0.7, dash: (2pt, 2pt))
  txt(30, 165, [Attenuation], px: 22)
  txt(120, 205, [realizable], px: 18)
})
