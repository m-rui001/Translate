// 用 CeTZ 重绘书中的关键示意图与化学反应式（中文标注，布局对照原图）
// 所有坐标单位为 cm（或按 canvas length 缩放）；文字采用中文，箭头与配色尽量与原图一致。
#import "@preview/cetz:0.5.0": canvas, draw

#let c-ink = rgb("#1b1b1b")
#let c-blue = rgb("#5b8fd0")
#let c-blue-d = rgb("#2f5f9e")
#let c-red = rgb("#d95f5f")
#let c-red-d = rgb("#a83232")
#let c-yellow = rgb("#f2e45c")
#let c-green = rgb("#9bbb59")
#let c-gray = rgb("#4d4d4d")

// 通用：带圆角文字框
#let _box(x0, y0, x1, y1, body, fill: white, stroke: 0.7pt + c-ink, radius: 0.12, size: 9pt) = {
  draw.rect((x0, y0), (x1, y1), fill: fill, stroke: stroke, radius: radius)
  draw.content(((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, body), anchor: "center")
}

// 通用：单向箭头
#let _arrow(a, b, color: c-ink, thickness: 0.75pt) = {
  draw.line(a, b, stroke: thickness + color, mark: (end: (symbol: ">", fill: color, scale: 0.65)))
}

// 通用：六元环顶点
#let _hexpts(cx, cy, r, rot: 90deg) = range(6).map(i => (cx + r * calc.cos(rot + i * 60deg), cy + r * calc.sin(rot + i * 60deg)))

// 通用：六元环（骨架）
#let _ring(cx, cy, r, rot: 90deg) = {
  let pts = _hexpts(cx, cy, r, rot: rot)
  draw.line(..pts, close: true, fill: white, stroke: 0.8pt + c-ink)
}

// 通用：环内双键（在顶点 i 与 i+1 之间向环心偏移）
#let _dbl(cx, cy, r, i, rot: 90deg, inset: 0.2) = {
  let pts = _hexpts(cx, cy, r, rot: rot)
  let a = pts.at(i)
  let b = pts.at(calc.rem(i + 1, 6))
  let f(p) = (p.at(0) + (cx - p.at(0)) * inset, p.at(1) + (cy - p.at(1)) * inset)
  draw.line(f(a), f(b), stroke: 0.65pt + c-ink)
}

// 通用：圆柱体（电解液储罐）
#let _tank(x0, x1, y0, y1, fill, dark) = {
  let cx = (x0 + x1) / 2
  let rx = (x1 - x0) / 2
  draw.rect((x0, y0), (x1, y1), fill: fill, stroke: 0.7pt + dark)
  draw.circle((cx, y1), radius: (rx, 0.2), fill: fill, stroke: 0.7pt + dark)
  draw.circle((cx, y0), radius: (rx, 0.2), fill: fill, stroke: 0.7pt + dark)
}

// 通用：多孔电极（深色底 + 白色点阵模拟网格）
#let _porous(x0, y0, x1, y1) = {
  draw.rect((x0, y0), (x1, y1), fill: rgb("#3d3d3d"), stroke: 0.6pt + c-ink)
  let nx = 4
  let ny = 11
  for i in range(nx) {
    for j in range(ny) {
      let x = x0 + (i + 0.5) * (x1 - x0) / nx
      let y = y0 + (j + 0.5) * (y1 - y0) / ny
      draw.circle((x, y), radius: 0.035, fill: white, stroke: none)
    }
  }
}

// ---------- 图 1.1：出行电气化的驱动因素 ----------
// 原图：上方中心框“出行电气化”，下方四个并列框，由箭头连接到下方四项驱动因素。
#let fig11-drivers() = canvas(length: 1cm, {
  import draw: *
  let top = (5.2, 3.7, 11.8, 4.95)
  _box(..top, [出行电气化], size: 11pt)
  let boxes = (
    (0.2, 0.25, 4.0, 1.55, [政府政策 \ 与激励]),
    (4.3, 0.25, 8.1, 1.55, [技术进步]),
    (8.4, 0.25, 12.2, 1.55, [充电基础设施 \ 增加]),
    (12.5, 0.25, 16.3, 1.55, [消费者需求 \ 增长]),
  )
  for (x0, y0, x1, y1, txt) in boxes {
    _box(x0, y0, x1, y1, txt, size: 9pt)
    let xc = (x0 + x1) / 2
    _arrow((8.5, 3.7), (xc, 1.57))
  }
})

