// ============================================================
//  示意图（CeTZ 重绘，中文标注）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let fig-label(txt) = text(size: 8pt, font: ("Times New Roman", "Noto Sans SC"), txt)

// 原书图 1.1：实证社会科学的研究工作流
#let fig-workflow() = canvas(length: 1cm, {
  import draw: *
  // 灰色背景：本书涵盖的数据处理阶段
  rect((-3.3, 0.45), (0.15, -1.75), fill: luma(225), stroke: none)
  // 三个阶段的矩形框
  rect((-5.6, 0.45), (-3.7, -0.25), stroke: 0.5pt + black, fill: white, radius: 0pt)
  content((-4.65, 0.1), align(center, fig-label("数据收集")))
  rect((-2.65, 0.45), (-0.75, -0.25), stroke: 0.5pt + black, fill: white, radius: 0pt)
  content((-1.7, 0.1), align(center, fig-label("数据处理")))
  rect((0.5, 0.45), (2.4, -0.25), stroke: 0.5pt + black, fill: white, radius: 0pt)
  content((1.45, 0.1), align(center, fig-label("数据分析")))
  // 数据收集 → 原始数据集
  line((-4.65, -0.25), (-4.65, -1.2), (-3.95, -1.2), stroke: 0.5pt + black)
  content((-4.55, -1.55), fig-label("原始数据集"))
  // 原始数据集 → 数据处理（向上箭头）
  line((-3.35, -1.35), (-3.35, -0.9), (-1.7, -0.9), (-1.7, -0.25), stroke: 0.5pt + black)
  line((-1.7, -0.55), (-1.7, -0.25), stroke: 0.5pt + black, mark: (end: "stealth", scale: 0.6))
  // 数据处理 → 分析数据集
  line((-1.2, -0.25), (-1.2, -1.35), stroke: 0.5pt + black)
  line((-1.2, -1.35), (-0.7, -1.35), stroke: 0.5pt + black, mark: (end: "stealth", scale: 0.6))
  content((-0.15, -1.55), fig-label("分析数据集"))
  // 分析数据集 → 数据分析（向上箭头）
  line((0.3, -1.35), (0.75, -1.35), (0.75, -0.65), (1.45, -0.65), (1.45, -0.25), stroke: 0.5pt + black)
  line((1.45, -0.55), (1.45, -0.25), stroke: 0.5pt + black, mark: (end: "stealth", scale: 0.6))
})

// 原书图 5.7：空间不平等得分直方图
#let fig-histogram() = canvas(length: 1cm, {
  import draw: *
  let w = 7.2
  let h = 3.3
  // 坐标轴
  line((0, 0), (w, 0), stroke: 0.5pt + black)
  line((0, 0), (0, h), stroke: 0.5pt + black)
  // 柱形（近似原图右偏分布）
  let bars = ((0.18, 1.55), (0.42, 1.75), (0.66, 1.25), (0.90, 0.88), (1.14, 0.62), (1.38, 0.42), (1.62, 0.30), (1.86, 0.22), (2.10, 0.17))
  for (x, hh) in bars {
    rect((x, 0), (x + 0.2, hh), fill: luma(190), stroke: 0.3pt + luma(80))
  }
  content((w/2, -0.38), fig-label("空间不平等"))
  content((-0.35, h/2), fig-label("频数"))
  content((-0.18, -0.08), fig-label("0"))
  content((-0.22, h - 0.12), fig-label("80"))
  content((2.55, -0.16), fig-label("150"))
  line((0, -0.12), (0.08, -0.12), stroke: 0.4pt + black)
})

