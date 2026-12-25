// =====================================================================
// 图 5.10 —— 转录调控相互作用并不保守
// 原图：pipeline_typst/bacterialgenomes/figures/fig5.10.png（1280×720）
// (A) 大肠杆菌 K12；(B) 枯草芽孢杆菌。微阵列表达相似性（Pearson r）分布：
// 实线空心圆=预测操纵子对，虚线三角=真实/推定 regulon 基因对，点线+=真实 regulon 对，
// 灰色 x=随机基因对。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1280
#set page(width: W * 1cm, height: 720 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 分箱中心与各序列取值（按原图逐点量取近似）
#let bins = (-0.9, -0.7, -0.5, -0.3, -0.1, 0.1, 0.3, 0.5, 0.7, 0.9)
#let A-op = (0.0, 0.0, 0.0, 0.02, 0.15, 0.265, 0.245, 0.18, 0.13, 0.0)
#let A-reg = (0.0, 0.002, 0.0, 0.045, 0.105, 0.20, 0.235, 0.145, 0.155, 0.075)
#let A-rand = (0.0, 0.02, 0.11, 0.24, 0.237, 0.195, 0.095, 0.07, 0.035, 0.02)
#let B-op = (0.0, 0.0, 0.005, 0.025, 0.065, 0.075, 0.12, 0.155, 0.215, 0.39)
#let B-put = (0.0, 0.0, 0.0, 0.03, 0.08, 0.13, 0.14, 0.15, 0.23, 0.115)
#let B-true = (0.0, 0.0, 0.0, 0.028, 0.06, 0.068, 0.14, 0.19, 0.235, 0.055)
#let B-rand = (0.0, 0.02, 0.06, 0.12, 0.185, 0.19, 0.13, 0.09, 0.035, 0.02)

