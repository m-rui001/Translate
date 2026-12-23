// CeTZ 重绘示意图与中文标注
#import "@preview/cetz:0.5.0": canvas as cetz-canvas, draw

// CeTZ 0.5 的 draw.content 只接受 padding/frame/fill/stroke/auto-scale/wrap，
// size/weight/fill/style/angle 等会被忽略。统一用 wrap 包一层 text，并清零段落缩进。
#let ct(pos, body, size: 10.4pt, weight: "regular", fill: black, style: "normal",
        angle: 0deg, anchor: "center") = {
  draw.content(pos, angle: angle, anchor: anchor, wrap: it => {
    set par(first-line-indent: 0pt, justify: false, leading: 0.68em, spacing: 0pt)
    text(size: size, weight: weight, fill: fill, style: style, it)
  }, body)
}

// 按可用宽度等比放大（上限 1.45 倍）并居中，避免小 canvas 缩成小块。
#let fit(body, max: 1.45) = layout(size => {
  let natural = measure(body)
  let factor = calc.min(max, if natural.width > 0pt { size.width / natural.width } else { 1 })
  align(center, scale(x: factor * 100%, y: factor * 100%, reflow: true, body))
})

#let canvas(body) = fit(cetz-canvas(body), max: 1.45)

#let ink = rgb("#222222")
#let blue = rgb("#2f5597")
#let red = rgb("#b03a2e")
#let green = rgb("#2e7d32")
#let orange = rgb("#c56a00")
#let gray = luma(120)
#let light = luma(238)
#let boxfill = rgb("#eef4fa")

// 图 1.1 人体齿轮组
#let fig-gear-train = canvas({
  import draw: *
  let content = ct
  let gear(cx, cy, ro, ri, n, lab, fs) = {
    let pts = range(n).map(i => {
      let a0 = i * 360deg / n
      let w = 360deg / n
      let a1 = a0 + w * 0.14
      let a2 = a0 + w * 0.30
      let a3 = a0 + w * 0.48
      let a4 = a0 + w * 0.66
      let a5 = a0 + w * 0.82
      (
        (cx + ro * calc.cos(a1), cy + ro * calc.sin(a1)),
        (cx + ro * calc.cos(a2), cy + ro * calc.sin(a2)),
        (cx + ri * calc.cos(a3), cy + ri * calc.sin(a3)),
        (cx + ri * calc.cos(a4), cy + ri * calc.sin(a4)),
        (cx + ro * calc.cos(a5), cy + ro * calc.sin(a5)),
        (cx + ro * calc.cos(a0 + w), cy + ro * calc.sin(a0 + w)),
      )
    }).fold((), (acc, item) => acc + item)
    line(..pts, close: true, fill: black)
    circle((cx, cy), radius: ri * 0.62, fill: white, stroke: none)
    content((cx, cy), size: fs, fill: black, lab)
  }
  gear(0.95, 3.35, 0.55, 0.40, 8, [], 9pt)
  gear(2.55, 3.40, 0.86, 0.63, 9, [身体], 9.5pt)
  gear(1.45, 1.65, 1.00, 0.74, 11, [心理], 9.5pt)
  gear(3.95, 1.75, 1.66, 1.24, 14, [个体], 13pt)
})

