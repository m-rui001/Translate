// 图 5.2 垄断者选择总产量：边际收益与边际成本
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1026
#let H = 563
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(22, 16, [在字母海滩村，如果菲奥和希奥合并为一家渔业企业，他们会怎么做？], size: fs(22), anchor: "north-west")
  txt(38, 58, [垄断者选择总产量，并通常以同一价格向所有人销售。], size: fs(23), weight: "bold", anchor: "north-west")
  txt(35, 86, [A monopolist’s total revenue is quantity times price. They maximize profits by expanding until \ marginal revenue from each additional unit sold falls below its marginal cost of production. \ In this case, the unified Fio-Gio enterprise would stop at selling two fish and use only Fio’s boat, \ since using Gio’s boat to sell more fish yields marginal revenue (MR) below its marginal cost (MC).], size: fs(21), fill: soft, anchor: "north-west")

  // ============ 左图：阶梯需求、供给与 MR ============
  txt(40, 210, [每条鱼 \ 价格], size: fs(20), anchor: "north-west")
  ln((98, 225), (98, 490), col: ink, t: 2.8pt)
  ln((98, 490), (390, 490), col: ink, t: 2.8pt)
  for (y, t) in ((230, "9"), (285, "7"), (340, "5"), (385, "3"), (420, "2"), (455, "1")) { txt(85, y, t, size: fs(20)) }
  for (x, t) in ((145, "1"), (190, "2"), (240, "3"), (285, "4"), (330, "5"), (380, "6")) { txt(x, 502, t, size: fs(20)) }
  txt(240, 518, [食用鱼数量], size: fs(21))
  // 需求阶梯（黑）
  pl(((135, 242), (145, 242), (145, 285), (190, 285), (190, 330), (240, 330), (240, 385), (285, 385), (285, 415), (330, 415), (330, 465), (380, 465), (380, 490)), stroke: (paint: ink, thickness: 4.0pt))
  // 供给阶梯（灰）
  pl(((135, 460), (190, 460), (190, 405), (240, 405), (240, 355), (380, 355), (380, 490)), stroke: (paint: g8, thickness: 4.0pt))
  // MR 虚线阶梯
  pl(((145, 285), (145, 460), (190, 460), (190, 405), (240, 405), (240, 420), (285, 420), (285, 445), (330, 445), (330, 490)), stroke: (paint: g8, thickness: 3.2pt), dash: (6pt, 5pt))
  for (x, y) in ((145, 242), (190, 285), (240, 330), (285, 385), (330, 415)) { dot(x, y, r: 10, fill: ink) }
  for (x, y) in ((190, 460), (240, 405), (380, 355)) { dot(x, y, r: 11, fill: g8) }
  txt(120, 222, [安娜], size: fs(20), weight: "bold", style: "italic")
  txt(175, 268, [……+鲍勃], size: fs(20), weight: "bold", style: "italic")
  txt(220, 314, [……+凯特], size: fs(20), weight: "bold", style: "italic")
  txt(265, 370, [……+黛布], size: fs(20), weight: "bold", style: "italic")
  txt(310, 400, [...+Ed], size: fs(20), weight: "bold", style: "italic")
  txt(140, 472, [菲奥], size: fs(20), fill: soft, style: "italic")
  txt(252, 410, [……+希奥], size: fs(20), fill: soft, style: "italic")
  txt(345, 392, [……+希霍], size: fs(20), fill: soft, style: "italic")
  txt(120, 350, [MR], size: fs(23), weight: "bold", fill: g8)
  txt(270, 222, [垄断者的 \ 边际收益（MR） \ 曲线位于其面临的 \ 需求曲线下方], size: fs(20), fill: soft, anchor: "north-west")
  arr((245, 325), (175, 360), col: soft, t: 2.0pt, scale: 0.35)

  // ============ 右侧表格 ============
  txt(568, 210, [需求], size: fs(21), weight: "bold", anchor: "north-west")
  txt(700, 210, [垄断者视角], size: fs(21), weight: "bold", anchor: "north-west")
  txt(878, 210, [供给], size: fs(21), weight: "bold", anchor: "north-west")
  txt(545, 250, [销售 \ 数量], size: fs(19), fill: soft, anchor: "north-west")
  txt(603, 250, [WTP], size: fs(19), fill: soft, anchor: "north-west")
  txt(660, 250, [总 \ 收入], size: fs(19), fill: soft, anchor: "north-west")
  txt(745, 250, [边际 \ 收益（MR）], size: fs(19), fill: soft, anchor: "north-west")
  txt(830, 250, [MC], size: fs(19), fill: soft, style: "italic", anchor: "north-west")
  txt(878, 250, [生产者], size: fs(19), fill: soft, anchor: "north-west")
  for (y, a, b, c, d, e, f, g) in (
    (300, "A", "1", "9", "1x9= 9", "9-0 = 9", "1", "Fio"),
    (334, "A+B", "2", "7", "2x7 = 14", "14-9 = 5", "1", "Fio"),
    (368, "A+B+C", "3", "5", "3x5 = 15", "15-14 = 1", "2", "Fio+Gio"),
    (402, "A+B+C+D", "4", "3", "4x3 = 12", "12-14 = -2", "2", "Fio+Gio"),
    (436, "A+B+C+D+E", "5", "1", "5x1 = 5", "5-12 = -7", "4", "F+G+H"),
  ) {
    txt(545, y, a, size: fs(19), fill: soft, style: "italic", anchor: "north-west")
    txt(598, y, b, size: fs(19), fill: soft)
    txt(635, y, c, size: fs(19), fill: soft)
    txt(680, y, d, size: fs(19), fill: soft)
    txt(760, y, e, size: fs(19), fill: soft)
    txt(835, y, f, size: fs(19), fill: soft, style: "italic")
    txt(878, y, g, size: fs(19), fill: soft)
  }
  // 括号指示第 3–4 条鱼的 MC 均为 2
  ln((820, 372), (840, 372), col: g8, t: 2.0pt)
  ln((820, 406), (840, 406), col: g8, t: 2.0pt)
  ln((840, 372), (845, 389), col: g8, t: 2.0pt)
  ln((840, 406), (845, 389), col: g8, t: 2.0pt)
  txt(455, 476, [菲奥和希奥合并控制整个市场后， \ 第三条鱼的边际成本为 2，但边际收益只有 1， \ 因此他们宁愿只卖菲奥的渔获。], size: fs(20), fill: soft, anchor: "north-west")
  arr((822, 412), (800, 468), col: soft, t: 2.0pt, scale: 0.35)
})
