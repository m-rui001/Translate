// =====================================================================
// 图 6.2 —— 三类多相催化反应体系的选择要点对比：
//   (a) 热致变色多相系统（温度诱导相分离）
//   (b) 微乳液系统
//   (c) 皮克林（Pickering）乳液
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_2.png（1022×605 px）
//
// 三栏布局：每栏上方为白底黑框示意图，下方为橙底要点文字。
// 全部由 CeTZ 按原图像素坐标绘制（左上原点、y 向下），P(x,y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1022×605，宽 18 cm
#let W = 18
#let u = W / 1022
#let H = 605
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u

// 颜色（取自原图像素）
#let c-ink = rgb("#221f20")
#let c-orange = rgb("#f8b716")
#let c-blue = rgb("#4fb2e4")
#let c-red = rgb("#ed1c24")
#let c-gray = rgb("#8f8f8f")

// 线稿/边框统一描边
#let s-ink = 1.1pt + c-ink
#let s-thin = 0.9pt + c-ink

// ---------------------------------------------------------------------
// 基础构件
// ---------------------------------------------------------------------

// 白色圆角标题框（每栏顶部）
#let header-box(x0) = {
  draw.rect(P(x0, 17), P(x0 + 325, 236), radius: L(10), fill: white, stroke: 1.2pt + c-ink)
}

// 橙色圆角要点框
#let orange-box(x0, x1) = {
  draw.rect(P(x0, 238), P(x1, 591), radius: L(12), fill: c-orange, stroke: 1.1pt + c-ink)
}

// 要点文字行：lines = ((x, y, size, body), ...)（原图为常规字重，仅字号分级）
#let notes(lines) = {
  for (x, y, sz, body) in lines {
    draw.content(
      P(x, y),
      anchor: "west",
      text(size: sz * 1pt, fill: c-ink, body),
    )
  }
}

// 45° 菱形棋盘格：蓝底上交错排布橙色小菱形（原图纹理中蓝占多数）
#let checker(x0, y0, x1, y1, d: 5.0, r: 0.30, base: c-blue, alt: c-orange) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: base, stroke: none)
  let h = d / 2
  let rr = d * r
  let nx = int((x1 - x0) / h) + 3
  let ny = int((y1 - y0) / h) + 3
  for i in range(-1, nx) {
    for j in range(-1, ny) {
      if calc.even(i + j) {
        let cx = x0 + i * h
        let cy = y0 + j * h
        let pts = ((cx, cy - rr), (cx + rr, cy), (cx, cy + rr), (cx - rr, cy))
        // 只画完全落在区域内的菱形，避免溢出边界
        let ok = true
        for (px, py) in pts {
          if px < x0 - 0.05 or px > x1 + 0.05 or py < y0 - 0.05 or py > y1 + 0.05 { ok = false }
        }
        if ok {
          let poly = ()
          for (px, py) in pts { poly.push(P(px, py)) }
          draw.line(..poly, close: true, fill: alt, stroke: none)
        }
      }
    }
  }
}

// 三元相图三角形：apex 顶点、base 两端点、蓝色穹形区域（穹顶高度 h）、红点
#let ternary(ax, ay, bx, by, cx, cy, dome-xc, dome-halfw, dome-h, dot-x, dot-y) = {
  // 蓝色穹形区域（近似抛物线，取 24 段折线）
  let pts = ()
  let n = 24
  let ybase = by
  for i in range(n + 1) {
    let t = i / n
    let x = dome-xc - dome-halfw + 2 * dome-halfw * t
    let yy = ybase - dome-h * (1 - ((x - dome-xc) / dome-halfw) * ((x - dome-xc) / dome-halfw))
    pts.push(P(x, yy))
  }
  draw.line(..pts, close: true, fill: c-blue, stroke: none)
  // 三角形黑色外框
  let tri = ()
  for (x, y) in ((ax, ay), (bx, by), (cx, cy)) { tri.push(P(x, y)) }
  draw.line(..tri, close: true, stroke: s-ink, fill: none, join: "round")
  // 红色圆点
  draw.circle(P(dot-x, dot-y), radius: L(3.6), fill: c-red, stroke: none)
}

