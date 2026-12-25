// =====================================================================
// 图 4.10 —— 单件成本与成形包络中零件数量的关系（附嵌套零件照片）
// 原图：figures/fig4.10.jpg（677×286）
// 结构：左：红色直角坐标轴，蓝色下降折线（12 个数据点，随建造密度
//       提高单件成本下降）；横轴 成形密度 （嵌套零件），纵轴
//       单位成本；右：金属托盘上密排的金属歧管件照片（矢量示意）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 286
#let kit = kit(W, H, wcm: 13.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let red = rgb("#e03020")
#let blue = rgb("#3a8ac0")
#let metal = rgb("#9a9a9a")
#let metal2 = rgb("#6a6a6a")
#let metal3 = rgb("#c0c0c0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：坐标图 =================
  // 红色坐标轴
  ln((52, 34), (52, 242), stroke: st(red, 1.8pt), mark: (end: "stealth", scale: 0.55, fill: red))
  ln((52, 242), (294, 242), stroke: st(red, 1.8pt), mark: (end: "stealth", scale: 0.55, fill: red))
  // 灰色水平网格线
  for k in range(0, 6) {
    let y = 62 + k * 32
    ln((82, y), (286, y), stroke: st(rgb("#b8b8b8"), 0.9pt))
  }
  // 蓝色下降折线（12 点，近似指数下降）
  let pts = ()
  for i in range(0, 12) {
    let t = i / 11
    let x = 94 + t * 168
    let y = 62 + 142 * (1 - calc.exp(-2.4 * t)) / (1 - calc.exp(-2.4))
    pts.push((x, y))
    circle(x, y, 2.6, fill: blue, stroke: none)
  }
  pl(pts, stroke: st(blue, 1.6pt))
  // 浅蓝阴影（折线下方）
  pl(((94, 62), (262, 204), (262, 242), (94, 242)), close: true, fill: rgb("#d8eaf6").transparentize(30%), stroke: none)
  // 折线重画在阴影上
  pl(pts, stroke: st(blue, 1.6pt))
  for (x, y) in pts { circle(x, y, 2.6, fill: blue, stroke: none) }

  // 轴标签
  txt(22, 106, [单位成本], size: 14pt, fill: black, anchor: "west")
  txt(284, 268, [成形密度], size: 14pt, fill: black, anchor: "east")
  txt(284, 286, [（嵌套零件）], size: 14pt, fill: black, anchor: "east")

  // ================= 右：嵌套零件照片示意 =================
  // 背景（深灰台面）
  draw.rect(P(322, 8), P(672, 278), fill: rgb("#4a4a4a"), stroke: none)
  // 托盘（浅灰金属板）
  pl(((340, 268), (520, 258), (652, 196), (486, 188)), close: true, fill: metal, stroke: 0.7pt + metal2)
  pl(((340, 268), (520, 258), (520, 274), (340, 280)), close: true, fill: rgb("#7a7a7a"), stroke: none)
  // 密集排列的歧管（用圆柱+管口形状简化表示，多行）
  for row in range(0, 5) {
    for c in range(0, 7) {
      let bx = 388 + c * 32 + row * 10
      let by = 244 - row * 20 + calc.rem(c * 7 + row * 3, 11) - 4
      if bx > 336 and bx < 630 and by > 132 {
        // 立管
        draw.rect(P(bx, by - 42), P(bx + 11, by), fill: metal3, stroke: 0.4pt + metal2)
        ell(bx + 5.5, by - 42, 5.5, 2.6, fill: rgb("#e8e8e8"), stroke: 0.3pt + metal2)
        ell(bx + 5.5, by - 42, 3, 1.4, fill: rgb("#444444"), stroke: none)
        // 两侧水平支管（小圆柱）
        draw.rect(P(bx - 8, by - 28), P(bx + 2, by - 20), fill: metal, stroke: 0.3pt + metal2)
        ell(bx - 8, by - 24, 2.2, 4, fill: metal2, stroke: none)
        draw.rect(P(bx + 9, by - 30), P(bx + 19, by - 22), fill: metal, stroke: 0.3pt + metal2)
        ell(bx + 19, by - 26, 2.2, 4, fill: metal2, stroke: none)
      }
    }
  }
})