// 原书图 8.1：与数据库管理系统的交互
#let fig-dbms() = canvas(length: 1cm, {
  import draw: *
  // 数据库管理系统大圆
  circle((0.6, 0.2), radius: 1.35, stroke: 0.7pt + black, fill: luma(245))
  content((0.0, 0.95), fig-label("数据库管理系统"))
  // 数据库（圆柱形）
  rect((0.05, -0.35), (1.15, -1.0), fill: luma(150), stroke: 0.5pt + black)
  circle((0.6, -0.35), radius: 0.55, fill: luma(170), stroke: 0.5pt + black)
  content((0.6, -0.68), fig-label("数据库"))
  // 两个客户端
  rect((2.55, 0.65), (3.65, 0.05), fill: white, stroke: 0.6pt + black)
  content((3.1, 0.35), fig-label("客户端"))
  rect((2.55, -0.9), (3.65, -1.5), fill: white, stroke: 0.6pt + black)
  content((3.1, -1.2), fig-label("客户端"))
  // 双向箭头
  line((1.85, 0.45), (2.55, 0.45), stroke: 0.5pt + black)
  line((2.55, 0.45), (1.85, 0.45), stroke: 0.5pt + black, mark: (end: "stealth", scale: 0.6))
  line((1.85, -1.15), (2.55, -1.15), stroke: 0.5pt + black)
  line((2.55, -1.15), (1.85, -1.15), stroke: 0.5pt + black, mark: (end: "stealth", scale: 0.6))
})

// 原书图 10.1 / 10.2：无索引/带索引的表
#let fig-index-table(with-index: false) = {
  set par(first-line-indent: 0pt)
  set text(size: 8.2pt)
  let base = table(
    columns: (auto, auto, auto),
    stroke: 0.5pt + luma(120),
    inset: 4pt,
    align: center,
    table.header([*人员*], [*城市*], [*姓名*]),
    [1], [3], [安娜],
    [2], [8], [本],
    [3], [9], [卡拉],
    [4], [3], [丹],
    [5], [8], [埃娃],
  )
  if not with-index { return base }
  grid(columns: (auto, 16pt, auto), column-gutter: 4pt, align: (center + horizon, center, center + horizon),
    base,
    text(size: 14pt)[⇄],
    table(
      columns: (auto, auto),
      stroke: 0.5pt + luma(120),
      inset: 4pt,
      align: center,
      table.header([*城市*], [*指针*]),
      [3], [→ 第 1、4 行],
      [8], [→ 第 2、5 行],
      [9], [→ 第 3 行],
    )
  )
}

// 原书图 13.1：无向图与有向图
#let fig-networks() = canvas(length: 1cm, {
  import draw: *
  let nd(x, y, t) = {
    circle((x, y), radius: 0.2, fill: luma(225), stroke: 0.5pt + black)
    content((x, y), fig-label(t))
  }
  // 左：无向图（A 上，B 右，C 下，D 左）
  nd(-1.9, 0.45, "A"); nd(-1.15, 0.15, "B"); nd(-1.15, -0.55, "C"); nd(-2.65, -0.55, "D")
  line((-2.02, 0.33), (-1.27, 0.18), stroke: 0.5pt + black)
  line((-2.05, 0.38), (-1.6, 0.0), stroke: 0.5pt + black)
  line((-1.15, -0.35), (-1.15, 0.05), stroke: 0.5pt + black)
  line((-2.05, 0.32), (-2.55, -0.38), stroke: 0.5pt + black)
  content((-1.9, -1.05), fig-label("无向图"))
  // 右：有向图
  nd(1.3, 0.55, "A"); nd(2.25, 0.15, "B"); nd(1.75, -0.55, "C"); nd(0.45, -0.15, "D")
  // A → B
  line((1.5, 0.5), (2.05, 0.24), stroke: 0.5pt + black, mark: (end: "stealth", scale: 0.6))
  // B → A
  line((2.05, 0.2), (1.5, 0.42), stroke: 0.5pt + black, mark: (end: "stealth", scale: 0.6))
  // A → D
  line((1.15, 0.4), (0.62, -0.08), stroke: 0.5pt + black, mark: (end: "stealth", scale: 0.6))
  // B → C
  line((2.05, -0.02), (1.9, -0.37), stroke: 0.5pt + black, mark: (end: "stealth", scale: 0.6))
  // C → A
  line((1.62, -0.39), (1.36, 0.35), stroke: 0.5pt + black, mark: (end: "stealth", scale: 0.6))
  content((1.35, -1.05), fig-label("有向图"))
})

