// ============================================================
// 图 12.24 森林图（低偏倚风险研究）：与 Care As Usual 比较的平均差
// 原图：ch12_ch12-0414_0_unnamed-chunk-428-1.png（1344×576）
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
  ([Individual], -0.56, -0.76, -0.35, "-0.56 (-0.76, -0.35)"),
  ([Group], -0.36, -0.56, -0.17, "-0.36 (-0.56, -0.17)"),
  ([Guided Self-Help], -0.40, -0.62, -0.17, "-0.40 (-0.62, -0.17)"),
  ([Telephone], -0.53, -0.87, -0.20, "-0.53 (-0.87, -0.20)"),
  ([Waitlist], 0.40, 0.19, 0.61, "0.40 (0.19, 0.61)"),
  ([Unguided Self-Help], -0.060, -0.31, 0.19, "-0.060 (-0.31, 0.19)"),
)
#let x0 = 795
#let xs = 152

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(705, 82, [Low Risk of Bias], size: 18pt, weight: "bold")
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
