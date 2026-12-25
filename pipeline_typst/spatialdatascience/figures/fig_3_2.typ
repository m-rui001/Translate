// =====================================================================
// 图 3.2 —— DE-9IM：多边形（行）与线串（列）的内部/边界/外部交叠（CeTZ 手工重绘）
// 原图：pipeline_typst/spatialdatascience/figures/fig_3_2.png（1210×943 px）
//
// 画面为 3×3 矩阵：行依次为多边形的内部 I(pol)、边界 B(pol)、外部 E(pol)；
// 列依次为线串的内部 I(line)、边界 B(line)、外部 E(line)。
// 蓝色方框 = 多边形边界；绿色竖线 = 线串（中心为内部，两端为边界）；
// 红色 = 交集所在位置；粉色填充 = 外部区域；红色圆点/空心圈 = 边界点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1210×943，宽 18 cm
#let u = 18 / 1210
#set page(width: 18cm, height: 943 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12.2pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb("#0000cc")
#let c-red = rgb("#ff0000")
#let c-green = rgb("#008000")
#let c-pink = rgb("#ff9999")

// 九宫格的列起点与行起点（原图像素）
#let cols = (23, 471, 919)
#let rows = (35, 355, 675)
#let S = 167

// 单格绘制：cell(r, c, fill, line-top, line-bottom, red-seg, dot, open-dot, red-border, out-pink)
//   r, c：行、列下标（0..2）
//   其余参数用于精确控制该格的特殊标记
#let cell(r, c, fill: none, red-from: none, dot: none, open-dot: false, red-border: false) = {
  let x0 = cols.at(c)
  let y0 = rows.at(r)
  let xc = x0 + S / 2
  let yc = y0 + S / 2
  let x1 = x0 + S
  let y1 = y0 + S
  // 若需在方形外铺粉色（E(pol)∩E(line)），先画外层粉底
  if fill == "outside" {
    draw.rect(P(804, 665), P(1201, 934), fill: c-pink, stroke: none)
    draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: none)
  }
  // 多边形（方框）
  if fill == "pink" {
    draw.rect(P(x0, y0), P(x1, y1), fill: c-pink, stroke: none)
  }
  let sq-stroke = if red-border { stroke(paint: c-red, thickness: 2.6pt) } else { stroke(paint: c-blue, thickness: 1.4pt) }
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: sq-stroke)
  // 线串：从方框中心竖直向下延伸 83px（总长 166px）
  draw.line(P(xc, yc), P(xc, y0 + S + 82), stroke: stroke(paint: c-green, thickness: 1.7pt))
  // 红色交叠线段
  if red-from == "center-to-bottom" {
    draw.line(P(xc, yc), P(xc, y1), stroke: stroke(paint: c-red, thickness: 2.4pt))
  } else if red-from == "bottom-down" {
    draw.line(P(xc, y1), P(xc, y0 + S + 82), stroke: stroke(paint: c-red, thickness: 2.4pt))
  }
  // 红点
  if dot == "center" {
    if open-dot {
      draw.circle(P(xc, yc), radius: 6 * u, fill: white, stroke: stroke(paint: c-red, thickness: 2.2pt))
    } else {
      draw.circle(P(xc, yc), radius: 6 * u, fill: c-red, stroke: none)
    }
  } else if dot == "bottom" {
    draw.circle(P(xc, y1), radius: 6 * u, fill: c-red, stroke: none)
  } else if dot == "end" {
    draw.circle(P(xc, y0 + S + 82), radius: 6 * u, fill: c-red, stroke: none)
  }
}

// 标题文字（位于每格左上方，左对齐）
#let label(r, c, body) = {
  let x0 = cols.at(c) - 18
  let y0 = rows.at(r) - 18
  draw.content(P(x0, y0), anchor: "west", text(size: 12.2pt, fill: black, body))
}

#context canvas({
  import draw: *
  // 白色满幅底板
  rect(P(0, 0), P(1210, 943), fill: white, stroke: none)

  // 第一行：I(pol) 与 I/B/E(line)
  cell(0, 0, red-from: "center-to-bottom", dot: "center", open-dot: true)
  cell(0, 1, dot: "center")
  cell(0, 2, fill: "pink")
  label(0, 0, [I(pol)∩I(line) = 1])
  label(0, 1, [I(pol)∩B(line) = 0])
  label(0, 2, [I(pol)∩E(line) = 2])

  // 第二行：B(pol) 与 I/B/E(line)
  cell(1, 0, dot: "bottom")
  cell(1, 1)
  cell(1, 2, red-border: true)
  label(1, 0, [B(pol)∩I(line) = 0])
  label(1, 1, [B(pol)∩B(line) = F])
  label(1, 2, [B(pol)∩E(line) = 1])

  // 第三行：E(pol) 与 I/B/E(line)
  cell(2, 0, red-from: "bottom-down")
  cell(2, 1, dot: "end")
  cell(2, 2, fill: "outside")
  label(2, 0, [E(pol)∩I(line) = 1])
  label(2, 1, [E(pol)∩B(line) = 0])
  label(2, 2, [E(pol)∩E(line) = 2])
})
