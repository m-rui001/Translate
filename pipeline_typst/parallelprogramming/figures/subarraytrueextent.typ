// =====================================================================
// 图 6.9  子数组数据类型的真实下界与 extent
// 原图：pipeline_typst/parallelprogramming/figures/subarraytrueextent.png（762×559 px）
// 全局数组 size = 4×6（行×列）。子数组 subsize = 2×3，起点 start=(1,2)；
// 虚线斜纹区域为下界/前导数据 lb = 1×6+2（跨行），黑格为子数组起点。
// =====================================================================
#import "../figkit.typ": *

#let W = 10
#let u = W / 762
#let H = 559 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let dimc = rgb("#4a6a9a")

// 带斜纹填充的矩形
#let hatchrect(x0, y0, x1, y1, step: 9) = {
  rc(P(x0, y0), P(x1, y1), fill: rgb("#e8eef6"), stroke: 1pt + dimc)
  let h = y1 - y0
  let c = x0 - h
  while c < x1 {
    // 斜线 x - y = c 与矩形 [x0,x1]×[y0,y1] 求交并裁剪
    let ax = calc.max(x0, c + y0)
    let ay = ax - c
    let bx = calc.min(x1, c + y1)
    let by = bx - c
    if ax < bx {
      draw.line(P(ax, ay), P(bx, by), stroke: (paint: rgb("#cfd8e3"), thickness: 0.8pt))
    }
    c += step
  }
  rc(P(x0, y0), P(x1, y1), fill: none, stroke: 1pt + dimc)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(762, 559), fill: white, stroke: none)

  // 全局数组 4×6 网格
  rc(P(88, 111), P(648, 479), fill: rgb("#dbe6f3"), stroke: 1.1pt + dimc)
  for i in range(1, 6) {
    ln(P(88 + i * 93.3, 111), P(88 + i * 93.3, 479), thick: 1pt, fill: dimc)
  }
  for j in range(1, 4) {
    ln(P(88, 111 + j * 92), P(648, 111 + j * 92), thick: 1pt, fill: dimc)
  }

  // 斜纹下界区域：第一行整行 + 第二行左侧两格
  hatchrect(116, 141, 636, 184)
  hatchrect(116, 184, 256, 258)
  tx(P(250, 165), "lb = 1x6+2", size: 9pt)

  // 子数组黄色区域（3 列 × 2 行，位于 start=(1,2)）
  rc(P(277, 203), P(554, 386), fill: rgb("#f2d68a").transparentize(15%), stroke: 1.2pt + dimc)
  for i in range(1, 3) {
    ln(P(277 + i * 92.3, 203), P(277 + i * 92.3, 386), thick: 0.9pt, fill: dimc)
  }
  ln(P(277, 294), P(554, 294), thick: 0.9pt, fill: dimc)
  tx(P(400, 238), "start = (1,2)", size: 9.5pt)

  // 起点黑格
  rc(P(256, 185), P(300, 229), fill: ink, stroke: none)

  // 尺寸标注：size = 4x6
  tx(P(105, 22), "size = 4x6", size: 9.5pt, anchor: "west")
  ln(P(95, 62), P(650, 62), thick: 1pt, fill: dimc)
  ln(P(95, 50), P(95, 74), thick: 1pt, fill: dimc)
  ln(P(650, 50), P(650, 74), thick: 1pt, fill: dimc)
  ln(P(43, 111), P(43, 479), thick: 1pt, fill: dimc)
  ln(P(31, 111), P(55, 111), thick: 1pt, fill: dimc)
  ln(P(31, 479), P(55, 479), thick: 1pt, fill: dimc)

  // subsize = 2x3：底部宽度与右侧高度
  ln(P(277, 515), P(554, 515), thick: 1pt, fill: dimc)
  ln(P(277, 503), P(277, 527), thick: 1pt, fill: dimc)
  ln(P(554, 503), P(554, 527), thick: 1pt, fill: dimc)
  tx(P(610, 522), "subsize = 2x3", size: 9.5pt, anchor: "west")
  ln(P(700, 203), P(700, 386), thick: 1pt, fill: dimc)
  ln(P(688, 203), P(712, 203), thick: 1pt, fill: dimc)
  ln(P(688, 386), P(712, 386), thick: 1pt, fill: dimc)
})
