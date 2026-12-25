// NMF 矩阵分解示意 X = W H：基因×样本矩阵分解为 W（基因×元基因）与 H（元基因×样本）。原图 1535×1181。
#set page(width: 14cm, height: 10.771cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 14.0 / 1535
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)
#let cr(x) = int(calc.round(x))

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1535, 1181), fill: white, stroke: none)
  // 公式标题与大写矩阵名
  draw.content(P(760, 40), text(size: 8.8pt)[X=WH], anchor: "center")
  draw.content(P(325, 145), text(size: 7.2pt)[X], anchor: "center")
  draw.content(P(760, 145), text(size: 7.2pt)[W], anchor: "center")
  draw.content(P(1150, 145), text(size: 7.2pt)[H], anchor: "center")
  // X 矩阵：13 行 × 5 列，绿色
  let x0 = 150
  let y0 = 280
  let cw = 72
  let ch = 55
  for r in range(13) {
    for c in range(5) {
      // 构造出列模式：第 4 列高表达，其他列呈块状
      let v = 0.28 + 0.18 * rnd(r * 7 + c, 1)
      if c == 3 { v = 0.75 + 0.2 * rnd(r, 2) }
      if c == 1 and r >= 5 and r <= 7 { v = 0.7 }
      if c == 2 and r >= 8 and r <= 11 { v = 0.55 }
      if c == 0 and r >= 11 { v = 0.55 }
      let col = rgb(cr(170 - 150 * v), cr(230 - 90 * v), cr(165 - 120 * v))
      draw.rect(P(x0 + c * cw, y0 + r * ch), P(x0 + (c + 1) * cw, y0 + (r + 1) * ch), fill: col, stroke: 0.5pt + rgb("#e0e0e0"))
    }
  }
  // X 色标
  draw.rect(P(508, 276), P(520, 530), fill: rgb("#e8f5e3"), stroke: 0.3pt + rgb("#cccccc"))
  for k in range(8) {
    draw.rect(P(508, 530 - (k + 1) * 31), P(520, 530 - k * 31), fill: rgb(cr(230 - 210 * k / 7), cr(245 - 140 * k / 7), cr(230 - 200 * k / 7)), stroke: none)
  }
  draw.content(P(526, 280), text(size: 2.1pt)[6], anchor: "west")
  draw.content(P(526, 350), text(size: 2.1pt)[2], anchor: "west")
  draw.content(P(526, 410), text(size: 2.1pt)[0], anchor: "west")
  draw.content(P(526, 470), text(size: 2.1pt)[-2], anchor: "west")
  draw.content(P(330, 228), text(size: 3.4pt)[样本], anchor: "center")
  draw.content(P(530, 228), text(size: 3.6pt)[n], anchor: "center")
  draw.content(P(88, 640), text(size: 3.6pt, rot(-90deg, reflow: true)[基因]), anchor: "center")
  draw.content(P(88, 1010), text(size: 3.6pt)[m], anchor: "center")
  draw.content(P(330, 1050), text(size: 3.6pt)[m x n], anchor: "center")
  // 等号
  draw.content(P(560, 650), text(size: 7.8pt)[=], anchor: "center")
  // W 矩阵：13 行 × 3 列，蓝/紫 + 灰列
  let wx = 618
  let wcw = 62
  for r in range(13) {
    for c in range(3) {
      let v = rnd(r * 11 + c, 3)
      let col = if c == 0 { if v > 0.6 { rgb("#6a9fd0") } else { rgb("#d6e4f2") } }
        else if c == 1 { if v > 0.55 { rgb("#7a2a8a") } else if v > 0.3 { rgb("#b48fd0") } else { rgb("#e8e2f0") } }
        else { if v > 0.55 { rgb("#9a9a9a") } else { rgb("#c8c8c8") } }
      if r >= 9 and c == 1 { col = rgb("#5a106a") }
      if r >= 11 and c == 0 { col = rgb("#8fb8e0") }
      draw.rect(P(wx + c * wcw, y0 + r * ch), P(wx + (c + 1) * wcw, y0 + (r + 1) * ch), fill: col, stroke: 0.5pt + rgb("#e0e0e0"))
    }
  }
  // W 的灰色元基因列与粉色框
  draw.rect(P(wx + 3 * wcw, y0), P(wx + 4 * wcw, y0 + 13 * ch), stroke: 1.8pt + rgb("#e0246a"))
  // W 色标
  for k in range(7) {
    let t = k / 6
    draw.rect(P(830, 276 + k * 20), P(840, 296 + k * 20), fill: rgb(cr(240 - 120 * t), cr(232 - 170 * t), cr(245 - 110 * t)), stroke: none)
  }
  draw.content(P(846, 290), text(size: 1.8pt)[10], anchor: "west")
  draw.content(P(846, 410), text(size: 1.8pt)[4], anchor: "west")
  draw.content(P(846, 530), text(size: 1.8pt)[0], anchor: "west")
  draw.content(P(755, 1050), text(size: 3.6pt)[m x k], anchor: "center")
  // H 矩阵：3 行 × 5 列，浅蓝/深蓝
  let hx = 962
  let hcw = 54
  let hch = 46
  let hy0 = 330
  for r in range(3) {
    for c in range(5) {
      let col = if r == 0 and c == 1 { rgb("#2a6eb8") }
        else if r == 1 and c == 3 { rgb("#0b3a7a") }
        else if r == 0 { rgb("#e8eef8") }
        else if r == 1 and c == 0 { rgb("#cfe0f4") }
        else { rgb("#f4f7fb") }
      if r == 2 {
        col = if c == 3 { rgb("#3a7ac0") } else if c == 4 { rgb("#8fa8c8") } else { rgb("#9a9a9a") }
      }
      draw.rect(P(hx + c * hcw, hy0 + r * hch), P(hx + (c + 1) * hcw, hy0 + (r + 1) * hch), fill: col, stroke: 0.5pt + rgb("#e0e0e0"))
    }
  }
  // H 色标
  for k in range(7) {
    let t = k / 6
    draw.rect(P(1250, 276 + k * 16), P(1260, 292 + k * 16), fill: rgb(cr(235 - 220 * t), cr(242 - 180 * t), cr(250 - 130 * t)), stroke: none)
  }
  draw.content(P(1264, 282), text(size: 1.6pt)[0.7], anchor: "west")
  draw.content(P(1264, 380), text(size: 1.6pt)[0.1], anchor: "west")
  // 粉色高亮 H 的元基因行
  draw.rect(P(hx, hy0 + 2 * hch), P(hx + 5 * hcw, hy0 + 3 * hch), stroke: 1.8pt + rgb("#e0246a"))
  draw.content(P(1100, 520), text(size: 3.6pt)[k x n], anchor: "center")
  // 粉色标注与箭头
  draw.content(P(1085, 610), text(size: 4.7pt, fill: rgb("#e0246a"))[元基因], anchor: "center")
  draw.bezier(P(hx + 5 * hcw, hy0 + 3 * hch), P(1330, 560), P(1300, 600), P(1240, 600),
    stroke: 1.4pt + rgb("#e0246a"), mark: (end: "stealth"))
  draw.content(P(1150, 1090), text(size: 5.2pt, fill: rgb("#e0246a"))[元检测/元样本], anchor: "center")
  draw.bezier(P(wx + 4 * wcw, y0 + 13 * ch), P(830, 1090), P(880, 1120), P(920, 1090),
    stroke: 1.4pt + rgb("#e0246a"), mark: (end: "stealth"))
})
