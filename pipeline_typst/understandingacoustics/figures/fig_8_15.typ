// =====================================================================
// 图 8.15 —— Helmholtz 共振器的集总参数等效电路（声压源、声质量 L、声容 C）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_15.png（401×452 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 401
#let Hp = 452
#let Wc = 9
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 顶部 Û 箭头
  draw.line(P(130, 60), P(300, 60), stroke: 1.4pt + ink)
  draw.line(P(300, 60), P(280, 51), stroke: 1.4pt + ink)
  draw.line(P(300, 60), P(280, 69), stroke: 1.4pt + ink)
  draw.content(P(210, 36), text(size: 15pt)[$hat(U)$], anchor: "center")

  // 左侧回路：顶部横线 → 向下到声源，再回到底部
  draw.line(P(112, 76), P(300, 76), stroke: 1.4pt + ink)
  draw.line(P(112, 76), P(112, 196), stroke: 1.4pt + ink)
  // 声源（圆形交流源）
  draw.circle(P(112, 236), radius: 42 * u, stroke: 1.4pt + ink, fill: white)
  // 内部正弦波浪
  let n = 40
  for i in range(0, n) {
    let x1 = 84 + 56 * i / n
    let x2 = 84 + 56 * (i + 1) / n
    let y1 = 236 - 9 * calc.sin(2 * calc.pi * (i / n) * 1.5)
    let y2 = 236 - 9 * calc.sin(2 * calc.pi * ((i + 1) / n) * 1.5)
    draw.line(P(x1, y1), P(x2, y2), stroke: 1.3pt + ink)
  }
  draw.line(P(112, 278), P(112, 430), stroke: 1.4pt + ink)
  draw.line(P(112, 430), P(300, 430), stroke: 1.4pt + ink)
  draw.line(P(300, 430), P(300, 366), stroke: 1.4pt + ink)
  // 左侧 p̂ 标签
  draw.content(P(22, 234), text(size: 16pt)[$hat(p)$], anchor: "center")

  // 右侧支路：顶部到电感（螺旋线圈）→ 电容 → 底部
  draw.line(P(300, 76), P(300, 120), stroke: 1.4pt + ink)
  // 线圈 L（竖直，7 匝）
  let ncoil = 7
  for i in range(0, ncoil) {
    let yc = 120 + i * 34
    draw.circle(P(300, yc + 17), radius: 0.0, stroke: none)
    // 用椭圆螺旋：向右鼓出的环
    for j in range(0, 24) {
      let a1 = 2 * calc.pi * j / 24
      let a2 = 2 * calc.pi * (j + 1) / 24
      draw.line(
        P(300 + 24 * calc.cos(a1), yc + 17 - 20 * calc.sin(a1)),
        P(300 + 24 * calc.cos(a2), yc + 17 - 20 * calc.sin(a2)),
        stroke: 1.3pt + ink,
      )
    }
  }
  draw.line(P(300, 358), P(300, 366), stroke: 1.4pt + ink)
  // 电感标签 L
  draw.content(P(346, 220), text(size: 15pt, style: "italic")[L], anchor: "west")

  // 输出节点（p̂_cav）与电容
  draw.circle(P(300, 366), radius: 3 * u, fill: ink, stroke: none)
  draw.line(P(300, 366), P(352, 366), stroke: 1.4pt + ink)
  draw.circle(P(356, 366), radius: 8 * u, stroke: 1.4pt + ink, fill: white)
  draw.content(P(370, 340), text(size: 14pt)[$hat(p)_"cav"$], anchor: "center")
  // 电容（两水平极板）
  draw.line(P(250, 378), P(350, 378), stroke: 1.8pt + ink)
  draw.line(P(250, 402), P(350, 402), stroke: 1.8pt + ink)
  draw.line(P(300, 366), P(300, 378), stroke: 1.4pt + ink)
  draw.line(P(300, 402), P(300, 430), stroke: 1.4pt + ink)
  draw.content(P(356, 412), text(size: 15pt, style: "italic")[C], anchor: "west")
})