// 图 2.1 行为改变维持理论主题关系图
#let fig-maint-map = canvas({
  import draw: *
  let content = ct
  let bx(x, y, w, h, title, lines, fs: 7.4pt) = {
    rect((x, y), (x + w, y + h), stroke: 0.6pt + black, fill: white, radius: 0pt)
    content((x + w / 2, y + h - 0.28), size: fs + 0.2pt, weight: "bold", title)
    if lines != none {
      content((x + w / 2, y + (h - 0.42) / 2), block(width: (w - 0.24) * 1cm, align(center, lines)), size: fs)
    }
  }
  let arr(a, b) = {
    line(a, b, stroke: 0.6pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.55)))
  }
  // 左列
  bx(0.4, 7.0, 3.4, 1.0, [新行为 ST#sub[1]], [改变后已实施的行为])
  bx(0.4, 4.3, 3.4, 1.2, [维持动机 ST#sub[1]], [行为享受；结果满意；自我决定、认同])
  bx(0.4, 0.7, 3.4, 1.0, [先前行为 ST#sub[1]], [改变前的行为])
  // 中列
  bx(5.1, 7.0, 3.6, 1.0, [新习惯 ST#sub[1]], [自动性；线索依赖性])
  bx(5.1, 5.4, 3.6, 1.1, [资源 ST#sub[1]], [压力、疲倦；物质影响；情绪、自我损耗])
  bx(5.1, 2.6, 3.6, 1.4, [自我调节 ST#sub[1]], [技能、需要与过程；失误、复发与应对；行为障碍])
  bx(5.1, 0.7, 3.6, 1.0, [旧习惯 ST#sub[1]], [自动性；线索依赖性])
  // 右列
  bx(10.4, 6.5, 3.4, 1.1, [P(新行为) ST#sub[1]], none)
  bx(10.4, 0.7, 3.4, 1.0, [P(先前行为) ST#sub[1]], none)
  // 箭头
  arr((3.8, 7.5), (5.1, 7.5))
  arr((3.8, 4.85), (5.1, 3.55))
  arr((8.7, 7.5), (10.4, 7.05))
  arr((8.7, 3.4), (10.4, 6.65))
  arr((6.9, 5.4), (6.9, 4.0))
  arr((2.1, 7.0), (2.1, 5.5))
  arr((2.1, 4.3), (2.1, 1.7))
  arr((8.7, 1.2), (10.4, 1.2))
  // 右侧说明
  content((12.1, 5.35), size: 7.6pt, weight: "bold", [维持])
  content((12.1, 4.65), block(width: 3.6cm, align(center, [新行为随时间与情境一致地持续表现])), size: 7.0pt)
  // 环境框
  rect((0.3, -0.35), (14.3, 0.3), stroke: 0.5pt + luma(170), fill: rgb("#f4f6f8"))
  content((7.3, 0.0), size: 7.6pt, [*环境*　机会成本、选择架构、线索/偶然性、激励/抑制])
})

// 图 3.1 动机调节形式与自我决定连续体
#let fig-mot-continuum = canvas({
  import draw: *
  let content = ct
  // 左侧竖直箭头
  line((0.75, 0.45), (0.75, 7.15), stroke: 1pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.6)))
  content((0.75, 7.42), size: 9.5pt, weight: "bold", [高])
  content((0.75, 0.18), size: 9.5pt, weight: "bold", [低])
  content((0.25, 3.80), size: 8.6pt, angle: 90deg, [自我决定])
  // 顶部说明
  content((3.15, 7.75), anchor: "west", size: 9.6pt, style: "italic", [我参与这项活动是因为：])
  // 自主区
  content((1.95, 6.10), size: 8.6pt, style: "italic", [自主性])
  line((2.85, 7.0), (2.85, 5.3), stroke: 0.7pt + black)
  line((2.85, 7.0), (3.0, 7.0), stroke: 0.7pt + black)
  line((2.85, 6.15), (3.0, 6.15), stroke: 0.7pt + black)
  line((2.85, 5.3), (3.0, 5.3), stroke: 0.7pt + black)
  content((3.15, 7.0), anchor: "west", size: 8.2pt, [*内在*：“我想做/我享受它”])
  content((3.15, 6.15), anchor: "west", size: 8.2pt, [*整合*：“它是我的一部分”])
  content((3.15, 5.3), anchor: "west", size: 8.2pt, [*认同*：“我认可并看重它给我健康带来的益处”])
  // 控制区
  content((1.95, 3.85), size: 8.6pt, style: "italic", [受控])
  line((2.85, 4.5), (2.85, 3.3), stroke: 0.7pt + black)
  line((2.85, 4.5), (3.0, 4.5), stroke: 0.7pt + black)
  line((2.85, 3.3), (3.0, 3.3), stroke: 0.7pt + black)
  content((3.15, 4.5), anchor: "west", size: 8.2pt, [*内摄*：“如果不做，我会感到压力/内疚”])
  content((3.15, 3.3), anchor: "west", size: 8.2pt, [*外部*：“我别无选择”])
  // 无动机
  content((3.15, 1.35), anchor: "west", size: 8.2pt, [*无动机*：“……我也不知道为什么！”])
})

// 图 3.2 动机气压计
#let fig-mot-barometer = canvas({
  import draw: *
  let content = ct
  let cx = 6.4
  let cy = 1.55
  let ro = 3.35
  let ri = 1.95
  let arcpts(a0, a1, r, steps: 32) = range(steps + 1).map(k => {
    let a = a0 + (a1 - a0) * k / steps
    (cx + r * calc.cos(a), cy + r * calc.sin(a))
  })
  // 左半：受控（浅灰）
  line(..arcpts(90deg, 180deg, ro), ..arcpts(180deg, 90deg, ri), close: true,
    fill: rgb("#d4d4d4"), stroke: 0.6pt + black)
  // 右半：自主（深灰）
  line(..arcpts(0deg, 90deg, ro), ..arcpts(90deg, 0deg, ri), close: true,
    fill: rgb("#5f5f5f"), stroke: 0.6pt + black)
  // 内半圆空白
  line(..arcpts(0deg, 180deg, ri), close: true, fill: white, stroke: 0.6pt + black)
  // 中线
  line((cx, cy), (cx, cy + ro), stroke: 0.6pt + black)
  // 指针
  let ang = 62deg
  let px = cx + 2.55 * calc.cos(ang)
  let py = cy + 2.55 * calc.sin(ang)
  line((cx, cy), (px, py), stroke: 4.5pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.7)))
  // 标签：左列右对齐、右列左对齐，放在外弧外侧，避免与弧线相撞
  let lab(ang, side, lines, two: false) = {
    let x = cx + 3.5 * calc.cos(ang)
    let y = cy + 3.5 * calc.sin(ang)
    let body = if two { block(width: 2.2cm, align(if side == "left" { right } else { left }, lines)) } else { lines }
    content((x, y), anchor: if side == "left" { "east" } else { "west" }, size: 7.6pt, body)
  }
  lab(115deg, "left", [内疚或恐惧])
  lab(130deg, "left", [内化压力])
  lab(145deg, "left", [条件性\ 自我价值], two: true)
  lab(160deg, "left", [为了别人\ 的目标], two: true)
  lab(175deg, "left", [必须完成\ 的苦差事], two: true)
  lab(65deg, "right", [支持个人目标])
  lab(50deg, "right", [重视健康益处])
  lab(35deg, "right", [友谊])
  lab(20deg, "right", [乐趣/兴奋])
  lab(5deg, "right", [满足感/\ 成就感], two: true)
  // 底部说明
  content((cx - 2.1, 0.72), size: 8pt, weight: "bold", [受控])
  content((cx + 2.1, 0.72), size: 8pt, weight: "bold", [自主])
})

// 图 3.3 分组处理条件
#let fig-trial-groups = canvas({
  import draw: *
  let content = ct
  let roofh = 0.7
  let house(x, y, w, h, title, lines, fs: 7.8pt) = {
    // 屋顶
    line((x, y + h), (x + w / 2, y + h + roofh), (x + w, y + h), close: true, fill: white, stroke: 0.9pt + black)
    line((x + 0.08, y + h), (x + w / 2, y + h + roofh - 0.15), (x + w - 0.08, y + h), stroke: 0.5pt + black)
    // 房身
    rect((x, y), (x + w, y + h), fill: white, stroke: 0.9pt + black)
    content((x + w / 2, y + h + roofh * 0.36), size: fs + 0.2pt, weight: "bold", title)
    content((x + w / 2, y + h / 2), block(width: (w - 0.36) * 1cm, align(center, lines)), size: fs)
  }
  house(0.4, 5.8, 5.4, 2.35, [第 1 组], [✓ 健走领队　✓ 动机训练#linebreak()*N* = 3 个社区#linebreak()*N* = 48 名步行者])
  house(7.0, 5.8, 5.4, 2.35, [第 2 组], [✓ 健走领队　× 动机训练#linebreak()*N* = 3 个社区#linebreak()*N* = 21 名步行者])
  house(0.4, 0.6, 5.4, 2.35, [第 3 组], [× 健走领队　✓ 动机训练#linebreak()*N* = 3 个社区#linebreak()*N* = 26 名步行者])
  house(7.0, 0.6, 5.4, 2.35, [第 4 组], [× 健走领队　× 动机训练#linebreak()*N* = 5 个社区#linebreak()*N* = 21 名步行者])
  // 中央标签（位于两排房屋之间的空隙）
  rect((4.35, 3.95), (8.45, 5.25), fill: white, stroke: 1.0pt + black)
  content((6.4, 4.6), size: 11pt, weight: "bold", align(center)[试验分组\ 构成])
})

// 图 4.1 效应量示意图（A 小效应 / B 大效应）
#let fig-effect-size = canvas({
  import draw: *
  let content = ct
  let bell(x0, mu, sigma) = {
    range(0, 61).map(k => {
      let x = x0 + k * 0.08
      let y = 0.45 + 2.25 * calc.exp(-0.5 * ((x - (x0 + mu)) / sigma) * ((x - (x0 + mu)) / sigma))
      (x, y)
    })
  }
  let panel(x0, title, off1, off2, sigma, label1, label2) = {
    // 坐标轴
    line((x0, 0.35), (x0 + 4.75, 0.35), stroke: 0.7pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.5)))
    line((x0, 0.35), (x0, 3.05), stroke: 0.7pt + black)
    content((x0 + 2.4, 3.38), size: 8.6pt, weight: "bold", title)
    // 两条曲线
    line(..bell(x0, off1, sigma), stroke: 1.1pt + blue)
    line(..bell(x0, off2, sigma), stroke: 1.1pt + red)
    content((x0 + off1 - 0.25, 2.98), size: 7.4pt, fill: blue, label1)
    content((x0 + off2 + 0.62, 2.98), size: 7.4pt, fill: red, label2)
    // 均值竖线
    line((x0 + off1, 0.35), (x0 + off1, 0.72), stroke: 0.8pt + blue)
    line((x0 + off2, 0.35), (x0 + off2, 0.72), stroke: 0.8pt + red)
    content((x0 + 2.4, 0.02), size: 7.6pt, [得分 / 身体活动水平])
  }
  panel(0.45, [A. 小效应（$d = 0.31$）], 1.10, 1.65, 0.68, [干预组], [对照组])
  panel(6.25, [B. 大效应（$d = 0.80$）], 1.35, 2.70, 0.68, [干预组], [对照组])
  // 重叠概率说明
  content((2.9, -0.45), size: 7.6pt, [重叠 87.7%；优势概率 58.7%])
  content((8.9, -0.45), size: 7.6pt, [优势概率 71.4%])
})

// 图 4.2 行为改变理论流行度增长
#let fig-theory-growth = canvas({
  import draw: *
  let content = ct
  let x0 = 0.75
  let y0 = 0.65
  let W = 9.6
  let H = 4.0
  line((x0, y0), (x0 + W, y0), stroke: 0.7pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.5)))
  line((x0, y0), (x0, y0 + H), stroke: 0.7pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.5)))
  // 年份刻度
  for (i, yr) in ((0, "1990"), (10, "2000"), (20, "2010"), (30, "2020")) {
    let x = x0 + W * i / 30
    line((x, y0), (x, y0 - 0.10), stroke: 0.6pt + black)
    content((x, y0 - 0.32), size: 7.2pt, yr)
  }
  content((x0 + W / 2, y0 - 0.68), size: 8pt, [年份])
  content((x0 - 0.48, y0 + H / 2), size: 8pt, angle: 90deg, [发表数量])
  content((1.55, y0 + H + 0.82), size: 7.2pt, fill: blue, [社会认知理论（SCT）])
  content((5.15, y0 + H + 0.82), size: 7.2pt, fill: red, [计划行为理论（TPB）])
  content((8.75, y0 + H + 0.82), size: 7.2pt, fill: green, [自我决定理论（SDT）])
  content((1.65, y0 + H + 0.36), size: 7.2pt, fill: orange, [双过程理论])
  // 曲线：近似原图趋势（1990–2020）
  let curve(pts, col) = {
    let coords = pts.map(p => (x0 + W * p.at(0) / 30, y0 + H * p.at(1)))
    line(..coords, stroke: 1.2pt + col)
  }
  curve(((0, 0.02), (5, 0.05), (10, 0.12), (15, 0.28), (20, 0.42), (25, 0.55), (30, 0.62)), blue)
  curve(((0, 0.03), (5, 0.08), (10, 0.18), (15, 0.38), (20, 0.52), (25, 0.62), (30, 0.68)), red)
  curve(((0, 0.0), (10, 0.01), (15, 0.04), (20, 0.12), (25, 0.35), (30, 0.80)), green)
  curve(((0, 0.0), (15, 0.0), (20, 0.02), (25, 0.10), (30, 0.42)), orange)
})

// 图 4.3 研究纲领及其关系
#let fig-research-programs = canvas({
  import draw: *
  let content = ct
  let bx(x, y, w, h, t, fs: 7.4pt) = {
    rect((x, y), (x + w, y + h), stroke: 0.6pt + black, fill: white)
    content((x + w / 2, y + h / 2), block(width: (w - 0.3) * 1cm, align(center, t)), size: fs)
  }
  bx(5.35, 4.65, 2.5, 0.75, [心理学], fs: 8pt)
  bx(1.6, 3.1, 3.6, 0.95, [基础研究纲领\ （解释现实）])
  bx(7.8, 3.1, 3.6, 0.95, [应用研究纲领\ （指导实践）])
  bx(0.3, 1.2, 3.0, 1.0, [理论纲领\ （检验理论）])
  bx(3.45, 1.2, 3.0, 1.0, [现象导向纲领\ （解释现象）])
  bx(6.6, 1.2, 3.0, 1.0, [行动纲领\ （检验干预）])
  bx(9.75, 1.2, 3.0, 1.0, [背景知识纲领\ （应用知识）])
  let arr(a, b, sw: 0.8pt) = line(a, b, stroke: sw + black, mark: (end: (symbol: ">", fill: black, scale: 0.55)))
  arr((5.95, 4.65), (3.4, 4.05), sw: 1.1pt)
  arr((7.25, 4.65), (9.6, 4.05), sw: 1.1pt)
  arr((2.8, 3.1), (1.8, 2.2))
  arr((3.9, 3.1), (4.95, 2.2))
  arr((9.0, 3.1), (8.1, 2.2))
  arr((10.2, 3.1), (11.25, 2.2))
})

// 图 4.4 消极核心情感体验作为阻力
#let fig-boxing-gloves = canvas({
  import draw: *
  let content = ct
  // 红色拳套
  let glove(x, y, col, text) = {
    rect((x, y), (x + 2.75, y + 1.35), radius: 14pt, fill: col, stroke: 0.7pt + black)
    rect((x - 0.5, y + 0.25), (x + 0.1, y + 1.1), radius: 6pt, fill: col, stroke: 0.7pt + black)
    content((x + 1.28, y + 0.68), size: 10pt, fill: white, weight: "bold", align(center, text))
  }
  glove(0.4, 1.55, rgb("#c0392b"), [锻炼感觉不愉快])
  glove(5.9, 1.55, rgb("#2e5fa3"), [我知道锻炼有益健康])
})

