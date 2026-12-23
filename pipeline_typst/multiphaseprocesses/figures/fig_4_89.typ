// =====================================================================
// 图 4.89 —— 不同静置时刻的界面/乳化现象与时间轴（含 4 幅样品照片）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_89.png（976×191 px）
//
// 内容：横轴为时间 Time [h]（左侧 0.2、0.4 为短时间刻度，右侧 0~180）；
//       四个时刻的比色皿/样品照片以引线对应到时间轴上的采样点；
//       早期（≈0.3 h）用红色菱形 + 黑色菱形标记，0.4 h 处红三角与黑方块标注。
// 照片以灰黄渐变矩形 + 白色界面线的矢量方式模拟。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 976
#let H = 191
#let u = 19 / W
#set page(width: 19cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1A1A1A")
#let c-red = rgb("#ED1C24")
#let c-gray = rgb("#7A7A7A")

#let ast = stroke(paint: c-ink, thickness: 1.0pt)
#let thin = stroke(paint: c-ink, thickness: 0.8pt)

// 样品照片（矢量模拟）：`x0..x1` 宽，`y0..y1` 高
#let thumb(x0, y0, x1, y1) = {
  // 外框
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#8F7B36"), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  // 内部液体渐变（多层横带：上亮黄褐 → 下深褐）
  let n = 7
  for i in range(n) {
    let ya = y0 + 2 + i * (y1 - y0 - 4) / n
    let yb = y0 + 2 + (i + 1) * (y1 - y0 - 4) / n
    let t = i / (n - 1)
    let col = rgb(
      int(190 - t * 95),
      int(168 - t * 85),
      int(78 - t * 40),
    )
    draw.rect(P(x0 + 8, ya), P(x1 - 8, yb), fill: col, stroke: none)
  }
  // 两侧暗边与高光
  draw.rect(P(x0 + 1, y0 + 1), P(x0 + 7, y1 - 1), fill: rgb("#4A3F1E"), stroke: none)
  draw.rect(P(x1 - 7, y0 + 1), P(x1 - 1, y1 - 1), fill: rgb("#3E3418"), stroke: none)
  draw.line(P(x0 + 13, y0 + 4), P(x0 + 13, y1 - 4), stroke: stroke(paint: rgb("#D8C57A"), thickness: 1.2pt))
  // 白色界面亮线
  let ym = y0 + (y1 - y0) * 0.62
  draw.line(P(x0 + 16, ym), P(x1 - 12, ym), stroke: stroke(paint: rgb("#F4F2E4"), thickness: 2.2pt))
  // 顶部暗条
  draw.line(P(x0 + 1, y0 + 2), P(x1 - 1, y0 + 2), stroke: stroke(paint: rgb("#2E2812"), thickness: 1.6pt))
}

// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  // 横轴（y = 79），从 x=14 到 967
  draw.line(P(14, 79), P(967, 79), stroke: ast)
  // 左端纵轴（x = 54，自顶至横轴）
  draw.line(P(54, 0), P(54, 86), stroke: ast)
  draw.content(P(18, 83), text(size: 12pt)[0], anchor: "center")

  // 横轴刻度与数字（按原图位置；原图前两标签写作 02、04）
  let xt = (
    (54, "02"), (154, "04"), (261, "0"), (348, "60"), (450, "80"),
    (544, "100"), (643, "120"), (744, "140"), (845, "160"), (945, "180"),
  )
  for (x, lab) in xt {
    draw.line(P(x, 79), P(x, 86), stroke: thin)
    draw.content(P(x, 104), text(size: 12pt)[#lab], anchor: "center")
  }
  // 两条早期刻度之间的等距短刻度（原图刻度间隔 100 px）
  for x in (254, 354, 454, 554, 654, 754, 854, 954) {
    draw.line(P(x, 79), P(x, 86), stroke: thin)
  }
  draw.content(P(507, 164), text(size: 13pt)[Time [h]], anchor: "center")

  // 灰色虚线竖向参考线（对应早期观察时刻）
  let dashv(x, y0, y1) = {
    let y = y0
    while y < y1 {
      draw.line(P(x, y), P(x, calc.min(y + 6, y1)), stroke: stroke(paint: rgb("#9A9A9A"), thickness: 0.8pt))
      y += 10
    }
  }
  dashv(150, 0, 79)
  dashv(270, 0, 79)
  dashv(591, 0, 79)
  dashv(683, 0, 79)
  dashv(819, 0, 79)
  dashv(918, 0, 79)

  // ---------- 四幅样品照片 ----------
  thumb(304, 8, 416, 57)
  thumb(441, 8, 555, 57)
  thumb(635, 8, 748, 57)
  thumb(771, 8, 884, 57)

  // ---------- 照片引线与采样点 ----------
  let lead(x0, y0, x1, y1) = {
    draw.line(P(x0, y0), P(x1, y1), stroke: thin)
    draw.circle(P(x1, y1), radius: 3.0 * u, fill: rgb("#9A9A9A"), stroke: none)
  }
  lead(304, 57, 160, 79)
  lead(441, 57, 450, 79)
  lead(635, 57, 745, 79)
  lead(771, 57, 850, 79)
  lead(860, 57, 900, 79)

  // ---------- 早期时刻标记 ----------
  // 红色大菱形 + 黑色小菱形（≈0.3 h）
  draw.line(
    P(112, 68), P(123, 79), P(112, 90), P(101, 79),
    close: true, fill: c-red, stroke: none,
  )
  draw.line(
    P(112, 75), P(117, 79), P(112, 83), P(107, 79),
    close: true, fill: c-ink, stroke: none,
  )
  // 0.4 h 处：黑色方块在上、红色倒三角在下
  draw.line(
    P(146, 22), P(168, 22), P(157, 36),
    close: true, fill: c-red, stroke: none,
  )
  draw.rect(P(151, 13), P(162, 22), fill: c-ink, stroke: none)
  // 上方短竖线
  draw.line(P(151, 0), P(151, 11), stroke: thin)
})
