// =====================================================================
// 表 7.1 —— 全球电池市场展望评估来源与范围（CeTZ 手工重绘）
// 原图：figures/tab7.1.png（1382×978 px）
// 行为 18 个研究来源；左侧 9 个地区列、右侧 17 个年份列。
// 灰色块 = 报告覆盖范围，黑色三角 = 报告发布年份。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 978
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 网格几何（原图像素）
#let gx0 = 334
#let reg-w = (685 - 334) / 9
#let yx0 = 685
#let yr-w = (1371 - 685) / 17
#let gy0 = 262
#let gy1 = 938
#let rh = (gy1 - gy0) / 18

// 18 个来源
#let sources = (
  [Agora], [Avicenne], [Benchmark Mineral], [Bloomberg], [CEA], [DoE],
  [Fraunhofer ISI], [FTI Consulting], [Goldman Sachs], [W. H. Green], [IEA],
  [McKinsey & Co.], [Melin], [METI], [PWC], [Roland Berger], [S&P GMI], [WEF & GBA],
)
// 地区覆盖（9 列：全球, 欧洲, 北美, 亚洲, 中国, 韩国, 日本, 印度, 其他地区）
#let reg-pat = (
  "#........", "#........", ".####....", ".##.#####", ".##.#....", "#........",
  "#........", "#........", "#........", "#...#....", "#........", ".##.#...#",
  "#........", "#........", ".##.#...#", "#........", ".##.###.#", ".##.#...#",
)
// 年份覆盖（17 列：2018–2030, 2035, 2040, 2045, 2050）
#let yr-pat = (
  "#############....", "#############....", "...##########....", "..############...",
  "..######.........", "#############....", "..##...#....###..", "..###########....",
  "..###########....", "#############....", "...##..#....#....", "..##...#....#....",
  "########.........", ".##.........#...#", "...###########...", ".#####.#..#.#....",
  "#########........", "#.##...#....#....",
)
// 发布年份三角形中心的横坐标（原图像素）
#let tri-x = (846, 885, 885, 885, 846, 807, 885, 846, 885, 756, 885, 846, 704, 885, 885, 885, 846, 756)
// 地区列标题
#let region-names = ([全球], [欧洲], [北美], [亚洲], [中国], [韩国], [日本], [印度], [其他地区])
// 年份列标题
#let years = ("2018", "2019", "2020", "2021", "2022", "2023", "2024", "2025", "2026", "2027", "2028", "2029", "2030", "2035", "2040", "2045", "2050")

// 绘制一行中连续的灰色区间
#let grey-runs(pat, y, x0, cw) = {
  let n = pat.len()
  let i = 0
  while i < n {
    if pat.at(i) == "#" {
      let j = i
      while j < n and pat.at(j) == "#" { j += 1 }
      draw.rect(P(x0 + cw * i, y), P(x0 + cw * j, y + rh), fill: rgb("#d9d9d9"), stroke: none)
      i = j
    } else {
      i += 1
    }
  }
}

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 表头文字
  draw.content(P(8, 32), text(size: 9.5pt, weight: "bold")[ID], anchor: "west")
  draw.content(P(50, 32), text(size: 9.5pt, weight: "bold")[来源], anchor: "west")
  draw.content(P(513, 68), text(size: 9.5pt, weight: "bold")[区域], anchor: "center")
  draw.content(P(915, 30), text(size: 9.5pt, weight: "bold")[范围], anchor: "center")
  draw.content(P(960, 68), text(size: 9.5pt, weight: "bold")[出版年份与预测期], anchor: "center")

  // 竖排地区列标题（自下向上）
  for c in range(9) {
    let cx = gx0 + reg-w * (c + 0.5)
    draw.content(P(cx, 170), text(size: 8pt, rotate(-90deg, reflow: true, region-names.at(c))), anchor: "center")
  }
  // 竖排年份列标题
  for c in range(17) {
    let cx = yx0 + yr-w * (c + 0.5)
    draw.content(P(cx, 195), text(size: 8pt, rotate(-90deg, reflow: true, years.at(c))), anchor: "center")
  }

  // 表头/网格线
  draw.line(P(0, 80), P(W, 80), stroke: 1.2pt + black)
  draw.line(P(334, 80), P(334, 938), stroke: 1pt + black)
  draw.line(P(685, 80), P(685, 938), stroke: 1pt + black)
  draw.line(P(1371, 80), P(1371, 938), stroke: 1pt + black)
  draw.line(P(0, 938), P(1378, 938), stroke: 1pt + black)

  // 各行内容
  for r in range(18) {
    let y = gy0 + rh * r
    let cy = y + rh / 2
    draw.content(P(8, cy), text(size: 8.5pt)[R.#(r + 1)], anchor: "west")
    draw.content(P(50, cy), text(size: 8.5pt, sources.at(r)), anchor: "west")
    // 灰色范围块
    grey-runs(reg-pat.at(r), y, gx0, reg-w)
    grey-runs(yr-pat.at(r), y, yx0, yr-w)
    // 发布年份三角标记
    let tx = tri-x.at(r)
    draw.line(P(tx - 10, cy - 8), P(tx - 10, cy + 8), P(tx + 9, cy), close: true, fill: black, stroke: none)
  }

  // 底部图例
  draw.content(P(330, 958), text(size: 9pt)[图例：], anchor: "west")
  draw.rect(P(462, 950), P(488, 970), fill: rgb("#d9d9d9"), stroke: none)
  draw.content(P(500, 958), text(size: 9pt)[报告覆盖范围], anchor: "west")
  draw.line(P(794, 951), P(794, 968), P(812, 960), close: true, fill: black, stroke: none)
  draw.content(P(825, 958), text(size: 9pt)[出版年份], anchor: "west")
})