// 图 4.5 ART 过程模型
#let fig-art-model = canvas({
  import draw: *
  let content = ct
  let boxc(x, y, w, h, t, fill: white, stroke: 0.6pt + black, fs: 7.4pt, weight: "regular") = {
    rect((x, y), (x + w, y + h), fill: fill, stroke: stroke)
    content((x + w / 2, y + h / 2), block(width: (w - 0.18) * 1cm, align(center, t)), size: fs, weight: weight)
  }
  let arr(a, b, col: black, sw: 1.1pt) = line(a, b, stroke: sw + col, mark: (end: (symbol: ">", fill: col, scale: 0.7)))
  // 顶部 2 型过程
  rect((5.6, 4.6), (10.4, 6.8), fill: rgb("#dbe5f1"), stroke: 0.7pt + rgb("#2e5fa3"))
  content((5.85, 6.42), anchor: "west", size: 8.2pt, fill: rgb("#1f4e79"), weight: "bold", [2 型过程])
  content((10.15, 6.42), anchor: "east", size: 8.2pt, fill: rgb("#1f4e79"), weight: "bold", [自我控制])
  boxc(6.05, 4.95, 1.7, 0.9, [反省性\ 评价])
  boxc(8.25, 4.95, 1.7, 0.9, [行动计划])
  // 左侧输入
  boxc(2.2, 5.35, 2.8, 1.0, [编码的情感与认知], fill: rgb("#dbe5f1"), stroke: 0.6pt + rgb("#2e5fa3"))
  content((0.95, 3.0), block(width: 1.5cm, align(center, [与锻炼\ 相关的刺激])), size: 7.6pt)
  // 1 型过程
  content((2.2, 3.9), anchor: "west", size: 8.2pt, weight: "bold", [1 型过程])
  boxc(2.2, 2.5, 2.8, 1.0, [自动联想], fill: rgb("#dbe5f1"), stroke: 0.6pt + rgb("#2e5fa3"))
  boxc(5.6, 2.5, 2.4, 1.0, [自动情感\ 评价], fill: rgb("#dbe5f1"), stroke: 0.6pt + rgb("#2e5fa3"))
  // 两侧通路箭头
  arr((1.7, 3.0), (2.2, 3.0))
  arr((5.0, 3.0), (5.6, 3.0))
  arr((5.0, 5.85), (6.05, 5.4))
  line((4.0, 5.35), (4.0, 3.5), stroke: 0.8pt + gray,
    mark: (start: (symbol: ">", fill: gray, scale: 0.55), end: (symbol: ">", fill: gray, scale: 0.55)))
  // 2 型过程内部与输出
  arr((7.75, 5.4), (8.25, 5.4))
  arr((9.95, 5.4), (11.7, 5.4))
  // 1 型过程输出：行动冲动 → 行为
  content((9.85, 1.95), size: 7.6pt, weight: "bold", [行动冲动])
  arr((8.0, 2.75), (9.15, 2.1))
  arr((10.45, 2.1), (11.7, 3.1))
  // 行为框
  rect((11.7, 2.4), (13.0, 6.7), fill: rgb("#dbe5f1"), stroke: 0.6pt + rgb("#2e5fa3"))
  content((12.35, 6.0), size: 8.4pt, weight: "bold", [行为])
  content((12.35, 4.4), block(width: 0.8cm, align(center, [锻炼\ 或\ 久坐])), size: 7.4pt)
})

// 图 4.6 1 型与 2 型过程的持续互动
#let fig-art-loop = canvas({
  import draw: *
  let content = ct
  let bx(x, y, w, h, t) = {
    rect((x, y), (x + w, y + h), fill: white, stroke: 0.6pt + luma(160))
    content((x + w / 2, y + h / 2), size: 8pt, align(center, t))
  }
  // 大箭头环形（用粗线近似）
  let c = (5.3, 2.75)
  line((1.75, 2.0), (3.0, 2.35), stroke: 3.5pt + rgb("#2e5fa3"), mark: (end: (symbol: ">", fill: rgb("#2e5fa3"), scale: 1.2)))
  line((3.2, 2.4), (4.2, 2.1), stroke: 2pt + rgb("#8fb3e0"))
  // 方框
  bx(0.3, 1.9, 1.9, 0.75, [刺激])
  bx(2.55, 1.25, 2.0, 0.85, [自动\联想])
  bx(5.4, 2.05, 1.85, 0.85, [情感\评价])
  bx(5.2, 4.05, 2.05, 0.85, [反省性\评价])
  bx(2.35, 4.05, 2.15, 0.85, [编码的\情感与认知])
  bx(8.2, 3.4, 2.2, 0.85, [行为])
  // 环形箭头
  line((4.55, 1.65), (5.35, 2.2), stroke: 3pt + rgb("#2e5fa3"), mark: (end: (symbol: ">", fill: rgb("#2e5fa3"), scale: 1.1)))
  line((6.3, 2.9), (6.3, 3.98), stroke: 3pt + rgb("#2e5fa3"), mark: (end: (symbol: ">", fill: rgb("#2e5fa3"), scale: 1.1)))
  line((5.15, 4.47), (4.55, 4.47), stroke: 3pt + rgb("#2e5fa3"), mark: (end: (symbol: ">", fill: rgb("#2e5fa3"), scale: 1.1)))
  line((2.3, 4.47), (1.65, 4.1), stroke: 2.4pt + rgb("#8fb3e0"), mark: (end: (symbol: ">", fill: rgb("#8fb3e0"), scale: 1.0)))
  line((1.65, 3.85), (1.65, 3.25), stroke: 2.4pt + rgb("#8fb3e0"), mark: (end: (symbol: ">", fill: rgb("#8fb3e0"), scale: 1.0)))
  line((1.95, 3.1), (2.5, 2.65), stroke: 2.4pt + rgb("#8fb3e0"), mark: (end: (symbol: ">", fill: rgb("#8fb3e0"), scale: 1.0)))
  // 行为箭头
  line((7.3, 3.35), (8.15, 3.55), stroke: 2.6pt + rgb("#8fb3e0"), mark: (end: (symbol: ">", fill: rgb("#8fb3e0"), scale: 1.0)))
})

