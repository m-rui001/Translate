// 图 3.67 —— 各群体对的相对交叉合并率随时间变化（阶梯曲线，k years）
// 原图 733×557
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 733
#let H = 557
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#222222")
  let ox = 95
  let oy = 460
  let pw = 590
  let ph = 400
  rect(ox, oy - ph, ox + pw, oy, stroke: st(o, 1pt))
  let tx(t) = ox + (calc.log(t, base: 10) - 1) / 1.1 * pw
  let ty(v) = oy - v * ph
  for (t, lab) in ((10, "10"), (20, "20"), (30, "30"), (40, "40"), (50, "50"), (70, "70"), (100, "100")) {
    let x = tx(t)
    ln((x, oy), (x, oy + 5), stroke: st(o, 0.8pt))
    txt(x, oy + 18, lab, size: 9pt)
  }
  for (v, lab) in ((0.0, "0.00"), (0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75"), (1.0, "1.00")) {
    let y = ty(v)
    ln((ox, y), (ox - 5, y), stroke: st(o, 0.8pt))
    txt(ox - 8, y, lab, size: 9pt, anchor: "east")
    ln((ox, y), (ox + pw, y), stroke: st(rgb("#cccccc"), 0.6pt, dash: "dashed"))
  }
  txt(30, oy - ph / 2, "相对交叉合并率", size: 11pt, angle: 90deg)
  txt(ox + pw / 2, oy + 42, "Time (k years)", size: 11pt)
  // 阶梯曲线绘制：分段 (t0, t1, 值)
  let steps(segs, col, lw) = {
    for (t0, t1, v) in segs {
      ln((tx(t0), ty(v)), (tx(t1), ty(v)), stroke: st(col, lw))
    }
  }
  // 淡色背景曲线（10-100）
  let pale = rgb("#e8d8c0")
  let paleg = rgb("#d8e8d0")
  steps(((10, 13, 0.04), (13, 17, 0.10), (17, 22, 0.15), (22, 32, 0.18), (32, 40, 0.62), (40, 50, 0.72), (50, 70, 0.66), (70, 100, 0.42)), pale, 0.8pt)
  steps(((10, 15, 0.0), (15, 22, 0.05), (22, 30, 0.08), (30, 42, 0.15), (42, 60, 0.20), (60, 80, 0.30), (80, 100, 0.60)), rgb("#c8d8c0"), 0.8pt)
  // 主曲线
  // 深蓝：Karìtiana, Pima
  steps(((10, 12.5, 0.20), (12.5, 14, 0.20), (14, 17.5, 0.60), (17.5, 19.5, 0.60), (19.5, 20, 0.83), (20, 21.5, 0.83), (21.5, 22, 0.95), (22, 25, 0.95), (25, 30, 0.99), (30, 100, 1.0)), rgb("#1f5a9a"), 1.6pt)
  // 浅蓝：Druze, Sardinian
  steps(((10, 11, 0.06), (11, 13, 0.18), (13, 14, 0.50), (14, 15.5, 0.50), (15.5, 19, 0.58), (19, 20, 0.82), (20, 22, 0.82), (22, 26, 0.96), (26, 40, 0.99), (40, 45, 1.0), (45, 60, 0.99), (60, 100, 0.90)), rgb("#5aa0d0"), 1.6pt)
  // 绿：Han, Sardinian 与 Han, PapuanHighlands
  steps(((10, 12.5, 0.02), (12.5, 18, 0.08), (18, 21, 0.26), (21, 25, 0.55), (25, 27, 0.55), (27, 37, 0.46), (37, 45, 0.80), (45, 55, 0.88), (55, 60, 0.88), (60, 70, 0.98), (70, 100, 0.98)), rgb("#2a9a3a"), 1.6pt)
  steps(((10, 14, 0.01), (14, 20, 0.08), (20, 26, 0.31), (26, 33, 0.46), (33, 38, 0.74), (38, 42, 0.92), (42, 48, 0.92), (48, 52, 0.98), (52, 100, 0.98)), rgb("#8ac87a"), 1.4pt)
  // 红：Han, Karitiana（极晚分开）
  steps(((10, 20, 0.015), (20, 26, 0.04), (26, 28, 0.10), (28, 29, 0.35), (29, 32, 0.35), (32, 34, 0.52), (34, 38, 0.62), (38, 45, 0.80), (45, 47, 0.80), (47, 50, 0.98), (50, 58, 0.99), (58, 60, 0.94), (60, 100, 0.94)), rgb("#c02020"), 1.6pt)
  // 橙：Han, Yakut / Karitiana, Yakut
  steps(((10, 22, 0.0), (22, 27, 0.02), (27, 30, 0.12), (30, 35, 0.30), (35, 38, 0.36), (38, 42, 0.58), (42, 43, 0.82), (43, 55, 0.82), (55, 65, 0.87), (65, 100, 0.87)), rgb("#e8a040"), 1.6pt)
  // 曲线标签
  txt(170, 175, "Karitiana、Yakut、Han、Papuan", size: 8pt, fill: rgb("#8ac87a"))
  txt(160, 145, "Druze、Sardinian", size: 9pt, fill: rgb("#5aa0d0"))
  txt(330, 130, "Han、Sardinian", size: 9pt, fill: rgb("#2a9a3a"))
  txt(90, 120, "Karitiana、Pima", size: 9pt, fill: rgb("#1f5a9a"))
  txt(240, 113, "Han、Yakut", size: 9pt, fill: rgb("#e8a040"))
  txt(330, 155, "Han、Karitiana", size: 9pt, fill: rgb("#c02020"))
  // 底部文字
  txt(2, 510, "如上所示，模拟数据中的交叉合并率随距离升高。", size: 12pt, anchor: "west")
})
