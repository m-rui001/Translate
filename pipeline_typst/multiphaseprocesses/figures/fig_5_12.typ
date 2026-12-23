// =====================================================================
// 图 5.12 —— OpenFOAM 与 OpenQBMM 的双向耦合流程示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_12.png（1064×476 px）
//
// 内容：
//   * 四个灰色圆角框构成闭合循环：
//       Eulerian multifluid model → Volume fraction / Phase velocity
//       → Population Balance Model* → Mean diameter (dispersed phase*)
//   * 四支粗黑圆头弧形箭头首尾相接，表示循环迭代；
//   * 左上、左下、右下及顶底处为原图内嵌的说明文字与代码名。
//
// 约定：坐标一律沿用原图像素值（y 向下），由 P(x, y) 换算为画布 cm 坐标。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：1064 : 476，宽 24 cm
#let u = 24 / 1064
#set page(width: 24cm, height: 476 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 14.5pt, fill: rgb("#222222"), lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板
// ---------------------------------------------------------------------
#let c-gray  = rgb("#BBBFC0") // 方框填充的浅灰
#let c-ink   = rgb("#221F20") // 文字与箭头的近黑色
#let c-white = rgb("#FFFFFF")

// 圆角框的圆角半径（原图约 10 px）
#let box-r = 10

// ---------------------------------------------------------------------
// 圆角方框：给定像素包围盒 (x0, y0)~(x1, y1)，灰色填充、无描边
// ---------------------------------------------------------------------
#let gray-box(x0, y0, x1, y1) = {
  draw.rect(
    P(x0, y0),
    P(x1, y1),
    fill: c-gray,
    stroke: none,
    radius: box-r * u,
  )
}

// 方框内的两行居中文字（cy 为方框垂直中心）
#let box-text(cx, cy, line1, line2) = {
  draw.content(P(cx, cy - 13.5), text(line1), anchor: "center")
  draw.content(P(cx, cy + 14.5), text(line2), anchor: "center")
}

// ---------------------------------------------------------------------
// 粗圆头弧形箭头
//   body  : (起点, 控制点1, 控制点2, 终点) 三次 Bézier 曲线
//   barbs : (倒刺1, 尖端, 倒刺2) 折线，构成开口 "V" 形箭头
// 原图线宽约 10 px → 6.4 pt，端点、拐角均为圆头。
// ---------------------------------------------------------------------
#let arrow-stroke = (paint: c-ink, thickness: 6.4pt, cap: "round", join: "round")

#let curved-arrow(body, barbs) = {
  let (p0, p1, p2, p3) = body
  let (b1, tip, b2) = barbs
  draw.bezier(P(..p0), P(..p3), P(..p1), P(..p2), stroke: arrow-stroke)
  draw.line(P(..b1), P(..tip), P(..b2), stroke: arrow-stroke)
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满原图范围并固定画布边界
  draw.rect(P(0, 0), P(1064, 476), fill: c-white, stroke: none)

  // --- 四个灰色圆角框 ---
  // 1. Eulerian multifluid model（上）
  gray-box(417, 64, 643, 151)
  box-text(530, 107.5, [Eulerian multifluid], [model])
  // 2. Mean diameter (dispersed phase*)（左中）
  gray-box(226, 196, 452, 284)
  box-text(339, 240, [Mean diameter], [(dispersed phase\*)])
  // 3. Volume fraction / Phase velocity（右中）
  gray-box(607, 196, 833, 284)
  box-text(720, 240, [Volume fraction], [Phase velocity])
  // 4. Population Balance Model*（下）
  gray-box(417, 325, 643, 412)
  box-text(530, 368.5, [Population Balance], [Model\*])

  // --- 四支弧形箭头（按顺时针方向首尾相接） ---
  // 左上：由 Mean diameter 指向 Eulerian multifluid model
  curved-arrow(((330, 178), (335, 135), (355, 116), (393, 112)), ((369, 100), (394, 112), (382, 134)))
  // 右上：由 Eulerian multifluid model 指向 Volume fraction
  curved-arrow(((666, 108), (700, 114), (722, 132), (730, 171)), ((708, 158), (730, 172), (742, 148)))
  // 右下：由 Volume fraction 指向 Population Balance Model*
  curved-arrow(((726, 303), (722, 330), (700, 352), (665, 365)), ((677, 340), (664, 366), (690, 376)))
  // 左下：由 Population Balance Model* 指向 Mean diameter
  curved-arrow(((395, 369), (365, 357), (342, 342), (326, 310)), ((353, 319), (326, 309), (317, 331)))

  // --- 顶部的求解器名称 ---
  draw.content(P(397, 26), text(weight: "bold")[OpenFOAM], anchor: "center")

  // --- 左上说明（位于箭头左侧） ---
  draw.content(P(97, 73), text[The updated diameters], anchor: "west")
  draw.content(P(97, 100), text[are used to compute], anchor: "west")
  draw.content(P(97, 127), text[the coalescence terms], anchor: "west")

  // --- 左下说明 ---
  draw.content(P(12, 358), text[After updating the moments,], anchor: "west")
  draw.content(P(13, 384), text[the new mean diameter can], anchor: "west")
  draw.content(P(14, 412), text[be computed locally for each], anchor: "west")
  draw.content(P(14, 439), text[population], anchor: "west")

  // --- 右下说明（两条项目符号） ---
  draw.content(P(740, 358), text[• Transfer the phase velocities], anchor: "west")
  draw.content(P(740, 384), text[• Estimate the moments from], anchor: "west")
  draw.content(P(757, 412), text[the volume fractions], anchor: "west")

  // --- 底部的求解器名称 ---
  draw.content(P(676, 452), text(weight: "bold")[OpenQBMM], anchor: "center")
})
