// =====================================================================
// 图 6.2 —— 女性与男性 N170 潜伏期（按半球与刺激对侧性）
// 原图：fig6_2.png（626×506 px）
// 左：左半球（Crossed LVF/RH→LH 与 Uncrossed RVF/LH）；
// 右：右半球（Crossed RVF/LH→RH 与 Uncrossed LVF/RH）。
// 柱：女性（粉红）/男性（浅灰），带 ±SD 误差棒与均值圆点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 626
#let PH = 540
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.4pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-w = rgb("#d99a9a")
#let c-m = rgb("#d9d9d9")

#context canvas({
  draw.rect(P(0, 0), P(PW, 540), fill: white, stroke: none)

  // y 轴函数：0.150–0.205
  let vy(v) = 475 - (v - 0.150) / 0.055 * 445

  // 两个面板坐标框
  let panel(x1, x2) = {
    draw.rect(P(x1, 30), P(x2, 475), fill: none, stroke: (paint: rgb("#444444"), thickness: 1pt))
    for i in range(0, 12) {
      let v = 0.150 + i * 0.005
      let y = vy(v)
      draw.line(P(x1, y), P(x2, y), stroke: (paint: rgb("#dcdcdc"), thickness: 0.6pt))
      if x1 < 60 {
        draw.line(P(x1 - 4, y), P(x1, y), stroke: (paint: black, thickness: 1pt))
        draw.content(P(x1 - 7, y), text(size: 6.8pt)[#(calc.round(v, digits: 3))], anchor: "east")
      }
    }
  }
  panel(48, 322)
  panel(356, 624)
  draw.content(P(5, 250), rotate(-90deg, reflow: true, text(size: 8.4pt)[N1 潜伏期（s）]), anchor: "center")

  // 柱 + 误差棒 + 均值圆点
  let bar(cx, v, err, col) = {
    draw.rect(P(cx - 13, vy(v)), P(cx + 13, 475), fill: col, stroke: (paint: rgb("#555555"), thickness: 0.8pt))
    draw.line(P(cx, vy(v + err)), P(cx, vy(v - err)), stroke: (paint: black, thickness: 1pt))
    draw.line(P(cx - 6, vy(v + err)), P(cx + 6, vy(v + err)), stroke: (paint: black, thickness: 1pt))
    draw.line(P(cx - 6, vy(v - err)), P(cx + 6, vy(v - err)), stroke: (paint: black, thickness: 1pt))
    draw.circle(P(cx, vy(v)), radius: 4 * u, fill: white, stroke: (paint: rgb("#333333"), thickness: 1pt))
  }
  // 左半球
  bar(88, 0.173, 0.012, c-w)
  bar(119, 0.1705, 0.0115, c-m)
  bar(249, 0.165, 0.012, c-w)
  bar(280, 0.1685, 0.0115, c-m)
  // 右半球
  bar(397, 0.1775, 0.015, c-w)
  bar(428, 0.185, 0.015, c-m)
  bar(495, 0.1685, 0.0105, c-w)
  bar(526, 0.169, 0.010, c-m)

  // 面板标题与轴标签
  draw.content(P(104, 16), text(size: 8.2pt)[交叉], anchor: "center")
  draw.content(P(104, 34), text(size: 8.2pt)[LVF/RH -->LH], anchor: "center")
  draw.content(P(265, 16), text(size: 8.2pt)[非交叉], anchor: "center")
  draw.content(P(265, 34), text(size: 8.2pt)[RVF/LH], anchor: "center")
  draw.content(P(415, 16), text(size: 8.2pt)[交叉], anchor: "center")
  draw.content(P(415, 34), text(size: 8.2pt)[RVF/LH -->RH], anchor: "center")
  draw.content(P(575, 16), text(size: 8.2pt)[非交叉], anchor: "center")
  draw.content(P(575, 34), text(size: 8.2pt)[LVF/RH], anchor: "center")
  draw.content(P(104, 495), text(size: 8.4pt)[同侧], anchor: "center")
  draw.content(P(265, 495), text(size: 8.4pt)[对侧], anchor: "center")
  draw.content(P(415, 495), text(size: 8.4pt)[同侧], anchor: "center")
  draw.content(P(510, 495), text(size: 8.4pt)[对侧], anchor: "center")
  draw.content(P(185, 524), text(size: 8.4pt)[左半球], anchor: "center")
  draw.content(P(490, 524), text(size: 8.4pt)[右半球], anchor: "center")

  // 图例
  draw.rect(P(68, 64), P(182, 112), fill: white, stroke: (paint: rgb("#cccccc"), thickness: 0.8pt))
  draw.rect(P(78, 72), P(96, 90), fill: c-w, stroke: (paint: rgb("#555555"), thickness: 0.8pt))
  draw.content(P(104, 81), text(size: 8pt)[女性], anchor: "west")
  draw.rect(P(78, 93), P(96, 111), fill: c-m, stroke: (paint: rgb("#555555"), thickness: 0.8pt))
  draw.content(P(104, 102), text(size: 8pt)[男性], anchor: "west")
})
