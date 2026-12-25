// ============================================================
// 图 9.3（d）Egger 回归线（Asymmetry）
// 原图：ch09_ch09-0086_3_eggers-4_sep.png（1152×960）
// 精度与标准化效应量的散点及回归线，截距 β̂₀ = 2.85。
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

#let liney(x) = 487 + (x - 185) * (670 - 487) / (1042 - 185)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(575, 80, [Regression Line (Asymmetry)], size: 17pt, weight: "bold")

  // ---- 网格 ----
  for x in (185, 303, 410, 520, 625, 735, 845, 955) { ln((x, 130), (x, 780), stroke: st(gridc, 0.8pt)) }
  for y in (135, 245, 378, 512, 648, 780) { ln((140, y), (1052, y), stroke: st(gridc, 0.8pt)) }

  // ---- 回归线 ----
  ln((185, 487), (1042, 670), stroke: st(ink, 3.0pt))

  // ---- 点云（主要集中在精度 2.2–5.2、z 1.0–3.2） ----
  for i in range(0, 78) {
    let x = 2.2 + 3.4 * calc.pow(rnd(i + 1, 1), 0.9)
    let y = 1.1 + 2.2 * calc.pow(rnd(i + 1, 2), 1.1)
    if calc.abs(y - (2.85 - 0.10 * (x - 2.5))) > 0.25 {
      dot(185 + x * 107, 780 - y * 67.5, 5.4, fill: rgb("#b0b0b0"), stroke: st(rgb("#222222"), 0.9pt))
    }
  }
  // 左侧偏高的点（精度 2.0–3.1，z 3.0–5.3）
  for (x, y) in ((2.2, 3.4), (2.25, 4.0), (2.3, 3.8), (2.35, 4.6), (2.4, 4.7), (2.32, 3.7), (2.45, 3.8), (2.55, 3.95), (2.7, 4.6), (2.85, 4.5), (2.9, 5.25), (3.1, 3.9), (3.2, 3.2), (3.5, 3.4), (4.15, 3.2), (4.35, 3.1), (4.95, 3.2), (5.15, 3.2), (6.75, 2.9), (8.35, 1.6), (5.05, 1.25), (3.3, 1.0), (3.7, 0.85), (4.5, 1.1)) {
    dot(185 + x * 107, 780 - y * 67.5, 5.4, fill: rgb("#b0b0b0"), stroke: st(rgb("#222222"), 0.9pt))
  }

  // ---- β̂₀ 标注与弯曲箭头 ----
  draw.catmull(P(188, 487), P(165, 590), P(172, 660), P(200, 705), P(235, 720),
    stroke: st(ink, 1.4pt), dash: (5pt, 5pt))
  ln((220, 710), (242, 722), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(245, 725, [$hat(beta)_0 = 2.85$], size: 24pt, anchor: "west")

  // ---- 边框与刻度 ----
  draw.rect(P(140, 130), P(1075, 780), fill: none, stroke: st(ink, 1.0pt))
  for (x, lab) in ((185, "0.0"), (410, "2.5"), (625, "5.0"), (845, "7.5")) {
    ln((x, 780), (x, 797), stroke: st(ink, 1.0pt))
    txt(x, 838, lab, size: 13pt)
  }
  for (y, lab) in ((780, "0"), (648, "2"), (512, "4"), (378, "6")) {
    ln((122, y), (140, y), stroke: st(ink, 1.0pt))
    txt(104, y, lab, size: 12pt)
  }
  txt(48, 460, [Scaled Effect Size (z)], size: 14pt, angle: -90deg)
  txt(610, 885, [Inverse Standard Error (Precision)], size: 14pt)
})
