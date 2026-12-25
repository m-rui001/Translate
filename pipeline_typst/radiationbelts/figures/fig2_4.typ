// =====================================================================
// 图 2.4 —— 高能粒子 Alfvén 层的形成（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig2_4.png（1161×460 px）
// 左：正热粒子（+）形成的 Alfvén 层；右：负热粒子（−）形成的 Alfvén 层。
// 图中虚线为磁层顶，实线为经向磁力线（带箭头指向左/尾侧），地球位于中央。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 1161
#let H = 460
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

// 单个面板：sign 为 +1（正粒子）或 -1（负粒子）
#let panel(ox, sign: 1) = {
  let ex = ox + 190
  let ey = 232
  // 磁层顶虚线
  curve(((ox + 5, ey), (ox + 10, ey - 90), (ox + 55, ey - 165), (ox + 130, ey - 205),
         (ox + 260, ey - 220), (ox + 480, ey - 222)), u, color: ink, w: lw(1.3, u), dash: (3pt, 2.5pt))
  curve(((ox + 5, ey), (ox + 10, ey + 90), (ox + 55, ey + 165), (ox + 130, ey + 205),
         (ox + 260, ey + 220), (ox + 480, ey + 222)), u, color: ink, w: lw(1.3, u), dash: (3pt, 2.5pt))

  // 受扰动的闭合磁场线（围绕地球的 Alfvén 层）：由内向外 3 条
  let ring(rx, ry, bulge) = {
    let ps = ()
    for k in range(0, 61) {
      let t = k / 60 * 2 * calc.pi
      let x = ex + rx * calc.cos(t) + bulge * calc.exp(-((calc.cos(t) - 1) * 2) * 2) * 0
      let y = ey + ry * calc.sin(t)
      ps.push((x, y))
    }
    ps
  }
  // 内层圆
  for rr in (42, 62, 84) {
    oval(ex, ey, rr, rr, u, fill: none, color: ink, w: lw(1.1, u))
  }

  // 开放磁力线：从 Alfvén 层延伸到尾部（右侧），在 Alfvén 层处压缩/膨胀
  let ylines = (-180, -120, -72, 72, 120, 180)
  for k in range(0, ylines.len()) {
    let yy = ylines.at(k)
    let bulge = if sign > 0 { -24 } else { 24 }
    let pts = if yy < 0 {
      ((ex + 40, ey + yy + 18), (ex + 68, ey + yy * 0.82 + bulge * 0.2), (ex + 115, ey + yy * 0.68 + bulge),
                (ex + 190, ey + yy * 0.8), (ox + 450, ey + yy * 0.9 + (if yy == -180 { -40 } else { 0 })))
    } else {
      ((ex + 40, ey + yy - 18), (ex + 68, ey + yy * 0.82 - bulge * 0.2), (ex + 115, ey + yy * 0.68 - bulge),
                (ex + 190, ey + yy * 0.8), (ox + 450, ey + yy * 0.9 + (if yy == 180 { 40 } else { 0 })))
    }
    curve(pts, u, color: ink, w: lw(1.0, u))
    // 箭头：在左端指向磁层顶/向日侧
    let a = pts.at(0)
    let b = (a.at(0) - 22, a.at(1) - 2)
    arrow(a, b, u, color: ink, w: lw(1.0, u), scale: 0.7)
  }
  // 中央水平开放线（从 Alfvén 层出发）
  curve(((ex + 84, ey), (ex + 180, ey), (ox + 450, ey)), u, color: ink, w: lw(1.0, u))

  // 地球（半黑）
  circ(ex, ey, 18, u, fill: white, color: ink, w: lw(1.1, u))
  let half = ()
  for k in range(0, 19) {
    let a = -90deg + k * 10deg
    half.push((ex + 18 * calc.cos(a), ey + 18 * calc.sin(a)))
  }
  poly(half, u, fill: ink, color: ink, w: 0.1pt)

  // 符号圈
  let sx = if sign > 0 { ex - 112 } else { ex - 85 }
  let sy = if sign > 0 { ey - 88 } else { ey + 105 }
  circ(sx, sy, 17, u, fill: white, color: ink, w: lw(1.2, u))
  draw.content(P(sx, sy, u), anchor: "center", text(font: pfont, size: 16pt)[#(if sign > 0 { "+" } else { "−" })])

  // Alfvén 层标注与箭头：左右两面板分别置于右上/右下，避免压字
  let al-y = if sign > 0 { ey - 110 } else { ey - 95 }
  let al-x = if sign > 0 { ox + 330 } else { ox + 350 }
  draw.content(P(al-x, al-y, u), anchor: "center", text(font: sfont, size: 15pt)[Alfvén 层])
  arrow((al-x - 45, al-y + 18), (ex + 58, al-y + (if sign > 0 { 82 } else { 22 })), u,
    color: ink, w: lw(1.0, u), scale: 0.8)

  // 粒子文字
  let py = if sign > 0 { ey + 35 } else { ey + 45 }
  draw.content(P(ox + 340, py, u), anchor: "center", text(font: sfont, size: 15pt)[#(if sign > 0 { "正" } else { "负" })])
  draw.content(P(ox + 340, py + 34, u), anchor: "center", text(font: sfont, size: 15pt)[热粒子])
}

#canvas({
  bg(W, H, u)
  panel(0, sign: 1)
  panel(640, sign: -1)
})
