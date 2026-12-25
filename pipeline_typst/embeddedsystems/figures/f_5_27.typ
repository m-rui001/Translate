// 图 5.27 可靠度函数 R(t)=e^(-λt) 与特征寿命 1/λ
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 241 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 241, wcm: 12)
  bg()
  arr(40, 200, 480, 200, lw: 0.9, scale: 0.35)
  arr(40, 200, 40, 30, lw: 0.9, scale: 0.35)
  txt(490, 210, $t$, px: 21, style: "italic")
  txt(30, 34, $R(t)$, px: 21, style: "italic")
  txt(14, 48, [1], px: 18)
  txt(10, 146, [~0.37], px: 18)
  // 指数衰减曲线
  let pts = ()
  for i in range(51) {
    let x = 40 + i / 50 * 400
    let v = calc.exp(-i / 50 * 4.2)
    pts.push((x, 200 - v * 150))
  }
  curve(pts, lw: 1.1)
  // 1/λ 标注
  ln(140, 200, 140, 146, lw: 0.7, dash: (3pt, 2pt))
  txt(140, 220, $1 \/ lambda$, px: 21, style: "italic")
})