// 图 5.1 发表数量趋势
#let fig-pub-trend = canvas({
  import draw: *
  let content = ct
  let x0 = 0.9
  let y0 = 0.7
  let W = 8.8
  let H = 3.7
  line((x0, y0), (x0 + W, y0), stroke: 0.8pt + black)
  line((x0, y0), (x0, y0 + H + 0.25), stroke: 0.8pt + black)
  for (i, lab) in ((0, "0"), (1, "100"), (2, "200"), (3, "300"), (4, "400"), (5, "500"), (6, "600"), (7, "700"), (8, "800"), (9, "900")) {
    let y = y0 + H * i / 9
    line((x0 - 0.08, y), (x0, y), stroke: 0.5pt + black)
    content((x0 - 0.35, y), size: 6.6pt, lab)
  }
  for (i, yr) in ((0, "1990"), (1, "1995"), (2, "2000"), (3, "2005"), (4, "2010"), (5, "2015"), (6, "2020")) {
    let x = x0 + W * i / 6
    line((x, y0), (x, y0 - 0.08), stroke: 0.5pt + black)
    content((x, y0 - 0.30), size: 6.6pt, yr)
  }
  content((x0 + W / 2, y0 - 0.65), size: 7.6pt, weight: "bold", [发表年份])
  content((x0 - 0.78, y0 + H / 2), size: 7.4pt, weight: "bold", angle: 90deg, [发表总数（×10#super[3]）])
  // 图例
  line((x0 + 1.4, y0 + H + 0.15), (x0 + 1.85, y0 + H + 0.15), stroke: 1pt + black, mark: (start: (symbol: ">", fill: black, scale: 0.45)))
  content((x0 + 1.95, y0 + H + 0.15), anchor: "west", size: 7.4pt, [#text(weight: "bold")[身体活动]])
  line((x0 + 4.0, y0 + H + 0.15), (x0 + 4.45, y0 + H + 0.15), stroke: 1pt + black, mark: (start: (symbol: "[]", fill: white, stroke: black, scale: 0.5), end: (symbol: "[]", fill: white, stroke: black, scale: 0.5)))
  content((x0 + 4.55, y0 + H + 0.15), anchor: "west", size: 7.4pt, [#text(weight: "bold")[久坐]])
  let data = ((0, 75), (0.5, 80), (1, 90), (1.5, 100), (2, 120), (2.5, 140), (3, 170), (3.5, 200), (4, 240), (4.5, 300), (5, 350), (5.5, 400), (6, 500), (6.5, 430), (7, 520), (7.5, 600), (8, 650), (8.5, 680), (9, 760))
  let pts = data.map(p => (x0 + W * p.at(0) / 9, y0 + H * p.at(1) / 900))
  line(..pts, stroke: 1.0pt + black)
  for p in pts {
    line((p.at(0) - 0.07, p.at(1) - 0.05), (p.at(0) + 0.02, p.at(1) + 0.08), stroke: 0.7pt + black)
    line((p.at(0) + 0.02, p.at(1) + 0.08), (p.at(0) + 0.12, p.at(1) - 0.08), stroke: 0.7pt + black)
  }
  let sed = ((0, 15), (1, 20), (2, 25), (2.8, 40), (3.5, 36), (4.2, 38), (5, 60), (5.7, 45), (6.5, 50), (7.2, 40), (8, 65), (9, 60))
  let spts = sed.map(p => (x0 + W * p.at(0) / 9, y0 + H * p.at(1) / 900))
  line(..spts, stroke: 0.8pt + black)
  for p in spts {
    rect((p.at(0) - 0.07, p.at(1) - 0.07), (p.at(0) + 0.07, p.at(1) + 0.07), stroke: 0.7pt + black, fill: white)
  }
})

// 图 6.1 人格层级结构示意图（尽责性）
#let fig-personality-tree = canvas({
  import draw: *
  let content = ct
  let bx(x, y, w, h, t, fs: 6.4pt) = {
    rect((x, y), (x + w, y + h), stroke: 0.55pt + black, fill: white)
    content((x + w / 2, y + h / 2), size: fs, align(center, t))
  }
  content((0.35, 5.15), size: 7pt, align(left)[首要特质])
  content((0.35, 4.15), size: 7pt, align(left)[面向特质])
  content((0.35, 3.10), size: 7pt, align(left)[习惯])
  content((0.35, 1.85), size: 7pt, align(left)[情境特异性\行为])
  bx(4.85, 4.95, 1.65, 0.55, [尽责性], fs: 7pt)
  // 六个面向
  let faces = ([尽职], [有序], [自我效能], [成就追求], [自律], [谨慎])
  for (i, f) in faces.enumerate() {
    let x = 1.75 + i * 1.28
    bx(x, 3.85, 1.08, 0.62, f, fs: 6.2pt)
    line((5.68, 4.95), (x + 0.54, 4.47), stroke: 0.45pt + black)
    // 每个面向下 4 个小方框（习惯）
    for j in range(4) {
      let hx = x + 0.08 + j * 0.23
      bx(hx, 3.02, 0.16, 0.18, [], fs: 4pt)
      line((x + 0.54, 3.85), (hx + 0.08, 3.20), stroke: 0.35pt + black)
      // 情境行为椭圆
      for k in range(3) {
        let sx = hx - 0.10 + k * 0.17
        let sy = 1.55 + (k - 1) * 0.15
        circle((sx + 0.06, sy), radius: 0.085, fill: white, stroke: 0.35pt + black)
        line((hx + 0.08, 3.02), (sx + 0.06, sy + 0.08), stroke: 0.25pt + black)
      }
    }
  }
})

// 图 7.1 身体意象结构示意图
#let fig-bodyimage-tree = canvas({
  import draw: *
  let content = ct
  let col = rgb("#243f60")
  let bx(x, y, w, h, t) = {
    rect((x, y), (x + w, y + h), fill: col, stroke: none, radius: 1pt)
    content((x + w / 2, y + h / 2), block(width: (w - 0.2) * 1cm, align(center, t)), size: 7.8pt, fill: white, weight: "bold")
  }
  bx(3.9, 4.45, 2.2, 0.72, [身体意象])
  bx(1.6, 3.0, 2.2, 0.72, [外表])
  bx(6.2, 3.0, 2.2, 0.72, [功能])
  let centers = (1.25, 3.75, 6.25, 8.75)
  let labs = ([知觉], [认知], [情感], [行为])
  for (i, l) in labs.enumerate() {
    bx(centers.at(i) - 1.0, 1.35, 2.0, 0.72, l)
  }
  // 上层连接
  line((5.0, 4.45), (5.0, 4.08), stroke: 0.7pt + col)
  line((2.7, 4.08), (7.3, 4.08), stroke: 0.7pt + col)
  line((2.7, 4.08), (2.7, 3.72), stroke: 0.7pt + col)
  line((7.3, 4.08), (7.3, 3.72), stroke: 0.7pt + col)
  // 下层连接总线
  line((2.7, 3.0), (2.7, 2.55), stroke: 0.7pt + col)
  line((7.3, 3.0), (7.3, 2.55), stroke: 0.7pt + col)
  line((1.25, 2.55), (8.75, 2.55), stroke: 0.7pt + col)
  for x in centers {
    line((x, 2.55), (x, 2.07), stroke: 0.7pt + col)
  }
})

// 图 8.1 教养方式维度
#let fig-parenting-styles = canvas({
  import draw: *
  let content = ct
  let cx = 5.9
  let cy = 3.6
  let r = 2.15
  let col = rgb("#3b62b0")
  let seg(a0, a1) = {
    let pts = ((cx, cy),)
    for k in range(0, 25) {
      let a = a0 + (a1 - a0) * k / 24
      pts += ((cx + r * calc.cos(a), cy + r * calc.sin(a)),)
    }
    line(..pts, close: true, fill: col, stroke: white + 1.2pt)
  }
  seg(0deg, 90deg)
  seg(90deg, 180deg)
  seg(180deg, 270deg)
  seg(270deg, 360deg)
  // 中间十字留白
  line((cx, cy - r), (cx, cy + r), stroke: 3pt + white)
  line((cx - r, cy), (cx + r, cy), stroke: 3pt + white)
  circle((cx, cy), radius: r, stroke: 0.7pt + col)
  // 扇区文字（两行，避免超出圆形边界）
  let quad(dx, dy, t) = content((cx + dx, cy + dy), block(width: 1.5cm, align(center, t)), size: 6.6pt, fill: white)
  quad(-0.95, 0.85, [高回应性\ 低要求性])
  quad(0.95, 0.85, [高回应性\ 高要求性])
  quad(-0.95, -0.85, [低回应性\ 低要求性])
  quad(0.95, -0.85, [低回应性\ 高要求性])
  // 四个维度轴
  line((3.25, 0.9), (3.25, 6.3), stroke: 0.8pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.55)))
  content((3.25, 6.52), size: 8pt, weight: "bold", [回应性])
  line((3.9, 0.65), (8.1, 0.65), stroke: 0.8pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.55)))
  content((8.35, 0.65), anchor: "west", size: 8pt, weight: "bold", [要求性])
  // 四个标签框
  let tag(x, y, t) = {
    rect((x, y), (x + 2.9, y + 0.72), radius: 4pt, stroke: 0.5pt + rgb("#6d8fc5"), fill: white)
    content((x + 0.2, y + 0.36), anchor: "west", size: 7.6pt, t)
  }
  tag(0.3, 5.2, [• 放任型])
  tag(8.4, 5.2, [• 权威型])
  tag(0.3, 1.25, [• 忽视/不参与型])
  tag(8.4, 1.25, [• 专制型])
})

// 图 11.1 记忆效用、预测效用与决策效用
#let fig-utility-flow = canvas({
  import draw: *
  let content = ct
  let bx(x, y, w, h, t, fs: 7.4pt) = {
    rect((x, y), (x + w, y + h), stroke: 0.8pt + black, fill: white)
    content((x + w / 2, y + h / 2), block(width: (w - 0.24) * 1cm, align(center, t)), size: fs)
  }
  let arr(a, b) = line(a, b, stroke: 1.3pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.65)))
  bx(0.35, 4.5, 3.0, 0.75, [认知过滤与评价])
  bx(0.35, 3.3, 3.0, 0.75, [记忆偏差])
  bx(0.35, 1.7, 3.0, 0.95, [对锻炼的情感反应])
  bx(4.25, 4.5, 2.8, 0.75, [记忆效用])
  bx(4.25, 3.0, 2.8, 0.75, [预测效用])
  bx(7.8, 3.0, 2.8, 0.75, [决策效用])
  arr((3.35, 4.87), (4.25, 4.87))
  arr((3.35, 3.67), (4.25, 4.65))
  arr((3.35, 2.17), (4.25, 4.55))
  arr((5.65, 4.5), (5.65, 3.78))
  arr((7.05, 3.37), (7.8, 3.37))
})

// 图 11.2 情感反应影响未来锻炼行为的路径
#let fig-affect-pathways = canvas({
  import draw: *
  let content = ct
  let bx(x, y, w, h, t, fs: 7.2pt) = {
    rect((x, y), (x + w, y + h), stroke: 0.8pt + black, fill: white)
    content((x + w / 2, y + h / 2), block(width: (w - 0.24) * 1cm, align(center, t)), size: fs)
  }
  let arr(a, b) = line(a, b, stroke: 1.3pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.65)))
  bx(0.35, 5.05, 3.2, 0.8, [关于锻炼的认知评价])
  bx(4.3, 4.6, 3.9, 1.25, [关于情感的认知（如情感态度、情感判断）])
  bx(4.3, 2.75, 3.2, 0.8, [自动情感评价])
  bx(0.35, 0.9, 3.2, 1.0, [对锻炼的\ 情感反应])
  bx(8.9, 2.1, 2.3, 1.25, [锻炼\ 行为])
  arr((3.55, 5.45), (4.3, 5.35))
  arr((3.55, 1.85), (4.3, 4.95))
  arr((3.55, 1.35), (4.3, 3.1))
  arr((8.2, 5.2), (8.9, 3.1))
  arr((7.5, 3.15), (8.9, 2.62))
  line((3.55, 1.0), (8.9, 2.22), stroke: 1.2pt + black, dash: "dashed", mark: (end: (symbol: ">", fill: black, scale: 0.6)))
})

