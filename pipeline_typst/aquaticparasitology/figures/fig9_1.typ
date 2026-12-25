// 图 9.1 六个 Anisakis pegreffii 种群间成对 Fst 值矩阵热图
// 下三角（蓝色）为微卫星位点 Fst，上三角（红色）为 cox2 mtDNA 序列 FST；
// 对角线为白色；星号表示显著值（蓝色格用白星，红色格用黑星）。
#set page(width: 13.6cm, height: 6.092cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 748
#let u = 13.6cm / W
// 像素坐标（左上原点，y 向下）→ CeTZ 坐标
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 7.6pt, fill: black, anchor: "center") = draw.content(P(x, y), text(size: size, fill: fill, body), anchor: anchor)

#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect((0pt, 0pt), (13.6cm, -6.092cm), fill: white, stroke: none)

  // ---------- 版式常量（由原图逐像素量取） ----------
  let gx0 = 391.0      // 矩阵左边界
  let gy0 = 46.0       // 矩阵上边界
  let cw = 212.67      // 每列宽 (1667-391)/6
  let ch = 96.0        // 每行高 (622-46)/6
  let n = 6
  let names = ([爱奥尼亚海 (IOS)], [亚得里亚海 (ADS)], [第勒尼安海 (TYS)],
               [伊比利亚大西洋沿岸 (IA)], [新西兰沿岸 (NZ)], [阿根廷沿岸 (AR)])
  let codes = ("IOS", "ADS", "TYS", "IA", "NZ", "AR")

  // 由原图取样的成对 Fst 矩阵（行=纵轴种群，列=横轴种群；对角线留空）
  // 下三角：微卫星 Fst（蓝）；上三角：cox2 FST（红）
  let blue = (
    (none, none, none, none, none, none),
    (rgb(81, 162, 205), none, none, none, none, none),
    (rgb(81, 162, 205), rgb(80, 161, 204), none, none, none, none),
    (rgb(31, 136, 191), rgb(35, 138, 193), rgb(27, 134, 189), none, none, none),
    (rgb(25, 106, 161), rgb(28, 101, 156), rgb(25, 120, 176), rgb(39, 77, 124), none, none),
    (rgb(32, 92, 144), rgb(32, 88, 139), rgb(25, 114, 170), rgb(49, 67, 115), rgb(27, 114, 170), none),
  )
  let red = (
    (none, rgb(249, 184, 180), rgb(249, 184, 180), rgb(221, 121, 114), rgb(184, 47, 38), rgb(206, 94, 88)),
    (none, none, rgb(249, 184, 180), rgb(212, 101, 92), rgb(171, 35, 21), rgb(197, 79, 69)),
    (none, none, none, rgb(221, 124, 117), rgb(179, 38, 28), rgb(200, 82, 72)),
    (none, none, none, none, rgb(187, 55, 44), rgb(183, 49, 37)),
    (none, none, none, none, none, rgb(208, 95, 87)),
    (none, none, none, none, none, none),
  )
  // 显著星号所在格：除左上角 3 个浅粉格 (IOS-ADS, IOS-TYS, ADS-TYS) 外全部显著
  let no-star = ((1, 0), (2, 0), (2, 1))  // (列, 行)

  // ---------- 列标题（顶部） ----------
  for i in range(n) {
    T(gx0 + (i + 0.5) * cw, 16, codes.at(i), size: 8.2pt)
  }
  // ---------- 行标题（左侧，右对齐） ----------
  for j in range(n) {
    T(gx0 - 14, gy0 + (j + 0.5) * ch - 2, names.at(j), size: 7.2pt, anchor: "east")
  }

  // ---------- 热图色格 ----------
  for j in range(n) {
    for i in range(n) {
      let c = if i > j { red.at(j).at(i) } else if i < j { blue.at(j).at(i) } else { none }
      let x = gx0 + i * cw
      let y = gy0 + j * ch
      draw.rect(P(x, y), P(x + cw, y + ch), fill: if c == none { white } else { c }, stroke: none)
    }
  }

  // 单元格细分隔线（浅灰）
  for i in range(n + 1) {
    draw.line(P(gx0 + i * cw, gy0), P(gx0 + i * cw, gy0 + n * ch), stroke: (paint: rgb(232, 232, 232), thickness: 0.5pt))
  }
  for j in range(n + 1) {
    draw.line(P(gx0, gy0 + j * ch), P(gx0 + n * cw, gy0 + j * ch), stroke: (paint: rgb(232, 232, 232), thickness: 0.5pt))
  }
  // 外框
  draw.rect(P(gx0, gy0), P(gx0 + n * cw, gy0 + n * ch), stroke: (paint: rgb(150, 150, 150), thickness: 0.9pt))

  // ---------- 显著性星号 ----------
  for j in range(n) {
    for i in range(n) {
      if i == j { continue }
      // 不显著的对：右上 (IOS-ADS, IOS-TYS, ADS-TYS)，左下 (ADS-IOS, TYS-IOS)
      if (i == 1 and j == 0) or (i == 2 and j == 0) or (i == 2 and j == 1) or (i == 0 and j == 1) or (i == 0 and j == 2) or (i == 1 and j == 2) { continue }
      let is-blue = i < j
      // 星号：左下蓝色格用白色，右上红色格用黑色；与矩阵同色底
      let cx = gx0 + (i + 0.5) * cw
      let cy = gy0 + (j + 0.5) * ch
      let col = if is-blue { white } else { black }
      draw.content(P(cx, cy), text(size: 8pt, fill: col, "*"))
    }
  }

  // ---------- 底部双色标 ----------
  let bar-y = 672.0
  let bar-h = 30.0
  let bx0 = 395.0
  let bx1 = 978.0
  let rx0 = 1045.0
  let rx1 = 1629.0
  // 水平线性渐变条：按 80 段插值颜色，近似原图连续色带
  let hgrad(x0, x1, y0, y1, c0, c1) = {
    let n = 300
    let a = c0.components()
    let b = c1.components()
    for k in range(n) {
      let t = k / (n - 1)
      let col = rgb(a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * t, a.at(2) + (b.at(2) - a.at(2)) * t)
      draw.rect(P(x0 + (x1 - x0) * k / n, y0), P(x0 + (x1 - x0) * (k + 1) / n + 2.5, y1), fill: col, stroke: none)
    }
    draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: rgb(160, 160, 160), thickness: 0.6pt))
  }
  // 蓝色标：0 → 0,08（微卫星 Fst）
  hgrad(bx0, bx1, bar-y, bar-y + bar-h, rgb(95, 172, 212), rgb(25, 55, 120))
  // 红色标：0 → 0,2（cox2 FST）
  hgrad(rx0, rx1, bar-y, bar-y + bar-h, rgb(250, 195, 190), rgb(190, 35, 25))
  // 色标端刻度
  for (x, t, is-right) in ((bx0, [0], false), (bx1, [0,08], true), (rx0, [0], false), (rx1, [0,2], true)) {
    draw.line(P(x, bar-y + bar-h), P(x, bar-y + bar-h + 14), stroke: (paint: rgb(60, 60, 60), thickness: 0.7pt))
    if is-right {
      T(x - 24, bar-y + bar-h + 34, t, size: 6.4pt, anchor: "east")
    } else {
      T(x, bar-y + bar-h + 34, t, size: 6.4pt)
    }
  }
})
