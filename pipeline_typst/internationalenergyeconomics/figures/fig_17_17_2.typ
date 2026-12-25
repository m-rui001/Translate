// ============================================================
// 图 17.2：SPV 股权与现金流分配瀑布（Tax Equity / Sponsor）
// 原图 882×470 px；示意层叠结构、翻转比例与现金流分配
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.53cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 882
#let H = 470

#canvas(length: 16cm / 882, {
  rect(0, 0, W, H, fill: white)
  let nv = rgb("#1f4e8c")
  let red = rgb("#e02020")
  let org = rgb("#e46c0a")
  let grn = rgb("#008000")
  let pink = rgb("#f2c4cc")
  let blue = rgb("#3a5f9a")

  // 大型粉色收入三角形
  let tri = ((88, 396), (400, 220), (715, 396))
  let tc = tri.map(p => (p.at(0), -p.at(1)))
  draw.line(..tc, close: true, fill: pink, stroke: (paint: rgb("#9a6b75"), thickness: 0.8pt))
  // 内部划分：税收抵免 / 可分配现金 / 应税损益
  seg(338, 252, 403, 396, col: rgb("#9a6b75"), w: 0.7pt)
  seg(470, 250, 470, 396, col: rgb("#9a6b75"), w: 0.7pt)
  seg(470, 276, 560, 276, col: rgb("#9a6b75"), w: 0.7pt)
  txt(282, 340, "税收", size: 7.5pt, fill: grn, weight: "bold")
  txt(282, 356, "抵免", size: 7.5pt, fill: grn, weight: "bold")
  txt(407, 330, "可分配", size: 7.5pt, fill: nv, weight: "bold")
  txt(407, 346, "现金", size: 7.5pt, fill: nv, weight: "bold")
  txt(575, 342, "应税", size: 7.5pt, fill: org, weight: "bold")
  txt(575, 358, "收益/损失", size: 7.5pt, fill: org, weight: "bold")
  txt(430, 232, "收入", size: 7.2pt, fill: ink, weight: "bold")

  // SPV 红框
  rect(355, 184, 157, 47, fill: rgb("#f7e6e6"), stroke: (paint: red, thickness: 4pt), radius: 0.04)
  txt(434, 208, "SPV（100%股权）", size: 8.5pt, fill: nv)

  // 顶部两个椭圆：TAX EQUITY INVESTOR 与 SPONSOR
  let ellipse_fill(x, y, rx, ry, fill, stroke, sw: 1pt) = {
    let pts = ()
    for i in range(0, 72) {
      let a = i * 360deg / 72
      pts.push((x + rx * calc.cos(a), -(y + ry * calc.sin(a))))
    }
    draw.line(..pts, close: true, fill: fill, stroke: (paint: stroke, thickness: sw))
  }
  ellipse_fill(273, 126, 66, 28, rgb("#e8e8e8"), rgb("#3a5f9a"), sw: 0.9pt)
  txt(273, 114, "税收权益", size: 6.8pt, fill: ink, weight: "bold")
  txt(273, 127, "投资者", size: 6.8pt, fill: ink, weight: "bold")
  txt(273, 141, "35%股权", size: 7.2pt, fill: ink)
  ellipse_fill(600, 113, 63, 26, rgb("#e8e8e8"), rgb("#3a5f9a"), sw: 0.9pt)
  txt(600, 103, "发起人", size: 7pt, fill: ink, weight: "bold")
  txt(600, 120, "65%股权", size: 7.2pt, fill: ink)

  // 斜线连接椭圆到 SPV
  seg(329, 145, 357, 186, col: blue, w: 1.4pt)
  seg(545, 133, 512, 188, col: blue, w: 1.4pt)
  // 底部两条折线回路（蓝色）
  seg(28, 444, 274, 434, col: blue, w: 1.4pt)
  seg(274, 434, 276, 396, col: blue, w: 1.4pt)
  seg(470, 396, 472, 444, col: blue, w: 1.4pt)
  seg(472, 444, 590, 444, col: blue, w: 1.4pt)
  seg(590, 444, 858, 426, col: blue, w: 1.4pt)
  arrow(186, 300, 232, 153, col: blue, w: 1.6pt, markscale: 0.45)
  arrow(660, 300, 612, 138, col: blue, w: 1.6pt, markscale: 0.45)

  // 顶部/右侧翻转比例标注
  // 橙色 99/1 flip 路径
  seg(273, 62, 746, 62, col: org, w: 1.4pt)
  seg(273, 62, 273, 96, col: org, w: 1.4pt)
  arrow(273, 86, 273, 98, col: org, w: 1.4pt, markscale: 0.4)
  seg(746, 62, 746, 316, col: org, w: 1.4pt)
  txt(420, 48, "翻转前99% / 翻转后5%", size: 8pt, fill: org)
  // 右侧竖排 1%/99%
  rtxt(628, 220, "翻转前1% / 翻转后95%", size: 7.6pt, fill: org)
  seg(606, 140, 606, 316, col: org, w: 1.2pt)
  // 右侧蓝色 65/95 路径
  seg(670, 140, 850, 140, col: blue, w: 1.4pt)
  seg(850, 140, 850, 300, col: blue, w: 1.4pt)
  txt(760, 158, "翻转前65% / 翻转后95%", size: 8pt, fill: blue)
  // 左侧绿色虚线 99%/1%
  seg(146, 68, 600, 68, col: grn, w: 1.2pt, dash: "dashed")
  seg(146, 68, 146, 308, col: grn, w: 1.2pt, dash: "dashed")
  seg(146, 308, 268, 308, col: grn, w: 1.2pt, dash: "dashed")
  seg(272, 153, 272, 308, col: grn, w: 1.4pt)
  txt(175, 292, "1%", size: 7.5pt, fill: grn, weight: "bold")
  txt(296, 260, "99%", size: 7.5pt, fill: grn, weight: "bold")
  // 左侧蓝色 35/5
  txt(8, 250, "翻转前35% / 翻转后5%", size: 7.6pt, fill: blue)
})
