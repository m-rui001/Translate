// =====================================================================
// 图 3.4 —— 三个重叠正方形：如何识别三者全部重叠的小方框（CeTZ 手工重绘）
// 原图：pipeline_typst/spatialdatascience/figures/fig_3_4.png（1308×604 px）
//
// 左：三个重叠正方形的轮廓（蓝、绿、橙）；右：分解为 7 个互不重叠的
// 区域（唯一且互不重叠的 n 元交集），各区域按所属交集着色。
// 坐标沿用原图像素（左上原点、y 向下），由 P(x,y) 换算为画布坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1308×604，宽 18 cm
#let u = 18 / 1308
#set page(width: 18cm, height: 604 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 三个正方形的范围（左图轮廓 / 右图着色共用同一几何）
// A（上，米色）：x 753..1091, y 12..348
// B（左，青绿）：x 685..1016, y 172..511
// C（右下，蓝紫）：x 960..1297, y 256..592
#let A = (753, 12, 1091, 348)
#let B = (685, 172, 1016, 511)
#let C = (960, 256, 1297, 592)

// 右图各交集区域颜色（取自原图）
#let col-A   = rgb("#f2e1c9")
#let col-B   = rgb("#b2e0d2")
#let col-C   = rgb("#c6cfe5")
#let col-AB  = rgb("#ffec96")
#let col-AC  = rgb("#f3c4e1")
#let col-BC  = rgb("#fdc6b0")
#let col-ABC = rgb("#d2eba9")

// 画矩形（无描边）
#let fillrect(x0, y0, x1, y1, col) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: col, stroke: none)
}

// 画单个正方形轮廓（黑色细线）
#let outline(r, col) = {
  draw.rect(P(r.at(0), r.at(1)), P(r.at(2), r.at(3)), fill: none, stroke: 1.0pt + col)
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(1308, 604), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 左图：三个彩色正方形轮廓（蓝、绿、橙）
  // -------------------------------------------------------------------
  outline((90, 10, 428, 348), rgb("#8faadc"))
  outline((10, 171, 341, 510), rgb("#5cc79a"))
  outline((287, 253, 628, 591), rgb("#f4a261"))

  // -------------------------------------------------------------------
  // 右图：先按 7 个互不重叠区域着色，再叠加三个正方形的黑色轮廓
  // -------------------------------------------------------------------
  // 仅 A（A 减去 B 与 C 的覆盖区域）
  fillrect(753, 12, 1091, 172, col-A)    // A 顶部（在 B 之上）
  fillrect(1016, 172, 1091, 256, col-A)  // A 右上（B 右侧、C 上方）
  // 仅 B
  fillrect(685, 172, 753, 511, col-B)    // B 左侧整条
  fillrect(753, 348, 960, 511, col-B)    // B 下半（A 下方、C 左侧）
  // 仅 C
  fillrect(1091, 256, 1297, 348, col-C)  // C 右上
  fillrect(1016, 348, 1297, 592, col-C)  // C 右下大块
  fillrect(960, 511, 1016, 592, col-C)   // C 底部左端
  // 两两交集
  fillrect(753, 172, 1016, 256, col-AB)  // A∩B 上部
  fillrect(753, 256, 960, 348, col-AB)   // A∩B 左下（C 左侧）
  fillrect(1016, 256, 1091, 348, col-AC) // A∩C（不含 B）
  fillrect(960, 348, 1016, 511, col-BC)  // B∩C（不含 A）
  // 三者交集
  fillrect(960, 256, 1016, 348, col-ABC)

  // 三个正方形黑色轮廓（覆盖在色块之上）
  outline(A, black)
  outline(B, black)
  outline(C, black)
})
