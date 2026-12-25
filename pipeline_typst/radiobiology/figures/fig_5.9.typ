// =====================================================================
// 图 5.9 —— 分次放疗过程中的再氧合（Reoxygenation）与整体治疗时间
// 原图：fig_5.9.png（933×911 px）
// 纯 CeTZ 手绘：左侧有氧细胞/乏氧细胞；右侧 5 行"辐射→肿瘤团→
// 再氧合→残留肿瘤"序列（含血管、肿瘤细胞、黑色箭头、再氧合弯箭头）；
// 最右整体治疗时间括号与竖排文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 911
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 辐射三叶草
#let rad-icon(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f2d64b"), stroke: (paint: black, thickness: 1.4pt))
  for k in range(3) {
    let a0 = (-90 + k * 120 - 26) * 1deg
    let a1 = (-90 + k * 120 + 26) * 1deg
    let pts = (P(cx, cy), P(cx + r * 0.65 * calc.cos(a0), cy + r * 0.65 * calc.sin(a0)))
    for j in range(1, 7) {
      let a = a0 + (a1 - a0) * j / 6
      pts.push(P(cx + r * 0.65 * calc.cos(a), cy + r * 0.65 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: black, stroke: none)
  }
  draw.circle(P(cx, cy), radius: r * 0.18 * u, fill: black, stroke: none)
}

// 波浪形细胞（有氧：蓝紫带伪足；乏氧：粉红不规则）
#let wavy-cell(cx, cy, r, fill, core, spikes: 0) = {
  let pts = ()
  for i in range(60) {
    let a = i / 60 * 360deg
    let rr = r * (1 + 0.1 * calc.sin(5 * a) + 0.06 * calc.cos(8 * a))
    pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: fill.darken(18%))
  // 伪足
  if spikes > 0 {
    for k in range(spikes) {
      let a = k / spikes * 360deg
      let x1 = cx + (r * 0.95) * calc.cos(a)
      let y1 = cy + (r * 0.95) * calc.sin(a)
      let x2 = cx + (r * 1.35) * calc.cos(a)
      let y2 = cy + (r * 1.35) * calc.sin(a)
      draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: 7pt, cap: "round"))
    }
  }
  draw.circle(P(cx, cy), radius: r * 0.42 * u, fill: core, stroke: none)
}

// 血管（竖直粉色）
#let vessel(x, y1, y2) = {
  draw.line(P(x, y1), P(x, y2), stroke: (paint: rgb("#f0b8b0"), thickness: 10pt, cap: "round"))
  draw.line(P(x, y1), P(x, y2), stroke: (paint: rgb("#e8a0a0"), thickness: 4pt, cap: "round"))
}

// 肿瘤细胞团
#let tumor(cx, cy, scale: 1, blue: 5, pink: 5, spread: 34) = {
  let pos = (
    (-0.8, -0.4), (0, -0.8), (0.75, -0.35), (-0.55, 0.35), (0.1, 0.05),
    (0.75, 0.45), (-0.3, 0.85), (0.4, 0.85), (0.15, -0.35),
  )
  // 毛细血管网
  for k in range(4) {
    let pts = ()
    for i in range(14) {
      let t = i / 13
      pts.push(P(cx + spread * scale * (calc.cos(t * 6.28 + k) * 1.1 + 0.2 * calc.sin(t * 18)), cy + spread * scale * (calc.sin(t * 6.28 + k * 2) * 0.9)))
    }
    draw.line(..pts, stroke: (paint: rgb("#e8c0c0"), thickness: 1.2pt))
  }
  for i in range(pos.len()) {
    let (dx, dy) = pos.at(i)
    let col = if i < blue { rgb("#5a5a9a") } else { rgb("#f0b0b0") }
    let x = cx + dx * spread * scale
    let y = cy + dy * spread * scale
    // 星状小细胞
    for k in range(6) {
      let a = k * 60deg
      draw.line(P(x, y), P(x + 10 * scale * calc.cos(a), y + 10 * scale * calc.sin(a)), stroke: (paint: col.lighten(10%), thickness: 3.2pt * scale, cap: "round"))
    }
    draw.circle(P(x, y), radius: 10 * scale * u, fill: col, stroke: col.darken(15%))
    draw.circle(P(x, y), radius: 4 * scale * u, fill: col.darken(25%), stroke: none)
  }
}

// 闪电（橙色）
#let bolt(cx, top, h) = {
  draw.line(P(cx - 8, top), P(cx - 16, top + h * 0.5), P(cx - 4, top + h * 0.5), P(cx - 18, top + h), P(cx + 12, top + h * 0.4), P(cx + 2, top + h * 0.4), P(cx + 14, top), close: true, fill: rgb("#f08a2a"), stroke: none)
}

