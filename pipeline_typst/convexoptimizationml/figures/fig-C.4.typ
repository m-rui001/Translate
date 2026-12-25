// 图 C.4 在单张图中绘制多个 MNIST 图像样本（6×10，矢量笔画示意）
#set page(width: 12.8cm, height: 8.9cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "vcommon.typ": *

#let Wpx = 509
#let Hpx = 354
#let u = 12.8cm / Wpx

// 手写数字笔画字典：每个数字由若干条折线笔画组成
#let strokes(d) = {
  if d == 0 {
    (((-7, 0), (-6, -6), (-2, -9), (3, -9), (7, -5), (7, 1), (6, 6), (1, 9), (-4, 8), (-7, 3), (-7, 0)),)
  } else if d == 1 {
    (((0, -9), (0, 9)),)
  } else if d == 2 {
    (((-7, -6), (-3, -9), (3, -9), (7, -5), (6, -1), (1, 2), (-7, 8), (8, 8)),)
  } else if d == 3 {
    (((-7, -8), (5, -8), (0, -2), (7, 1), (8, 6), (3, 9), (-5, 8)),)
  } else if d == 4 {
    (((3, -9), (3, 9)), ((-8, 2), (8, 2)), ((3, -9), (-7, 4)),)
  } else if d == 5 {
    (((7, -8), (-5, -8), (-6, -2), (3, -3), (8, 1), (7, 7), (0, 9), (-7, 7)),)
  } else if d == 6 {
    (((5, -9), (-2, -5), (-7, 1), (-6, 7), (0, 9), (6, 6), (7, 2), (3, -1), (-4, 0)),)
  } else if d == 7 {
    (((-7, -8), (7, -8)), ((7, -8), (0, 9)),)
  } else if d == 8 {
    (((-5, -4), (-1, -9), (4, -8), (5, -4), (1, 0), (-5, 2), (-6, 6), (-2, 9), (4, 9), (7, 5), (4, 1), (-3, 0), (-5, -4)),)
  } else {
    (((6, -9), (-3, -8), (-7, -4), (-4, 0), (3, 1), (7, -4), (6, -9)), ((7, 0), (5, 7), (0, 9), (-4, 7)),)
  }
}

#context canvas(length: u, {
  draw.rect(P(0, 0), P(Wpx, Hpx), fill: white, stroke: none)
  let rows = (
    "0419213143",
    "5361728694",
    "0911243273",
    "8690560761",
    "8793985933",
    "0749809414",
  )
  let cw = 49
  let rh = 56
  for (i, row) in rows.enumerate() {
    for j in range(0, 10) {
      let d = int(row.at(j))
      let cx = 30 + j * cw
      let cy = 30 + i * rh
      for stroke in strokes(d) {
        let pts = ()
        for p in stroke { pts.push(P(cx + p.at(0), cy + p.at(1))) }
        if pts.len() >= 2 {
          draw.line(..pts, stroke: (paint: ink, thickness: 2.3pt))
        }
      }
    }
  }
})
