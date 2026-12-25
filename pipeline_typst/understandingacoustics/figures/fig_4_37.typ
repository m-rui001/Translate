// =====================================================================
// 图 4.37 —— 夹在两压板之间的圆柱形试件（侧面绕线圈，标注 h、D）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_37.png（544×690 px）
// 灰度渐变圆柱表示试件；上下阴影板为压头；两侧半圆环表示线圈截面。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 544
#let Hp = 690
#let Wc = 10.5
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "en")

#let ink = luma(20)
#let thin = 1.1pt + ink

// 斜线阴影板
#let hatched(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: thin, fill: white)
  let x = x0 + 4
  while x < x1 {
    let bx = calc.min(x1, x + (y1 - y0))
    draw.line(P(x, y1), P(bx, y1 - (bx - x)), stroke: 0.8pt + ink)
    x += 14
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ---------- 圆柱试件（用垂直灰阶条带模拟光照渐变） ----------
  let n = 56
  for i in range(0, n) {
    let t = i / (n - 1)
    let x0 = 132 + (410 - 132) * i / n
    let x1 = 132 + (410 - 132) * (i + 1) / n
    // 两侧暗、中间偏亮，高光略靠左
    let dist = calc.abs(t - 0.38)
    let g = calc.clamp(0.35 + 0.55 * (1 - dist * 1.8), 0.25, 0.92)
    draw.rect(P(x0, 126), P(x1, 558), fill: luma(g), stroke: none)
  }
  draw.line(P(132, 126), P(132, 558), stroke: 1.2pt + ink)
  draw.line(P(410, 126), P(410, 558), stroke: 1.2pt + ink)

  // ---------- 上下压板 ----------
  hatched(98, 104, 444, 124)
  hatched(98, 560, 444, 580)

  // ---------- 两侧线圈半圆 ----------
  for k in range(0, 9) {
    let cy = 150 + k * 46
    // 左侧：向左鼓出的半圆
    let lp = ()
    for j in range(0, 13) {
      let a = calc.pi * j / 12
      lp.push(P(122 - 22 * calc.sin(a), cy - 18 * calc.cos(a)))
    }
    draw.line(..lp, stroke: thin, smooth: true)
    // 右侧：向右鼓出的半圆
    let rp = ()
    for j in range(0, 13) {
      let a = calc.pi * j / 12
      rp.push(P(420 + 22 * calc.sin(a), cy - 18 * calc.cos(a)))
    }
    draw.line(..rp, stroke: thin, smooth: true)
  }

  // ---------- 尺寸 h（左） ----------
  draw.line(P(64, 126), P(96, 126), stroke: 0.8pt + ink)
  draw.line(P(64, 558), P(96, 558), stroke: 0.8pt + ink)
  draw.line(P(72, 126), P(72, 558), stroke: 0.7pt + ink)
  draw.line(P(72, 132), P(72, 552), stroke: thin, mark: (start: "stealth", end: "stealth"))
  draw.content(P(58, 342), anchor: "east", text(size: 10.5pt, style: "italic")[h])

  // ---------- 尺寸 D（下） ----------
  draw.line(P(132, 586), P(132, 646), stroke: 0.8pt + ink)
  draw.line(P(410, 586), P(410, 646), stroke: 0.8pt + ink)
  draw.line(P(138, 638), P(404, 638), stroke: thin, mark: (start: "stealth", end: "stealth"))
  draw.content(P(271, 646), anchor: "north", text(size: 10.5pt, style: "italic")[D])
})
