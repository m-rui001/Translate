// =====================================================================
// 图 5.54 —— 级联分离单元（膜/精馏塔）内组成分布及线性映射 x̄ = A x
//            （CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_54.png（851×467 px）
// 内容：左右两个立式分离柱示意，柱内画有沿柱高的组成分布曲线：
//   - 左柱：进料 x^Feed、塔顶 x^Dist、塔底 x^Bot；内部为原始分布 x_i
//     （蓝：轻组分、红：重组分、黄：中间/痕量组分）；
//   - 右柱：同一分离级联经线性映射后的分布 x̄_i = A x_i；
//   - 中间粗黑箭头与公式 x̄ = A x 表示从左侧分布到右侧平均分布的变换。
// 坐标：沿用原图像素坐标（左上原点，y 向下），P(x, y) 换算到画布 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 16 / 851
#set page(width: 16cm, height: 467 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板（PIL 取色） -------------------------
#let c-bg    = rgb("#FFFFFF")
#let c-ink   = rgb("#221F20")      // 柱内框与公式黑
#let c-gray  = rgb("#6D6E70")      // 柱外壳灰与流股箭头灰
#let c-blue  = rgb("#0EAEE5")      // 轻组分分布
#let c-red   = rgb("#ED1C24")      // 重组分分布
#let c-yel   = rgb("#FDBD29")      // 中间组分分布（细线）
#let c-yarrow = rgb("#F5A83C")     // 黄色曲线实际取样色（略偏橙）

// ------------------------- 通用几何 -------------------------
// 半椭圆采样：自左端点经上/下到右端点（用于柱体端盖）
#let half-ellipse(cx, cy, rx, ry, down: true, n: 24) = {
  let pts = ()
  for i in range(0, n + 1) {
    let a = (180 - i * 180 / n) * calc.pi / 180
    let y = if down { cy + ry * calc.sin(a) } else { cy - ry * calc.sin(a) }
    pts.push((cx + rx * calc.cos(a), y))
  }
  pts
}

// 柱体外壳（灰色双端凸形圆筒）：x0..x1 宽，yt..yb 直壁段起止，cap 端盖凸出量
#let column-shell(x0, x1, yt, yb, cap) = {
  let cx = (x0 + x1) / 2
  let rx = (x1 - x0) / 2
  let top = half-ellipse(cx, yt, rx, cap, down: false)
  let bot = half-ellipse(cx, yb, rx, cap, down: true)
  // 路径顺序：顶弧左→右，右直壁下，底弧右→左（反转），左直壁上
  let pts = top + ((x1, yb),) + bot.rev() + ((x0, yt),)
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: c-bg,
    stroke: (paint: c-gray, thickness: 1.8pt))
}

// 灰/黑开放式箭头（向右）
#let arrow-right(x0, x1, y, col: c-gray, thick: 2.2pt, head: 8) = {
  draw.line(P(x0, y), P(x1 - 2, y), stroke: (paint: col, thickness: thick))
  draw.line(P(x1 - head, y - head * 0.75), P(x1, y), P(x1 - head, y + head * 0.75),
    stroke: (paint: col, thickness: thick))
}

// 绘制组成分布曲线（细线，圆头连接）
#let profile(pts, col, thick: 2.0pt) = {
  for i in range(1, pts.len()) {
    let (x0, y0) = pts.at(i - 1)
    let (x1, y1) = pts.at(i)
    draw.line(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: thick), line-cap: "round")
  }
}

// 斜体粗体数学符号
#let sym(body, size: 7.16pt) = text(font: ("Times New Roman",), style: "italic", weight: "bold", size: size, fill: c-ink, body)