// 原书图 13.2：带顶点属性和边属性的图
#let fig-net-attrs() = canvas(length: 1cm, {
  import draw: *
  let lbl(t) = text(size: 7pt, font: ("Times New Roman", "Noto Sans SC"), t)
  // 节点 A、D 与有向边
  circle((-2.0, 0.65), radius: 0.22, fill: luma(225), stroke: 0.5pt + black)
  content((-2.0, 0.65), fig-label("A"))
  circle((-2.0, -0.65), radius: 0.22, fill: luma(225), stroke: 0.5pt + black)
  content((-2.0, -0.65), fig-label("D"))
  line((-2.0, 0.43), (-2.0, -0.43), stroke: 0.5pt + black, mark: (end: "stealth", scale: 0.6))
  // A 的顶点属性框
  rect((-1.05, 1.5), (1.35, 0.45), stroke: 0.4pt + black, fill: white)
  content((0.15, 1.27), lbl("顶点属性"))
  content((0.15, 0.97), lbl("名称：A 市"))
  content((0.15, 0.67), lbl("人口：20,000"))
  line((-1.55, 0.68), (-1.05, 0.95), stroke: 0.4pt + luma(110))
  // D 的顶点属性框
  rect((-1.05, 0.05), (1.35, -1.0), stroke: 0.4pt + black, fill: white)
  content((0.15, -0.17), lbl("顶点属性"))
  content((0.15, -0.47), lbl("名称：D 市"))
  content((0.15, -0.77), lbl("人口：80,000"))
  line((-1.53, -0.65), (-1.05, -0.55), stroke: 0.4pt + luma(110))
  // 边属性框（放在左侧）
  rect((-4.7, 0.45), (-2.95, -0.65), stroke: 0.4pt + black, fill: white)
  content((-3.82, 0.18), lbl("边属性"))
  content((-3.82, -0.32), lbl("通勤人数：220"))
  line((-2.95, -0.15), (-2.05, 0.0), stroke: 0.4pt + luma(110))
})

// 原书图 12.1：两个带有相关元数据的文档
#let fig-text-docs() = {
  set par(first-line-indent: 0pt)
  set text(size: 8.2pt)
  grid(columns: (1fr, 1fr), column-gutter: 12pt,
    block(width: 100%, stroke: 0.5pt + luma(130), inset: 7pt, radius: 2pt)[
      #text(weight: "bold", size: 8.5pt)[文档 1]
      #v(3pt)
      #table(columns: (auto, 1fr), inset: 2.5pt, stroke: none,
        [国家：], [美国],
        [届次：], [第 34 届],
        [年份：], [1978])
      #v(4pt)
      #text(size: 8pt)[“……我谨表示……世界面临的各项问题……”]
    ],
    block(width: 100%, stroke: 0.5pt + luma(130), inset: 7pt, radius: 2pt)[
      #text(weight: "bold", size: 8.5pt)[文档 2]
      #v(3pt)
      #table(columns: (auto, 1fr), inset: 2.5pt, stroke: none,
        [国家：], [匈牙利],
        [届次：], [第 52 届],
        [年份：], [1997])
      #v(4pt)
      #text(size: 8pt)[“……匈牙利代表团承诺支持……”]
    ]
  )
}

// 原书图 12.2：表中存储的两个文档
#let fig-text-table() = {
  set par(first-line-indent: 0pt)
  set text(size: 8.1pt)
  table(
    columns: (auto, auto, auto, auto, 1fr),
    stroke: 0.5pt + luma(120),
    inset: 4pt,
    align: (left, center, center, center, left),
    table.header([*doc\_id*], [*country*], [*session*], [*year*], [*text*]),
    [USA\_34\_1978.txt], [US], [34], [1978], [“……世界面临的各项问题……”],
    [HUN\_52\_1997.txt], [HU], [52], [1997], [“……匈牙利代表团承诺支持……”],
  )
}

