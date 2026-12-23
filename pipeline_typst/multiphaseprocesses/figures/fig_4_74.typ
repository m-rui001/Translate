// =====================================================================
// 图 4.74 —— 配体/金属比对转化率与选择性的影响（左）及反应时间进程（右）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_74.png（1057×383 px）
//
// 双面板折线图：左面板 Conversion 与 Selectivity_TDC 随配体/金属比变化；
// 右面板三种区域条件下的 1-十二碳烯转化率随反应时间变化。
// 坐标系与数据点均按原图像素实测（见下方数组）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 18
#let u = W / 1057
#set page(width: W * 1cm, height: 383 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en", fill: black)

// 像素坐标 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// 颜色（取自原图像素）
#let c-blk = rgb("#221F20")
#let c-red = rgb("#ED1C24")
#let c-yel = rgb("#FDBD29")
#let c-blu = rgb("#0EAEE5")
#let c-gray = rgb("#6D6E70")
#let c-grid = rgb("#BBBDC0")

// 基本图元
#let seq(pts, c, thick: 1.6pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: c, thickness: thick))
}
#let m-square(x, y, c, h: 5.5) = {
  draw.rect(P(x - h, y - h), P(x + h, y + h), fill: c, stroke: none)
}
#let m-circle(x, y, c, r: 5.5) = {
  draw.circle(P(x, y), radius: r * u, fill: c, stroke: none)
}
#let m-diamond(x, y, c, h: 6) = {
  draw.line(P(x, y - h), P(x + h, y), P(x, y + h), P(x - h, y), close: true, fill: c, stroke: none)
}
// 带刻度的坐标框
#let plot-frame(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: (paint: c-blk, thickness: 1.3pt))
}

