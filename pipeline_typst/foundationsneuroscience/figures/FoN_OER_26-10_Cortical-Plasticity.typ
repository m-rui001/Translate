// ============================================================
//  图：躯体感觉皮层的可塑性（FoN_OER_26-10_Cortical-Plasticity，1281x~620）
//  A：正常手（五指）在躯体感觉皮层上的代表区（5,4,3,2,1）；
//  B：截去第 3 指后，皮层代表区重组（3 区消失，4/2 区扩大）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 620 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 皮层条带（A：5 个区；B：4 个区）
#let cortex-strip(cx, cy, labels: ("5", "4", "3", "2", "1")) = {
  let cols = (rgb("#c04fb0"), rgb("#8a9a4a"), rgb("#3f8fd0"), rgb("#9a8a7a"), rgb("#f2c94c"))
  let n = labels.len()
  let w = 80
  for i in range(n) {
    let x = cx + i * w
    draw.line(..(P(x, cy + 20), P(x + 10, cy - 20), P(x + w - 10, cy - 30), P(x + w, cy + 10), P(x + w - 8, cy + 55), P(x + 15, cy + 60)), close: true, fill: cols.at(i), stroke: 1.8pt + black)
    T(P(x + w / 2, cy + 18), labels.at(i), size: 11pt, weight: "bold")
  }
}
// 手掌 + 手指：fingers 为 True/False 数组（拇指 1 在最右）
#let hand(cx, cy, fingers: (true, true, true, true, true)) = {
  let cols = (rgb("#c04fb0"), rgb("#8a9a4a"), rgb("#3f8fd0"), rgb("#9a8a7a"), rgb("#f2c94c"))
  // 手掌
  draw.line(..(P(cx - 65, cy + 30), P(cx - 70, cy + 150), P(cx - 50, cy + 230), P(cx + 40, cy + 240), P(cx + 80, cy + 200), P(cx + 90, cy + 90), P(cx + 60, cy + 30)), close: true, fill: white, stroke: 2pt + black)
  // 四指（从右到左：2,3,4,5；拇指为 1）
  let xs = (cx + 45, cx + 18, cx - 10, cx - 38)
  let heights = (95, 125, 120, 90)
  let labels = ("2", "3", "4", "5")
  for i in range(4) {
    let fi = 3 - i
    if fingers.at(fi) {
      let x = xs.at(i)
      let h = heights.at(i)
      draw.rect(P(x - 13, cy + 30 - h), P(x + 13, cy + 40), radius: 0.25, fill: cols.at(fi), stroke: 1.8pt + black)
      T(P(x, cy - 15), labels.at(i), size: 10pt, weight: "bold")
    }
  }
  // 拇指（黄色，斜向右下）
  if fingers.at(4) {
    draw.bezier(P(cx + 60, cy + 80), P(cx + 140, cy + 150), P(cx + 100, cy + 100), P(cx + 135, cy + 130), stroke: 24pt + rgb("#f2c94c"))
    draw.bezier(P(cx + 60, cy + 80), P(cx + 140, cy + 150), P(cx + 100, cy + 100), P(cx + 135, cy + 130), stroke: 1.6pt + black)
    T(P(cx + 115, cy + 165), [1], size: 10pt, weight: "bold")
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 620), fill: white, stroke: none)

  // ---------- A ----------
  T(P(45, 55), [A], size: 13pt, weight: "bold")
  T(P(120, 160), [躯体感觉], size: 10.5pt, anchor: "end")
  T(P(120, 190), [皮层], size: 10.5pt, anchor: "end")
  cortex-strip(170, 130, labels: ("5", "4", "3", "2", "1"))
  hand(190, 290, fingers: (true, true, true, true, true))

  // 分隔线
  draw.line(P(640, 20), P(640, 600), stroke: 1.4pt + black)

  // ---------- B ----------
  T(P(680, 55), [B], size: 13pt, weight: "bold")
  cortex-strip(750, 130, labels: ("5", "4", "2", "1"))
  hand(790, 290, fingers: (true, true, false, true, true))
})
