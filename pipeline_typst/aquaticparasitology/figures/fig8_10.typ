// ── 图 8.10  泥螺种群吸虫流行率对底栖初级/次级生产者群落的影响（丹麦瓦登海笼养实验）──
// 原图 1279×1178：四面板 2×2。(a) 微藻底栖叶绿素 a 浓度；(b) 物种多样性；
// (c) 大型底栖动物密度；(d) 物种丰富度。横轴三个吸虫流行率水平 0、33、100（%），
// 蓝色柱 + 黑色误差棒。坐标沿用原图像素（左上原点、y 向下）。
#set page(width: 13.8cm, height: 12.757cm, margin: 0.3cm)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1279
#let H = 1178
#let u = 13.2cm / W
#let P(x, y) = (x * u, -(y * u))

#let cBlue = rgb("#3f608b") // 柱体填充色

#let T(x, y, body, size: 9pt, weight: "regular", ang: 0deg) = draw.content(
  P(x, y),
  text(size: size, weight: weight, rotate(ang, reflow: true, body)),
  anchor: "center",
)

// 单根柱 + 误差棒。x0/x1 为柱左右边；ytop/ybase 为柱顶与基线；
// etop/ebot 为误差棒上下端；eheight 为误差棒横帽半宽
#let bar-err(x0, x1, ytop, ybase, etop, ebot, eheight: 15) = {
  draw.rect(P(x0, ytop), P(x1, ybase), fill: cBlue, stroke: (paint: black, thickness: 1.3pt))
  let cx = (x0 + x1) / 2
  draw.line(P(cx, etop), P(cx, ebot), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(cx - eheight, etop), P(cx + eheight, etop), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(cx - eheight, ebot), P(cx + eheight, ebot), stroke: (paint: black, thickness: 1.4pt))
}

// 面板骨架：纵轴（y 轴 x、顶端 tt、基线 bb）、刻度、标题、横轴类别标签
#let base-panel(xaxis, xend, tt, bb, ticks, ylabels, title, ytitle, ylabbase, xticks, xlabels) = {
  // 纵轴与基线（坐标轴为粗黑线）
  draw.line(P(xaxis, tt), P(xaxis, bb), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(xaxis, bb), P(xend, bb), stroke: (paint: black, thickness: 1.6pt))
  // 纵轴刻度与标注
  for k in range(ticks.len()) {
    let y = ticks.at(k)
    draw.line(P(xaxis - 28, y), P(xaxis, y), stroke: (paint: black, thickness: 1.4pt))
    if ylabels.at(k) != "" {
      draw.content(P(xaxis - 32, y), text(size: 11pt, weight: "bold", ylabels.at(k)), anchor: "east")
    }
  }
  // 横轴刻度与类别标签
  for k in range(xticks.len()) {
    draw.line(P(xticks.at(k), bb), P(xticks.at(k), bb + 11), stroke: (paint: black, thickness: 1.3pt))
    T(xticks.at(k), bb + 34, xlabels.at(k), size: 11pt, weight: "bold")
  }
  // 面板标题与纵轴标题
  T((xaxis + xend) / 2 - 12, tt - 8, title, size: 10.5pt, weight: "bold")
  T(ylabbase, (tt + bb) / 2, ytitle, size: 10pt, weight: "bold", ang: -90deg)
}

#context canvas({
  draw.rect((0pt, 0pt), (13.2cm, -12.157cm), fill: white, stroke: none)

  // ── 面板字母（大号粗体）──────────────────────────────────────
  T(103, 37, [a], size: 17pt, weight: "bold")
  T(783, 35, [c], size: 17pt, weight: "bold")
  T(106, 613, [b], size: 17pt, weight: "bold")
  T(786, 614, [d], size: 17pt, weight: "bold")

  // ══════════════════ 面板 (a)：微藻底栖叶绿素 a ══════════════════
  base-panel(104, 575, 95, 483.5, (130.5, 307, 483.5), ("42", "31", "20"),
    [微型底栖藻类], [叶绿素 a（µg/cm#super[2]）], 18, (206, 355, 507), ("0", "33", "100"))
  bar-err(156, 257, 187, 483.5, 137, 238)
  bar-err(305, 406, 322, 483.5, 300, 343)
  bar-err(456, 558, 347, 483.5, 333, 360)

  // ══════════════════ 面板 (c)：大型底栖动物密度 ══════════════════
  base-panel(791, 1262, 95, 483.5, (130, 218, 307.5, 394.5, 483.5), ("1300", "975", "650", "325", "0"),
    [大型底栖动物], [密度（个/笼）], 660, (892, 1041, 1193), ("0", "33", "100"))
  bar-err(843, 944, 352, 483.5, 315, 390)
  bar-err(990, 1092, 176, 483.5, 131, 221)
  bar-err(1142, 1244, 306, 483.5, 268, 347)

  // ══════════════════ 面板 (b)：物种多样性 ══════════════════
  base-panel(104, 575, 687, 1071.5, (718.5, 806.5, 894.5, 983, 1071.5), ("8", "7", "6", "5", "4"),
    [], [物种多样性], 19, (206, 355, 507), ("0", "33", "100"))
  bar-err(156, 257, 797, 1071.5, 778, 818)
  bar-err(305, 406, 823, 1071.5, 803, 846)
  bar-err(456, 558, 894, 1071.5, 860, 930)

  // ══════════════════ 面板 (d)：物种丰富度 ══════════════════
  base-panel(791, 1262, 687, 1071.5, (718, 894, 1071.5), ("7", "3.5", "0"),
    [], [物种丰富度], 660, (892, 1041, 1193), ("0", "33", "100"))
  bar-err(843, 944, 852, 1071.5, 821, 887)
  bar-err(990, 1092, 768, 1071.5, 733, 809)
  bar-err(1142, 1244, 871, 1071.5, 852, 900)

  // ── 底部总横轴标题 ───────────────────────────────────────────
  T(657, 1161, [吸虫感染率（%）], size: 11.5pt, weight: "bold")
})
