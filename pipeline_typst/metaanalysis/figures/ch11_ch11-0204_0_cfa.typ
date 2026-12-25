// ============================================================
// 图 11.9 验证性因子分析路径系数图
// 原图：ch11_ch11-0204_0_cfa.png（768×576）
// Insomnia 与 Lassitude 两个因子（相关 -0.33）及 5 个指标的载荷与残差方差。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 768
#let H = 576
#let k = kit(W, H, wcm: 11.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let arr = k.arr
#let dot = k.dot

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let loop-top(cx, by) = {
  draw.line(P(cx - 14, by), P(cx - 16, by - 14), P(cx - 8, by - 24), P(cx, by - 26),
    P(cx + 8, by - 24), P(cx + 16, by - 14), P(cx + 14, by), stroke: st(ink, 1.0pt))
  ln((cx - 10, by - 3), (cx - 14, by), stroke: st(ink, 1.0pt))
  ln((cx - 17, by - 7), (cx - 14, by), stroke: st(ink, 1.0pt))
  ln((cx + 10, by - 3), (cx + 14, by), stroke: st(ink, 1.0pt))
  ln((cx + 17, by - 7), (cx + 14, by), stroke: st(ink, 1.0pt))
}
#let loop-bottom(cx, by) = {
  draw.line(P(cx - 14, by), P(cx - 16, by + 16), P(cx - 8, by + 26), P(cx, by + 28),
    P(cx + 8, by + 26), P(cx + 16, by + 16), P(cx + 14, by), stroke: st(ink, 1.0pt))
  ln((cx - 10, by + 4), (cx - 14, by), stroke: st(ink, 1.0pt))
  ln((cx - 17, by + 8), (cx - 14, by), stroke: st(ink, 1.0pt))
  ln((cx + 10, by + 4), (cx + 14, by), stroke: st(ink, 1.0pt))
  ln((cx + 17, by + 8), (cx + 14, by), stroke: st(ink, 1.0pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 因子圆 ----
  dot(303, 95, 30, fill: white, stroke: st(ink, 1.1pt))
  txt(303, 95, [Insomnia], size: 7pt)
  dot(480, 95, 30, fill: white, stroke: st(ink, 1.1pt))
  txt(480, 95, [Lassitude], size: 7pt)
  loop-top(303, 65)
  txt(303, 20, [1.00], size: 8pt)
  loop-top(480, 65)
  txt(480, 20, [1.00], size: 8pt)

  // ---- 因子相关 ----
  draw.line(P(334, 78), P(360, 70), P(390, 67), P(420, 70), P(449, 78), stroke: st(ink, 1.0pt),
    mark: (start: "stealth", end: "stealth", scale: 0.4, fill: ink))
  txt(390, 72, [-0.33], size: 8pt)

  // ---- 观测指标方框 ----
  let boxes = (
    (125, [Sleep\ Quality], [0.62]),
    (254, [Sleep\ Latency], [0.57]),
    (384, [Sleep\ Efficiency], [0.38]),
    (514, [Daytime\ Dysfunction], [0.53]),
    (646, [Hyper-\ somnia], [0.45]),
  )
  for b in boxes {
    let (cx, lab, var) = b
    draw.rect(P(cx - 35, 447), P(cx + 35, 512), fill: white, stroke: st(ink, 1.1pt))
    txt(cx, 480, lab, size: 6.6pt)
    loop-bottom(cx, 512)
    txt(cx, 560, var, size: 8pt)
  }

  // ---- 因子载荷路径 ----
  arr((303, 125), (158, 446), t: 1.0pt, scale: 0.5)
  txt(211, 290, [0.61], size: 8pt)
  arr((303, 125), (254, 446), t: 1.0pt, scale: 0.5)
  txt(286, 290, [0.66], size: 8pt)
  arr((323, 122), (385, 446), t: 1.0pt, scale: 0.5)
  txt(352, 290, [0.79], size: 8pt)
  arr((480, 125), (512, 446), t: 1.0pt, scale: 0.5)
  txt(492, 290, [0.69], size: 8pt)
  arr((480, 125), (645, 446), t: 1.0pt, scale: 0.5)
  txt(573, 290, [0.74], size: 8pt)
})
