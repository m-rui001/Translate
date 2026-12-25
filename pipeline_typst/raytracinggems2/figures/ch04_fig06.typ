// ============================================================
// 图 4-6：三角形内重心坐标命名约定（左）与重心 de Casteljau
// 构造二次 Bézier 面片（右）。坐标沿用原图 849×360 像素。
// ============================================================
#set page(width: 849pt, height: 360pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 24pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

#let tri(a, b, c, stroke: 1.6pt + black) = {
  draw.line(..(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1))), close: true, stroke: stroke)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 360), fill: white, stroke: none)

  // ---------- 左图：三角形 ABC 与内点 P ----------
  let A = (76, 300)
  let B = (600, 300)
  let C = (470, 72)
  let Pt = (400, 214)
  tri(A, B, C)
  // 从三个顶点到 P 的虚线
  for v in (A, B, C) {
    draw.line(P(v.at(0), v.at(1)), P(Pt.at(0), Pt.at(1)), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))
  }
  // 顶点圆点与标签
  for (v, lab, dx, dy) in ((A, "A", -24, 6), (B, "B", 16, 8), (C, "C", 10, -14)) {
    draw.circle(P(v.at(0), v.at(1)), radius: 3, fill: black, stroke: none)
    draw.content(P(v.at(0) + dx, v.at(1) + dy), anchor: "center", text(size: 24pt, style: "italic")[#lab])
  }
  draw.circle(P(Pt.at(0), Pt.at(1)), radius: 3, fill: black, stroke: none)
  draw.content(P(Pt.at(0) + 22, Pt.at(1) - 2), anchor: "west", text(size: 24pt, style: "italic")[P])
  // u, v, w 三个区域标注
  draw.content(P(470, 168), anchor: "center", text(size: 24pt, style: "italic")[u])
  draw.content(P(360, 145), anchor: "center", text(size: 24pt, style: "italic")[v])
  draw.content(P(400, 260), anchor: "center", text(size: 24pt, style: "italic")[w])

  // ---------- 右图：重心 de Casteljau ----------
  let A2 = (74, 300)
  let B2 = (620, 300)
  let C2 = (478, 78)
  let AB = (340, 300)
  let BC = (570, 175)
  let CA = (330, 175)
  let Ap = (150, 282)
  let Bp = (565, 262)
  let Cp = (430, 140)
  let Pp = (335, 262)
  tri(A2, B2, C2)
  // 内部辅助三角形（实线）与到 A/B/C 的连线
  tri(Ap, Bp, Cp, stroke: 1.5pt + black)
  // AB-BC-CA 与内部连线的虚线
  for (p, q) in ((AB, Bp), (BC, Bp), (CA, Cp), (AB, Pp), (BC, Pp), (CA, Pp), (Ap, Pp), (Cp, Pp)) {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  }
  draw.line(P(AB.at(0), AB.at(1)), P(BC.at(0), BC.at(1)), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(BC.at(0), BC.at(1)), P(CA.at(0), CA.at(1)), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(CA.at(0), CA.at(1)), P(AB.at(0), AB.at(1)), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  // 点
  for (v, lab, dx, dy) in (
    (A2, "A", -22, 4), (B2, "B", 16, 8), (C2, "C", 10, -14),
    (AB, "AB", 0, 26), (BC, "BC", 28, 0), (CA, "CA", -20, -8),
    (Ap, "A′", -10, 26), (Bp, "B′", 12, 22), (Cp, "C′", 12, -12),
    (Pp, "P′", -12, 22),
  ) {
    draw.circle(P(v.at(0), v.at(1)), radius: 3, fill: black, stroke: none)
    draw.content(P(v.at(0) + dx, v.at(1) + dy), anchor: "center", text(size: 23pt, style: "italic")[#lab])
  }

  // 底部绿色分隔线
  draw.line(P(14, 345), P(836, 345), stroke: 4pt + rgb(0, 71, 49))
})
