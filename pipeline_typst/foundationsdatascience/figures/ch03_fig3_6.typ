// 图 3.6：点集与关联矩阵 M 的两种示例（a、b）
#set page(width: 18cm, height: 4.64cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1910.0
#let PH = 492.0
#let u = 18cm / PW
#let P(x, y) = (x * u, -y * u)

// 画一个带标签的点
#let pt(x, y, lx, ly, label, anchor: "center") = {
  draw.circle(P(x, y), radius: 4.5 * u, fill: black)
  draw.content(P(lx, ly), anchor: anchor, text(size: 13pt)[#label])
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左图 a ----------
  draw.line(P(130, 15), P(130, 330), stroke: 1.0pt)
  draw.line(P(130, 330), P(485, 330), stroke: 1.0pt)
  pt(130, 90, 95, 62, [$(0, 3)$])
  pt(220, 220, 245, 235, [$(1, 1)$])
  pt(395, 330, 400, 285, [$(3, 0)$])
  draw.content(P(700, 175), anchor: "center", text(size: 15pt)[$M = mat(1, 1; 0, 3; 3, 0)$])

  // ---------- 右图 b ----------
  draw.line(P(1185, 15), P(1185, 330), stroke: 1.0pt)
  draw.line(P(1185, 330), P(1540, 330), stroke: 1.0pt)
  pt(1185, 240, 1130, 235, [$(0, 2)$])
  pt(1265, 85, 1250, 55, [$(1, 3)$])
  pt(1355, 330, 1420, 300, [$(2, 0)$])
  pt(1435, 230, 1470, 235, [$(3, 1)$])
  draw.content(P(1670, 205), anchor: "center", text(size: 15pt)[$M = mat(0, 2; 2, 0; 1, 3; 3, 1)$])

  // 子图标注
  draw.content(P(500, 445), anchor: "center", text(size: 13pt)[图 3.6 a])
  draw.content(P(1520, 445), anchor: "center", text(size: 13pt)[图 3.6 b])
})
