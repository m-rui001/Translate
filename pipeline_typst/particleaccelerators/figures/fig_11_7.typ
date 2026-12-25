// =====================================================================
// 图 11.8  飞行时间对能量的二次依赖（中微子工厂 5→10 GeV μ 子环）
// 原图：fig_11_7.png（709×415 px）
// 纵轴：TOF in a cell (ps)；横轴：Total Energy (GeV)；抛物线极小在 ~7.25 GeV。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(709, 415, wcm: 12)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Serif", "Times New Roman"), size: 9pt, lang: "en")

#context canvas({
  rect(0, 0, 709, 415, fill: white, stroke: none)
  let x0 = 145
  let x1 = 708
  let y0 = 2
  let y1 = 348
  let X(e) = x0 + (e - 5) / 5 * (x1 - x0)
  let Y(t) = y1 - (t - 14825) / 14 * (y1 - y0)

  // 抛物线数据（按原图逐点量取）
  let data = (
    (5.0, 14838.7), (5.25, 14835.8), (5.5, 14833.1), (5.75, 14831.1), (6.0, 14829.3),
    (6.25, 14827.9), (6.5, 14826.9), (6.75, 14826.2), (7.0, 14825.8), (7.25, 14825.6),
    (7.5, 14825.8), (7.75, 14826.3), (8.0, 14827.0), (8.25, 14828.0), (8.5, 14829.3),
    (8.75, 14830.9), (9.0, 14832.7), (9.25, 14834.8), (9.5, 14837.1), (9.75, 14839.5),
    (10.0, 14842.0),
  )
  // 原图曲线在 5→10 GeV 上：5 GeV ~ 14838.8，10 GeV ~ 14842
  curve(data.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(rgb("#2643a8"), 1.6pt))

  // 坐标框与刻度
  rect(x0, y0, x1, y1, fill: none, stroke: 1.1pt)
  for e in (5, 6, 7, 8, 9, 10) {
    ln((X(e), y1), (X(e), y1 - 9), stroke: 1pt)
    txt(X(e), y1 + 22, str(e), size: 11pt)
  }
  for t in (14826, 14828, 14830, 14832, 14834, 14836, 14838) {
    let yy = Y(t)
    ln((x0, yy), (x0 + 8, yy), stroke: 1pt)
    txt(x0 - 10, yy, str(t), size: 10pt, anchor: "right")
  }
  // 小刻度
  for i in range(0, 50) {
    let e = 5 + i * 0.1
    if calc.fract(e * 10) == 0 {
      ln((X(e), y1), (X(e), y1 - 4), stroke: 0.6pt)
    }
  }
  txt((x0 + x1) / 2, 392, [总能量 (GeV)], size: 13pt)
  txt(26, (y0 + y1) / 2, [单元内飞行时间 (ps)], size: 12pt, angle: -90deg)
})
