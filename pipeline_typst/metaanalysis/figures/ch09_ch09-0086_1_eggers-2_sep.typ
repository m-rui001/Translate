// ============================================================
// 图 9.3（b）Egger 回归线（No Asymmetry）
// 原图：ch09_ch09-0086_1_eggers-2_sep.png（1152×960）
// 精度（1/SE）与标准化效应量 z 的散点及线性回归线，β̂₀ = 0.21。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gridc

#let W = 1152
#let H = 960
#let k = kit(W, H, wcm: 11.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let rnd(i, s) = calc.abs(calc.fract(calc.sin(i * 12.9898 + s * 78.233) * 43758.5453))
#let gauss4(i, s) = rnd(i, s) + rnd(i + 17, s + 3) + rnd(i + 41, s + 7) + rnd(i + 73, s + 11) - 2

// 回归线：x=190→y=783，x=1040→y=162
#let liney(x) = 783 - (x - 190) * 0.731

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(575, 80, [Regression Line (No Asymmetry)], size: 17pt, weight: "bold")

  // ---- 网格 ----
  for x in (190, 330, 450, 580, 710, 840, 970) { ln((x, 120), (x, 780), stroke: st(gridc, 0.8pt)) }
  for y in (120, 233, 340, 452, 565, 675, 785) { ln((175, y), (1045, y), stroke: st(gridc, 0.8pt)) }

  // ---- 回归线 ----
  ln((190, 783), (1040, 162), stroke: st(ink, 3.0pt))

  // ---- 散点（围绕回归线） ----
  for i in range(0, 88) {
    let x = 200 + 830 * calc.pow(rnd(i + 1, 1), 1.35)
    let noise = (2 + 0.07 * (x - 190)) * gauss4(i + 1, 2) * 0.7
    let y = liney(x) + noise
    if x > 196 and y > 165 and y < 780 {
      dot(x, y, 5.6, fill: rgb("#b0b0b0"), stroke: st(rgb("#222222"), 0.9pt))
    }
  }

  // ---- β̂₀ 标注与弯曲虚线箭头 ----
  draw.catmull(P(220, 778), P(255, 700), P(265, 600), P(255, 480), P(240, 415),
    stroke: st(ink, 1.4pt), dash: (5pt, 5pt))
  ln((246, 430), (236, 405), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(225, 400, [$hat(beta)_0 = 0.21$], size: 24pt, anchor: "west")

  // ---- 边框与刻度 ----
  draw.rect(P(152, 120), P(1072, 785), fill: none, stroke: st(ink, 1.0pt))
  for (x, lab) in ((190, "0"), (450, "30"), (710, "60"), (970, "90")) {
    ln((x, 785), (x, 802), stroke: st(ink, 1.0pt))
    txt(x, 840, lab, size: 13pt)
  }
  for (y, lab) in ((785, "0"), (565, "20"), (340, "40")) {
    ln((135, y), (152, y), stroke: st(ink, 1.0pt))
    txt(116, y, lab, size: 12pt, angle: -90deg)
  }
  txt(48, 450, [Scaled Effect Size (z)], size: 14pt, angle: -90deg)
  txt(610, 885, [Inverse Standard Error (Precision)], size: 14pt)
})
