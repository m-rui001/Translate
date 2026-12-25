// =====================================================================
// 图 8.6 —— 连续时间与离散时间观测器增益 l^CT / l^DT 之比随 k_ESO·ω_CL·T_s 的变化
// 原图：figures/fig8.6.png（1182×657）
// 蓝色实线（深→浅）：N=2 的 l1、l2、l3；绿色虚线：N=1 的 l1、l2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1182
#let kit = kit(1182, 657, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 657 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let caxis = rgb("#333333")
#let cgrid = rgb("#9a9a9a")
#let cgrid2 = rgb("#c8c8c8")
#let cdark = rgb("#1f4e9c")
#let cmid = rgb("#3370b8")
#let clight = rgb("#7fb3d9")
#let cgdark = rgb("#2e8b3a")
#let cglight = rgb("#7cc47c")

#let X(e) = 58 + (e + 3) * 357.0
#let Y(v) = 565 - (v - 1) * 175.0

#context canvas({
  draw.rect(P(0, 0), P(W, 657), fill: white, stroke: none)

  // 网格
  for v in (1, 1.5, 2, 2.5, 3, 3.5, 4) {
    ln((58, Y(v)), (1128, Y(v)), stroke: st(cgrid2, 0.8pt))
  }
  for e in range(-3, 1) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let ee = e + calc.log(m, base: 10)
      if ee <= 0.0001 {
        let xg = X(ee)
        ln((xg, 35), (xg, 565), stroke: st(if m == 1 { cgrid } else { cgrid2 }, if m == 1 { 0.9pt } else { 0.7pt }))
      }
    }
  }
  ln((58, 15), (58, 565), stroke: st(caxis, 0.9pt))
  ln((58, 565), (1128, 565), stroke: st(caxis, 0.9pt))
  for e in range(-3, 1) {
    draw.content(P(X(e), 590), text(size: 10pt, fill: ink)[10#super[#e]])
  }
  let ylabs = ("1", "1.5", "2", "2.5", "3", "3.5", "4")
  for k in range(7) {
    let yy = Y(1 + 0.5 * k)
    ln((58, yy), (49, yy), stroke: st(caxis, 0.9pt))
    draw.content(P(45, yy + 1), anchor: "east", text(size: 10pt, fill: ink, ylabs.at(k)))
  }
  txt(600, 630, [$k_("ESO") dot ω_("CL") dot T_("S")$], size: 11pt)

  // 曲线: (color, a, p)
  let cs = (
    (cdark, 2.15, 1.77),
    (cmid, 2.50, 1.90),
    (clight, 2.95, 2.07),
  )
  for (col, a, p) in cs {
    let pts = ()
    for m in range(0, 121) {
      let e = -3 + m * 3 / 120
      let uu = calc.pow(10, e)
      let v = 1 + a * calc.pow(uu, p)
      if v <= 4.05 { pts.push((X(e), Y(calc.min(v, 4.05)))) }
    }
    pl(pts, stroke: st(col, 2.2pt))
  }
  // 绿色虚线（N=1）
  for (col, a, p) in ((cgdark, 1.45, 2.54), (cglight, 1.28, 2.35)) {
    let pts = ()
    for m in range(0, 121) {
      let e = -3 + m * 3 / 120
      let uu = calc.pow(10, e)
      let v = 1 + a * calc.pow(uu, p)
      if v <= 4.05 { pts.push((X(e), Y(calc.min(v, 4.05)))) }
    }
    pl(pts, stroke: st(col, 2.2pt, dash: (5pt, 3.5pt)))
  }

  // 图例（左上）
  let rows = (
    (cdark, none, [$N = 2: T_("S") dot l_1^"CT" slash l_1^"DT"$]),
    (cmid, none, [$N = 2: T_("S") dot l_2^"CT" slash l_2^"DT"$]),
    (clight, none, [$N = 2: T_("S") dot l_3^"CT" slash l_3^"DT"$]),
    (cgdark, (5pt, 3.5pt), [$N = 1: T_("S") dot l_1^"CT" slash l_1^"DT"$]),
    (cglight, (5pt, 3.5pt), [$N = 1: T_("S") dot l_2^"CT" slash l_2^"DT"$]),
  )
  for (k, r) in rows.enumerate() {
    let yy = 45 + k * 55
    ln((118, yy), (212, yy), stroke: st(r.at(0), 2.2pt, dash: r.at(1)))
    draw.content(P(228, yy), anchor: "west", text(size: 11pt, fill: ink, r.at(2)))
  }
})
