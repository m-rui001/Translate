// =====================================================================
// 图 12.55  s=40 m 处 μ 子纵向相空间 g(tμ, Eμ)|s（MC）及沿轴投影密度；
//            右侧细弧为幸存的 π 介子束
// 原图：fig_12_54.png（213×142 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 142, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.3pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 142, fill: white, stroke: none)
  let x0 = 26
  let x1 = 154
  let y0 = 10
  let y1 = 126
  let TX(t) = x0 + (t - 15) / 25 * (x1 - x0)
  let EY(e) = y1 - (e - 120) / 220 * (y1 - y0)
  // 密度云（旋转椭圆，颜色由蓝到红）
  for i in range(0, 700) {
    let a = i * 2.399963
    let r = calc.sqrt((i + 0.5) / 700)
    let dt = 5.5 * r * calc.cos(a)
    let de = 55 * r * calc.sin(a) + 7 * dt
    let t = 30 + dt
    let e = 235 + de
    let col = if r < 0.25 { rgb("#d02020") } else if r < 0.5 { rgb("#f0a020") } else if r < 0.75 { rgb("#3ab070") } else { rgb("#3a4ad0") }
    circle(TX(t), EY(e), 0.9, fill: col, stroke: none)
  }
  // 上方/右侧投影（沿轴密度）
  curve(((TX(24), y0 + 2), (TX(28), y0 + 8), (TX(31), y0 + 10), (TX(34), y0 + 5), (TX(38), y0 + 2)), stroke: st(ink, 0.7pt))
  curve(((x1 + 4, EY(180)), (x1 + 12, EY(220)), (x1 + 16, EY(250)), (x1 + 12, EY(280)), (x1 + 4, EY(310))), stroke: st(ink, 0.7pt))
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (t, l) in ((15, [15]), (25, [25]), (35, [35])) {
    ln((TX(t), y1), (TX(t), y1 - 4), stroke: 0.5pt)
    txt(TX(t), y1 + 9, l, size: 5pt)
  }
  for (e, l) in ((150, [150]), (250, [250]), (350, [350])) {
    ln((x0, EY(e)), (x0 + 4, EY(e)), stroke: 0.5pt)
    txt(x0 - 3, EY(e), l, size: 5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 139, [tμ (ns)], size: 5.5pt)
  txt(8, 68, [Eμ (MeV)], size: 5.2pt, angle: -90deg)
  // 右侧 π 弧
  txt(x1 + 30, 20, [π], size: 6pt)
})
