#import "@preview/cetz:0.5.3": canvas, draw

// ---------- 通用：图 2.1 事业领域排名变化图 ----------
#let fig21() = canvas({
  let c1 = rgb("#d98b8b")
  let c2 = rgb("#4fa3a5")
  let c3 = rgb("#e0605a")
  let c4 = rgb("#6aa0c8")
  let c5 = rgb("#8e7cc3")
  let c6 = rgb("#8fbf6a")
  let c7 = rgb("#c39a3d")
  let c8 = rgb("#5fb8a0")
  let cols = (c1, c2, c3, c4, c5, c6, c7, c8)
  let xs = (2.6, 7.7, 12.8)
  // 每条线：标签、三列数值（缺省为 none）、颜色
  let rows = (
    ("儿童、母亲与妇女", ("31.3", "22.1", "14.7"), c1, 1, 2, 3),
    ("卫生", ("22.4", "23.2", "32.2"), c2, 2, 1, 1),
    ("体育与休闲", ("13.4", "14.9", "9.1"), c3, 3, 3, 5),
    ("住房", ("10.4", "12.2", "1.4"), c4, 4, 4, 8),
    ("人道主义援助与减贫", ("9.0", "25.2", "25.2"), c5, 5, 5, 2),
    ("教育与启蒙", ("6.0", "9.9", "4.2"), c6, 6, 6, 7),
    ("犯罪预防与康复", ("4.5", "8.8", "1.4"), c7, 7, 7, 8),
    ("宗教、文化与慈善", ("1.5", "7.7", "9.1"), rgb("#b07aa1"), 8, 8, 4),
    ("环境", ("none", "4.4", "9.8"), c8, 0, 9, 4),
    ("国防与国家", ("none", "2.8", "2.8"), rgb("#8a9a4a"), 0, 10, 6),
  )
  let ypos(r) = 10.6 - 0.92 * r
  // 绘制连线
  for it in rows.slice(0, 9) {
    let (name, vals, col, r1, r2, r3) = it
    if r1 > 0 { draw.line((xs.at(0), ypos(r1)), (xs.at(1), ypos(r2)), stroke: 0.9pt + col) }
    draw.line((xs.at(1), ypos(r2)), (xs.at(2), ypos(r3)), stroke: 0.9pt + col)
  }
  // 数值标签框与左右文字
  let boxes = (
    (0, 1, "31.3 %", c1), (0, 2, "22.4 %", c2), (0, 3, "13.4 %", c3), (0, 4, "10.4 %", c4),
    (0, 5, "9 %", c5), (0, 6, "6 %", c6), (0, 7, "4.5 %", c7), (0, 8, "1.5 %", c8),
    (1, 1, "23.2 %", c2), (1, 2, "22.1 %", c1), (1, 3, "14.9 %", c3), (1, 4, "12.2 %", c4),
    (1, 5, "9.9 %", c6), (1, 6, "8.8 %", c7), (1, 7, "7.7 %", rgb("#b07aa1")), (1, 8, "4.4 %", c8),
    (1, 9, "3.3 %", rgb("#b0b0b0")), (1, 10, "2.8 %", rgb("#8a9a4a")),
    (2, 1, "32.2 %", c2), (2, 2, "25.2 %", c5), (2, 3, "14.7 %", c1), (2, 4, "9.8 %", c8),
    (2, 5, "9.1 %", c3), (2, 6, "4.2 %", c6), (2, 7, "2.8 %", rgb("#8a9a4a")), (2, 8, "1.4 %", c4),
  )
  for b in boxes {
    let (ci, r, txt, col) = b
    let (x, y) = (xs.at(ci), ypos(r))
    draw.rect((x - 1.15, y - 0.24), (x + 1.15, y + 0.24), fill: white, stroke: 0.5pt + luma(140), radius: 0.08)
    draw.content((x, y), text(size: 7.2pt, fill: luma(35), txt))
  }
  // 左侧标签
  let left = (
    (1, "儿童、母亲与妇女", c1), (2, "卫生", c2), (3, "体育与休闲", c3), (4, "住房", c4),
    (5, "人道主义援助与减贫", c5), (6, "教育与启蒙", c6), (7, "犯罪预防与康复", c7),
    (8, "宗教、文化与慈善", rgb("#b07aa1")),
  )
  for l in left {
    let (r, txt, col) = l
    draw.content((0.9, ypos(r)), anchor: "east", text(size: 7.4pt, fill: col, weight: "bold", txt))
  }
  draw.line((0.95, ypos(1)), (1.4, ypos(1)), stroke: 0.8pt + c1)
  draw.content((0.9, ypos(8) + 0.55), anchor: "east", text(size: 7.4pt, fill: c8, weight: "bold", "环境"))
  draw.line((0.95, ypos(8) + 0.55), (1.4, ypos(8) + 0.55), stroke: 0.8pt + c8)
  // 右侧标签（显式微调纵坐标，避免中文标签互相重叠）
  let right = (
    (1, "卫生", c2, 0.0), (2, "人道主义援助与减贫", c5, 0.0), (3, "儿童、母亲与妇女", c1, 0.0),
    (4, "环境", c8, -0.32), (4, "宗教、文化与慈善", rgb("#b07aa1"), 0.36),
    (5, "体育与休闲", c3, -0.18), (6, "国防与国家", rgb("#8a9a4a"), 0.0),
    (7, "教育与启蒙", c6, 0.0), (8, "住房", c4, 0.31), (8, "犯罪预防与康复", c7, -0.29),
  )
  for rr in right {
    let (r, txt, col, dy) = rr
    let yy = ypos(r) + dy
    draw.line((13.95, yy), (14.3, yy), stroke: 0.8pt + col)
    draw.content((14.4, yy), anchor: "west", text(size: 7.4pt, fill: col, weight: "bold", txt))
  }
  for (i, lab) in ("1910", "1965", "2020").enumerate() {
    draw.content((xs.at(i), 0.35), text(size: 8pt, fill: luma(50), lab))
  }
  draw.content((7.7, 11.15), text(size: 8.6pt, fill: luma(40), weight: "bold", "按隶属于某一事业领域的公民社会组织领导者比例排序"))
})

