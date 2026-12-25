// ============================================================
// 图 12.21 森林图：各干预措施与 Care As Usual 比较的平均差（95% CrI）
// 原图：ch12_ch12-0368_0_unnamed-chunk-413-1.png（1344×576）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1400
#let H = 560
#let k = kit(W, H, wcm: 12.5)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 12.5cm, height: 12.5cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let rows = (
  ([个体], -0.72, -0.88, -0.56, "-0.72 (-0.88, -0.56)"),
  ([团体], -0.48, -0.66, -0.30, "-0.48 (-0.66, -0.30)"),
  ([引导式自助], -0.52, -0.73, -0.32, "-0.52 (-0.73, -0.32)"),
  ([电话], -0.69, -1.0, -0.37, "-0.69 (-1.0, -0.37)"),
  ([等候名单], 0.26, 0.078, 0.45, "0.26 (0.078, 0.45)"),
  ([非引导式自助], -0.17, -0.41, 0.073, "-0.17 (-0.41, 0.073)"),
)
#let x0 = 860
#let xs = 190

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  txt(60, 56, [与常规照护比较], size: 11.5pt, weight: "bold", anchor: "west")
  txt(1000, 56, [均数差（95% CrI）], size: 11.5pt, weight: "bold", anchor: "west")

  for i in range(rows.len()) {
    let (nm, est, lo, hi, t2) = rows.at(i)
    let y = 140 + i * 40
    txt(70, y, nm, size: 9.5pt, anchor: "west")
    txt(1000, y, t2, size: 9.5pt, anchor: "west")
    ln((x0 + lo * xs, y), (x0 + hi * xs, y), stroke: st(ink, 1.2pt))
    draw.circle(P(x0 + est * xs, y), radius: 7 * k.u, fill: white, stroke: st(ink, 1.2pt))
  }

  ln((x0, 90), (x0, 400), stroke: st(ink, 1.2pt))
  ln((575, 400), (955, 400), stroke: st(ink, 1.2pt))
  for (v, lab) in ((-1.5, "-1.5"), (0, "0"), (0.5, "0.5")) {
    ln((x0 + v * xs, 400), (x0 + v * xs, 413), stroke: st(ink, 1.2pt))
    txt(x0 + v * xs, 440, lab, size: 10pt)
  }
})
