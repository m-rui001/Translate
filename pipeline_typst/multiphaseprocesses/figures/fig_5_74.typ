// =====================================================================
// 图 5.74 —— 自优化小型工厂的软硬件闭环流程（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_74.png（916×420 px）
//
// 内容：
//   * 四个灰色圆角功能块：电脑-01（Labview 和 Matlab）、电脑-02（Visual Basic）、
//     小型工厂、天然气色谱法；
//   * 五条黑色单向箭头：产物的组合（右→左）、设定点（上→下）、
//     产品样品（左→右）、原始 GC 数据（下→上）、进程反馈（左侧折线）；
//   * 坐标沿用原图像素（左上原点，y 向下），P(x,y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：916 px → 14 cm
#let u = 14 / 916
#set page(width: 14cm, height: 420 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型
// ---------------------------------------------------------------------
#let c-gray = rgb("#BBBDC0") // 功能块填充灰
#let c-ink  = rgb("#1A1A1A") // 文字与箭头
#let arrow-stroke = stroke(paint: c-ink, thickness: 0.55pt)

// 单向箭头：箭杆 + 两条翼线（开口箭头），tip 为箭尖
#let arrow(from, tip, wing: 18) = {
  let (ax, ay) = from
  let (bx, by) = tip
  draw.line(P(ax, ay), P(bx, by), stroke: arrow-stroke)
  // Typst 的 calc.atan2(x, y) 返回点 (x, y) 的极角，故先传 dx 再传 dy
  let ang = calc.atan2(bx - ax, by - ay)
  // 原图箭头张角约 50°（半角 25°）、翼长约 18 px
  let w1 = ang + 155deg
  let w2 = ang - 155deg
  draw.line(P(bx, by), P(bx + wing * calc.cos(w1), by + wing * calc.sin(w1)), stroke: arrow-stroke)
  draw.line(P(bx, by), P(bx + wing * calc.cos(w2), by + wing * calc.sin(w2)), stroke: arrow-stroke)
}

// 灰色功能块
#let block(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1), radius: 10 * u, fill: c-gray, stroke: none)

// 居中文字辅助
#let ctext(x, y, size, body) = draw.content(P(x, y), text(size: size, fill: c-ink, body), anchor: "center")

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为原图全幅 916×420
  draw.rect(P(0, 0), P(916, 420), fill: white, stroke: none)

  // --- 四个功能块 ---
  block(131, 12, 345, 155)
  block(688, 12, 902, 155)
  block(131, 264, 345, 406)
  block(688, 264, 902, 406)

  // --- 功能块内文字 ---
  ctext(238, 61, 8pt, [电脑-01])
  ctext(238, 86, 8pt, [使用])
  ctext(238, 111, 7pt, [Labview 和 Matlab])
  ctext(795, 72, 8pt, [电脑-02])
  ctext(795, 97, 9.5pt, [with Visual Basic])
  ctext(238, 335, 11pt, [小型工厂])
  ctext(795, 320, 6pt, [天然气])
  ctext(795, 348, 10pt, [色谱法])

  // --- 箭头：产物的组合（电脑-02 → 电脑-01） ---
  arrow((688, 83), (353, 83))
  ctext(505, 36, 10pt, [产物的])
  ctext(505, 58, 10pt, [组合])

  // --- 箭头：设定点（电脑-01 → 小型工厂） ---
  arrow((238, 155), (238, 256))
  ctext(281, 207, 10pt, [设定点])

  // --- 箭头：产品样品（小型工厂 → 色谱法） ---
  arrow((345, 335), (679, 335))
  ctext(480, 303, 10pt, [产品样品])

  // --- 箭头：原始 GC 数据（色谱法 → 电脑-02） ---
  arrow((795, 264), (795, 160))
  ctext(705, 196, 8pt, [原始 GC])
  ctext(705, 225, 8pt, [数据])

  // --- 左侧反馈折线：小型工厂 → 电脑-01（进程） ---
  draw.line(P(131, 335), P(73, 335), P(73, 83), stroke: arrow-stroke)
  arrow((73, 83), (124, 83))
  draw.content(P(8, 200), text(size: 8pt, fill: c-ink)[进程#super[#text(size: 4pt)[yes]]], anchor: "west")
})