// ---------- 图 2.2 出生队列山脊图 ----------
#let fig22() = canvas({
  let base = (1.0, 2.6, 4.2)
  let labels = ("1910", "1965", "2020")
  let profs = (
    ((1800,0),(1830,0.02),(1840,0.12),(1848,0.45),(1855,0.72),(1862,0.55),(1868,0.30),(1878,0.12),(1890,0.02),(1900,0)),
    ((1830,0),(1860,0.03),(1880,0.20),(1890,0.55),(1900,0.85),(1910,0.65),(1920,0.35),(1932,0.15),(1945,0.02),(1960,0)),
    ((1880,0),(1915,0.02),(1928,0.18),(1938,0.60),(1945,0.95),(1952,0.70),(1958,0.75),(1965,0.45),(1978,0.15),(1995,0.02),(2000,0)),
  )
  let fx(y) = 1.0 + (y - 1800) / 200 * 13.5
  for (idx, pr) in profs.enumerate() {
    let y0 = base.at(idx)
    let pts = pr.map(((x, h)) => (fx(x), y0 + h * 1.15))
    let area = ((fx(1800), y0),) + pts + ((fx(2000), y0),)
    draw.line(..area, close: true, fill: rgb("#c9c9c9"), stroke: none)
    draw.line(..pts, stroke: 0.7pt + luma(70))
    let med = (1855, 1900, 1945).at(idx)
    draw.line((fx(med), y0), (fx(med), y0 + 1.05), stroke: 0.6pt + luma(45))
    draw.line((1.0, y0), (14.5, y0), stroke: 0.6pt + luma(50))
    draw.content((0.85, y0), anchor: "east", text(size: 7.5pt, fill: luma(40), labels.at(idx)))
  }
  for i in range(0, 9) {
    let y = 1800 + i * 25
    draw.line((fx(y), 0.86), (fx(y), 0.94), stroke: 0.5pt + luma(70))
    draw.content((fx(y), 0.55), text(size: 6.5pt, fill: luma(45), str(y)))
  }
  draw.content((7.75, 0.18), text(size: 7.6pt, fill: luma(45), "出生年份"))
})