// 图 12.1 递增负荷测试中的假设测量情景
#let fig-gxt-affect = canvas({
  import draw: *
  let content = ct
  let x0 = 0.85
  let y0 = 2.55
  let W = 9.2
  let H = 3.2
  // 坐标轴
  line((x0, 0.35), (x0, 5.35), stroke: 0.7pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.5)))
  line((x0, y0), (x0 + W, y0), stroke: 0.7pt + black)
  for (v, yy) in ((5, 5.05), (4, 4.55), (3, 4.05), (2, 3.55), (1, 3.05), (0, 2.55), (-1, 2.05), (-2, 1.55), (-3, 1.05), (-4, 0.55), (-5, 0.05)) {
    content((x0 - 0.25, yy), size: 7pt, str(v))
  }
  content((x0 - 0.62, 2.85), size: 8pt, weight: "bold", angle: 90deg, [情感效价])
  // 标签
  let labs = ("运动前 1 分钟", "开始运动", "第 1 分钟", "第 2 分钟", "第 3 分钟", "第 4 分钟", "第 5 分钟", "通气阈", "第 6 分钟", "第 7 分钟", "第 8 分钟", "第 9 分钟", "运动结束", "运动后 1 分钟")
  let n = labs.len()
  for i in range(n) {
    let x = x0 + 0.15 + (W - 0.4) * i / (n - 1)
    line((x, y0), (x, y0 - 0.08), stroke: 0.5pt + black)
    content((x, y0 - 0.12), anchor: "north", size: 5.8pt, angle: 50deg, labs.at(i))
  }
  // 数据
  let vals = (1, 1, 1.5, 2.1, 2.8, 3.0, 2.5, -0.5, -1.3, -2.0, -2.8, -3.3, -3.4, 4.0)
  let pts = range(vals.len()).map(k => {
    let x = x0 + 0.15 + (W - 0.4) * k / (vals.len() - 1)
    (x, y0 + vals.at(k) * 0.5)
  })
  for k in range(n - 1) { line((pts.at(k).at(0), pts.at(k).at(1)), (pts.at(k + 1).at(0), pts.at(k + 1).at(1)), stroke: 1.2pt + black) }
  for (k, p) in pts.enumerate() {
    if k != 5 {
      circle(p, radius: 0.07, fill: white, stroke: 0.8pt + black)
    } else {
      circle(p, radius: 0.08, fill: black, stroke: black)
    }
  }
  // 虚线（仅前后测量）
  let p0 = pts.at(0)
  let pe = pts.at(pts.len() - 1)
  line(p0, pe, stroke: 1.2pt + black, dash: "dashed", mark: (end: (symbol: ">", fill: black, scale: 0.6)))
})

// 图 12.2 间歇运动中适当的测量时机
#let fig-interval-good = canvas({
  import draw: *
  let content = ct
  let x0 = 0.85
  let y0 = 2.55
  let W = 9.2
  line((x0, 0.35), (x0, 5.35), stroke: 0.7pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.5)))
  line((x0, y0), (x0 + W, y0), stroke: 0.7pt + black)
  for (v, yy) in ((5, 5.05), (4, 4.55), (3, 4.05), (2, 3.55), (1, 3.05), (0, 2.55), (-1, 2.05), (-2, 1.55), (-3, 1.05), (-4, 0.55), (-5, 0.05)) {
    content((x0 - 0.25, yy), size: 7pt, str(v))
  }
  content((x0 - 0.62, 2.85), size: 8pt, weight: "bold", angle: 90deg, [情感效价])
  let labs = ("运动前 1 分钟", "间歇 1 开始", "间歇 1 结束", "休息 1 结束", "间歇 2 结束", "休息 2 结束", "间歇 3 结束", "休息 3 结束", "间歇 4 结束", "休息 4 结束", "间歇 5 结束", "休息 5 结束", "间歇 6 结束", "休息 6 结束", "运动后 1 分钟")
  let vals = (3, 3, 2, 3, 1, 2, 1, 2, 0, 2, -1, 2, -2, 2, 3)
  let n = labs.len()
  let xs = range(n).map(k => x0 + 0.2 + (W - 0.4) * k / (n - 1))
  let pts = range(n).map(k => (xs.at(k), y0 + vals.at(k) * 0.5))
  for k in range(n) {
    line((xs.at(k), y0), (xs.at(k), y0 - 0.08), stroke: 0.5pt + black)
    content((xs.at(k), y0 - 0.12), anchor: "north", size: 5.5pt, angle: 50deg, labs.at(k))
  }
  for k in range(n - 1) { line(pts.at(k), pts.at(k + 1), stroke: 1.2pt + black) }
  for p in pts { circle(p, radius: 0.07, fill: white, stroke: 0.8pt + black) }
})

// 图 12.3 同一间歇运动中问题的测量时机
#let fig-interval-bad = canvas({
  import draw: *
  let content = ct
  let x0 = 0.85
  let y0 = 2.55
  let W = 9.2
  line((x0, 0.35), (x0, 5.35), stroke: 0.7pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.5)))
  line((x0, y0), (x0 + W, y0), stroke: 0.7pt + black)
  for (v, yy) in ((5, 5.05), (4, 4.55), (3, 4.05), (2, 3.55), (1, 3.05), (0, 2.55), (-1, 2.05), (-2, 1.55), (-3, 1.05), (-4, 0.55), (-5, 0.05)) {
    content((x0 - 0.25, yy), size: 7pt, str(v))
  }
  content((x0 - 0.62, 2.85), size: 8pt, weight: "bold", angle: 90deg, [情感效价])
  let labs = ("运动开始", "休息 1 开始", "休息 2 开始", "休息 3 开始", "休息 4 开始", "休息 5 开始", "休息 6 开始", "运动后 1 分钟")
  let vals = (3, 3, 3, 3, 3, 3, 3, 3)
  let n = labs.len()
  let xs = range(n).map(k => x0 + 0.4 + (W - 0.8) * k / (n - 1))
  let pts = range(n).map(k => (xs.at(k), y0 + vals.at(k) * 0.5))
  for k in range(n) {
    line((xs.at(k), y0), (xs.at(k), y0 - 0.08), stroke: 0.5pt + black)
    content((xs.at(k), y0 - 0.12), anchor: "north", size: 5.8pt, angle: 50deg, labs.at(k))
  }
  for k in range(n - 1) { line(pts.at(k), pts.at(k + 1), stroke: 1.2pt + black) }
  for p in pts { circle(p, radius: 0.07, fill: white, stroke: 0.8pt + black) }
})

// 图 13.1 知觉努力与用力的起源概念图
#let fig-effort-origin = canvas({
  import draw: *
  let content = ct
  let brown = rgb("#8a5a3c")
  // 大脑
  let brain = (6.0, 6.0)
  circle(brain, radius: 0.95, fill: rgb("#e9b48f"), stroke: 0.8pt + brown)
  for (dx, dy, w) in ((-0.6, 0.38, 0.7), (-0.48, 0.08, 0.95), (-0.72, -0.22, 0.8), (0.18, 0.42, 0.65), (0.32, 0.05, 0.7), (0.12, -0.32, 0.65)) {
    line((brain.at(0) + dx, brain.at(1) + dy), (brain.at(0) + dx + w, brain.at(1) + dy - 0.12), stroke: 0.8pt + brown)
  }
  circle((6.62, 4.98), radius: 0.22, fill: rgb("#e9b48f"), stroke: 0.8pt + brown)
  // 顶框
  rect((4.6, 7.75), (7.4, 8.35), radius: 0.06, fill: white, stroke: 0.8pt + black)
  content((6.0, 8.05), size: 7.8pt, [中枢运动指令])
  // 传出副本箭头
  line((6.0, 7.75), (6.0, 6.98), stroke: 1.2pt + rgb("#365f91"), mark: (end: (symbol: ">", fill: rgb("#365f91"), scale: 0.6)))
  content((6.25, 7.38), anchor: "west", size: 6.8pt, fill: rgb("#365f91"), [传出副本])
  // 传出信号（左，蓝）
  bezier((5.15, 5.45), (4.85, 2.65), (3.3, 6.1), (2.9, 2.8), stroke: 3.2pt + rgb("#2f5597"),
    mark: (end: (symbol: ">", fill: rgb("#2f5597"), scale: 1.0)))
  content((2.2, 5.5), size: 7.2pt, [传出信号])
  rect((0.55, 4.0), (2.5, 4.7), radius: 0.05, fill: white, stroke: 0.6pt + luma(150))
  content((1.52, 4.35), size: 6.8pt, block(width: 1.6cm, align(center, [运动指令\ （前馈）])))
  // 传入信号（右，橙）
  bezier((7.2, 2.7), (6.92, 5.62), (9.0, 3.1), (9.0, 5.8), stroke: 3.2pt + rgb("#c55a11"),
    mark: (end: (symbol: ">", fill: rgb("#c55a11"), scale: 1.0)))
  content((9.45, 5.5), anchor: "west", size: 7.2pt, [传入信号])
  rect((9.15, 4.0), (11.1, 4.7), radius: 0.05, fill: white, stroke: 0.6pt + luma(150))
  content((10.12, 4.35), size: 6.8pt, block(width: 1.6cm, align(center, [感觉信息\ （反馈）])))
  // 跑步者（简笔）
  let rc = rgb("#8faadc")
  let skin = rgb("#f0c8a0")
  let cx = 6.0
  let cy = 2.6
  line((cx, cy + 0.35), (cx - 0.08, cy - 0.18), stroke: 3pt + rc)
  circle((cx + 0.04, cy + 0.56), radius: 0.13, fill: skin, stroke: 0.6pt + luma(80))
  line((cx, cy + 0.30), (cx - 0.30, cy + 0.10), stroke: 2.4pt + skin)
  line((cx - 0.30, cy + 0.10), (cx - 0.28, cy + 0.30), stroke: 2.4pt + skin)
  line((cx, cy + 0.30), (cx + 0.18, cy + 0.05), stroke: 2.4pt + skin)
  line((cx + 0.18, cy + 0.05), (cx + 0.36, cy + 0.16), stroke: 2.4pt + skin)
  line((cx - 0.08, cy - 0.18), (cx - 0.30, cy - 0.42), stroke: 2.8pt + skin)
  line((cx - 0.30, cy - 0.42), (cx - 0.12, cy - 0.68), stroke: 2.8pt + skin)
  line((cx - 0.08, cy - 0.18), (cx + 0.16, cy - 0.38), stroke: 2.8pt + skin)
  line((cx + 0.16, cy - 0.38), (cx + 0.34, cy - 0.34), stroke: 2.8pt + skin)
  line((cx - 0.12, cy - 0.12), (cx + 0.02, cy - 0.24), stroke: 3.4pt + rgb("#2f5597"))
  // 底框
  rect((4.7, 0.85), (7.3, 1.45), radius: 0.05, fill: white, stroke: 0.8pt + black)
  content((6.0, 1.15), size: 7.6pt, [肌肉骨骼系统])
})

