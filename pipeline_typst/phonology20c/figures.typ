// 《二十世纪音系学》（第二版，修订扩充版）插图
// 照片为原书档案照片的紧边界裁切；音系学示意图（图 5.5、5.6、7.5、16.1）用 CeTZ 重绘并中文化。
#import "@preview/cetz:0.5.0": canvas, draw
#import "figdata.typ": fig-data

#let ink = rgb("#1a1a1a")
#let gray = luma(128)
#let lightgray = luma(214)
#let chartblue = rgb("#0d99e6")

// ---------------------------------------------------------------------------
// 图 5.5：霍皮语中 păs / pas / pās 三个音节结构对比（音节树）
// ---------------------------------------------------------------------------
#let fig-5-5() = canvas({
  import draw: *
  let seg(y) = y  // 仅用于语义标注
  // 第一棵树：păs（短元音 + s 同属韵核，两拍/两段）
  content((1.55, 4.15), text(size: 12pt, {$sigma$}))
  content((0.55, 3.00), text(size: 9.5pt, {[起首]}))
  content((2.42, 3.00), text(size: 9.5pt, {[韵核]}))
  line((1.50, 4.00), (0.68, 3.18), stroke: 0.6pt + ink)
  line((1.60, 4.00), (2.28, 3.18), stroke: 0.6pt + ink)
  content((0.55, 1.55), text(size: 10.5pt, {"p"}))
  content((1.98, 1.55), text(size: 10.5pt, {"a"}))
  content((2.72, 1.55), text(size: 10.5pt, {"s"}))
  line((0.55, 2.82), (0.55, 1.78), stroke: 0.6pt + ink)
  line((2.42, 2.82), (2.08, 1.78), stroke: 0.6pt + ink)
  line((2.42, 2.82), (2.66, 1.78), stroke: 0.6pt + ink)

  // 第二棵树：pas（起首、韵核、韵尾三分，单拍元音）
  content((5.55, 4.15), text(size: 12pt, {$sigma$}))
  content((4.30, 3.00), text(size: 9.5pt, {[起首]}))
  content((5.55, 3.00), text(size: 9.5pt, {[韵核]}))
  content((6.85, 3.00), text(size: 9.5pt, {[韵尾]}))
  line((5.50, 4.00), (4.48, 3.18), stroke: 0.6pt + ink)
  line((5.55, 4.00), (5.55, 3.18), stroke: 0.6pt + ink)
  line((5.62, 4.00), (6.64, 3.18), stroke: 0.6pt + ink)
  content((4.30, 1.55), text(size: 10.5pt, {"p"}))
  content((5.55, 1.55), text(size: 10.5pt, {"a"}))
  content((6.85, 1.55), text(size: 10.5pt, {"s"}))
  line((4.30, 2.82), (4.30, 1.78), stroke: 0.6pt + ink)
  line((5.55, 2.82), (5.55, 1.78), stroke: 0.6pt + ink)
  line((6.85, 2.82), (6.85, 1.78), stroke: 0.6pt + ink)

  // 第三棵树：pās（韵核分岔为两个拍位 a a，韵尾 s）
  content((9.95, 4.15), text(size: 12pt, {$sigma$}))
  content((8.15, 3.00), text(size: 9.5pt, {[起首]}))
  content((9.85, 3.00), text(size: 9.5pt, {[韵核]}))
  content((11.60, 3.00), text(size: 9.5pt, {[韵尾]}))
  line((9.88, 4.00), (8.38, 3.18), stroke: 0.6pt + ink)
  line((9.95, 4.00), (9.88, 3.18), stroke: 0.6pt + ink)
  line((10.02, 4.00), (11.38, 3.18), stroke: 0.6pt + ink)
  content((8.15, 1.55), text(size: 10.5pt, {"p"}))
  content((9.15, 1.55), text(size: 10.5pt, {"a"}))
  content((10.35, 1.55), text(size: 10.5pt, {"a"}))
  content((11.60, 1.55), text(size: 10.5pt, {"s"}))
  line((8.15, 2.82), (8.15, 1.78), stroke: 0.6pt + ink)
  line((9.85, 2.82), (9.28, 1.78), stroke: 0.6pt + ink)
  line((9.85, 2.82), (10.22, 1.78), stroke: 0.6pt + ink)
  line((11.60, 2.82), (11.60, 1.78), stroke: 0.6pt + ink)
})

// ---------------------------------------------------------------------------
// 图 5.6：用原音位描写俄语浊化同化（三行对齐表）
// ---------------------------------------------------------------------------
#let fig-5-6() = block(width: 92%, {
  set par(first-line-indent: 0pt, leading: 0.72em)
  set text(size: 9.4pt)
  grid(
    columns: (auto,) + (1fr,) * 6,
    column-gutter: 0.35em,
    row-gutter: 0.55em,
    align: (right + horizon, center + horizon, center + horizon, center + horizon,
            center + horizon, center + horizon, center + horizon),
    [词汇形式], "{t+l}", "{t+b}", "{d+l}", "{d+b}", "{č+l}", "{č+b}",
    [音位形式], "/t+l/", "/T+b/", "/d+l/", "/T+b/", "/č+l/", "/č+b/",
    [语音形式], "[t+l]", "[d+b]", "[d+l]", "[d+b]", "[č+l]", "[ǰ+b]",
  )
})