// ---------- 图 2.3 精英社会背景比例 ----------
#let fig23() = canvas({
  let groups = (("全部", (46, 53, 40, 43, 35, 40)), ("低于中位年龄", (48, 44, 40, 42, 33, 37)), ("高于中位年龄", (45, 61, 36, 44, 36, 43)))
  let xs = (3.5, 7.2, 10.9)
  let w = 0.55
  let yh(h) = h / 62.0 * 3.2
  let basey = (9.0, 5.6, 2.2)
  for (gi, g) in groups.enumerate() {
    let by = basey.at(gi)
    draw.line((2.2, by), (12.4, by), stroke: 0.6pt + luma(60))
    for (t, lab) in range(0, 3).zip(("1910", "1965", "2020")) {
      let (a, b) = (g.at(1).at(t * 2), g.at(1).at(t * 2 + 1))
      draw.rect((xs.at(t) - w - 0.05, by), (xs.at(t) - 0.05, by + yh(a)), fill: rgb("#eb9a9a"), stroke: none)
      draw.rect((xs.at(t) + 0.05, by), (xs.at(t) + w + 0.05, by + yh(b)), fill: rgb("#6aa8c8"), stroke: none)
      draw.content((xs.at(t), by - 0.35), text(size: 7.2pt, fill: luma(40), lab))
    }
    draw.content((1.9, by + yh(50)), anchor: "east", text(size: 6.8pt, fill: luma(40), rotate(-90deg, reflow: true, "比例")))
    draw.content((13.0, by + yh(45)), anchor: "west", text(size: 7.2pt, fill: luma(45), g.at(0)))
    draw.content((2.0, by + 0.1), anchor: "east", text(size: 6.8pt, fill: luma(45), "0 %"))
    draw.content((2.0, by + yh(40)), anchor: "east", text(size: 6.8pt, fill: luma(45), "40 %"))
    draw.content((2.0, by + yh(60)), anchor: "east", text(size: 6.8pt, fill: luma(45), "60 %"))
  }
  // 图例
  draw.rect((14.0, 8.35), (14.4, 8.62), fill: rgb("#eb9a9a"), stroke: none)
  draw.content((14.55, 8.48), anchor: "west", text(size: 7pt, fill: luma(40), "整个《名人录》"))
  draw.rect((14.0, 7.85), (14.4, 8.12), fill: rgb("#6aa8c8"), stroke: none)
  draw.content((14.55, 7.98), anchor: "west", text(size: 7pt, fill: luma(40), "公民社会组织精英"))
})

