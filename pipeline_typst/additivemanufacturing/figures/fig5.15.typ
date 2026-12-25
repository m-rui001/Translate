// =====================================================================
// 图 5.15 —— 优化问题（Altair Inspire 优化前支架的三处局部放大）
// 原图：figures/fig5.15.jpg（778×301）
// 结构：三幅并排的轴测 CAD 局部图：左侧显示支架连接处与灰色安装
//       衬套的接触；中间为支架内部有机镂空；右侧为灰色圆柱衬套
//       与暗红支架的装配关系。左下角注 Altair® Inspire™。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 301
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let maroon = rgb("#7a3a3a")
#let maroon2 = rgb("#5a2828")
#let maroon3 = rgb("#9a5a5a")
#let bush = rgb("#a8a8a8")
#let bush2 = rgb("#7a7a7a")
#let bush3 = rgb("#c8c8c8")

// 轴测圆柱（灰色衬套，轴向沿画面左下—右上）
#let cyl(cx, cy, r, len, ang: 0deg) = {
  // 侧壁
  draw.rect(P(cx - r, cy - len), P(cx + r, cy), fill: bush, stroke: 0.6pt + bush2)
  ell(cx, cy - len, r, r * 0.55, fill: bush3, stroke: 0.6pt + bush2)
  ell(cx, cy, r, r * 0.55, fill: bush2, stroke: 0.6pt + bush2)
  ell(cx, cy, r * 0.55, r * 0.32, fill: rgb("#e8e8e8"), stroke: 0.5pt + bush2)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：连接处 =================
  // 支架主干（暗红，斜向）
  pl(((4, 130), (70, 66), (216, 20), (232, 46), (130, 82), (88, 130), (120, 182), (176, 250), (140, 262), (82, 212), (36, 190), (4, 200)), close: true, fill: maroon, stroke: 0.8pt + maroon2)
  // 左支腿
  pl(((4, 200), (52, 172), (106, 250), (150, 282), (118, 286), (60, 240), (4, 230)), close: true, fill: maroon2, stroke: 0.7pt + maroon2)
  // 镂空（白/浅灰）
  pl(((70, 110), (128, 86), (160, 96), (120, 110), (76, 150)), close: true, fill: rgb("#e0e0e0"), stroke: 0.5pt + maroon2)
  // 灰色衬套（两组圆柱）
  cyl(196, 52, 26, 44, ang: 12deg)
  cyl(228, 56, 24, 42, ang: 12deg)
  // 圆环端面
  ell(196, 52, 26, 14, fill: bush3, stroke: 0.7pt + bush2)
  ell(196, 52, 14, 8, fill: maroon, stroke: 0.6pt + maroon2)
  ell(228, 56, 24, 13, fill: bush3, stroke: 0.7pt + bush2)
  ell(228, 56, 12, 7, fill: maroon, stroke: 0.6pt + maroon2)

  // ================= 中：内部镂空 =================
  // 暗红桁架带（多条斜梁）
  pl(((262, 30), (300, 20), (330, 50), (300, 76), (264, 70)), close: true, fill: maroon, stroke: 0.7pt + maroon2)
  // 上方水平梁（细）
  pl(((292, 42), (520, 20), (540, 44), (310, 70)), close: true, fill: maroon2, stroke: 0.7pt + maroon2)
  // 下方镂空骨架
  pl(((268, 86), (320, 74), (420, 116), (480, 86), (540, 104), (540, 150), (470, 168), (392, 160), (330, 196), (268, 190)), close: true, fill: maroon, stroke: 0.8pt + maroon2)
  // 镂空孔
  ell(332, 106, 24, 12, fill: white, stroke: 0.6pt + maroon2)
  ell(432, 128, 34, 14, fill: white, stroke: 0.6pt + maroon2)
  ell(374, 162, 18, 10, fill: white, stroke: 0.6pt + maroon2)
  ell(482, 126, 20, 10, fill: white, stroke: 0.6pt + maroon2)
  // 左上灰色衬套
  cyl(286, 28, 22, 34, ang: 10deg)
  ell(286, 28, 22, 12, fill: bush3, stroke: 0.7pt + bush2)
  ell(286, 28, 11, 6, fill: maroon, stroke: 0.6pt + maroon2)
  // 高光
  pl(((330, 86), (410, 112), (416, 104), (336, 78)), close: true, fill: maroon3, stroke: none)

  // ================= 右：大圆柱衬套 =================
  // 暗红支架背景
  pl(((560, 24), (640, 10), (778, 70), (778, 200), (720, 224), (640, 196), (600, 140), (560, 120)), close: true, fill: maroon, stroke: 0.8pt + maroon2)
  pl(((560, 120), (600, 140), (640, 196), (620, 250), (560, 226)), close: true, fill: maroon2, stroke: 0.7pt + maroon2)
  // 大衬套（斜向大圆柱，浅灰）
  // 圆柱从左上 (600,70) 到右下 (690,230)
  pl(((576, 74), (640, 28), (704, 86), (704, 160), (640, 216), (576, 150)), close: true, fill: bush, stroke: 0.8pt + bush2)
  ell(610, 54, 34, 20, fill: bush3, stroke: 0.7pt + bush2)
  ell(610, 54, 18, 10, fill: bush2, stroke: 0.6pt + bush2)
  ell(662, 186, 34, 20, fill: bush3, stroke: 0.8pt + bush2)
  ell(662, 186, 26, 15, fill: rgb("#b8b8b8"), stroke: 0.5pt + bush2)
  // 深灰底座（衬套下端）
  draw.rect(P(612, 180), P(712, 250), fill: rgb("#5a5a5a"), stroke: 0.7pt + rgb("#333333"), radius: 4pt)
  ell(662, 180, 50, 24, fill: rgb("#6a6a6a"), stroke: 0.7pt + rgb("#333333"))

  // ================= 文字 =================
  txt(4, 286, [Altair® Inspire™], size: 12pt, fill: black)
})
