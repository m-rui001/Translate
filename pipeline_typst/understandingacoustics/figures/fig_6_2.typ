// =====================================================================
// 图 6.2 —— 方形膜（板）的六种 Chladni 振动模态三维曲面（灰度等值带）
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_2.png（952×1003 px）
// 曲面 z = sin(mπ(u+1)/2)·sin(nπ(v+1)/2)，用多边形网格 + 灰度填充近似原图渲染。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 952
#let Hp = 1003
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "en")

// 在 (cx, cy) 处绘制一个模态曲面
#let panel(cx, cy, m, n) = {
  let N = 24
  let a = 118   // 水平投影半宽
  let b = 58    // 深度投影半高
  let c = 108    // 高度缩放
  let zf(x, y) = calc.sin(m * calc.pi * (x + 1) / 2) * calc.sin(n * calc.pi * (y + 1) / 2)
  let pr(x, y) = (
    cx + (x - y) * a,
    cy + (x + y) * b - zf(x, y) * c,
  )
  // 从远到近绘制四边形网格（远角 x+y 小）
  for s in range(0, 2 * N - 1) {
    for i in range(0, N) {
      let j = s - i
      if j < 0 or j >= N { continue }
      let x0 = -1 + 2 * i / N
      let x1 = -1 + 2 * (i + 1) / N
      let y0 = -1 + 2 * j / N
      let y1 = -1 + 2 * (j + 1) / N
      let zm = (zf(x0, y0) + zf(x1, y0) + zf(x0, y1) + zf(x1, y1)) / 4
      // 灰度随高度变化（低处深灰，高处近白）
      let g = calc.round(calc.clamp(118 + 118 * zm, 60, 242))
      let gi = int(g)
      let col = rgb(gi, int(g * 0.995), int(g * 0.985))
      draw.line(
        P(..pr(x0, y0)), P(..pr(x1, y0)), P(..pr(x1, y1)), P(..pr(x0, y1)),
        close: true, fill: col, stroke: 0.25pt + col.darken(8%),
      )
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)
  // 上排
  panel(243, 140, 1, 1)
  panel(718, 140, 2, 1)
  draw.content(P(250, 288), text(size: 12pt)[$m = 1, n = 1$], anchor: "center")
  draw.content(P(720, 290), text(size: 12pt)[$m = 2, n = 1$], anchor: "center")
  // 中排
  panel(238, 470, 1, 2)
  panel(718, 470, 2, 2)
  draw.content(P(250, 650), text(size: 12pt)[$m = 1, n = 2$], anchor: "center")
  draw.content(P(720, 650), text(size: 12pt)[$m = 2, n = 2$], anchor: "center")
  // 下排（原图底部标签被裁掉，仍按同系列模态绘制）
  panel(240, 800, 3, 1)
  panel(718, 800, 3, 2)
})
