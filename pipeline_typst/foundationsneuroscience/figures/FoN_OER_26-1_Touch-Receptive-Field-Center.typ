// ============================================================
//  图：触觉感受野中心与背柱神经元（FoN_OER_26-1_Touch-Receptive-Field-Center，1281x~700）
//  面板 A：未刺激中心 → 背柱神经元 E 基线放电；
//  面板 B：探针刺激感受野中心 → 放电率增加；图中标注感受器
//  感受野（蓝色椭圆）与背柱神经元感受野（虚线椭圆）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 700 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 感受器簇（三组彩色圆圈 A/B/C）
#let receptor-cluster(cx, cy) = {
  let cols = (rgb("#a070b8"), rgb("#70a8d8"), rgb("#8ac88a"))
  for g in range(3) {
    for k in range(4) {
      let x = cx - 45 + g * 42 + calc.rem(k, 2) * 18
      let y = cy - 12 + calc.quo(k, 2) * 22
      draw.circle(P(x, y), radius: 0.10, fill: cols.at(g), stroke: 1pt + black)
    }
  }
}
// 背柱神经元（星形蓝色）
#let dc-neuron(cx, cy) = {
  let pts = ()
  for i in range(10) {
    let rr = if calc.rem(i, 2) == 0 { 30 } else { 14 }
    let a = i * 36deg - 90deg
    pts.push(P(cx + calc.cos(a) * rr, cy + calc.sin(a) * rr))
  }
  draw.line(..pts, close: true, fill: rgb("#3f7fc8"), stroke: 1.4pt + black)
  T(P(cx, cy), [E], size: 9pt, fill: white)
}
// 放电示意框
#let fire-box(x0, y0, n) = {
  draw.rect(P(x0, y0), P(x0 + 150, y0 + 110), fill: white, stroke: 1.4pt + black)
  T(P(x0 + 75, y0 + 25), [放电率], size: 8pt)
  draw.line(P(x0 + 18, y0 + 60), P(x0 + 130, y0 + 60), stroke: 1.4pt + black)
  for i in range(n) {
    draw.line(P(x0 + 26 + i * (100 / n), y0 + 45), P(x0 + 26 + i * (100 / n), y0 + 75), stroke: 2pt + black)
  }
}
// 顶部感受野图
#let rf-top(cx, cy, probe: false) = {
  draw.circle(P(cx, cy), radius: (78 * u, 52 * u), fill: none, stroke: (paint: black, thickness: 1.4pt, dash: (3pt, 3pt)))
  draw.circle(P(cx, cy), radius: (36 * u, 24 * u), fill: rgb("#a8c8e0"), stroke: 1.4pt + black)
  if probe {
    draw.line(P(cx, cy - 10), P(cx, cy - 110), stroke: 7pt + rgb("#8a5a2a"))
    draw.circle(P(cx, cy - 8), radius: 0.10, fill: rgb("#8a5a2a"), stroke: 1pt + black)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 700), fill: white, stroke: none)

  // ---------- 面板 A ----------
  T(P(45, 55), [A], size: 13pt, weight: "bold")
  rf-top(220, 110, probe: false)
  T(P(150, 270), [受体], size: 11pt, anchor: "end")
  receptor-cluster(220, 270)
  T(P(178, 330), [A], size: 10pt)
  T(P(220, 330), [B], size: 10pt)
  T(P(262, 330), [C], size: 10pt)
  T(P(25, 255), [A], size: 0pt)
  // 三组传入纤维向下汇聚到背柱神经元
  for (dx, lab) in ((-45, "A"), (0, "B"), (45, "C")) {
    draw.bezier(P(220 + dx, 320), P(220 + dx * 0.6, 430), P(220 + dx * 0.8, 380), P(220 + dx * 0.2, 455), stroke: 1.6pt + black)
  }
  dc-neuron(235, 500)
  T(P(120, 500), [背索], size: 11pt, anchor: "end")
  T(P(120, 530), [神经元], size: 11pt, anchor: "end")
  draw.line(P(235, 530), P(235, 620), stroke: 2pt + black)
  fire-box(400, 440, 4)

  // 分隔线
  draw.line(P(640, 20), P(640, 680), stroke: 1.4pt + black)

  // ---------- 面板 B ----------
  T(P(680, 55), [B], size: 13pt, weight: "bold")
  rf-top(880, 110, probe: true)
  T(P(790, 270), [受体], size: 11pt, anchor: "end")
  receptor-cluster(880, 270)
  T(P(838, 330), [A], size: 10pt)
  T(P(880, 330), [B], size: 10pt)
  T(P(922, 330), [C], size: 10pt)
  for (dx, lab) in ((-45, "A"), (0, "B"), (45, "C")) {
    draw.bezier(P(880 + dx, 320), P(880 + dx * 0.6, 430), P(880 + dx * 0.8, 380), P(880 + dx * 0.2, 455), stroke: 1.6pt + black)
  }
  dc-neuron(895, 500)
  T(P(760, 500), [背索], size: 11pt, anchor: "end")
  T(P(760, 530), [神经元], size: 11pt, anchor: "end")
  draw.line(P(895, 530), P(895, 620), stroke: 2pt + black)
  fire-box(1060, 440, 8)

  // 右上图例
  draw.rect(P(1050, 40), P(1250, 180), fill: white, stroke: 1.4pt + black)
  draw.circle(P(1080, 80), radius: (18 * u, 11 * u), fill: rgb("#a8c8e0"), stroke: 1.2pt + black)
  T(P(1110, 70), [受体], size: 9pt, anchor: "start")
  T(P(1110, 95), [感受野], size: 9pt, anchor: "start")
  draw.circle(P(1080, 140), radius: (20 * u, 14 * u), fill: none, stroke: (paint: black, thickness: 1.2pt, dash: (2pt, 2pt)))
  draw.circle(P(1080, 140), radius: (8 * u, 6 * u), fill: rgb("#a8c8e0"), stroke: 1pt + black)
  T(P(1110, 125), [背索神经元], size: 9pt, anchor: "start")
  T(P(1110, 150), [感受野], size: 9pt, anchor: "start")
})
