// 图 6.5：第 3 号染色体薯肉颜色 QTL 的 KASP 标记验证
// 原图：figures/fig6-5.png（1442×702 px）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_sweet_lib.typ": *
#let W = 15
#let PW = 1442
#let PH = 702
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh")
#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  // 面板 a：等位基因 a / A 强度三角（剂量判定）
  panel(P, 14, 30, "(a)")
  let ox = 80
  let oy = 610
  draw.line(P(ox, oy), P(ox + 520, oy), stroke: 0.9pt + ink)
  draw.line(P(ox, oy), P(ox + 260, oy - 420), stroke: 0.9pt + ink)
  draw.content(P(ox + 260, oy + 35), text(size: 8pt)[等位基因 a 强度], anchor: "center")
  draw.content(P(ox + 30, oy - 250), rotate(-60deg, reflow: true, text(size: 8pt)[等位基因 A 强度]), anchor: "center")
  // 三个基因型类别点云（0、1、2 剂量）
  for (cx, cy, col) in ((ox + 80, oy - 90, rgb(220, 80, 60)), (ox + 270, oy - 150, rgb(240, 190, 70)), (ox + 430, oy - 330, rgb(70, 140, 200))) {
    for k in range(0, 110) {
      let x = cx + (pr(k, int(cx)) - 0.5) * 130
      let y = cy + (pr(k, int(cy)) - 0.5) * 120
      draw.circle(P(x, y), radius: (1.2 + 2 * pr(k, 5)) * u, fill: col.transparentize(45%), stroke: none)
    }
  }
  // 判定边界线
  draw.line(P(ox + 180, oy), P(ox + 260, oy - 420), stroke: (paint: rgb(130, 130, 130), thickness: 0.8pt, dash: (4pt, 3pt)))
  draw.line(P(ox + 360, oy - 190), P(ox + 520, oy), stroke: (paint: rgb(130, 130, 130), thickness: 0.8pt, dash: (4pt, 3pt)))
  for (x, y, lab) in ((ox + 50, oy - 40, "0"), (ox + 300, oy - 80, "1"), (ox + 460, oy - 270, "2")) {
    draw.content(P(x, y), text(size: 9pt, weight: "bold")[#lab], anchor: "center")
  }

  // 面板 b：等位基因剂量与表型关联
  panel(P, 680, 30, "(b)")
  let bx0 = 760
  let bx1 = 1360
  let by0 = 590
  let by1 = 90
  draw.line(P(bx0, by0), P(bx1, by0), stroke: 0.9pt + ink)
  draw.line(P(bx0, by0), P(bx0, by1), stroke: 0.9pt + ink)
  draw.content(P((bx0 + bx1) / 2, by0 + 38), text(size: 8.5pt)[等位基因剂量（0、1、2）], anchor: "center")
  draw.content(P(730, 350), rotate(-90deg, reflow: true, text(size: 8.5pt)[肉色评分/校正均值]), anchor: "center")
  // 三组箱线图 + 点
  for (k, col) in ((0, rgb(220, 80, 60)), (1, rgb(240, 190, 70)), (2, rgb(70, 140, 200))) {
    let cx = bx0 + 110 + k * 190
    for j in range(0, 70) {
      let x = cx + (pr(j, k * 9 + 1) - 0.5) * 110
      let yv = 3.0 + k * 0.8 + (pr(j, k * 9 + 2) - 0.5) * 2.2
      draw.circle(P(x, by0 - yv / 9 * (by0 - by1)), radius: 2.2 * u, fill: col.transparentize(30%), stroke: none)
    }
    // 回归直线（斜率正）
    draw.line(P(bx0 + 40, by0 - 2.2 / 9 * (by0 - by1)), P(bx1 - 40, by0 - 5.0 / 9 * (by0 - by1)), stroke: 1.4pt + rgb(50, 50, 50))
  }
  draw.content(P(bx1 - 30, by1 + 40), text(size: 8pt)[R² = 0.21, P = 8.0 × 10⁻⁶, N = 94], anchor: "east")
})