// ---------- 图 15.1：液流电池技术经济建模的层级关联 ----------
// 原图：左侧蓝色半圆环逐层嵌套，右侧三行白色框；每行含层级名称与对应要点。
#let fig151-levels() = canvas(length: 1cm, {
  import draw: *
  let rows = (
    (3.85, 5.35, "电化学特性", ([• 电压], [• 电流密度])),
    (2.10, 3.60, "组件成本", ([• 材料], [• 材料])),
    (0.35, 1.85, "系统成本", ([• 技术设计], [• 应用])),
  )
  // 左侧蓝色圆弧背景（用三层同心圆近似原图 C 形弧）
  circle((2.1, 2.85), radius: (2.1, 2.6), fill: c-blue, stroke: none)
  circle((2.1, 2.85), radius: (1.72, 2.18), fill: white, stroke: none)
  circle((2.1, 2.85), radius: (1.66, 2.12), fill: c-blue, stroke: none)
  circle((2.1, 2.85), radius: (1.28, 1.7), fill: white, stroke: none)
  circle((2.1, 2.85), radius: (1.22, 1.64), fill: c-blue, stroke: none)
  circle((2.1, 2.85), radius: (0.85, 1.15), fill: white, stroke: none)
  for (y0, y1, label, bullets) in rows {
    rect((1.72, y0), (16.9, y1), fill: white, stroke: 1.1pt + c-blue)
    content((4.35, (y0 + y1) / 2), text(size: 9pt, weight: "bold", align(left, label)), anchor: "west")
    content((8.3, y1 - 0.42), text(size: 8.8pt, align(left, bullets.at(0))), anchor: "west")
    content((8.3, y0 + 0.36), text(size: 8.8pt, align(left, bullets.at(1))), anchor: "west")
  }
})

// ---------- 图 16.2：可再生能源创新的社会接受度三角形 ----------
// 原图：三角形三个顶点分别对应社会政治接受度、社区接受度、市场接受度，各自列出要点。
#let fig162-acceptance() = canvas(length: 1cm, {
  import draw: *
  // 三角形主体
  let p1 = (2.3, 2.7)
  let p2 = (9.0, 8.8)
  let p3 = (15.7, 2.7)
  line(p1, p2, p3, close: true, fill: luma(175), stroke: 0.6pt + luma(50))
  // 顶部：社会政治接受度
  content((9.0, 11.55), text(size: 10pt, weight: "bold", [社会政治接受度]), anchor: "center")
  let topb = ([• 技术与政策的接受], [• 公众的接受], [• 关键利益相关者的接受], [• 政策制定者的接受])
  for (i, b) in topb.enumerate() {
    content((5.5, 10.85 - i * 0.48), text(size: 8.5pt, b), anchor: "west")
  }
  // 左下：社区接受度
  content((4.3, 1.98), text(size: 10pt, weight: "bold", [社区接受度]), anchor: "center")
  let leftb = ([• 程序正义], [• 分配正义], [• 信任])
  for (i, b) in leftb.enumerate() {
    content((0.55, 1.35 - i * 0.46), text(size: 8.5pt, b), anchor: "west")
  }
  // 右下：市场接受度
  content((14.1, 1.98), text(size: 10pt, weight: "bold", [市场接受度]), anchor: "center")
  let rightb = ([• 消费者], [• 投资者], [• 企业内部])
  for (i, b) in rightb.enumerate() {
    content((12.15, 1.35 - i * 0.46), text(size: 8.5pt, b), anchor: "west")
  }
})

