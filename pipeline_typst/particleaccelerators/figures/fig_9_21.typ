// 图 9.18  左：2.5 GeV 电子在 20 cm 长偶极子中发射的 Eσ(τ)、Eπ(t) 电脉冲形状；右：其频谱
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 4.64cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#let W = 326
#let H = 112
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ======== 左图：时域脉冲 ========
  let x0 = 22
  let x1 = 158
  let y0 = 8
  let y1 = 104
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.6pt), fill: none)
  let yc = 62
  draw.line(P(x0, yc), P(x1, yc), stroke: (paint: black, thickness: 0.5pt, dash: "dash-dotted"))
  draw.content(P(x0 + 4, y0 + 14), anchor: "west", text(6pt)[E (任意单位)])
  // 刻度（x: 2..10 ×10^?；y: -0.1..0.2）
  for (k, lab) in ((0, [2]), (1, [4]), (2, [6]), (3, [8]), (4, [10])) {
    let x = 32 + k * 27
    draw.line(P(x, y1), P(x, y1 - 3), stroke: 0.4pt)
    draw.content(P(x, y1 + 7), anchor: "center", text(5.5pt)[#lab])
  }
  draw.content(P(118, y1 + 7), anchor: "center", text(5.5pt)[E−?])
  for (v, lab) in ((0.2, [0.2]), (0.1, [0.1]), (-0.1, [-0.1])) {
    let y = yc - v * 180
    draw.line(P(x0, y), P(x0 + 4, y), stroke: 0.4pt)
    draw.content(P(x0 - 3, y), anchor: "east", text(5.5pt)[#lab])
  }
  // 虚线脉冲（窄主峰）
  let d1 = ((26, 0.0), (44, 0.01), (62, 0.05), (78, 0.125), (90, 0.20), (96, 0.22), (102, 0.20),
    (112, 0.10), (124, 0.06), (140, 0.02), (156, 0.0))
  draw.line(..d1.map(p => P(p.at(0), yc - p.at(1) * 180)), stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  // 实线脉冲（较宽，带负谷）
  let s1 = ((26, 0.0), (44, 0.005), (60, 0.02), (74, 0.045), (86, 0.075), (92, 0.085), (98, 0.07),
    (104, 0.01), (108, -0.03), (112, -0.06), (118, -0.085), (128, -0.06), (140, -0.04), (156, 0.0))
  draw.line(..s1.map(p => P(p.at(0), yc - p.at(1) * 180)), stroke: (paint: black, thickness: 0.6pt))
  // 顶部小标注 t 与箭头
  draw.content(P(88, 18), anchor: "center", text(5.5pt)[t])
  draw.content(P(90, 32), anchor: "center", text(6pt)[↗])
  // ======== 右图：频谱（对数纵轴） ========
  let rx0 = 186
  let rx1 = 322
  let ry0 = 8
  let ry1 = 104
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.6pt), fill: none)
  for (k, lab) in ((0, [0.0]), (1, [0.2]), (2, [0.4]), (3, [0.6])) {
    let x = rx0 + 16 + k * 39
    draw.line(P(x, ry1), P(x, ry1 - 3), stroke: 0.4pt)
    draw.content(P(x, ry1 + 7), anchor: "center", text(5.5pt)[#lab])
  }
  for (k, lab) in ((0, [1]), (1, [0.1]), (2, [0.01]), (3, [0.001])) {
    let y = ry0 + 10 + k * 28
    draw.line(P(rx0, y), P(rx0 + 4, y), stroke: 0.4pt)
    draw.content(P(rx0 - 3, y), anchor: "east", text(5.5pt)[#lab])
  }
  // 两条谱曲线（上：Eσ 大峰；下：Eπ 单峰较缓）
  let sp1 = ((rx0 + 14, 92), (rx0 + 24, 60), (rx0 + 34, 14), (rx0 + 42, 6), (rx0 + 50, 22), (rx0 + 62, 52),
    (rx0 + 76, 72), (rx0 + 96, 86), (rx0 + 116, 94), (rx0 + 132, 101))
  draw.line(..sp1.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  let sp2 = ((rx0 + 14, 88), (rx0 + 24, 52), (rx0 + 32, 40), (rx0 + 40, 44), (rx0 + 52, 58), (rx0 + 68, 78),
    (rx0 + 90, 90), (rx0 + 112, 98), (rx0 + 132, 101))
  draw.line(..sp2.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 0.6pt))
})
