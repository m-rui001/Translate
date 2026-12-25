// =====================================================================
// 图 9.63 —— 炭化植物种子/果实显微照片（a–e）
// 原图：figures/fig_9.63.jpg（1102×179）
// 说明：白底上五组炭化/未炭化种子，每组左下注 a–e，旁附 1 mm 比例尺：
//   a 三视（正面大卵形、侧面窄、背面带纵棱）深炭黑种子，表面坑洼；
//   b 两件杯状/齿冠状碎块（顶缘齿裂，炭黑）；
//   c 一件带断颈的 oblong 种子（炭黑）；
//   d 两视（正、背面）无花果形/心形带颈种子（炭黑）；
//   e 一件浅黄褐（未炭化）近球形大种子，表面斑驳。无其他文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1102
#let H = 179
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let char = rgb("#2e2e2c")
#let charl = rgb("#6a6a66")
#let chard = rgb("#161614")
#let tan = rgb("#d2c4a8")
#let tand = rgb("#8a7a5c")

// 比例尺 1 mm（水平短线 + 两端竖刻 + 文字）
#let mmScale(x, y, len: 42) = {
  draw.line(P(x, y), P(x + len, y), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(x, y - 5), P(x, y + 4), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(x + len, y - 5), P(x + len, y + 4), stroke: (paint: ink, thickness: 0.9pt))
  draw.content(P(x + len / 2, y - 10), text(size: 6.5pt)[1 mm], anchor: "center")
}
// 组标号 a–e
#let letter(x, y, s) = draw.content(P(x, y), text(size: 8pt)[#s], anchor: "west")
// 炭化种子表面斑驳
#let mottle(x0, y0, w, h, n, seed: 0.2) = {
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + seed)
    let fy = calc.fract(i * 0.7548776 + seed * 1.7)
    let rr = 1.2 + 2.6 * calc.fract(i * 0.41)
    draw.circle(P(x0 + fx * w, y0 + fy * h), radius: rr * u,
      fill: if calc.even(i) { charl } else { chard }, stroke: none)
  }
}
// 卵形种子（正面/背面/侧面）：w, h，带不等纵棱
#let ovalSeed(cx, cy, w, h, kind: 0) = {
  // 轮廓（略尖顶/钝底）
  let pts = ()
  for k in range(20) {
    let a = k * 2 * calc.pi / 20
    let rx = w / 2 * (1 + 0.08 * calc.cos(a * 2))
    let ry = h / 2
    let px = cx + rx * calc.sin(a)
    let py = cy - ry * calc.cos(a) + (if kind == 1 { 2 } else { 0 })
    pts.push((px, py))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: char, stroke: (paint: chard, thickness: 0.8pt))
  // 表面纹理
  mottle(cx - w / 2, cy - h / 2, w, h, 30, seed: 0.15 + kind * 0.2)
  // 纵棱/裂缝（侧视与背面明显）
  if kind == 0 {
    // 正面：散点凹坑
    for i in range(10) {
      let fx = calc.fract(i * 0.6180339 + 0.35)
      let fy = calc.fract(i * 0.7548776 + 0.45)
      draw.circle(P(cx - w * 0.3 + fx * w * 0.6, cy - h * 0.34 + fy * h * 0.68), radius: (1.4 + 1.2 * fx) * u,
        fill: chard, stroke: none)
    }
    // 下部裂口暗区
    draw.hobby(P(cx - w * 0.22, cy + h * 0.24), P(cx, cy + h * 0.34), P(cx + w * 0.2, cy + h * 0.22),
      stroke: (paint: chard, thickness: 3pt))
  } else if kind == 1 {
    // 侧面：细长纵棱
    draw.hobby(P(cx, cy - h * 0.44), P(cx - 2, cy), P(cx, cy + h * 0.44), stroke: (paint: chard, thickness: 2.4pt))
    draw.hobby(P(cx - w * 0.14, cy - h * 0.34), P(cx - w * 0.16, cy + h * 0.2), stroke: (paint: charl, thickness: 1pt))
  } else {
    // 背面：两条明显纵棱
    for sgn in (-1, 1) {
      draw.hobby(P(cx + sgn * w * 0.1, cy - h * 0.44), P(cx + sgn * w * 0.14, cy), P(cx + sgn * w * 0.06, cy + h * 0.44),
        stroke: (paint: chard, thickness: 2.2pt))
    }
    draw.circle(P(cx + w * 0.16, cy - h * 0.28), radius: 4 * u, fill: rgb("#c8b888"), stroke: none)
  }
}
// 齿冠碎块（b）
#let cupFrag(cx, cy, w, h, flip: false) = {
  // 杯形（上宽下窄，顶缘齿裂）
  let pts = (
    (cx - w * 0.42, cy - h * 0.4), (cx - w * 0.34, cy - h * 0.14), (cx - w * 0.2, cy - h * 0.36),
    (cx - w * 0.08, cy - h * 0.08), (cx + w * 0.04, cy - h * 0.38), (cx + w * 0.16, cy - h * 0.12),
    (cx + w * 0.28, cy - h * 0.36), (cx + w * 0.44, cy - h * 0.32), (cx + w * 0.38, cy + h * 0.06),
    (cx + w * 0.24, cy + h * 0.38), (cx - w * 0.16, cy + h * 0.42), (cx - w * 0.36, cy + h * 0.14),
  )
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: char, stroke: (paint: chard, thickness: 0.8pt))
  mottle(cx - w / 2, cy - h / 2, w, h, 16, seed: 0.5 + (if flip { 0.2 } else { 0 }))
  // 中央深凹/断口
  draw.hobby(P(cx - w * 0.2, cy + h * 0.16), P(cx, cy + h * 0.28), P(cx + w * 0.2, cy + h * 0.14), stroke: (paint: chard, thickness: 2pt))
}
// 带断颈的 oblong 种子（c）
#let oblongSeed(cx, cy, w, h) = {
  // 主体（椭圆状，顶部左侧有断颈）
  let pts = (
    (cx - w * 0.05, cy - h * 0.3), (cx + w * 0.14, cy - h * 0.44), (cx + w * 0.3, cy - h * 0.38),
    (cx + w * 0.42, cy - h * 0.28), (cx + w * 0.46, cy - h * 0.04), (cx + w * 0.4, cy + h * 0.24),
    (cx + w * 0.2, cy + h * 0.48), (cx - w * 0.06, cy + h * 0.46), (cx - w * 0.28, cy + h * 0.34),
    (cx - w * 0.4, cy + h * 0.12), (cx - w * 0.38, cy - h * 0.14), (cx - w * 0.22, cy - h * 0.32),
  )
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: char, stroke: (paint: chard, thickness: 0.8pt))
  // 断颈（顶部约 1/3 缺口，不画；断口边线）
  draw.line(P(cx - w * 0.05, cy - h * 0.3), P(cx + w * 0.06, cy - h * 0.26), P(cx + w * 0.14, cy - h * 0.44),
    stroke: (paint: charl, thickness: 1.4pt))
  mottle(cx - w / 2, cy - h / 2, w, h, 28, seed: 0.33)
}
// 无花果形/心形带颈种子（d）
#let figSeed(cx, cy, w, h, side: 0) = {
  // 底部两圆瓣 + 上部收窄为颈，顶端平口
  let pts = (
    (cx - w * 0.24, cy - h * 0.5), (cx + w * 0.24, cy - h * 0.5), (cx + w * 0.28, cy - h * 0.3),
    (cx + w * 0.4, cy - h * 0.06), (cx + w * 0.48, cy + h * 0.14), (cx + w * 0.42, cy + h * 0.38),
    (cx + w * 0.2, cy + h * 0.5), (cx + w * 0.04, cy + h * 0.42), (cx - w * 0.06, cy + h * 0.44),
    (cx - w * 0.24, cy + h * 0.5), (cx - w * 0.42, cy + h * 0.36), (cx - w * 0.48, cy + h * 0.12),
    (cx - w * 0.38, cy - h * 0.08), (cx - w * 0.28, cy - h * 0.32),
  )
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: char, stroke: (paint: chard, thickness: 0.8pt))
  // 颈口（平口 + 断缘）
  draw.line(P(cx - w * 0.24, cy - h * 0.5), P(cx - w * 0.12, cy - h * 0.54), P(cx + w * 0.14, cy - h * 0.52),
    P(cx + w * 0.24, cy - h * 0.5), stroke: (paint: charl, thickness: 1.4pt))
  // 中线裂缝 / 表面纹理
  draw.hobby(P(cx, cy - h * 0.46), P(cx + w * 0.04, cy), P(cx, cy + h * 0.44), stroke: (paint: chard, thickness: 2.2pt))
  mottle(cx - w / 2, cy - h / 2, w, h, 30, seed: 0.22 + side * 0.3)
}
// 未炭化浅色大种子（e）
#let paleSeed(cx, cy, w, h) = {
  let pts = ()
  for k in range(22) {
    let a = k * 2 * calc.pi / 22
    let f = 1 + 0.05 * calc.sin(3 * a + 0.6) + 0.03 * calc.cos(5 * a)
    pts.push((cx + w / 2 * f * calc.cos(a), cy + h / 2 * f * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: tan, stroke: (paint: tand, thickness: 0.8pt))
  // 表面斑驳（深浅）
  for i in range(46) {
    let fx = calc.fract(i * 0.6180339 + 0.11)
    let fy = calc.fract(i * 0.7548776 + 0.42)
    let rr = 2 + 5 * calc.fract(i * 0.37)
    draw.circle(P(cx - w * 0.44 + fx * w * 0.88, cy - h * 0.42 + fy * h * 0.84), radius: rr * u,
      fill: if calc.even(i) { rgb("#bfae90") } else { rgb("#e2d6be") }, stroke: none)
  }
  // 深色纵纹/附着物（顶部偏右暗带）
  draw.hobby(P(cx - w * 0.1, cy - h * 0.42), P(cx + w * 0.12, cy - h * 0.2), P(cx + w * 0.2, cy + h * 0.12),
    stroke: (paint: rgb("#8a7a5c"), thickness: 3pt))
  draw.hobby(P(cx - w * 0.34, cy - h * 0.18), P(cx - w * 0.24, cy), P(cx - w * 0.16, cy + h * 0.26),
    stroke: (paint: rgb("#a8987a"), thickness: 2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a：三视卵形种子 =================
  ovalSeed(30, 76, 44, 108, kind: 0)
  ovalSeed(96, 74, 28, 112, kind: 1)
  ovalSeed(160, 76, 48, 112, kind: 2)
  letter(8, 162, "a")
  mmScale(58, 152, len: 42)

  // ================= b：两件齿冠碎块 =================
  cupFrag(250, 100, 50, 46, flip: false)
  cupFrag(312, 100, 48, 46, flip: true)
  letter(222, 162, "b")
  mmScale(300, 152, len: 42)

  // ================= c：带断颈 oblong 种子 =================
  oblongSeed(470, 88, 40, 116)
  letter(436, 162, "c")
  mmScale(486, 152, len: 42)

  // ================= d：两视无花果形种子 =================
  figSeed(618, 90, 58, 120, side: 0)
  figSeed(700, 90, 58, 120, side: 1)
  letter(580, 162, "d")
  mmScale(646, 152, len: 42)

  // ================= e：浅色未炭化大种子 =================
  paleSeed(960, 84, 190, 152)
  letter(834, 166, "e")
  mmScale(1010, 154, len: 42)
})
