// =====================================================================
// 图 ch08_fig08 —— 通道注意力与空间注意力融合模块（a/b/c 三部分）
// 原图 921×907：a 整体流程；b 通道注意力权重计算（最大池化/平均池化 分支）；
// c 空间注意力权重计算（最大池化/平均池化 汇合 10×10 → 空间权重图）
// 台风卫星图像以灰度旋涡示意近似；热力图以红黄蓝渐变色块示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 921
#let H = 907
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let red = rgb("#e03020")
#let blue = rgb("#4472c4")
#let green = rgb("#70ad47")

// 台风灰度旋涡示意
#let typhoon(x0, y0, S) = {
  rect(x0, y0, x0 + S, y0 + S, fill: rgb("#c8ccd0"), stroke: 0.5pt)
  let cx = x0 + S * 0.52; let cy = y0 + S * 0.55
  // 螺旋臂：若干弧段
  for arm in range(4) {
    let pts = ()
    for i in range(24) {
      let t = i / 23
      let ang = arm * 90deg + t * 400deg
      let r = S * (0.04 + 0.42 * t)
      pts.push((cx + r * calc.cos(ang), cy + r * calc.sin(40deg) * 1.15 + r * calc.sin(ang) * 0.55))
    }
    ln(pts, stroke: (paint: rgb("#707478"), thickness: 2.4pt))
  }
  circ(cx, cy, S * 0.055, fill: rgb("#f0f0f0"), stroke: 0.5pt)
}

