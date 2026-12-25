// =====================================================================
// 图 17.3  并行执行期间线程的创建与删除（fork-join 模型）
// 原图：pipeline_typst/parallelprogramming/figures/fork-join.png（7613×1586 px）
// 红色主线 = 主线程；蓝色折线 = 派生的工作线程；绿色 = 并行区域内产生的子任务。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 1000
#let H = 208 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.42pt, lang: "en")

#let red = rgb("#c00000")
#let blue = rgb("#1f4fbf")
#let green = rgb("#00a000")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 208), fill: white, stroke: none)

  // 顶部时间线分隔与文字
  ln(P(0, 65), P(1000, 65), thick: 0.77pt)
  for x in (180, 545, 720, 900) {
    ln(P(x, 40), P(x, 100), thick: 0.77pt)
  }
  tx(P(90, 30), "sequential", size: 9.94pt)
  tx(P(360, 30), "parallel", size: 9.94pt)
  tx(P(632, 30), "sequential", size: 9.94pt)
  tx(P(810, 30), "parallel", size: 9.94pt)

  // 主线程红线（贯穿全图，末端箭头）
  ln(P(0, 152), P(990, 152), thick: 2.48pt, fill: red, arrow: true, scale: 0.8)

  // 第一个并行区域（180–545）
  // 红色上边界（派生主线程）
  poly((P(180, 152), P(220, 95), P(510, 95), P(545, 152)), thick: 2.48pt, fill: red)
  // 蓝色工作线程
  poly((P(180, 152), P(220, 110), P(510, 110), P(545, 152)), thick: 2.48pt, fill: blue)
  poly((P(180, 152), P(220, 122), P(425, 122), P(545, 152)), thick: 2.48pt, fill: blue)
  // 底部蓝线
  poly((P(180, 152), P(220, 165), P(425, 165), P(545, 152)), thick: 2.48pt, fill: blue)
  // 内部绿色小任务框
  poly((P(360, 160), P(372, 142), P(438, 142), P(450, 160), P(438, 178), P(372, 178)), thick: 1.93pt, fill: green, close: true)

  // 第二个并行区域（720–900）
  poly((P(720, 152), P(755, 88), P(865, 88), P(900, 152)), thick: 2.48pt, fill: red)
  poly((P(720, 152), P(755, 102), P(865, 102), P(900, 152)), thick: 2.48pt, fill: blue)
  poly((P(720, 152), P(755, 114), P(865, 114), P(900, 152)), thick: 2.48pt, fill: blue)
  poly((P(720, 152), P(755, 126), P(865, 126), P(900, 152)), thick: 2.48pt, fill: blue)
  poly((P(720, 152), P(755, 168), P(865, 168), P(900, 152)), thick: 2.48pt, fill: blue)
})
