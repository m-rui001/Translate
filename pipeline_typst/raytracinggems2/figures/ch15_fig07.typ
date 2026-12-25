// ============================================================
// 图 15-7：动态场景在 Frame 0、Frame 1、Frame 2 的实例与命中组表
// 三个子帧纵向排列，展示对象消失/新增时命中组表的更新。
// 坐标沿用原图 849×874 像素（示意重绘）。
// ============================================================
#set page(width: 849pt, height: 874pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *

// 简化顶部 BLAS 区（含两个 BLAS + 兔子、茶壶、兔子、云状几何）
#let blas-dyn() = {
  draw.content(P(12, 18), anchor: "west", text(size: 14pt, weight: "bold")[底层加速结构：])
  blas-box(25, 32, 52, 54)
  draw.content(P(90, 38), anchor: "west", text(size: 12pt)[几何体：])
  bunny(132, 70, 0.62, white)
  draw.content(P(132, 112), anchor: "center", text(size: 11pt)[$G_("ID") = 0$])
  blas-box(222, 40, 52, 54)
  teapot(312, 74, 0.52, white)
  draw.content(P(312, 112), anchor: "center", text(size: 11pt)[$G_("ID") = 0$])
  bunny(398, 50, 0.60, white)
  draw.content(P(398, 112), anchor: "center", text(size: 11pt)[$G_("ID") = 1$])
  blas-box(468, 42, 52, 54)
  // 云状几何（帧 1 新增）
  let cloud = ((478, 68), (486, 58), (496, 62), (504, 54), (514, 62), (520, 74), (512, 86), (498, 90), (482, 84))
  let pp = ()
  for q in cloud { pp += (P(q.at(0), q.at(1)),) }
  draw.line(..pp, close: true, fill: white, stroke: 1.4pt + black)
  draw.content(P(500, 112), anchor: "center", text(size: 11pt)[$G_("ID") = 0$])
}

// 一条小型命中组表（简化）
#let hg-row(x, y, items, cw: 62) = {
  draw.content(P(x, y - 6), anchor: "west", text(size: 11pt, weight: "bold")[命中组记录：])
  for k in range(items.len()) {
    let (fill, kind, reff) = items.at(k)
    draw.rect(P(x + k * cw, y + 4), P(x + (k + 1) * cw, y + 46), fill: fill, stroke: 1pt + black)
    draw.content(P(x + (k + 0.5) * cw, y + 16), anchor: "center", text(size: 9pt, weight: "bold")[HG #k])
    draw.content(P(x + (k + 0.5) * cw, y + 27), anchor: "center", text(size: 9pt, weight: "bold")[#kind])
    draw.content(P(x + (k + 0.5) * cw, y + 38), anchor: "center", text(size: 8pt)[$R_("eff") = #reff$])
  }
  // 空槽
  for k in range(items.len(), 8) {
    draw.rect(P(x + k * cw, y + 4), P(x + (k + 1) * cw, y + 46), fill: rgb(210, 210, 210), stroke: 1pt + black)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 874), fill: white, stroke: none)
  blas-dyn()
  draw.content(P(12, 150), anchor: "west", text(size: 14pt, weight: "bold")[动态场景：])

  let g = rgb(155, 190, 20)
  let p = rgb(170, 150, 196)
  let c = rgb(220, 215, 140)

  // ---- （a）帧 0：只有兔子 + 云 ----
  draw.content(P(12, 176), anchor: "west", text(size: 12pt)[（a）帧 0])
  draw.rect(P(34, 192), P(112, 250), stroke: 1.4pt + black, fill: none)
  bunny(72, 222, 0.58, g)
  let cloud = ((176, 236), (186, 222), (198, 228), (210, 218), (222, 228), (232, 242), (222, 256), (204, 260), (184, 252))
  let cp = ()
  for q in cloud { cp += (P(q.at(0), q.at(1)),) }
  draw.line(..cp, close: true, fill: c, stroke: 1.4pt + black)
  draw.content(P(28, 266), anchor: "west", text(size: 10pt)[$I^0_("offset") = 0$])
  draw.content(P(160, 272), anchor: "west", text(size: 10pt)[$I^1_("offset") = 2$])
  hg-row(252, 190, (
    (g, "主光线", 0), (g, "阴影", 1), (c, "主光线", 0), (c, "阴影", 1),
  ))

  // ---- （b）帧 1：兔子 + 茶壶 + 淡紫兔 + 云 ----
  draw.content(P(12, 332), anchor: "west", text(size: 12pt)[（b）帧 1])
  draw.rect(P(34, 348), P(112, 406), stroke: 1.4pt + black, fill: none)
  bunny(72, 378, 0.58, g)
  draw.content(P(28, 424), anchor: "west", text(size: 10pt)[$I^0_("offset") = 0$])
  draw.rect(P(118, 356), P(232, 422), stroke: 1.4pt + black, fill: none)
  teapot(172, 396, 0.48, p)
  bunny(210, 368, 0.54, rgb(170, 175, 205))
  draw.content(P(150, 438), anchor: "west", text(size: 10pt)[$I^1_("offset") = 2$])
  // 云（第二实例）
  let cp2 = ()
  for q in ((250, 410), (260, 396), (272, 402), (284, 392), (296, 402), (306, 416), (296, 430), (278, 434), (258, 426)) { cp2 += (P(q.at(0), q.at(1)),) }
  draw.line(..cp2, close: true, fill: c, stroke: 1.4pt + black)
  draw.content(P(248, 446), anchor: "west", text(size: 10pt)[$I^2_("offset") = 4$])
  hg-row(252, 346, (
    (g, "主光线", 0), (g, "阴影", 1), (c, "主光线", 0), (c, "阴影", 1),
    (p, "主光线", 0), (p, "阴影", 1), (rgb(170, 175, 205), "主光线", 0), (rgb(170, 175, 205), "阴影", 1),
  ), cw: 62)

  // ---- （d）帧 2：兔子 + 茶壶 + 淡紫兔（云消失，槽位 2/3 为空）----
  draw.content(P(12, 520), anchor: "west", text(size: 12pt)[（d）帧 2])
  draw.rect(P(34, 536), P(112, 594), stroke: 1.4pt + black, fill: none)
  bunny(72, 566, 0.58, g)
  draw.content(P(28, 612), anchor: "west", text(size: 10pt)[$I^0_("offset") = 0$])
  draw.rect(P(118, 544), P(232, 610), stroke: 1.4pt + black, fill: none)
  teapot(172, 584, 0.48, p)
  bunny(210, 556, 0.54, rgb(170, 175, 205))
  draw.content(P(150, 626), anchor: "west", text(size: 10pt)[$I^1_("offset") = 2$])
  hg-row(252, 534, (
    (g, "主光线", 0), (g, "阴影", 1), (rgb(210, 210, 210), "", 0), (rgb(210, 210, 210), "", 0),
    (p, "主光线", 0), (p, "阴影", 1), (rgb(170, 175, 205), "主光线", 0), (rgb(170, 175, 205), "阴影", 1),
  ), cw: 62)

  draw.line(P(14, 856), P(836, 856), stroke: 4pt + rgb(0, 71, 49))
})
