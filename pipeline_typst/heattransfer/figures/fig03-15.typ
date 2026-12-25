// =====================================================================
// 图 3.15 —— 已知热容流率与总传热系数时的换热器温度求解示意
// 原图：figures/fig03-15.png（1147×790 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let Hpx = 790
#let u = W / 1147
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1147, 790), fill: white, stroke: none)

  // 坐标轴
  let x0 = 320
  let x1 = 630
  let y0 = 170
  let y1 = 690
  draw.line(P(x0, y1), P(x0, y0), stroke: 3pt)
  draw.line(P(x0, y1), P(x1 + 220, y1), stroke: 3pt)
  draw.line(P(x0, y0), P(x0 - 10, y0 + 28), stroke: 3pt)
  draw.line(P(x0, y0), P(x0 + 10, y0 + 28), stroke: 3pt)
  // 右侧竖线（x=x1）
  draw.line(P(x1, y0), P(x1, y1), stroke: 3pt)

  // 轴标题
  draw.content(P(800, 750), text(size: fs(23))[长度或面积（已知）], anchor: "center")

  // 顶部 U=known
  draw.content(P(830, 235), text(size: fs(24))[U 已知], anchor: "center")

  // 热流体：Thin 出发的斜虚线
  draw.content(P(x0 - 20, 260), text(size: fs(24))[$T_("hin")$], anchor: "east")
  draw.content(P(x0 + 85, 245), text(size: fs(23))[$C_h = "known"$], anchor: "center")
  draw.line(P(x0, 265), P(420, 285), stroke: 1.6pt)
  draw.line(P(420, 285), P(720, 465), stroke: (paint: black, thickness: 1.8pt, dash: "dashed"))
  // 斜线上的箭头
  draw.line(P(490, 365), P(515, 381), stroke: 2pt)
  draw.line(P(515, 381), P(499, 378), stroke: 2pt)
  draw.line(P(515, 381), P(507, 365), stroke: 2pt)

  // 冷流体：Tcin 水平线/虚线
  draw.content(P(x1 + 15, 625), text(size: fs(24))[$T_("cin")$], anchor: "west")
  draw.line(P(x1, 620), P(x1 + 85, 620), stroke: 1.6pt)
  draw.line(P(x1, 620), P(780, 620), stroke: (paint: black, thickness: 1.8pt, dash: "dashed"))
  draw.content(P(790, 615), text(size: fs(24))[$C_c = "known"$], anchor: "west")
  // 水平虚线上的箭头（向左）
  draw.line(P(690, 600), P(650, 600), stroke: 2pt)
  draw.line(P(650, 600), P(668, 592), stroke: 2pt)
  draw.line(P(650, 600), P(668, 608), stroke: 2pt)

  // 待求量
  draw.content(P(x0 - 20, 580), text(size: fs(24))[$T_("cout") = "? "$], anchor: "east")
  draw.line(P(x1, 580), P(x1 + 85, 580), stroke: 1.6pt)
  draw.content(P(x1 + 95, 580), text(size: fs(24))[$T_("hout") = "? "$], anchor: "west")
})
