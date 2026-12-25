// 图 18.47　H₂⁺ 势能曲线 φ^i 与 H₂ 势能曲线 φ^f、振动波函数 ε_v 及冻结核动能谱 KER_frozen
// 原图 897×912 px：主图为 ε/eV–R/a₀ 势能图（左轴刻度、底部 R 轴刻度、振动能级灰线、红色波函数），
// 右侧插图为竖直放置的 KER_frozen 动能谱（右轴刻度 0–10 eV，与主图同比例尺）。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 897
#let H = 912
#let w-cm = 11.5
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

// Catmull-Rom 插值：把稀疏测点加密为平滑折线（纯矢量折线）
#let sample(pts, sub: 10) = {
  let out = ()
  let n = pts.len()
  for i in range(n - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 >= n { pts.at(n - 1) } else { pts.at(i + 2) }
    for k in range(sub) {
      let t = k / sub
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.at(n - 1))
  out
}

#context canvas({
  // 白色满幅底板固定包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let blue = rgb("#4649b0")
  let teal = rgb("#3e7771")
  let red = rgb("#d72e1b")
  let grey = rgb("#7a7a7a")
  let pink = rgb("#e9c0c0")
  // 坐标映射（实测原图像素）：主图 x: R=0 → 60，1 a₀ = 83.7 px；y: E=0 → 736.5，1 eV = 45.1 px
  let X(r) = 60 + r * 83.7
  let Y(e) = 736.5 - e * 45.1
  // 插图（KER 谱）竖直轴：E=0 → 734.5，1 eV = 45.1 px
  let Yin(e) = 734.5 - e * 45.1

  // ---------- 主图坐标框 ----------
  draw.rect(P(60, 57), P(733, 782), stroke: 1.5pt + ink, fill: none)

  // y 轴刻度：主刻度每 2 eV（刻度长 20 px，带数字），次刻度每 1 eV（11 px）
  for e in range(0, 15, step: 2) {
    draw.line(P(60, Y(e)), P(80, Y(e)), stroke: 1.3pt + ink)
    draw.content(P(48, Y(e)), anchor: "east", text(size: 13pt)[#e])
  }
  for e in range(1, 16, step: 2) {
    draw.line(P(60, Y(e)), P(71, Y(e)), stroke: 1.3pt + ink)
  }
  // x 轴刻度：主刻度每 1 a₀（21 px，带数字 0–5），次刻度每 0.2 a₀（11 px，到 5.4 为止，与原文一致）
  for r in range(0, 6) {
    draw.line(P(X(r), 782), P(X(r), 761), stroke: 1.3pt + ink)
    draw.content(P(X(r), 817), text(size: 13pt)[#r])
  }
  for k in range(1, 28) {
    let r = k * 0.2
    if r <= 5.4 { draw.line(P(X(r), 782), P(X(r), 771), stroke: 1.3pt + ink) }
  }
  // 轴标题
  draw.content(P(60, 21), text(size: 13pt)[$epsilon$ / eV])
  draw.content(P(398, 873), text(size: 13pt)[#emph[R] / #emph[a]#sub[0] (#emph[a]#sub[0] = 0.0529 nm)])

  // ---------- 振动能级（灰色水平线，端点在两条势能曲线之间） ----------
  // (E / eV, x 左端, x 右端)
  let levels = (
    (13.43, 156, 592), (13.32, 150, 571), (13.19, 148, 536), (13.06, 150, 505),
    (12.92, 154, 462), (12.78, 160, 440), (12.61, 164, 416), (12.43, 162, 391),
    (12.23, 176, 367), (11.78, 180, 323), (11.52, 186, 301),
  )
  for (e, x1, x2) in levels {
    draw.line(P(x1, Y(e)), P(x2, Y(e)), stroke: 1.1pt + grey)
  }

  // ---------- 势能曲线 ----------
  // φ^i：H₂⁺ 基态（蓝色），实测点 (R/a₀, E/eV)，渐近于 H(1s)+H⁺ (13.6 eV)
  let phi-i = (
    (0.93, 15.08), (1.00, 14.50), (1.08, 13.88), (1.19, 12.89), (1.31, 12.05),
    (1.43, 11.63), (1.55, 11.22), (1.67, 11.03), (1.79, 10.90), (1.91, 10.87),
    (2.03, 10.86), (2.15, 10.87), (2.51, 11.11), (2.87, 11.41), (3.23, 11.72),
    (3.58, 12.05), (3.94, 12.35), (4.30, 12.63), (4.66, 12.79), (5.02, 12.98),
    (5.38, 13.13), (5.73, 13.22), (6.09, 13.33), (6.45, 13.40), (6.69, 13.45),
    (6.93, 13.50), (7.17, 13.55), (7.41, 13.57), (7.65, 13.60), (7.89, 13.62),
    (8.03, 13.63),
  )
  let pts-i = ()
  for p in sample(phi-i) { pts-i.push(P(X(p.at(0)), Y(p.at(1)))) }
  draw.line(..pts-i, stroke: 2.2pt + blue)

  // φ^f：H₂ 基态（青绿色），实测点 (R/a₀, E/eV)，渐近于 H(1s)+H(1s) (0 eV)
  let phi-f = (
    (0.58, 15.08), (0.60, 14.20), (0.66, 13.90), (0.72, 13.50), (0.78, 12.60),
    (0.84, 11.62), (0.90, 10.85), (0.96, 10.13), (1.02, 9.40), (1.08, 8.71),
    (1.19, 7.58), (1.31, 6.52), (1.43, 5.68), (1.55, 4.90), (1.67, 4.26),
    (1.79, 3.68), (1.91, 3.19), (2.03, 2.75), (2.15, 2.39), (2.27, 2.04),
    (2.39, 1.77), (2.63, 1.35), (2.87, 1.00), (3.35, 0.55), (3.82, 0.29),
    (4.30, 0.16), (4.78, 0.11), (5.26, 0.07), (5.73, 0.02), (6.21, 0.00),
    (6.57, 0.00),
  )
  let pts-f = ()
  for p in sample(phi-f) { pts-f.push(P(X(p.at(0)), Y(p.at(1)))) }
  draw.line(..pts-f, stroke: 2.2pt + teal)

  // ---------- 振动波函数（红色，5 个隆起，位于 ε_v = 12.0 eV 能级上） ----------
  // 黑色能级基线 ε_v 与红色波函数
  draw.line(P(165, 195.5), P(355, 195.5), stroke: 1.8pt + ink)
  let psi = (
    (100, 195.5), (164, 195.5), (166, 189), (175, 183), (186, 175), (196, 185),
    (204, 193), (208, 189), (220, 179), (232, 193), (236, 192), (249, 179),
    (262, 191), (266, 193), (268, 191), (283, 175), (298, 191), (303, 193),
    (307, 191), (330, 165), (340, 169), (349, 175), (362, 187), (376, 194),
    (390, 195.5), (442, 195.5),
  )
  let pts-psi = ()
  for p in sample(psi, sub: 8) { pts-psi.push(P(p.at(0), p.at(1))) }
  draw.line(..pts-psi, stroke: 2.2pt + red)

  // 红色竖直箭头：从 ε_v 能级指向 φ^f 曲线上 1.3 eV 处（R = 2.68 a₀）
  draw.line(P(284.5, 198), P(284.5, 674), stroke: 3.0pt + red, mark: (end: "stealth", fill: red, scale: 0.85))

  // 浅粉色点线：波函数节点（R≈1.89）→ 插图 3.3 eV 峰；箭头末端 → 插图 1.3 eV 峰
  let pink-line = (paint: pink, thickness: 1.2pt, dash: "dotted")
  draw.line(P(218.5, 195), P(218.5, 587), stroke: pink-line)
  draw.line(P(224, 587.5), P(626, 587.5), stroke: pink-line)
  draw.line(P(284, 678), P(652, 678), stroke: pink-line)

  // ---------- 标注 ----------
  // 蓝色点线（φ^i 曲线上 11.3 eV 处的水平参考）与 E_kin 双向箭头
  draw.line(P(285, 229.5), P(476, 229.5), stroke: (paint: blue, thickness: 1.3pt, dash: "dotted"))
  draw.line(P(469, 197), P(469, 227), stroke: 1.3pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.55))
  draw.content(P(481, 232), anchor: "west", text(size: 13pt)[#emph[E]#sub[kin]])
  // ε_v 标注：黑色虚线延长 + 标签
  draw.line(P(442, 195.5), P(560, 195.5), stroke: (paint: ink, thickness: 1.3pt, dash: "dashed"))
  draw.content(P(566, 196), anchor: "west", text(size: 14pt)[$epsilon_v$])

  // 曲线/渐近线标签
  draw.content(P(642, 150), text(size: 14pt, fill: blue)[$phi^i$])
  draw.content(P(104, 500), anchor: "west", text(size: 14pt, fill: teal)[$phi^f$])
  draw.content(P(885, 125), anchor: "east", text(size: 11pt, fill: blue)[H(1s) + H#super[+]])
  draw.line(P(520, 736.5), P(734, 736.5), stroke: 1.5pt + ink)
  draw.rect(P(529, 738), P(733, 782), fill: white, stroke: none)
  draw.content(P(636, 761), text(size: 11.5pt, fill: teal)[H(1s) + H(1s)])

  // ---------- 右侧插图：KER_frozen 动能谱 ----------
  draw.rect(P(607, 279), P(759, 736), stroke: 1.4pt + ink, fill: white)
  // 插图右轴刻度：每 1 eV 次刻度（8 px），每 2 eV 主刻度（15 px）与数字 2,4,6,8
  for e in range(0, 11) {
    let len = if calc.rem(e, 2) == 0 { 15 } else { 8 }
    draw.line(P(759, Yin(e)), P(759 - len, Yin(e)), stroke: 1.2pt + ink)
  }
  for e in (2, 4, 6, 8) {
    draw.content(P(742, Yin(e)), anchor: "east", text(size: 12.5pt)[#e])
  }
  // KER 谱曲线（红色，竖直放置：纵轴能量、横轴强度；实测轮廓）
  let ker = (
    (10.0, 610), (7.3, 610), (7.0, 612), (6.5, 614), (6.0, 616), (5.8, 618),
    (5.7, 620), (4.8, 620), (4.5, 616), (4.3, 612), (4.0, 610), (3.85, 611),
    (3.6, 616), (3.3, 624), (3.0, 622), (2.8, 616), (2.7, 612), (2.55, 612),
    (2.43, 614), (2.3, 624), (2.1, 632), (1.96, 630), (1.83, 622), (1.70, 612),
    (1.60, 615), (1.50, 624), (1.36, 645), (1.29, 652), (1.16, 648), (1.03, 622),
    (0.96, 617), (0.90, 634), (0.82, 660), (0.76, 702), (0.69, 746), (0.60, 732),
    (0.50, 715), (0.43, 716), (0.32, 650), (0.21, 613), (0.10, 610), (0.0, 610),
  )
  let pts-ker = ()
  for p in sample(ker, sub: 8) { pts-ker.push(P(p.at(1), Yin(p.at(0)))) }
  draw.line(..pts-ker, stroke: 1.9pt + red)
  // 插图标题 KER_frozen（KER 正体 + frozen 斜体下标）
  draw.content(P(893, 260), anchor: "east", text(size: 12.5pt)[KER#sub[#emph[冻结]]])
})
