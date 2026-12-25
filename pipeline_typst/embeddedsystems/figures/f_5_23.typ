// 图 5.23 风扇温差 Δθ_fan 随时间的饱和上升曲线
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 240 / 302, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(302, 240, wcm: 12)
  bg()
  arr(20, 220, 290, 220, lw: 1.1, scale: 0.4)
  arr(20, 220, 20, 20, lw: 1.1, scale: 0.4)
  txt(278, 226, $t$, px: 24, style: "italic")
  txt(32, 30, $Delta theta_("fan")$, px: 24)
  // 饱和曲线
  let pts = ()
  for i in range(41) {
    let x = 20 + i / 40 * 240
    let y = 220 - 165 * (1 - calc.exp(-i / 40 * 3.2))
    pts.push((x, y))
  }
  curve(pts, lw: 1.1)
  arr(270, 60, 280, 48, lw: 0.8, scale: 0.3)
})
