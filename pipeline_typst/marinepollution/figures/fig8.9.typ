// =====================================================================
// 图 8.9 —— 澳大利亚不同地点沉积物的 PCDD/PCDF 同系物剖面
// 原图：figures/fig8.9.jpg（952×433 px，书内中文版）
// 10 个同系物类别（TeCDD … OCDF）各含 8 根样品柱；纵轴 0–100%
// 堆叠比例由柱子高度表示；右上图例给出 8 个样品。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let px-w = 952
#let px-h = 433
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-ink = rgb("#222222")

// 8 个样品的柱填充色（与原图一致：浅紫/淡黄/淡绿/淡米/紫红/橙红/蓝/浅紫）
#let fills = (
  rgb("#c8cce6"), rgb("#f2efc0"), rgb("#dfe6b8"), rgb("#f6ecc8"),
  rgb("#5a1633"), rgb("#e87878"), rgb("#1f6fb8"), rgb("#c6c6e4"),
)

// 10 个同系物类别的 8 个柱高（%），按原图逐组量取
#let data = (
  // TeCDD
  (0.5, 1.0, 0.6, 0.5, 0.4, 1.0, 0.8, 0.5),
  // PeCDD
  (1.0, 1.5, 1.2, 1.0, 0.8, 1.5, 1.2, 0.8),
  // HxCDD
  (1.5, 2.5, 2.0, 1.5, 1.2, 3.5, 2.5, 2.0),
  // HpCDD
  (4.0, 6.0, 10.0, 9.0, 15.0, 12.0, 11.0, 8.0),
  // OCDD
  (98.0, 88.0, 82.0, 80.0, 76.0, 73.0, 68.0, 58.0),
  // TeCDF
  (0.5, 1.0, 0.8, 0.6, 0.5, 1.0, 0.8, 0.5),
  // PeCDF
  (1.0, 1.5, 1.2, 1.0, 0.8, 1.5, 1.2, 1.0),
  // HxCDF
  (1.0, 2.0, 1.5, 1.2, 1.0, 2.0, 3.0, 2.0),
  // HpCDF
  (1.5, 3.0, 2.0, 2.0, 1.5, 3.0, 6.0, 5.0),
  // OCDF
  (2.0, 4.0, 3.0, 2.0, 1.5, 4.0, 8.0, 6.0),
)

// 各类别下方的旋转标签（保持书内中文版写法）
#let xlabels = (
  "特CD", "聚CDD", "环己烷CD", "惠普CDD", "OCDD",
  "特CD", "聚CDF", "六氟化碳", "HpCDF", "OCDF",
)

// 8 个样品名称与图例色块（前 4 个在原图中文版中未配色块）
#let legend = (
  ("托伦斯·R. (前锋)", none),
  ("下帕拉马塔 R.&杰克逊港 W.", none),
  ("博特尼湾 (ES)", none),
  ("拉瓦拉湖 (ES)", none),
  ("下布里斯班R.(ES)", rgb("#5a1633")),
  ("德文特河口 (ES)", rgb("#e87878")),
  ("菲利普港湾, 中部 (MA)", rgb("#1f6fb8")),
  ("战河 (FW)", rgb("#c6c6e4")),
)

// 数据坐标：基线 y=347，0–100 对应 16–347
#let ybase = 347
#let yscale = 3.31

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(86, 16), P(86, 347), stroke: (paint: c-ink, thickness: 1.2pt))
  draw.line(P(86, 347), P(936, 347), stroke: (paint: c-ink, thickness: 1.2pt))
  for i in range(6) {
    let v = i * 20
    let yy = ybase - v * yscale
    draw.line(P(78, yy), P(86, yy), stroke: (paint: c-ink, thickness: 1.1pt))
    draw.content(P(70, yy), anchor: "east", text(size: 9pt, fill: c-ink)[#v])
  }
  // 纵轴标题（原图中文版左缘略被裁切）
  draw.content(P(20, 166), anchor: "center", text(size: 5.4pt, fill: c-ink)[CDD/F 同系物百分比])

  // ---------- 柱状图 ----------
  for gi in range(10) {
    let cx = 171 + gi * 80.5
    let start = cx - 32
    for bi in range(8) {
      let h = data.at(gi).at(bi)
      let x = start + bi * 8
      let ytop = ybase - h * yscale
      // 柱体（黑边）
      draw.rect(P(x, ytop), P(x + 6.6, ybase), fill: fills.at(bi),
        stroke: (paint: rgb("#111111"), thickness: 0.6pt))
      // 误差线（小帽）
      if h > 2.5 {
        draw.line(P(x + 3.3, ytop), P(x + 3.3, ytop - 5),
          stroke: (paint: c-ink, thickness: 0.7pt))
        draw.line(P(x - 0.5, ytop - 5), P(x + 7.1, ytop - 5),
          stroke: (paint: c-ink, thickness: 0.7pt))
      }
    }
    // x 轴刻度
    draw.line(P(cx, 347), P(cx, 352), stroke: (paint: c-ink, thickness: 1.0pt))
    // 旋转标签
    draw.content(P(cx, 384), anchor: "center",
      text(size: 8pt, fill: c-ink, rotate(-50deg, reflow: true)[#xlabels.at(gi)]))
  }

  // ---------- 图例 ----------
  draw.rect(P(546, 10), P(935, 247), fill: white, stroke: (paint: c-ink, thickness: 0.9pt))
  for i in range(8) {
    let y = 33 + i * 27.5
    let (name, col) = legend.at(i)
    if col != none {
      draw.rect(P(560, y - 9), P(582, y + 9), fill: col,
        stroke: (paint: c-ink, thickness: 0.9pt))
      draw.content(P(600, y), anchor: "west", text(size: 8.2pt, fill: c-ink)[#name])
    } else {
      // 前四项仅列名称（无可见色块）
      draw.content(P(558, y), anchor: "west", text(size: 8.2pt, fill: c-ink)[#name])
    }
  }
})