// ---------- 图 2.4 精英派系相对规模 ----------
#let fig24() = canvas({
  let cols = (rgb("#eb9a9a"), rgb("#8fc6a0"), rgb("#6aa8c8"))
  let groups = (
    ("全部", ((13, 45, 44, 12, 42, 32, 18, 44, 42), (8, 42, 38, 18, 40, 32, 22, 38, 36), (12, 44, 46, 8, 40, 38, 20, 32, 42))),
    ("低于中位年龄", ((9, 48, 46, 22, 42, 30, 26, 40, 20), (14, 40, 34, 30, 34, 32, 20, 30, 46), (6, 36, 40, 24, 38, 42, 20, 34, 38))),
    ("高于中位年龄", ((10, 46, 40, 14, 46, 36, 14, 36, 28), (8, 44, 36, 16, 40, 38, 18, 38, 40), (10, 42, 44, 12, 36, 40, 18, 36, 44))),
  )
  let xs = (3.4, 6.6, 9.8)
  let basey = (9.0, 5.6, 2.2)
  let yh(h) = h / 62.0 * 3.0
  for (gi, g) in groups.enumerate() {
    let by = basey.at(gi)
    draw.line((2.4, by), (12.4, by), stroke: 0.6pt + luma(60))
    for (t, lab) in range(0, 3).zip(("1910", "1965", "2020")) {
      let vals = g.at(1).at(t).slice(0, 3)
      let vals2 = g.at(1).at(t).slice(3, 6)
      // 三组柱：文化、专业、经济；前实心（整个名人录），后斜线（CSO精英）
      for k in range(3) {
        let x0 = xs.at(t) + (k - 1.5) * 0.48
        draw.rect((x0 - 0.2, by), (x0 + 0.2, by + yh(vals.at(k))), fill: cols.at(k), stroke: none)
        draw.rect((x0 + 0.2, by), (x0 + 0.6, by + yh(vals2.at(k))), fill: cols.at(k).lighten(20%), stroke: 0.5pt + cols.at(k))
      }
      draw.content((xs.at(t) + 0.1, by - 0.35), text(size: 7.2pt, fill: luma(40), lab))
    }
    draw.content((2.3, by + yh(50)), anchor: "east", text(size: 6.8pt, fill: luma(40), "比例"))
    draw.content((12.8, by + yh(45)), anchor: "west", text(size: 7.2pt, fill: luma(45), g.at(0)))
    for v in (0, 20, 40, 60) { draw.content((2.0, by + yh(v)), anchor: "east", text(size: 6.6pt, fill: luma(45), str(v) + " %")) }
  }
  // 图例
  draw.content((13.6, 9.4), anchor: "west", text(size: 7pt, weight: "bold", fill: luma(40), "派系"))
  for (k, lab) in ("文化", "专业", "经济").enumerate() {
    draw.rect((13.6, 8.9 - k * 0.42), (13.95, 9.12 - k * 0.42), fill: cols.at(k), stroke: none)
    draw.content((14.05, 9.0 - k * 0.42), anchor: "west", text(size: 7pt, fill: luma(40), lab))
  }
  draw.content((13.6, 7.25), anchor: "west", text(size: 7pt, weight: "bold", fill: luma(40), "总体"))
  draw.rect((13.6, 6.65), (13.95, 6.87), fill: rgb("#dddddd"), stroke: 0.5pt + luma(80))
  draw.content((14.05, 6.76), anchor: "west", text(size: 7pt, fill: luma(40), "整个《名人录》"))
  draw.rect((13.6, 6.2), (13.95, 6.42), fill: rgb("#f2f2f2"), stroke: 0.5pt + luma(80))
  draw.line((13.6, 6.2), (13.8, 6.42), stroke: 0.5pt + luma(80))
  draw.line((13.72, 6.2), (13.95, 6.45), stroke: 0.5pt + luma(80))
  draw.content((14.05, 6.31), anchor: "west", text(size: 7pt, fill: luma(40), "公民社会组织精英"))
})

