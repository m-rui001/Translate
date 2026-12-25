// 图 3.5：多孔电极的宏观均匀化表示——左侧实际多孔结构与右侧连续介质模型
// 左：颗粒堆积的多孔电极，电子 e⁻ 沿固相（Φ）向左导出，离子/反应物/产物沿液相（ϕ）向右输运；
// 中：粗箭头表示从微观结构到连续介质模型的过渡；
// 右：沿 x 方向的电势分布 Φ(x)（缓降）与 ϕ(x)（陡降）。原图 1896 × 443 px
#set page(width: 19cm, height: 19 * 443 / 1896 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1896
#let H = 443
#let CW = 19
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue-l = rgb("#bcd6ed")
#let c-blue = rgb("#6ea6ce")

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

// 箭头（from → tip，像素坐标）
#let _arrow(from, tip, col, half: 8, len: 18, thickness: 1.4pt) = {
  let dx = tip.at(0) - from.at(0)
  let dy = tip.at(1) - from.at(1)
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  draw.line(P(from.at(0), from.at(1)), P(tip.at(0) - ux * len, tip.at(1) - uy * len), stroke: thickness + col)
  _head(tip, (ux, uy), len, half, col)
}

// 左框内的颗粒（Hough 圆检测后按原图位置整理：x,y,r）
#let grains = (
  (150, 134, 13), (200, 132, 25), (262, 134, 24), (316, 140, 24), (404, 142, 22),
  (430, 144, 24), (484, 146, 25), (540, 130, 25), (650, 128, 12), (162, 178, 23),
  (180, 172, 25), (222, 164, 24), (288, 184, 24), (354, 184, 25), (450, 186, 25),
  (522, 184, 24), (570, 196, 24), (578, 160, 25), (634, 166, 25), (650, 162, 18),
  (158, 222, 14), (190, 212, 15), (236, 214, 24), (318, 232, 25), (360, 232, 17),
  (400, 230, 25), (444, 218, 22), (492, 226, 25), (536, 228, 17), (616, 206, 22),
  (656, 214, 15), (150, 252, 17), (188, 262, 14), (238, 254, 24), (298, 278, 25),
  (368, 268, 25), (408, 256, 20), (432, 260, 23), (458, 264, 25), (518, 266, 25),
  (572, 248, 24), (618, 258, 14), (658, 250, 15), (166, 298, 25), (234, 300, 24),
  (332, 316, 23), (412, 296, 24), (484, 314, 22), (574, 304, 24), (628, 304, 20),
  (644, 300, 24), (160, 344, 15), (214, 336, 22), (276, 332, 24), (380, 342, 24),
  (438, 346, 24), (534, 320, 24), (596, 342, 22), (650, 340, 14),
)

// 右框内 Φ(x) 曲线（浅蓝，缓降）
#let phiX-pts = (
  (1199, 132), (1260, 138.5), (1320, 144), (1380, 149), (1440, 153),
  (1500, 157), (1560, 160), (1620, 162), (1680, 163.5), (1734, 164.5),
)

// 右框内 ϕ(x) 曲线（浅蓝，陡降）
#let phix-pts = (
  (1199, 212), (1260, 214), (1320, 219.5), (1380, 228), (1440, 240),
  (1500, 256), (1560, 275), (1620, 298), (1680, 325.5), (1734, 353),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 左：多孔电极框与颗粒 =====================
  draw.rect(P(140, 122), P(676, 357), fill: white, stroke: none)
  for (cx, cy, r) in grains {
    draw.circle(P(cx, cy), radius: r * u, fill: c-blue-l, stroke: 1pt + c-blue)
  }
  // 用白色遮掉框外颗粒（裁剪）
  draw.rect(P(0, 0), P(140, H), fill: white, stroke: none)
  draw.rect(P(676, 0), P(1070, H), fill: white, stroke: none)
  draw.rect(P(140, 0), P(676, 122), fill: white, stroke: none)
  draw.rect(P(140, 357), P(676, 380), fill: white, stroke: none)
  draw.rect(P(140, 122), P(676, 357), fill: none, stroke: 1pt + c-ink)

  // ===================== 左框内外的波浪形传输路径 =====================
  // 平滑波动曲线：从 (x0,y0) 到 (x1,y1)，叠加正弦扰动并在两端收拢
  let _wavy(x0, y0, x1, y1, amp, wl, phase) = {
    let out = ()
    let n = 48
    for i in range(n + 1) {
      let t = i / n
      let x = x0 + (x1 - x0) * t
      let env = 0.25 + 0.75 * calc.sin(calc.pi * t)
      let y = y0 + (y1 - y0) * t + amp * env * calc.sin(phase + (x - x0) / wl * 6.2832)
      out.push(P(x, y))
    }
    out
  }
  // 电子路径（黑色平滑波浪线，向左导出）
  draw.line(.._wavy(650, 160, 200, 142, 24, 88, 0.4), stroke: 2pt + c-ink)
  _arrow((198, 142), (108, 142), c-ink, half: 9, len: 20, thickness: 2pt)
  // 离子/反应物/产物路径（从右向左进入多孔电极，带下指箭头）
  draw.line(.._wavy(605, 238, 400, 262, 22, 86, 1.1), stroke: 2pt + c-ink)
  _arrow((402, 262), (378, 304), c-ink, half: 9, len: 20, thickness: 2pt)

  // ===================== Φ 与 ϕ 的指示箭头 =====================
  _arrow((432, 72), (320, 130), half: 8, len: 18, c-ink, thickness: 1.6pt)
  _arrow((720, 92), (610, 152), half: 8, len: 18, c-ink, thickness: 1.6pt)

  // ===================== 中部宏观化粗箭头 =====================
  _arrow((1028, 237.5), (1145, 237.5), half: 9, len: 20, c-ink, thickness: 2pt)

  // ===================== 右：连续介质模型框与曲线 =====================
  draw.rect(P(1198, 122), P(1734, 357), fill: white, stroke: 1pt + c-ink)
  draw.line(..phiX-pts.map(((x, y)) => P(x, y)), stroke: 3pt + c-blue-l)
  draw.line(..phix-pts.map(((x, y)) => P(x, y)), stroke: 3pt + c-blue-l)

  // ===================== 底部 x 方向箭头 =====================
  _arrow((1730, 386), (1574, 386), half: 9, len: 20, c-ink, thickness: 1.8pt)

  // ===================== 文字 =====================
  draw.content(P(56, 134), text(size: 14.5pt)[e#super[−]], anchor: "center")
  draw.content(P(405, 48), text(size: 14.5pt)[$Phi$], anchor: "center")
  draw.content(P(716, 62), text(size: 14.5pt)[$phi.alt$], anchor: "center")
  draw.content(P(785, 178), text(size: 14.5pt)[离子、], anchor: "center")
  draw.content(P(824, 240), text(size: 14.5pt)[反应物、], anchor: "center")
  draw.content(P(831, 297), text(size: 14.5pt)[产物], anchor: "center")
  draw.content(P(1807, 184), text(size: 14.5pt)[$Phi(x)$], anchor: "center")
  draw.content(P(1807, 310), text(size: 14.5pt)[$phi.alt(x)$], anchor: "center")
  draw.content(P(1543, 399), text(size: 14.5pt)[$x$], anchor: "center")
})
