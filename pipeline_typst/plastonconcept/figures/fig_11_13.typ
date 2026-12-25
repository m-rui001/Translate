// =====================================================================
// 图 11.13 —— 不同 Al/Si 含量 Fe-30Mn 钢的疲劳寿命对比
// 原图:figures/fig_11_13.png(888×582)
// 水平条形图:左轴为 Al 含量(wt.%,从上 6 到下 0),右轴为 Si 含量
// (wt.%,从上 0 到下 6),横轴为疲劳寿命(cycles,0～10000);
// 背景为绿→黄渐变;三条文字标注了成分、SFE 与文献编号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 888
#let H = 582
#let wcm = 13.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 71
  let x1 = 806
  let y0 = 13
  let y1 = 501

  // 背景绿→黄竖直渐变（分段近似）
  let nseg = 40
  for k in range(0, nseg) {
    let f = k / (nseg - 1)
    let r = 211 + (252 - 211) * f
    let g = 244 + (250 - 244) * f
    let b = 200 + (205 - 200) * f
    rect(x0, y0 + k * (y1 - y0) / nseg, x1, y0 + (k + 1) * (y1 - y0) / nseg,
         fill: rgb(int(r), int(g), int(b)), stroke: none)
  }

  // 坐标轴边框与刻度
  rect(x0, y0, x1, y1, fill: none, stroke: black + 1.6pt)
  let X(v) = x0 + v / 10000 * (x1 - x0)
  for (v, lab) in ((0, "0"), (2000, "2000"), (4000, "4000"), (6000, "6000"), (8000, "8000")) {
    let xx = X(v)
    draw.line(P(xx, y1), P(xx, y1 - 9), stroke: black + 1.3pt)
    txt(xx, y1 + 22, lab, size: 7.2pt)
  }
  // 次刻度（每 400 cycles，长 5px）
  for k in range(0, 26) {
    let xx = X(k * 400)
    if calc.rem(k, 5) != 0 {
      draw.line(P(xx, y1), P(xx, y1 - 5), stroke: black + 1.0pt)
      draw.line(P(xx, y0), P(xx, y0 + 5), stroke: black + 1.0pt)
    }
  }
  // 条形（7 个 Al 含量：6→0，自上而下）
  // (Al 含量, 寿命 cycles)
  let bars = ((6, 700), (5, 740), (4, 1760), (3, 3970), (2, 8000), (1, 2040), (0, 1980))
  for (al, life) in bars {
    let row = 6 - al
    let yb0 = y0 + 18 + row * 69.8
    let yb1 = yb0 + 36.5
    rect(x0 + 3, yb0, X(life), yb1, fill: rgb("#c9c9c9"), stroke: black + 1.5pt)
    // 左轴刻度与标签
    let yc = (yb0 + yb1) / 2
    draw.line(P(x0, yc + 4), P(x0 - 8, yc + 4), stroke: black + 1.3pt)
    txt(x0 - 14, yc + 2, str(al), size: 7.2pt, anchor: "east")
    // 右轴（Si 含量 = 6 - Al 的反序：顶部 0，底部 6）
    draw.line(P(x1, yc + 4), P(x1 + 8, yc + 4), stroke: black + 1.3pt)
    txt(x1 + 14, yc + 2, str(6 - al), size: 7.2pt, anchor: "west")
  }
  // 轴标题
  txt(438, 558, [疲劳寿命（循环数）], size: 8.2pt)
  txt(26, 257, [Al 含量，wt.%], size: 8.2pt, rot: -90deg)
  txt(860, 257, [Si 含量，wt.%], size: 8.2pt, rot: 90deg)
  // 条形旁的成分/SFE 标注
  txt(430, 261, [$"Fe-30Mn-3Si-3Al"$ (SFE=40 mJ/m² [2])], size: 6.6pt, anchor: "west")
  txt(338, 331, [$"Fe-30Mn-4Si-2Al"$], size: 7.2pt, weight: "bold", anchor: "west")
  txt(430, 470, [$"Fe-30Mn-6Si"$ (SFE=7.8 mJ/m² [1])], size: 6.6pt, anchor: "west")
})