// 热力图色块（红黄蓝）
#let heat(x0, y0, S, n) = {
  for i in range(n) {
    for j in range(n) {
      let dx = (j + 0.5) / n - 0.42
      let dy = (i + 0.5) / n - 0.5
      let r = calc.sqrt(dx * dx + dy * dy)
      let t = calc.min(1.0, r * 1.6)
      // 中心红，外圈黄绿，边缘青/蓝
      let col = if t < 0.3 { rgb("#c02818") } else if t < 0.5 { rgb("#e06020") } else if t < 0.68 { rgb("#f0c030") } else if t < 0.84 { rgb("#80c050") } else { rgb("#4090b8") }
      rect(x0 + j * S / n, y0 + i * S / n, x0 + (j + 1) * S / n + 0.5, y0 + (i + 1) * S / n + 0.5, fill: col, stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a 整体流程 =================
  txt(10, 12, [a], size: 13pt, weight: "bold")
  typhoon(56, 102, 150)
  txt(10, 286, [151*151*4], size: 8.5pt)
  txt(58, 74, [输入层], size: 11pt)
  // 注意力框（绿边）
  rect(268, 12, 448, 102, fill: white, stroke: green, radius: 2pt)
  txt(358, 48, [Channel], size: 11pt)
  txt(358, 70, [attention], size: 11pt)
  rect(520, 10, 700, 100, fill: white, stroke: green, radius: 2pt)
  txt(610, 46, [空间], size: 11pt)
  txt(610, 68, [attention], size: 11pt)
  // 逐点乘节点
  circ(492, 160, 18, fill: white, stroke: green)
  txt(492, 160, [$times$], size: 14pt)
  circ(706, 160, 18, fill: white, stroke: green)
  txt(706, 160, [$times$], size: 14pt)
  // 红色箭头：输入 → 通道注意力 / 直接到乘
  arr((206, 120), (266, 58), stroke: 2pt, fill: red, scale: 0.8)
  arr((206, 160), (474, 160), stroke: 2pt, fill: red, scale: 0.8)
  arr((448, 82), (480, 144), stroke: 2pt, fill: red, scale: 0.8)
  arr((492, 142), (524, 64), stroke: 2pt, fill: red, scale: 0.8)
  arr((510, 160), (688, 160), stroke: 2pt, fill: red, scale: 0.8)
  arr((700, 82), (710, 140), stroke: 2pt, fill: red, scale: 0.8)
  // 输出 refined feature
  arr((724, 160), (790, 160), stroke: 2pt, fill: red, scale: 0.8)
  txt(736, 56, [细化特征], size: 11pt)
  heat(792, 92, 118, 10)
  for i in range(1, 5) {
    rect(794 + i * 5, 94 + i * 4, 792 + 118 + i * 5, 92 + 118 + i * 4, fill: none, stroke: (paint: rgb("#999999"), thickness: 0.4pt))
  }
  txt(796, 232, [151*151*4], size: 8.5pt)

  // ================= b 通道注意力 =================
  txt(10, 292, [b], size: 13pt, weight: "bold")
  typhoon(44, 380, 128)
  txt(20, 352, [输入层], size: 9pt)
  txt(10, 526, [151*151*4], size: 8.5pt)

  // 最大池化 与 平均池化 节点列
  let nodes = (x, y0, n, r, fillc) => {
    for i in range(n) { circ(x, y0 + i * (2 * r + 8) + r, r, fill: fillc, stroke: none) }
  }
  txt(184, 336, [最大池化], size: 11pt)
  txt(184, 492, [平均池化], size: 11pt)
  // 各列：4, 2, 4, 中间 "+"，权重 4
  let bx = (300, 384, 468)
  // 上分支（最大池化，自左向右的红色虚线与节点）
  let bymax = 372
  let byavg = 486
  for branch in (0, 1) {
    let by = if branch == 0 { bymax } else { byavg }
    nodes(bx.at(0), by, 4, 10, blue)
    nodes(bx.at(1), by + 22, 2, 10, blue)
    nodes(bx.at(2), by, 4, 10, blue)
    txt(bx.at(0), by + 110, [4], size: 9pt)
    txt(bx.at(1), by + 82, [2], size: 9pt)
    txt(bx.at(2), by + 110, [4], size: 9pt)
    // 红色虚线连接输入与各列
    ln(((172, 420), (bx.at(0) - 12, by + 10 + branch * 20)), stroke: (paint: red, thickness: 0.8pt), dash: "dashed")
    ln(((172, 460), (bx.at(0) - 12, by + 82 - branch * 20)), stroke: (paint: red, thickness: 0.8pt), dash: "dashed")
    ln(((172, 440), (bx.at(0) - 12, by + 44)), stroke: (paint: red, thickness: 0.8pt), dash: "dashed")
    ln(((bx.at(0) + 12, by + 18), (bx.at(1) - 12, by + 40)), stroke: (paint: red, thickness: 0.8pt), dash: "dashed")
    ln(((bx.at(0) + 12, by + 78), (bx.at(1) - 12, by + 44)), stroke: (paint: red, thickness: 0.8pt), dash: "dashed")
    ln(((bx.at(1) + 12, by + 40), (bx.at(2) - 12, by + 18)), stroke: (paint: red, thickness: 0.8pt), dash: "dashed")
    ln(((bx.at(1) + 12, by + 44), (bx.at(2) - 12, by + 78)), stroke: (paint: red, thickness: 0.8pt), dash: "dashed")
    // 到加法节点
    arr((bx.at(2) + 14, by + 44), (542, 468), stroke: 1.6pt, fill: red, scale: 0.7)
  }
  txt(524, 462, [$+$], size: 22pt)
  nodes(584, 440, 4, 10, blue)
  txt(584, 534, [4], size: 9pt)
  arr((536, 468), (570, 468), stroke: 1.6pt, fill: red, scale: 0.7)
  txt(594, 336, [通道注意力权重], size: 11pt)

  // ================= c 空间注意力 =================
  txt(10, 586, [c], size: 13pt, weight: "bold")
  typhoon(44, 650, 128)
  txt(8, 796, [151*151*4], size: 8.5pt)
  txt(184, 628, [最大池化], size: 11pt)
  txt(184, 780, [平均池化], size: 11pt)
  // 10×10 汇聚示意：蓝绿叠层 + 网格
  rect(284, 648, 410, 780, fill: blue, stroke: none)
  rect(292, 640, 418, 772, fill: rgb("#8fd17a"), stroke: none)
  // 3×3 网格叠加
  for i in range(1, 3) {
    ln(((292 + i * 42, 640), (292 + i * 42, 704)), stroke: 0.6pt)
    ln(((292, 640 + i * 21), (418, 640 + i * 21)), stroke: 0.6pt)
  }
  txt(340, 796, [151*151*2], size: 8.5pt)
  arr((100, 714), (306, 650), stroke: 1.6pt, fill: red, scale: 0.7)
  arr((100, 744), (300, 768), stroke: 1.6pt, fill: red, scale: 0.7)
  // 10*10 方框
  rect(458, 694, 512, 730, fill: white, stroke: green)
  txt(485, 712, [10*10], size: 9pt)
  arr((418, 712), (454, 712), stroke: 1.6pt, fill: red, scale: 0.7)
  // 空间注意力权重热力图
  arr((514, 712), (548, 712), stroke: 1.6pt, fill: red, scale: 0.7)
  heat(560, 650, 132, 8)
  txt(590, 610, [空间注意力权重], size: 11pt)
  txt(590, 794, [151*151], size: 8.5pt)
})
