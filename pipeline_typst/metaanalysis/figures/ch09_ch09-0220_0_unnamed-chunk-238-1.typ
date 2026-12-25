// ============================================================
// 图 9.5 Trim & Fill 漏斗图（左：原始研究；右：补入填补研究）
// 原图：ch09_ch09-0220_0_unnamed-chunk-238-1.png（2496×960）
// 左图灰色圆点为观测研究；右图空心方块为填补研究，横线连接配对研究。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 2496
#let H = 960
#let k = kit(W, H, wcm: 14.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let studies = (
  (0.1825, 0.1178), (0.4219, 0.1448), (0.2840, 0.1680), (0.1036, 0.1947),
  (0.3549, 0.1964), (0.6300, 0.1960), (0.5287, 0.2105), (0.7249, 0.2247),
  (0.6126, 0.2267), (0.3884, 0.2308), (0.5407, 0.2443), (0.6000, 0.2490),
  (0.4262, 0.2579), (0.7091, 0.2608), (1.4797, 0.3153), (1.2751, 0.3372),
  (0.5154, 0.3513), (1.7912, 0.3456),
)

#let panel(ox, right: false) = {
  let x0 = ox + 185
  let xs = 330
  let y0 = 146
  let ys = 1680
  let px(x) = x0 + x * xs
  let py(se) = y0 + se * ys
  // 漏斗虚线
  draw.line(P(px(0.58), 155), P(px(0.05), 700), stroke: st(ink, 0.8pt), dash: (2.5pt, 2.5pt))
  draw.line(P(px(0.58), 155), P(px(1.12), 700), stroke: st(ink, 0.8pt), dash: (2.5pt, 2.5pt))
  draw.line(P(px(0.58), 155), P(px(0.58), 700), stroke: st(ink, 0.8pt), dash: (1.2pt, 1.6pt))
  draw.line(P(px(0.42), 155), P(px(0.42), 700), stroke: st(ink, 0.8pt), dash: (1.6pt, 3.2pt))

  // 右图：填补研究（空心方块）与连线
  if right {
    for i in range(studies.len()) {
      let (g, se) = studies.at(i)
      if g >= 0.42 {
        let xm = 0.84 - g
        if xm > -0.42 {
          ln((px(xm), py(se)), (px(g), py(se)), stroke: st(rgb("#777777"), 0.7pt))
          draw.rect(P(px(xm) - 8, py(se) - 8), P(px(xm) + 8, py(se) + 8),
            fill: white, stroke: st(rgb("#333333"), 0.8pt))
        }
      }
    }
    // 无配对的填补方块（低标准误一侧）
    for (gx, se) in ((-0.35, 0.35), (-0.05, 0.12), (0.02, 0.16), (0.08, 0.19), (0.12, 0.21)) {
      draw.rect(P(px(gx) - 8, py(se) - 8), P(px(gx) + 8, py(se) + 8),
        fill: white, stroke: st(rgb("#333333"), 0.8pt))
    }
  }

  // 观测研究（灰色圆点）
  for (g, se) in studies {
    dot(px(g), py(se), 9.5, fill: rgb("#a8a8a8"), stroke: st(rgb("#222222"), 0.9pt))
  }

  // 左上方灰点与曲线
  dot(px(-0.04), py(0.03), 10, fill: rgb("#a8a8a8"), stroke: none)
  draw.catmull(P(px(-0.04), py(0.035)), P(px(0.0), py(0.10)), P(px(0.10), py(0.15)),
    P(px(0.25), py(0.22)), P(px(0.55), py(0.30)), P(px(0.90), py(0.38)),
    stroke: st(rgb("#999999"), 0.9pt))

  // 边框
  draw.rect(P(ox, 150), P(ox + 1010, 754), fill: none, stroke: st(ink, 1.0pt))
  // 刻度
  for (v, lab) in ((-0.5, "-0.5"), (0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0"), (1.5, "1.5"), (2.0, "2.0")) {
    let x = px(v)
    ln((x, 754), (x, 775), stroke: st(ink, 0.9pt))
    txt(x, 806, lab, size: 11pt)
  }
  for (se, lab) in ((0.05, "0.05"), (0.15, "0.15"), (0.25, "0.25"), (0.35, "0.35")) {
    let y = py(se)
    ln((ox - 20, y), (ox, y), stroke: st(ink, 0.9pt))
    txt(ox - 42, y, lab, size: 11pt, angle: -90deg)
  }
  txt(ox - 92, 460, [Standard Error], size: 12pt, angle: -90deg)
  txt(ox + 505, 905, [Standardised Mean Difference], size: 12pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(157)
  panel(1405, right: true)
})
