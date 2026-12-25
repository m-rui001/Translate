// =====================================================================
// 图 6.7 —— 电离辐射/TAM 引起的 DNA 损伤、p53-p21 与 CDK 调控通路
// 原图：fig_6.7.png（933×696 px）
// 纯 CeTZ 手绘：细胞膜大弧、DNA 双螺旋（DSB）、ATM/ATR、CHK-2、p53、
// p21、Cyclin/CDK、pRb/E2F1、G2/M 与 G1/S 转换、细胞周期进程、
// 衰老（Senescence）以及 TAM/雌二醇相关分支。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 696
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8.5pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 细黑箭头
#let arr(x1, y1, x2, y2, thick: 1.6pt, color: black) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: thick))
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  draw.line(P(x2, y2), P(x2 - ux * 9 + nx * 4, y2 - uy * 9 + ny * 4), stroke: (paint: color, thickness: thick))
  draw.line(P(x2, y2), P(x2 - ux * 9 - nx * 4, y2 - uy * 9 - ny * 4), stroke: (paint: color, thickness: thick))
}

// 抑制线（T 型）
#let inhibit(x1, y1, x2, y2, color: rgb("#3a3a7a")) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: 1.8pt))
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len
  let ny = dx / len
  draw.line(P(x2 - nx * 9, y2 - ny * 9), P(x2 + nx * 9, y2 + ny * 9), stroke: (paint: color, thickness: 2pt))
}

// 红色闪电
#let bolt(cx, top, h) = {
  draw.line(P(cx - 4, top), P(cx - 10, top + h * 0.5), P(cx - 2, top + h * 0.5), P(cx - 8, top + h), P(cx + 8, top + h * 0.4), P(cx, top + h * 0.4), P(cx + 6, top), close: true, fill: rgb("#c92a2a"), stroke: none)
}

