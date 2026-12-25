// =====================================================================
// 图 12.18  FODO 末端（s=30 m）时间-能量相空间与四个导纳的匹配椭圆
//            ε_l = 0.1、0.5、1、2 π eV·s
// 原图：fig_12_17.png（213×140 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 140, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 140, fill: white, stroke: none)
  let x0 = 26
  let x1 = 208
  let y0 = 10
  let y1 = 124
  let TX(t) = x0 + (t - 8) / 36 * (x1 - x0)
  let EY(e) = y1 - (e - 100) / 260 * (y1 - y0)

  // 束流散点（时间-能量相关带）
  for i in range(0, 150) {
    let a = i * 2.399963
    let r = calc.sqrt((i + 0.5) / 150)
    let t = 26 + 8 * r * calc.cos(a)
    let e = 225 + 70 * r * calc.sin(a) + 4.5 * (t - 26)
    circle(TX(t), EY(e), 1.0, fill: rgb("#c03020"), stroke: none)
  }
  // 四个匹配椭圆
  let ell(t0, e0, a, b, col) = {
    let pts = ()
    for i in range(0, 49) {
      let ang = i / 48 * 2 * calc.pi
      let dt = a * calc.cos(ang)
      let de = b * calc.sin(ang) + 4.5 * dt
      pts.push((TX(t0 + dt), EY(e0 + de)))
    }
    curve(pts, stroke: st(col, 0.8pt), close: true)
  }
  ell(26, 225, 5.5, 42, rgb("#1f4fa8"))
  ell(26, 225, 9.5, 74, rgb("#2a8a3a"))
  ell(26, 225, 13.5, 105, rgb("#c07a10"))
  ell(26, 225, 17.5, 135, rgb("#8a3a8a"))
  txt(TX(37), EY(103), [0.1], size: 4.2pt)
  txt(TX(38), EY(160), [0.5], size: 4.2pt)
  txt(TX(39), EY(228), [1], size: 4.2pt)
  txt(TX(39), EY(300), [2], size: 4.2pt)

  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (t, l) in ((10, [10]), (20, [20]), (30, [30]), (40, [40])) {
    ln((TX(t), y1), (TX(t), y1 - 4), stroke: 0.5pt)
    txt(TX(t), y1 + 9, l, size: 5pt)
  }
  for (e, l) in ((100, [100]), (200, [200]), (300, [300])) {
    ln((x0, EY(e)), (x0 + 4, EY(e)), stroke: 0.5pt)
    txt(x0 - 3, EY(e), l, size: 5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 138, [tμ (ns)], size: 5.5pt)
  txt(8, 68, [Eμ (MeV)], size: 5pt, angle: -90deg)
  txt(x0 + 2, y0 + 8, [s = 30 m], size: 4.5pt, anchor: "left")
})
