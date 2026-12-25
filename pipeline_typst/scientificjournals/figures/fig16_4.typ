// 图 16.4：出版周期（摘自出版总监 2013 年度致干事报告）。
// 整页扫描件重排：标题、正文、折线/面积图（Mean Publication Times）与图框。
// 坐标沿用原图像素（1360 × 1232，左上原点、y 向下），便于逐点对照。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let H = W * 1232 / 1360
#let u = W / 1360
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

// 配色（自原图取样）
#let ink = rgb("#221f1f")
#let grey = rgb("#c0bfbf")
#let blue = rgb("#9595c9")
#let magenta = rgb("#993366")

// 数据：年份、记录时间（蓝区顶边）、最终接收时间（品红区顶边），单位天。
// 由原图各年边界像素量取（1 天 = 1.629px，0 线 y=1148.5）。
#let data = (
  (2001, 138.4, 301.1),
  (2002, 131.7, 271.0),
  (2003, 107.1, 214.5),
  (2004, 101.6, 194.0),
  (2005, 104.4, 188.5),
  (2006, 75.2, 127.1),
  (2007, 59.9, 85.6),
  (2008, 52.8, 78.0),
  (2009, 49.7, 77.7),
  (2010, 46.7, 71.8),
  (2011, 48.2, 73.4),
  (2012, 47.6, 71.8),
  (2013, 58.6, 82.9),
)

// 坐标映射：2001..2013 → x=169..1078；0..350 → y=1148.5..578.35
#let X(yr) = 169 + (yr - 2001) * (1078 - 169) / 12
#let Y(v) = 1148.5 - v * 1.629

// 正文（逐行固定断行；Nature/Science/PNAS 为斜体）
#let body-lines(lines) = box(width: 1290 * u * 1cm, {
  set text(font: ("Arial", "Noto Sans SC"), size: 8.75pt, fill: ink, lang: "en")
  set par(leading: 3.1pt, justify: false)
  lines.join(linebreak())
})

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(1360, 1232), fill: white, stroke: none)

  // ---------- 标题 ----------
  draw.content(P(35, 23), text(font: ("Arial", "Noto Sans SC"), size: 12pt, weight: "bold", fill: ink)[出版周期], anchor: "north-west")

  // ---------- 正文 ----------
  draw.content(P(35, 106), body-lines((
    [作者选择期刊投稿时，出版速度通常被视为第一或第二重要的因素。因此，过去十年我们],
    [努力尽可能缩短出版时间，部分通过引入全在线投稿系统，],
    [同时优化流程各阶段的效率。我们比所有主要竞争对手（尤其是 #emph[Nature]、#emph[Science] 和 #emph[PNAS]）],
    [快得多，且在不增加额外成本或不走捷径的情况下，可能已接近极限。],
    [这是吸引作者投稿的关键因素。2012 至 2013 年略有增加（两天），],
    [原因是我们改变了重投文章的记录方式，以提高透明度，并非流程变慢。],
    [],
    [],
    [],
  )), anchor: "north-west")

  // ---------- 图框 ----------
  draw.rect(P(29, 461), P(1322, 1226), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.content(P(680, 494), text(font: ("Arial", "Noto Sans SC"), size: 8.9pt, weight: "bold", fill: ink)[研究期刊平均出版时间], anchor: "north")

  // 绘图区灰色底与水平网格线（0..350，每 50 一格；网格线在填充区之后被遮挡）
  draw.rect(P(167.5, 578.35), P(1078, 1148.5), fill: grey, stroke: none)
  for k in range(0, 7) {
    let y = Y(k * 50)
    draw.line(P(167.5, y), P(1078, y), stroke: (paint: ink, thickness: 0.55pt))
  }

  // 蓝色区：记录时间曲线到 0 线
  let blue-pts = ()
  for row in data { blue-pts.push(P(X(row.at(0)), Y(row.at(1)))) }
  blue-pts.push(P(X(2013), Y(0)))
  blue-pts.push(P(X(2001), Y(0)))
  draw.line(..blue-pts, fill: blue, stroke: none, close: true)

  // 品红区：最终接收时间曲线与记录时间曲线之间
  let mag-pts = ()
  for row in data { mag-pts.push(P(X(row.at(0)), Y(row.at(2)))) }
  for row in data.rev() { mag-pts.push(P(X(row.at(0)), Y(row.at(1)))) }
  draw.line(..mag-pts, fill: magenta, stroke: none, close: true)

  // 两条曲线的深色轮廓
  for s in (1, 2) {
    let pts = ()
    for row in data { pts.push(P(X(row.at(0)), Y(row.at(s)))) }
    draw.line(..pts, stroke: (paint: ink, thickness: 0.9pt))
  }

  // 坐标轴与刻度
  draw.line(P(167.5, 578.35), P(167.5, 1148.5), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(167.5, 1148.5), P(1078, 1148.5), stroke: (paint: ink, thickness: 1.0pt))
  for k in range(0, 8) {
    let v = k * 50
    let y = Y(v)
    draw.line(P(158, y), P(167.5, y), stroke: (paint: ink, thickness: 1.0pt))
    draw.content(P(150, y + 1), text(font: ("Arial", "Noto Sans SC"), size: 7.2pt, fill: ink)[#v], anchor: "east")
  }
  for i in range(0, 13) {
    let x = X(2001 + i)
    draw.line(P(x, 1148.5), P(x, 1158), stroke: (paint: ink, thickness: 0.9pt))
    draw.content(P(x, 1165), text(font: ("Arial", "Noto Sans SC"), size: 6.8pt, fill: ink)[#(2001 + i)], anchor: "north")
  }
})
