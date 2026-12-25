// 图 9.2 六个 Anisakis pegreffii 种群间成对 Fst / FST 矩阵热图（含东北大西洋 NEA 种群）
// 左下蓝色三角为微卫星位点 Fst，右上红色三角为 cox2 mtDNA 序列 FST；
// 对角线留白；星号标注显著值（蓝格白星、红格黑星）；仅左上三个浅粉格不显著。
#set page(width: 13.6cm, height: 5.870cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1675
#let H = 723
#let u = 13.6cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 7.6pt, fill: black, anchor: "center") = draw.content(P(x, y), text(size: size, fill: fill, body), anchor: anchor)

#context canvas({
  draw.rect((0pt, 0pt), (13.6cm, -5.870cm), fill: white, stroke: none)

  // ---------- 版式常量（按原图像素量取） ----------
  let gx0 = 444.0
  let gy0 = 45.0
  let cw = 204.5      // (1671-444)/6
  let ch = 92.17      // (598-45)/6
  let n = 6
  let names = ([爱奥尼亚海 (IOS)], [亚得里亚海 (ADS)], [第勒尼安海 (TYS)],
               [东北大西洋沿岸 (NEA)], [新西兰沿岸 (NZ)], [阿根廷沿岸 (AR)])
  let codes = ("IOS", "ADS", "TYS", "NEA", "NZ", "AR")

  // 由原图逐格取样的颜色矩阵（行=纵轴，列=横轴）
  let blue = (
    (none, none, none, none, none, none),
    (rgb(77, 164, 209), none, none, none, none, none),
    (rgb(77, 164, 209), rgb(76, 162, 209), none, none, none, none),
    (rgb(26, 137, 193), rgb(28, 139, 193), rgb(24, 133, 188), none, none, none),
    (rgb(21, 106, 160), rgb(22, 102, 155), rgb(21, 120, 177), rgb(34, 74, 123), none, none),
    (rgb(26, 92, 142), rgb(27, 87, 137), rgb(21, 114, 168), rgb(40, 61, 108), rgb(22, 115, 169), none),
  )
  let red = (
    (none, rgb(249, 184, 180), rgb(249, 184, 180), rgb(220, 121, 113), rgb(184, 47, 38), rgb(206, 93, 85)),
    (none, none, rgb(249, 184, 180), rgb(212, 101, 92), rgb(170, 32, 19), rgb(197, 79, 69)),
    (none, none, none, rgb(221, 124, 117), rgb(179, 38, 28), rgb(200, 82, 72)),
    (none, none, none, none, rgb(187, 55, 44), rgb(182, 48, 36)),
    (none, none, none, none, none, rgb(209, 96, 88)),
    (none, none, none, none, none, none),
  )
  // 不显著（无星号）的格：仅右上三个浅粉格 (列, 行)
  let no-star = ((1, 0), (2, 0), (2, 1))

  // ---------- 列标题 ----------
  for i in range(n) { T(gx0 + (i + 0.5) * cw, 16, codes.at(i), size: 8.2pt) }
  // ---------- 行标题 ----------
  for j in range(n) { T(gx0 - 14, gy0 + (j + 0.5) * ch - 2, names.at(j), size: 9.2pt, anchor: "east") }

  // ---------- 色格 ----------
  for j in range(n) {
    for i in range(n) {
      let c = if i > j { red.at(j).at(i) } else if i < j { blue.at(j).at(i) } else { none }
      let x = gx0 + i * cw
      let y = gy0 + j * ch
      draw.rect(P(x, y), P(x + cw, y + ch), fill: if c == none { white } else { c }, stroke: none)
    }
  }

  // 细分隔线（浅灰）与外框
  for i in range(n + 1) {
    draw.line(P(gx0 + i * cw, gy0), P(gx0 + i * cw, gy0 + n * ch), stroke: (paint: rgb(232, 232, 232), thickness: 0.5pt))
  }
  for j in range(n + 1) {
    draw.line(P(gx0, gy0 + j * ch), P(gx0 + n * cw, gy0 + j * ch), stroke: (paint: rgb(232, 232, 232), thickness: 0.5pt))
  }
  draw.rect(P(gx0, gy0), P(gx0 + n * cw, gy0 + n * ch), stroke: (paint: rgb(150, 150, 150), thickness: 0.9pt))

  // ---------- 显著性星号 ----------
  for j in range(n) {
    for i in range(n) {
      if i == j { continue }
      if (i == 1 and j == 0) or (i == 2 and j == 0) or (i == 2 and j == 1) { continue }
      let cx = gx0 + (i + 0.5) * cw
      let cy = gy0 + (j + 0.5) * ch
      let col = if i < j { white } else { black }
      draw.content(P(cx, cy), text(size: 8pt, fill: col, "*"))
    }
  }

  // ---------- 底部双色标（蓝：微卫星 Fst 0–0,08；红：cox2 FST 0–0,2） ----------
  let bar-y = 648.0
  let bar-h = 30.0
  let bx0 = 449.0
  let bx1 = 1010.0
  let rx0 = 1074.0
  let rx1 = 1634.0
  let hgrad(x0, x1, y0, y1, c0, c1) = {
    let m = 300
    let a = c0.components()
    let b = c1.components()
    for k in range(m) {
      let t = k / (m - 1)
      let col = rgb(a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * t, a.at(2) + (b.at(2) - a.at(2)) * t)
      draw.rect(P(x0 + (x1 - x0) * k / m, y0), P(x0 + (x1 - x0) * (k + 1) / m + 2.5, y1), fill: col, stroke: none)
    }
    draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: rgb(160, 160, 160), thickness: 0.6pt))
  }
  hgrad(bx0, bx1, bar-y, bar-y + bar-h, rgb(80, 169, 208), rgb(35, 52, 115))
  hgrad(rx0, rx1, bar-y, bar-y + bar-h, rgb(250, 178, 174), rgb(178, 34, 23))

  for (x, t, is-right) in ((bx0, [0], false), (bx1, [0,08], true), (rx0, [0], false), (rx1, [0,2], true)) {
    draw.line(P(x, bar-y + bar-h), P(x, bar-y + bar-h + 14), stroke: (paint: rgb(60, 60, 60), thickness: 0.7pt))
    if is-right { T(x + 14, bar-y + bar-h + 34, t, size: 6.4pt, anchor: "east") } else { T(x, bar-y + bar-h + 34, t, size: 6.4pt) }
  }
})
