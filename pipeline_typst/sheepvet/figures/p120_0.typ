// =====================================================================
// p120_0 —— 不同精粗比（concentrate/roughage ratio）下瘤胃 VFA 摩尔百分比与 pH
// 原图：p120_0.jpg（840×525）
// 内容：横轴 CONCENTRATE/ROUAGE RATIO 0–100（原图拼写 ROUAGE），
//       纵轴 ACID (MOLAR %) 0–80；四条折线：
//       acetic（蓝菱形）、propionic（橙方块）、butyric（黑三角）、lactic（红方块）；
//       顶部三组 A/P/B 比例标注，底部一行 pH 数值（6.9→5.0）。
// 说明：数据点按原图坐标量取（x 每 20 约 122px，y 每 10 约 47.7px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 840
#let H = 525
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-acetic = rgb("#2f8fc0")
#let c-prop = rgb("#d08020")
#let c-buty = rgb("#111111")
#let c-lact = rgb("#c00000")

// 像素换算：x 轴 0 在 x=145，每 20 比例约 122px；y 轴 0 在 y=399，每 1% 约 4.77px
#let X(v) = 145 + v * 6.1
#let Y(v) = 399 - v * 4.77

#let xs = (0, 20, 40, 60, 80, 100)
#let acetic = (71, 65, 60, 52, 39, 32)
#let propionic = (20, 24, 29, 32, 39, 15.5)
#let butyric = (9, 10.5, 10.5, 11, 12, 13.2)
#let lactic = (0, 0, 0, 2.7, 9.2, 39.2)

// 在 (x,y) 画指定形状的标记
#let mark(x, y, col, kind) = {
  let r = 5.0
  if kind == "diamond" {
    draw.line(P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y), close: true, fill: col, stroke: st(col, 0.6pt))
  } else if kind == "square" {
    draw.rect(P(x - r, y - r), P(x + r, y + r), fill: col, stroke: st(col, 0.6pt))
  } else if kind == "triangle" {
    draw.line(P(x, y - r - 1), P(x - r, y + r), P(x + r, y + r), close: true, fill: col, stroke: st(col, 0.6pt))
  }
}

// 画一条系列折线 + 标记
#let series(vals, col, kind) = {
  let pts = ()
  for i in range(0, 6) { pts.push((X(xs.at(i)), Y(vals.at(i)))) }
  pl(pts, stroke: st(col, 1.6pt))
  for pt in pts { mark(pt.at(0), pt.at(1), col, kind) }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(85, 399), P(830, 399), stroke: st(ink, 1.1pt))
  draw.line(P(85, 399), P(85, 10), stroke: st(ink, 1.1pt))
  // y 刻度 0–80 每 10
  for i in range(0, 9) {
    let v = i * 10
    let y = Y(v)
    draw.line(P(76, y), P(85, y), stroke: st(ink, 1pt))
    txt(70, y, if v == 0 {[0]} else {str(v)}, size: 8pt, anchor: "east", weight: "bold")
  }
  // x 刻度与标签 0–100
  for v in xs {
    let x = X(v)
    draw.line(P(x, 399), P(x, 407), stroke: st(ink, 1pt))
    txt(x, 421, str(v), size: 8.5pt, weight: "bold")
  }
  // 轴标题
  txt(28, 205, [酸（摩尔 %）], size: 8.5pt, weight: "bold", angle: -90deg)
  txt(420, 456, [精料/粗料比], size: 8.5pt, weight: "bold")

  // ---------------- 四条折线 ----------------
  series(lactic, c-lact, "square")
  series(butyric, c-buty, "triangle")
  series(propionic, c-prop, "square")
  series(acetic, c-acetic, "diamond")

  // ---------------- 顶部 A/P/B 比例 ----------------
  let ratios = ((200, "A/P/B", "71:16:8"), (384, "A/P/B", "65:18:10"), (580, "A/P/B", "54:31:11"))
  for r in ratios {
    txt(r.at(0), 28, r.at(1), size: 8.5pt, weight: "bold")
    txt(r.at(0), 46, r.at(2), size: 8.5pt, weight: "bold")
  }

  // ---------------- 曲线名称标注 ----------------
  txt(168, 96, [乙酸], size: 10pt, fill: c-acetic, weight: "bold")
  txt(172, 272, [丙酸], size: 10pt, fill: c-prop, weight: "bold")
  txt(178, 340, [丁酸], size: 10pt, fill: c-buty, weight: "bold")
  txt(186, 383, [乳酸], size: 10pt, fill: c-lact, weight: "bold")

  // ---------------- 底部 pH 行 ----------------
  txt(24, 485, [pH], size: 11pt, weight: "bold")
  let ph = ("6.9", "6.6", "6.3", "5.9", "5.6", "5.0")
  for i in range(0, 6) {
    txt(X(xs.at(i)), 485, ph.at(i), size: 11pt)
  }
})
