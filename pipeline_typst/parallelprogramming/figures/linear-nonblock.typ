// =====================================================================
// 图 4.12  相邻处理器间非阻塞发送的 TAU 跟踪时间线
// 原图：pipeline_typst/parallelprogramming/figures/img/linear-nonblock.png
// 48 条时间线轨道：暗红底，阶梯状黄色区段、蓝色/红色事件块与右侧紫色区段；
// 白色斜线为消息依赖连线。
// =====================================================================
#import "../figkit.typ": *

#let W = 16
#let u = W / 1000
#let H = 502 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.71pt, lang: "en")

#let maroon = rgb("#8a2030")
#let yellow = rgb("#ffd800")
#let blueev = rgb("#5a5fd0")
#let red = rgb("#e02020")
#let purple = rgb("#9a4ac0")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 502), fill: white, stroke: none)

  // 标题栏与黑带
  rc(P(0, 0), P(1000, 13), fill: rgb("#f0f0f0"), stroke: 0.35pt + luma(150))
  tx(P(994, 6), "TimeLines", size: 3.77pt, fill: rgb("#1c3fc4"), anchor: "east")
  rc(P(0, 13), P(1000, 33), fill: rgb("#080808"), stroke: none)

  let n = 48
  let y0 = 35
  let rh = (500 - y0) / n
  for r in range(n) {
    let y = y0 + r * rh
    rc(P(8, y), P(994, y + rh - 0.5), fill: maroon, stroke: none)
    // 左侧白色小标记
    rc(P(220, y + 1), P(228, y + rh - 1.5), fill: rgb("#f0f0f0"), stroke: none)
    // 阶梯状黄/蓝/红区段
    let dx = r * 2.2
    rc(P(298 + dx, y), P(428 + dx, y + rh - 0.5), fill: yellow, stroke: none)
    rc(P(430 + dx, y), P(452 + dx, y + rh - 0.5), fill: blueev, stroke: none)
    rc(P(454 + dx, y), P(498 + dx, y + rh - 0.5), fill: red, stroke: none)
    // 红色区段右端白圈
    draw.circle(P(500 + dx, y + rh / 2 - 0.2), radius: 1.6 * u, fill: white, stroke: 0.24pt + luma(60))
    // 右侧紫色区段
    rc(P(520 + dx * 2, y), P(994, y + rh - 0.5), fill: purple, stroke: none)
    // 白色依赖连线（从圆圈向右下/右上延伸）
    if calc.rem(r, 1) == 0 {
      let x1 = 500 + dx
      let x2 = 680 + r * 5
      let yy = y0 + (calc.rem(r + 12, n)) * rh
      draw.line(P(x1, y + rh / 2), P(x2, yy + rh / 2), stroke: (paint: rgb("#f0f0f0"), thickness: 0.24pt))
    }
  }
  for r in range(n + 1) {
    let y = y0 + r * rh
    ln(P(8, y), P(994, y), thick: 0.21pt, fill: luma(190))
  }
})
