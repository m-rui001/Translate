// =====================================================================
// 图 7.5 —— 油-水两层液体的静水压强分布
// 原图：figures/fig7.5.png（1118×386）
// 左：一侧高水位（油+水）的压强三角形；右：中等油层挡墙两侧净压力。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1118
#let H = 386
#let k = kit(W, H, wcm: 14.0)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let red = rgb("#e02020")
#let blue = rgb("#1f77b4")
#let green = rgb("#109010")

#let ground(x0, x1, y0) = {
  draw.line(P(x0, y0), P(x1, y0), stroke: st(ink, 2.2pt))
  let x = x0 + 4
  while x < x1 - 10 {
    draw.line(P(x, y0 + 2), P(x + 12, y0 + 16), stroke: st(ink, 1.2pt))
    draw.line(P(x + 12, y0 + 2), P(x, y0 + 16), stroke: st(ink, 1.2pt))
    x += 17
  }
}
#let wtri(x, y) = {
  draw.line(P(x - 11, y - 10), P(x + 11, y - 10), P(x, y + 3), close: true,
    fill: blue, stroke: st(blue, 0.8pt))
  draw.line(P(x - 8, y + 6), P(x + 8, y + 6), stroke: st(blue, 1.0pt))
  draw.line(P(x - 5, y + 10), P(x + 5, y + 10), stroke: st(blue, 1.0pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图 =================
  ground(20, 420, 300)
  draw.line(P(25, 20), P(395, 20), stroke: st(ink, 1.2pt))          // 油面
  wtri(315, 20)
  draw.line(P(25, 95), P(395, 95), stroke: st(blue, 1.8pt))         // 油水界面
  wtri(315, 95)
  txt(232, 72, [$rho#sub["oil"]$], size: 16pt)
  txt(228, 152, [$rho#sub["water"]$], size: 16pt)
  txt(150, 280, [$p = rho#sub["oil"] g h#sub[1] + rho#sub["water"] g h#sub[2]$], size: 14pt)
  // 竖直壁
  draw.line(P(400, 8), P(400, 300), stroke: st(ink, 5.0pt))
  // 油压三角形（上部）：从油面到界面
  draw.line(P(382, 20), P(397, 95), stroke: st(ink, 1.6pt))
  // 水压三角形（下部）：斜线 + 蓝色箭头
  draw.line(P(285, 300), P(397, 95), stroke: st(blue, 1.6pt))
  for yy in (160, 200, 240) {
    draw.line(P(300 + (yy - 95) * 0.55, yy), P(392, yy), stroke: st(blue, 2.0pt),
      mark: (end: "triangle", scale: 0.8, fill: blue))
  }
  draw.line(P(376, 95), P(396, 95), stroke: st(ink, 2.0pt),
    mark: (end: "triangle", scale: 0.8, fill: ink))

  // 尺寸 h1、h2
  draw.line(P(58, 20), P(58, 95), stroke: st(ink, 1.5pt))
  draw.line(P(46, 28), P(70, 12), stroke: st(ink, 1.8pt))
  draw.line(P(46, 103), P(70, 87), stroke: st(ink, 1.8pt))
  txt(45, 52, [$h#sub[1]$], size: 14pt)
  draw.line(P(58, 95), P(58, 300), stroke: st(ink, 1.5pt))
  draw.line(P(46, 308), P(70, 292), stroke: st(ink, 1.8pt))
  txt(42, 195, [$h#sub[2]$], size: 14pt)

  // ================= 右图 =================
  ground(500, 1110, 300)
  draw.line(P(530, 20), P(760, 20), stroke: st(ink, 1.2pt))        // 左油面
  wtri(680, 20)
  draw.line(P(530, 95), P(1000, 95), stroke: st(blue, 1.8pt))      // 右水面
  wtri(870, 95)
  draw.line(P(760, 20), P(760, 95), stroke: st(ink, 2.0pt))        // 台阶竖直壁
  txt(600, 152, [$rho#sub["oil"]$], size: 16pt)
  txt(868, 140, [$rho#sub["water"]$], size: 16pt)
  txt(590, 280, [$p = rho#sub["oil"] g h#sub[1]$], size: 14pt)
  txt(900, 280, [$p = rho#sub["water"] g h#sub[2]$], size: 14pt)
  // 竖直墙上红色压力楔形（上下两个三角形叠加）
  draw.line(P(765, 22), P(790, 95), P(765, 95), close: true, fill: red, stroke: st(red, 1.0pt))
  draw.line(P(790, 95), P(765, 298), P(765, 95), close: true, fill: red, stroke: st(red, 1.0pt))
  draw.line(P(765, 20), P(765, 300), stroke: st(ink, 4.0pt))
  // 虚线延长线（压力三角形指向两侧底部）
  draw.line(P(765, 95), P(690, 300), stroke: st(ink, 1.2pt, dash: (5pt, 3.5pt)))
  draw.line(P(765, 95), P(900, 300), stroke: st(ink, 1.2pt, dash: (5pt, 3.5pt)))
  // 水平合力箭头（向左、向右）
  draw.line(P(700, 160), P(760, 160), stroke: st(ink, 2.0pt),
    mark: (end: "triangle", scale: 0.8, fill: ink))
  draw.line(P(820, 160), P(765, 160), stroke: st(ink, 2.0pt),
    mark: (end: "triangle", scale: 0.8, fill: ink))
  // 尺寸 h1、h2
  draw.line(P(555, 20), P(555, 95), stroke: st(ink, 1.5pt))
  draw.line(P(543, 28), P(567, 12), stroke: st(ink, 1.8pt))
  draw.line(P(543, 103), P(567, 87), stroke: st(ink, 1.8pt))
  txt(530, 52, [$h#sub[1]$], size: 14pt)
  draw.line(P(1035, 95), P(1035, 300), stroke: st(ink, 1.5pt))
  draw.line(P(1023, 103), P(1047, 87), stroke: st(ink, 1.8pt))
  draw.line(P(1023, 308), P(1047, 292), stroke: st(ink, 1.8pt))
  txt(1065, 195, [$h#sub[2]$], size: 14pt)
})
