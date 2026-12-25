// =====================================================================
// 图 18.1 —— 多准则可持续性评估软件界面截图（CeTZ 手工重绘）
// 原图：figures/fig18.1.png（1382×778 px）
// 界面含：条形图结果、归一化散点、权重稳定性图、数值表、权重面板与报告。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 778
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.6pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 界面配色
#let c-win = rgb("#f0f0f0")
#let c-bar = rgb("#d6d6d6")
#let c-border = rgb("#b8b8b8")
#let c-field = rgb("#fafafa")
#let c-blue = rgb("#2f5d99")

// 子窗口：灰色标题栏 + 白色内容区 + 右上角关闭按钮
#let win(x0, y0, x1, y1, title) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + c-border)
  draw.rect(P(x0, y0), P(x1, y0 + 15), fill: c-bar, stroke: 0.6pt + c-border)
  draw.content(P((x0 + x1) / 2, y0 + 7.5), text(size: 3.6pt, weight: "bold", title), anchor: "center")
  // 右上角小按钮
  for k in range(2) {
    draw.rect(P(x1 - 24 + k * 10, y0 + 4), P(x1 - 16 + k * 10, y0 + 11), fill: white, stroke: 0.5pt + c-border)
  }
}

// 小按钮 / 输入框
#let field(x0, y0, x1, y1, body) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: c-field, stroke: 0.6pt + c-border, radius: 2 * u * 1cm)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 3.4pt, body), anchor: "center")
}

