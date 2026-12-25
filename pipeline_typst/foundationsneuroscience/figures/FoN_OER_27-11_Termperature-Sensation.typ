// ============================================================
//  图：温度感受的离子通道（FoN_OER_27-11_Termperature-Sensation，1281x298）
//  温度色带（0–50°C）：GluK2、TRPM8、TRPV3/TRPV4、TRPV1 的
//  激活温度范围分别标注在色带上方。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 298 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 298), fill: white, stroke: none)

  // 温度色带（分段着色，从 0°C 到 50°C）
  let x0 = 90
  let x1 = 1190
  let y0 = 110
  let y1 = 138
  let cols = (
    rgb("#2030c0"), rgb("#2f7fe0"), rgb("#5ad0e8"), rgb("#e8f8f8"),
    rgb("#f8d8f0"), rgb("#e060c0"), rgb("#d02060"),
  )
  let n = cols.len()
  for i in range(n) {
    let xa = x0 + (x1 - x0) * i / n
    let xb = x0 + (x1 - x0) * (i + 1) / n
    draw.rect(P(xa, y0), P(xb, y1), fill: cols.at(i), stroke: none)
  }
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: 1.6pt + black)
  // 刻度与温度标签
  let temps = ((0, "0° C"), (8, "8° C"), (18, "18° C"), (28, "28° C"), (43, "43° C"), (50, "50° C"))
  for (t, lab) in temps {
    let x = x0 + (x1 - x0) * t / 50
    draw.line(P(x, y0 - 4), P(x, y1 + 4), stroke: 1.6pt + black)
    T(P(x, y1 + 26), lab, size: 11pt)
  }
  T(P(640, 220), [近似温度], size: 14pt)

  // 通道激活范围（上方线段 + 标签）
  // GluK2：约 0–22°C
  draw.line(P(200, 78), P(520, 78), stroke: 2.4pt + black)
  draw.line(P(200, 70), P(200, 86), stroke: 1.6pt + black)
  draw.line(P(520, 70), P(520, 86), stroke: 1.6pt + black)
  draw.line(..(P(185, 78), P(205, 70), P(205, 86)), close: true, fill: black, stroke: none)
  T(P(360, 55), [GluK2], size: 11pt)
  // TRPM8：约 10–28°C
  draw.line(P(400, 78), P(720, 78), stroke: 2.4pt + black)
  draw.line(P(400, 70), P(400, 86), stroke: 1.6pt + black)
  draw.line(P(720, 70), P(720, 86), stroke: 1.6pt + black)
  T(P(560, 55), [TRPM8], size: 11pt)
  // TRPV3/TRPV4：约 30–43°C
  draw.line(P(720, 78), P(1000, 78), stroke: 2.4pt + black)
  draw.line(P(720, 70), P(720, 86), stroke: 1.6pt + black)
  draw.line(P(1000, 70), P(1000, 86), stroke: 1.6pt + black)
  T(P(860, 55), [TRPV3 / TRPV4], size: 11pt)
  // TRPV1：约 43–52°C
  draw.line(P(1000, 78), P(1200, 78), stroke: 2.4pt + black)
  draw.line(P(1000, 70), P(1000, 86), stroke: 1.6pt + black)
  draw.line(P(1200, 70), P(1200, 86), stroke: 1.6pt + black)
  draw.line(..(P(1215, 78), P(1195, 70), P(1195, 86)), close: true, fill: black, stroke: none)
  T(P(1100, 55), [TRPV1], size: 11pt)
})