// ---------- 图 11.1：开放式电池体系示意（RFB 与空气呼吸式 MAB） ----------
// 原图：(a) 氧化还原液流电池（负极/正极电解液、隔膜、多孔电极、泵与管路）；
//        (b) 空气呼吸式金属空气电池（金属负极、隔膜、多孔电极、O2 进气）；右侧为图例。
#let fig111-open() = canvas(length: 0.77cm, {
  import draw: *
  // ===== (a) RFB 电池 =====
  content((0.25, 6.9), text(size: 9.5pt, weight: "bold", [（a）]), anchor: "west")
  // 电解液储罐
  _tank(1.15, 2.65, 2.6, 5.0, c-blue, c-blue-d)
  _tank(10.35, 11.85, 2.6, 5.0, c-red, c-red-d)
  // 中间三明治结构
  _porous(4.95, 2.15, 5.52, 5.2)
  rect((5.60, 2.35), (6.34, 5.32), fill: c-yellow, stroke: 0.6pt + rgb("#8a7d18"))
  _porous(6.42, 2.15, 6.99, 5.2)
  // 顶部蓝色管路（负极）
  line((1.9, 5.2), (1.9, 6.35), (5.15, 6.35), (5.15, 5.25), stroke: 1.4pt + c-blue)
  // 底部蓝色管路（含泵）
  line((1.9, 2.4), (1.9, 1.55), (5.15, 1.55), (5.15, 2.15), stroke: 1.4pt + c-blue)
  circle((3.35, 1.55), radius: 0.42, fill: white, stroke: 1.1pt + c-blue)
  line((3.12, 1.78), (3.65, 1.55), (3.12, 1.32), close: true, fill: none, stroke: 1.0pt + c-blue)
  // 顶部红色管路（正极）
  line((11.1, 5.2), (11.1, 6.35), (6.72, 6.35), (6.72, 5.25), stroke: 1.4pt + c-red)
  // 底部红色管路（含泵）
  line((6.72, 2.15), (6.72, 1.55), (11.1, 1.55), (11.1, 2.4), stroke: 1.4pt + c-red)
  circle((9.45, 1.55), radius: 0.42, fill: white, stroke: 1.1pt + c-red)
  line((9.22, 1.78), (9.75, 1.55), (9.22, 1.32), close: true, fill: none, stroke: 1.0pt + c-red)
  content((3.55, 5.95), text(size: 11pt, [−]))
  content((8.65, 5.95), text(size: 11pt, [+]))
  content((5.95, 0.32), text(size: 8.8pt, [RFB 电池]), anchor: "center")

  // ===== (b) 空气呼吸式 MAB 电池 =====
  content((12.55, 6.9), text(size: 9.5pt, weight: "bold", [（b）]), anchor: "west")
  rect((13.1, 2.15), (13.42, 5.35), fill: c-gray, stroke: 0.6pt + c-ink)
  rect((13.46, 2.25), (13.72, 5.42), fill: c-yellow, stroke: 0.6pt + rgb("#8a7d18"))
  _porous(13.78, 2.15, 14.42, 5.25)
  // 空气/氧气进入箭头
  line((16.55, 3.65), (14.62, 3.65), stroke: 2.2pt + rgb("#6fa8dc"), mark: (end: (symbol: ">", fill: rgb("#6fa8dc"), scale: 0.9)))
  content((16.9, 4.15), text(size: 8.5pt, [$"O"_2$（空气）]), anchor: "west")
  content((13.28, 5.85), text(size: 11pt, [−]))
  content((14.14, 5.85), text(size: 11pt, [+]))
  content((14.2, 0.75), text(size: 8.8pt, align(center)[空气呼吸式 \ MAB 电池]), anchor: "center")

  // ===== 图例 =====
  rect((16.95, 1.95), (21.9, 6.55), fill: white, stroke: 0.8pt + c-ink)
  let legend = (
    (c-blue, [负极电解液]),
    (c-red, [正极电解液]),
    (c-yellow, [隔膜]),
    (rgb("#3d3d3d"), [多孔电极]),
    (c-gray, [金属负极]),
  )
  for (i, (col, lbl)) in legend.enumerate() {
    let y = 5.95 - i * 0.78
    rect((17.2, y - 0.16), (18.15, y + 0.16), fill: col, stroke: 0.5pt + luma(40))
    content((18.35, y), text(size: 7.8pt, lbl), anchor: "west")
  }
})

// ---------- 式 (11.1)：1,4-苯醌 / 对苯二酚氧化还原电对 ----------
// 原图：对苯醌（六元环上下两个 C=O）与对苯二酚（上下两个 C−OH）之间以可逆箭头连接，
// 上下箭头均标注 2e− + 2H+。
#let eq111-quinone() = canvas(length: 1cm, {
  import draw: *
  let r = 0.82
  // 左侧：对苯醌
  let cx = 2.2
  let cy = 1.7
  _ring(cx, cy, r, rot: 90deg)
  _dbl(cx, cy, r, 1, rot: 90deg)   // 左侧竖边
  _dbl(cx, cy, r, 4, rot: 90deg)   // 右侧竖边
  // 上 C=O
  line((cx, cy + r), (cx, cy + r + 0.95), stroke: 0.75pt + c-ink)
  line((cx + 0.10, cy + r + 0.02), (cx + 0.10, cy + r + 0.85), stroke: 0.65pt + c-ink)
  content((cx, cy + r + 1.35), text(size: 9pt, [O]), anchor: "center")
  // 下 C=O
  line((cx, cy - r), (cx, cy - r - 0.95), stroke: 0.75pt + c-ink)
  line((cx + 0.10, cy - r - 0.02), (cx + 0.10, cy - r - 0.85), stroke: 0.65pt + c-ink)
  content((cx, cy - r - 1.35), text(size: 9pt, [O]), anchor: "center")
  // 右侧：对苯二酚
  let cx2 = 10.6
  _ring(cx2, cy, r, rot: 90deg)
  _dbl(cx2, cy, r, 1, rot: 90deg)  // 左侧竖边
  _dbl(cx2, cy, r, 5, rot: 90deg)  // 右上斜边
  _dbl(cx2, cy, r, 3, rot: 90deg)  // 右下斜边
  line((cx2, cy + r), (cx2, cy + r + 0.8), stroke: 0.75pt + c-ink)
  content((cx2, cy + r + 1.18), text(size: 9pt, [OH]), anchor: "center")
  line((cx2, cy - r), (cx2, cy - r - 0.8), stroke: 0.75pt + c-ink)
  content((cx2, cy - r - 1.18), text(size: 9pt, [OH]), anchor: "center")
  // 中间可逆箭头
  line((4.2, 2.05), (8.5, 2.05), stroke: 0.8pt + c-ink, mark: (end: (symbol: ">", fill: c-ink, scale: 0.7)))
  line((8.5, 1.35), (4.2, 1.35), stroke: 0.8pt + c-ink, mark: (end: (symbol: ">", fill: c-ink, scale: 0.7)))
  content((6.35, 2.5), $2"e"^- + 2"H"^+$, anchor: "center")
  content((6.35, 0.92), $2"e"^- + 2"H"^+$, anchor: "center")
})

