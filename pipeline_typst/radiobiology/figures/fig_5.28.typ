// =====================================================================
// 图 5.28 —— 肿瘤微环境、癌细胞干性、衰老增殖与放射耐受（RADIORESISTANCE）
// 原图：fig_5.28.png（1248×835 px）
// 纯 CeTZ 手绘：放射线/照射→抑凋亡/修复/低 ROS/慢增殖→癌细胞干性、
// 肿瘤微环境与促炎细胞因子/乏氧两条通路汇入紫色 RADIORESISTANCE 椭圆；
// 下方凋亡分支与图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 835
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 细胞团（一簇粉色/橙色圆）
#let cellcluster(cx, cy, scale: 1, orange: 0, n: 9, spread: 55, r: 24) = {
  // 底层浅粉色大轮廓
  draw.circle(P(cx, cy), radius: spread * 1.25 * scale * u, fill: rgb("#f7d3d3"), stroke: none)
  let positions = (
    (-0.55, -0.35), (0.05, -0.55), (0.6, -0.3), (-0.65, 0.25), (-0.05, 0.05),
    (0.6, 0.35), (-0.3, 0.65), (0.3, 0.7), (0.0, -0.15),
  )
  for i in range(positions.len()) {
    let (dx, dy) = positions.at(i)
    let col = if i < orange { rgb("#f2b56a") } else { rgb("#ea8a8a") }
    draw.circle(P(cx + dx * spread * scale, cy + dy * spread * scale), radius: r * scale * u, fill: col, stroke: rgb("#d06a6a"))
    draw.circle(P(cx + dx * spread * scale, cy + dy * spread * scale), radius: r * 0.42 * scale * u, fill: rgb("#c05a5a"), stroke: none)
  }
}

// 闪电（红色放射标识）
#let lightning(cx, top, h) = {
  draw.line(P(cx - 6, top), P(cx - 18, top + h * 0.45), P(cx - 4, top + h * 0.45), P(cx - 14, top + h), P(cx + 12, top + h * 0.38), P(cx - 2, top + h * 0.38), P(cx + 8, top), close: true, fill: rgb("#d93030"), stroke: none)
}

// 黑色直角大括号（两侧汇合到中心）
#let brace(y1, y2, xl, xr, midx) = {
  let xl2 = xl + 20
  let xr2 = xr - 20
  draw.line(P(xl, y1), P(xl, y1 + 28), P(xl2, y1 + 28), P(xl2, y2), P(xl2 + 26, y2 + 58), stroke: (paint: rgb("#3a3a3a"), thickness: 1.8pt))
  draw.line(P(xr, y1), P(xr, y1 + 28), P(xr2, y1 + 28), P(xr2, y2), P(xr2 - 26, y2 + 58), stroke: (paint: rgb("#3a3a3a"), thickness: 1.8pt))
  // 中间尖
  draw.line(P(xl2 + 26, y2 + 58), P(midx, y2 + 80), P(xr2 - 26, y2 + 58), stroke: (paint: rgb("#3a3a3a"), thickness: 1.8pt))
}