// 微乳液相图闭合回路（左圆右尖的叶形/卵形），尖点即两相界线交点
// 用 Catmull–Rom 闭合样条穿过按原图逐点量取的坐标，保证轮廓一致
#let loop-curve(points, segs: 8) = {
  let n = points.len()
  let out = ()
  for i in range(n) {
    let p0 = points.at(calc.rem(i - 1 + n, n))
    let p1 = points.at(i)
    let p2 = points.at(calc.rem(i + 1, n))
    let p3 = points.at(calc.rem(i + 2, n))
    for j in range(segs) {
      let t = j / segs
      let t2 = t * t
      let t3 = t2 * t
      let fx(v0, v1, v2, v3) = 0.5 * (2 * v1 + (-v0 + v2) * t + (2 * v0 - 5 * v1 + 4 * v2 - v3) * t2 + (-v0 + 3 * v1 - 3 * v2 + v3) * t3)
      out.push(P(fx(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), fx(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out
}

// 胶囊形试管：竖直，x0..x1 宽，y0..y1，圆角半径 = 宽度/2
// top-c 顶部填充色；bot-c 底部填充色（split 为分界 y，none 表示整管 top-c）；
// band 为 (y0,y1) 时在该带画菱形棋盘格（液体两相/双连续纹理由此表示）
// dots 为 (x, y, r, color) 列表
#let tube(x0, y0, x1, y1, top-c, bot-c, split: none, band: none, dots: ()) = {
  let rad = (x1 - x0) / 2
  let cx = (x0 + x1) / 2
  // 整体填充顶部颜色
  draw.rect(P(x0, y0), P(x1, y1), radius: L(rad), fill: top-c, stroke: none)
  // 底部颜色：平顶 + 圆底
  if split != none {
    let by = y1 - rad
    if split < by {
      draw.rect(P(x0 + 0.8, split), P(x1 - 0.8, by + 0.4), fill: bot-c, stroke: none)
    }
    draw.circle(P(cx, by), radius: L(rad - 0.8), fill: bot-c, stroke: none)
  }
  // 棋盘格过渡带（内缩避免压住描边）
  if band != none {
    let (b0, b1) = band
    checker(x0 + 0.9, b0, x1 - 0.9, b1)
  }
  // 散点（如表面活性剂胶束/液滴）
  for (dx, dy, dr, dc) in dots {
    draw.circle(P(dx, dy), radius: L(dr), fill: dc, stroke: none)
  }
  // 试管轮廓（覆盖在填充之上）
  draw.rect(P(x0, y0), P(x1, y1), radius: L(rad), fill: none, stroke: 1.1pt + c-ink)
}

// =====================================================================
// 主画布
// =====================================================================
#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1022, H), fill: white, stroke: none)

  // ===================================================================
  // (a) 左栏：热致变色多相系统
  // ===================================================================
  header-box(12)
  orange-box(14, 335)

  // 栏标题（两行居中，第二行偏右，与原图一致；原图为常规字重）
  draw.content(P(101, 44), anchor: "center", text(size: 8.7pt, fill: c-ink)[热致变色多相])
  draw.content(P(154, 69), anchor: "center", text(size: 8.7pt, fill: c-ink)[系统])

  // 左三角形（低温/均相）与右三角形（升温后分相）
  ternary(84.5, 95, 29, 191, 140, 191, 81, 51, 19, 62, 165)
  ternary(258.5, 95, 203, 191, 314, 191, 258, 54, 38, 241.5, 166.5)

  // 中间红色升温箭头（指向右侧）
  draw.line(P(144, 158), P(194, 158), stroke: 1.6pt + c-red)
  draw.line(P(196, 158), P(180, 150), stroke: 1.6pt + c-red)
  draw.line(P(196, 158), P(180, 167), stroke: 1.6pt + c-red)
  // 温度标注 T1>T2（红色，位于箭头上方）
  draw.content(P(170.5, 126), anchor: "center", scale(x: 76%, reflow: true, text(font: "Times New Roman", style: "italic", size: 11pt, fill: c-ink)[T#sub[1]>T#sub[2]]))

  // 右三角形上的斜红线（相界移动）：原图自 (291,106) 至 (188,200)
  draw.line(P(291, 106), P(188, 200), stroke: 1.1pt + c-red)
  // 相区标注（原图为两行“产物 / 相”，无引线）
  draw.content(P(285, 76), anchor: "center", text(size: 8.0pt, fill: c-ink)[产物])
  draw.content(P(285, 96), anchor: "center", text(size: 8.0pt, fill: c-ink)[相])
  // 催化剂相标注（位于两三角形下方，无引线）
  draw.content(P(150, 222), anchor: "center", text(size: 8.2pt, fill: c-ink)[催化剂相])

  // 左栏橙底要点（原图全部常规字重，仅字号分级）
  notes((
    (30, 273, 8.2, [· 要求? 选择:]),
    (63, 295.5, 6.8, [反应物/产物溶剂]),
    (64, 323, 9.1, [• 催化剂溶剂]),
    (31, 368.5, 6.8, [· 所有部件是否都耐受]),
    (42, 394, 8.0, [相应的溶剂?]),
    (30, 418, 8.0, [· 所需溶剂的混溶性间隙?]),
    (51, 443.5, 9.1, [（相行为）]),
    (32, 466, 7.1, [反应后的相分离和]),
    (42, 489, 8.5, [高效的催化剂回收?]),
  ))

  // ===================================================================
  // (b) 中栏：微乳液系统
  // ===================================================================
  header-box(347)
  orange-box(349, 671)

  // 栏标题
  draw.content(P(452, 44), anchor: "center", text(size: 10.0pt, fill: c-ink)[微乳液系统])

  // 坐标轴名称（无轴线，仅文字）
  draw.content(P(366, 129), anchor: "center", text(size: 6.8pt, fill: c-ink)[温度])
  draw.content(P(395, 221), anchor: "center", text(size: 7.2pt, fill: c-ink)[浓度])

  // 相图轮廓：左侧卵形单相区，右端尖点为两相界线交点，
  // 两条直线自尖点分别射向右上与右下
  let loop-pts = (
    (530, 141), (525, 132), (518, 124), (511, 117), (504, 109), (494, 101), (479, 93), (466, 91),
    (454, 96), (446, 104), (440, 114), (436, 126), (434, 141),
    (436, 156), (440, 168), (446, 178), (454, 185), (466, 187),
    (480, 185), (492, 181), (502, 173), (509, 165), (517, 157), (523, 149),
  )
  draw.line(..loop-curve(loop-pts), close: true, fill: none, stroke: 1.0pt + c-ink)
  draw.line(P(531, 140), P(581, 61), stroke: 1.0pt + c-ink)
  draw.line(P(531, 142), P(582, 222), stroke: 1.0pt + c-ink)

  // 试管 B（左，单相区内部）：上黄下蓝 + 中间菱形棋盘格带
  tube(459, 108, 484, 178, c-orange, c-blue, split: 148, band: (134, 148))
  // 试管 A（上，油包水微乳液）：黄底散落蓝色小液滴，底部少量蓝色连续相
  tube(516, 55, 542, 126, c-orange, c-blue, split: 112, dots: (
    (527.8, 63.2, 1.6, c-blue), (533.5, 68.0, 1.6, c-blue), (530.5, 76.5, 1.6, c-blue),
    (522.0, 77.5, 1.6, c-blue), (535.4, 78.2, 1.6, c-blue), (529.5, 89.5, 1.6, c-blue),
    (524.0, 93.5, 1.6, c-blue), (534.4, 98.2, 1.6, c-blue), (525.6, 98.8, 1.6, c-blue),
    (531.8, 103.8, 1.6, c-blue), (521.0, 104.5, 1.6, c-blue), (533.5, 109.0, 1.6, c-blue),
    (522.5, 109.5, 1.6, c-blue),
  ))
  // 试管 C（下，水包油微乳液）：上黄，下部蓝底散落黄色小液滴
  tube(516, 158, 542, 229, c-orange, c-blue, split: 195, dots: (
    (529.5, 202.5, 1.6, c-orange), (523.8, 206.6, 1.6, c-orange), (525.4, 212.2, 1.6, c-orange),
    (534.0, 211.5, 1.6, c-orange), (531.5, 217.0, 1.6, c-orange), (520.8, 217.8, 1.6, c-orange),
    (533.2, 222.4, 1.6, c-orange),
  ))
  // 试管 D（右，双连续/液晶相）：整管菱形棋盘格
  tube(574, 108, 600, 179, c-blue, c-blue, band: (109, 178))

  // 中栏橙底要点
  notes((
    (367, 273, 8.2, [· 要求? 选择:]),
    (401, 296.5, 6.6, [?反应物/产物溶剂]),
    (397, 321.5, 8.3, [表面活性剂]),
    (366, 369, 8.0, [· 所有部件是否都耐受]),
    (376, 392.5, 8.4, [水和表面活性剂?]),
    (367, 417, 8.1, [· 表面活性剂的选择?  （阴离子型、]),
    (376, 442, 8.1, [阳离子型或非离子型）]),
    (368, 465, 7.3, [反应的相行为]),
    (374, 488, 8.0, [条件]),
    (368, 513.5, 8.1, [· 反应后的相分离和]),
    (377, 539.5, 9.8, [高效的催化剂回收?]),
  ))

  // ===================================================================
  // (c) 右栏：皮克林乳液
  // ===================================================================
  header-box(684)
  orange-box(685, 1007)

  // 栏标题
  draw.content(P(794, 44), anchor: "center", text(size: 9.8pt, fill: c-ink)[皮克林乳液])

  // 固体颗粒标注（两行错位排列）与两条短引线
  draw.content(P(743, 76), anchor: "center", text(size: 7.2pt, fill: c-ink)[固体])
  draw.content(P(733, 96), anchor: "center", text(size: 8.8pt, fill: c-ink)[颗粒])
  draw.line(P(789, 83), P(822, 77), stroke: 0.7pt + c-ink)
  draw.line(P(808, 93), P(833, 88), stroke: 0.7pt + c-ink)

  // 油相（连续相）标注
  draw.content(P(760, 188), anchor: "center", text(size: 7.7pt, fill: c-ink)[油相])

  // 水滴（蓝色圆，圆心/半径按原图量取）及其表面吸附的 18 个固体颗粒
  draw.circle(P(875, 134), radius: L(60), fill: c-blue, stroke: 1.1pt + c-ink)
  draw.content(P(860, 136), anchor: "center", text(size: 8.5pt, fill: c-ink)[水])

  // 18 个灰色固体颗粒（沿水滴界面排布，坐标为原图逐颗量取的中心）
  let particles = (
    (879.2, 73.9), (857.1, 77.5), (897.4, 81.4), (841.1, 87.8), (916.8, 87.3),
    (824.5, 99.1), (926.8, 105.1), (818.7, 116.1), (932.4, 131.0), (817.4, 142.2),
    (936.8, 149.5), (825.9, 161.6), (922.6, 162.0), (837.9, 176.1), (910.4, 177.5),
    (853.4, 182.9), (871.9, 183.6), (889.8, 184.9),
  )
  for (px, py) in particles {
    draw.circle(P(px, py), radius: L(9.5), fill: c-gray, stroke: 1.2pt + c-ink)
  }

  // 右栏橙底要点
  notes((
    (704, 272, 8.2, [· 要求? 选择:]),
    (737, 296.5, 6.6, [.反应物/产物溶剂]),
    (735, 320.5, 7.0, [微粒]),
    (703, 369, 8.0, [· 所有部件是否都耐受]),
    (712, 394, 8.5, [水?]),
    (701, 419, 8.8, [· 颗粒的选择?]),
    (714, 442, 8.0, [疏水性]),
    (704, 465, 8.5, [· 通过以下方式反应后分离]),
    (712, 489, 7.8, [可以过滤吗?]),
    (702, 513, 8.3, [. 适合用于过滤的滤膜?]),
    (704, 540, 9.5, [油包水或水包油乳液和能量]),
    (713, 561.5, 7.0, [生产要求?]),
  ))
})
