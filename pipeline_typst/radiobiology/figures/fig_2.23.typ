// =====================================================================
// 图 2.23 —— 氧增强比（OER）与低氧/常氧存活曲线、高/低 LET 下的 OER 变化
// 原图：fig_2.23.png（617×663 px）
// 纯 CeTZ：半对数存活曲线（低氧/常氧）、OER = D_N/D_H 辅助线、
// 顶部 LET 楔形与 OER 楔形示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 663
#let wcm = 10
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let dk = rgb("#4a1a6a")
#let lt = rgb("#9a4a9e")
#let blue = rgb("#2f8fc4")
#let lblue = rgb("#9fd0e8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 顶部 LET / OER 楔形 ============
  T(335, 22, [LET], size: 12pt, fill: rgb("#1f3a8a"), weight: "bold")
  // 深蓝楔形（左窄右宽）
  let p1 = (P(220, 66), P(560, 38), P(560, 66))
  for i in range(3) {
    draw.line(p1.at(i), p1.at(calc.rem(i + 1, 3)), stroke: (paint: rgb("#1f3a8a"), thickness: 1pt))
  }
  // 填充楔形：用水平细线
  for i in range(0, 30) {
    let t = i / 29
    let yy = 66 - t * 28
    draw.line(P(220, yy), P(560, yy), stroke: (paint: rgb("#1f3a8a"), thickness: 0.5pt))
  }
  T(185, 40, [低], size: 11pt)
  T(188, 60, [> 1], size: 11pt)
  T(580, 44, [高], size: 11pt)
  T(570, 64, [1], size: 11pt)
  // 淡蓝 OER 楔形（左宽右窄）
  let p2 = (P(220, 88), P(560, 70), P(560, 100), P(220, 100))
  // 水平细线填充（左宽右窄）
  for i in range(0, 14) {
    let t = i / 13
    let yy = 72 + t * 26
    let left = if t < 0.5 { 220 } else { 220 + (t - 0.5) * 60 }
    draw.line(P(220, yy), P(560 - t * 20, yy), stroke: (paint: lblue, thickness: 0.8pt))
  }
  for i in range(4) {
    draw.line(p2.at(i), p2.at(calc.rem(i + 1, 4)), stroke: (paint: lblue, thickness: 1pt))
  }
  T(360, 114, [OER], size: 12pt, fill: lblue, weight: "bold")

  // ============ 坐标轴 ============
  let x0 = 75
  let y0 = 585
  let x1 = 600
  let y1 = 140
  // y 轴带箭头
  draw.line(P(x0, y0), P(x0, y1), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(x0, y1), P(x0 - 7, y1 + 12), stroke: 1.6pt)
  draw.line(P(x0, y1), P(x0 + 7, y1 + 12), stroke: 1.6pt)
  // x 轴带箭头
  draw.line(P(x0, y0), P(x1, y0), stroke: 1.6pt)
  draw.line(P(x1, y0), P(x1 - 12, y0 - 7), stroke: 1.6pt)
  draw.line(P(x1, y0), P(x1 - 12, y0 + 7), stroke: 1.6pt)

  draw.content(P(30, 370), text(size: 13pt, rotate(-90deg, reflow: true)[存活分数（对数）]), anchor: "center")
  T(380, 635, [吸收剂量 (Gy)], size: 13pt)

  // ============ 两条存活曲线 ============
  // 半对数：从 (x0, 180) 处起始，常氧（紫红）更陡，低氧（深紫）更平
  // 低氧曲线
  let hyp = ()
  for i in range(0, 101) {
    let t = i / 100
    let x = x0 + t * 470
    // 肩区 + 线性下降（对数坐标下）
    let y = 180 + 330 * (0.35 * t + 0.65 * t * t * 0.9)
    hyp.push(P(x, y))
  }
  for i in range(hyp.len() - 1) {
    draw.line(hyp.at(i), hyp.at(i + 1), stroke: (paint: dk, thickness: 3.4pt))
  }
  // 常氧曲线（更陡）
  let norm = ()
  for i in range(0, 101) {
    let t = i / 100
    let x = x0 + t * 300
    let y = 180 + 300 * (0.25 * t + 0.75 * t * t * 1.05)
    norm.push(P(x, y))
  }
  for i in range(norm.len() - 1) {
    draw.line(norm.at(i), norm.at(i + 1), stroke: (paint: lt, thickness: 3.4pt))
  }

  // 标签
  T(310, 238, [低氧], size: 13pt, fill: dk, weight: "bold")
  T(165, 330, [常氧], size: 13pt, fill: lt, weight: "bold")

  // ============ 水平虚线与竖线 D_N / D_H ============
  let yh = 405
  draw.line(P(x0, yh), P(480, yh), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  // 常氧曲线与水平线交点 x≈295；低氧交点 x≈470
  let xn = 300
  let xh = 475
  for (xx, col) in ((xn, lt), (xh, dk)) {
    draw.line(P(xx, yh), P(xx, y0), stroke: (paint: col, thickness: 1.4pt, dash: "dashed"))
  }
  T(xn + 6, y0 - 10, [$D_N$], size: 14pt, fill: lt, weight: "bold")
  T(xh, y0 - 10, [$D_H$], size: 14pt, fill: dk, weight: "bold")

  // OER 公式
  T(95, 500, [$#"OER" =$], size: 13pt, fill: blue, weight: "bold")
  draw.line(P(165, 478), P(225, 478), stroke: (paint: blue, thickness: 1.4pt))
  T(195, 466, [$D_N$], size: 12pt, fill: dk)
  T(195, 512, [$D_H$], size: 12pt, fill: dk)
})
