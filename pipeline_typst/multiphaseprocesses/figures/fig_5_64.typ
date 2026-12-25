// =====================================================================
// 图 5.64（局部裁切）—— 优化问题的约束条件 (5.53c)(5.53d) 与
//   三维目标函数曲面的上半部分（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_64.png（1062×318 px）
// 说明：原图是书页局部截图：
//   - 上方两行公式：G(y_m, u) ≤ 0  (5.53c)；u^L ≤ u ≤ u^U.  (5.53d)
//   - 下方为三维曲面图的上半截（页面底边把图截断），可见灰色透视网格框、
//     一条竖直目标轴 J 及黄/橙/青绿色目标函数曲面，曲面上有一红点标记。
// 坐标：沿用原图像素坐标（左上原点，y 向下），P(x, y) 换算到画布 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 16 / 1062
#set page(width: 16cm, height: 318 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.73pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板 -------------------------
#let c-bg    = rgb("#FFFFFF")
#let c-ink   = rgb("#111111")
#let c-gray  = rgb("#B0B0B0")       // 三维坐标框线
#let c-axis  = rgb("#555555")       // 左侧 J 轴
#let c-yel   = rgb("#F5DE6A")       // 曲面主色（亮黄）
#let c-yel2  = rgb("#F6CF4E")       // 曲面橙色区
#let c-oran  = rgb("#F2A93B")       // 曲面边缘橙
#let c-cyan  = rgb("#35B9C9")       // 曲面左下青色
#let c-green = rgb("#7CCB8B")       // 曲面青绿过渡
#let c-red   = rgb("#E0201E")       // 曲面上红点

// 曲面顶部轮廓采样点（x, y）：自左下斜升至拱顶，再降至右端
#let surf-top = (
  (98, 318), (130, 295), (160, 276), (180, 266), (200, 255), (220, 245),
  (240, 235), (260, 228), (280, 221), (300, 215), (320, 210), (340, 208),
  (360, 210), (380, 218), (400, 230), (420, 249), (440, 275), (447, 290),
  (447, 318),
)

#canvas({
  // 固定画布边界
  draw.rect(P(0, 0), P(1062, 318), fill: c-bg, stroke: none)

  // ===================================================================
  // 1) 上方两行公式与编号
  // ===================================================================
  // 式 (5.53c)：G(y_m, u) ≤ 0
  draw.content(P(490, 27), anchor: "center",
    text(font: ("Times New Roman",), weight: "bold", size: 7.16pt, fill: c-ink)[
      G(y#sub[m], u) ≤ 0
    ])
  draw.content(P(1047, 25), anchor: "east",
    text(font: ("Times New Roman",), size: 7.44pt, fill: c-ink)[(5.53c)])
  // 式 (5.53d)：u^L ≤ u ≤ u^U.
  draw.content(P(483, 84), anchor: "center",
    text(font: ("Times New Roman",), weight: "bold", size: 7.16pt, fill: c-ink)[
      u#super[L] ≤ u ≤ u#super[U].
    ])
  draw.content(P(1047, 88), anchor: "east",
    text(font: ("Times New Roman",), size: 7.44pt, fill: c-ink)[(5.53d)])

  // ===================================================================
  // 2) 三维坐标框（灰色透视网格，下半部被页面裁切）
  // ===================================================================
  let wire = (paint: c-gray, thickness: 1.0pt)
  // 顶部屋面两条斜边（后上角 → 左前上角 / 右前上角）
  draw.line(P(269, 150), P(31, 212), stroke: wire)
  draw.line(P(269, 150), P(451, 240), stroke: wire)
  // 左侧近端斜边（后上角 → 左下方）
  draw.line(P(269, 150), P(27, 276), stroke: wire)
  // 竖直网格线（背面与侧面）
  draw.line(P(31, 212), P(31, 318), stroke: wire)      // 左前竖轴
  draw.line(P(110, 191), P(110, 318), stroke: wire)
  draw.line(P(190, 170), P(190, 318), stroke: wire)
  draw.line(P(269, 150), P(269, 318), stroke: wire)     // 后中竖线
  draw.line(P(330, 186), P(330, 318), stroke: wire)
  draw.line(P(390, 202), P(390, 318), stroke: wire)
  draw.line(P(451, 240), P(451, 318), stroke: wire)     // 右前竖轴
  // 左侧 J 轴：略深的竖线（自顶部向下，被截断）
  draw.line(P(31, 214), P(31, 318), stroke: (paint: c-axis, thickness: 1.6pt))
  // 轴标签 J（斜体）
  draw.content(P(16, 292), anchor: "center",
    text(font: ("Times New Roman",), style: "italic", size: 6.87pt, fill: c-ink)[J])

  // ===================================================================
  // 3) 目标函数曲面（下半部截断，仅画可见部分）
  // ===================================================================
  // 主曲面：亮黄色
  draw.line(..surf-top.map(p => P(p.at(0), p.at(1))), close: true, fill: c-yel, stroke: none)
  // 左侧青色/绿色过渡带（沿曲面左坡）
  let left-cyan = (
    (98, 318), (130, 295), (160, 276), (172, 274), (180, 318),
  )
  draw.line(..left-cyan.map(p => P(p.at(0), p.at(1))), close: true, fill: c-cyan.transparentize(25%), stroke: none)
  let left-green = (
    (135, 292), (160, 276), (181, 266), (200, 255), (206, 318), (155, 318),
  )
  draw.line(..left-green.map(p => P(p.at(0), p.at(1))), close: true, fill: c-green.transparentize(55%), stroke: none)
  // 中左部橙色带
  let mid-oran = (
    (180, 266), (200, 255), (220, 245), (240, 235), (262, 228), (256, 262),
    (250, 318), (196, 318),
  )
  draw.line(..mid-oran.map(p => P(p.at(0), p.at(1))), close: true, fill: c-oran.transparentize(58%), stroke: none)
  // 拱顶中央的浅色高光区（偏白黄）
  let hi = (
    (268, 226), (300, 215), (330, 208), (360, 210), (382, 219), (368, 252),
    (340, 292), (320, 318), (270, 318), (262, 268),
  )
  draw.line(..hi.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#FFF2C4").transparentize(42%), stroke: none)
  // 右侧橙色收边带
  let right-oran = (
    (382, 219), (400, 230), (420, 249), (440, 275), (447, 290), (447, 318),
    (410, 318), (405, 272),
  )
  draw.line(..right-oran.map(p => P(p.at(0), p.at(1))), close: true, fill: c-oran.transparentize(42%), stroke: none)
  // 底部（截断边附近）的橙黄过渡
  let bot-oran = (
    (230, 318), (250, 300), (300, 288), (350, 288), (390, 300), (400, 318),
  )
  draw.line(..bot-oran.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#F6B84A").transparentize(45%), stroke: none)
  // 曲面边缘细线（淡橙，勾出上轮廓）
  for i in range(1, surf-top.len()) {
    draw.line(P(surf-top.at(i - 1).at(0), surf-top.at(i - 1).at(1)),
      P(surf-top.at(i).at(0), surf-top.at(i).at(1)),
      stroke: (paint: c-oran.transparentize(55%), thickness: 0.8pt))
  }
  // 曲面上的红色标记点
  draw.circle(P(301, 241), radius: 2.4 * u, fill: c-red, stroke: none)
})
