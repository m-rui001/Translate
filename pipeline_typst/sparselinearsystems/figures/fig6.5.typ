// 图 6.5 传递约简前后的小 DAG 对比（手工 CeTZ 重绘）
// 上排：左为原图（含冗余边 1→5）；右为约简后的图。
// 下排：左为含 2→7 冗余边的图；右为约简后的图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mat.typ": *

#let W = 803
#let H = 305
#let width = 18cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Times New Roman",), lang: "en", size: 11pt)

#let R = 26
#let fs = 18pt

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左上 ----
  let a1 = (44, 89, "1")
  let a3 = (115, 3, "3")
  let a5 = (202, 89, "5")
  let a6 = (322, 90, "6")
  for (a, b) in ((a3, a1), (a3, a5), (a3, a6), (a1, a5), (a5, a6)) {
    arrow(P, (a.at(0), a.at(1)), (b.at(0), b.at(1)), r: R)
  }
  for (x, y, t) in (a1, a3, a5, a6) { node(P, u, x, y, R, t, fs: fs) }

  // ---- 右上 ----
  let b1 = (479, 90, "1")
  let b3 = (547, 5, "3")
  let b5 = (635, 90, "5")
  let b6 = (756, 90, "6")
  for (a, b) in ((b3, b1), (b3, b5), (b3, b6), (b5, b6)) {
    arrow(P, (a.at(0), a.at(1)), (b.at(0), b.at(1)), r: R)
  }
  for (x, y, t) in (b1, b3, b5, b6) { node(P, u, x, y, R, t, fs: fs) }

  // ---- 左下 ----
  let c2 = (106, 261, "2")
  let c4 = (174, 176, "4")
  let c7 = (261, 261, "7")
  for (a, b) in ((c2, c4), (c4, c7), (c2, c7)) {
    arrow(P, (a.at(0), a.at(1)), (b.at(0), b.at(1)), r: R)
  }
  for (x, y, t) in (c2, c4, c7) { node(P, u, x, y, R, t, fs: fs) }

  // ---- 右下 ----
  let d2 = (541, 260, "2")
  let d4 = (609, 175, "4")
  let d7 = (695, 262, "7")
  for (a, b) in ((d2, d4), (d4, d7)) {
    arrow(P, (a.at(0), a.at(1)), (b.at(0), b.at(1)), r: R)
  }
  for (x, y, t) in (d2, d4, d7) { node(P, u, x, y, R, t, fs: fs) }
})
