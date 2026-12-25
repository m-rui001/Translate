// ============================================================
// 图 12.23 森林图（高偏倚风险研究）：与 Care As Usual 比较的平均差
// 原图：ch12_ch12-0413_0_unnamed-chunk-427-1.png（1344×576）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1344
#let H = 576
#let k = kit(W, H, wcm: 12.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 12.5cm, height: 12.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let rows = (
  ([Individual], -0.89, -1.1, -0.68, "-0.89 (-1.1, -0.68)"),
  ([Group], -0.69, -0.93, -0.46, "-0.69 (-0.93, -0.46)"),
  ([Guided Self-Help], -0.72, -0.98, -0.47, "-0.72 (-0.98, -0.47)"),
  ([Telephone], -0.86, -1.2, -0.52, "-0.86 (-1.2, -0.52)"),
  ([Waitlist], 0.065, -0.17, 0.30, "0.065 (-0.17, 0.30)"),
  ([Unguided Self-Help], -0.39, -0.68, -0.098, "-0.39 (-0.68, -0.098)"),
)
#let x0 = 795
#let xs = 152

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(705, 82, [High Risk of Bias], size: 18pt, weight: "bold")
  txt(95, 142, [Compared with Care As Usual], size: 16pt, weight: "bold", anchor: "west")
  txt(1120, 96, [Mean Difference (95% CrI)], size: 16pt, anchor: "west")

  for i in range(rows.len()) {
    let (nm, est, lo, hi, t2) = rows.at(i)
    let y = 188 + i * 38.7
    txt(95, y, nm, size: 14pt, anchor: "west")
    txt(1120, y, t2, size: 14pt, anchor: "west")
    ln((x0 + lo * xs, y), (x0 + hi * xs, y), stroke: st(ink, 1.2pt))
    draw.circle(P(x0 + est * xs, y), radius: 7 * k.u, fill: white, stroke: st(ink, 1.2pt))
  }

  ln((x0, 108), (x0, 410), stroke: st(ink, 1.2pt))
  ln((570, 407), (950, 407), stroke: st(ink, 1.2pt))
  for (v, lab) in ((-1.5, "-1.5"), (0, "0"), (1, "1")) {
    ln((x0 + v * xs, 407), (x0 + v * xs, 420), stroke: st(ink, 1.2pt))
    txt(x0 + v * xs, 447, lab, size: 15pt)
  }
})
