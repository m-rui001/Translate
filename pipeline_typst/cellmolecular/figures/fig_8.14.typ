// =====================================================================
// 图 8.14 —— 染色质抽提物的两种形态：10 nm 核小体链与 30 nm 螺线管
// 原图：figures/fig_8.14.jpeg（952×762）
// 中间为间期核电镜示意；低盐→核小体串珠；高盐→螺线管；提高盐浓度互变。
// 原图电镜照片用灰阶纹理近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 952
#let H = 762
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ellipse, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ellipse, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.04pt, lang: "zh", region: "cn")

#let bluec = rgb("#1a1ad0")

// 灰阶电镜纹理
#let emfill(x0, y0, x1, y1, seed) = {
  rect(x0, y0, x1, y1, fill: rgb("#c0c0c0"), stroke: st(ink, 1.2pt))
  for i in range(170) {
    let px = x0 + 4 + calc.rem(i * 67 + seed * 31, 991) / 991 * (x1 - x0 - 8)
    let py = y0 + 4 + calc.rem(i * 101 + seed * 47, 983) / 983 * (y1 - y0 - 8)
    let r = 2 + calc.rem(i, 5) * 1.1
    let g = 120 + calc.rem(i * 11 + seed, 100)
    circle(px, py, r, fill: rgb(g, g, g), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(476, 30, [替代], size: 12.15pt, weight: "bold")
  txt(476, 88, [染色质提取], size: 12.15pt, weight: "bold")

  // ---------------- 间期核 ----------------
  txt(222, 218, [分级\间期细胞核], size: 8.73pt, weight: "bold")
  arr((90, 258), (360, 258), t: 3pt, scale: 0.65)
  emfill(395, 188, 605, 305, 3)
  // 细胞核暗区
  ellipse(490, 250, 58, 38, fill: rgb("#585858"), stroke: st(rgb("#303030"), 1.2pt))
  txt(490, 368, [“剖析”细胞核], size: 9.11pt, weight: "bold")

  // ---------------- 低盐 / 高盐 ----------------
  txt(115, 352, [Low [盐] \ extraction], size: 8.73pt, weight: "bold")
  arr((370, 312), (215, 418), t: 3pt, scale: 0.65)
  txt(845, 358, [High [盐] \ extraction], size: 8.73pt, weight: "bold")
  curve(((615, 302), (700, 330), (750, 370), (760, 435)), stroke: st(ink, 3pt),
        mark: (end: "stealth", scale: 0.65, fill: ink))

  // ---------------- 左下：10 nm 核小体链 ----------------
  txt(170, 478, [10 nm细丝：], size: 9.11pt, weight: "bold")
  txt(170, 512, [核小体], size: 8.73pt, weight: "bold", style: "italic", fill: bluec)
  emfill(5, 545, 380, 690, 5)
  // 核小体链（一串深色圆点）
  for i in range(26) {
    let x = 20 + i * 14
    let y = 635 + 22 * calc.sin(i * 0.9)
    circle(x, y - 35, 4.5, fill: rgb("#2a2a2a"))
  }
  txt(190, 728, [“串珠”], size: 8.35pt, weight: "bold")

  // ---------------- 右下：30 nm 螺线管 ----------------
  txt(740, 482, [30 nm纤维：], size: 9.11pt, weight: "bold")
  txt(740, 516, [螺线管], size: 8.73pt, weight: "bold", style: "italic", fill: bluec)
  rect(575, 545, 880, 690, fill: white, stroke: st(ink, 1.2pt))
  // 左侧松散螺旋（深蓝圆点串）
  for i in range(26) {
    let x = 615 + 38 * calc.sin(i * 0.55)
    let y = 560 + i * 4.8
    circle(x, y, 6.2, fill: rgb("#2a2a8a"), stroke: st(rgb("#101040"), 1pt))
  }
  // 右侧紧密螺线管（红/紫双螺旋）
  for i in range(20) {
    let y = 558 + i * 6.4
    circle(830 + 10 * calc.sin(i * 1.4), y, 7.5, fill: rgb("#8a2a6a"), stroke: st(rgb("#401030"), 1pt))
    circle(845 - 10 * calc.sin(i * 1.4), y + 2, 7.5, fill: rgb("#2a2a9a"), stroke: st(rgb("#101040"), 1pt))
  }
  // 放大引线
  ln((660, 575), (760, 575), stroke: st(rgb("#808080"), 1pt))
  ln((650, 670), (760, 575), stroke: st(rgb("#808080"), 1pt))
  txt(740, 715, [根据低（左）和高建模], size: 7.6pt, weight: "bold")
  txt(740, 742, [（右）高能EM图像], size: 7.6pt, weight: "bold")

  // ---------------- 中间：提高盐浓度 ----------------
  arr((395, 595), (555, 595), t: 3pt, scale: 0.6)
  txt(470, 583, [增加], size: 8.35pt, weight: "bold")
  txt(470, 638, [[盐]], size: 8.35pt, weight: "bold")
})
