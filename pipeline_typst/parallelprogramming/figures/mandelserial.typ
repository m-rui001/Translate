// =====================================================================
// 图 20.x  Mandelbrot 并行程序的 TAU 时间线（串行版本）
// 原图：pipeline_typst/parallelprogramming/figures/img/mandelserial.png（2590×1496 px）
// 48 条交替橙/紫轨道，左侧阶梯细条，中下部暗青等待带，白色依赖连线，
// 底部粉红色 MPI 调用块。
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
  rc(P(0, 0), P(1000, 24), fill: rgb("#080808"), stroke: none)
  tx(P(994, 12), "TimeLines", size: 3.77pt, fill: rgb("#4a8fd8"), anchor: "east")

  let n = 48
  let y0 = 24
  let rh = (566 - y0) / n
  for r in range(n) {
    let y = y0 + r * rh
    rc(P(0, y), P(1000, y + rh - 0.4), fill: if calc.rem(r, 2) == 0 { orange } else { dpurple }, stroke: none)
    ln(P(0, y + rh - 0.4), P(1000, y + rh - 0.4), thick: 0.35pt, fill: rgb("#3a1a4a"))
  }

  // 左侧阶梯细条
  for r in range(n) {
    let y = y0 + r * rh
    let x = 22 + r * 3.0
    rc(P(x, y + 0.5), P(x + 6, y + rh - 1), fill: yellow, stroke: none)
    ln(P(x + 6, y), P(x + 6, y + rh), thick: 0.24pt, fill: white)
  }
  for r in range(20) {
    let y = y0 + r * rh
    rc(P(278 + r * 5, y + 0.5), P(284 + r * 5, y + rh - 1), fill: orange, stroke: none)
    ln(P(284 + r * 5, y), P(284 + r * 5, y + rh), thick: 0.24pt, fill: white)
  }
  for r in range(22) {
    let y = y0 + (r + 10) * rh
    rc(P(806 + r * 6, y + 0.5), P(813 + r * 6, y + rh - 1), fill: orange, stroke: none)
    ln(P(813 + r * 6, y), P(813 + r * 6, y + rh), thick: 0.24pt, fill: white)
  }
  for r in (42, 43, 44) {
    let y = y0 + r * rh
    rc(P(22, y + 0.5), P(130, y + rh - 1), fill: yellow, stroke: none)
  }

  // 中下部暗青等待带
  for r in (26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41) {
    let y = y0 + r * rh
    let xa = if r < 32 { 330 + (r - 26) * 6 } else { 850 }
    let xb = if r < 32 { 760 + (r - 26) * 6 } else { 995 }
    rc(P(xa, y + 0.5), P(xb, y + rh - 1), fill: teal, stroke: none)
  }
  // 白色消息连线
  for r in range(10, 36) {
    let y = y0 + r * rh
    draw.line(P(284 + r * 5, y + rh / 2), P(640, y0 + 42 * rh), stroke: (paint: white, thickness: 0.29pt))
  }
  for r in range(0, 24) {
    let y = y0 + r * rh
    draw.line(P(22 + r * 6, y + rh / 2), P(645, y0 + 42 * rh), stroke: (paint: white, thickness: 0.29pt))
  }

  // 底部粉/红 MPI 调用块
  rc(P(22, y0 + 45 * rh), P(900, 574), fill: pink, stroke: none)
  for i in range(30) {
    let x = 24 + i * 29
    rc(P(x, y0 + 45 * rh + 2), P(x + 16, 572), fill: if calc.rem(i, 3) == 0 { red } else { rgb("#e8c0c8") }, stroke: none)
  }
  rc(P(880, y0 + 45 * rh), P(1000, 574), fill: teal, stroke: none)
})