// 细黑箭头
#let arr(x1, y1, x2, y2, thick: 1.8pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#3a3a3a"), thickness: thick))
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  draw.line(P(x2, y2), P(x2 - ux * 18 + nx * 8, y2 - uy * 18 + ny * 8), stroke: (paint: rgb("#3a3a3a"), thickness: thick))
  draw.line(P(x2, y2), P(x2 - ux * 18 - nx * 8, y2 - uy * 18 - ny * 8), stroke: (paint: rgb("#3a3a3a"), thickness: thick))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：放疗与细胞命运 =================
  cellcluster(92, 386, scale: 1.0, orange: 1, spread: 55, r: 23)
  cellcluster(436, 390, scale: 1.0, orange: 2, spread: 55, r: 23)
  lightning(224, 236, 56)
  // 竖线与横线（照射路径）
  draw.line(P(240, 218), P(240, 374), stroke: (paint: rgb("#3a3a3a"), thickness: 2pt))
  draw.line(P(210, 378), P(360, 378), stroke: (paint: rgb("#3a3a3a"), thickness: 2pt))
  arr(360, 378, 405, 384)
  // 虚线向下 → 凋亡
  let dpts = ()
  for i in range(12) {
    let t = i / 11
    dpts.push((270 + 36 * t + 10 * calc.sin(t * 540deg), 396 + t * 128))
  }
  for i in range(0, 11, step: 2) {
    draw.line(P(dpts.at(i).at(0), dpts.at(i).at(1)), P(dpts.at(i + 1).at(0), dpts.at(i + 1).at(1)), stroke: (paint: rgb("#3a3a3a"), thickness: 1.8pt))
  }
  arr(292, 500, 250, 520, thick: 1.4pt)
  // 死亡/凋亡碎片（不规则粉色碎片）
  cellcluster(208, 588, scale: 0.7, spread: 42, r: 20)
  T(208, 665, [凋亡], size: 11pt)
  draw.line(P(196, 688), P(196, 760), P(236, 760), stroke: (paint: rgb("#3a3a3a"), thickness: 2pt))
  arr(236, 760, 262, 760)
  // 凋亡小体（多个小碎片）
  for (dx, dy, rx, ry) in ((0, 0, 24, 20), (-38, -18, 14, 12), (34, -28, 16, 12), (44, 8, 18, 14), (-30, 28, 16, 13), (18, 34, 22, 14), (-8, -44, 12, 10), (56, -6, 10, 8)) {
    let pts = ()
    for i in range(12) {
      let a = i / 12 * 360deg
      pts.push(P(380 + dx + rx * calc.cos(a) * (1 + 0.15 * calc.sin(3 * a)), 760 + dy + ry * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#ef9a9a"), stroke: rgb("#d06a6a"))
  }
  T(456, 838, [凋亡], size: 0pt)
  // 向上箭头：去分化/干性
  arr(444, 286, 444, 168)
  cellcluster(446, 86, scale: 0.72, orange: 9, spread: 52, r: 22)

  // 弧形箭头（右上）
  let arcpts = ()
  for i in range(20) {
    let t = i / 19
    let x = 500 + t * 166
    let y = 78 + t * 92 + 12 * calc.sin(t * 180deg)
    arcpts.push((x, y))
  }
  for i in range(arcpts.len() - 1) {
    draw.line(P(arcpts.at(i).at(0), arcpts.at(i).at(1)), P(arcpts.at(i + 1).at(0), arcpts.at(i + 1).at(1)), stroke: (paint: rgb("#3a3a3a"), thickness: 2pt))
  }
  arr(650, 160, 674, 200, thick: 1.4pt)

  // ================= 中上：低 ROS 等机制文字 =================
  let lines = (
    "低 ROS 水平",
    "促凋亡通路减弱",
    "抗凋亡通路增强",
    "DNA 损伤修复增强",
    "增殖缓慢",
  )
  let yy = 150
  for ln in lines {
    T(688, yy, ln, size: 9.5pt)
    yy += 24
  }

  // ================= 右上：肿瘤微环境 =================
  T(1000, 18, [肿瘤], size: 10pt)
  T(1000, 40, [微环境], size: 10pt)
  arr(1012, 78, 1012, 178)
  T(1010, 232, [促炎细胞因子], size: 9.5pt)
  T(1010, 268, [乏氧], size: 10pt)
  draw.line(P(1012, 292), P(1012, 380), stroke: (paint: rgb("#3a3a3a"), thickness: 1.8pt))

  // ================= 大括号汇合 =================
  draw.line(P(690, 296), P(690, 384), P(716, 384), stroke: (paint: rgb("#3a3a3a"), thickness: 1.8pt))
  arr(690, 296, 690, 276, thick: 1.4pt)
  draw.line(P(716, 384), P(716, 452), stroke: (paint: rgb("#3a3a3a"), thickness: 1.8pt))
  draw.line(P(716, 452), P(858, 466), stroke: (paint: rgb("#3a3a3a"), thickness: 1.8pt))
  draw.line(P(860, 452), P(1012, 384), stroke: (paint: rgb("#3a3a3a"), thickness: 1.8pt))
  // 括号顶部另一点
  draw.line(P(858, 466), P(860, 468), stroke: (paint: rgb("#3a3a3a"), thickness: 1.8pt))

  // ================= 紫色 RADIORESISTANCE 椭圆 =================
  let pts = ()
  for i in range(80) {
    let a = i / 80 * 360deg
    pts.push(P(892 + 185 * calc.cos(a), 588 + 106 * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: rgb("#8e3a9e"), stroke: none)
  T(892, 586, [放射抗拒], size: 13pt, fill: white, weight: "bold")

  // ================= 图例 =================
  lightning(662, 776, 40)
  T(704, 800, [电离辐射], size: 8.5pt, anchor: "west")
  draw.circle(P(880, 796), radius: 10 * u, fill: rgb("#ea8a8a"), stroke: rgb("#d06a6a"))
  draw.circle(P(880, 796), radius: 5 * u, fill: rgb("#d06a6a"), stroke: none)
  T(900, 800, [癌细胞], size: 8.5pt, anchor: "west")
  draw.circle(P(1002, 796), radius: 10 * u, fill: rgb("#f2b56a"), stroke: rgb("#d09a4a"))
  draw.circle(P(1002, 796), radius: 5 * u, fill: rgb("#d99a4a"), stroke: none)
  T(1022, 800, [肿瘤干细胞], size: 8.5pt, anchor: "west")
})
