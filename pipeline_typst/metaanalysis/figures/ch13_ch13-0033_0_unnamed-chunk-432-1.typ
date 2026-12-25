// ============================================================
// 图 13.1 统计图形：三个半柯西先验分布 HC(0, 0.3/0.5/1)
// 原图：ch13_ch13-0033_0_unnamed-chunk-432-1.png（960×768）
// 灰色面积由浅到深依次为尺度 0.3、0.5、1 的半柯西密度曲线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 960
#let H = 768
#let k = kit(W, H, wcm: 10.5, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 10.5cm, height: 10.5cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 映射：x 0→105, 1.5→929；y 0→687, 1.0→73
#let px(x) = 105 + x * 549.3
#let py(y) = 687 - y * 614
#let dens(x, s) = (s / calc.pi) / (x * x + s * s)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 三个半柯西分布面积（由深到浅覆盖） ----
  for (s, fillc, strokec) in ((1.0, rgb("#8f8f8f"), rgb("#4a4a4a")), (0.5, rgb("#b8b8b8"), rgb("#6b6b6b")), (0.3, rgb("#e2e2e2"), rgb("#777777"))) {
    let pts = range(0, 180).map(i => {
      let x = i * 1.5 / 179
      (px(x), py(dens(x, s)))
    })
    let poly = ((px(0), py(0)),) + pts + ((px(1.5), py(0)),)
    draw.line(..poly.map(q => P(q.at(0), q.at(1))), fill: fillc, stroke: none, close: true)
    draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: st(strokec, 0.9pt))
  }

  // ---- 坐标轴 ----
  ln((105, 20), (105, 690), stroke: st(ink, 2.2pt))
  ln((105, 687), (930, 687), stroke: st(ink, 2.2pt))
  for (x, lab) in ((0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0"), (1.5, "1.5")) {
    ln((px(x), 687), (px(x), 697), stroke: st(ink, 1.6pt))
    txt(px(x), 720, lab, size: 14pt)
  }
  for (y, lab) in ((0.00, "0.00"), (0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75"), (1.00, "1.00")) {
    ln((95, py(y)), (105, py(y)), stroke: st(ink, 1.6pt))
    txt(82, py(y), lab, size: 14pt, anchor: "east")
  }
  txt(32, 380, [$y$], size: 17pt, angle: -90deg)
  txt(520, 748, [$x$], size: 17pt)

  // ---- 标注 ----
  txt(445, 105, [$"HC"(0, 0.3)$], size: 18pt, weight: "bold")
  txt(455, 175, [$y = (frac(0.3^2, x^2 + 0.3^2)) (frac(1, pi 0.3))$], size: 16pt)
  draw.catmull(P(300, 180), P(265, 195), P(240, 212), P(228, 230), stroke: st(ink, 1.8pt))
  ln((240, 208), (224, 235), stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.5, fill: ink))

  txt(640, 295, [$"HC"(0, 0.5)$], size: 18pt, weight: "bold")
  txt(670, 362, [$y = (frac(0.5^2, x^2 + 0.5^2)) (frac(1, pi 0.5))$], size: 16pt)
  draw.catmull(P(515, 372), P(460, 400), P(415, 440), P(388, 490), stroke: st(ink, 1.8pt))
  ln((410, 448), (382, 502), stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.5, fill: ink))

  txt(845, 416, [$"HC"(0, 1)$], size: 18pt, weight: "bold")
  txt(855, 482, [$y = (frac(1, x^2 + 1)) (frac(1, pi))$], size: 16pt)
  draw.catmull(P(780, 492), P(752, 525), P(742, 560), P(745, 598), stroke: st(ink, 1.8pt))
  ln((745, 570), (746, 606), stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.5, fill: ink))
})