// ---------- 式 (11.2)：紫精/联吡啶鎓的两步单电子还原 ----------
// 原图：双阳离子联吡啶鎓 → 自由基阳离子 → 中性联吡啶，两步均标注 1e−。
#let _bipyridinium(cx, cy, r, left_label, right_label, central_double: false, radical: false) = {
  let c1 = cx - 0.95
  let c2 = cx + 0.95
  _ring(c1, cy, r, rot: 0deg)
  _ring(c2, cy, r, rot: 0deg)
  // 两侧环内双键（近似原图芳香环写法）
  for ctr in (c1, c2) {
    _dbl(ctr, cy, r, 1, rot: 0deg)
    _dbl(ctr, cy, r, 3, rot: 0deg)
    _dbl(ctr, cy, r, 5, rot: 0deg)
  }
  // 中间连接键（或双键）
  let x0 = c1 + r
  let x1 = c2 - r
  if central_double {
    draw.line((x0, cy + 0.06), (x1, cy + 0.06), stroke: 0.7pt + c-ink)
    draw.line((x0, cy - 0.06), (x1, cy - 0.06), stroke: 0.7pt + c-ink)
  } else {
    draw.line((x0, cy), (x1, cy), stroke: 0.75pt + c-ink)
  }
  // 外侧 N 标记与 N-烷基短键
  draw.line((c1 - r - 0.38, cy), (c1 - r + 0.02, cy), stroke: 0.7pt + c-ink)
  draw.line((c2 + r - 0.02, cy), (c2 + r + 0.38, cy), stroke: 0.7pt + c-ink)
  draw.circle((c1 - r, cy), radius: 0.17, fill: white, stroke: none)
  draw.circle((c2 + r, cy), radius: 0.17, fill: white, stroke: none)
  draw.content((c1 - r, cy), text(size: 12.5pt, left_label), anchor: "center")
  draw.content((c2 + r, cy), text(size: 12.5pt, right_label), anchor: "center")
  if radical {
    draw.circle((c2 + r + 0.33, cy + 0.22), radius: 0.09, fill: c-ink, stroke: none)
  }
}

#let eq112-viologen() = canvas(length: 0.78cm, {
  import draw: *
  let cy = 1.75
  let r = 0.7
  // 物种 1：双阳离子
  _bipyridinium(2.55, cy, r, $N^+$, $N^+$)
  // 第一步箭头
  line((5.05, cy + 0.3), (8.25, cy + 0.3), stroke: 0.8pt + c-ink, mark: (end: (symbol: ">", fill: c-ink, scale: 0.7)))
  line((8.25, cy - 0.3), (5.05, cy - 0.3), stroke: 0.8pt + c-ink, mark: (end: (symbol: ">", fill: c-ink, scale: 0.7)))
  content((6.65, cy + 0.72), $1"e"^-$, anchor: "center")
  content((6.65, cy - 0.78), $1"e"^-$, anchor: "center")
  // 物种 2：自由基阳离子
  _bipyridinium(11.45, cy, r, $N^+$, $N$, radical: true)
  // 第二步箭头
  line((13.95, cy + 0.3), (17.15, cy + 0.3), stroke: 0.8pt + c-ink, mark: (end: (symbol: ">", fill: c-ink, scale: 0.7)))
  line((17.15, cy - 0.3), (13.95, cy - 0.3), stroke: 0.8pt + c-ink, mark: (end: (symbol: ">", fill: c-ink, scale: 0.7)))
  content((15.55, cy + 0.72), $1"e"^-$, anchor: "center")
  content((15.55, cy - 0.78), $1"e"^-$, anchor: "center")
  // 物种 3：中性联吡啶（醌式）
  _bipyridinium(20.35, cy, r, $N$, $N$, central_double: true)
})