// ---------- 图 2.5 与其他部门的隶属关系 ----------
#let fig25() = canvas({
  // 每条：名称、颜色、三列（名次，数值）
  let items = (
    ("国家", rgb("#b07aa1"), ((1, "11.9 %"), (1, "14.9 %"), (1, "15.4 %")), 0.0),
    ("企业", rgb("#d98b8b"), ((2, "7.5 %"), (3, "12.2 %"), (3, "12.6 %")), 0.0),
    ("企业协会", rgb("#c39a3d"), ((3, "6 %"), (4, "11 %"), (5, "9.1 %")), 0.38),
    ("利益集团", rgb("#8fbf6a"), ((4, "3 %"), (6, "9.4 %"), (6, "8.4 %")), 0.0),
    ("科学与教育", rgb("#8e7cc3"), ((4.6, ""), (5, "7.7 %"), (5, "7.7 %")), 0.0),
    ("法律", rgb("#4fa3a5"), ((5.4, "1.5 %"), (6.6, "7.2 %"), (8, "4.9 %")), 0.0),
    ("政治", rgb("#4a90d9"), ((5.9, ""), (7, "2.2 %"), (5, "7.7 %")), -0.38),
    ("文化/媒体", rgb("#8a9a4a"), ((0, ""), (2, "none"), (2, "12.6 %")), 0.0),
    ("军事", rgb("#6aa0c8"), ((0, ""), (0, ""), (9, "1.4 %")), 0.08),
    ("工会", rgb("#e08aa8"), ((0, ""), (0, ""), (9.5, "0.7 %")), -0.2),
  )
  let xs = (4.2, 7.9, 11.6)
  let ypos(r) = 10.4 - r * 0.87
  // 手工连线（保持排序变化）
  let segs = (
    ((1, 1), (1, 1), (1, 1), rgb("#b07aa1")),
    ((2, 2), (3, 3), (3, 3), rgb("#d98b8b")),
    ((3, 3), (4, 4), (5, 5), rgb("#c39a3d")),
    ((4, 4), (6, 6), (6, 6), rgb("#8fbf6a")),
    ((4.6, 4.6), (5, 5), (5, 5), rgb("#8e7cc3")),
    ((5.4, 5.4), (6.6, 6.6), (8, 8), rgb("#4fa3a5")),
    ((5.9, 5.9), (7, 7), (5, 5), rgb("#4a90d9")),
    ((0, 0), (2, 2), (2, 2), rgb("#8a9a4a")),
    ((0, 0), (0, 0), (9, 9), rgb("#6aa0c8")),
    ((0, 0), (0, 0), (9.5, 9.5), rgb("#e08aa8")),
  )
  for s in segs {
    let (a, b, c, col) = s
    if a.at(0) > 0 { draw.line((xs.at(0), ypos(a.at(0))), (xs.at(1), ypos(b.at(0))), stroke: 1pt + col) }
    if b.at(0) > 0 { draw.line((xs.at(1), ypos(b.at(0))), (xs.at(2), ypos(c.at(0))), stroke: 1pt + col) }
  }
  for it in items {
    let (name, col, vals, dy) = it
    // 左侧标签（放在数值框左侧，避免被框遮挡）
    let r0 = vals.at(0).at(0)
    if r0 > 0 {
      draw.content((3.0, ypos(r0)), anchor: "east", text(size: 7pt, fill: col, weight: "bold", name))
      draw.line((3.05, ypos(r0)), (xs.at(0) - 0.87, ypos(r0)), stroke: 0.7pt + col)
    }
    let r2 = vals.at(2).at(0)
    if r2 > 0 {
      let yl = ypos(r2) + dy
      draw.content((12.76, yl), anchor: "west", text(size: 7pt, fill: col, weight: "bold", name))
      draw.line((xs.at(2) + 0.87, ypos(r2)), (12.7, yl), stroke: 0.7pt + col)
    }
    for (ci, v) in vals.enumerate() {
      if v.at(0) > 0 and v.at(1) != "" and v.at(1) != "none" {
        let (x, y) = (xs.at(ci), ypos(v.at(0)))
        draw.rect((x - 0.85, y - 0.22), (x + 0.85, y + 0.22), fill: white, stroke: 0.5pt + luma(140), radius: 0.06)
        draw.content((x, y), text(size: 6.8pt, fill: luma(35), v.at(1)))
      }
    }
  }
  for (i, lab) in ("1910", "1965", "2020").enumerate() {
    draw.content((xs.at(i), 0.75), text(size: 7.5pt, fill: luma(45), lab))
  }
  draw.content((7.9, 0.15), text(size: 7.6pt, fill: luma(40), "按在某一部门拥有一个以上领导职位的公民社会组织领导者比例排列的其他部门隶属关系"))
})

// ---------- 图 4.1 三种精英识别方法及其交集 ----------
#let fig41() = canvas({
  let r = 1.55
  let c1 = (4.1, 5.0)
  let c2 = (2.55, 3.0)
  let c3 = (5.65, 3.0)
  draw.circle(c1, radius: r, stroke: 1.1pt + luma(20), fill: none)
  draw.circle(c2, radius: r, stroke: 1.1pt + luma(20), fill: none)
  draw.circle(c3, radius: r, stroke: 1.1pt + luma(20), fill: none)
  draw.content((4.1, 7.05), text(size: 7.6pt, fill: luma(25), "可见精英"))
  draw.content((1.35, 0.95), text(size: 7.6pt, fill: luma(25), align(center)[职位\\精英]))
  draw.content((6.85, 0.95), text(size: 7.6pt, fill: luma(25), align(center)[声望\\精英]))
  draw.content((4.1, 3.05), text(size: 7.2pt, fill: luma(25), "内核精英"))
})