// 原书图 14.1：用于协作编码的版本控制系统
#let fig-vcs() = canvas(length: 1cm, {
  import draw: *
  let box(x, y, title, code) = {
    rect((x, y), (x + 2.8, y - 1.35), stroke: 0.45pt + luma(100), fill: white)
    content((x + 1.325, y - 0.22), fig-label(title))
    content((x + 1.4, y - 0.82), text(size: 5.5pt, font: "Consolas", code))
  }
  box(-4.4, 0.8, "用户 A", "data2 <- db |>\n  filter(var1 > 0)")
  box(-1.4, 0.8, "代码仓库", "data <- db %>%\n  select(var1)")
  box(1.6, 0.8, "用户 B", "data <- db %>%\n  select(var1)")
  // 用户 A 推送到代码仓库
  line((-1.4, -0.35), (-1.4, -0.02), stroke: 0.5pt + black, mark: (end: "stealth", scale: 0.6))
  // 代码仓库与用户 B 双向
  line((1.35, -0.25), (1.33, -0.25), stroke: 0.5pt + black)
  line((1.35, -0.45), (1.33, -0.45), stroke: 0.5pt + black)
  line((1.5, -0.25), (1.52, -0.25), stroke: 0.5pt + black)
  line((1.5, -0.45), (1.52, -0.45), stroke: 0.5pt + black)
})

// 原书图 11.1：带城市信息的表（右），每个城市关联空间坐标（左）
#let fig-spatial-fig1() = {
  set par(first-line-indent: 0pt)
  set text(size: 8pt)
  grid(columns: (auto, 1fr), column-gutter: 14pt, align: (center + horizon, center + horizon),
    canvas(length: 1cm, {
      import draw: *
      rect((-1.4, 1.0), (1.4, -1.0), stroke: 0.4pt + luma(120), fill: luma(248))
      content((0, 1.25), fig-label("地理要素"))
      // 三个城市点及标签
      circle((-0.75, 0.35), radius: 0.07, fill: black)
      content((-0.75, 0.62), fig-label("城市 A"))
      circle((0.65, 0.55), radius: 0.07, fill: black)
      content((0.65, 0.82), fig-label("城市 B"))
      circle((0.25, -0.55), radius: 0.07, fill: black)
      content((0.25, -0.82), fig-label("城市 C"))
      line((-0.3, -0.1), (0.35, 0.25), stroke: 0.25pt + luma(150))
    }),
    table(
      columns: (auto, auto, auto),
      stroke: 0.5pt + luma(110),
      inset: 4pt,
      align: center,
      table.header([*编号*], [*名称*], [*人口*]),
      [1], [城市 A], [372,000],
      [2], [城市 B], [250,000],
      [3], [城市 C], [130,000],
    )
  )
  v(2pt)
  text(size: 7.8pt)[属性表]
}

// 原书图 11.2：不同类型的矢量数据
#let fig-vector-types() = canvas(length: 1cm, {
  import draw: *
  rect((-3.0, 1.1), (3.0, -1.1), stroke: 0.4pt + luma(120), fill: luma(248))
  // 点：城市
  circle((-2.2, 0.55), radius: 0.07, fill: black)
  content((-2.2, 0.82), fig-label("城市 A"))
  circle((-1.35, 0.15), radius: 0.07, fill: black)
  content((-1.35, 0.42), fig-label("城市 B"))
  circle((-0.55, -0.35), radius: 0.07, fill: black)
  content((-0.55, -0.62), fig-label("城市 C"))
  // 线：河流
  bezier((0.5, 0.7), (1.4, 0.4), (0.8, -0.2), (2.3, -0.4), stroke: 0.8pt + rgb("#2a6b8f"))
  content((1.55, 0.55), fig-label("河流"))
  // 多边形：湖泊
  line((1.5, -0.75), (2.4, -0.6), (2.55, -0.95), (1.8, -1.02), close: true, fill: rgb("#cfe3ee"), stroke: 0.5pt + rgb("#2a6b8f"))
  content((2.05, -1.25), fig-label("湖泊"))
})