// ---------------------------------------------------------------------------
// 图 7.5：叶尔姆斯列夫语符学描写的组成成分（德语 Bund）
// 形式（Form）：理想记法 → 实际化记法；实体（Substance）：音位素 → 语音实现
// ---------------------------------------------------------------------------
#let fig-7-5() = canvas({
  import draw: *
  let mid = 5.0
  content((5.0, 5.05), text(size: 10pt, {[理想记法]}))
  content((5.0, 3.55), text(size: 10pt, {[实际化记法]}))
  content((5.0, 1.85), text(size: 10pt, {[音位素]}))
  // 向下的规则作用箭头
  line((5.0, 4.72), (5.0, 3.88), stroke: 0.6pt + ink, mark: (end: (symbol: ">", fill: ink, scale: 0.55)))
  line((5.0, 3.22), (5.0, 2.18), stroke: 0.6pt + ink, mark: (end: (symbol: ">", fill: ink, scale: 0.55)))
  // 左侧规则名称
  content((1.55, 4.30), text(size: 9.6pt, {[中和规则]}))
  content((1.55, 2.70), text(size: 9.6pt, {[体现规则]}))
  // 形式层的右花括号（跨理想记法与实示记法）
  content((6.95, 4.30), text(size: 46pt, {"}"}))
  content((8.15, 4.30), text(size: 9.8pt, {[（形式）]}))
  content((10.25, 5.05), text(size: 9.8pt, {"‘bund’"}))
  content((10.25, 3.55), text(size: 9.8pt, {"‘bund/t’"}))
  // 实体层的右花括号（音位素与语音形式）
  content((6.95, 1.90), text(size: 24pt, {"}"}))
  content((8.15, 1.90), text(size: 9.8pt, {[（实体）]}))
  content((10.25, 1.85), text(size: 10pt, {"[bʊnt]"}))
})

// ---------------------------------------------------------------------------
// 图 16.1：美国语言学会（LSA）会员人数 1925–1990（面积折线图）
// 依据原书正文给出的 1951=839、1960=1768、1971=4723、1990=4788 与图中走势重绘
// ---------------------------------------------------------------------------
#let fig-16-1() = canvas({
  import draw: *
  let x0 = 1.05
  let y0 = 0.72
  let W = 10.2
  let H = 4.15
  let maxy = 5000.0
  let X(year) = x0 + (year - 1925) / 65 * W
  let Y(v) = y0 + v / maxy * H
  // 水平网格线与纵轴刻度
  for v in (0, 1250, 2500, 3750, 5000) {
    line((x0, Y(v)), (x0 + W, Y(v)), stroke: (paint: lightgray, thickness: 0.45pt))
    content((x0 - 0.32, Y(v)), text(size: 8.2pt, {align(right, str(v))}))
  }
  // 横轴年份刻度（每 5 年）
  for yr in range(0, 14).map(i => 1925 + i * 5) {
    line((X(yr), y0), (X(yr), y0 - 0.08), stroke: 0.45pt + ink)
    content((X(yr), y0 - 0.33), text(size: 7.6pt, {str(yr)}))
  }
  // 会员人数折线（按原图走势与正文数据点插值）
  let data = (
    (1925, 301), (1927, 360), (1930, 405), (1933, 395), (1935, 420),
    (1938, 440), (1940, 485), (1942, 470), (1945, 565), (1948, 690),
    (1950, 780), (1951, 839), (1953, 930), (1955, 1120), (1957, 1310),
    (1959, 1580), (1960, 1768), (1962, 2120), (1964, 2720), (1966, 3420),
    (1968, 4050), (1970, 4380), (1971, 4723), (1972, 4580), (1973, 4380),
    (1974, 4300), (1976, 4180), (1978, 4420), (1980, 4260), (1982, 4360),
    (1985, 4310), (1987, 4460), (1989, 4650), (1990, 4788),
  )
  let pts = data.map(((yr, v)) => (X(yr), Y(v)))
  // 面积填充（沿横轴 y0 闭合）
  line(..pts, (X(1990), y0), (X(1925), y0), fill: chartblue, stroke: none, close: true)
  // 折线轮廓
  line(..pts, stroke: 0.6pt + chartblue)
})

// ---------------------------------------------------------------------------
// 统一插图宏：按编号取照片或重绘示意图
// ---------------------------------------------------------------------------
#let figbody(num) = {
  if num == "5.5" { fig-5-5() }
  else if num == "5.6" { fig-5-6() }
  else if num == "7.5" { fig-7-5() }
  else if num == "16.1" { fig-16-1() }
  else {
    let d = fig-data.at(num)
    image("figures/" + d.file, width: d.width)
  }
}
