// =====================================================================
// 图 11.3 —— FCC 晶胞中的 Thompson 四面体 ABCD 与位错节点 δ
// 原图：figures/fig_11_3.png（673×643）
// 坐标轴：001（向上）、010（向右）、100（斜向左下）；BD 对角线虚线，δ 点标注
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 673
#let H = 643
#let wcm = 10.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 立方体骨架（细线） ----------------
  let thin = rgb("#222222") + 1.1pt
  let A = (135, 252)
  let B = (473, 177)
  let C = (400, 525)
  let D = (200, 440)
  let fTR = (400, 252)
  let fBL = (135, 525)
  let bTL = (200, 177)
  let bBR = (473, 450)
  // 前面、后面、深度方向棱
  for (p, q) in ((A, fTR), (fTR, C), (C, fBL), (fBL, A), (bTL, B), (B, bBR), (bBR, D), (D, bTL), (A, bTL), (fTR, B), (C, bBR), (fBL, D)) {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: thin)
  }

  // ---------------- 坐标轴（从 D 出发） ----------------
  let ax = black + 1.6pt
  // 001 向上
  draw.line(P(200, 440), P(200, 34), stroke: ax)
  ln(((200, 32), (193, 50), (207, 50)), fill: black, stroke: none)
  // 010 向右
  draw.line(P(200, 440), P(580, 440), stroke: ax)
  ln(((584, 440), (566, 433), (566, 447)), fill: black, stroke: none)
  // 100 向左下
  draw.line(P(200, 440), P(74, 592), stroke: ax)
  ln(((71, 595), (89, 585), (80, 577)), fill: black, stroke: none)
  txt(215, 22, [001], size: 16pt)
  txt(612, 442, [010], size: 16pt)
  txt(38, 622, [100], size: 16pt)

  // ---------------- Thompson 四面体（粗线） ----------------
  let thick = black + 2.2pt
  draw.line(P(A.at(0), A.at(1)), P(B.at(0), B.at(1)), stroke: thick)
  draw.line(P(A.at(0), A.at(1)), P(C.at(0), C.at(1)), stroke: thick)
  draw.line(P(A.at(0), A.at(1)), P(D.at(0), D.at(1)), stroke: thick)
  draw.line(P(B.at(0), B.at(1)), P(C.at(0), C.at(1)), stroke: thick)
  draw.line(P(C.at(0), C.at(1)), P(D.at(0), D.at(1)), stroke: thick)
  // BD 为虚线（从 B 到 D），δ 位于其上
  draw.line(P(B.at(0), B.at(1)), P(D.at(0), D.at(1)), stroke: (paint: black, thickness: 2.0pt, dash: "dashed"))

  // ---------------- δ 点与标注 ----------------
  circ(338, 308, 7.5, fill: black, stroke: none)
  txt(313, 296, [$delta$], size: 17pt)
  txt(345, 366, [(d)], size: 15pt)

  // ---------------- 顶点字母 ----------------
  txt(92, 264, [A], size: 18pt, font: "Arial")
  txt(502, 155, [B], size: 18pt, font: "Arial")
  txt(398, 568, [C], size: 18pt, font: "Arial")
  txt(174, 440, [D], size: 18pt, font: "Arial")
})
