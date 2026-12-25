// =====================================================================
// 图 12.38  61 条近轴光线 Y(X) 与 Z(X) 通过 QF-QD 系统的投影轨迹
//            垂直条 = 四极位置与近轴像平面
// 原图：fig_12_37.png（327×113 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(327, 113, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.6pt, lang: "en")

#let panel(y0, y1, label) = {
  let x0 = 18
  let x1 = 324
  let cy = (y0 + y1) / 2
  rect(x0, y0, x1, y1, fill: none, stroke: 0.5pt)
  ln((x0, cy), (x1, cy), stroke: st(ink, 0.4pt, dash: "dashed"))
  // 四极垂直条（QF 与 QD）与像平面
  for (xx, hh) in ((230, 28), (262, 32), (304, 22)) {
    rect(xx, cy - hh, xx + 5, cy + hh, fill: rgb("#555555"), stroke: none)
  }
  // 61 条近轴光线（用不同斜率的有界光束）
  for i in range(0, 61) {
    let a = (i - 30) / 30
    let pts = ()
    for j in range(0, 25) {
      let t = j / 24
      let xx = x0 + 5 + t * (x1 - x0 - 10)
      let yy = cy + a * 8 * (1 - 0.3 * t) + (if t > 0.72 { a * 6 * (t - 0.72) / 0.28 } else { 0 })
      pts.push((xx, yy))
    }
    curve(pts, stroke: st(if calc.even(i) { rgb("#c03020") } else { rgb("#2a4ac0") }, 0.25pt))
  }
  txt(x0 + 2, y0 + 7, label, size: 5pt, anchor: "left")
}
#context canvas({
  rect(0, 0, 327, 113, fill: white, stroke: none)
  panel(6, 52, [Y(X)])
  panel(60, 106, [Z(X)])
  txt(160, 6, [], size: 4pt)
  ln((18, 110), (90, 110), stroke: 0.5pt)
  txt(20, 113, [X (cm)], size: 4.2pt, anchor: "left")
})