// 黑色粗右箭头
#let thick-arrow(x1, y, x2) = {
  draw.line(P(x1, y), P(x2, y), stroke: (paint: black, thickness: 7pt))
  draw.line(P(x2, y), P(x2 - 22, y - 10), stroke: (paint: black, thickness: 7pt))
  draw.line(P(x2, y), P(x2 - 22, y + 10), stroke: (paint: black, thickness: 7pt))
}

// 弯曲的 Reoxygenation 箭头（从右上行向左下行）
#let reoxy-arrow(x1, y1, x2, y2) = {
  let pts = ()
  for i in range(24) {
    let t = i / 23
    let x = x1 + (x2 - x1) * t
    let y = y1 + (y2 - y1) * t + 18 * calc.sin(t * 180deg)
    pts.push((x, y))
  }
  for i in range(pts.len() - 1) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: (paint: black, thickness: 2pt))
  }
  draw.line(P(x2, y2), P(x2 + 16, y2 - 12), stroke: (paint: black, thickness: 2pt))
  draw.line(P(x2, y2), P(x2 + 20, y2 + 2), stroke: (paint: black, thickness: 2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧两个细胞 =================
  wavy-cell(94, 232, 62, rgb("#7a7ab0"), rgb("#4a4a8a"), spikes: 12)
  T(94, 332, [有氧细胞], size: 9pt)
  wavy-cell(96, 520, 66, rgb("#f2b0b0"), rgb("#e07a80"))
  T(88, 620, [乏氧细胞], size: 9pt)

  // ================= 右侧五行序列 =================
  // 每行中心 y 与左侧肿瘤初始细胞数
  let rows = (
    (62, 5, 5),
    (252, 4, 5),
    (416, 5, 4),
    (590, 5, 3),
    (760, 4, 2),
  )
  for (ri, (cy, nb, np)) in rows.enumerate() {
    rad-icon(356, cy - 8, 28)
    bolt(404, cy - 26, 72)
    vessel(462, cy - 40, cy + 64)
    // 左侧肿瘤
    tumor(508, cy, scale: if ri == 4 { 0.72 } else { 0.92 }, blue: nb, pink: np)
    // 黑色箭头
    thick-arrow(574, cy + 16, 660)
    // 再氧合弯箭头（在箭头下方）
    reoxy-arrow(660, cy + 42, 574, cy + 42)
    T(618, cy + 30, [再氧合], size: 8.5pt, weight: "bold")
    // 右侧残留肿瘤
    vessel(684, cy - 40, cy + 64)
    tumor(740, cy, scale: if ri == 4 { 0.55 } else { 0.82 }, blue: 0, pink: if ri == 4 { 2 } else { 6 })
    // 稀疏小点
    for k in range(8) {
      let a = k * 45deg
      let rr = 46 * (if ri == 4 { 0.6 } else { 0.95 })
      draw.circle(P(742 + rr * calc.cos(a), cy + rr * calc.sin(a)), radius: 2.5 * u, fill: rgb("#b8b8c8"), stroke: none)
    }
  }
  // 最后一行补充小血管/肿瘤
  vessel(462, 730, 820)
  tumor(488, 786, scale: 0.5, blue: 3, pink: 2)

  // Reoxygenation 弧线（行间大弯箭头）
  for (y1, y2) in ((160, 350), (320, 510), (486, 660), (650, 840)) {
    let pts = ()
    for i in range(24) {
      let t = i / 23
      let x = 720 - 90 * t
      let y = y1 + (y2 - y1) * t + 12 * calc.sin(t * 180deg)
      pts.push((x, y))
    }
    for i in range(pts.len() - 1) {
      draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: (paint: black, thickness: 2pt))
    }
    draw.line(P(630, y2), P(646, y2 - 12), stroke: (paint: black, thickness: 2pt))
    draw.line(P(630, y2), P(650, y2 + 2), stroke: (paint: black, thickness: 2pt))
    draw.content(P(700, (y1 + y2) / 2 + 10), text(size: 8.5pt, weight: "bold", rotate(-35deg, reflow: true)[再氧合]), anchor: "center")
  }

  // ================= 最右括号与竖排文字 =================
  draw.line(P(892, 100), P(892, 872), stroke: (paint: black, thickness: 2.2pt))
  draw.line(P(892, 100), P(882, 100), stroke: 2.2pt)
  draw.line(P(892, 872), P(882, 872), stroke: 2.2pt)
  draw.content(P(916, 486), text(size: 10pt, rotate(90deg, reflow: true)[总放疗时间（天–周）]), anchor: "center")
})
