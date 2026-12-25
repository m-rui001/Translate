// ============================================================
//  图：触觉侧抑制（FoN_OER_26-3_Touch-Lateral-Inhibition，1281x~650）
//  刺激中心感受器 B：抑制性中间神经元抑制 D 与 F，
//  使 E 保持强放电而 D/F 放电减少；右侧示真实刺激强度与
//  感知刺激强度的对比。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 650 / 1281 * 1cm, margin: 0pt)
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
#let rcol = (rgb("#a070b8"), rgb("#3f7fc8"), rgb("#4a9a5a"))
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 650), fill: white, stroke: none)

  // 左上图例
  draw.rect(P(40, 40), P(280, 190), fill: white, stroke: 1.4pt + black)
  draw.circle(P(75, 85), radius: (18 * u, 11 * u), fill: rgb("#a8c8e0"), stroke: 1.2pt + black)
  T(P(110, 72), [受体], size: 9pt, anchor: "start")
  T(P(110, 98), [感受野], size: 9pt, anchor: "start")
  draw.circle(P(75, 145), radius: (20 * u, 14 * u), fill: none, stroke: (paint: black, thickness: 1.2pt, dash: (2pt, 2pt)))
  draw.circle(P(75, 145), radius: (8 * u, 6 * u), fill: rgb("#a8c8e0"), stroke: 1pt + black)
  T(P(110, 130), [背索神经元], size: 9pt, anchor: "start")
  T(P(110, 156), [感受野], size: 9pt, anchor: "start")

  // 顶部感受野 + 探针
  draw.circle(P(600, 120), radius: (78 * u, 52 * u), fill: none, stroke: (paint: black, thickness: 1.4pt, dash: (3pt, 3pt)))
  draw.circle(P(600, 120), radius: (36 * u, 24 * u), fill: rgb("#a8c8e0"), stroke: 1.4pt + black)
  draw.line(P(600, 112), P(600, 15), stroke: 7pt + rgb("#8a5a2a"))
  draw.circle(P(600, 110), radius: 0.10, fill: rgb("#8a5a2a"), stroke: 1pt + black)

  // 感受器簇
  T(P(520, 290), [受体], size: 11pt, anchor: "end")
  receptor-cluster(560, 290)
  T(P(518, 350), [A], size: 10pt)
  T(P(560, 350), [B], size: 10pt)
  T(P(602, 350), [C], size: 10pt)
  // 抑制性中间神经元（红色，位于 B 下方两侧）
  draw.circle(P(540, 380), radius: 0.08, fill: rgb("#d63a3a"), stroke: 1pt + black)
  draw.circle(P(580, 380), radius: 0.08, fill: rgb("#d63a3a"), stroke: 1pt + black)
  // 三组神经元 D/E/F
  for i in range(3) {
    let cx = 520 + i * 50
    draw.bezier(P(560 + (i - 1) * 45, 340), P(cx, 430), P(cx, 390), P(cx, 450), stroke: 1.6pt + black)
    dc-neuron(cx, 480, rcol.at(i), ("D", "E", "F").at(i))
    draw.line(P(cx, 510), P(cx, 630), stroke: 2pt + black)
  }
  T(P(360, 465), [背索], size: 11pt, anchor: "end")
  T(P(360, 495), [神经元], size: 11pt, anchor: "end")
  // 抑制连接（红色虚线箭头指向 D 与 F）
  ARR(P(540, 392), P(525, 445), stroke: 1.4pt + DRED, scale: 0.4)
  ARR(P(580, 392), P(620, 445), stroke: 1.4pt + DRED, scale: 0.4)

  // 放电率框
  draw.rect(P(700, 360), P(870, 520), fill: white, stroke: 1.4pt + black)
  T(P(785, 385), [放电率], size: 8pt)
  let counts = (2, 7, 2)
  for i in range(3) {
    let yy = 425 + i * 32
    T(P(722, yy), ("D", "E", "F").at(i), size: 8pt)
    draw.line(P(740, yy), P(845, yy), stroke: 1.2pt + black)
    for k in range(counts.at(i)) {
      draw.line(P(748 + k * (88 / counts.at(i)), yy - 10), P(748 + k * (88 / counts.at(i)), yy + 10), stroke: 1.6pt + black)
    }
  }

  // 右侧：真实刺激强度 vs 感知刺激强度
  T(P(1050, 170), [实际], size: 11pt)
  T(P(1050, 200), [刺激强度], size: 11pt)
  draw.line(P(980, 300), P(980, 220), P(1180, 220), stroke: 1.6pt + black)
  draw.bezier(P(1030, 300), P(1070, 230), P(1045, 250), P(1060, 230), stroke: 2pt + black)
  draw.bezier(P(1070, 230), P(1110, 300), P(1085, 230), P(1100, 260), stroke: 2pt + black)
  T(P(1050, 400), [感知], size: 11pt)
  T(P(1050, 430), [刺激强度], size: 11pt)
  draw.line(P(980, 560), P(980, 480), P(1180, 480), stroke: 1.6pt + black)
  draw.bezier(P(1030, 560), P(1070, 485), P(1045, 505), P(1060, 485), stroke: 2pt + black)
  draw.bezier(P(1070, 485), P(1090, 560), P(1080, 500), P(1085, 530), stroke: 2pt + black)
  draw.bezier(P(1090, 560), P(1105, 550), P(1095, 555), P(1100, 552), stroke: 2pt + black)
  draw.bezier(P(1105, 550), P(1115, 485), P(1110, 520), P(1115, 500), stroke: 2pt + black)
  draw.bezier(P(1115, 485), P(1150, 560), P(1135, 485), P(1145, 520), stroke: 2pt + black)
})
