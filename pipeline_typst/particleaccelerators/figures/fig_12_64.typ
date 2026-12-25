// =====================================================================
// 图 12.72  时间-能量相空间中的最佳椭圆形状与位置（四种发射度
//            ε_l = 0.1、0.5、1、2 π eV·s），以实现 μ 子收集通道末端最大接受度
// 原图：fig_12_64.png（213×140 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 140, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 140, fill: white, stroke: none)
  let x0 = 28
  let x1 = 206
  let y0 = 10
  let y1 = 124
  let TX(t) = x0 + (t - 10) / 30 * (x1 - x0)
  let EY(e) = y1 - (e - 120) / 220 * (y1 - y0)
  let ell(t0, e0, a, b, col) = {
    let pts = ()
    for i in range(0, 49) {
      let ang = i / 48 * 2 * calc.pi
      let dt = a * calc.cos(ang)
      let de = b * calc.sin(ang) + 5.5 * dt
      pts.push((TX(t0 + dt), EY(e0 + de)))
    }
    curve(pts, stroke: st(col, 0.9pt), close: true)
  }
  ell(26, 230, 6, 48, rgb("#1f4fa8"))
  ell(26, 230, 10, 78, rgb("#2a8a3a"))
  ell(26, 230, 14, 105, rgb("#c07a10"))
  ell(26, 230, 18, 132, rgb("#8a3a8a"))
  ln((TX(26), y0 + 4), (TX(26), y1 - 4), stroke: st(ink, 0.4pt, dash: "dashed"))
  ln((x0 + 4, EY(230)), (x1 - 4, EY(230)), stroke: st(ink, 0.4pt, dash: "dashed"))
  txt(TX(37), EY(130), [0.1], size: 4.5pt)
  txt(TX(37), EY(178), [0.5], size: 4.5pt)
  txt(TX(37), EY(238), [1], size: 4.5pt)
  txt(TX(37), EY(305), [2], size: 4.5pt)
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (t, l) in ((10, [10]), (20, [20]), (30, [30]), (40, [40])) {
    ln((TX(t), y1), (TX(t), y1 - 4), stroke: 0.5pt)
    txt(TX(t), y1 + 9, l, size: 5pt)
  }
  for (e, l) in ((150, [150]), (250, [250]), (350, [350])) {
    ln((x0, EY(e)), (x0 + 4, EY(e)), stroke: 0.5pt)
    txt(x0 - 3, EY(e), l, size: 5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 138, [tμ (ns)], size: 5.5pt)
  txt(8, 66, [Eμ (MeV)], size: 5pt, angle: -90deg)
})
