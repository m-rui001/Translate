// 图 3.7：多孔电极、集流体与隔膜界面处的通量平衡示意
// 多孔电极内：Φ（固相电势）、ϕ（液相电势），集流体侧 ∇ϕ = ∇c = 0，隔膜侧 ∇Φ = 0；
// 下方三行箭头分别为 j（电子电流）、i（离子电流）和 −D∇c（扩散通量）；
// 隔膜右侧标出阳离子/产物与阴离子/反应物的迁移方向，并给出 ∇·(i+j)=0。
// 原图 1826 × 659 px
#set page(width: 17cm, height: 17 * 659 / 1826 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1826
#let H = 659
#let CW = 17
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-frame = rgb("#727272")
#let c-blue-l = rgb("#d9e7f4")
#let c-blue-s = rgb("#aecde3")

// 实心三角箭头（屏幕坐标）
#let _head(tip, dir, len, half, col) = {
  let (tx, ty) = tip
  let (dx, dy) = dir
  let bx = tx - dx * len
  let by = ty - dy * len
  let nx = -dy
  let ny = dx
  draw.line(
    P(bx + nx * half, by + ny * half), P(tx, ty), P(bx - nx * half, by - ny * half),
    close: true, fill: col, stroke: none,
  )
}

// 水平箭头（y 固定）
#let _harrow2(x0, x1, y, dir, half: 10, len: 22, thickness: 1.3pt) = {
  if dir == 1 {
    draw.line(P(x0, y), P(x1 - len, y), stroke: thickness + c-ink)
    _head((x1, y), (1, 0), len, half, c-ink)
  } else {
    draw.line(P(x0, y), P(x1 + len, y), stroke: thickness + c-ink)
    _head((x1, y), (-1, 0), len, half, c-ink)
  }
}

// 多孔介质中的球（圆心、半径 px）
#let _grain(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: c-blue-l, stroke: 1.1pt + c-blue-s)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#fefefe"), stroke: none)

  // ===================== 电极内球形颗粒（超出框的部分随后用白色遮掉）=====================
  _grain(436, 177, 80)
  _grain(784, 166, 68)
  _grain(618, 206, 99)
  _grain(910, 155, 46.5)
  _grain(1013, 139, 43)
  _grain(955, 289, 85.5)
  _grain(777, 283, 68)
  _grain(358.5, 309.5, 63.5)
  _grain(498, 345, 75)
  _grain(665, 373, 68)
  _grain(842, 412, 68)
  _grain(987.5, 427.5, 46.5)

  // 用白色遮去电极框外的球体部分（裁剪）
  draw.rect(P(0, 0), P(376, H), fill: rgb("#fefefe"), stroke: none)
  draw.rect(P(1070, 0), P(W, H), fill: rgb("#fefefe"), stroke: none)
  draw.rect(P(376, 0), P(1070, 95), fill: rgb("#fefefe"), stroke: none)
  draw.rect(P(376, 434), P(1070, H), fill: rgb("#fefefe"), stroke: none)

  // ===================== 电极框 =====================
  draw.rect(P(376, 95), P(1070, 434), fill: none, stroke: 1pt + c-frame)

  // ===================== 界面通量箭头 =====================
  _harrow2(443, 300, 200, -1)     // e⁻ 向左（离开电极）
  _harrow2(1159, 1016, 200, -1)   // reactants 向左（进入电极）

  // ===================== 下方三行通量箭头 =====================
  // j 行（y=475，向右）
  _harrow2(410, 561, 475, 1)
  _harrow2(588, 719, 475, 1)
  _harrow2(752, 845, 475, 1)
  _harrow2(885, 946, 475, 1)
  _harrow2(991, 1035, 475, 1)
  // i 行（y=519，向右）
  _harrow2(410, 455, 519, 1)
  _harrow2(499, 560, 519, 1)
  _harrow2(600, 694, 519, 1)
  _harrow2(726, 857, 519, 1)
  _harrow2(884, 1035, 519, 1)
  // −D∇c 行（y=610，向左）
  _harrow2(455, 412, 610, -1)
  _harrow2(561, 501, 610, -1)
  _harrow2(694, 602, 610, -1)
  _harrow2(858, 728, 610, -1)
  _harrow2(1036, 885, 610, -1)

  // ===================== 右侧阳离子/阴离子通量 =====================
  _harrow2(1520, 1654, 305, 1)
  _harrow2(1652, 1513, 383, -1)

  // ===================== 文字标注 =====================
  draw.content(P(262, 51), text(size: 13.5pt)[集流体（cc）], anchor: "center")
  draw.content(P(1109, 64), text(size: 13.5pt)[间隙], anchor: "center")
  draw.content(P(1170, 170), text(size: 13.5pt)[反应物], anchor: "center")
  draw.content(P(418, 166), text(size: 13.5pt)[e#super[−]], anchor: "center")
  draw.content(P(174, 292), text(size: 13.5pt)[$nabla phi.alt = nabla c = 0$], anchor: "center")
  draw.content(P(780, 175), text(size: 13.5pt)[$Phi$], anchor: "center")
  draw.content(P(848, 215), text(size: 13.5pt)[$phi.alt$], anchor: "center")
  draw.content(P(1168, 350), text(size: 13.5pt)[$nabla Phi = 0$], anchor: "center")
  draw.content(P(1184, 404), text(size: 13.5pt)[$c = c_0$], anchor: "center")
  draw.content(P(1230, 509), text(size: 13.5pt)[$nabla dot (i + j) = 0$], anchor: "center")
  draw.content(P(1045, 476), text(size: 13.5pt)[$j$], anchor: "center")
  draw.content(P(1042, 540), text(size: 13.5pt)[$i$], anchor: "center")
  draw.content(P(1108, 606), text(size: 13.5pt)[$-D nabla c$], anchor: "center")
  draw.content(P(1595, 248), text(size: 13.5pt)[阳离子、产物], anchor: "center")
  draw.content(P(1602, 340), text(size: 13.5pt)[阴离子、反应物], anchor: "center")
})
