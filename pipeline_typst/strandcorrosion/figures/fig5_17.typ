// 图 5.17 数值分析示意图（弯曲梁中预应力钢绞线局部黏结—滑移模型）
#set page(width: 15cm, height: 4.92cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 4.92)

  // 梁立面（左：加载点与支座）
  let X = 0.7
  let W = 11.6
  let Y = 1.55
  let H = 1.35
  rect((X, Y), (X + W, Y + H), fill: luma(246), stroke: 0.75pt + ink)
  // 支座
  poly(((X, Y - 0.42), (X + 0.55, Y - 0.42), (X + 0.275, Y)), fill: luma(210), col: ink, th: 0.6pt, close: true)
  poly(((X + W - 0.55, Y - 0.42), (X + W, Y - 0.42), (X + W - 0.275, Y)), fill: luma(210), col: ink, th: 0.6pt, close: true)
  lbl(X + 0.28, Y - 0.62, [支座], size: 6.4pt)
  lbl(X + W - 0.28, Y - 0.62, [支座], size: 6.4pt)
  // 两点加载与分配梁
  rect((X + 2.6, Y + H + 0.42), (X + 6.0, Y + H + 0.62), fill: luma(220), stroke: 0.65pt + ink)
  arrow((X + 4.3, Y + H + 1.25), (X + 4.3, Y + H + 0.65), th: 0.85pt)
  lbl(X + 4.45, Y + H + 1.18, [$P$], size: 9pt, style: "italic")
  arrow((X + 2.95, Y + H + 0.42), (X + 2.95, Y + H + 0.02), th: 0.75pt)
  arrow((X + 5.65, Y + H + 0.42), (X + 5.65, Y + H + 0.02), th: 0.75pt)
  // 梁内钢筋（纵筋、箍筋）
  line((X + 0.08, Y + 0.18), (X + W - 0.08, Y + 0.18), stroke: 0.85pt + ink)
  line((X + 0.08, Y + H - 0.18), (X + W - 0.08, Y + H - 0.18), stroke: 0.85pt + ink)
  for i in range(16) {
    let xx = X + 0.4 + i * (W - 0.8) / 15
    line((xx, Y + 0.12), (xx, Y + H - 0.12), stroke: 0.45pt + ink)
  }
  // 钢绞线（带黏结段与无黏结段区分）
  line((X - 0.2, Y + H * 0.3), (X + 2.4, Y + H * 0.3), stroke: 1.2pt + ink)
  line((X + 2.4, Y + H * 0.3), (X + 4.6, Y + H * 0.3), stroke: 1.2pt + red)
  line((X + 4.6, Y + H * 0.3), (X + W - 0.4, Y + H * 0.3), stroke: 1.2pt + ink)
  // 锚具
  rect((X - 0.4, Y + H * 0.3 - 0.1), (X - 0.18, Y + H * 0.3 + 0.1), fill: ink, stroke: none)
  // 加载点处弯剪裂缝（红色示意）
  for xx in (X + 2.7, X + 5.5) {
    wavy((xx, Y + H * 0.3), (xx + 0.1, Y + H), amp: 0.03, n: 6, seed: 3, th: 0.65pt)
  }
  // 跨中局部放大（下方）
  rect((X + 1.4, 0.40), (X + 7.4, 1.10), fill: white, stroke: 0.5pt + ink)
  line((X + 1.5, 0.66), (X + 7.3, 0.66), stroke: 1.4pt + ink)
  for i in range(9) {
    let xx = X + 1.7 + i * 0.65
    wavy((xx, 0.66), (xx + 0.02, 0.96), amp: 0.02, n: 5, seed: i, th: 0.5pt)
  }
  lbl(X + 4.4, 1.20, [跨中局部黏结—滑移单元], size: 6.8pt)
  lbl(X + 3.5, 0.16, [梁立面（加载示意）], size: 6.8pt)
})
