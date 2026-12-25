// =====================================================================
// 图 19.1  循环内部与外部并行代码的执行
// 原图：pipeline_typst/parallelprogramming/figures/parallel-do.png（4621×3955 px）
// 4 个线程（列）并行执行 code1、code2、code3；每列处理一个循环区间。
// =====================================================================
#import "../figkit.typ": *

#let W = 12
#let u = W / 1000
#let H = 856 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.53pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 856), fill: white, stroke: none)

  let xs = (105, 343, 585, 800)
  // 顶部进入箭头
  ln(P(105, 0), P(105, 155), thick: 1.06pt, arrow: true, scale: 0.9)
  // 顶层横线
  ln(P(105, 190), P(800, 190), thick: 0.97pt)

  // 三条阶段横线与向下箭头
  let ys = (190, 350, 520, 700)
  for j in (1, 2) {
    // 阶段 1：code1
    for (i, x) in xs.enumerate() {
      ln(P(x, ys.at(0)), P(x, ys.at(1) - 5), thick: 0.97pt, arrow: true, scale: 0.85)
      let dy = if calc.rem(i, 2) == 0 { 45 } else { 78 }
      tx(P(x + 95, ys.at(0) + dy), "code1", size: 9.72pt)
    }
    ln(P(105, ys.at(1)), P(800, ys.at(1)), thick: 0.97pt)
  }
  // 重新逐阶段绘制，避免循环嵌套错误
  // 阶段 code1 的标签位置（第一遍循环已画横线与箭头；下面覆盖画标签与后续阶段）
  for (i, x) in xs.enumerate() {
    let dy = if calc.rem(i, 2) == 0 { 45 } else { 78 }
    // 覆盖背景，避免重复标签重叠
    rc(P(x + 5, ys.at(0) + dy - 22), P(x + 150, ys.at(0) + dy + 12), fill: white, stroke: none)
    tx(P(x + 78, ys.at(0) + dy), "code1", size: 9.72pt)
  }

  // 阶段 2：code2 + 区间
  for (i, x) in xs.enumerate() {
    ln(P(x, ys.at(1)), P(x, ys.at(2) - 5), thick: 0.97pt, arrow: true, scale: 0.85)
    tx(P(x + 78, ys.at(1) + 68), "code2", size: 9.72pt)
    let rng = if i == 0 { "1:n" } else if i == 1 { "n+1:2n" } else if i == 2 { "2n+1:3n" } else { "3n+1:4n" }
    tx(P(x + 78, ys.at(1) + 122), rng, size: 9.72pt)
  }
  ln(P(105, ys.at(2)), P(800, ys.at(2)), thick: 0.97pt)

  // 阶段 3：code3
  for (i, x) in xs.enumerate() {
    ln(P(x, ys.at(2)), P(x, ys.at(3) - 5), thick: 0.97pt, arrow: true, scale: 0.85)
    let dy = if calc.rem(i, 2) == 0 { 55 } else { 90 }
    tx(P(x + 78, ys.at(2) + dy), "code3", size: 9.72pt)
  }
  ln(P(105, ys.at(3)), P(800, ys.at(3)), thick: 0.97pt)
  // 底部出口箭头
  ln(P(105, ys.at(3)), P(105, 850), thick: 1.06pt, arrow: true, scale: 0.9)
})
