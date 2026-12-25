// 图 3.9 抗混叠滤波 + 采样保持及其频率响应
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 470 / 535, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(535, 470, wcm: 14)
  bg()
  box(175, 28, 310, 92, [anti-\naliasing], px: 22)
  box(400, 28, 530, 92, [Sample-\n& hold], px: 22)
  txt(100, 62, [e(t)], px: 22, style: "italic")
  arr(132, 64, 173, 64, lw: 0.9, scale: 0.35)
  txt(330, 50, [g(t)], px: 22, style: "italic")
  arr(312, 64, 398, 64, lw: 0.9, scale: 0.35)
  txt(565, 62, [h(t)], px: 22, style: "italic")
  arr(532, 64, 562, 64, lw: 0.9, scale: 0.35)
  // 下方频率响应
  arr(60, 390, 520, 390, lw: 0.9, scale: 0.35)
  arr(60, 390, 60, 250, lw: 0.9, scale: 0.35)
  txt(530, 398, [f], px: 20, style: "italic")
  // 理想滤波器矩形
  ln(60, 270, 240, 270, stroke: dblue, lw: 1.1, dash: (7pt, 4pt))
  ln(240, 270, 240, 390, stroke: dblue, lw: 1.1, dash: (7pt, 4pt))
  ln(240, 390, 520, 390, stroke: dblue, lw: 1.1, dash: (7pt, 4pt))
  // 实际抗混叠滤波器曲线
  let pts = ()
  for i in range(61) {
    let x = 60 + i / 60 * 460
    let y = 390 - 110 / (1 + calc.exp((x - 280) / 35))
    pts.push((x, y))
  }
  curve(pts, stroke: red, lw: 1.1)
  txt(40, 260, [Attenuation], px: 20)
  txt(90, 310, [realizable], px: 17)
  txt(300, 250, [ideal filter], px: 20)
  txt(240, 420, $f_s \/ 2$, px: 19)
  txt(470, 420, $f_s$, px: 19)
  pl(((280, 320), (240, 360)), lw: 0.7, dash: (2pt, 2pt))
})
