// 图 5.26 可靠度 f(x) 与累积失效分布 F(t)
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 221 / 799, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(799, 221, wcm: 14)
  bg()
  // 左图：f(x) 衰减
  arr(20, 180, 340, 180, lw: 0.8, scale: 0.3)
  arr(20, 180, 20, 20, lw: 0.8, scale: 0.3)
  txt(340, 198, $x$, px: 19, style: "italic")
  txt(26, 26, $f(x)$, px: 19, style: "italic")
  txt(8, 40, $lambda$, px: 19, style: "italic")
  let pts = ()
  for i in range(41) {
    let x = 20 + i / 40 * 300
    let y = 40 + 130 * (1 - calc.exp(-i / 40 * 3.5))
    pts.push((x, y))
  }
  curve(pts, lw: 1.0)
  // 右图：F(t) 上升
  arr(420, 180, 760, 180, lw: 0.8, scale: 0.3)
  arr(420, 180, 420, 20, lw: 0.8, scale: 0.3)
  txt(760, 198, $t$, px: 19, style: "italic")
  txt(445, 26, $F(t)$, px: 19, style: "italic")
  txt(398, 40, [1], px: 17)
  let pts2 = ()
  for i in range(41) {
    let x = 420 + i / 40 * 300
    let y = 180 - 140 * (1 - calc.exp(-i / 40 * 3.2))
    pts2.push((x, y))
  }
  curve(pts2, lw: 1.0)
})