#context canvas({
  // 白色满幅底板（固定 bbox）
  draw.rect(P(0, 0), P(1057, 383), fill: white, stroke: none)

  // ===================================================================
  // 一、左面板：配体/金属比 → 转化率与选择性
  // ===================================================================
  // 绘图区：(84,53)-(509,296)，x:0~8，y:0~100
  // 网格线
  for gx in (190, 296, 402) {
    draw.line(P(gx, 53), P(gx, 296), stroke: (paint: c-grid, thickness: 0.9pt))
  }
  for gy in (102, 151, 199, 248) {
    draw.line(P(84, gy), P(509, gy), stroke: (paint: c-grid, thickness: 0.9pt))
  }
  plot-frame(84, 53, 509, 296)

  // 数据（像素 x 与实测 y）
  let lx = (137, 190, 243, 303, 337, 407, 463, 492)
  let conv-y = (77.5, 89.5, 219.1, 221.5, 216.0, 223.5, 226.0, 228.0)
  let sel-y = (205.0, 199.5, 76.0, 76.0, 78.0, 74.0, 75.0, 81.0)
  // 黑色方块：转化率
  seq(lx.zip(conv-y).map(((x, y)) => (x, y)), c-blk, thick: 1.8pt)
  // 红色菱形：选择性
  seq(lx.zip(sel-y).map(((x, y)) => (x, y)), c-red, thick: 1.8pt)
  for (x, y) in lx.zip(conv-y) { m-square(x, y, c-blk) }
  for (x, y) in lx.zip(sel-y) { m-diamond(x, y, c-red) }

  // 图例（框内白底 + 两行）
  draw.rect(P(301, 145), P(496, 206), radius: 6 * u, fill: white, stroke: (paint: c-blk, thickness: 1.2pt))
  seq(((310, 162), (363, 162)), c-blk, thick: 1.8pt)
  m-square(337, 162, c-blk, h: 4.5)
  draw.content(P(376, 162), anchor: "west", text(size: 10pt)[Conversion])
  seq(((310, 187), (363, 187)), c-red, thick: 1.8pt)
  m-diamond(337, 187, c-red, h: 5)
  draw.content(P(376, 187), anchor: "west", text(size: 10pt)[Selectivity#sub[TDC]])

  // 刻度与标签
  for (yy, lab) in ((296, "0"), (248, "20"), (199, "40"), (151, "60"), (102, "80"), (53, "100")) {
    draw.line(P(78, yy), P(84, yy), stroke: (paint: c-blk, thickness: 1.2pt))
    draw.content(P(72, yy), anchor: "east", text(size: 10.5pt, lab))
  }
  for (xx, lab) in ((84, "0"), (190, "2"), (296, "4"), (402, "6"), (509, "8")) {
    draw.line(P(xx, 296), P(xx, 303), stroke: (paint: c-blk, thickness: 1.2pt))
    draw.content(P(xx, 314), anchor: "center", text(size: 10.5pt, lab))
  }
  // 纵轴标题（旋转 -90°）
  draw.content(P(20, 175), anchor: "center", text(size: 10pt, rotate(-90deg, reflow: true)[[%]]))
  // 横轴标题
  draw.content(P(300, 346), anchor: "center", text(size: 11pt)[Ligand: Metal Ratio [mol mol-1]])

  // ===================================================================
  // 二、右面板：反应时间 → 1-十二碳烯转化率
  // ===================================================================
  // 绘图区：(609,44)-(1039,287)，x:0~4 h，y:0~30 %
  for gx in (717, 824, 932) {
    draw.line(P(gx, 44), P(gx, 287), stroke: (paint: c-grid, thickness: 0.9pt))
  }
  for gy in (125, 206) {
    draw.line(P(609, gy), P(1039, gy), stroke: (paint: c-grid, thickness: 0.9pt))
  }
  plot-frame(609, 44, 1039, 287)

  // 采样时间像素 x（0、10、20、30 min、1、2、3、4 h）
  let rx = (609, 627, 646, 663, 717, 824, 932, 1039)
  // 三组数据（像素 y，实测）
  let gy-y = (286, 286, 263, 252, 229, 173, 121, 77)
  let yl-y = (284, 273, 260, 255, 224, 178, 116, 85.5)
  let bl-y = (286, 279, 267, 259, 238, 190, 151, 109)
  // 黄色方块：2̄ region
  seq(rx.zip(yl-y).map(((x, y)) => (x, y)), c-yel, thick: 1.8pt)
  // 灰色菱形：3 region
  seq(rx.zip(gy-y).map(((x, y)) => (x, y)), c-gray, thick: 1.8pt)
  // 蓝色圆点：2̲ region
  seq(rx.zip(bl-y).map(((x, y)) => (x, y)), c-blu, thick: 1.8pt)
  for (x, y) in rx.zip(yl-y) { m-square(x, y, c-yel, h: 4.5) }
  for (x, y) in rx.zip(gy-y) { m-diamond(x, y, c-gray, h: 5.5) }
  for (x, y) in rx.zip(bl-y) { m-circle(x, y, c-blu, r: 4.5) }

  // 图例（框内白底 + 三行）
  draw.rect(P(878, 190), P(1028, 272), radius: 8 * u, fill: white, stroke: (paint: c-blk, thickness: 1.2pt))
  // 行 1：黄色方块 + 2（下划线）
  seq(((884, 206), (948, 206)), c-yel, thick: 1.8pt)
  m-square(915, 206, c-yel, h: 4.5)
  draw.content(P(954, 206), anchor: "west", text(size: 10pt)[#underline[2] region])
  // 行 2：灰色菱形 + 3
  seq(((884, 231), (948, 231)), c-gray, thick: 1.8pt)
  m-diamond(915, 231, c-gray, h: 5.5)
  draw.content(P(954, 231), anchor: "west", text(size: 10pt)[3 region])
  // 行 3：蓝色圆点 + 2（上划线）
  seq(((884, 256), (948, 256)), c-blu, thick: 1.8pt)
  m-circle(915, 256, c-blu, r: 4.5)
  draw.content(P(954, 256), anchor: "west", text(size: 10pt)[#overline[2] region])

  // 刻度与标签
  for (yy, lab) in ((287, "0"), (206, "10"), (125, "20"), (44, "30")) {
    draw.line(P(603, yy), P(609, yy), stroke: (paint: c-blk, thickness: 1.2pt))
    draw.content(P(597, yy), anchor: "east", text(size: 10.5pt, lab))
  }
  for (xx, lab) in ((609, "0"), (717, "1"), (824, "2"), (932, "3"), (1039, "4")) {
    draw.line(P(xx, 287), P(xx, 294), stroke: (paint: c-blk, thickness: 1.2pt))
    draw.content(P(xx, 305), anchor: "center", text(size: 10.5pt, lab))
  }
  // 纵轴标题（旋转 -90°）
  draw.content(P(542, 166), anchor: "center", text(size: 10pt, rotate(-90deg, reflow: true)[Conversion of 1-dodecene [%]]))
  // 横轴标题
  draw.content(P(824, 346), anchor: "center", text(size: 11pt)[Reaction time [h]])
})
