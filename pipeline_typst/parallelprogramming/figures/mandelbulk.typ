// =====================================================================
// 图 20.x  Mandelbrot 并行程序的 TAU 时间线（批量发送版本）
// 原图：pipeline_typst/parallelprogramming/figures/img/mandelbulk.png（2586×1500 px）
// 48 条轨道交替为橙色与深紫色；左侧阶梯状细条、暗青色等待带、白色消息连线，
// 底部为粉/红色 MPI 调用块。
// =====================================================================
#import "../figkit.typ": *

#let W = 16
#let u = W / 1000
#let H = 580 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.71pt, lang: "en")

#let orange = rgb("#e89030")
#let dpurple = rgb("#5a2a6a")
#let teal = rgb("#2a6a7a")
#let pink = rgb("#d88a9a")
#let red = rgb("#c05a6a")
#let yellow = rgb("#f0c040")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 580), fill: white, stroke: none)

  // 顶部黑带与标题
  rc(P(0, 0), P(1000, 24), fill: rgb("#080808"), stroke: none)
  tx(P(994, 12), "TimeLines", size: 3.77pt, fill: rgb("#4a8fd8"), anchor: "east")

  let n = 48
  let y0 = 24
  let rh = (566 - y0) / n
  for r in range(n) {
    let y = y0 + r * rh
    rc(P(0, y), P(1000, y + rh - 0.4), fill: if calc.rem(r, 2) == 0 { orange } else { dpurple }, stroke: none)
    // 细紫色分隔
    ln(P(0, y + rh - 0.4), P(1000, y + rh - 0.4), thick: 0.35pt, fill: rgb("#3a1a4a"))
  }

  // 左侧阶梯状白色竖线/黄色小条
  for r in range(n) {
    let y = y0 + r * rh
    let x = 22 + r * 3.2
    rc(P(x, y + 0.5), P(x + 7, y + rh - 1), fill: yellow, stroke: none)
    ln(P(x + 7, y), P(x + 7, y + rh), thick: 0.24pt, fill: white)
    ln(P(x, y), P(x, y + rh), thick: 0.24pt, fill: white)
  }
  // 三组阶梯（x≈22、x≈270、x≈800 起）
  for (r0, x0) in ((0, 270), (0, 800)) {
    // 其他列的黄色阶梯只覆盖若干行
  }
  for r in range(16) {
    let y = y0 + r * rh
    rc(P(270 + r * 5, y + 0.5), P(276 + r * 5, y + rh - 1), fill: orange, stroke: none)
    ln(P(276 + r * 5, y), P(276 + r * 5, y + rh), thick: 0.24pt, fill: white)
  }
  for r in range(14) {
    let y = y0 + (r + 6) * rh
    rc(P(806 + r * 7, y + 0.5), P(813 + r * 7, y + rh - 1), fill: orange, stroke: none)
    ln(P(813 + r * 7, y), P(813 + r * 7, y + rh), thick: 0.24pt, fill: white)
  }
  for r in range(10) {
    let y = y0 + (r + 17) * rh
    rc(P(800 + r * 5, y + 0.5), P(807 + r * 5, y + rh - 1), fill: orange, stroke: none)
    ln(P(807 + r * 5, y), P(807 + r * 5, y + rh), thick: 0.24pt, fill: white)
  }
  // 底部两行黄色阶梯
  for r in (42, 43, 44) {
    let y = y0 + r * rh
    rc(P(22, y + 0.5), P(130, y + rh - 1), fill: yellow, stroke: none)
  }

  // 暗青色等待带（若干行中段）
  for r in (19, 20, 30, 31, 32, 33, 34, 35, 36, 37, 39, 40, 41) {
    let y = y0 + r * rh
    let xa = if r < 25 { 296 + (r - 19) * 4 } else { 850 }
    let xb = if r < 25 { 590 + (r - 19) * 4 } else { 995 }
    rc(P(xa, y + 0.5), P(xb, y + rh - 1), fill: teal, stroke: none)
  }
  // 白色消息连线（从阶梯向右下斜线汇聚到 x≈660、x≈420 的底端）
  for r in range(8, 34) {
    let y = y0 + r * rh
    draw.line(P(276 + r * 5, y + rh / 2), P(640, y0 + 40 * rh), stroke: (paint: white, thickness: 0.29pt))
  }
  for r in range(0, 20) {
    let y = y0 + r * rh
    draw.line(P(22 + r * 6.5, y + rh / 2), P(640, y0 + 40 * rh), stroke: (paint: white, thickness: 0.29pt))
  }
  // 白色长斜线（x≈600,y≈200 → 底 x≈680）
  draw.line(P(600, y0 + 18 * rh), P(660, y0 + 44 * rh), stroke: (paint: white, thickness: 0.29pt))

  // 底部粉/红色 MPI 调用块
  rc(P(22, y0 + 45 * rh), P(900, 574), fill: pink, stroke: none)
  for i in range(30) {
    let x = 24 + i * 29
    rc(P(x, y0 + 45 * rh + 2), P(x + 16, 572), fill: if calc.rem(i, 3) == 0 { red } else { rgb("#e8c0c8") }, stroke: none)
  }
  rc(P(880, y0 + 45 * rh), P(1000, 574), fill: teal, stroke: none)
})
