// =====================================================================
// 图 7.28 —— 获得 AM 零件的全部步骤概览
// 原图：figures/fig7.28.jpg（510×392）
// 结构：中心深蓝圆“增材制造零件”，外圈灰色环上分布 4 个节点：
//       设计、材料、增材制造工艺及后处理、零件评估。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 392
#let kit = kit(W, H, wcm: 10.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 10.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let navy = rgb("#2f4f7a")
#let navy2 = rgb("#22395a")

// 立体圆盘节点：先画下方深色侧面，再画上方圆面与白字
#let disk(cx, cy, r) = {
  circle(cx, cy + 7, r, fill: navy2, stroke: none)
  circle(cx, cy, r, fill: navy, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 灰色环
  ell(256, 196, 176, 150, stroke: 9pt + rgb("#c8c8cc"))
  // 中心大圆盘
  disk(258, 182, 96)
  txt(258, 182, [增材制造零件], size: 23pt, fill: white, weight: "bold")
  // 上方：设计
  disk(194, 48, 54)
  txt(194, 48, [设计], size: 13pt, fill: white)
  // 右侧：材料
  disk(445, 140, 54)
  txt(445, 140, [材料], size: 13pt, fill: white)
  // 右下：增材制造工艺及后处理
  disk(332, 316, 62)
  txt(332, 314, [AM process\ and post-\ process], size: 11pt, fill: white)
  // 左侧：零件评估
  disk(62, 196, 58)
  txt(62, 194, [零件评估], size: 11pt, fill: white)
})
