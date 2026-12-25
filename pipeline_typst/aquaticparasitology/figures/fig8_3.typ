// ── 图 8.3  六种端足类暴露于 Maritrema novaezealandense 尾蚴后的丰度与物种丰富度 ──
// 原图 1250×1834：(a) 六种底栖端足类未暴露（红）与暴露（蓝）后的实验后丰度柱状图，
// 蓝柱上方数字为变化百分比；(b) 物种丰富度随吸虫感染率（%）变化的散点图及
// 虚线回归趋势。坐标沿用原图像素（左上原点、y 向下）。
#set page(width: 13.1cm, height: 18.94cm, margin: 0.3cm)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1834
#let u = 12.5cm / W
#let P(x, y) = (x * u, -(y * u))

// 原图配色：未暴露柱（珊瑚红）、暴露柱（深蓝）、散点（靛蓝）
#let cRed = rgb("#eb6e6c")
#let cBlue = rgb("#42618d")
#let cDot = rgb("#464d79")

#let T(x, y, body, size: 10pt, weight: "regular", style: "normal", ang: 0deg, fill: black) = draw.content(
  P(x, y),
  text(size: size, weight: weight, style: style, fill: fill, rotate(ang, reflow: true, body)),
  anchor: "center",
)

#context canvas({
  draw.rect((0pt, 0pt), (12.5cm, -18.34cm), fill: white, stroke: none)

  // ══════════════════ 面板 (a)：柱状图 ══════════════════
  T(22, 21, [a], size: 16pt, weight: "bold")

  // 坐标轴：纵轴 x=109（y 85–663），横轴 y=661（x 29–1242）
  draw.line(P(109, 85), P(109, 663), stroke: (paint: black, thickness: 1.3pt))
  draw.line(P(29, 661), P(1242, 661), stroke: (paint: black, thickness: 1.3pt))

  // 纵轴刻度（0–80，每 20 一格）：刻度线向左 25px，数值标于左侧
  let ylab = ("0", "20", "40", "60", "80")
  for k in range(5) {
    let y = 661 - k * 143.6
    draw.line(P(85, y), P(109, y), stroke: (paint: black, thickness: 1.2pt))
    T(34, y, ylab.at(k), size: 12pt, weight: "bold")
  }

  // 六组柱：组距 188px；红柱 x 151–205，蓝柱 x 212–266
  // 每项：(红柱顶 y, 蓝柱顶 y, 蓝柱上方标注数字)
  let groups = (
    (336, 475, "42"),
    (248, 551, "73"),
    (502, 618, "72"),
    (121, 270, "28"),
    (600, 645, "69"),
    (636, 654, "82"),
  )
  for (i, g) in groups.enumerate() {
    let dx = i * 188
    draw.rect(P(151 + dx, g.at(0)), P(205 + dx, 661), fill: cRed, stroke: (paint: black, thickness: 1.2pt))
    draw.rect(P(212 + dx, g.at(1)), P(266 + dx, 661), fill: cBlue, stroke: (paint: black, thickness: 1.2pt))
    T(239 + dx, g.at(1) - 23, g.at(2), size: 8pt, weight: "bold")
  }

  // 六种端足类学名（逆时针旋转 90°，斜体；属名/种加词分两列或单列）
  // 每项：(第一列 x, 第一列文字, 第二列 x, 第二列文字, 文本块顶 y, 文本块底 y)
  let names = (
    (188, [novizealandiae], 230, [Paracalliope], 683, 1124),
    (379, [chevreuxi], 418, [Paramoera], 683, 1088),
    (560, [lucasi], 596, [Paracorophium], 682, 1016),
    (742, [stephensi], 788, [Heterophoxus], 682, 1016),
    (970, [Aora sp.], 0, [], 682, 816),
    (1140, [Lembos sp.], 0, [], 683, 868),
  )
  for nm in names {
    let cy = (nm.at(4) + nm.at(5)) / 2
    T(nm.at(0), cy, nm.at(1), size: 10pt, style: "italic", ang: -90deg)
    if nm.at(3) != [] {
      T(nm.at(2), cy, nm.at(3), size: 10pt, style: "italic", ang: -90deg)
    }
  }

  // 图例：红/蓝方块 + 文字
  draw.rect(P(903, 64), P(945, 106), fill: cRed, stroke: (paint: black, thickness: 1.2pt))
  T(1102, 84, [无寄生虫], size: 10.2pt)
  draw.rect(P(903, 130), P(945, 172), fill: cBlue, stroke: (paint: black, thickness: 1.2pt))
  T(1102, 150, [有寄生虫], size: 10.2pt)

  // ══════════════════ 面板 (b)：散点图 ══════════════════
  T(22, 1026, [b], size: 16pt, weight: "bold")

  // 绘图框：左 x=218、右 x=925、上 y=1015、下 y=1698
  draw.line(P(218, 1015), P(925, 1015), stroke: (paint: black, thickness: 1.3pt))
  draw.line(P(925, 1015), P(925, 1698), stroke: (paint: black, thickness: 1.3pt))
  draw.line(P(200, 1698), P(925, 1698), stroke: (paint: black, thickness: 1.3pt))
  draw.line(P(218, 1015), P(218, 1727), stroke: (paint: black, thickness: 1.3pt))

  // 纵轴：物种丰富度 2–7，每 1 一格（间距 124.1px）
  let ylabels = ("2", "3", "4", "5", "6", "7")
  for k in range(6) {
    let y = 1698 - k * 124.1
    draw.line(P(188, y), P(218, y), stroke: (paint: black, thickness: 1.3pt))
    T(196, y, ylabels.at(k), size: 12pt, weight: "bold")
  }
  // 横轴：感染率 0–50%（每 10% 一格，间距 127.4px）
  let xlabels = ("0", "10", "20", "30", "40", "50")
  for k in range(6) {
    let x = 217.5 + k * 127.4
    draw.line(P(x, 1698), P(x, 1727), stroke: (paint: black, thickness: 1.3pt))
    T(x, 1748, xlabels.at(k), size: 15pt, weight: "bold")
  }
  // 轴标题
  T(92, 1396, [物种丰富度], size: 14pt, weight: "bold", ang: -90deg)
  T(539, 1811, [感染率（%）], size: 15pt, weight: "bold")

  // 回归趋势虚线：像素 (275,1091) → (832,1498)
  draw.line(
    P(275, 1091), P(832, 1498),
    stroke: (paint: cRed, thickness: 1.6pt, dash: (3.0pt, 1.8pt)),
  )

  // 12 个数据点（像素中心），半径 14.5px
  let dots = (
    (298.5, 1074.5), (339.5, 1074.5), (426.5, 1074.5),
    (274.5, 1200.5), (388.0, 1200.5), (429.5, 1198.5),
    (410.0, 1322.5), (522.5, 1198.5), (540.5, 1322.5), (682.5, 1322.5),
    (756.5, 1446.5), (831.0, 1569.0),
  )
  for d in dots {
    draw.circle(P(d.at(0), d.at(1)), radius: 14.5 * u, fill: cDot, stroke: none)
  }
})