// ---------- 图 9.1 CSP 的精神气质与精英形成时间线 ----------
#let fig91() = canvas({
  let phases = (
    ("1990 年代", ("“继承的”慈善事业", "Fob 及其统治集团仍与银行相连")),
    ("2000—2006", ("走向战略慈善", "新公共管理", "政策制定中的专业知识")),
    ("2007—2008", ("战略慈善的巩固", "新公共管理", "政策制定专业知识")),
    ("2009—2015", ("“整合的”战略慈善", "引入影响力慈善", "（社会住房基金）")),
    ("2016—2018", ("进一步扩展至影响力金融", "六个乘数向量")),
  )
  let x0 = 0.2
  let w = 2.9
  for (i, ph) in phases.enumerate() {
    let x = x0 + i * 3.02
    draw.rect((x, 6.4), (x + w, 9.6), fill: rgb("#e3e7ee"), stroke: 0.6pt + rgb("#8fa0b5"))
    draw.content((x + 0.15, 9.3), anchor: "west", text(size: 7.3pt, weight: "bold", fill: luma(30), ph.at(0)))
    for (j, line) in ph.at(1).enumerate() {
      draw.content((x + 0.15, 8.8 - j * 0.5), anchor: "west", text(size: 6.5pt, fill: luma(35), "• " + line))
    }
  }
  // 阶段箭头
  draw.line((1.6, 5.95), (13.4, 5.95), stroke: 0.8pt + luma(80))
  for x in (4.0, 7.0, 10.0, 13.0) {
    draw.line((x, 6.05), (x + 0.25, 5.95), stroke: 0.8pt + luma(80))
    draw.line((x, 5.85), (x + 0.25, 5.95), stroke: 0.8pt + luma(80))
  }
  draw.rect((3.4, 4.55), (10.5, 5.35), fill: rgb("#d6e4ef"), stroke: 0.5pt + rgb("#8fa0b5"))
  draw.content((6.95, 4.95), text(size: 6.8pt, fill: luma(30), "创业精神、可测量性、创新能力、承担风险"))
  draw.rect((10.7, 3.55), (15.1, 4.35), fill: rgb("#d6e4ef"), stroke: 0.5pt + rgb("#8fa0b5"))
  draw.content((12.9, 3.95), text(size: 6.8pt, fill: luma(30), align(center)[金融投资者、中介、逻辑与工具\\所发挥的作用日益增强]))
  draw.rect((0.2, 1.6), (7.55, 3.0), fill: rgb("#f2c9a8"), stroke: 0.5pt + rgb("#b08260"))
  draw.content((0.35, 2.55), anchor: "west", block(width: 7.0cm, text(size: 6.6pt, fill: luma(25))[在第二届董事会任期内（1996—1999），一个独特的 CSP 精英开始出现；到第三届任期（2000—2003），它已得到巩固。]))
  draw.rect((7.75, 1.6), (15.1, 3.0), fill: rgb("#f2c9a8"), stroke: 0.5pt + rgb("#b08260"))
  draw.content((7.9, 2.55), anchor: "west", block(width: 7.0cm, text(size: 6.6pt, fill: luma(25))[自 2004 年起，一个拥有自身精神气质和反复出现特征的 CSP 精英的形成，尽管各届董事会存在差异，可被视为已经完成。]))
})

