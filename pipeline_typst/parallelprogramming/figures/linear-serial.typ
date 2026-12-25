// =====================================================================
// 图 4.4  简单发送-接收代码（阻塞串行版本）的 TAU 跟踪时间线
// 原图：pipeline_typst/parallelprogramming/figures/img/linear-serial.png（? px）
// 48 条时间线轨道：紫色底、阶梯状黄色 MPI 区段、蓝色事件方块；
// 顶部为 TAU 的 TimeLines 窗口标题与黑色时间标尺带。
// =====================================================================
#import "../figkit.typ": *

#let W = 16
#let u = W / 1000
#let H = 532 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.71pt, lang: "en")

#let purple = rgb("#b05ad0")
#let dpurple = rgb("#7a3a9a")
#let yellow = rgb("#ffe000")
#let blueev = rgb("#4a7fd0")
#let maroon = rgb("#7a2a5a")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 532), fill: white, stroke: none)

  // 窗口标题栏
  rc(P(0, 0), P(1000, 14), fill: rgb("#f0f0f0"), stroke: 0.35pt + luma(150))
  tx(P(994, 7), "TimeLines", size: 3.77pt, fill: rgb("#1c3fc4"), anchor: "east")
  // 黑色时间标尺带
  rc(P(0, 14), P(1000, 32), fill: rgb("#080808"), stroke: none)
  for (x, s) in ((40, "8"), (130, "0.001"), (250, "0.005766457"), (420, "0.005374623"), (600, "0.0056726003"), (800, "0.173043"), (940, "0.000000819")) {
    tx(P(x, 23), s, size: 3.77pt, fill: white, anchor: "west")
  }

  // 48 条时间线轨道
  let n = 48
  let y0 = 34
  let rh = (530 - y0) / n
  for r in range(n) {
    let y = y0 + r * rh
    // 背景：左侧亮紫，右侧深紫
    let xst = 150
    let xend = 715 - r * 9.4
    rc(P(30, y), P(xst, y + rh - 0.6), fill: purple, stroke: none)
    rc(P(xst, y), P(xend, y + rh - 0.6), fill: yellow, stroke: none)
    rc(P(xend, y), P(994, y + rh - 0.6), fill: dpurple, stroke: none)
    // 左侧深红区段
    rc(P(122, y), P(150, y + rh - 0.6), fill: maroon, stroke: none)
    // 时间线起点竖线
    ln(P(30, y), P(30, y + rh - 0.6), thick: 0.29pt, fill: luma(130))
    // 蓝色事件方块
    rc(P(xend + 8, y + rh * 0.2), P(xend + 24, y + rh * 0.8), fill: blueev, stroke: 0.29pt + rgb("#1c3fa0"))
    // 白色小圆点
    tx(P(xend + 16, y + rh / 2), "∘", size: 3.53pt, fill: white)
    // 中间黑色细竖线
    ln(P(xend, y), P(xend, y + rh - 0.6), thick: 0.24pt, fill: luma(120))
  }
  // 轨道分隔线
  for r in range(n + 1) {
    let y = y0 + r * rh
    ln(P(30, y), P(994, y), thick: 0.21pt, fill: luma(190))
  }
  ln(P(30, y0), P(30, 530), thick: 0.41pt, fill: luma(120))
})
