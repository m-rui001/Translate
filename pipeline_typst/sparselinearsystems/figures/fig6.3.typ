// 图 6.3 DAG 的传递约简示例（手工 CeTZ 重绘）
// 左：G；中：传递约简 G0；右：与 G 等可达的另一 DAG G'。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 953
#let H = 299
#let width = 18cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 11pt)

#let R = 23

// 圆弧/贝塞尔有向边：末端箭头方向由最后一段控制点决定
#let carrow(p0, c1, c2, p3) = {
  draw.bezier(P(..p0), P(..c1), P(..c2), P(..p3), stroke: (paint: ink, thickness: 1.1pt))
  let dx = p3.at(0) - c2.at(0)
  let dy = p3.at(1) - c2.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let L = 11
  let Wd = 5.5
  let bx = p3.at(0) - ux * L
  let by = p3.at(1) - uy * L
  draw.line(P(bx - uy * Wd, by + ux * Wd), P(..p3), P(bx + uy * Wd, by - ux * Wd), stroke: (paint: ink, thickness: 1.1pt))
}

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 面板 1：G ----
  let n1 = (135, 25, "1")
  let n2 = (43, 133, "2")
  let n3 = (213, 134, "3")
  let n4 = (136, 196, "4")
  let n5 = (283, 258, "5")
  // 直线边
  arrow(P, (n1.at(0), n1.at(1)), (n2.at(0), n2.at(1)), r: R)
  arrow(P, (n1.at(0), n1.at(1)), (n3.at(0), n3.at(1)), r: R)
  arrow(P, (n1.at(0), n1.at(1)), (n4.at(0), n4.at(1)), r: R)
  arrow(P, (n2.at(0), n2.at(1)), (n4.at(0), n4.at(1)), r: R)
  arrow(P, (n3.at(0), n3.at(1)), (n4.at(0), n4.at(1)), r: R)
  arrow(P, (n4.at(0), n4.at(1)), (n5.at(0), n5.at(1)), r: R)
  // 1 -> 5：右侧大弧
  carrow((154, 31), (280, 45), (335, 160), (295, 238))
  // 2 -> 5：底部弧
  carrow((55, 152), (40, 250), (170, 298), (260, 266))
  for (x, y, t) in (n1, n2, n3, n4, n5) { node(P, u, x, y, R, t, fs: 17pt) }

  // ---- 面板 2：传递约简 G0 ----
  let m1 = (522, 6, "1")
  let m2 = (448, 85, "2")
  let m3 = (597, 86, "3")
  let m4 = (522, 161, "4")
  let m5 = (522, 259, "5")
  for (a, b) in ((m1, m2), (m1, m3), (m2, m4), (m3, m4), (m4, m5)) {
    arrow(P, (a.at(0), a.at(1)), (b.at(0), b.at(1)), r: R)
  }
  for (x, y, t) in (m1, m2, m3, m4, m5) { node(P, u, x, y, R, t, fs: 17pt) }

  // ---- 面板 3：等可达 DAG G' ----
  let k1 = (835, 6, "1")
  let k2 = (761, 85, "2")
  let k3 = (910, 86, "3")
  let k4 = (835, 161, "4")
  let k5 = (835, 259, "5")
  for (a, b) in ((k1, k2), (k1, k3), (k1, k4), (k2, k4), (k3, k4), (k4, k5)) {
    arrow(P, (a.at(0), a.at(1)), (b.at(0), b.at(1)), r: R)
  }
  for (x, y, t) in (k1, k2, k3, k4, k5) { node(P, u, x, y, R, t, fs: 17pt) }
})
