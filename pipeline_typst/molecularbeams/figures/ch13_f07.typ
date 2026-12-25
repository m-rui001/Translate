// 图 13.7　质子-电子质量比测量的年代汇总与 CODATA 推荐值区间
// 横轴为 (m_p/m_p^MPIK − 1)×10¹⁰；灰色阶梯带为各版 CODATA 不确定度范围。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 909
#let H = 722
#let w-cm = 10
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 3.8pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let grey = rgb("#c9c9c9")
  let red = rgb("#c0392b")
  // 绘图区：左 168 右 860；上 25 下 572
  let X(v) = 168 + (v + 11) / 22 * 692
  let Y(yr) = 25 + (yr - 1993) / 29 * 547
  // 灰色 CODATA 阶梯区（先画）
  // 1995 年段：-11..0 与 0..? 原图顶部整段灰带（-11..0）
  draw.rect(P(X(-11), Y(1993)), P(X(0), Y(1999.5)), fill: grey, stroke: none)
  // 1998 段：约 2.0..4.0
  draw.rect(P(X(2.0), Y(1999.5)), P(X(4.0), Y(2003.5)), fill: grey, stroke: none)
  // 2002 段：1.0..4.0
  draw.rect(P(X(1.0), Y(2003.5)), P(X(4.05), Y(2008.2)), fill: grey, stroke: none)
  // 2006 段：1.1..2.0
  draw.rect(P(X(1.1), Y(2008.2)), P(X(2.0), Y(2012.0)), fill: grey, stroke: none)
  // 2010 段：1.9..2.5
  draw.rect(P(X(1.9), Y(2012.0)), P(X(2.5), Y(2014.5)), fill: grey, stroke: none)
  // 2014 段：2.95..3.55
  draw.rect(P(X(3.0), Y(2014.5)), P(X(3.6), Y(2018.5)), fill: grey, stroke: none)
  // 2018 段：-0.25..0.65
  draw.rect(P(X(-0.25), Y(2018.5)), P(X(0.65), Y(2021.5)), fill: grey, stroke: none)

  // 绘图区边框
  draw.rect(P(168, 25), P(860, 572), stroke: 1.5pt + ink, fill: none)
  // x 轴刻度：-10..10 每 2
  for k in range(-5, 6) {
    let v = k * 2
    draw.line(P(X(v), 572), P(X(v), 550), stroke: 1.2pt + ink)
    draw.line(P(X(v), 25), P(X(v), 42), stroke: 1.2pt + ink)
    draw.content(P(X(v), 606), text(size: 7.1pt)[#v])
  }
  // y 轴年份：1995..2020
  for yr in (1995, 2000, 2005, 2010, 2015, 2020) {
    draw.line(P(168, Y(yr)), P(190, Y(yr)), stroke: 1.2pt + ink)
    draw.content(P(118, Y(yr)), text(size: 7.1pt)[#yr])
  }
  draw.content(P(88, 300), text(size: 7.6pt, rotate(-90deg, reflow: true)[年份]))
  // x 轴标题（公式）
  draw.content(P(514, 662), text(size: 8pt)[$(m_p \/ m_p^"MPIK" - 1) thin (10^10)$])

  // 零线（红色虚线）
  draw.line(P(X(0), 25), P(X(0), 572), stroke: (paint: red, thickness: 1.2pt, dash: "dashed"))

  // CODATA 右侧灰色文字标签
  let cod(y, t) = draw.content(P(824, Y(y)), text(size: 5.5pt, fill: rgb("#666666"))[#t])
  cod(1995.4, "CODATA 1986")
  cod(2001.0, "CODATA 1998")
  cod(2005.5, "CODATA 2002")
  cod(2010.0, "CODATA 2006")
  cod(2014.5, "CODATA 2010")
  cod(2018.8, "CODATA 2014")
  cod(2021.8, "CODATA 2018")

  // 测量点及误差棒
  let sq(x, y) = draw.rect(P(X(x) - 5, Y(y) - 5), P(X(x) + 5, Y(y) + 5), fill: ink, stroke: none)
  let bar(x1, x2, y) = draw.line(P(X(x1), Y(y)), P(X(x2), Y(y)), stroke: 1.3pt + ink)
  // DiFilippo et al. [1]：1995 左右，值 -2.9，误差 -8..1.8
  bar(-7.9, 2.0, 1995.4); sq(-2.9, 1995.4)
  // Van Dyck et al. [2]：1999，值 2.9，误差 1.8..4.0
  bar(1.8, 4.0, 1999.0); sq(2.9, 1999.0)
  // Bergström et al. [3]：2002，值 2.9，误差 -0.3..6.2
  bar(-0.3, 6.2, 2002.4); sq(2.9, 2002.4)
  // Stolders et al. [4]：2009，值 3.4，误差 1.1..4.6
  bar(1.1, 4.6, 2009.0); sq(3.4, 2009.0)
  // Heiße et al. [5]：2017，值 0.0，误差 ±0.2（红）
  draw.line(P(X(-0.22), Y(2017.0)), P(X(0.22), Y(2017.0)), stroke: 1.6pt + red)
  draw.rect(P(X(0) - 4, Y(2017.0) - 4), P(X(0) + 4, Y(2017.0) + 4), fill: red, stroke: none)

  // 左侧作者标签（白底小框）
  let auth(y, t, fill: ink, bg: white) = {
    draw.content(P(330, Y(y)), box(fill: bg, inset: 2pt, text(size: 5.9pt, fill: fill)[#t]))
  }
  auth(1995.4, "DiFilippo et al. [1]")
  auth(1999.0, "Van Dyck et al. [2]")
  auth(2002.4, "Bergström et al. [3]")
  auth(2009.0, "Stolders et al. [4]")
  draw.content(P(330, Y(2017.0)), box(fill: white, inset: 2pt, text(size: 5.9pt, fill: red)[Heiße et al. [5]]))
})