// 原书图 11.3：空间数据的坐标系（左：地理坐标系；右：投影坐标系）
#let fig-coordsys() = canvas(length: 1cm, {
  import draw: *
  // 左面板：球面地理坐标系
  circle((-1.8, 0), radius: 1.15, stroke: 0.6pt + black, fill: luma(247))
  // 赤道
  line((-2.95, 0), (-0.65, 0), stroke: 0.4pt + luma(80))
  // 经线椭圆
  line((-1.8, 1.15), (-1.8, -1.15), stroke: 0.3pt + luma(120))
  line((-2.95, 0), (-0.65, 0), stroke: 0.4pt + luma(80))
  // 纬线弧
  bezier((-2.6, 0.55), (-1.0, 0.55), (-2.2, 0.35), (-1.4, 0.35), stroke: 0.3pt + luma(130))
  bezier((-2.6, -0.55), (-1.0, -0.55), (-2.2, -0.35), (-1.4, -0.35), stroke: 0.3pt + luma(130))
  content((-1.8, 1.35), fig-label("90° 北"))
  content((-1.8, -1.42), fig-label("90° 南"))
  content((-2.8, 0.22), fig-label("赤道（纬度 0°）"))
  content((-1.8, -0.2), fig-label("经度 0°"))
  content((-1.8, -2.0), fig-label("地理（未投影）坐标系"))
  // 右面板：投影平面
  rect((0.4, 1.05), (3.2, -1.05), stroke: 0.6pt + black, fill: luma(247))
  for i in range(1, 4) {
    line((0.4 + i*0.7, 1.05), (0.4 + i*0.7, -1.05), stroke: 0.25pt + luma(150))
  }
  for i in range(1, 3) {
    line((0.4, 1.05 - i*0.7), (3.2, 1.05 - i*0.7), stroke: 0.25pt + luma(150))
  }
  // 投影后的简化陆地轮廓
  line((0.75, 0.55), (1.25, 0.75), (1.75, 0.45), (1.55, 0.05), (1.0, -0.1), (0.7, 0.15), close: true, fill: luma(210), stroke: 0.3pt + luma(90))
  line((1.85, -0.1), (2.35, -0.35), (2.65, -0.75), (1.95, -0.65), close: true, fill: luma(210), stroke: 0.3pt + luma(90))
  content((1.8, 1.35), fig-label("投影坐标系"))
  content((1.8, -1.32), fig-label("平面地图"))
})

// 原书图 11.6：波斯尼亚内战暴力地图（地图位图 + 中文图例）
#let fig-bosnia-map() = {
  set par(first-line-indent: 0pt)
  set text(size: 7.8pt)
  grid(columns: (1fr, auto), column-gutter: 14pt, align: (center + horizon, left + horizon),
    image("figures/fig11-6-map.png", width: 76%),
    block[
      #text(size: 8pt, weight: "bold")[事件数量]
      #v(2pt)
      #grid(columns: (auto, auto), column-gutter: 5pt, row-gutter: 4pt, align: (center + horizon, left + horizon),
        box(width: 9pt, height: 9pt, stroke: 0.4pt + black, fill: white), [无记录],
        box(width: 9pt, height: 9pt, stroke: 0.4pt + black, fill: luma(210)), [至多 10 起],
        box(width: 9pt, height: 9pt, stroke: 0.4pt + black, fill: luma(150)), [至多 100 起],
        box(width: 9pt, height: 9pt, stroke: 0.4pt + black, fill: luma(30)), [超过 100 起],
      )
    ]
  )
}
