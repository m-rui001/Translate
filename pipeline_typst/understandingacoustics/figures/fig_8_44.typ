// =====================================================================
// 图 8.44 —— 圆形凸轮/衬套装配剖面图（原图四周标注被裁切，保留可见文字）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_44.png（419×398 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 419
#let Hp = 398
#let Wc = 9.5
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(20)

// 圆环斜线剖面（半径 r0..r1）
#let ring-hatch(cx, cy, r0, r1, step: 10) = {
  let n = 120
  // 用多段短斜线落在圆环内：沿角度与径向铺点，画小斜线段
  for i in range(0, 15) {
    let r = r0 + (i + 0.5) * (r1 - r0) / 15
    // 环向均匀铺小线段
    let m = int(2 * calc.pi * r / (step * 1.4))
    for j in range(0, m) {
      let th = 2 * calc.pi * j / m
      let th2 = 2 * calc.pi * (j + 0.4) / m
      draw.line(
        P(cx + r * calc.cos(th), cy + r * calc.sin(th)),
        P(cx + r * calc.cos(th2), cy + r * calc.sin(th2)),
        stroke: 0.45pt + luma(90),
      )
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  let cx = 210
  let cy = 200

  // 外环
  draw.circle(P(cx, cy), radius: 186 * u, stroke: 1.2pt + ink, fill: white)
  draw.circle(P(cx, cy), radius: 168 * u, stroke: 1.0pt + ink, fill: white)
  ring-hatch(cx, cy, 169, 185, step: 11)

  // 内腔大圆
  draw.circle(P(cx, cy), radius: 112 * u, stroke: 1.1pt + ink, fill: white)

  // 上半部：凸轮外形（顶部水平、两侧向下包络）
  draw.line(P(128, 190), P(128, 118), P(150, 96), P(270, 96), P(292, 118), P(292, 190), stroke: 1.4pt + ink)
  draw.line(P(142, 190), P(142, 124), P(158, 108), P(262, 108), P(278, 124), P(278, 190), stroke: 0.8pt + ink)
  // 中间圆形凸轮
  draw.circle(P(cx, cy), radius: 62 * u, stroke: 1.1pt + ink, fill: white)
  draw.circle(P(cx, cy), radius: 46 * u, stroke: 0.8pt + ink, fill: luma(215))
  draw.circle(P(cx, cy), radius: 24 * u, stroke: 1.0pt + ink, fill: white)
  draw.circle(P(cx, cy), radius: 10 * u, stroke: 0.8pt + ink, fill: white)
  // 小定位孔
  draw.circle(P(166, 168), radius: 5 * u, stroke: 0.8pt + ink, fill: white)
  // 内部旋转箭头（顺时针）
  draw.line(P(232, 176), P(240, 190), stroke: 1.2pt + ink)
  draw.line(P(240, 190), P(236, 201), stroke: 1.2pt + ink)
  draw.line(P(240, 190), P(228, 194), stroke: 1.2pt + ink)

  // 下半部剖面（斜线）
  for i in range(0, 18) {
    let th1 = 0.10 + i * 0.17
    let th2 = th1 + 0.08
    let rr = 96
    draw.line(
      P(cx + rr * calc.cos(th1), cy + rr * calc.sin(th1)),
      P(cx + (rr - 18) * calc.cos(th2), cy + (rr - 18) * calc.sin(th2)),
      stroke: 0.5pt + luma(80),
    )
    draw.line(
      P(cx + (rr - 34) * calc.cos(th1), cy + (rr - 34) * calc.sin(th1)),
      P(cx + (rr - 52) * calc.cos(th2), cy + (rr - 52) * calc.sin(th2)),
      stroke: 0.5pt + luma(80),
    )
  }

  // 左右衬套块（带剖面线）
  for (bx0, bx1) in ((84, 128), (292, 336)) {
    draw.rect(P(bx0, 174), P(bx1, 208), stroke: 1.1pt + ink, fill: white)
    draw.rect(P(bx0 + 8, 182), P(bx0 + 22, 200), stroke: 0.8pt + ink, fill: luma(120))
    for k in range(0, 4) {
      draw.line(P(bx0 + 26 + k * 5, 178), P(bx0 + 30 + k * 5, 204), stroke: 0.5pt + ink)
    }
  }
  // 左右水平连接槽
  draw.line(P(60, 186), P(84, 186), stroke: 1.1pt + ink)
  draw.line(P(60, 198), P(84, 198), stroke: 1.1pt + ink)
  draw.line(P(336, 186), P(360, 186), stroke: 1.1pt + ink)
  draw.line(P(336, 198), P(360, 198), stroke: 1.1pt + ink)

  // 引线（指向被裁切的四处标注）
  draw.line(P(150, 74), P(92, 28), P(24, 26), stroke: 0.6pt + ink)
  draw.content(P(2, 20), text(size: 12pt)[外壳], anchor: "west")
  draw.line(P(256, 96), P(352, 30), stroke: 0.6pt + ink)
  draw.content(P(360, 22), text(size: 12pt)[凸轮位移], anchor: "west")
  draw.line(P(300, 290), P(350, 342), stroke: 0.6pt + ink)
  draw.content(P(360, 348), text(size: 12pt)[橡胶], anchor: "west")
  draw.content(P(360, 380), text(size: 12pt)[衬套], anchor: "west")
  draw.line(P(124, 262), P(80, 372), stroke: 0.6pt + ink)
  draw.content(P(6, 376), text(size: 12pt)[耦合器], anchor: "west")
})
