// =====================================================================
// 图 4.6 —— p-n 结与半导体能带（导带 CB / 价带 VB）中的载流子产生
// 原图：pipeline_typst/radiobiology/figures/fig_4.6.png（934×473 px）
// a：p+ 粒子进入 p-n 结耗尽区；b：能带示意，粒子电离产生电子-空穴对
// （红色圆点与竖直红箭头），带隙 E_gap 与光子波长关系 E_gap = hc/λ。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 934
#set page(width: W * 1cm, height: 580 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-p = rgb(45, 95, 165)
#let c-dep = rgb(160, 160, 160)
#let c-n = rgb(45, 105, 175)
#let c-red = rgb(210, 45, 45)
#let c-blue = rgb(110, 180, 220)

#context canvas({
  draw.rect(P(0, 0), P(934, 580), fill: white, stroke: none)

  // ================= 面板 a：p-n 结与 p+ 粒子 =================
  draw.content(P(28, 22), text(size: 14pt, weight: "bold")[a], anchor: "center")
  // p 区
  draw.rect(P(120, 15), P(270, 100), fill: c-p, stroke: none)
  // n 区
  draw.rect(P(360, 15), P(510, 100), fill: c-n, stroke: none)
  // 耗尽区
  draw.rect(P(270, 15), P(360, 100), fill: c-dep, stroke: none)
  draw.content(P(165, 58), text(size: 14pt, fill: white)[p], anchor: "center")
  draw.content(P(465, 58), text(size: 14pt, fill: white)[n], anchor: "center")
  // 负号
  for i in range(3) {
    let yy = 30 + i * 25
    draw.line(P(280, yy), P(300, yy), stroke: 2.4pt + black)
  }
  // 正电荷圈（2 列 3 行）
  for r in range(3) {
    for c in range(2) {
      let cx = 315 + c * 24
      let yy = 30 + r * 25
      draw.circle(P(cx, yy), radius: 9 * u, fill: white, stroke: black + 1.4pt)
      draw.line(P(cx - 4, yy), P(cx + 4, yy), stroke: 1.4pt + black)
      draw.line(P(cx, yy - 4), P(cx, yy + 4), stroke: 1.4pt + black)
    }
  }
  // 外电路与电池
  draw.line(P(120, 58), P(55, 58), P(55, 165), P(262, 165), stroke: 1.4pt + black)
  draw.line(P(510, 58), P(575, 58), P(575, 165), P(330, 165), stroke: 1.4pt + black)
  draw.line(P(262, 145), P(262, 185), stroke: 2.4pt + black)
  draw.line(P(290, 155), P(290, 175), stroke: 4pt + black)
  draw.line(P(310, 145), P(310, 185), stroke: 2.4pt + black)
  draw.line(P(290, 165), P(330, 165), stroke: 1.4pt + black)

  // p+ 粒子（蓝色圆 + 白色 p+）与红色点线箭头
  draw.circle(P(95, 235), radius: 26 * u, fill: c-blue, stroke: none)
  draw.content(P(95, 235), text(size: 13pt, fill: white)[p+], anchor: "center")
  draw.line(P(120, 220), P(310, 92), stroke: (paint: c-red, thickness: 2.4pt, dash: "dashed"))
  draw.line(P(310, 92), P(292, 94), stroke: 2.4pt + c-red)
  draw.line(P(310, 92), P(298, 104), stroke: 2.4pt + c-red)

  // ================= 面板 b：能带图 =================
  draw.content(P(28, 290), text(size: 14pt, weight: "bold")[b], anchor: "center")
  draw.content(P(30, 385), text(size: 13pt)[CB], anchor: "center")
  draw.content(P(30, 480), text(size: 13pt)[VB], anchor: "center")
  // 导带（两条浅灰）
  draw.rect(P(100, 380), P(340, 398), fill: rgb(215, 215, 215), stroke: rgb(190, 190, 190) + 0.8pt)
  draw.rect(P(100, 422), P(340, 440), fill: rgb(215, 215, 215), stroke: rgb(190, 190, 190) + 0.8pt)
  // 价带（两条黑）
  draw.rect(P(100, 478), P(340, 496), fill: black, stroke: none)
  draw.rect(P(100, 520), P(340, 538), fill: black, stroke: none)
  // 虚线能带边
  draw.line(P(360, 422), P(490, 422), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  draw.line(P(360, 478), P(490, 478), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  // 带隙双箭头
  draw.line(P(410, 425), P(410, 475), stroke: 1.8pt + c-red)
  draw.line(P(410, 425), P(405, 437), stroke: 1.8pt + c-red)
  draw.line(P(410, 425), P(415, 437), stroke: 1.8pt + c-red)
  draw.line(P(410, 475), P(405, 463), stroke: 1.8pt + c-red)
  draw.line(P(410, 475), P(415, 463), stroke: 1.8pt + c-red)

  // 电子-空穴对（红点与竖直红箭头）
  for (x, ytop, ybot) in ((150, 406, 540), (270, 406, 540), (296, 406, 540)) {
    draw.line(P(x, ybot), P(x, ytop), stroke: 2pt + c-red)
    draw.line(P(x, ytop), P(x - 6, ytop + 12), stroke: 2pt + c-red)
    draw.line(P(x, ytop), P(x + 6, ytop + 12), stroke: 2pt + c-red)
    draw.circle(P(x, ybot), radius: 7 * u, fill: c-red, stroke: none)
    draw.circle(P(x, ytop), radius: 7 * u, fill: c-red, stroke: none)
  }
  draw.content(P(185, 452), text(size: 13pt)[e−], anchor: "center")

  // 公式
  draw.content(P(545, 435), text(size: 13pt)[#emph[E]#sub[gap] (eV)], anchor: "mid-west")
  draw.content(P(690, 435), text(size: 13pt)[#emph[E]#sub[gap] = hc / λ], anchor: "mid-west")
})
