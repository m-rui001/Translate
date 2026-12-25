// =====================================================================
// 图 8.14 —— 共振器的 Helmholtz 共振（Fig. 9）与开口管共振（Fig. 10）场图对比
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_14.png（1120×709 px）
// 原图为灰度场图（含网格/散斑纹理），此处用灰阶带与线条矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1120
#let Hp = 709
#let Wc = 15
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(20)

// 一个灰度场图面板
#let panel(x0, x1, mode) = {
  let y0 = 10
  let y1 = 650
  let cx = (x0 + x1) / 2
  // 背景浅灰底 + 细水平纹理
  draw.rect(P(x0, y0), P(x1, y1), fill: luma(182), stroke: none)
  for i in range(0, 55) {
    let y = y0 + i * 12
    draw.line(P(x0, y), P(x1, y), stroke: 0.35pt + luma(165))
  }
  // 顶部深灰带
  draw.rect(P(x0, y0), P(x1, 155), fill: luma(105), stroke: none)
  for i in range(0, 14) {
    let y = y0 + i * 10
    draw.line(P(x0, y), P(x1, y), stroke: 0.4pt + luma(90))
  }
  // 顶部外围（颈两侧）亮灰纹理
  draw.rect(P(x0, y0), P(x0 + 165, 108), fill: luma(168), stroke: none)
  draw.rect(P(x1 - 165, y0), P(x1, 108), fill: luma(168), stroke: none)
  for i in range(0, 12) {
    let off = i * 11
    draw.line(P(x0 + off * 0.6, y0), P(x0 + 165, y0 + off), stroke: 0.4pt + luma(150))
    draw.line(P(x1 - off * 0.6, y0), P(x1 - 165, y0 + off), stroke: 0.4pt + luma(150))
  }
  // 中央颈（竖直浅色通道）
  let nx0 = cx - 34
  let nx1 = cx + 34
  draw.rect(P(nx0, 108), P(nx1, 300), fill: luma(210), stroke: 0.5pt + luma(120))
  if mode == "helmholtz" {
    // 颈内全长的水平环纹
    for i in range(0, 17) {
      let y = 116 + i * 11
      draw.line(P(nx0 + 2, y), P(nx1 - 2, y), stroke: 1.4pt + luma(90))
    }
  } else {
    // 开口管：仅颈顶与颈底有环纹，中间明亮
    for i in range(0, 4) {
      let y = 116 + i * 11
      draw.line(P(nx0 + 2, y), P(nx1 - 2, y), stroke: 1.4pt + luma(90))
    }
    for i in range(0, 4) {
      let y = 262 + i * 11
      draw.line(P(nx0 + 2, y), P(nx1 - 2, y), stroke: 1.4pt + luma(90))
    }
    // 颈口处弧形等值线（向腔内扩散）
    for k in range(0, 4) {
      let rr = 40 + k * 12
      let pts = ()
      for j in range(0, 25) {
        let a = calc.pi * j / 24
        pts.push(P(cx - rr * calc.cos(a), 300 + 26 * calc.sin(a) * (1 - k * 0.12)))
      }
      draw.line(..pts, stroke: 1.2pt + luma(80))
    }
  }
  // 左右小暗斑
  for (sx, sy) in ((x0 + 112, 286), (x1 - 112, 286)) {
    draw.circle(P(sx, sy), radius: 8 * u, fill: luma(80), stroke: none)
    draw.line(P(sx, sy - 14), P(sx, sy + 14), stroke: 2pt + luma(80))
  }
  // 下部方腔（浅灰）
  let bx0 = x0 + 90
  let bx1 = x1 - 90
  draw.rect(P(bx0, 306), P(bx1, 632), fill: luma(200), stroke: 0.5pt + luma(150))
  // 方腔散斑纹理
  for i in range(0, 90) {
    let px = bx0 + 6 + calc.rem(i * 53, 300)
    let py = 312 + calc.rem(i * 97, 310)
    if px < bx1 - 4 {
      draw.circle(P(px, py), radius: 1.0 * u, fill: luma(175), stroke: none)
    }
  }
  // 底部深灰带
  draw.rect(P(bx0 - 8, 600), P(bx1 + 8, 650), fill: luma(112), stroke: none)
  // 边框
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.5pt + luma(140), fill: none)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  panel(24, 462, "helmholtz")
  panel(658, 1096, "openpipe")

  // 图注
  draw.content(P(24, 682), text(size: 11pt)[图 9    共振器的亥姆霍兹共振], anchor: "west")
  draw.content(P(658, 682), text(size: 11pt)[图 10   共振器的开口管共振], anchor: "west")
})