#context canvas({
  draw.rect(P(0, 0), P(1280, 720), fill: white, stroke: none)

  // 两个面板的绘图区：y 0..0.5 → 568..215；A x -1..1 → 138..558；B x → 746..1205
  let yv(v) = 568 - v / 0.5 * (568 - 215)
  let xa(v) = 138 + (v + 1) / 2 * (558 - 138)
  let xb(v) = 746 + (v + 1) / 2 * (1183 - 746)

  // ---------------- 面板 A ----------------
  draw.rect(P(118, 152), P(578, 582), stroke: 0.8pt, fill: none)
  draw.content(P(348, 108), text(size: 11.5pt)[(A) #emph[Escherichia coli] K12], anchor: "center")
  draw.content(P(22, 355), text(size: 10pt, rotate(-90deg, reflow: true)[比例]), anchor: "center")
  draw.content(P(348, 618), text(size: 10pt)[微阵列相似性（Pearson r）], anchor: "center")
  for v in (-1.0, -0.5, 0.0, 0.5, 1.0) {
    draw.line(P(xa(v), 568), P(xa(v), 575), stroke: 0.8pt)
    let lab = if v == -1.0 { "−1.0" } else if v == -0.5 { "−0.5" } else if v == 0.0 { "0.0" } else if v == 0.5 { "0.5" } else { "1.0" }
    draw.content(P(xa(v), 590), text(size: 9pt)[#lab], anchor: "center")
  }
  for v in (0.0, 0.1, 0.2, 0.3, 0.4, 0.5) {
    draw.line(P(118, yv(v)), P(126, yv(v)), stroke: 0.8pt)
    draw.content(P(112, yv(v)), text(size: 9pt, [#v]), anchor: "center")
  }
  // 图例框
  draw.rect(P(135, 195), P(425, 300), stroke: 0.8pt, fill: white)
  // 序列绘制 helper
  let series(xmap, vals, col, dash, mark) = {
    for i in range(vals.len() - 1) {
      let p1 = P(xmap(bins.at(i)), yv(vals.at(i)))
      let p2 = P(xmap(bins.at(i + 1)), yv(vals.at(i + 1)))
      if dash == "dashed" { draw.line(p1, p2, stroke: (paint: col, thickness: 1.1pt, dash: "dashed")) }
      else if dash == "dotted" { draw.line(p1, p2, stroke: (paint: col, thickness: 1.1pt, dash: (0.8pt, 2pt))) }
      else { draw.line(p1, p2, stroke: 1.1pt + col) }
    }
    for i in range(vals.len()) {
      let p = P(xmap(bins.at(i)), yv(vals.at(i)))
      if mark == "circle" { draw.circle(p, radius: 2.6pt, fill: white, stroke: 1pt + col) }
      else if mark == "triangle" { draw.line(P(xmap(bins.at(i)) - 3.4, yv(vals.at(i)) + 2.6), P(xmap(bins.at(i)) + 3.4, yv(vals.at(i)) + 2.6), P(xmap(bins.at(i)), yv(vals.at(i)) - 3.4), close: true, fill: white, stroke: 1pt + col) }
      else if mark == "plus" { draw.line(P(xmap(bins.at(i)) - 3, yv(vals.at(i))), P(xmap(bins.at(i)) + 3, yv(vals.at(i))), stroke: 1pt + col); draw.line(P(xmap(bins.at(i)), yv(vals.at(i)) - 3), P(xmap(bins.at(i)), yv(vals.at(i)) + 3), stroke: 1pt + col) }
      else if mark == "x" { draw.line(P(xmap(bins.at(i)) - 3, yv(vals.at(i)) - 3), P(xmap(bins.at(i)) + 3, yv(vals.at(i)) + 3), stroke: 1pt + col); draw.line(P(xmap(bins.at(i)) - 3, yv(vals.at(i)) + 3), P(xmap(bins.at(i)) + 3, yv(vals.at(i)) - 3), stroke: 1pt + col) }
    }
  }
  // A 数据与图例
  series(xa, A-op, black, "solid", "circle")
  series(xa, A-reg, black, "dashed", "triangle")
  series(xa, A-rand, rgb("#a8a8a8"), "solid", "x")
  draw.line(P(150, 218), P(182, 218), stroke: 1pt + black)
  draw.circle(P(166, 218), radius: 2.6pt, fill: white, stroke: 1pt + black)
  draw.content(P(190, 218), text(size: 8.5pt)[预测操纵子对（n=1612）], anchor: "west")
  draw.line(P(150, 245), P(182, 245), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.line(P(163, 242), P(169, 242), P(166, 248), close: true, fill: white, stroke: 1pt + black)
  draw.content(P(190, 245), text(size: 8.5pt)[基因对真实调控子（n=690）], anchor: "west")
  draw.line(P(150, 272), P(182, 272), stroke: 1pt + rgb("#a8a8a8"))
  draw.line(P(162, 268), P(170, 276), stroke: 1pt + rgb("#a8a8a8"))
  draw.line(P(162, 276), P(170, 268), stroke: 1pt + rgb("#a8a8a8"))
  draw.content(P(190, 272), text(size: 8.5pt)[随机对（n=2339）], anchor: "west")

  // ---------------- 面板 B ----------------
  draw.rect(P(726, 152), P(1210, 582), stroke: 0.8pt, fill: none)
  draw.content(P(968, 108), text(size: 11.5pt)[(B) #emph[Bacillus subtilis]], anchor: "center")
  draw.content(P(650, 355), text(size: 10pt, rotate(-90deg, reflow: true)[比例]), anchor: "center")
  draw.content(P(968, 618), text(size: 10pt)[微阵列相似性（Pearson r）], anchor: "center")
  for v in (-1.0, -0.5, 0.0, 0.5, 1.0) {
    draw.line(P(xb(v), 568), P(xb(v), 575), stroke: 0.8pt)
    let lab = if v == -1.0 { "−1.0" } else if v == -0.5 { "−0.5" } else if v == 0.0 { "0.0" } else if v == 0.5 { "0.5" } else { "1.0" }
    draw.content(P(xb(v), 590), text(size: 9pt)[#lab], anchor: "center")
  }
  for v in (0.0, 0.1, 0.2, 0.3, 0.4, 0.5) {
    draw.line(P(726, yv(v)), P(734, yv(v)), stroke: 0.8pt)
    draw.content(P(720, yv(v)), text(size: 9pt, [#v]), anchor: "center")
  }
  draw.rect(P(742, 175), P(1065, 300), stroke: 0.8pt, fill: white)
  series(xb, B-op, black, "solid", "circle")
  series(xb, B-put, black, "dashed", "triangle")
  series(xb, B-true, black, "dotted", "plus")
  series(xb, B-rand, rgb("#a8a8a8"), "solid", "x")
  // B 图例
  draw.line(P(752, 200), P(784, 200), stroke: 1pt + black)
  draw.circle(P(768, 200), radius: 2.6pt, fill: white, stroke: 1pt + black)
  draw.content(P(792, 200), text(size: 8.5pt)[预测操纵子对（n=1597）], anchor: "west")
  draw.line(P(752, 227), P(784, 227), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.line(P(765, 224), P(771, 224), P(768, 230), close: true, fill: white, stroke: 1pt + black)
  draw.content(P(792, 227), text(size: 8.5pt)[基因对推定调控子（n=202）], anchor: "west")
  draw.line(P(752, 254), P(784, 254), stroke: (paint: black, thickness: 1pt, dash: (0.8pt, 2pt)))
  draw.line(P(765, 250), P(771, 250), stroke: 1pt + black)
  draw.line(P(768, 247), P(768, 253), stroke: 1pt + black)
  draw.content(P(792, 254), text(size: 8.5pt)[基因对真实调控子（n=397）], anchor: "west")
  draw.line(P(752, 281), P(784, 281), stroke: 1pt + rgb("#a8a8a8"))
  draw.line(P(764, 277), P(772, 285), stroke: 1pt + rgb("#a8a8a8"))
  draw.line(P(764, 285), P(772, 277), stroke: 1pt + rgb("#a8a8a8"))
  draw.content(P(792, 281), text(size: 8.5pt)[随机对（n=460）], anchor: "west")
})
