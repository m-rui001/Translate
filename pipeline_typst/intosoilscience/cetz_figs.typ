#import "@preview/chemformula:0.1.3": ch as chem

// CeTZ redrawn schematics (Chinese labels)
#import "@preview/cetz:0.5.3": canvas, draw

#let cf = (size: 8pt, fill: rgb("#33220f"))

#let map-items() = canvas({
  import draw: *
  let w = 9.0
  let h = 5.0
  // 背景地图网格（有机质含量由浅到深）
  for i in range(0, 18) {
    for j in range(0, 10) {
      let v = calc.sin(i * 0.55 + j * 0.35) * 0.5 + calc.sin(j * 0.9) * 0.25
      let col = if v > 0.35 { rgb("#4f6b2f") } else if v > 0 { rgb("#7d8f4e") } else if v > -0.35 { rgb("#b7bf86") } else { rgb("#e8e2c4") }
      rect((i * 0.5, j * 0.5), (i * 0.5 + 0.5, j * 0.5 + 0.5), fill: col, stroke: 0.15pt + luma(190))
    }
  }
  rect((0, 0), (w, h), stroke: 0.9pt + luma(60))
  // 经纬刻度
  for x in (0, 3, 6, 9) {
    line((x, -0.16), (x, 0), stroke: 0.5pt + luma(70))
    content((x, -0.42), text(size: 6.2pt, fill: luma(60))[#(92 + x / 3) + "°W"])
  }
  for y in (0, 2.5, 5) {
    line((-0.16, y), (0, y), stroke: 0.5pt + luma(70))
    content((-0.55, y), text(size: 6.2pt, fill: luma(60))[#(42 + y * 0.1) + "°N"])
  }
  // 标题
  content((4.5, 5.55), text(size: 9.5pt, weight: "bold", fill: rgb("#3d2a18"))[有机质含量（6 月）])
  // 图例
  content((7.15, 4.45), text(size: 7.2pt, weight: "bold", fill: rgb("#33220f"))[图例])
  let cols = (rgb("#e8e2c4"), rgb("#b7bf86"), rgb("#7d8f4e"), rgb("#4f6b2f"))
  for (k, c) in cols.enumerate() {
    rect((7.15, 3.55 - k * 0.32), (7.45, 3.85 - k * 0.32), fill: c, stroke: 0.5pt + luma(120))
  }
  content((7.55, 3.7), text(size: 7pt)[高 8%])
  content((7.55, 2.74), text(size: 7pt)[低 2%])
  content((7.15, 2.4), text(size: 6.8pt)[有机质（%）])
  // 比例尺
  content((0.0, 5.55), text(size: 7.4pt)[比例尺])
  line((0, 5.25), (1.0, 5.25), stroke: 1pt + luma(40))
  line((1.0, 5.25), (2.0, 5.25), stroke: 1pt + luma(40))
  line((0, 5.15), (0, 5.35), stroke: 0.8pt + luma(40))
  line((1.0, 5.15), (1.0, 5.35), stroke: 0.8pt + luma(40))
  line((2.0, 5.15), (2.0, 5.35), stroke: 0.8pt + luma(40))
  content((0, 4.98), text(size: 6.5pt)[0])
  content((1.0, 4.98), text(size: 6.5pt)[25])
  content((2.0, 4.98), text(size: 6.5pt)[50 m])
  // 指北针
  line((8.3, 0.65), (8.3, 1.45), stroke: 1pt + luma(40))
  line((8.3, 1.45), (8.05, 1.05), stroke: 1pt + luma(40))
  line((8.3, 1.45), (8.55, 1.05), stroke: 1pt + luma(40))
  content((8.3, 0.38), text(size: 7.4pt, weight: "bold")[N])
}, length: 1cm)

#let hillslope() = canvas({
  import draw: *
  // 顶部四行过程趋势箭头
  let rows = (
    ("土壤深度", "中等", "浅", "高"),
    ("入渗", "中等", "低", "高"),
    ("沉积", "有限", "有限", "高"),
    ("侵蚀", "低", "高", "有限"),
  )
  for (k, row) in rows.enumerate() {
    let y = 5.55 - k * 0.42
    content((-0.1, y), text(size: 7.4pt, weight: "bold", fill: rgb("#33220f"))[#row.at(0)])
    content((1.95, y), text(size: 7pt)[#row.at(1)])
    content((2.55, y), text(size: 7pt)[#row.at(2)])
    content((4.95, y), text(size: 7pt)[#row.at(3)])
    line((0.55, y), (1.55, y), stroke: (paint: luma(40), thickness: 0.55pt, dash: "dashed"))
    line((2.75, y), (4.65, y), stroke: (paint: luma(40), thickness: 0.55pt, dash: "dashed"))
  }
  line((0.0, 3.98), (5.4, 3.98), stroke: 0.8pt + luma(50))
  // 山坡轮廓
  bezier((0.15, 2.95), (1.1, 3.25), (2.0, 2.55), (2.9, 1.85), stroke: 1.1pt + luma(35))
  bezier((2.9, 1.85), (3.55, 1.32), (4.15, 1.28), (5.0, 1.28), stroke: 1.1pt + luma(35))
  // 位置标签
  content((0.55, 3.18), text(size: 7pt, weight: "bold")[山顶])
  content((1.5, 2.92), text(size: 7pt, weight: "bold")[坡肩])
  content((2.55, 2.35), text(size: 7pt, weight: "bold")[背坡])
  content((3.35, 1.08), text(size: 7pt, weight: "bold")[坡脚])
  content((4.55, 1.62), text(size: 7pt, weight: "bold")[趾坡])
  // 小土柱 A/B/C
  let boxes = ((0.75, 1.85, 0.34, 1.25), (1.62, 1.72, 0.34, 1.18), (2.58, 1.25, 0.34, 1.15), (3.25, 0.35, 0.34, 1.02), (4.45, 0.45, 0.34, 0.92))
  for b in boxes {
    let (x, y0, bw, bh) = b
    rect((x, y0), (x + bw, y0 + bh), stroke: 0.7pt + luma(40), fill: rgb("#ffffff"))
    let dy = bh / 3
    line((x, y0 + dy), (x + bw, y0 + dy), stroke: 0.45pt + luma(60))
    line((x, y0 + 2 * dy), (x + bw, y0 + 2 * dy), stroke: 0.45pt + luma(60))
    content((x + bw / 2, y0 + 2.5 * dy), text(size: 5.2pt)[A])
    content((x + bw / 2, y0 + 1.5 * dy), text(size: 5.2pt)[B])
    content((x + bw / 2, y0 + 0.5 * dy), text(size: 5.2pt)[C])
  }
  // 水流箭头
  line((0.9, 4.6), (1.45, 4.6), stroke: 2pt + rgb("#2f4f2f"))
  line((1.45, 4.6), (1.25, 4.75), stroke: 2pt + rgb("#2f4f2f"))
  line((2.15, 4.15), (2.65, 3.75), stroke: 2pt + rgb("#2f4f2f"))
  line((2.65, 3.75), (2.42, 3.80), stroke: 2pt + rgb("#2f4f2f"))
  line((3.0, 3.05), (3.38, 2.62), stroke: 2pt + rgb("#2f4f2f"))
  line((3.38, 2.62), (3.14, 2.68), stroke: 2pt + rgb("#2f4f2f"))
  line((3.95, 1.48), (4.5, 1.48), stroke: 2pt + rgb("#2f4f2f"))
  line((4.5, 1.48), (4.3, 1.62), stroke: 2pt + rgb("#2f4f2f"))
}, length: 1cm)

#let variogram() = canvas({
  import draw: *
  // 坐标轴
  line((0.7, 0.6), (5.8, 0.6), stroke: 0.8pt + luma(40))
  line((0.7, 0.6), (0.7, 4.7), stroke: 0.8pt + luma(40))
  for k in range(0, 6) {
    let y = 0.6 + k * 0.68
    line((0.7, y), (5.8, y), stroke: 0.2pt + luma(215))
    content((0.38, y), text(size: 6.2pt)[#(k * 20)])
  }
  for k in range(0, 4) {
    let x = 0.7 + k * 1.35
    line((x, 0.6), (x, 4.7), stroke: 0.2pt + luma(215))
    content((x, 0.3), text(size: 6.2pt)[#(k * 50)])
  }
  content((3.2, 0.05), text(size: 7.6pt)[距离])
  content((0.2, 4.85), text(size: 7.6pt)[半方差])
  // 拟合曲线（变程、基台、块金）
  let pts = range(0, 101).map(i => {
    let d = i / 100 * 5.0
    let y = 0.6 + 0.55 + 3.45 * (1 - calc.exp(-d * 1.35))
    (0.7 + d, y)
  })
  line(..pts, stroke: 1.2pt + rgb("#2b6cb0"))
  // 基台与变程标注
  line((0.7, 4.38), (5.55, 4.38), stroke: (paint: rgb("#b02a2a"), thickness: 0.7pt, dash: "dashed"))
  content((4.9, 4.62), text(size: 7.2pt, fill: rgb("#b02a2a"))[基台值（sill）])
  line((3.2, 0.6), (3.2, 4.55), stroke: (paint: rgb("#b02a2a"), thickness: 0.7pt, dash: "dashed"))
  content((3.3, 4.42), text(size: 7.2pt, fill: rgb("#b02a2a"))[变程（range）])
  content((0.85, 1.12), text(size: 7.2pt, fill: rgb("#b02a2a"))[块金效应（nugget）])
  // 样本点
  for (dx, dy, lab) in ((1.25, 1.72, "92"), (2.15, 1.95, "106"), (2.55, 2.48, "251"), (3.55, 1.62, "227"), (4.55, 1.58, "275"), (5.15, 1.48, "42")) {
    circle((dx, dy), radius: 0.055, fill: rgb("#2b6cb0"), stroke: none)
    content((dx + 0.12, dy + 0.12), text(size: 5.8pt, fill: luma(45))[#lab])
  }
  content((0.7, 4.95), text(size: 8pt, weight: "bold")[实验变异函数与拟合模型])
}, length: 1cm)

#let raster-vector() = canvas({
  import draw: *
  // 下层：矢量数据
  let ya = 0.55
  let x0 = 0.55
  // 平行四边形外框
  line((x0, ya), (x0 + 2.8, ya), (x0 + 4.0, ya + 1.65), (x0 + 1.2, ya + 1.65), close: true, fill: rgb("#66aa55"), stroke: 0.6pt + luma(50))
  // 矢量河流与斑块
  line((x0 + 1.65, ya), (x0 + 1.95, ya + 1.65), stroke: 3pt + rgb("#1f5fa8"))
  line((x0 + 0.6, ya + 1.2), (x0 + 1.2, ya + 1.35), (x0 + 1.3, ya + 0.95), (x0 + 0.7, ya + 0.85), close: true, fill: rgb("#c0392b"), stroke: 0.4pt + luma(40))
  line((x0 + 2.6, ya + 1.25), (x0 + 3.2, ya + 1.3), (x0 + 3.3, ya + 0.9), (x0 + 2.7, ya + 0.82), close: true, fill: rgb("#c0392b"), stroke: 0.4pt + luma(40))
  line((x0 + 2.4, ya + 0.25), (x0 + 2.95, ya + 0.3), (x0 + 3.05, ya + 0.7), (x0 + 2.5, ya + 0.62), close: true, fill: rgb("#bdbdbd"), stroke: 0.4pt + luma(40))
  content((x0 + 3.15, ya + 0.08), text(size: 7.8pt, weight: "bold", fill: rgb("#1f3d6b"))[矢量数据])
  // 上层：栅格数据
  let yb = 2.85
  for i in range(0, 12) {
    for j in range(0, 6) {
      let px = x0 + 0.55 + i * 0.24 + j * 0.09
      let py = yb + j * 0.24
      let col = if i >= 5 and i <= 7 { rgb("#8fb3d9") } else if (i == 4 and j >= 3) or (i == 8 and j >= 2) { rgb("#bdbdbd") } else if (i == 2 and j == 4) or (i == 9 and j == 4) or (i == 3 and j == 1) { rgb("#c0392b") } else { rgb("#66aa55") }
      line((px, py), (px + 0.24, py), (px + 0.24 + 0.09, py + 0.24), (px + 0.09, py + 0.24), close: true, fill: col, stroke: 0.15pt + luma(120))
    }
  }
  content((x0 + 3.25, yb + 1.15), text(size: 7.8pt, weight: "bold", fill: rgb("#1f3d6b"))[栅格数据])
  // 标注
  content((x0 - 0.15, yb + 1.2), text(size: 6.6pt)[城市区域])
  line((x0 + 0.38, yb + 1.32), (x0 + 0.75, yb + 1.1), stroke: 0.5pt + luma(50))
  content((x0 - 0.05, ya + 0.35), text(size: 6.6pt)[河流])
  line((x0 + 0.4, ya + 0.33), (x0 + 1.05, ya + 0.3), stroke: 0.5pt + luma(50))
}, length: 1cm)

// ---------- Chapter 17 ----------
#let water-potentials() = canvas({
  import draw: *
  let panel(x, title, watercol, airfrac, lab1, lab2) = {
    rect((x, 0.8), (x + 2.35, 4.15), fill: watercol, stroke: 0.7pt + luma(70))
    // soil particles
    for (px, py, r) in ((0.35, 3.65, 0.22), (1.05, 3.75, 0.18), (1.75, 3.55, 0.24), (0.55, 3.15, 0.2), (1.35, 3.2, 0.24), (1.95, 3.1, 0.18), (0.35, 2.55, 0.2), (1.05, 2.62, 0.22), (1.7, 2.52, 0.2), (0.5, 2.0, 0.23), (1.25, 2.05, 0.19), (1.9, 1.95, 0.22), (0.35, 1.4, 0.2), (1.0, 1.45, 0.22), (1.65, 1.35, 0.2), (0.55, 1.05, 0.18), (1.35, 1.05, 0.2)) {
      circle((x + px, py), radius: r, fill: rgb("#8a6a45"), stroke: 0.4pt + rgb("#5b432a"))
    }
    content((x + 1.18, 4.48), text(size: 8.2pt, weight: "bold", fill: rgb("#21364a"))[#title])
    content((x + 1.18, 0.45), text(size: 6.8pt)[#lab1])
    content((x + 1.18, 0.12), text(size: 6.8pt)[#lab2])
  }
  panel(0.0, "饱和", rgb("#cfe4f2"), 0.0, "全部孔隙充满水", "重力水可自由排出")
  panel(2.85, "田间持水量", rgb("#e8f2f8"), 0.35, "大孔隙充气", "植物可轻松吸收")
  panel(5.7, "永久萎蔫点", rgb("#f7fbfd"), 0.75, "仅微孔隙保留水膜", "植物难以吸收")
  // 图例
  circle((0.35, 5.15), radius: 0.12, fill: rgb("#8a6a45"), stroke: 0.4pt + rgb("#5b432a"))
  content((1.35, 5.15), text(size: 7pt)[土壤颗粒])
  rect((2.55, 5.0), (2.9, 5.3), fill: rgb("#b9d9ee"), stroke: 0.4pt + luma(80))
  content((3.75, 5.15), text(size: 7pt)[水分])
  content((0.0, 5.55), text(size: 8.4pt, weight: "bold", fill: rgb("#21364a"))[土壤水分势的三个重要节点])
}, length: 1.05cm)

#let moisture-curve() = canvas({
  import draw: *
  // 坐标轴
  line((0.8, 0.65), (5.7, 0.65), stroke: 0.8pt + luma(40))
  line((0.8, 0.65), (0.8, 4.5), stroke: 0.8pt + luma(40))
  content((3.25, 0.12), text(size: 7.4pt)[基质势（负值，kPa）])
  content((0.25, 4.85), text(size: 7.4pt)[土壤含水量])
  // 曲线
  let pts = range(0, 101).map(i => {
    let t = i / 100
    let y = 0.95 + 3.15 * calc.pow(1 - t, 2.2)
    (1.0 + t * 4.3, y)
  })
  line(..pts, stroke: 1.5pt + rgb("#2b6cb0"))
  // 节点
  let marks = ((1.05, 4.02, "饱和", "0 kPa"), (1.9, 3.35, "田间持水量", "-10 ~ -30 kPa"), (3.7, 1.55, "永久萎蔫点", "-1500 kPa"), (5.2, 0.92, "吸湿系数", "-3100 kPa"))
  for (x, y, name, val) in marks {
    circle((x, y), radius: 0.065, fill: rgb("#b02a2a"), stroke: none)
    line((x, y), (x + 0.1, y + 0.45), stroke: 0.5pt + luma(60))
    content((x + 0.15, y + 0.55), text(size: 6.8pt, fill: rgb("#7a1f1f"))[#name])
    content((x + 0.15, y + 0.25), text(size: 6pt, fill: luma(60))[#val])
  }
  // 有效水 bracket
  line((2.7, 1.0), (2.7, 3.3), stroke: 0.7pt + rgb("#4f6b2f"))
  line((2.6, 1.0), (2.8, 1.0), stroke: 0.7pt + rgb("#4f6b2f"))
  line((2.6, 3.3), (2.8, 3.3), stroke: 0.7pt + rgb("#4f6b2f"))
  content((2.25, 2.15), text(size: 6.8pt, fill: rgb("#3b5524"))[有效水])
  // 无效水
  content((4.55, 2.55), text(size: 7pt, fill: luma(70))[植物无效水])
}, length: 1.1cm)

// ---------- Chapter 18 ----------
#let flow-panels() = canvas({
  import draw: *
  let panel(x, title, sat) = {
    rect((x, 0.85), (x + 2.8, 4.15), fill: if sat { rgb("#d8ebf7") } else { rgb("#f2f7fa") }, stroke: 0.7pt + luma(70))
    for (px, py, r) in ((0.35, 3.65, 0.24), (1.0, 3.75, 0.2), (1.7, 3.6, 0.24), (2.35, 3.72, 0.2), (0.5, 3.05, 0.22), (1.2, 3.15, 0.24), (1.9, 3.05, 0.2), (2.45, 3.1, 0.22), (0.35, 2.45, 0.24), (1.0, 2.55, 0.2), (1.65, 2.45, 0.24), (2.3, 2.5, 0.2), (0.55, 1.85, 0.22), (1.2, 1.95, 0.24), (1.9, 1.85, 0.2), (2.4, 1.9, 0.22), (0.4, 1.3, 0.22), (1.05, 1.4, 0.24), (1.7, 1.3, 0.2), (2.35, 1.35, 0.22)) {
      circle((x + px, py), radius: r, fill: rgb("#8a6a45"), stroke: 0.4pt + rgb("#5b432a"))
    }
    // air pores
    if not sat {
      for (ax, ay, r) in ((0.85, 2.85, 0.2), (2.05, 2.8, 0.18), (0.95, 1.7, 0.2), (2.25, 1.68, 0.18), (1.45, 3.3, 0.16)) {
        circle((x + ax, ay), radius: r, fill: rgb("#ffffff"), stroke: 0.4pt + luma(180))
      }
    }
    content((x + 1.4, 4.48), text(size: 8.2pt, weight: "bold", fill: rgb("#1f3d5b"))[#title])
    content((x + 1.4, 0.45), text(size: 6.8pt)[#if sat [所有孔隙被水充满] else [部分孔隙充气、部分充水]])
  }
  panel(0.0, "非饱和流", false)
  panel(3.15, "饱和流", true)
  // 流速箭头
  line((1.0, 0.7), (1.0, 0.18), stroke: 1.4pt + rgb("#1f5fa8"))
  content((1.0, 0.02), text(size: 6.5pt)[较慢])
  line((4.15, 0.7), (4.15, 0.1), stroke: 2.2pt + rgb("#1f5fa8"))
  content((4.15, 0.02), text(size: 6.5pt)[最快])
}, length: 0.95cm)

#let psi-panels() = canvas({
  import draw: *
  let panel(x, title, wet) = {
    rect((x, 1.0), (x + 2.7, 4.2), fill: rgb("#f7fafc"), stroke: 0.6pt + luma(70))
    for (px, py, r) in ((0.38, 3.7, 0.23), (1.05, 3.78, 0.2), (1.75, 3.65, 0.23), (2.35, 3.75, 0.2), (0.55, 3.1, 0.22), (1.25, 3.18, 0.23), (1.95, 3.08, 0.2), (2.4, 3.15, 0.22), (0.4, 2.5, 0.23), (1.05, 2.58, 0.2), (1.75, 2.5, 0.23), (2.35, 2.55, 0.2), (0.6, 1.9, 0.22), (1.25, 1.98, 0.23), (1.9, 1.9, 0.2), (2.4, 1.95, 0.22), (0.42, 1.35, 0.22), (1.1, 1.42, 0.23), (1.75, 1.35, 0.2), (2.35, 1.4, 0.22)) {
      circle((x + px, py), radius: r, fill: rgb("#8a6a45"), stroke: 0.4pt + rgb("#5b432a"))
    }
    if not wet {
      for (px, py, r) in ((0.38, 3.7, 0.3), (1.05, 3.78, 0.27), (1.75, 3.65, 0.3), (2.35, 3.75, 0.27), (0.55, 3.1, 0.29), (1.25, 3.18, 0.3), (1.95, 3.08, 0.27), (2.4, 3.15, 0.29), (0.4, 2.5, 0.3), (1.05, 2.58, 0.27), (1.75, 2.5, 0.3), (2.35, 2.55, 0.27), (0.6, 1.9, 0.29), (1.25, 1.98, 0.3), (1.9, 1.9, 0.27), (2.4, 1.95, 0.29), (0.42, 1.35, 0.29), (1.1, 1.42, 0.3), (1.75, 1.35, 0.27), (2.35, 1.4, 0.29)) {
        circle((x + px, py), radius: r, fill: rgb("#b9d9ee").transparentize(35%), stroke: none)
      }
    } else {
      rect((x, 1.0), (x + 2.7, 4.2), fill: rgb("#b9d9ee").transparentize(45%), stroke: none)
    }
    content((x + 1.35, 4.52), text(size: 8pt, weight: "bold", fill: rgb("#1f3d5b"))[#title])
  }
  panel(0.0, "低基质势（更负）", false)
  panel(3.0, "高基质势（较不负）", true)
  content((0.0, 0.35), text(size: 6.8pt)[水膜薄、路径弯曲，流速慢])
  content((3.0, 0.35), text(size: 6.8pt)[水膜厚、路径较直，流速快])
}, length: 0.95cm)

#let clay-water() = canvas({
  import draw: *
  // 黏粒层
  rect((0.4, 1.0), (3.4, 3.3), fill: rgb("#c9a77c"), stroke: 0.7pt + rgb("#6b4b2a"))
  content((1.9, 2.15), text(size: 8pt, weight: "bold", fill: rgb("#3d2a18"))[黏粒矿物表面])
  // 水分子五层
  for layer in range(0, 5) {
    for k in range(0, 15) {
      let x = 0.55 + k * 0.2
      let off = if calc.rem(k, 2) == 1 { 0.03 } else { 0.0 }
      let y = 0.78 - layer * 0.17 - off
      circle((x, y), radius: 0.07, fill: rgb("#3b84c4"), stroke: none)
    }
  }
  content((2.7, 0.0), text(size: 6.8pt)[约 5 层水分子])
  // 箭头
  line((0.4, 0.18), (0.4, 0.0), stroke: 0.8pt + luma(50))
  content((3.75, 2.2), text(size: 7.2pt)[水膜厚度])
  line((3.55, 2.2), (4.2, 2.2), stroke: 0.7pt + luma(60))
}, length: 0.9cm)

#let perched-water() = canvas({
  import draw: *
  // 地形
  let surf = ((0.0, 3.35), (1.4, 3.6), (2.7, 3.05), (4.0, 2.25), (5.2, 2.55), (6.0, 2.35))
  line(..surf, stroke: 1.1pt + luma(35))
  // 上层滞水层（黏土透镜体）
  line((0.6, 2.35), (2.6, 2.25), (3.4, 1.95), (2.7, 1.75), (0.8, 1.9), close: true, fill: rgb("#b58f62").transparentize(20%), stroke: 0.6pt + rgb("#6b4b2a"))
  // 滞水水位
  line((0.65, 2.62), (1.4, 2.72), (2.2, 2.55), (2.95, 2.18), stroke: 1.1pt + rgb("#2b6cb0"))
  content((1.05, 2.9), text(size: 6.8pt, fill: rgb("#1f5fa8"))[上层滞水水位])
  // 区域水位
  line((0.0, 1.15), (6.0, 1.15), stroke: 1.2pt + rgb("#2b6cb0"))
  content((4.85, 1.35), text(size: 6.8pt, fill: rgb("#1f5fa8"))[区域地下水位])
  // 含水层/隔水层
  rect((0.0, 1.15), (6.0, 0.45), fill: rgb("#cfe4f2"), stroke: none)
  content((0.45, 0.75), text(size: 6.8pt)[饱和含水层])
  rect((0.0, 0.45), (6.0, 0.0), fill: rgb("#8d8d8d"), stroke: none)
  content((0.45, 0.2), text(size: 6.8pt, fill: rgb("#ffffff"))[隔水层 / 基岩])
  // 黏土层标注
  line((2.9, 1.8), (3.65, 1.4), stroke: 0.5pt + luma(60))
  content((3.72, 1.25), text(size: 6.6pt)[低渗透黏土层])
  content((0.0, 4.05), text(size: 8pt, weight: "bold")[上层滞水与区域地下水位])
  // 井
  line((4.3, 4.0), (4.3, 1.15), stroke: 1.2pt + luma(50))
  content((4.45, 3.7), text(size: 6.6pt)[水井])
}, length: 0.95cm)

// ---------- Chapter 20 ----------
#let aeration-influence() = canvas({
  import draw: *
  circle((3.3, 2.75), radius: 0.82, fill: rgb("#f3c9a0"), stroke: 0.9pt + rgb("#8a4b1f"))
  content((3.3, 2.9), text(size: 7.6pt, weight: "bold", fill: rgb("#5b2f0f"))[土壤通气])
  content((3.3, 2.45), text(size: 7.6pt, weight: "bold", fill: rgb("#5b2f0f"))[与氧化还原])
  let nodes = (
    (1.15, 4.35, "植物生长与功能", rgb("#a8d08d")),
    (5.45, 4.35, "有机质分解", rgb("#f4b183")),
    (0.75, 2.75, "养分有效性", rgb("#9dc3e6")),
    (5.85, 2.75, "毒素与污染物", rgb("#c5a3d9")),
    (1.55, 1.05, "土壤颜色", rgb("#d9c27e")),
    (5.05, 1.05, "温室气体排放", rgb("#b4c7e7")),
  )
  for (x, y, lab, col) in nodes {
    line((3.3, 2.75), (x, y), stroke: 0.8pt + luma(60))
    circle((x, y), radius: 0.6, fill: col, stroke: 0.7pt + luma(80))
    content((x, y), text(size: 6.6pt)[#lab])
  }
}, length: 1.02cm)

#let gas-flux() = canvas({
  import draw: *
  rect((0.0, 0.0), (5.6, 2.85), fill: rgb("#8f8f8f"), stroke: none)
  content((2.8, 0.35), text(size: 9pt, fill: rgb("#ffffff"), weight: "bold")[饱和土壤])
  // 植物
  line((1.0, 2.85), (1.0, 3.75), stroke: 1.6pt + rgb("#3d6b2a"))
  line((1.0, 3.3), (0.55, 3.65), stroke: 1.3pt + rgb("#4f8a37"))
  line((1.0, 3.45), (1.5, 3.8), stroke: 1.3pt + rgb("#4f8a37"))
  line((1.0, 3.7), (0.8, 4.1), stroke: 1.2pt + rgb("#4f8a37"))
  // 根系
  for (dx, dy) in ((-0.35, 0.5), (0.3, 0.45), (-0.15, 0.25), (0.2, 0.2)) {
    line((1.0, 2.85), (1.0 + dx, 2.85 - dy), stroke: 1pt + rgb("#d9a05b"))
  }
  // O2 三角
  line((2.55, 3.8), (3.35, 3.8), (2.95, 2.0), close: true, fill: rgb("#7fd6c9").transparentize(15%), stroke: 1pt + rgb("#2b9e92"))
  content((2.95, 3.5), text(size: 8pt, weight: "bold", fill: rgb("#0f4d47"))[#chem("O2")])
  line((2.95, 3.25), (2.95, 2.35), stroke: (paint: rgb("#d4a017"), thickness: 1.2pt, dash: "dashed"))
  // CO2 三角
  line((4.1, 2.0), (4.9, 2.0), (4.5, 3.8), close: true, fill: rgb("#f4a582").transparentize(10%), stroke: 1pt + rgb("#c0501f"))
  content((4.5, 2.45), text(size: 8pt, weight: "bold", fill: rgb("#7a2a0a"))[#chem("CO2")])
  line((4.5, 2.85), (4.5, 3.55), stroke: (paint: rgb("#d4a017"), thickness: 1.2pt, dash: "dashed"))
}, length: 0.95cm)

#let aeration-factors() = canvas({
  import draw: *
  circle((3.4, 2.85), radius: 1.0, fill: rgb("#f7e1c9"), stroke: 1pt + rgb("#8a4b1f"))
  content((3.4, 3.05), text(size: 8pt, weight: "bold", fill: rgb("#5b2f0f"))[影响通气的因素])
  let boxes = (
    (1.3, 4.45, "土壤结构\n与排水"),
    (5.5, 4.45, "生物呼吸\n速率"),
    (0.9, 2.85, "在剖面与\n景观中的位置"),
    (5.9, 2.85, "气候：降水\n与温度"),
    (3.4, 0.65, "植被密度\n与蒸腾"),
  )
  for (x, y, lab) in boxes {
    line((3.4, 2.85), (x, y), stroke: 0.8pt + luma(70))
    rect((x - 0.85, y - 0.38), (x + 0.85, y + 0.38), fill: rgb("#e8eef5"), stroke: 0.7pt + rgb("#5b6f85"), radius: 3pt)
    content((x, y), text(size: 6.8pt)[#lab])
  }
}, length: 1.0cm)

#let root-resp() = canvas({
  import draw: *
  for (r, col) in ((1.75, rgb("#f7e9c8")), (1.3, rgb("#f4d79c")), (0.85, rgb("#f0c36a")), (0.4, rgb("#e8a53a"))) {
    circle((2.2, 2.35), radius: r, fill: col, stroke: 0.5pt + rgb("#9a6a1f").transparentize(60%))
  }
  // 根
  line((4.6, 3.8), (3.0, 2.7), stroke: 3pt + rgb("#8a5a2b"))
  line((3.0, 2.7), (2.2, 2.35), stroke: 2.2pt + rgb("#8a5a2b"))
  content((2.2, 2.35), text(size: 7pt, weight: "bold", fill: rgb("#5b2f0f"))[根])
  content((2.2, 4.35), text(size: 7pt)[#chem("O2") 较低、#chem("CO2") 较高])
  content((4.75, 2.5), text(size: 8pt, weight: "bold", fill: rgb("#5b2f0f"))[根]
  )
  line((4.35, 2.55), (5.2, 2.25), stroke: 0.8pt + luma(70))
  content((4.95, 1.95), text(size: 6.6pt)[气体向根扩散]
  )
}, length: 0.9cm)

#let microbe-resp() = canvas({
  import draw: *
  // 枯落物
  line((0.5, 3.75), (1.4, 3.95), (2.2, 3.7), stroke: 2pt + rgb("#6b8f3a"))
  for (r, col) in ((1.5, rgb("#eef3e6")), (1.1, rgb("#dbe7c8")), (0.7, rgb("#c5d7a6")), (0.33, rgb("#a9c07d"))) {
    circle((2.4, 2.4), radius: r, fill: col, stroke: 0.5pt + rgb("#6b8f3a").transparentize(50%))
  }
  content((2.4, 2.4), text(size: 6.4pt, weight: "bold")[微生物])
  content((2.4, 4.35), text(size: 7pt)[#chem("O2") 较低、#chem("CO2") 较高])
  content((0.85, 4.25), text(size: 7pt)[枯落物等有机底物]
  )
}, length: 0.9cm)

#let watertable-slope() = canvas({
  import draw: *
  // 山坡
  let surf = ((0.0, 3.9), (1.3, 3.75), (2.8, 3.0), (4.2, 2.25), (5.8, 2.15))
  line(..surf, stroke: 1.2pt + luma(35))
  // 水位
  let wt = ((0.0, 2.85), (1.3, 2.75), (2.8, 2.25), (4.2, 1.75), (5.8, 1.7))
  line(..wt, stroke: 1.2pt + rgb("#2b6cb0"))
  // 饱和带填充
  line((0.0, 2.85), (1.3, 2.75), (2.8, 2.25), (4.2, 1.75), (5.8, 1.7), (5.8, 0.5), (0.0, 0.5), close: true, fill: rgb("#cfe4f2").transparentize(15%), stroke: none)
  content((0.55, 3.35), text(size: 7pt)[包气带（非饱和）])
  content((3.8, 1.2), text(size: 7pt, fill: rgb("#1f4f80"))[饱和带（地下水）])
  content((1.3, 2.5), text(size: 6.8pt, fill: rgb("#1f4f80"))[地下水位]
  )
  // 垂直通气箭头
  for x in (1.0, 2.2, 3.2) {
    line((x, 4.35), (x, 3.55), stroke: (paint: rgb("#4f6b2f"), thickness: 0.9pt, dash: "dashed"))
  }
  content((0.5, 4.6), text(size: 7pt)[山坡上部：通气较好])
  content((4.35, 3.35), text(size: 7pt)[坡脚：水位接近地表])
}, length: 0.95cm)

#let transpiration() = canvas({
  import draw: *
  // 地表
  line((0.0, 2.35), (5.8, 2.35), stroke: 1pt + luma(35))
  // 树木
  for (x, h) in ((0.9, 1.2), (2.0, 1.5), (3.1, 1.35), (4.2, 1.1), (4.9, 0.9)) {
    line((x, 2.35), (x, 2.35 + h * 0.55), stroke: 2.2pt + rgb("#5b3a22"))
    line((x, 2.35 + h * 0.4), (x - 0.35, 2.35 + h), (x, 2.35 + h * 0.85), (x + 0.38, 2.35 + h), close: true, fill: rgb("#4f7a37"), stroke: none)
  }
  // 水位线：休眠季（高）与生长季（低）
  line((0.0, 1.85), (5.8, 1.85), stroke: (paint: rgb("#2b6cb0"), thickness: 1pt, dash: "dashed"))
  content((3.9, 2.0), text(size: 6.6pt, fill: rgb("#1f4f80"))[休眠季水位]
  )
  line((0.0, 1.35), (5.8, 1.35), stroke: 1.2pt + rgb("#2b6cb0"))
  content((3.9, 1.0), text(size: 6.6pt, fill: rgb("#1f4f80"))[生长季水位下降]
  )
  content((0.0, 4.15), text(size: 7.2pt)[蒸腾作用增强 → 土壤水分降低、地下水位下降]
  )
  for x in (1.0, 2.1, 3.2, 4.3) {
    line((x, 3.7), (x, 3.35), stroke: 0.8pt + rgb("#4f8a6a"))
    line((x, 3.7), (x - 0.12, 3.52), stroke: 0.8pt + rgb("#4f8a6a"))
    line((x, 3.7), (x + 0.12, 3.52), stroke: 0.8pt + rgb("#4f8a6a"))
  }
}, length: 0.9cm)

// ---------- Chapter 21 ----------
#let redox-ladder() = canvas({
  import draw: *
  let labels = (
    ([#chem("O2") / #chem("H2O")], [好氧微生物]),
    ([#chem("NO3")#super[–] / #chem("N2")], [反硝化微生物]),
    ([#chem("MnO2") / #chem("Mn^2+")], [锰还原微生物]),
    ([#chem("Fe(OH)3") / #chem("Fe^2+")], [铁还原微生物]),
    ([#chem("SO4")#super[2–] / #chem("H2S")], [硫酸盐还原微生物]),
    ([#chem("CO2") / #chem("CH4")], [产甲烷微生物]),
    ([#chem("H2O") / #chem("H2")], [产氢微生物]),
  )
  let colors = (rgb("#8ecae6"), rgb("#8ecae6"), rgb("#a7d7c5"), rgb("#f4e285"), rgb("#f6bd60"), rgb("#f28482"), rgb("#b8b8f3"))
  let x0 = 1.15
  let y0 = 0.65
  for (k, lab) in labels.enumerate() {
    let xa = x0 + k * 0.78
    let xb = xa + 0.78
    let yt = y0 + (6 - k) * 0.55 + 0.35
    rect((xa, y0 + (6 - k) * 0.55 + 0.15), (xb, yt), fill: colors.at(k), stroke: 0.45pt + luma(110))
    let ymid = y0 + (6 - k) * 0.55 + 0.45
    content((xa + 0.39, ymid), text(size: 5.6pt)[#lab.at(0)])
    // 微生物名称放在右侧
    content((xb + 0.08, ymid + 0.15), text(size: 6.4pt, fill: rgb("#333333"))[#lab.at(1)])
  }
  // 总台阶底色
  // 左侧能级箭头
  line((0.95, 4.45), (0.95, 0.9), stroke: 2.5pt + rgb("#3b3b3b"))
  line((0.95, 4.45), (0.83, 4.2), stroke: 1.5pt + rgb("#3b3b3b"))
  line((0.95, 4.45), (1.07, 4.2), stroke: 1.5pt + rgb("#3b3b3b"))
  content((0.55, 4.9), text(size: 6.8pt, weight: "bold")[能量更高]
  )
  content((0.55, 0.45), text(size: 6.8pt, weight: "bold")[能量更低]
  )
  content((0.18, 2.7), text(size: 6.3pt)[可用能量]
  )
  content((2.4, 5.55), text(size: 8.2pt, weight: "bold", fill: rgb("#3d2a18"))[氧化还原阶梯：电子受体与微生物顺序]
  )
}, length: 0.95cm)

#let delta-g() = canvas({
  import draw: *
  // x轴
  line((0.8, 4.15), (5.8, 4.15), stroke: 0.6pt + luma(90))
  for (k, val) in ("-10", "-5", "0", "+5", "+10", "+15").enumerate() {
    let x = 1.1 + k * 0.76
    line((x, 0.35), (x, 4.15), stroke: 0.3pt + luma(190))
    content((x, 4.38), text(size: 6.2pt)[#val])
  }
  content((3.3, 4.72), text(size: 7.2pt)[ΔG（相对自由能）])
  let rows = (
    ([#chem("O2") 还原], 3.85, 2.15),
    ("反硝化", 3.4, 2.45),
    ("锰还原", 2.95, 2.75),
    ("铁还原", 2.5, 1.75),
    ("硫酸盐还原", 2.05, 1.05),
    ("产甲烷", 1.6, 0.5),
  )
  for (name, y, xend) in rows {
    let x0 = 4.1
    line((xend, y), (x0, y), stroke: 7pt + rgb("#5b84b1"))
    line((xend, y), (xend - 0.12, y + 0.08), stroke: 5pt + rgb("#5b84b1"))
    content((4.35, y), text(size: 6.4pt, fill: rgb("#1f3d5b"))[#name])
  }
}, length: 0.95cm)

// ---------- Chapter 22 ----------
#let wetland-sources() = canvas({
  import draw: *
  let panel(x, letter, lab) = {
    rect((x, 0.8), (x + 2.55, 3.85), stroke: 0.6pt + luma(80))
    // 地面
    line((x + 0.05, 2.65), (x + 2.5, 2.65), stroke: 0.8pt + luma(50))
    line((x + 0.05, 2.2), (x + 2.5, 2.2), stroke: 0.5pt + rgb("#2b6cb0").transparentize(30%))
    content((x + 0.15, 4.15), text(size: 8pt, weight: "bold")[#letter])
    content((x + 1.28, 0.35), text(size: 6.5pt)[#lab])
  }
  panel(0.1, "A", "地下水排泄（复杂流场）")
  // A: 地下水向上
  let x = 0.1
  line((x + 0.7, 1.0), (x + 0.7, 2.35), stroke: 1.1pt + rgb("#2b6cb0"))
  line((x + 0.7, 2.35), (x + 0.6, 2.15), stroke: 1.1pt + rgb("#2b6cb0"))
  line((x + 0.7, 2.35), (x + 0.8, 2.15), stroke: 1.1pt + rgb("#2b6cb0"))
  panel(2.85, "B", "渗流面与坡折处排泄")
  x = 2.85
  line((x + 0.1, 3.1), (x + 1.1, 2.65), (x + 2.45, 2.25), stroke: 0.8pt + luma(50))
  line((x + 1.1, 2.65), (x + 1.5, 2.0), (x + 1.7, 1.4), stroke: 1.1pt + rgb("#2b6cb0"))
  panel(5.6, "C", "河流补给")
  x = 5.6
  line((x + 0.9, 1.1), (x + 0.9, 2.65), stroke: 4pt + rgb("#6aaed6"))
  line((x + 1.45, 2.4), (x + 1.45, 2.05), stroke: 1pt + rgb("#2b6cb0"))
  panel(0.1, "D", "降水补给（无河流流入）")
  x = 0.1
  for k in range(0, 5) {
    line((x + 0.5 + k * 0.45, 3.55), (x + 0.42 + k * 0.45, 3.35), stroke: 1pt + rgb("#2b6cb0"))
  }
  content((0.95, 3.15), text(size: 7pt)[降水]
  )
  line((2.0, 2.1), (2.42, 1.35), stroke: 0.8pt + rgb("#2b6cb0"))
}, length: 0.95cm)

#let wetland-loss() = canvas({
  import draw: *
  // 简化路易斯安那州轮廓
  line((0.4, 3.55), (1.7, 3.7), (2.7, 3.2), (3.6, 3.0), (4.6, 2.6), (5.2, 1.9), (4.8, 1.2), (3.9, 0.9), (2.9, 1.1), (1.9, 1.25), (0.9, 1.8), (0.3, 2.5), close: true, fill: rgb("#e6f0e0"), stroke: 0.7pt + luma(60))
  // 湿地损失区域
  line((3.0, 1.1), (3.7, 1.8), (4.5, 1.7), (4.8, 1.2), (3.9, 0.9), close: true, fill: rgb("#7da6c4").transparentize(20%), stroke: 0.4pt + rgb("#2b6cb0"))
  content((3.85, 1.35), text(size: 5.8pt)[湿地损失区]
  )
  // 圆圈标记人类活动
  for (x, y, filled) in ((1.2, 2.9, true), (2.0, 2.4, false), (2.8, 2.0, true), (3.4, 2.6, false), (4.2, 2.35, true), (2.5, 1.4, false)) {
    if filled { circle((x, y), radius: 0.12, fill: rgb("#222222"), stroke: none) } else { circle((x, y), radius: 0.12, fill: rgb("#ffffff"), stroke: 0.8pt + rgb("#222222")) }
  }
  content((0.4, 4.05), text(size: 7.4pt, weight: "bold")[路易斯安那州南部湿地损失示意]
  )
  // 右侧小图：参数变化
  line((5.65, 1.0), (5.65, 3.6), stroke: 0.6pt + luma(50))
  line((5.65, 1.0), (7.4, 1.0), stroke: 0.6pt + luma(50))
  let pts = ((5.75, 3.3), (6.05, 3.0), (6.35, 2.75), (6.65, 2.5), (6.95, 2.1), (7.25, 1.55))
  line(..pts, stroke: 1pt + rgb("#b02a2a"))
  content((6.25, 3.75), text(size: 6.2pt)[关键参数变化（相对）])
  content((6.55, 0.65), text(size: 5.8pt)[生物多样性、植被覆盖、沉积物、地面沉降])
  // 图例
  circle((0.55, 4.55), radius: 0.1, fill: rgb("#222222"), stroke: none)
  content((0.75, 4.55), text(size: 6pt)[人类活动])
  circle((2.55, 4.55), radius: 0.1, fill: rgb("#ffffff"), stroke: 0.8pt + rgb("#222222"))
  content((2.75, 4.55), text(size: 6pt)[人类活动])
}, length: 0.95cm)

// ---------- Chapter 23 ----------
#let dissolution() = canvas({
  import draw: *
  // 固体
  for i in range(0, 4) {
    for j in range(0, 4) {
      circle((0.45 + i * 0.25, 0.9 + j * 0.25), radius: 0.1, fill: rgb("#e06666"), stroke: 0.4pt + rgb("#a33"))
    }
  }
  content((0.8, 2.35), text(size: 8pt, weight: "bold", fill: rgb("#a33"))[固体])
  content((1.55, 1.4), text(size: 11pt, weight: "bold")[+])
  // 液体
  for k in range(0, 18) {
    let shift = if k > 9 { 0.15 } else { 0.0 }
    let x = 2.0 + calc.rem(k, 5) * 0.28 + shift
    let y = 0.85 + calc.quo(k, 5) * 0.32
    circle((x, y), radius: 0.1, fill: rgb("#6fa8dc"), stroke: 0.3pt + rgb("#3d6fa3"))
  }
  content((2.8, 2.35), text(size: 8pt, weight: "bold", fill: rgb("#2b5f8f"))[液体])
  content((3.65, 1.4), text(size: 11pt, weight: "bold")[→])
  // 溶液
  for k in range(0, 16) {
    let shift = if k > 9 { 0.14 } else { 0.0 }
    let x = 4.2 + calc.rem(k, 5) * 0.28 + shift
    let y = 0.8 + calc.quo(k, 5) * 0.3
    let col = if calc.rem(k, 3) == 0 { rgb("#e06666") } else { rgb("#6fa8dc") }
    circle((x, y), radius: 0.1, fill: col, stroke: 0.3pt + luma(110))
  }
  content((5.0, 2.35), text(size: 8pt, weight: "bold", fill: rgb("#5b3d8a"))[溶液])
  content((0.15, 2.8), text(size: 8.4pt, weight: "bold")[固体溶于液体形成溶液：每个溶质分子被水分子包围])
}, length: 0.95cm)

#let surface-area() = canvas({
  import draw: *
  let cube(x, y, s, n, lab) = {
    for i in range(0, n) {
      for j in range(0, n) {
        rect((x + i * s / n, y + j * s / n), (x + (i + 1) * s / n, y + (j + 1) * s / n), fill: rgb("#6c8fc7"), stroke: 0.3pt + luma(70))
      }
    }
    content((x + s / 2, y - 0.25), text(size: 6.2pt)[#lab])
  }
  cube(0.4, 3.0, 1.0, 1, "1 个颗粒，边长 5 mm；表面积 = 150 mm²")
  cube(0.4, 1.2, 1.0, 2, "8 个颗粒，边长 2.5 mm；总表面积 = 300 mm²")
  cube(3.6, 3.0, 1.0, 4, "64 个颗粒，边长 1.25 mm；总表面积 = 600 mm²")
  cube(3.6, 1.2, 1.0, 8, "512 个颗粒，边长 0.625 mm；总表面积 = 1200 mm²")
  content((2.55, 4.55), text(size: 8pt, weight: "bold")[颗粒越小，总表面积越大])
}, length: 0.95cm)

// ---------- Chapter 30 ----------
#let cec-displacement() = canvas({
  import draw: *
  let step(x, n, title, col) = {
    rect((x, 2.2), (x + 2.2, 4.1), fill: rgb("#f7f9fb"), stroke: 0.6pt + luma(90))
    content((x + 1.1, 4.45), text(size: 6.7pt, weight: "bold", fill: rgb("#1f3d5b"))[#n. #title])
    // 表面
    line((x + 0.15, 2.55), (x + 2.05, 2.55), stroke: 1.6pt + rgb("#6b4b2a"))
    for k in range(0, 5) {
      content((x + 0.3 + k * 0.38, 2.8), text(size: 6.2pt)[–])
    }
  }
  step(0.0, "1", [用 #chem("NH4")#super[+] 饱和表面], rgb("#8ecae6"))
  for k in range(0, 5) { content((0.3 + k * 0.38, 3.15), text(size: 5pt, fill: rgb("#1f5fa8"))[#chem("NH4")#super[+]]) }
  content((2.35, 3.1), text(size: 10pt)[→])
  step(2.65, "2", [用 K#super[+] 置换 #chem("NH4")#super[+]], rgb("#f4a582"))
  for k in range(0, 5) { content((2.95 + k * 0.38, 3.15), text(size: 5.2pt, fill: rgb("#b0450f"))[K#super[+]]) }
  content((5.0, 3.1), text(size: 10pt)[→])
  step(5.3, "3", [测定溶液中的 #chem("NH4")#super[+]], rgb("#a9d18e"))
  for k in range(0, 5) { content((5.6 + k * 0.38, 3.15), text(size: 5pt, fill: rgb("#2f6b2f"))[#chem("NH4")#super[+]]) }
  content((0.0, 1.45), text(size: 7pt)[先以 #chem("NH4")+ 饱和全部交换位点 → 再用过量 K+ 把 #chem("NH4")+ 置换进入溶液 → 测定置换出的 #chem("NH4")+，其量等于 CEC。])
}, length: 0.95cm)

// ---------- Chapter 32 ----------
#let acid-rain() = canvas({
  import draw: *
  // 工厂
  rect((0.2, 0.7), (1.1, 1.9), fill: rgb("#9aa7b4"), stroke: 0.5pt + luma(60))
  line((0.45, 1.9), (0.45, 2.65), stroke: 2pt + rgb("#7a4a1f"))
  content((0.55, 3.0), text(size: 6pt)[SO#sub[x]、NO#sub[x]])
  // 云
  circle((2.8, 2.9), radius: 0.45, fill: rgb("#8b95a1"), stroke: none)
  circle((3.25, 3.05), radius: 0.55, fill: rgb("#8b95a1"), stroke: none)
  circle((3.8, 2.9), radius: 0.42, fill: rgb("#8b95a1"), stroke: none)
  content((3.3, 3.65), text(size: 7.4pt, weight: "bold")[大气中的反应])
  // 雨
  for k in range(0, 6) {
    line((2.4 + k * 0.3, 2.35), (2.32 + k * 0.3, 2.0), stroke: 1pt + rgb("#2b6cb0"))
  }
  content((3.3, 1.55), text(size: 6.6pt)[#chem("H2SO4")、#chem("HNO3") 随降水进入土壤])
  // 土壤
  rect((2.2, 0.15), (4.4, 0.85), fill: rgb("#8a6a45"), stroke: 0.5pt + luma(60))
  content((3.3, 0.5), text(size: 6.4pt, fill: rgb("#fff"))[土壤酸化])
  // 箭头与文字
  line((0.9, 2.4), (2.35, 2.9), stroke: 1pt + luma(60))
  content((0.1, 4.25), text(size: 7pt, weight: "bold", fill: rgb("#7a2a0a"))[1. 化石燃料燃烧排放 SO#sub[x]、NO#sub[x]])
  content((3.05, 4.25), text(size: 7pt, weight: "bold", fill: rgb("#8a5a1f"))[2. #chem("SO2")+½#chem("O2")+#chem("H2O")→#chem("H2SO4"); 2#chem("NO2")+½#chem("O2")+#chem("H2O")→2#chem("HNO3")])
  content((3.05, 4.68), text(size: 7pt, weight: "bold", fill: rgb("#1f4f80"))[3. 酸雨使土壤酸化])
}, length: 0.95cm)
