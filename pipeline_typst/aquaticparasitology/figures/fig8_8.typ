// ── 图 8.8  表面鸟蛤 Austrovenus stutchburyi 对大型底栖动物群落的影响 ──
// 原图 1670×963：六个面板（两行三列）。(a) 纽虫、(b) 多毛类、(c) 甲壳类、
// (d) 腹足类四个主要动物纲的丰度（Density），以及 (e) 物种丰富度、(f) 多样性
// （2^H'）随沉积物表面鸟蛤数量的变化。横轴三个处理水平 0、30、100（只 m⁻²），
// 数据点为浅蓝圆点 + 深靛蓝连线和误差线。坐标沿用原图像素（左上原点、y 向下）。
#set page(width: 14.6cm, height: 8.672cm, margin: 0.3cm)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 963
#let u = 14.0cm / W
#let P(x, y) = (x * u, -(y * u))

// 原图配色：深靛蓝（线、误差棒、圆点描边）与浅蓝（圆点填充）
#let cDark = rgb("#464d79")
#let cFill = rgb("#d8f1f5")

#let T(x, y, body, size: 8pt, weight: "regular", ang: 0deg) = draw.content(
  P(x, y),
  text(size: size, weight: weight, rotate(ang, reflow: true, body)),
  anchor: "center",
)

// 单个面板：外框、内外刻度、坐标标签、数据折线/误差线/圆点
// 参数：l/t/r/b 边框像素坐标；yt 纵轴刻度列表 (y, 标注)；ylab 纵轴标题（none 表示无）；
//       title 面板标题；pts 三个数据点 (x, y)；axis-title 底部总标题（仅用于排版参考）
#let panel(l, t, r, b, yt, ylab, title, pts, yx, title-x: none, xoff: 72, xmajor: (72, 217.5, 362.5), xminor: (145, 290), xlab: ("0", "30", "100")) = {
  // 标题
  let tx = if title-x == none { (l + r) / 2 } else { title-x }
  T(tx, t - 30, title, size: 8.5pt, weight: "bold")
  // 外框
  draw.rect(P(l, t), P(r, b), fill: none, stroke: (paint: black, thickness: 1.3pt))
  // 纵轴向外刻度（每格长度 12px）与数值
  for item in yt {
    let y = item.at(0)
    draw.line(P(l - 12, y), P(l, y), stroke: (paint: black, thickness: 1.2pt))
    if item.at(1) != "" {
      draw.content(P(l - 18, y), text(size: 7.5pt, weight: "bold", item.at(1)), anchor: "east")
    }
  }
  // 纵轴标题（逆时针旋转）
  if ylab != none {
    T(yx, (t + b) / 2, ylab, size: 8.5pt, weight: "bold", ang: -90deg)
  }
  // 横轴向外刻度：3 个主刻度（标 0/30/100）与 2 个次刻度
  for dx in xmajor {
    draw.line(P(l + dx, b), P(l + dx, b + 17), stroke: (paint: black, thickness: 1.2pt))
  }
  for dx in xminor {
    draw.line(P(l + dx, b), P(l + dx, b + 17), stroke: (paint: black, thickness: 1.2pt))
  }
  for (i, dx) in xmajor.enumerate() {
    T(l + dx, b + 39, xlab.at(i), size: 8pt, weight: "bold")
  }
  // 数据连线
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: cDark, thickness: 1.4pt))
  // 误差线（竖直、两端圆头，向两侧各延伸约 35px）
  for p in pts {
    draw.line(P(p.at(0), p.at(1) - 35), P(p.at(0), p.at(1) + 35), stroke: (paint: cDark, thickness: 1.4pt, cap: "round"))
  }
  // 数据圆点
  for p in pts {
    draw.circle(P(p.at(0), p.at(1)), radius: 13.5 * u, fill: cFill, stroke: (paint: cDark, thickness: 1.5pt))
  }
}

#context canvas({
  draw.rect((0pt, 0pt), (14.0cm, -8.072cm), fill: white, stroke: none)

  // ── 六个面板的字母编号（粗体小写）──────────────────────────
  T(24, 24, [a], size: 12pt, weight: "bold")
  T(575, 24, [b], size: 12pt, weight: "bold")
  T(1190, 24, [e], size: 12pt, weight: "bold")
  T(25, 502, [c], size: 12pt, weight: "bold")
  T(575, 502, [d], size: 12pt, weight: "bold")
  T(1190, 502, [f], size: 12pt, weight: "bold")

  // ── 第一行 ───────────────────────────────────────────────────
  // (a) Nemertea：密度 1–3
  panel(90.5, 85, 526.5, 389.5, ((85, [3]), (161, ""), (237.5, [2]), (314, ""), (390, [1])), [密度], [纽形动物],
    ((163.3, 351.5), (309.8, 194.3), (454.0, 165.3)), 20, title-x: 279.5)
  // (b) Polychaeta：密度 70–100
  panel(646.5, 85, 1082, 389.5, ((85, [100]), (186.5, [90]), (288, [80]), (390, [70])), none, [多毛类],
    ((718.7, 294.5), (865.3, 197.5), (1009.4, 179.7)), 580)
  // (e) Species richness：18–24
  panel(1229.5, 85, 1664.5, 389.5, ((98, [24]), (147, ""), (195.5, [22]), (244, ""), (292.5, [20]), (341, ""), (390, [18])), [物种数], [物种丰富度],
    ((1301.5, 334.9), (1446.9, 185.0), (1591.1, 196.4)), 1144)

  // ── 第二行 ───────────────────────────────────────────────────
  // (c) Crustacea：密度 1–3
  panel(90.5, 547, 526.5, 851.5, ((546.5, [3]), (623, ""), (699, [2]), (775, ""), (851.5, [1])), [密度], [甲壳类],
    ((166.3, 759.4), (309.7, 620.7), (454.0, 694.0)), 20, title-x: 283)
  // (d) Gastropoda：密度 70–100
  panel(646.5, 547, 1082, 851.5, ((547, [100]), (647.5, [90]), (749, [80]), (851.5, [70])), none, [腹足类],
    ((718.7, 768.1), (865.3, 692.2), (1009.4, 594.6)), 580)
  // (f) Diversity (2^H')：8–11
  panel(1229.5, 547, 1664.5, 851.5, ((557.5, [11]), (605, ""), (652.5, [10]), (700, ""), (748, [9]), (795, ""), (843, [8])), [种],
    [多样性（2#super[H′]）], ((1301.6, 743.9), (1447.0, 605.4), (1591.1, 694.0)), 1144)

  // ── 底部总横轴标题 ───────────────────────────────────────────
  T(830, 930, [表面鸟蛤数（个/m#super[2]）], size: 11pt, weight: "bold")
})