// DNA 双螺旋及其断裂
#let dna(cx, cy, w, h, broken: false) = {
  for k in range(2) {
    let ph = if k == 0 { 0deg } else { 180deg }
    let pts = ()
    for i in range(30) {
      let t = i / 29
      pts.push(P(cx - w / 2 + w * t, cy + h * 0.5 * calc.sin(t * 540deg + ph)))
    }
    draw.line(..pts, stroke: (paint: rgb("#4a2a6a"), thickness: 2.4pt))
  }
  for i in range(1, 10) {
    let t = i / 10
    draw.line(P(cx - w / 2 + w * t, cy - h * 0.28), P(cx - w / 2 + w * t, cy + h * 0.28), stroke: (paint: rgb("#4a2a6a"), thickness: 1.2pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 细胞与细胞膜大弧 =================
  // 细胞内部淡紫
  let cellpts = ()
  for i in range(60) {
    let t = i / 59
    let x = 20 + t * 893
    let y = 180 + 130 * calc.sin(t * 180deg)
    cellpts.push((x, y))
  }
  let poly = ()
  poly.push(P(20, 676))
  for (x, y) in cellpts { poly.push(P(x, y)) }
  poly.push(P(913, 676))
  draw.line(..poly, close: true, fill: rgb("#f6eaf4"), stroke: none)
  // 膜（紫色粗弧 + 深紫内线）
  for k in range(2) {
    let pts = ()
    for i in range(60) {
      let t = i / 59
      let x = 14 + t * 905
      let y = 170 + 130 * calc.sin(t * 180deg) + k * 14
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: (paint: if k == 0 { rgb("#6a3a7a") } else { rgb("#c9a0c9") }, thickness: if k == 0 { 8pt } else { 6pt }))
  }
  // 膜内侧细线（外层膜）
  let top = ()
  for i in range(60) {
    let t = i / 59
    top.push(P(14 + t * 905, 158 + 130 * calc.sin(t * 180deg)))
  }
  draw.line(..top, stroke: (paint: rgb("#6a3a7a"), thickness: 4pt))

  // ================= 顶部：照射与 TAM =================
  T(338, 46, [电离], size: 10pt, weight: "bold")
  T(338, 64, [辐射], size: 10pt, weight: "bold")
  bolt(260, 92, 38)
  bolt(492, 18, 38)
  T(662, 42, [他莫昔芬], size: 10pt, weight: "bold")
  T(672, 62, [（TAM）], size: 10pt, weight: "bold")
  bolt(730, 78, 38)
  // TAM 抑制线
  inhibit(660, 82, 660, 150, color: rgb("#3a3a7a"))
  T(676, 170, [E2], size: 10pt)

  // ================= DNA / ROS =================
  T(500, 122, [ROS], size: 10pt, weight: "bold")
  // ROS 箭头指向 DNA
  arr(470, 128, 442, 148)
  // 双螺旋（左右两段）
  dna(360, 172, 110, 26)
  dna(486, 172, 70, 26)
  T(268, 172, [DNA], size: 10pt)
  T(420, 208, [DSB], size: 10pt, fill: rgb("#c92a2a"))
  // ROS 曲线指向 p53
  let rpts = ()
  for i in range(24) {
    let t = i / 23
    rpts.push((508 + 90 * calc.sin(t * 140deg), 130 + t * 220))
  }
  for i in range(rpts.len() - 1) {
    draw.line(P(rpts.at(i).at(0), rpts.at(i).at(1)), P(rpts.at(i + 1).at(0), rpts.at(i + 1).at(1)), stroke: (paint: black, thickness: 1.6pt))
  }
  arr(498, 350, 462, 356)
  // DSB → ATM/ATR, DNA-PK
  arr(388, 214, 340, 242)
  arr(452, 214, 490, 242)
  T(344, 254, [ATM/ATR], size: 10pt)
  T(500, 254, [DNA-PK], size: 10pt)
  arr(340, 270, 312, 302)
  arr(344, 270, 360, 302)
  arr(500, 270, 462, 326)

  // ================= p53 及其下游 =================
  T(420, 358, [p53], size: 11pt, weight: "bold")
  // CHK-2
  T(300, 324, [CHK-2], size: 10pt)
  arr(330, 290, 306, 312)
  // CHK-2 → CDC25a (抑制)
  inhibit(286, 344, 286, 396)
  T(286, 422, [CDC25a], size: 10pt)
  arr(286, 442, 286, 480)
  // CHK-2 抑制 c-MYC?
  inhibit(288, 330, 236, 344, color: rgb("#3a3a7a"))
  // c-MYC / E2 / TAM 支路
  T(188, 356, [c-MYC], size: 10pt)
  T(198, 432, [E2], size: 10pt)
  T(108, 456, [TAM], size: 10pt)
  inhibit(122, 456, 174, 438)
  arr(190, 404, 170, 378)
  arr(190, 444, 232, 484)

  // p53 → p21
  arr(420, 376, 420, 418)
  T(422, 442, [p21waf1/cip1], size: 10pt)
  inhibit(422, 458, 422, 502, color: rgb("#3a3a7a"))
  // p53 → 14-3-3 sigma
  arr(452, 356, 636, 352)
  T(700, 352, [14-3-3 sigma], size: 10pt)
  // 14-3-3 sigma 抑制 G2/M
  inhibit(690, 368, 690, 418, color: rgb("#3a3a7a"))
  T(690, 444, [G2/M 转换], size: 10pt, fill: rgb("#a03a6a"))
  arr(760, 444, 800, 460)
  // p53 分支到 p27?
  arr(462, 346, 630, 300)
  // 右上 p27 通路
  arr(660, 188, 660, 214)
  inhibit(660, 178, 660, 170, color: rgb("#3a3a7a"))
  T(668, 250, [p27], size: 10pt)
  T(694, 240, [skp2], size: 6pt)
  inhibit(660, 262, 660, 310, color: rgb("#3a3a7a"))
  arr(660, 174, 660, 162)

  // Cyclin D/CDK4-6
  T(286, 502, [Cyclin D/CDK4-6], size: 10pt)
  arr(270, 504, 340, 520)
  // Cyclin E/CDK2
  T(388, 528, [Cyclin E/CDK2], size: 10pt)
  arr(424, 540, 424, 558)
  // E2F1 支路
  T(334, 588, [pRb795/E2F1], size: 10pt)
  arr(400, 594, 486, 590)
  T(530, 590, [E2F1], size: 10pt)
  arr(460, 600, 486, 616)
  T(592, 628, [807-811], size: 7.5pt)
  T(650, 620, [pRb], size: 10pt)
  T(700, 608, [795], size: 6pt)
  // G1/S transition
  arr(552, 586, 652, 550)
  T(706, 540, [G1/S 转换], size: 10pt, fill: rgb("#a03a6a"))
  arr(770, 550, 802, 520)
  T(846, 490, [细胞周期进程], size: 10pt, fill: rgb("#a03a6a"))
  // Senescence
  arr(334, 604, 334, 636)
  T(302, 658, [衰老], size: 10.5pt, fill: rgb("#2a6aa5"), weight: "bold")
})