// 图 15.1 1970—2020 年运动/身体活动与抑郁关系研究发表数量
#let fig-depression-trend = canvas({
  import draw: *
  let content = ct
  let x0 = 1.0
  let y0 = 0.85
  let W = 8.8
  let H = 3.7
  line((x0, y0), (x0, y0 + H + 0.1), stroke: 0.7pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.5)))
  line((x0, y0), (x0 + W, y0), stroke: 0.7pt + black)
  for y in range(0, 11).map(i => i * 200) {
    let yy = y0 + H * y / 2000
    line((x0, yy), (x0 - 0.06, yy), stroke: 0.5pt + black)
    content((x0 - 0.30, yy), size: 6.5pt, str(y))
  }
  content((x0 - 0.85, y0 + H / 2), size: 7.5pt, weight: "bold", angle: 90deg, [发表数量])
  content((x0 + W / 2, y0 - 0.65), size: 7.5pt, weight: "bold", [年份])
  for yr in range(0, 11).map(i => 1970 + i * 5) {
    let xx = x0 + W * (yr - 1970) / 50
    line((xx, y0), (xx, y0 - 0.06), stroke: 0.5pt + black)
    content((xx, y0 - 0.22), size: 6.5pt, str(yr))
  }
  let vals = (0, 0, 5, 30, 55, 60, 80, 95, 105, 130, 150, 165, 150, 170, 190, 200, 205, 230, 260, 270, 230, 220, 200, 160, 170, 160, 170, 180, 175, 180, 190, 195, 215, 230, 250, 180, 170, 180, 230, 280, 300, 350, 470, 540, 670, 740, 800, 900, 1000, 1030, 1150, 1220, 1240, 1200, 1260, 1400, 1520, 1700, 1850, 1950, 2010)
  let pts = range(vals.len()).map(k => {
    let xx = x0 + W * k / (vals.len() - 1)
    (xx, y0 + H * vals.at(k) / 2000)
  })
  line(..pts, stroke: 1.3pt + rgb("#0b8ad9"))
})

// 图 22.1 斯特鲁普任务示例
#let fig-stroop = canvas({
  import draw: *
  let content = ct
  let cols = (rgb("#2e9b2e"), rgb("#2f56c8"), rgb("#e0b000"), rgb("#d62828"))
  let words = (
    (("绿", 0), ("蓝", 2), ("黄", 3)),
    (("绿", 1), ("红", 0), ("绿", 0)),
    (("黄", 1), ("绿", 3), ("红", 3)),
    (("红", 1), ("黄", 2), ("黄", 2)),
    (("黄", 2), ("黄", 0), ("红", 3)),
    (("红", 3), ("蓝", 1), ("绿", 0)),
    (("蓝", 1), ("黄", 2), ("黄", 2)),
    (("绿", 2), ("蓝", 1), ("蓝", 1)),
  )
  rect((0, 0), (8.4, 4.5), stroke: 0.8pt + black)
  for (r, row) in words.enumerate() {
    for (c, item) in row.enumerate() {
      content((1.3 + c * 2.9, 4.05 - r * 0.52), size: 14pt, weight: "bold", fill: cols.at(item.at(1)), item.at(0))
    }
  }
})

// 图 23.1 运动领域音乐使用前因、调节因素与后果理论模型
#let fig-music-model = canvas({
  import draw: *
  let content = ct
  content((0.2, 4.35), size: 8pt, weight: "bold", [前因（音乐因素）])
  content((3.2, 4.35), size: 8pt, weight: "bold", [调节因素])
  content((6.2, 4.35), size: 8pt, weight: "bold", [后果])
  rect((0.1, 0.9), (2.85, 3.6), radius: 0.06, fill: rgb("#eaf2fb"), stroke: 0.6pt + rgb("#2f5597"))
  content((1.48, 3.25), size: 7.2pt, weight: "bold", [音乐因素])
  content((1.48, 2.75), size: 6.4pt, [内在：节奏、速度、调式])
  content((1.48, 2.35), size: 6.4pt, [和声、歌词])
  content((1.48, 1.9), size: 6.4pt, [外在：图像线索、文化联想])
  rect((3.0, 0.9), (5.85, 3.6), radius: 0.06, fill: rgb("#fff2e6"), stroke: 0.6pt + rgb("#c55a11"))
  content((4.42, 3.25), size: 7.2pt, weight: "bold", [个人与情境])
  content((4.42, 2.75), size: 6.4pt, [个人：年龄、性别、人格、偏好])
  content((4.42, 2.35), size: 6.4pt, [音乐能力、注意风格])
  content((4.42, 1.9), size: 6.4pt, [情境：任务性质、运动类型])
  content((4.42, 1.5), size: 6.4pt, [训练/比赛环境、团队])
  rect((6.0, 0.9), (8.75, 3.6), radius: 0.06, fill: rgb("#eaf7ea"), stroke: 0.6pt + rgb("#2e7d32"))
  content((7.38, 3.25), size: 7.2pt, weight: "bold", [后果])
  content((7.38, 2.75), size: 6.4pt, [心理：情感、情绪、动机])
  content((7.38, 2.35), size: 6.4pt, [行为：工作输出、坚持])
  content((7.38, 1.95), size: 6.4pt, [心理生理：心率、皮肤电])
  content((7.38, 1.55), size: 6.4pt, [心理物理：RPE、放松])
  line((2.87, 2.3), (2.98, 2.3), stroke: 1pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.5)))
  line((5.87, 2.3), (5.98, 2.3), stroke: 1pt + black, mark: (end: (symbol: ">", fill: black, scale: 0.5)))
  line((7.38, 0.88), (7.38, 0.35), (1.48, 0.35), (1.48, 0.88), stroke: 0.9pt + black, dash: "dashed", mark: (end: (symbol: ">", fill: black, scale: 0.5)))
  content((4.4, 0.12), size: 6.6pt, [反馈回路：后果影响未来音乐选择])
})

#let fig-darts-gain = canvas({
  import draw: *
  let content = ct
  let x0 = 1.1
  let y0 = 0.85
  let W = 7.2
  let H = 3.2
  line((x0, y0), (x0, y0 + H + 0.2), stroke: 0.7pt + black)
  line((x0, y0), (x0 + W, y0), stroke: 0.7pt + black)
  for v in range(0, 8) {
    let yy = y0 + H * v / 7
    line((x0 - 0.06, yy), (x0, yy), stroke: 0.5pt + black)
    content((x0 - 0.25, yy), size: 6.4pt, str(v))
  }
  content((x0 - 0.75, y0 + H / 2), size: 7pt, weight: "bold", angle: 90deg, [表现增益分数])
  let data = (("不熟悉放松音乐", 6.2), ("不熟悉唤醒音乐", 4.4), ("无音乐", 3.7))
  for (i, item) in data.enumerate() {
    let cx = x0 + W * (i + 0.5) / 3
    let yy = y0 + H * item.at(1) / 7
    rect((cx - 0.55, y0), (cx + 0.55, yy), fill: rgb("#5b9bd5"), stroke: 0.5pt + black)
    content((cx, y0 - 0.42), block(width: 2.2cm, align(center, item.at(0))), size: 6.8pt)
  }
})

// 图 23.3 皮肤电反应（示意）
#let fig-gsr = canvas({
  import draw: *
  let content = ct
  let x0 = 1.0
  let y0 = 0.7
  let W = 8.0
  let H = 3.1
  line((x0, y0), (x0, y0 + H), stroke: 0.7pt + black)
  line((x0, y0), (x0 + W, y0), stroke: 0.7pt + black)
  content((x0 - 0.55, y0 + H / 2), size: 7pt, weight: "bold", angle: 90deg, [皮肤电反应])
  content((x0 + 1.8, y0 - 0.35), size: 6.5pt, [第 1 次课])
  content((x0 + 6.0, y0 - 0.35), size: 6.5pt, [第 12 次课])
  content((x0 + W / 2, y0 - 0.75), size: 7pt, weight: "bold", [时间（s）])
  let base = y0 + H * 0.55
  let xs = (0, 0.15, 0.3, 0.45, 0.6, 0.75, 0.9, 1.0)
  let series = (
    (rgb("#2f5597"), (0.0, -0.15, 0.0, -0.2, -0.3, -0.4, 0.1, -0.2)),
    (rgb("#5b9bd5"), (0.0, 0.05, -0.1, -0.15, -0.2, -0.3, 0.05, -0.05)),
    (rgb("#a5a5a5"), (0.0, 0.0, -0.05, -0.1, -0.1, -0.2, 0.0, -0.1)),
  )
  for (col, ys) in series {
    let pts = range(8).map(k => (x0 + 0.4 + W * 0.45 * xs.at(k) + (if k > 4 { W * 0.12 } else { 0 }), base + ys.at(k)))
    line(..pts, stroke: 1pt + col)
    let pts2 = range(8).map(k => (x0 + 0.4 + W * 0.45 * xs.at(k) + (if k > 4 { W * 0.55 } else { W * 0.0 }) + (if k > 4 { 0 } else { W * 0.48 }), base + ys.at(k) * 0.85))
    line(..pts2, stroke: 1pt + col)
  }
})

