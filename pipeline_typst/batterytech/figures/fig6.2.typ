// =====================================================================
// 图 6.2 —— 各类储能装置与适用应用领域对照表（CeTZ 手工重绘）
// 原图：figures/fig6.2.png（1382×1238 px）
// 15 列储能装置（按电化学/电气/机械/热分类）× 11 行应用领域，
// 圆点颜色表示适用性：绿色=适用，黄色=可能适用，红色=不适用。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 1238
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 网格列边界（原图像素）：x=4..338 为表头/行标签区，其后 15 个设备列
#let col-x = (4, 185, 338, 402, 466, 531, 596, 660, 724, 788, 853, 917, 987, 1057, 1122, 1186, 1250, 1378)
// 行边界：表头 4..234，11 个应用行 234..1120，空白带 1120..1154，图例 1154..1234
#let row-y = (4, 37, 71, 234, 334, 416, 494, 561, 644, 710, 792, 874, 940, 1040, 1120, 1154, 1234)

// 三种适用性颜色
#let c-g = rgb("#0a973c")
#let c-y = rgb("#f6bb23")
#let c-r = rgb("#d52b1f")
#let fill-of(c) = if c == "G" { c-g } else if c == "Y" { c-y } else { c-r }

// 设备列名（自左至右）
#let devices = (
  [NaS], [NaNiCl#sub[2]], [铅酸], [锂离子], [镍镉], [镍氢],
  [VRFB], [PSB], [ZnBr], [SCES], [SMES], [CAES], [PHS], [FES], [全热],
)

// 设备分类（列索引 0–14 对应的分组）
#let groups = (
  (0, 8, [电化学]),
  (9, 10, [电气]),
  (11, 13, [机械]),
  (14, 14, [热]),
)

// 每个应用行的颜色序列（15 列，自左至右）
#let rows = (
  ([移峰], "YRYGYYGGGRRGGRG"),
  ([出力平滑], "RRYGYYGGGRRGGYG"),
  ([削峰], "RRRYRRYYYRRYGRG"),
  ([能量套利], "RRRYRRRRRRRYGRG"),
  ([电压支撑], "GGGGGGYYYRRRRRY"),
  ([负荷平衡], "GGGYGGGYYRRYYRG"),
  ([旋转备用], "RRGRGGRRRRRGRYY"),
  ([黑启动], "GGGGGGGYYYYYYRY"),
  ([频率平衡], "GGGGGGGGGRRYYYR"),
  ([提升电能质量], "GGGGGGYYYGGRRRR"),
  ([供电可靠性], "GGGGYYYYYYYYRRR"),
)

// (分组名称, 起始行, 结束行) —— 行号对应 row-y 中 234 起的分段
#let group-labels = (
  ([可再生能源并网], 0, 1),
  ([大宗能源], 2, 3),
  ([辅助服务], 4, 8),
  ([能源管理], 9, 10),
)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 表格网格线（细黑线）
  for x in col-x {
    let y0 = if x == 185 or x == 185 { 71 } else { 4 }
    // 特殊处理：部分竖线只延伸到应用区底部
    let y0b = if x == 185 { 71 } else { 4 }
    let y1b = if x == 185 or x == 338 { 234 } else { 1234 }
    if x == 185 {
      draw.line(P(x, 71), P(x, 1154), stroke: 0.6pt + rgb("#555555"))
    } else if x == 338 {
      draw.line(P(x, 4), P(x, 1234), stroke: 0.6pt + rgb("#555555"))
    } else if x == 4 or x == 1378 {
      draw.line(P(x, 4), P(x, 1234), stroke: 0.6pt + rgb("#555555"))
    } else {
      draw.line(P(x, 4), P(x, 1234), stroke: 0.6pt + rgb("#555555"))
    }
  }
  // 水平网格线：全宽线
  for y in row-y {
    let x0 = if y == 4 or y == 1234 { 4 } else if y == 37 { 338 } else if y == 71 { 4 } else if y == 234 { 4 } else if y <= 1120 { 4 } else { 4 }
    draw.line(P(x0, y), P(1378, y), stroke: 0.6pt + rgb("#555555"))
  }
  // 组内分隔线：仅设备列区域（行边界 y=334..1120）
  for y in (334, 416, 494, 561, 644, 710, 792, 874, 940, 1040) {
    draw.line(P(338, y), P(1378, y), stroke: 0.6pt + rgb("#555555"))
  }

  // ---------------- 表头 ----------------
  // 顶部两行大类标题
  draw.content(P((338 + 1378) / 2, 20), text(size: 9.5pt)[储能设备], anchor: "center")
  for (c0, c1, name) in groups {
    let xa = col-x.at(c0 + 2)
    let xb = col-x.at(c1 + 3)
    draw.content(P((xa + xb) / 2, 54), text(size: 9.5pt, name), anchor: "center")
  }
  // 左侧标题
  draw.content(P((4 + 338) / 2, 150), text(size: 9.5pt)[应用领域], anchor: "center")
  // 竖排设备名称（自下而上）
  for d in range(15) {
    let cx = (col-x.at(d + 2) + col-x.at(d + 3)) / 2
    draw.content(P(cx, 152), text(size: 9pt, rotate(-90deg, reflow: true, devices.at(d))), anchor: "center")
  }

  // ---------------- 左侧分组与子行标签 ----------------
  for (name, r0, r1) in group-labels {
    let y0 = row-y.at(r0 + 3)
    let y1 = row-y.at(r1 + 4)
    draw.content(P((4 + 185) / 2, (y0 + y1) / 2), text(size: 9pt, name), anchor: "center")
  }
  for r in range(11) {
    let y0 = row-y.at(r + 3)
    let y1 = row-y.at(r + 4)
    draw.content(P((185 + 338) / 2, (y0 + y1) / 2), text(size: 9pt, rows.at(r).at(0)), anchor: "center")
  }

  // ---------------- 适用性圆点 ----------------
  let dots = (
    // 行 y 中心取自原图圆点测量值
    (289, "YRYGYYGGGRRGGRG"), (373, "RRYGYYGGGRRGGYG"), (451, "RRRYRRYYYRRYGRG"),
    (522, "RRRYRRRRRRRYGRG"), (604, "GGGGGGYYYRRRRRY"), (670, "GGGYGGGYYRRYYRG"),
    (750, "RRGRGGRRRRRGRYY"), (830, "GGGGGGGYYYYYYRY"), (906, "GGGGGGGGGRRYYYR"),
    (975, "GGGGGGYYYGGRRRR"), (1077, "GGGGYYYYYYYYRRR"),
  )
  for (cy, seq) in dots {
    for c in range(15) {
      let cx = (col-x.at(c + 2) + col-x.at(c + 3)) / 2
      let ch = seq.at(c)
      draw.circle(P(cx, cy), radius: 17 * u * 1cm, fill: fill-of(ch), stroke: none)
    }
  }

  // ---------------- 图例 ----------------
  let ly = 1177
  draw.content(P((4 + 338) / 2, (1154 + 1234) / 2), [], anchor: "center")
  draw.circle(P(372, ly), radius: 17 * u * 1cm, fill: c-g, stroke: none)
  draw.content(P(410, ly + 10), text(size: 9pt)[适用], anchor: "west")
  draw.circle(P(693, ly), radius: 17 * u * 1cm, fill: c-y, stroke: none)
  draw.content(P(731, ly + 10), text(size: 9pt)[可能适用], anchor: "west")
  draw.circle(P(1023, ly), radius: 17 * u * 1cm, fill: c-r, stroke: none)
  draw.content(P(1061, ly + 10), text(size: 9pt)[不适用], anchor: "west")
})