#canvas({
  // 固定画布边界
  draw.rect(P(0, 0), P(851, 467), fill: c-bg, stroke: none)

  // ===================================================================
  // 左柱外壳与内框
  // ===================================================================
  column-shell(99, 326, 57, 410, 39)
  // 内部分布矩形框（黑粗线）：x 115..309，y 61..405
  draw.rect(P(115, 61), P(309, 405), fill: c-bg, stroke: (paint: c-ink, thickness: 1.8pt))

  // ===================================================================
  // 右柱外壳与内框
  // ===================================================================
  column-shell(535, 762, 57, 410, 39)
  draw.rect(P(551, 61), P(745, 405), fill: c-bg, stroke: (paint: c-ink, thickness: 1.8pt))

  // ===================================================================
  // 左柱内组成分布曲线
  // ===================================================================
  // 蓝色曲线（轻组分 x_i）：顶部靠左，向下先略左偏，在中部急转向右，
  // 直达底部右端（塔底富集轻组分）
  let blue-L = (
    (138, 63), (137, 82), (135, 99), (132, 116), (130, 133), (128, 150),
    (128, 167), (132, 184), (154, 201), (164, 218), (176, 235), (192, 252),
    (210, 269), (229, 286), (248, 303), (264, 320), (278, 337), (288, 354),
    (294, 371), (299, 388), (301, 404),
  )
  profile(blue-L, c-blue, thick: 2.2pt)

  // 红色曲线（重组分 x_i）：顶部右端，向下先近竖直，中部急转向左，
  // 到左端后沿左边界垂直向下（塔顶富集重组分）
  let red-L = (
    (285, 63), (286, 82), (286, 99), (287, 116), (286, 133), (283, 150),
    (272, 167), (239, 184), (136, 201), (118, 210), (118, 235), (118, 260),
    (118, 285), (118, 310), (118, 335), (118, 360), (118, 385), (118, 404),
  )
  profile(red-L, c-red, thick: 2.2pt)

  // 黄色细曲线（中间组分）：顶部左端出发，向右下弯曲，在中部偏右达到最大，
  // 再向左下回弯至底端左端（S 形）
  let yel-L = (
    (119, 63), (119, 85), (121, 102), (123, 119), (126, 136), (133, 153),
    (146, 170), (180, 187), (266, 204), (262, 215), (254, 227), (244, 240),
    (230, 255), (212, 273), (192, 289), (173, 306), (157, 323), (144, 340),
    (135, 357), (129, 374), (125, 391), (123, 404),
  )
  profile(yel-L, c-yarrow, thick: 1.0pt)

  // ===================================================================
  // 右柱内组成分布曲线（变换后的 x̄_i）
  // ===================================================================
  // 红色曲线：自上而下贯通的 S 形（上支来自右端，中部左折，下支回右端）
  let red-R = (
    (740, 63), (740, 82), (740, 99), (738, 116), (735, 133), (729, 150),
    (718, 167), (690, 184), (607, 201), (600, 212), (613, 218), (628, 235),
    (646, 252), (665, 269), (684, 286), (700, 303), (714, 320), (724, 337),
    (730, 354), (735, 371), (738, 388), (740, 404),
  )
  profile(red-R, c-red, thick: 2.2pt)

  // 蓝色曲线：仅保留上半支（自顶部左端向下，向左微弯后向右汇入红色节点）
  let blue-R = (
    (575, 63), (574, 82), (572, 99), (570, 116), (567, 133), (565, 150),
    (564, 167), (569, 184), (588, 201), (599, 212),
  )
  profile(blue-R, c-blue, thick: 2.2pt)

  // 黄色：位于最右端的竖直直线（x̄ 中该组分几乎全部富集于右侧）
  draw.line(P(742, 63), P(742, 404), stroke: (paint: c-yarrow, thickness: 1.0pt))

  // ===================================================================
  // 柱顶 0、x_i、1 标注
  // ===================================================================
  // 左柱
  draw.content(P(128, 42), anchor: "center", sym("0", size: 7.67pt))
  draw.content(P(212, 42), anchor: "center", {
    sym("x", size: 7.67pt)
    text(font: ("Times New Roman",), style: "italic", size: 4.86pt, fill: c-ink)[#sub[i]]
  })
  draw.content(P(306, 42), anchor: "center", sym("1", size: 7.67pt))
  // 右柱
  draw.content(P(564, 42), anchor: "center", sym("0", size: 7.67pt))
  // x̄_i：x 上加横线
  draw.content(P(648, 40), anchor: "center", {
    sym("x̄", size: 7.67pt)
    text(font: ("Times New Roman",), style: "italic", size: 4.86pt, fill: c-ink)[#sub[i]]
  })
  draw.content(P(741, 42), anchor: "center", sym("1", size: 7.67pt))

  // ===================================================================
  // 流股箭头与文字
  // ===================================================================
  // 左柱 Feed（左侧水平箭头）
  arrow-right(13, 90, 205)
  draw.content(P(45, 160), anchor: "center", {
    sym("x", size: 7.16pt)
    text(size: 4.6pt, fill: c-ink, weight: "bold")[#super[进料]]
  })
  // 左柱 Dist（右上）
  arrow-right(326, 400, 55)
  draw.content(P(355, 25), anchor: "center", {
    sym("x", size: 7.16pt)
    text(size: 4.6pt, fill: c-ink, weight: "bold")[#super[馏出物]]
  })
  // 左柱 Bot（右下）
  arrow-right(327, 401, 407)
  draw.content(P(355, 374), anchor: "center", {
    sym("x", size: 7.16pt)
    text(size: 4.6pt, fill: c-ink, weight: "bold")[#super[底]]
  })

  // 右柱 Feed
  arrow-right(466, 544, 205)
  draw.content(P(487, 160), anchor: "center", {
    sym("x", size: 7.16pt)
    text(size: 4.6pt, fill: c-ink, weight: "bold")[#super[进料]]
  })
  // 右柱 Dist
  arrow-right(762, 837, 55)
  draw.content(P(789, 25), anchor: "center", {
    sym("x", size: 7.16pt)
    text(size: 4.6pt, fill: c-ink, weight: "bold")[#super[馏出物]]
  })
  // 右柱 Bot
  arrow-right(762, 837, 407)
  draw.content(P(789, 374), anchor: "center", {
    sym("x", size: 7.16pt)
    text(size: 4.6pt, fill: c-ink, weight: "bold")[#super[底]]
  })

  // ===================================================================
  // 中间变换：x̄ = A x 与粗黑箭头
  // ===================================================================
  draw.content(P(405, 228), anchor: "center", sym("x̄=Ax", size: 8.18pt))
  // 粗黑箭头向右
  draw.line(P(372, 248), P(445, 248), stroke: (paint: c-ink, thickness: 2.8pt))
  draw.line(P(436, 240), P(446, 248), P(436, 256), stroke: (paint: c-ink, thickness: 2.8pt))
})