// 图 23.4 外周温度（示意）
#let fig-pt = canvas({
  import draw: *
  let content = ct
  let x0 = 1.0
  let y0 = 0.7
  let W = 8.0
  let H = 3.1
  line((x0, y0), (x0, y0 + H), stroke: 0.7pt + black)
  line((x0, y0), (x0 + W, y0), stroke: 0.7pt + black)
  content((x0 - 0.55, y0 + H / 2), size: 7pt, weight: "bold", angle: 90deg, [外周温度（°C）])
  content((x0 + 1.8, y0 - 0.35), size: 6.5pt, [第 1 次课])
  content((x0 + 6.0, y0 - 0.35), size: 6.5pt, [第 12 次课])
  content((x0 + W / 2, y0 - 0.75), size: 7pt, weight: "bold", [时间（s）])
  let base = y0 + H * 0.6
  let ys = (0.0, 0.15, 0.05, 0.0, -0.05, 0.0, 0.1, 0.15)
  let pts = range(8).map(k => (x0 + 0.4 + W * 0.45 * k / 7, base + ys.at(k)))
  line(..pts, stroke: 1pt + rgb("#2f5597"))
  let pts2 = range(8).map(k => (x0 + 0.4 + W * 0.45 * k / 7 + W * 0.5, base + ys.at(k) * 0.8))
  line(..pts2, stroke: 1pt + rgb("#2f5597"))
})

// 图 23.5 心率（示意）
#let fig-hr23 = canvas({
  import draw: *
  let content = ct
  let x0 = 1.0
  let y0 = 0.7
  let W = 8.0
  let H = 3.1
  line((x0, y0), (x0, y0 + H), stroke: 0.7pt + black)
  line((x0, y0), (x0 + W, y0), stroke: 0.7pt + black)
  content((x0 - 0.55, y0 + H / 2), size: 7pt, weight: "bold", angle: 90deg, [心率（bpm）])
  content((x0 + 1.8, y0 - 0.35), size: 6.5pt, [第 1 次课])
  content((x0 + 6.0, y0 - 0.35), size: 6.5pt, [第 12 次课])
  content((x0 + W / 2, y0 - 0.75), size: 7pt, weight: "bold", [时间（s）])
  let base = y0 + H * 0.65
  let ys = (0.0, -0.2, -0.5, -0.8, -0.95, -1.05, -1.1, -1.15)
  let pts = range(8).map(k => (x0 + 0.4 + W * 0.45 * k / 7, base + ys.at(k)))
  line(..pts, stroke: 1pt + rgb("#2f5597"))
  let pts2 = range(8).map(k => (x0 + 0.4 + W * 0.45 * k / 7 + W * 0.5, base + ys.at(k) * 0.7))
  line(..pts2, stroke: 1pt + rgb("#2f5597"))
})

// 图 23.6 两种条件下知觉用力
#let fig-rpe23 = canvas({
  import draw: *
  let content = ct
  let x0 = 1.1
  let y0 = 1.0
  let W = 6.8
  let H = 3.0
  line((x0, y0), (x0, y0 + H + 0.1), stroke: 0.7pt + black)
  line((x0, y0), (x0 + W, y0), stroke: 0.7pt + black)
  content((x0 - 0.6, y0 + H / 2), size: 7pt, weight: "bold", angle: 90deg, [知觉用力（RPE）])
  for (i, t) in ("15", "30", "45", "60").enumerate() {
    let x = x0 + W * (i + 0.5) / 4
    line((x, y0), (x, y0 - 0.06), stroke: 0.5pt + black)
    content((x, y0 - 0.35), size: 7pt, t)
  }
  content((x0 + W / 2, y0 - 0.75), size: 7pt, weight: "bold", [时间（分钟）])
  let sync = (0.45, 0.56, 0.66, 0.78)
  let ctrl = (0.55, 0.68, 0.80, 0.9)
  for (i, v) in sync.enumerate() {
    let x = x0 + W * (i + 0.5) / 4
    rect((x - 0.30, y0), (x - 0.03, y0 + H * v), fill: rgb("#5b9bd5"), stroke: 0.4pt + luma(100))
  }
  for (i, v) in ctrl.enumerate() {
    let x = x0 + W * (i + 0.5) / 4
    rect((x + 0.03, y0), (x + 0.30, y0 + H * v), fill: rgb("#ed7d31"), stroke: 0.4pt + luma(100))
  }
  // 图例
  rect((x0 + 0.2, y0 + H + 0.35), (x0 + 0.55, y0 + H + 0.55), fill: rgb("#5b9bd5"), stroke: none)
  content((x0 + 0.65, y0 + H + 0.45), anchor: "west", size: 6.8pt, [同步音乐])
  rect((x0 + 2.6, y0 + H + 0.35), (x0 + 2.95, y0 + H + 0.55), fill: rgb("#ed7d31"), stroke: none)
  content((x0 + 3.05, y0 + H + 0.45), anchor: "west", size: 6.8pt, [对照])
})

// 图 23.7 恢复性音乐对情感唤醒的作用（示意）
#let fig-arousal23 = canvas({
  import draw: *
  let content = ct
  let x0 = 1.0
  let y0 = 0.7
  let W = 6.8
  let H = 3.0
  line((x0, y0), (x0, y0 + H), stroke: 0.7pt + black)
  line((x0, y0), (x0 + W, y0), stroke: 0.7pt + black)
  content((x0 - 0.55, y0 + H / 2), size: 7pt, weight: "bold", angle: 90deg, [情感唤醒])
  content((x0 + W / 2, y0 - 0.45), size: 7pt, weight: "bold", [时间（主动恢复 → 被动恢复）])
  let xs = (0, 0.2, 0.4, 0.55, 0.75, 1.0)
  let slow = (0.95, 0.8, 0.6, 0.4, 0.25, 0.15)
  let fast = (0.95, 0.88, 0.75, 0.62, 0.5, 0.4)
  let ctrl = (0.95, 0.9, 0.8, 0.68, 0.55, 0.48)
  let series = ((rgb("#2f5597"), slow, "慢镇静音乐"), (rgb("#ed7d31"), fast, "快刺激音乐"), (rgb("#a5a5a5"), ctrl, "无音乐对照"))
  for (col, ys, _) in series {
    let pts = range(6).map(k => (x0 + 0.4 + W * 0.9 * xs.at(k), y0 + H * ys.at(k)))
    line(..pts, stroke: 1.2pt + col)
  }
  // 图例
  let lx = 3.0
  for (col, _, name) in series {
    line((lx, y0 + H + 0.45), (lx + 0.42, y0 + H + 0.45), stroke: 1.4pt + col)
    content((lx + 0.5, y0 + H + 0.45), anchor: "west", size: 6.8pt, name)
    lx += 2.2
  }
})

// 图 23.8 运动中最优音乐选择相关因素
#let fig-music-select = canvas({
  import draw: *
  let content = ct
  circle((2.6, 3.1), radius: 1.7, fill: rgb("#f4e6a8").transparentize(20%), stroke: 0.7pt + rgb("#b59a2b"))
  circle((5.7, 3.1), radius: 1.7, fill: rgb("#f3c6a8").transparentize(20%), stroke: 0.7pt + rgb("#b3653c"))
  circle((4.15, 5.0), radius: 1.7, fill: rgb("#d7ccdf").transparentize(20%), stroke: 0.7pt + rgb("#6b5a7a"))
  // 中心与三组因素
  content((4.15, 3.55), size: 7.2pt, weight: "bold", [最优音乐选择])
  content((2.05, 2.45), block(width: 1.5cm, align(center, [联想\ 记忆\ 情绪])), size: 6.4pt)
  content((6.25, 2.45), block(width: 1.5cm, align(center, [唤醒水平\ 集中\ 心态])), size: 6.4pt)
  content((4.15, 1.55), block(width: 1.5cm, align(center, [分心\ 音量\ 低音])), size: 6.4pt)
  // 三类前因说明
  content((2.6, 0.45), block(width: 4.6cm, align(center, [音乐：速度、节奏、歌词、和声、风格、乐器、调式])), size: 6.5pt, weight: "bold", fill: rgb("#2f5597"))
  content((7.3, 0.45), block(width: 4.6cm, align(center, [运动：模式、强度、运动技能、环境确定性、对手、团队])), size: 6.5pt, weight: "bold", fill: rgb("#c55a11"))
  content((4.15, 7.3), block(width: 7.2cm, align(center, [运动员：年龄、性别、人格、偏好、训练状态、音乐性、价值观、节奏能力])), size: 6.5pt, weight: "bold", fill: rgb("#4b3f5a"))
})

