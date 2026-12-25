// ICA 矩阵分解示意 X = S A：样本×基因矩阵分解为元基因与元分析/元样本。原图 1889×708。
#set page(width: 15cm, height: 5.621cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 15.0 / 1889
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)
#let cr(x) = int(calc.round(x))

// 绿色渐变色阶（X 矩阵）
#let gcol(v) = {
  let t = calc.max(0.0, calc.min(1.0, v))
  rgb(cr(0 + 180 * t), cr(60 + 160 * t), cr(40 + 110 * t))
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1889, 708), fill: white, stroke: none)
  // 公式标题
  draw.content(P(944, 40), text(size: 6.8pt)[X=SA], anchor: "center")
  // 列标签
  draw.content(P(330, 150), text(size: 5.4pt)[X], anchor: "center")
  draw.content(P(760, 150), text(size: 5.4pt)[S], anchor: "center")
  draw.content(P(1190, 150), text(size: 5.4pt)[A], anchor: "center")
  // X 矩阵：6 行 × 12 列（绿色）
  let x0 = 70
  let y0 = 250
  let cw = 45
  let ch = 52
  for r in range(6) {
    for c in range(12) {
      // 构造块模式：中间两行在部分列高表达（深绿）
      let v = 0.15 + 0.2 * rnd(r * 17 + c, 1)
      if (r == 1 or r == 2) and c >= 1 and c <= 5 { v = 0.75 + 0.2 * rnd(c, 2) }
      if r == 1 and c >= 9 { v = 0.85 }
      if r == 4 and c >= 5 and c <= 8 { v = 0.7 + 0.2 * rnd(c, 3) }
      draw.rect(P(x0 + c * cw, y0 + r * ch), P(x0 + (c + 1) * cw, y0 + (r + 1) * ch),
        fill: gcol(v), stroke: 0.4pt + rgb("#dddddd"))
    }
  }
  // X 矩阵的小色标
  for k in range(8) {
    draw.rect(P(x0 + k * 7, 232), P(x0 + (k + 1) * 7, 242), fill: gcol(k / 7), stroke: none)
  }
  draw.content(P(330, 190), text(size: 2.9pt)[基因], anchor: "center")
  draw.content(P(630, 190), text(size: 3.6pt)[m], anchor: "center")
  draw.content(P(40, 400), text(size: 3.2pt, rot(-90deg, reflow: true)[样本]), anchor: "center")
  draw.content(P(40, 600), text(size: 3.6pt)[n], anchor: "center")
  draw.content(P(330, 610), text(size: 3.6pt)[n x m], anchor: "center")
  // 等号
  draw.content(P(700, 430), text(size: 5.9pt)[=], anchor: "center")
  // S 矩阵：6 行 × 3 列（蓝色）+ 1 列灰
  let sx = 735
  for r in range(6) {
    for c in range(3) {
      let v = rnd(r * 5 + c, 4)
      let col = if v > 0.62 { rgb("#0b4a8a") } else if v > 0.35 { rgb("#6fa3d8") } else { rgb("#dbe8f5") }
      draw.rect(P(sx + c * 42, y0 + r * ch), P(sx + (c + 1) * 42, y0 + (r + 1) * ch),
        fill: col, stroke: 0.4pt + rgb("#dddddd"))
    }
    // 灰色元基因列
    draw.rect(P(sx + 3 * 42, y0 + r * ch), P(sx + 4 * 42, y0 + (r + 1) * ch),
      fill: rgb("#9a9a9a"), stroke: 0.4pt + rgb("#dddddd"))
  }
  // 色标
  for k in range(6) {
    let t = k / 5
    draw.rect(P(900, 248 + k * 14), P(912, 260 + k * 14), fill: rgb(cr(220 - 200 * t), cr(230 - 170 * t), cr(240 - 120 * t)), stroke: none)
  }
  draw.content(P(930, 250), text(size: 1.6pt)[1], anchor: "west")
  draw.content(P(930, 290), text(size: 1.6pt)[0], anchor: "west")
  draw.content(P(930, 320), text(size: 1.6pt)[-1], anchor: "west")
  // 粉色高亮 S 的元基因列
  draw.rect(P(sx + 3 * 42, y0), P(sx + 4 * 42, y0 + 6 * ch), stroke: 2pt + rgb("#e0246a"))
  draw.content(P(840, 610), text(size: 3.6pt)[n x k], anchor: "center")
  // A 矩阵：3 行 × 12 列（蓝色/紫色渐变）
  let ax = 1080
  let acw = 52
  let ach = 40
  for r in range(3) {
    for c in range(12) {
      let v = rnd(r * 13 + c, 5)
      let col = if r == 2 { rgb("#9a9a9a") } else if v > 0.72 { rgb("#6a2a8a") } else if v > 0.45 { rgb("#7f9fd0") } else { rgb("#d6e0f0") }
      if r == 0 and c in (4, 8, 10) { col = rgb("#7a3a9a") }
      if r == 1 and c >= 5 and c <= 10 { col = rgb("#5a1a7a") }
      draw.rect(P(ax + c * acw, y0 + r * ach), P(ax + (c + 1) * acw, y0 + (r + 1) * ach),
        fill: col, stroke: 0.4pt + rgb("#dddddd"))
    }
  }
  // 色标（右侧）
  for k in range(6) {
    let t = k / 5
    draw.rect(P(1806, 244 + k * 14), P(1818, 256 + k * 14), fill: rgb(cr(225 - 170 * t), cr(232 - 160 * t), cr(240 - 90 * t)), stroke: none)
  }
  draw.content(P(1824, 250), text(size: 1.6pt)[1.5], anchor: "west")
  draw.content(P(1824, 290), text(size: 1.6pt)[0], anchor: "west")
  draw.content(P(1824, 330), text(size: 1.6pt)[-1.5], anchor: "west")
  // 粉色高亮 A 的底部行（元基因）
  draw.rect(P(ax, y0 + 2 * ach), P(ax + 12 * acw, y0 + 3 * ach), stroke: 1.6pt + rgb("#e0246a"))
  draw.content(P(1400, 610), text(size: 3.6pt)[k x m], anchor: "center")
  // 粉色文字与弯箭头
  draw.content(P(1110, 500), text(size: 4.5pt, fill: rgb("#e0246a"))[元基因], anchor: "center")
  draw.bezier(P(sx + 168, 610), P(960, 640), P(970, 520), P(1000, 505),
    stroke: 1.6pt + rgb("#e0246a"), mark: (end: "stealth"))
  draw.content(P(1500, 650), text(size: 5.0pt, fill: rgb("#e0246a"))[元检测/元样本], anchor: "center")
  draw.bezier(P(1806, 500), P(1870, 560), P(1880, 600), P(1840, 640),
    stroke: 1.6pt + rgb("#e0246a"), mark: (end: "stealth"))
})
