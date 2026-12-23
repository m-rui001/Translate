// =====================================================================
// 图 5.67 —— 稳态辨识 / 偏差-梯度修正的迭代回路框图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_67.png（910×508 px）
//
// 内容：四个灰色圆角框 + 细黑折线箭头，构成顺时针迭代回路
//   Process → Steady-state identification and Data reconciliation
//   → Compute bias- and gradient-modifiers → Formulate and solve
//     modifier adaption problem → Process
// 回路各支路上标注迭代变量 y_p^k、ε_J,ε_G、ψ_J^k,ψ_G^k、u^{k+1}、u^k；
// 右下支路（u^k）带一条断裂波纹符号，表示信号断开。
//
// 约定：坐标沿用原图像素值（y 向下），由 P(x, y) 换算为画布 cm 坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：910 : 508，宽 24 cm
#let u = 24 / 910
#set page(width: 24cm, height: 508 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 17.2pt, fill: rgb("#221F20"), lang: "zh", region: "cn")
#set math.equation(numbering: none)

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 样式常量
// ---------------------------------------------------------------------
#let c-gray = rgb("#BBBFC0") // 圆角框填充
#let c-ink  = rgb("#221F20") // 文字与连线
#let line-stroke = (paint: c-ink, thickness: 1.15pt, cap: "round", join: "round")
#let box-r = 10 // 圆角半径（px）

// 灰色圆角方框（像素包围盒）
#let gray-box(x0, y0, x1, y1) = draw.rect(
  P(x0, y0),
  P(x1, y1),
  fill: c-gray,
  stroke: none,
  radius: box-r * u,
)

// 折线箭头：`pts` 为折线顶点，最后一段末端加开口箭头
//   tip：箭头尖点；b1 / b2：两侧倒刺端点
#let poly-arrow(pts, tip, b1, b2) = {
  draw.line(..pts.map(p => P(..p)), stroke: line-stroke)
  draw.line(P(..b1), P(..tip), P(..b2), stroke: line-stroke)
}

// 断裂波纹符号：一条自右上向左下弯折的 S 形细线，水平平移 dx 再画一遍
#let break-wave(x, dx) = {
  for off in (0, dx) {
    // 两次三次 Bézier 拼出 S 形：上段左弯，下段右弯
    draw.bezier(
      P(x + off, 409),
      P(x + off - 1, 432),
      P(x + off - 13, 419),
      P(x + off - 13, 428),
      stroke: (paint: c-ink, thickness: 1.3pt, cap: "round"),
    )
    draw.bezier(
      P(x + off - 1, 432),
      P(x + off - 5, 457),
      P(x + off + 11, 436),
      P(x + off + 9, 448),
      stroke: (paint: c-ink, thickness: 1.3pt, cap: "round"),
    )
  }
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满原图范围并固定画布边界
  draw.rect(P(0, 0), P(910, 508), fill: white, stroke: none)

  // --- 四个灰色圆角框 ---
  gray-box(317, 13, 595, 134) // 上：Compute bias- and gradient-modifiers
  gray-box(12, 191, 291, 313) // 左：Steady-state identification and Data reconciliation
  gray-box(618, 191, 896, 313) // 右：Formulate and solve modifier adaption problem
  gray-box(316, 373, 595, 494) // 下：Process

  // 框内文字（均居中排布）
  draw.content(P(456, 73.5 - 15), text[Compute bias- and], anchor: "center")
  draw.content(P(456, 73.5 + 15), text[gradient-modifiers], anchor: "center")

  draw.content(P(151.5, 252 - 14), text[Steady-state identification], anchor: "center")
  draw.content(P(151.5, 252 + 14), text[and Data reconciliation], anchor: "center")

  draw.content(P(757, 252 - 30), text[Formulate and solve], anchor: "center")
  draw.content(P(757, 252), text[modifier adaption], anchor: "center")
  draw.content(P(757, 252 + 29), text[problem], anchor: "center")

  draw.content(P(455.5, 433.5), text[Process], anchor: "center")

  // --- 回路连线（逆时针/顺时针绕行，箭头指向下一环节） ---
  // 左上支路：左侧框顶 → 上框左侧（y_p^k）
  poly-arrow(((150, 184), (150, 76), (311, 76)), (311, 76), (302.5, 69), (302.5, 83.5))
  // 右上支路：上框右侧 → 右侧框顶（ε_J,ε_G / ψ_J^k,ψ_G^k）
  poly-arrow(((606, 76), (769, 76), (769, 186)), (769, 186), (761, 178.5), (777, 178.5))
  // 右下支路：右侧框底 → 下框（Process）右侧（u^{k+1} → u^k，带断裂波纹）
  poly-arrow(((769, 315), (769, 430), (607, 430)), (607, 430), (616, 422.5), (616, 437.5))
  // 左支路：下框左侧 → 左侧框底（带向上箭头）
  poly-arrow(((316, 430), (150, 430), (150, 320)), (150, 320), (142, 328), (158, 328))

  // 右下支路中部的断裂波纹（两条并排的 S 形细线，横跨水平连线）
  break-wave(680, 9)

  // --- 迭代变量标注（数学斜体，与原图一致） ---
  // y_p^k：位于左上支路上方
  // （原图希腊字母与上下标为正体，变量 y、u 为斜体）
  // （原图中变量为斜体，上下标为正体无衬线；故上下标用引号字符串按正文字体排）
  draw.content(P(258, 61), text(size: 20pt, $y_("p")^("k")$), anchor: "center")
  // ε_J, ε_G（右上支路上方）与 ψ_J^k, ψ_G^k（右上支路下方）
  draw.content(P(676, 59), text(size: 20pt, $epsilon_("J"), epsilon_("G")$), anchor: "center")
  draw.content(P(684, 96), text(size: 20pt, $psi_("J")^("k"), psi_("G")^("k")$), anchor: "center")
  // u^{k+1}：右侧竖直支路右方
  draw.content(P(774, 332), text(size: 20pt, $u^("k+1")$), anchor: "west")
  // u^k：右下水平支路上方（箭头右侧）
  draw.content(P(611, 414), text(size: 20pt, $u^("k")$), anchor: "west")
})
