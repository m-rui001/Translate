// SVD 矩阵分解示意 X = U S V^T（U 为特征样本，S 奇异值对角阵，V^T 特征基因）。原图 1889×1181。
#set page(width: 15cm, height: 9.377cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 15.0 / 1889
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)
#let cr(x) = int(calc.round(x))

// 绿色系（X 矩阵）
#let gcol(v) = {
  let t = calc.max(0.0, calc.min(1.0, v))
  rgb(cr(232 - 200 * t), cr(245 - 110 * t), cr(230 - 190 * t))
}
// 紫蓝系（U 矩阵）
#let ucol(v) = {
  let t = calc.max(0.0, calc.min(1.0, v))
  if t > 0.5 { rgb(cr(160 - 80 * (t - 0.5) * 2), cr(120 - 40 * (t - 0.5) * 2), cr(190 - 10 * (t - 0.5) * 2)) }
  else { rgb(cr(180 + 50 * (0.5 - t) * 2), cr(160 + 60 * (0.5 - t) * 2), cr(225 - 35 * (0.5 - t) * 2)) }
}
// 蓝系（V^T 矩阵）
#let bcol(v) = {
  let t = calc.max(0.0, calc.min(1.0, v))
  rgb(cr(225 - 190 * t), cr(235 - 160 * t), cr(248 - 90 * t))
}
// 红系（S 矩阵）
#let rcol(v) = {
  let t = calc.max(0.0, calc.min(1.0, v))
  rgb(cr(252 - 20 * t), cr(235 - 210 * t), cr(230 - 210 * t))
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1889, 1181), fill: white, stroke: none)
  draw.content(P(944, 42), text(size: 7.7pt)[X=USV#super[T]], anchor: "center")
  // 矩阵标题
  draw.content(P(250, 135), text(size: 6.8pt)[X], anchor: "center")
  draw.content(P(670, 135), text(size: 6.8pt)[U], anchor: "center")
  draw.content(P(950, 135), text(size: 6.8pt)[S], anchor: "center")
  draw.content(P(1420, 135), text(size: 6.8pt)[V#sub[T]], anchor: "center")
  // X 矩阵 12 行 × 5 列
  let m = 12
  let n = 5
  let x0 = 62
  let y0 = 250
  let cw = 68
  let ch = 62
  for r in range(m) {
    for c in range(n) {
      let v = 0.25 + 0.15 * rnd(r * 5 + c, 1)
      // 第 4 列整体高表达；第 6 行、第 12 行有高低变化
      if c == 3 { v = 0.72 + 0.2 * rnd(r, 2) }
      if r == 5 and c == 1 { v = 0.75 }
      if r == 8 and c == 3 { v = 0.45 }
      if r == 10 and c == 2 { v = 0.8 }
      if r == 11 and c == 3 { v = 0.65 }
      if r in (1, 2, 3) and c <= 2 { v = 0.3 + 0.1 * rnd(r + c, 3) }
      draw.rect(P(x0 + c * cw, y0 + r * ch), P(x0 + (c + 1) * cw, y0 + (r + 1) * ch), fill: gcol(v), stroke: 0.5pt + rgb("#d8d8d8"))
    }
  }
  // X 色标
  for k in range(8) {
    draw.rect(P(410, 250 + k * 14), P(420, 264 + k * 14), fill: gcol(1 - k / 7), stroke: none)
  }
  draw.content(P(424, 254), text(size: 1.5pt)[6], anchor: "west")
  draw.content(P(424, 310), text(size: 1.5pt)[2], anchor: "west")
  draw.content(P(424, 365), text(size: 1.5pt)[-2], anchor: "west")
  draw.content(P(250, 220), text(size: 2.9pt)[样本], anchor: "center")
  draw.content(P(410, 205), text(size: 2.9pt)[n], anchor: "center")
  draw.content(P(28, 660), text(size: 2.9pt, rot(-90deg, reflow: true)[基因]), anchor: "center")
  draw.content(P(28, 900), text(size: 2.9pt)[m], anchor: "center")
  draw.content(P(250, 1045), text(size: 3.2pt)[m x n], anchor: "center")
  // 等号
  draw.content(P(450, 560), text(size: 6.3pt)[=], anchor: "center")
  // U 矩阵：12 行 × 5 列（紫/蓝）
  let ux = 530
  for r in range(m) {
    for c in range(n) {
      let v = rnd(r * 7 + c, 4)
      if c == 0 { v = if r < 6 { 0.18 + 0.1 * rnd(r, 5) } else { 0.55 + 0.2 * rnd(r, 6) } }
      if c == 1 { v = if r >= 6 and r <= 8 { 0.85 } else { 0.45 } }
      if c == 2 { v = if r <= 4 { 0.7 } else if r >= 9 { 0.8 } else { 0.55 } }
      if c == 3 { v = 0.35 + 0.1 * rnd(r, 7) }
      draw.rect(P(ux + c * cw, y0 + r * ch), P(ux + (c + 1) * cw, y0 + (r + 1) * ch), fill: ucol(v), stroke: 0.5pt + rgb("#d8d8d8"))
    }
    // 最右侧灰列（Eigenarrays/Eigenassays）
    draw.rect(P(ux + 5 * cw, y0 + r * ch), P(ux + 6 * cw, y0 + (r + 1) * ch), fill: rgb("#9a9aa8"), stroke: 0.5pt + rgb("#d8d8d8"))
  }
  // 粉色框与标注
  draw.rect(P(ux + 5 * cw, y0), P(ux + 6 * cw, y0 + m * ch), stroke: 2.0pt + rgb("#e0246a"))
  for k in range(6) {
    draw.rect(P(ux + 6 * cw + 8, y0 + k * 16), P(ux + 6 * cw + 16, y0 + k * 16 + 12), fill: ucol(1 - k / 5), stroke: none)
  }
  draw.content(P(ux + 6 * cw + 22, y0 + 4), text(size: 1.5pt)[0.2], anchor: "west")
  draw.content(P(ux + 6 * cw + 22, y0 + 36), text(size: 1.5pt)[0], anchor: "west")
  draw.content(P(ux + 6 * cw + 22, y0 + 60), text(size: 1.5pt)[-0.4], anchor: "west")
  draw.content(P(ux + 3 * cw, 1045), text(size: 3.2pt)[m x n], anchor: "center")
  draw.content(P(1130, 1090), text(size: 5.0pt, fill: rgb("#e0246a"))[特征数组/特征检测], anchor: "center")
  draw.bezier(P(ux + 6 * cw, y0 + m * ch), P(ux + 8 * cw, 1080), P(1180, 1060), P(1260, 1100),
    stroke: 1.4pt + rgb("#e0246a"), mark: (end: "stealth"))
  // S 矩阵 5×5 对角阵
  let sx = 1020
  let scw = 45
  let sch = 46
  for r in range(5) {
    for c in range(5) {
      let v = if r == c { (5 - r) / 5 } else { 0.02 }
      draw.rect(P(sx + c * scw, y0 + r * sch + 110), P(sx + (c + 1) * scw, y0 + (r + 1) * sch + 110), fill: rcol(v), stroke: 0.5pt + rgb("#d8d8d8"))
    }
  }
  draw.rect(P(sx, y0 + 110), P(sx + scw, y0 + sch + 110), stroke: 1.6pt + rgb("#e0246a"))
  for k in range(6) {
    draw.rect(P(sx + 5 * scw + 8, y0 + 110 + k * 16), P(sx + 5 * scw + 16, y0 + 110 + k * 16 + 12), fill: rcol(1 - k / 5), stroke: none)
  }
  draw.content(P(sx + 5 * scw + 22, y0 + 114), text(size: 1.5pt)[25], anchor: "west")
  draw.content(P(sx + 5 * scw + 22, y0 + 160), text(size: 1.5pt)[10], anchor: "west")
  draw.content(P(sx + 5 * scw + 22, y0 + 208), text(size: 1.5pt)[0], anchor: "west")
  draw.content(P(sx + 2.5 * scw, y0 + 390), text(size: 3.2pt)[n x n], anchor: "center")
  draw.content(P(1180, 590), text(size: 5.0pt, fill: rgb("#e0246a"))[奇异值], anchor: "center")
  draw.bezier(P(sx, y0 + 110), P(940, 480), P(960, 560), P(1010, 570),
    stroke: 1.4pt + rgb("#e0246a"), mark: (end: "stealth"))
  // V^T 矩阵 5×5（蓝）
  let vx = 1395
  for r in range(5) {
    for c in range(5) {
      let v = rnd(r * 5 + c, 8)
      if r == 1 and c == 1 { v = 0.95 }
      if r == 0 and c == 3 { v = 0.9 }
      if r == 3 and c == 3 { v = 0.95 }
      if r == 2 and c == 0 { v = 0.9 }
      if r == 4 and c == 2 { v = 0.22 }
      draw.rect(P(vx + c * scw, y0 + r * sch + 110), P(vx + (c + 1) * scw, y0 + (r + 1) * sch + 110), fill: bcol(v), stroke: 0.5pt + rgb("#d8d8d8"))
    }
  }
  draw.rect(P(vx, y0 + 3 * sch + 110), P(vx + 5 * scw, y0 + 4 * sch + 110), stroke: 1.8pt + rgb("#e0246a"))
  for k in range(6) {
    draw.rect(P(vx + 5 * scw + 8, y0 + 110 + k * 16), P(vx + 5 * scw + 16, y0 + 110 + k * 16 + 12), fill: bcol(1 - k / 5), stroke: none)
  }
  draw.content(P(vx + 5 * scw + 22, y0 + 114), text(size: 1.5pt)[0.8], anchor: "west")
  draw.content(P(vx + 5 * scw + 22, y0 + 160), text(size: 1.5pt)[0.2], anchor: "west")
  draw.content(P(vx + 5 * scw + 22, y0 + 208), text(size: 1.5pt)[-0.4], anchor: "west")
  draw.content(P(vx + 2.5 * scw, y0 + 390), text(size: 3.2pt)[n x n], anchor: "center")
  draw.content(P(1450, 760), text(size: 5.0pt, fill: rgb("#e0246a"))[Eigenvectors/Eigengenes], anchor: "center")
  draw.bezier(P(vx + 5 * scw, y0 + 3.5 * sch + 110), P(1600, 620), P(1610, 700), P(1500, 730),
    stroke: 1.4pt + rgb("#e0246a"), mark: (end: "stealth"))
})
