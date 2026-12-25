// =====================================================================
// 图 12.17  FODO 通道末端（s=30 m）水平相空间 (x, x') 与匹配椭圆
//            椭圆发射度 εx/π = 0.01、0.02、0.04
// 原图：fig_12_16.png（213×139 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 139, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 139, fill: white, stroke: none)
  let x0 = 24
  let x1 = 208
  let y0 = 10
  let y1 = 124
  let CX(x) = (x0 + x1) / 2 + x / 0.12 * (x1 - x0) / 2
  let CY(xp) = (y0 + y1) / 2 - xp / 0.14 * (y1 - y0) / 2

  // 散点云（沿斜带分布的 π+μ 束）
  for i in range(0, 160) {
    let a = i * 2.399963
    let r = calc.sqrt((i + 0.5) / 160)
    let x = 0.085 * r * calc.cos(a)
    let xp = -0.10 * r * calc.sin(a) * 0.7 + 0.55 * x + 0.01 * r
    circle(CX(x), CY(xp), 1.0, fill: rgb("#c03020"), stroke: none)
  }
  // 三个匹配椭圆（不同发射度）
  let ell(r, col) = {
    let pts = ()
    for i in range(0, 49) {
      let a = i / 48 * 2 * calc.pi
      let x = 0.03 * r * calc.cos(a) * 0.9
      let xp = 0.075 * r * calc.sin(a) + 0.55 * x
      pts.push((CX(x), CY(xp)))
    }
    curve(pts, stroke: st(col, 0.8pt), close: true)
    txt(CX(0.037 * r), CY(0.065 * r), [], size: 4pt)
  }
  ell(0.55, rgb("#1f4fa8"))
  ell(0.8, rgb("#2a8a3a"))
  ell(1.05, rgb("#8a3a8a"))
  txt(CX(0.085), CY(0.03), [0.01], size: 4.2pt)
  txt(CX(0.10), CY(-0.015), [0.02], size: 4.2pt)
  txt(CX(0.115), CY(-0.06), [0.04], size: 4.2pt)

  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (x, l) in ((-0.1, [-0.1]), (0.0, [0.0]), (0.1, [0.1])) {
    ln((CX(x), y1), (CX(x), y1 - 4), stroke: 0.5pt)
    txt(CX(x), y1 + 9, l, size: 5pt)
  }
  for (xp, l) in ((-0.1, [-0.1]), (0.0, [0.0]), (0.1, [0.1])) {
    ln((x0, CY(xp)), (x0 + 4, CY(xp)), stroke: 0.5pt)
    txt(x0 - 3, CY(xp), l, size: 5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 137, [x (m)], size: 5.5pt)
  txt(6, 68, [x' (rad)], size: 5pt, angle: -90deg)
  txt(x0 + 2, y0 + 8, [s = 30 m], size: 4.5pt, anchor: "left")
})
