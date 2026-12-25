// =====================================================================
// 图 12.53  μ 子动量密度 g_{pμ|pπ}(pμ)，pπ=100、300、500 MeV/c
//            蒙特卡罗模拟结果
// 原图：fig_12_52.png（256×159 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(256, 159, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 256, 159, fill: white, stroke: none)
  let x0 = 30
  let x1 = 248
  let y0 = 12
  let y1 = 134
  let X(p) = x0 + p / 520 * (x1 - x0)
  let Y(v) = y1 - v / 1.05 * (y1 - y0)
  for (j, ppi) in ((0, 100), (1, 300), (2, 500)) {
    let pts = ()
    for i in range(0, 31) {
      let p = i / 30 * 500
      let peak = 0.48 * ppi
      let val = if p <= ppi { (0.9 - 0.1 * j) * calc.exp(-((p - peak) * (p - peak)) / (2 * (0.22 * ppi) * (0.22 * ppi))) } else { 0.0 }
      pts.push((X(p), Y(val)))
    }
    curve(pts, stroke: st(if j == 0 { rgb("#c02020") } else { ink }, 0.9pt))
    // 直方图标记
    for i in range(2, 30).filter(v => calc.rem(v, 3) == 0) {
      let p = i / 30 * 500
      let peak = 0.48 * ppi
      let val = if p <= ppi { (0.86 - 0.1 * j) * calc.exp(-((p - peak) * (p - peak)) / (2 * (0.22 * ppi) * (0.22 * ppi))) } else { 0.0 }
      circle(X(p), Y(val), 1.8, fill: if j == 0 { rgb("#c02020") } else { rgb("#222222") }, stroke: none)
    }
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (p, l) in ((0, [0]), (100, [100]), (200, [200]), (300, [300]), (400, [400]), (500, [500])) {
    ln((X(p), y1), (X(p), y1 - 4), stroke: 0.5pt)
    txt(X(p), y1 + 9, l, size: 5pt)
  }
  txt((x0 + x1) / 2, 154, [pμ (MeV/c)], size: 5.8pt)
  txt(8, 73, [g(pμ|pπ)], size: 5pt, angle: -90deg)
  txt(x0 + 4, y0 + 10, [100], size: 5pt, anchor: "left")
  txt(x0 + 4, y0 + 24, [300], size: 5pt, anchor: "left")
  txt(x0 + 4, y0 + 38, [500], size: 5pt, anchor: "left")
})
