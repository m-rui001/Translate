// =====================================================================
// 图 3.14 —— 支化分子热力学性质的预测流程（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_14.png（876×540 px）
//
// 内容：六个圆角矩形框 + 五支开放式（V 形箭头）流向箭头。
//   上排：Experiments with Linear Molecules / Molecular Architecture
//   中排：Model Parameters / Architecture Parameters
//   下排：Model Framework LCT+CALM → Prediction of Thermodynamic Properties
//        of Branched Molecules
//
// 坐标沿用原图像素（左上为原点，y 向下），由 P(x, y) 换算到画布坐标（cm）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：876 : 540，宽 20 cm
#let u = 20 / 876
#set page(width: 20cm, height: 540 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 14pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 原图像素长度 → Typst 长度
#let L(px) = px * u * 1cm

#let c-ink = rgb("#1A1A1A") // 线条与文字（近黑色）

// ---------------------------------------------------------------------
// 通用构件
// ---------------------------------------------------------------------
// 圆角矩形框（白底黑边）：坐标以原图像素给出
#let box(x0, y0, x1, y1) = {
  draw.rect(
    P(x0, y0),
    P(x1, y1),
    radius: 12 * u,
    fill: white,
    stroke: stroke(paint: c-ink, thickness: L(2.6)),
  )
}

// 框内居中文字：lines 为各行内容数组，逐行绘制，行距 28 px（原图）
#let box-text(cx, cy, lines) = {
  let sp = 28 // 行距（px）
  let n = lines.len()
  for (i, line) in lines.enumerate() {
    let y = cy + (i - (n - 1) / 2) * sp
    draw.content(P(cx, y), anchor: "center", text(size: L(22), fill: c-ink, line))
  }
}

// 开放式箭头：自 (x0, y0) 直线至箭尖 (x1, y1)，再在箭尖画两条向后张开的翼线
//   wing-len：翼沿箭头方向回退的长度；wing-hw：两翼半宽（均以像素计）
#let open-arrow(x0, y0, x1, y1, wing-len: 26, wing-hw: 20) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let stroke-col = stroke(paint: c-ink, thickness: L(3.4))
  // 箭杆（止于箭尖）
  draw.line(P(x0, y0), P(x1, y1), stroke: stroke-col)
  // 两翼：自箭尖向后回退 wing-len，并向两侧偏出 wing-hw
  let bx = x1 - ux * wing-len
  let by = y1 - uy * wing-len
  draw.line(P(x1, y1), P(bx - uy * wing-hw, by + ux * wing-hw), stroke: stroke-col)
  draw.line(P(x1, y1), P(bx + uy * wing-hw, by - ux * wing-hw), stroke: stroke-col)
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满整张原图范围，固定画布边界
  draw.rect(P(0, 0), P(876, 540), fill: white, stroke: none)

  // --- 六个圆角矩形框 ---
  // 上排
  box(11, 10, 217, 119)
  box(336, 10, 542, 119)
  // 中排
  box(11, 222, 217, 330)
  box(336, 222, 542, 330)
  // 下排
  box(175, 420, 382, 529)
  box(532, 420, 864, 529)

  // --- 框内文字 ---
  box-text(114, 64, ([Experiments with], [Linear Molecules]))
  box-text(439, 64, ([Molecular], [Architecture]))
  box-text(114, 276, ([Model], [Parameters]))
  box-text(439, 276, ([Architecture], [Parameters]))
  box-text(278, 474, ([Model], [Framework], [LCT+CALM]))
  box-text(698, 474, ([Prediction of Thermodynamic], [Properties of Branched], [Molecules]))

  // --- 五支箭头 ---
  // 上排两框 → 中排两框（竖直向下）
  open-arrow(114, 139, 114, 198)
  open-arrow(439, 139, 439, 198)
  // 中排两框 → Model Framework 框（竖直向下）
  open-arrow(200, 346, 200, 405)
  open-arrow(360, 346, 360, 405)
  // Model Framework → Prediction 框（水平向右）
  open-arrow(403, 478, 512, 478)
})
