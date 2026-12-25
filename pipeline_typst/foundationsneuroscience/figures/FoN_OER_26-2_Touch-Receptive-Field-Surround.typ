// ============================================================
//  图：触觉感受野周边与抑制性中间神经元（FoN_OER_26-2_Touch-Receptive-Field-Surround，1281x~700）
//  A：刺激中心感受野 B → D/E/F 三个背柱神经元均强放电；
//  B：刺激周边 B 并激活抑制性中间神经元 → E 放电减弱。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 700 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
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
#let dc-neuron(cx, cy, col, lab) = {
  let pts = ()
  for i in range(10) {
    let rr = if calc.rem(i, 2) == 0 { 28 } else { 13 }
    let a = i * 36deg - 90deg
    pts.push(P(cx + calc.cos(a) * rr, cy + calc.sin(a) * rr))
  }
  draw.line(..pts, close: true, fill: col, stroke: 1.4pt + black)
  T(P(cx, cy), lab, size: 9pt, fill: white)
}
#let fire-box(x0, y0, counts: (5, 5, 5)) = {
  draw.rect(P(x0, y0), P(x0 + 150, y0 + 140), fill: white, stroke: 1.4pt + black)
  T(P(x0 + 75, y0 + 24), [放电率], size: 8pt)
  for i in range(3) {
    let yy = y0 + 58 + i * 30
    T(P(x0 + 18, yy), ("D", "E", "F").at(i), size: 8pt)
    draw.line(P(x0 + 32, yy), P(x0 + 132, yy), stroke: 1.2pt + black)
    for k in range(counts.at(i)) {
      draw.line(P(x0 + 38 + k * (88 / counts.at(i)), yy - 10), P(x0 + 38 + k * (88 / counts.at(i)), yy + 10), stroke: 1.6pt + black)
    }
  }
}
#let rf(cx, cy, off-center: 0) = {
  draw.circle(P(cx, cy), radius: (78 * u, 52 * u), fill: none, stroke: (paint: black, thickness: 1.4pt, dash: (3pt, 3pt)))
  draw.circle(P(cx + off-center, cy), radius: (36 * u, 24 * u), fill: rgb("#a8c8e0"), stroke: 1.4pt + black)
}
#let rcol = (rgb("#a070b8"), rgb("#3f7fc8"), rgb("#4a9a5a"))
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 700), fill: white, stroke: none)

  // ---------- 面板 A ----------
  T(P(25, 55), [A], size: 13pt, weight: "bold")
  rf(200, 110)
  T(P(150, 270), [受体], size: 11pt, anchor: "end")
  receptor-cluster(200, 270)
  T(P(158, 330), [A], size: 10pt)
  T(P(200, 330), [B], size: 10pt)
  T(P(242, 330), [C], size: 10pt)
  for i in range(3) {
    let cx = 160 + i * 50
    draw.bezier(P(200 + (i - 1) * 45, 320), P(cx, 430), P(cx, 380), P(cx, 450), stroke: 1.6pt + black)
    dc-neuron(cx, 480, rcol.at(i), ("D", "E", "F").at(i))
    draw.line(P(cx, 510), P(cx, 640), stroke: 2pt + black)
  }
  T(P(25, 465), [背索], size: 11pt, anchor: "start")
  T(P(25, 495), [神经元], size: 11pt, anchor: "start")
  fire-box(330, 380, counts: (5, 5, 5))

  // 分隔线
  draw.line(P(560, 20), P(560, 680), stroke: 1.4pt + black)

  // ---------- 面板 B ----------
  T(P(590, 55), [B], size: 13pt, weight: "bold")
  rf(770, 110, off-center: 30)
  draw.line(P(800, 100), P(800, 10), stroke: 7pt + rgb("#8a5a2a"))
  draw.circle(P(800, 102), radius: 0.10, fill: rgb("#8a5a2a"), stroke: 1pt + black)
  T(P(690, 270), [受体], size: 11pt, anchor: "end")
  receptor-cluster(770, 270)
  T(P(728, 330), [A], size: 10pt)
  T(P(770, 330), [B], size: 10pt)
  T(P(812, 330), [C], size: 10pt)
  // 抑制性中间神经元（红色小圆）
  draw.circle(P(795, 340), radius: 0.08, fill: rgb("#d63a3a"), stroke: 1pt + black)
  T(P(650, 400), [抑制性], size: 11pt, anchor: "start")
  T(P(650, 430), [中间神经元], size: 11pt, anchor: "start")
  ARR(P(740, 400), P(790, 350), stroke: 0.9pt + black, scale: 0.4)
  for i in range(3) {
    let cx = 730 + i * 50
    draw.bezier(P(770 + (i - 1) * 45, 320), P(cx, 430), P(cx, 380), P(cx, 450), stroke: 1.6pt + black)
    dc-neuron(cx, 480, rcol.at(i), ("D", "E", "F").at(i))
    draw.line(P(cx, 510), P(cx, 640), stroke: 2pt + black)
  }
  T(P(590, 465), [背索], size: 11pt, anchor: "start")
  T(P(590, 495), [神经元], size: 11pt, anchor: "start")
  fire-box(900, 380, counts: (5, 2, 4))

  // 右上图例
  draw.rect(P(880, 40), P(1100, 190), fill: white, stroke: 1.4pt + black)
  draw.circle(P(915, 85), radius: (18 * u, 11 * u), fill: rgb("#a8c8e0"), stroke: 1.2pt + black)
  T(P(950, 72), [受体], size: 9pt, anchor: "start")
  T(P(950, 98), [感受野], size: 9pt, anchor: "start")
  draw.circle(P(915, 145), radius: (20 * u, 14 * u), fill: none, stroke: (paint: black, thickness: 1.2pt, dash: (2pt, 2pt)))
  draw.circle(P(915, 145), radius: (8 * u, 6 * u), fill: rgb("#a8c8e0"), stroke: 1pt + black)
  T(P(950, 130), [背索神经元], size: 9pt, anchor: "start")
  T(P(950, 156), [感受野], size: 9pt, anchor: "start")
})