// 图 24.1 教练—运动员道德发展与氛围互动过程
#let fig-vbc = canvas({
  import draw: *
  let content = ct
  content((4.7, 5.55), size: 7.8pt, weight: "bold", [伦理性])
  line((0.5, 5.25), (8.9, 5.25), stroke: 0.6pt + black)
  let labs = ("教练品格卓越", "教练思维卓越", "赋权道德氛围", "运动员思维卓越", "运动员品格卓越")
  for (i, lab) in labs.enumerate() {
    let xx = 1.25 + i * 1.85
    content((xx, 4.92), size: 6.4pt, lab)
    line((xx, 5.25), (xx, 5.05), stroke: 0.5pt + black)
  }
  circle((3.35, 2.45), radius: 2.0, stroke: 0.8pt + black)
  circle((5.95, 2.45), radius: 2.0, stroke: 0.8pt + black)
  let side(cx, title) = {
    content((cx, 4.0), size: 7.2pt, weight: "bold", title)
    content((cx, 3.45), block(width: 1.6cm, align(center, [理解适当\ 社会标准])), size: 6.4pt)
    content((cx, 2.95), size: 6.4pt, [道德能动])
    content((cx, 2.5), size: 6.4pt, [道德动机])
    content((cx, 2.05), size: 6.4pt, [道德意图])
  }
  side(2.45, [教练品格])
  side(6.85, [运动员品格])
  content((4.65, 2.55), block(width: 1.35cm, fill: white, inset: 1pt, align(center, [适当规范\ 教练与运动员\ 行为互换])), size: 5.7pt)
})

// 图 25.1 社会网络分析：节点与连线示例
#let fig-sna = canvas({
  import draw: *
  let content = ct
  let nodes = ((1.2, 3.4), (3.0, 4.1), (4.9, 3.5), (6.6, 2.6), (3.4, 2.2), (5.2, 1.4), (1.8, 1.3), (7.4, 1.0))
  let ties = ((0, 1), (1, 2), (2, 3), (0, 4), (1, 4), (4, 5), (2, 5), (5, 3), (0, 6), (4, 6), (5, 7), (3, 7))
  for (a, b) in ties {
    line(nodes.at(a), nodes.at(b), stroke: 0.7pt + luma(120))
  }
  for (i, p) in nodes.enumerate() {
    circle(p, radius: 0.32, fill: rgb("#dce6f1"), stroke: 0.8pt + rgb("#2f5597"))
    content(p, size: 7pt, weight: "bold", str(i + 1))
  }
  content((4.2, 0.15), size: 7pt, [节点 = 个体行动者；连线 = 行动者之间关系])
})

// 图 33.1 AHPRA 注册路径
#let fig33-reg = canvas({
  import draw: *
  let content = ct
  let col = luma(120)
  let bx(x, y, w, h, t, fill: rgb("#e8e8e8"), fs: 6.8pt) = {
    rect((x, y), (x + w, y + h), fill: fill, stroke: 0.5pt + luma(150))
    content((x + w / 2, y + h / 2), block(width: (w - 0.24) * 1cm, align(center, t)), size: fs)
  }
  let arr(a, b) = line(a, b, stroke: 0.9pt + col, mark: (end: (symbol: ">", fill: col, scale: 0.55)))
  let elbow(a, m, b) = line(a, m, b, stroke: 0.9pt + col, mark: (end: (symbol: ">", fill: col, scale: 0.55)))
  bx(0.2, 11.2, 4.6, 1.0, [完成澳大利亚四年制心理学学习])
  bx(5.2, 11.2, 7.0, 1.0, [在海外完成资格与培训])
  arr((2.5, 11.2), (2.5, 9.9))
  arr((8.7, 11.2), (8.7, 9.9))
  bx(0.2, 8.9, 4.6, 1.0, [选择一条培训路径并申请临时注册])
  bx(5.2, 8.9, 7.0, 1.0, [申请临时注册并接受海外资格评估])
  arr((7.0, 8.9), (7.0, 7.6))
  arr((10.6, 8.9), (10.6, 7.6))
  bx(5.2, 6.3, 3.6, 1.3, [资格评估等同于澳大利亚四或五年学习])
  bx(9.0, 6.3, 3.2, 1.3, [资格评估等同于六年学习])
  arr((7.0, 6.3), (7.0, 5.7))
  arr((10.6, 6.3), (10.6, 5.7))
  bx(5.2, 4.7, 3.6, 1.0, [通过适当路径完成进一步培训])
  bx(9.0, 4.7, 3.2, 1.0, [过渡项目], fill: rgb("#cfe5e3"))
  bx(0.2, 2.9, 4.2, 1.3, [高级学位路径\ 第五、六年硕士或\ 硕士/博士或博士], fill: rgb("#cfe0f0"))
  bx(5.0, 2.9, 3.6, 1.3, [5+1 路径\ 第五年学位加\ 一年实习], fill: rgb("#cfe0f0"))
  bx(9.0, 2.9, 3.2, 1.3, [4+2 路径\ 两年实习], fill: rgb("#cfe0f0"))
  arr((2.5, 8.9), (2.5, 4.2))
  arr((7.0, 4.7), (7.0, 4.2))
  arr((10.6, 4.7), (10.6, 4.2))
  bx(5.0, 1.65, 3.8, 0.8, [通过国家心理学考试], fill: rgb("#f3d6a4"))
  elbow((2.5, 2.9), (2.5, 2.05), (5.0, 2.05))
  arr((6.9, 2.9), (6.9, 2.45))
  elbow((10.6, 2.9), (10.6, 2.05), (8.8, 2.05))
  arr((6.9, 1.65), (6.9, 1.0))
  bx(4.6, 0.25, 6.2, 0.75, [申请一般注册], fill: rgb("#d7e3f4"))
})

// 图 33.2 AHPRA 领域认可路径
#let fig33-end = canvas({
  import draw: *
  let content = ct
  let col = luma(120)
  let bx(x, y, w, h, t, fill: rgb("#e8e8e8"), fs: 6.8pt) = {
    rect((x, y), (x + w, y + h), fill: fill, stroke: 0.5pt + luma(150))
    content((x + w / 2, y + h / 2), block(width: (w - 0.22) * 1cm, align(center, t)), size: fs)
  }
  let arr(a, b) = line(a, b, stroke: 0.9pt + col, mark: (end: (symbol: ">", fill: col, scale: 0.55)))
  bx(0.2, 11.1, 6.4, 0.9, [完成本科心理学资格并获心理学家临时注册])
  bx(7.6, 11.1, 4.6, 0.9, [已获心理学家一般注册])
  arr((3.4, 11.1), (3.4, 10.1))
  arr((9.9, 11.1), (9.9, 10.1))
  bx(0.2, 9.3, 6.4, 0.8, [选择路径 1–3], fill: rgb("#e0ecf8"))
  bx(7.6, 9.3, 4.6, 0.8, [选择路径 1–4], fill: rgb("#e0ecf8"))
  arr((3.4, 9.3), (3.4, 8.4))
  bx(0.2, 7.4, 6.4, 1.0, [完成获认可领域批准的研究生资格])
  bx(0.2, 5.2, 1.55, 1.9, [路径 1\ 硕士\ 第五、六年\ 认可学位], fill: rgb("#cfe0f0"))
  bx(1.9, 5.2, 1.55, 1.9, [路径 2\ 硕士/博士\ 第五、六年\ 认可学位], fill: rgb("#cfe0f0"))
  bx(3.6, 5.2, 1.55, 1.9, [路径 3\ 博士\ 第五至七年\ 认可学位], fill: rgb("#cfe0f0"))
  bx(7.6, 5.2, 4.6, 1.9, [路径 4\ 衔接资格\ 第六年认可学位\ （包括衔接第二领域认可）], fill: rgb("#d7ecd8"))
  arr((1.0, 7.4), (1.0, 7.1))
  arr((2.6, 7.4), (2.6, 7.1))
  arr((4.4, 7.4), (4.4, 7.1))
  arr((9.9, 9.3), (9.9, 7.1))
  arr((1.0, 5.2), (1.0, 4.1))
  arr((2.6, 5.2), (2.6, 4.1))
  arr((4.4, 5.2), (4.4, 4.1))
  arr((9.9, 5.2), (9.9, 4.1))
  bx(0.2, 3.3, 7.0, 0.8, [获得一般注册（若尚未获得）并批准开始注册员项目])
  bx(7.6, 3.3, 4.6, 0.8, [获得一般注册（若尚未获得）并批准])
  arr((1.0, 3.3), (1.0, 2.8))
  arr((2.6, 3.3), (2.6, 2.8))
  arr((4.4, 3.3), (4.4, 2.8))
  arr((9.9, 3.3), (9.9, 2.8))
  bx(0.2, 1.6, 1.55, 1.2, [路径 1\ 3000 小时\ 注册员项目], fill: rgb("#e4ecf2"))
  bx(1.9, 1.6, 1.55, 1.2, [路径 2\ 2250 小时\ 注册员项目], fill: rgb("#e4ecf2"))
  bx(3.6, 1.6, 1.55, 1.2, [路径 3\ 1500 小时\ 注册员项目], fill: rgb("#e4ecf2"))
  bx(7.6, 1.6, 4.6, 1.2, [路径 4\ 3000 小时注册员项目\ （第二领域认可为 2250 小时）], fill: rgb("#e4ecf2"))
  arr((1.0, 1.6), (1.0, 0.85))
  arr((2.6, 1.6), (2.6, 0.85))
  arr((4.4, 1.6), (4.4, 0.85))
  arr((9.9, 1.6), (9.9, 0.85))
  bx(0.2, 0.1, 12.2, 0.75, [获得一般注册的领域执业余认可], fill: rgb("#d7e3f4"))
})
