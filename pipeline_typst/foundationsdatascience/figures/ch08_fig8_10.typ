// 图 8.10：图的 m 重复制（m-fold replication）与边数关系
#set page(width: 16cm, height: 14.65cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1492.0
#let PH = 996.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

// 画一个圆内的 4 点图；边集合用端点索引表示（0=左上,1=右上,2=中,3=下）
#let copy(cx, cy, edges) = {
  draw.circle(P(cx, cy), radius: 95 * u, stroke: 1.2pt)
  let pts = ((cx - 50, cy - 48), (cx + 50, cy - 48), (cx, cy + 15), (cx, cy + 70))
  for (i, j) in edges {
    draw.line(P(..pts.at(i)), P(..pts.at(j)), stroke: 1.0pt)
  }
  for p in pts {
    draw.circle(P(..p), radius: 9 * u, fill: black)
  }
}

// 花括号（横向）
#let brace(x0, x1, y, depth: 35, stroke: 2.6pt) = {
  let xm = (x0 + x1) / 2
  draw.line(P(x0, y), P(x0 + 25, y + depth * 0.7), P(xm - 25, y + depth * 0.7),
    P(xm, y + depth), P(xm + 25, y + depth * 0.7), P(x1 - 25, y + depth * 0.7),
    P(x1, y), stroke: stroke)
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 上半部分 ----------
  let xs = (110, 330, 550, 770)
  let ytop = 95
  // 四份 G 副本
  copy(xs.at(0), ytop, ())
  copy(xs.at(1), ytop, ((2, 0), (2, 1), (2, 3)))
  copy(xs.at(2), ytop, ((2, 3),))
  copy(xs.at(3), ytop, ((2, 1),))
  brace(20, 865, 200)
  draw.content(P(440, 285), anchor: "center", text(size: 14pt)[$G$ 的副本])

  // 右侧 m 重复制 H
  copy(1100, ytop, ((2, 0), (2, 1), (2, 3)))
  draw.content(P(1120, 285), anchor: "center", text(size: 14pt)[
    $m$ 重复制 \
    $H$
  ])

  // 说明文字
  draw.content(P(30, 400), anchor: "north-west", text(size: 14pt)[
    若任一图有三条或更多条边，则其 $m$ 重复制 \
    也有三条或更多条边。
  ])

  // ---------- 下半部分 ----------
  let ybot = 660
  copy(xs.at(0), ybot, ((2, 3),))
  copy(xs.at(1), ybot, ((2, 0), (2, 3)))
  copy(xs.at(2), ybot, ((2, 3),))
  copy(xs.at(3), ybot, ((2, 1),))
  brace(20, 865, 765)
  draw.content(P(440, 850), anchor: "center", text(size: 14pt)[$G$ 的副本])

  copy(1100, ybot, ((2, 0), (2, 1), (2, 3)))
  draw.content(P(1120, 850), anchor: "center", text(size: 14pt)[
    $m$ 重复制 \
    $H$
  ])

  draw.content(P(30, 960), anchor: "north-west", text(size: 14pt)[
    即使没有图有三条或更多条边，其 $m$ 重复制 \
    仍可能有三条或更多条边。
  ])
})