// ---------- 图 9.2 按宏观领域与具体领域划分的隶属关系 ----------
#let fig92() = canvas({
  let panels = (
    ("政治、政策制定者、协会", (("政策/FOB", rgb("#2c5fa8"), (52, 57, 60, 61, 55, 46, 51)), ("政治", rgb("#e07020"), (48, 45, 30, 41, 45, 26, 49)), ("政治/宗教协会", rgb("#9a9a9a"), (28, 28, 22, 24, 33, 24, 9)))),
    ("商业与金融", (("商业", rgb("#2c5fa8"), (31, 32, 44, 54, 39, 48, 38)), ("金融", rgb("#e07020"), (48, 46, 33, 24, 46, 53, 35)), ("利益集团", rgb("#9a9a9a"), (26, 28, 22, 24, 33, 31, 22)))),
    ("知识", (("学术界", rgb("#2c5fa8"), (44, 46, 39, 42, 56, 53, 48)), ("智库/研究中心", rgb("#e07020"), (40, 42, 47, 55, 72, 63, 48)), ("媒体", rgb("#9a9a9a"), (30, 18, 22, 15, 14, 13, 9)))),
    ("专业人士（建筑师、医生、律师、法官、会计师）", (("专业人士", rgb("#2c5fa8"), (20, 21, 14, 21, 20, 20, 22)),)),
  )
  let bx = (0.3, 7.85)
  let by = (7.7, 3.6)
  for (pi, pan) in panels.enumerate() {
    let ox = bx.at(calc.floor(pi / 2))
    let oy = by.at(calc.rem(pi, 2))
    let (title, series) = pan
    draw.rect((ox, oy), (ox + 7.1, oy + 3.7), fill: rgb("#f4f6f9"), stroke: 0.6pt + rgb("#b0b8c2"))
    draw.content((ox + 3.55, oy + 3.45), text(size: 7.4pt, weight: "bold", fill: luma(35), title))
    let x0 = ox + 0.6
    let x1 = ox + 6.7
    let y0 = oy + 0.55
    let y1 = oy + 2.75
    let sx(i) = x0 + i * (x1 - x0) / 6
    let sy(v) = y0 + v / 80 * (y1 - y0)
    for v in (0, 40, 80) {
      draw.line((x0, sy(v)), (x1, sy(v)), stroke: 0.3pt + luma(190))
    }
    for i in range(0, 7) {
      draw.content((sx(i), y0 - 0.28), text(size: 5.4pt, fill: luma(45), ("I", "II", "III", "IV", "V", "VI", "VII").at(i)))
    }
    draw.content((ox + 0.35, oy + 0.18), anchor: "west", text(size: 5.0pt, fill: luma(50), "届次 年份"))
    for (si, s) in series.enumerate() {
      let (name, col, vals) = s
      let pts = vals.enumerate().map(((i, v)) => (sx(i), sy(v)))
      draw.line(..pts, stroke: 0.9pt + col)
      for (i, v) in vals.enumerate() {
        draw.circle((sx(i), sy(v)), radius: 0.035, fill: col, stroke: none)
        if i == 0 or i == 2 or i == 4 or i == 6 {
          draw.content((sx(i), sy(v) + 0.22), text(size: 5.2pt, fill: col, str(v)))
        }
      }
      // 图例
      draw.line((ox + 0.45 + si * 2.1, oy + 3.05), (ox + 0.95 + si * 2.1, oy + 3.05), stroke: 0.9pt + col)
      draw.content((ox + 1.0 + si * 2.1, oy + 3.05), anchor: "west", text(size: 5.5pt, fill: luma(35), name))
    }
  }
})

// ---------- 图 9.3 第一与第二职业领域隶属关系 ----------
#let fig93() = canvas({
  draw.rect((0, 0.2), (14.4, 7.2), fill: rgb("#f4f6f9"), stroke: 0.6pt + rgb("#b0b8c2"))
  let series = (
    ("学术界", rgb("#5b8f3a"), (44, 46, 39, 45, 56, 53, 48)),
    ("商业", rgb("#c0392b"), (30, 32, 33, 38, 25, 46, 39)),
    ("金融", rgb("#2c5fa8"), (44, 29, 17, 14, 6, 3, 4)),
    ("政治", rgb("#e0a020"), (26, 31, 34, 27, 45, 33, 30)),
  )
  let x0 = 1.2
  let x1 = 13.5
  let y0 = 1.2
  let y1 = 5.8
  let sx(i) = x0 + i * (x1 - x0) / 6
  let sy(v) = y0 + v / 60 * (y1 - y0)
  for v in (0, 20, 40, 60) {
    draw.line((x0, sy(v)), (x1, sy(v)), stroke: 0.3pt + luma(190))
    draw.content((x0 - 0.2, sy(v)), anchor: "east", text(size: 5.8pt, fill: luma(50), str(v)))
  }
  for (i, lab) in ("I 届", "II 届", "III 届", "IV 届", "V 届", "VI 届", "VII 届").enumerate() {
    draw.content((sx(i), y0 - 0.45), text(size: 6.2pt, fill: luma(45), lab))
  }
  for (si, s) in series.enumerate() {
    let (name, col, vals) = s
    let pts = vals.enumerate().map(((i, v)) => (sx(i), sy(v)))
    draw.line(..pts, stroke: 1pt + col)
    for (i, v) in vals.enumerate() {
      draw.circle((sx(i), sy(v)), radius: 0.05, fill: col, stroke: none)
      draw.content((sx(i), sy(v) + 0.28), text(size: 5.8pt, fill: col, str(v)))
    }
    draw.rect((2.0 + si * 2.5, 6.75), (2.35 + si * 2.5, 6.98), fill: col, stroke: none)
    draw.content((2.45 + si * 2.5, 6.86), anchor: "west", text(size: 6.4pt, fill: luma(35), name))
  }
})
