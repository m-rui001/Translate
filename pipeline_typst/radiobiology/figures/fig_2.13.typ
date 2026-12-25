// =====================================================================
// 图 2.13 —— 核素图（Segrè 图）：稳定核素带、衰变模式颜色、核素盒示例、图例
// 原图：fig_2.13.png（934×631 px）
// 纯 CeTZ 示意：色带网格近似核素带、Z/N 轴与幻数标注、右侧核素盒表、底部图例。
// 说明：密集核素格点作示意性简化，不逐格精确。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 631
#let wcm = 15
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let yellow = rgb("#f5d33f")
#let green = rgb("#2fae5a")
#let red = rgb("#e07a7a")
#let blue = rgb("#6fa8c8")
#let orange = rgb("#f0a030")
#let dark = rgb("#2b2b2b")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 主图：核素带（左下到右上斜带） ============
  // 用许多小方块按斜带排列：稳定核素黑点，其他颜色表示衰变模式
  // 带轴线 y = 520 - 0.47 * x (屏幕坐标)
  let steps = 74
  for i in range(steps) {
    let t = i / (steps - 1)
    let cx = 55 + t * 560
    let cy = 520 - t * 440
    // 带半宽随 t 略变
    let half = 12 + 16 * calc.sin(t * calc.pi) + 6 * t
    let nrow = int(half * 2 / 5.0)
    for r in range(nrow + 1) {
      let yy = cy - half + r * 5.0
      let col = blue
      let frac = (yy - (cy - half)) / (2 * half)
      if frac < 0.25 {
        col = yellow
      } else if frac < 0.55 {
        col = red
      } else if frac > 0.9 {
        col = green
      } else {
        col = blue
      }
      // 少量橙/黄点缀（上缘）
      if r == 0 or r == 1 {
        col = if calc.rem(i + r, 5) == 0 { orange } else { yellow }
      }
      // 稳定核素黑点：带中部
      if r == int(nrow * 0.62) {
        col = dark
      }
      draw.rect(P(cx, yy + 3), P(cx + 5, yy), fill: col, stroke: none)
    }
  }

  // 坐标轴（左上）
  draw.line(P(110, 235), P(110, 105), stroke: 1.8pt)
  draw.line(P(110, 105), P(102, 118), stroke: 1.8pt)
  draw.line(P(110, 105), P(118, 118), stroke: 1.8pt)
  draw.line(P(110, 235), P(280, 235), stroke: 1.8pt)
  draw.line(P(280, 235), P(267, 228), stroke: 1.8pt)
  draw.line(P(280, 235), P(267, 242), stroke: 1.8pt)
  T(128, 78, [质子数], size: 10pt, anchor: "west")
  T(138, 96, [(Z)], size: 10pt, anchor: "west")
  T(160, 270, [中子数], size: 10pt, anchor: "west")
  T(190, 288, [(N)], size: 10pt, anchor: "west")

  // 幻数标注
  T(95, 180, [N=28], size: 8pt)
  draw.line(P(120, 190), P(140, 255), stroke: 0.8pt)
  T(180, 482, [Z=20 钙], size: 8pt)
  draw.line(P(150, 472), P(132, 462), stroke: 0.8pt)
  T(275, 170, [铅 Z=82], size: 8pt)
  draw.line(P(350, 172), P(430, 190), stroke: (paint: red, thickness: 1pt))
  T(505, 225, [N=126], size: 8pt)
  draw.line(P(500, 218), P(500, 195), stroke: (paint: red, thickness: 1pt))
  T(490, 30, [a], size: 13pt, weight: "bold", anchor: "west")

  // ============ 右侧核素盒示例 ============
  T(700, 160, [核素盒结构示例], size: 11pt, anchor: "west")
  T(926, 160, [b], size: 13pt, weight: "bold", anchor: "east")

  // 盒结构：2 列 x 3 行，每格 100×70
  // 行 1
  // Th 232（黄）
  draw.rect(P(735, 180), P(830, 245), fill: rgb("#f2e39a"), stroke: none)
  draw.rect(P(735, 180), P(830, 200), fill: dark, stroke: none)
  T(782, 190, [Th 232], size: 9pt, fill: white)
  T(782, 212, [100], size: 7pt)
  T(782, 225, [1.40·10¹⁰ a], size: 7pt)
  // Ac 226（黄）
  draw.rect(P(832, 180), P(927, 245), fill: rgb("#f2e39a"), stroke: none)
  draw.rect(P(832, 180), P(927, 200), fill: red, stroke: none)
  T(880, 190, [Ac 226], size: 9pt, fill: white)
  T(880, 212, [29.37 h], size: 7pt)

  // 行 2：Ra 225（蓝），Bi 207（红）
  draw.rect(P(735, 247), P(830, 312), fill: rgb("#9fd0e0"), stroke: none)
  draw.rect(P(735, 247), P(830, 267), fill: blue, stroke: none)
  T(782, 257, [Ra 225], size: 9pt, fill: white)
  T(782, 281, [14.9 d], size: 7pt)
  T(782, 293, [β: 0.3; 40], size: 6pt)
  draw.rect(P(832, 247), P(927, 312), fill: rgb("#e0a0a0"), stroke: none)
  draw.rect(P(832, 247), P(927, 267), fill: red, stroke: none)
  T(880, 257, [Bi 207], size: 9pt, fill: white)
  T(880, 279, [31.55 a], size: 7pt)
  T(880, 293, [EC, β⁺...], size: 6pt)

  // 行 3：Cs 135（蓝），Rn 219（黄）
  draw.rect(P(735, 314), P(830, 379), fill: rgb("#bcd9e8"), stroke: none)
  draw.rect(P(735, 314), P(830, 334), fill: blue, stroke: none)
  T(782, 324, [Cs 135], size: 9pt, fill: white)
  T(782, 348, [53 m], size: 7pt)
  T(782, 362, [IT 846; β 787], size: 6pt)
  draw.rect(P(832, 314), P(927, 379), fill: rgb("#f2e39a"), stroke: none)
  draw.rect(P(832, 314), P(927, 334), fill: yellow, stroke: none)
  T(880, 324, [Rn 219], size: 9pt)
  T(880, 348, [3.96 s], size: 7pt)
  T(880, 362, [α: 6.819, 6.553], size: 6pt)

  // ============ 底部 c：图例 ============
  T(460, 422, [c], size: 13pt, weight: "bold", anchor: "west")
  T(450, 452, [黑色方块表示稳定原子。其他颜色表示放射性衰变模式，], size: 8pt, anchor: "west")
  T(450, 478, [例如发射 α 粒子、β 粒子、中子等。], size: 8pt, anchor: "west")

  // 色块图例
  let leg = (
    (dark, "稳定", white),
    (orange, "p", black),
    (yellow, "α", black),
    (red, "ε, β⁺", white),
    (rgb("#d9e6ec"), "IT", black),
    (blue, "β⁻", white),
    (green, "sf", white),
    (rgb("#9fc6d8"), "CE", black),
    (rgb("#80b8cc"), "n", black),
  )
  let lx = 450
  let lw = 53
  for (i, (col, lab, tc)) in leg.enumerate() {
    let x = lx + i * lw
    draw.rect(P(x, 500), P(x + lw, 554), fill: col, stroke: (paint: rgb("#888888"), thickness: 0.6pt))
    let fs = if lab == "ε, β⁺" { 8pt } else if lab == "稳定" { 10pt } else { 11pt }
    T(x + lw / 2, 527, lab, size: fs, fill: tc)
  }
})