// 报告中的编号条目
#let rep(n, id, rating, pct, y) = {
  draw.content(P(997, y), text(size: 3.6pt)[#n. #id], anchor: "west")
  draw.content(P(1018, y + 11), text(size: 3.5pt)[评分：#rating - (#pct%)], anchor: "west")
}

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 顶部菜单栏与左侧工具栏 ----------------
  draw.rect(P(0, 0), P(1382, 22), fill: c-win, stroke: 0.6pt + c-border)
  draw.content(P(6, 11), text(size: 3.8pt)[文件   编辑   分析   插件   选项   窗口   帮助], anchor: "west")
  draw.rect(P(0, 22), P(32, 400), fill: c-win, stroke: 0.6pt + c-border)
  for k in range(9) {
    draw.rect(P(6, 32 + 40 * k), P(26, 52 + 40 * k), fill: rgb("#dcdcdc"), stroke: 0.5pt + c-border, radius: 3 * u * 1cm)
  }

  // ================= 左上：Bar chart of results =================
  win(35, 35, 477, 406, [结果条形图])
  // 坐标与网格
  let y0b = 68
  let yzb = 204
  let y1b = 340
  for k in range(11) {
    let v = 1.0 - 0.2 * k
    let yy = yzb - v * 136
    draw.line(P(83, yy), P(452, yy), stroke: (paint: rgb("#bbbbbb"), thickness: 0.4pt, dash: "dotted"))
    let lab = if calc.abs(v) < 0.01 { "0" } else if v < 0 { "−" + str(calc.round(calc.abs(v) * 10) / 10) } else { str(calc.round(v * 10) / 10) }
    draw.content(P(78, yy), text(size: 3.4pt, lab), anchor: "east")
  }
  draw.line(P(83, 58), P(83, 345), stroke: 0.7pt)
  draw.line(P(83, yzb), P(455, yzb), stroke: 0.7pt)
  // 49 根递减柱（评分）
  let bars = range(49).map(i => 0.92 - i * 0.0385)
  for i in range(49) {
    let cx = 90 + 7.35 * i
    let v = bars.at(i)
    let yv = yzb - v * 136
    draw.rect(P(cx - 2.8, calc.min(yv, yzb)), P(cx + 2.8, calc.max(yv, yzb)), fill: rgb("#4d4d4d"), stroke: none)
  }
  draw.content(P(53, 205), text(size: 3.9pt, rotate(-90deg, reflow: true)[数值]), anchor: "center")
  draw.content(P(250, 368), text(size: 3.9pt)[方案], anchor: "center")
  // 底部稀疏方案编号
  for (xx, lab) in ((136, "9"), (250, "7"), (285, "6"), (306, "3"), (344, "2"), (371, "5"), (389, "4"), (414, "1"), (434, "8")) {
    draw.content(P(xx, 352), text(size: 3.1pt, lab), anchor: "center")
  }
  field(42, 374, 82, 390, [])
  field(430, 374, 462, 390, [])

  // ================= 中上：Normalization =================
  win(492, 35, 930, 406, [归一化])
  // 坐标轴
  draw.line(P(535, 60), P(535, 230), stroke: 0.7pt)
  draw.line(P(535, 230), P(920, 230), stroke: 0.7pt)
  for k in range(11) {
    let v = 1.0 - 0.1 * k
    let yy = 60 + k * 17
    draw.line(P(535, yy), P(920, yy), stroke: (paint: rgb("#cccccc"), thickness: 0.35pt, dash: "dotted"))
    let lab = if k == 10 { "0,0" } else if k == 0 { "1,0" } else { "0," + str(10 - k) }
    draw.content(P(530, yy), text(size: 3.2pt, lab), anchor: "east")
  }
  for k in range(0, 48, step: 4) {
    let xx = 538 + k * 8.15
    draw.content(P(xx, 238), text(size: 3.2pt, str(k)), anchor: "center")
  }
  draw.content(P(512, 145), text(size: 3.8pt, rotate(-90deg, reflow: true)[归一化值]), anchor: "center")
  draw.content(P(745, 252), text(size: 3.8pt)[数值 [Δ, Δ/kWh]], anchor: "center")
  // 对角虚线趋势与散点
  draw.line(P(540, 62), P(916, 228), stroke: (paint: rgb("#888888"), thickness: 0.8pt, dash: "dotted"))
  for i in range(0, 47, step: 2) {
    let xx = 538 + i * 8.15
    let yy = 60 + (i / 46) * 165 + calc.sin(i * 1.7) * 2
    let g = int(calc.round(154 - 69 * i / 46))
    let shade = rgb(g, g, g)
    draw.circle(P(xx, yy), radius: (2.4 + 0.06 * i) * u * 1cm, fill: shade, stroke: none)
  }
  draw.circle(P(545, 68), radius: 6.5 * u * 1cm, fill: rgb("#555555"), stroke: none)
  // 方案图例（小方块 + 编号，3 行）
  for i in range(49) {
    let row = calc.floor(i / 18)
    let col = calc.rem(i, 18)
    let xx = 500 + col * 23.5
    let yy = 268 + row * 14
    draw.rect(P(xx, yy - 3), P(xx + 5, yy + 3), fill: rgb("#777777"), stroke: none)
    draw.content(P(xx + 8, yy), text(size: 3.1pt, str(i + 1)), anchor: "west")
  }
  // 控件行
  draw.content(P(492, 322), text(size: 3.4pt)[成本], anchor: "west")
  field(516, 315, 590, 329, [Costs     ▾])
  draw.content(P(598, 322), text(size: 3.4pt)[使用], anchor: "west")
  field(745, 315, 858, 329, [线性自动          ▾])
  draw.rect(P(500, 337), P(922, 398), fill: none, stroke: 0.6pt + c-border)
  draw.content(P(506, 344), text(size: 3.4pt)[参数], anchor: "west")
  draw.content(P(820, 350), text(size: 3.4pt)[统一归一化], anchor: "west")
  draw.rect(P(812, 346), P(818, 352), fill: white, stroke: 0.6pt + c-border)
  field(505, 380, 545, 394, [])
  field(552, 380, 592, 394, [])

  // ================= 左下：Stability for weights =================
  win(35, 412, 477, 762, [权重稳定性])
  draw.line(P(88, 432), P(88, 625), stroke: 0.7pt)
  draw.line(P(88, 625), P(460, 625), stroke: 0.7pt)
  for k in range(11) {
    let v = 1.0 - 0.2 * k
    let yy = 525 - v * 90
    let lab = if k == 0 { "1,0" } else if k == 10 { "−1,0" } else if v < 0 { "−0," + str(k) } else { "0," + str(k) }
    draw.content(P(84, yy), text(size: 3.2pt, lab), anchor: "east")
  }
  draw.content(P(54, 530), text(size: 3.9pt, rotate(-90deg, reflow: true)[价值]), anchor: "center")
  // 49 条不同斜率的灰色稳定性曲线
  for k in range(49) {
    let gg = int(calc.round(138 + 62 * calc.rem(k * 37, 100) / 100))
    let shade = rgb(gg, gg, gg)
    let pts = range(0, 24).map(j => {
      let xx = 88 + j * (372 / 23)
      let base = 525 + (k - 24) * 1.45
      let amp = 8 + calc.rem(k * 13, 30)
      let yy = base + amp * calc.sin(j / 23 * 3.0 + k * 0.9) + (j - 11.5) * (calc.rem(k * 7, 21) - 10) * 0.7
      P(xx, calc.max(436, calc.min(622, yy)))
    })
    draw.catmull(..pts, fill: none, stroke: 0.55pt + shade)
  }
  draw.line(P(212, 432), P(212, 625), stroke: 0.7pt + rgb("#444444"))
  draw.content(P(165, 520), text(size: 3.1pt)[当前重要性], anchor: "center")
  // 横轴刻度（两行）
  let xlabs1 = ("0", "1", "2", "3", "0,1", "0,31", "0,376", "0,5", "0,429", "0,4", "0,7", "0,614", "0,8", "0,6", "0,9", "0,5", "10", "0,4")
  for (j, t) in xlabs1.enumerate() {
    draw.content(P(88 + j * 21.5, 632), text(size: 2.9pt, t), anchor: "center")
  }
  // 编号图例（4 行）
  for k in range(49) {
    let row = calc.floor(k / 17)
    let col = calc.rem(k, 17)
    let xx = 48 + col * 24
    let yy = 648 + row * 14
    draw.line(P(xx, yy), P(xx + 9, yy), stroke: 0.8pt + rgb("#666666"))
    draw.content(P(xx + 12, yy), text(size: 3.1pt, str(k + 1)), anchor: "west")
  }
  draw.content(P(42, 732), text(size: 3.4pt)[分析准则], anchor: "west")
  field(132, 723, 228, 738, [成本    ▾])
  field(42, 742, 80, 756, [])
  field(430, 742, 462, 756, [])

  // ================= 中部：Values 表 =================
  win(492, 412, 930, 545, [数值])
  // 表头
  draw.line(P(492, 448), P(930, 448), stroke: 0.6pt + c-border)
  draw.line(P(492, 468), P(930, 468), stroke: 0.6pt + c-border)
  draw.content(P(496, 434), text(size: 3.4pt, weight: "bold")[组/准则], anchor: "west")
  draw.content(P(620, 434), text(size: 3.4pt, weight: "bold")[权重], anchor: "west")
  draw.content(P(662, 434), text(size: 3.4pt, weight: "bold")[单位], anchor: "west")
  draw.rect(P(740, 430), P(760, 442), fill: rgb("#666666"), stroke: none)
  draw.content(P(750, 436), text(size: 3.2pt, fill: white)[1], anchor: "center")
  draw.rect(P(816, 430), P(836, 442), fill: rgb("#666666"), stroke: none)
  draw.content(P(826, 436), text(size: 3.2pt, fill: white)[2], anchor: "center")
  // 行内容
  draw.content(P(496, 457), text(size: 3.4pt)[▾ 可持续性评估], anchor: "west")
  let rows = (
    (476, [成本], "0.333", "[Δ,~kWh]", "39.45225", "20.06201", "15"),
    (491, [关键性], "0.333", "[SREU/kWh]", "2.76721", "0.85971", "0"),
    (506, [碳足迹], "0.333", "[kg CO2eq./kWh]", "72.18903", "27.38955", "16"),
  )
  for (yy, name, w, unit, v1, v2, v3) in rows {
    draw.rect(P(500, yy - 3), P(505, yy + 3), fill: rgb("#777777"), stroke: none)
    draw.content(P(510, yy), text(size: 3.3pt, name), anchor: "west")
    draw.content(P(622, yy), text(size: 3.3pt, w), anchor: "west")
    draw.content(P(662, yy), text(size: 3.3pt, unit), anchor: "west")
    draw.content(P(752, yy), text(size: 3.3pt, v1), anchor: "west")
    draw.content(P(828, yy), text(size: 3.3pt, v2), anchor: "west")
    draw.content(P(900, yy), text(size: 3.3pt, v3), anchor: "west")
  }

  // ================= 中下：Weights =================
  win(492, 548, 930, 762, [权重])
  draw.rect(P(498, 566), P(500, 578), fill: rgb("#555555"), stroke: none)
  draw.content(P(503, 572), text(size: 3.4pt)[[0] 可持续性评估], anchor: "west")
  // 复选框与名称
  for (xx, lab) in ((500, "Costs"), (548, "Criticality"), (608, "Carbon Footprint")) {
    draw.rect(P(xx, 592), P(xx + 6, 598), fill: rgb("#555555"), stroke: none)
    draw.content(P(xx + 9, 595), text(size: 3.4pt, lab), anchor: "west")
  }
  // 三条竖向滑块
  for (k, xx) in (518, 563, 608).enumerate() {
    draw.line(P(xx, 612), P(xx, 688), stroke: 0.7pt + rgb("#888888"))
    draw.circle(P(xx, 650), radius: 5 * u * 1cm, fill: rgb("#9a9a9a"), stroke: 0.6pt + rgb("#666666"))
    draw.content(P(xx - 4, 694), text(size: 3.1pt)[3.333], anchor: "west")
    draw.content(P(xx - 4, 705), text(size: 3.1pt)[33.3%], anchor: "west")
    draw.content(P(xx - 4, 716), text(size: 3.1pt)[0.333], anchor: "west")
    field(xx - 12, 735, xx + 12, 750, [])
  }
  field(40, 735, 100, 750, [])

  // ================= 右侧：Report =================
  win(942, 35, 1378, 762, [报告])
  // 滚动条
  draw.rect(P(1368, 52), P(1375, 748), fill: rgb("#e6e6e6"), stroke: 0.5pt + c-border)
  draw.rect(P(1368, 52), P(1375, 110), fill: rgb("#b0b0b0"), stroke: none)

  // 报告标题
  draw.content(P(1155, 72), text(size: 5.9pt, weight: "bold")[可持续性评估], anchor: "center")
  draw.content(P(1155, 88), text(size: 5.9pt, weight: "bold")[分析报告], anchor: "center")

  // Summary
  draw.content(P(970, 156), text(size: 4.1pt, weight: "bold")[Summary], anchor: "west")
  let sum-lines = (
    "方案 49 最佳，但优势并不明显。",
    "各方案之间差异较大。",
    "没有单一准则主导结果。",
    "所有准则都对结果有贡献。",
  )
  for (k, line) in sum-lines.enumerate() {
    draw.content(P(970, 172 + 11 * k), text(size: 3.6pt, line), anchor: "west")
  }
  draw.content(P(970, 219), text(size: 3.6pt)[未推荐特定方案。], anchor: "west")

  // Overview
  draw.content(P(970, 274), text(size: 4.1pt, weight: "bold")[概览], anchor: "west")
  draw.content(P(970, 292), text(size: 3.6pt)[本报告评估任务], anchor: "west")
  draw.content(P(970, 304), text(size: 3.6pt, weight: "bold")[分析报告], anchor: "west")
  draw.content(P(970, 324), text(size: 3.6pt)[该任务共提出 49 个备选方案。], anchor: "west")

  // 排名列表
  let items = (
    (1, 49, "0.921690", "(100.0%)"),
    (2, 46, "0.818842", "(88.8%)"),
    (3, 45, "0.757911", "(82.2%)"),
    (4, 47, "0.713412", "(77.4%)"),
    (5, 44, "0.710067", "(77.0%)"),
    (6, 43, "0.647785", "(70.3%)"),
    (7, 15, "0.638680", "(69.3%)"),
    (8, 39, "0.593379", "(64.4%)"),
    (9, 36, "0.492871", "(53.5%)"),
    (10, 38, "0.473045", "(51.3%)"),
    (11, 37, "0.443597", "(48.1%)"),
    (12, 48, "", ""),
  )
  for (k, it) in items.enumerate() {
    let yy = 354 + k * 32
    draw.content(P(990, yy), text(size: 3.6pt)[#it.at(0).], anchor: "west")
    draw.content(P(1008, yy), text(size: 3.6pt, weight: "bold", str(it.at(1))), anchor: "west")
    if it.at(2) != "" {
      draw.content(P(1018, yy + 10), text(size: 3.4pt)[评分：#it.at(2) - #it.at(3)], anchor: "west")
    }
  }
  field(950, 742, 985, 756, [])
  field(992, 742, 1027, 756, [])
})
