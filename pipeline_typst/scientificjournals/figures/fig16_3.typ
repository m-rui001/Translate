// 图 16.3：2013 年出版关键绩效指标（摘自出版总监 2013 年度致干事报告）。
// 整页扫描件重排：标题、正文、章节标题、堆叠面积图（Revenue/Costs/Surplus）与页底正文。
// 坐标沿用原图像素（1360 × 1552，左上原点、y 向下），便于逐点对照。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let H = W * 1552 / 1360
#let u = W / 1360
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

// 配色（自原图取样）
#let ink = rgb("#221f1f")
#let grey = rgb("#c0bfbf")
#let blue = rgb("#9595c9")
#let magenta = rgb("#993366")
#let yellow = rgb("#fbf9ce")
#let red = rgb("#ed1e24")

// 面积图数据：年份、收入（蓝）、成本（品红）、盈余（黄），单位百万英镑，
// 取自原图各年顶边像素（1 单位 = 87.42px，0 线 y=1119.5）。
#let data = (
  (2004, 2.14, 1.75, 0.38),
  (2005, 2.25, 1.83, 0.41),
  (2006, 2.53, 1.78, 0.74),
  (2007, 2.90, 2.05, 0.83),
  (2008, 3.62, 2.43, 1.18),
  (2009, 4.45, 2.90, 1.55),
  (2010, 4.21, 3.01, 1.19),
  (2011, 4.25, 2.85, 1.38),
  (2012, 5.00, 2.89, 2.11),
  (2013, 5.45, 2.90, 2.54),
)

// 百分比标注（盈余/收入）：文本、中心 x、基线上方 y 中心
#let pcts = (
  ("18%", 232, 1099), ("19%", 318, 1101), ("30%", 410, 1071), ("29%", 499, 1068),
  ("33%", 595, 1042), ("35%", 694, 1010), ("29%", 795, 1029), ("33%", 885, 1019),
  ("42%", 974, 957), ("46%", 1059, 918),
)

// 绘图区映射：x 轴 2004..2013 对应 x=211..1075；y 轴 0..6 对应 y=1119.5..594.9
#let X(yr) = 211 + (yr - 2004) * 96.0
#let Y(v) = 1119.5 - v * 87.42

// 生成面积多边形：顶边逐点连接，再沿 0 线闭合
#let area(series) = {
  let pts = ()
  for row in data { pts.push(P(X(row.at(0)), Y(row.at(series)))) }
  pts.push(P(X(2013), Y(0)))
  pts.push(P(X(2004), Y(0)))
  pts
}

// 正文行（逐行固定断行，保证与扫描页断行一致）
#let body-lines(lines) = box(width: 1295 * u * 1cm, {
  set text(font: ("Arial", "Noto Sans SC"), size: 8.7pt, fill: ink, lang: "en")
  set par(leading: 3.1pt, justify: false)
  lines.join(linebreak())
})

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(1360, 1552), fill: white, stroke: none)

  // ---------- 标题区 ----------
  draw.content(P(35, 28), text(font: ("Arial"), size: 16.2pt, fill: ink)[2013 年概要——关键绩效指标], anchor: "north-west")
  draw.content(P(35, 87), text(font: ("Arial"), size: 8.7pt, fill: ink)[Stuart Taylor，商务总监], anchor: "north-west")

  // ---------- 首段 ----------
  draw.content(P(35, 230), body-lines((
    [2013 年学会出版业务再获成功，各项关键指标均显著提升。],
    [],
  )), anchor: "north-west")

  // ---------- 小标题 ----------
  draw.content(P(35, 388), text(font: ("Arial"), size: 11pt, weight: "bold", fill: ink)[财务表现], anchor: "north-west")

  // ---------- 图框 ----------
  draw.rect(P(35, 473), P(1326, 1207), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.content(P(680, 506), text(font: ("Arial"), size: 8.9pt, weight: "bold", fill: ink)[日历年——实际结果], anchor: "north")
  // 绘图区灰色底
  draw.rect(P(211, 595), P(1075, 1119.5), fill: grey, stroke: none)
  // 水平网格线（1..5 号）
  for k in range(1, 6) {
    let y = Y(k)
    draw.line(P(211, y), P(1075, y), stroke: (paint: ink, thickness: 0.55pt))
  }
  // 堆叠面积：收入（蓝，底层）→ 成本（品红）→ 盈余（黄）
  draw.line(..area(1), fill: blue, stroke: none, close: true)
  draw.line(..area(2), fill: magenta, stroke: none, close: true)
  draw.line(..area(3), fill: yellow, stroke: none, close: true)
  // 三条序列的黑色顶边轮廓
  for s in (1, 2, 3) {
    let pts = ()
    for row in data { pts.push(P(X(row.at(0)), Y(row.at(s)))) }
    draw.line(..pts, stroke: (paint: ink, thickness: 0.9pt))
  }
  // 坐标轴：左纵轴与底横轴
  draw.line(P(211, 595), P(211, 1119.5), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(211, 1119.5), P(1075, 1119.5), stroke: (paint: ink, thickness: 1.0pt))
  // 纵轴刻度数字 0..6
  for k in range(0, 7) {
    draw.content(P(168, Y(k) + 1), text(font: ("Arial"), size: 7.2pt, fill: ink)[#k], anchor: "east")
  }
  // 横轴年份与刻度短线
  for i in range(0, 10) {
    let x = X(2004 + i)
    draw.line(P(x, 1119.5), P(x, 1130), stroke: (paint: ink, thickness: 0.9pt))
    draw.content(P(x, 1136), text(font: ("Arial"), size: 6.8pt, fill: ink)[#(2004 + i)], anchor: "north")
  }
  // 红色百分比标注
  for (t, x, y) in pcts {
    draw.content(P(x, y), text(font: ("Arial"), size: 7.4pt, weight: "bold", fill: red)[#t], anchor: "center")
  }

  // ---------- 图下正文 ----------
  draw.content(P(35, 1240), body-lines((
    [尽管英国经济复苏缓慢，但许多地区增势强劲，2013 年我们的收入继续增长。],
    [尽管开放获取（OA）争论在全球备受关注，我们的业务仍以订阅为主（占营业额 80% 以上），],
    [增长主要来自套餐升级和交叉销售。团体订阅收入继续保持良好，并新增一家大客户],
    [（墨西哥 CONRYCT，将从 2014 年起见效）。开放选择与 OA 会员收入大幅增长],
    [（分别增长 60% 和 88%），反映出英国研究理事会新规定的影响；],
    [JSTOR 馆藏的版税收入也依然强劲。我们有效控制了成本，部分得益于新业务转向线上，],
    [以及印刷量进一步下降。],
    [],
    [],
  )), anchor: "north-west")
})
