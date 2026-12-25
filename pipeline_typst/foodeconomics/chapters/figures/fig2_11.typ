// 图 2.11 自然资源或技术变化会移动 PPF
// 原图 924×643；按像素坐标绘制三条 PPF、等收益虚线与标注。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 924
#let H = 643
#let wcm = 15.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let bluegray = rgb("#4b5d6b")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(16, 20, [生产者自然资源或技术变化会使 PPF 移动， \ 从而改变生产水平和专业化程度], size: fs(26), weight: "bold", anchor: "north-west")

  // ---- 坐标轴 ----
  ln((115, 190), (115, 580), col: ink, t: 2.6pt)
  ln((115, 580), (720, 580), col: ink, t: 2.6pt)
  txt(26, 115, [所有其他物品 \ 的数量], size: fs(24), anchor: "north-west")
  txt(570, 597, [X 的数量], size: fs(23))

  // ---- 原始 PPF（黑色实线） ----
  curve(((115, 210), (158, 216), (205, 248), (265, 280), (315, 300), (375, 335), (420, 385), (445, 442), (466, 528), (472, 578)), col: ink, t: 2.8pt)
  // 环境退化：左下虚线 PPF
  curve(((115, 228), (150, 250), (190, 280), (230, 300), (255, 330), (272, 382), (287, 470), (300, 558), (310, 578)), col: soft, t: 2.2pt, dash: (7pt, 6pt))
  // 技术创新：右上点线 PPF
  curve(((115, 210), (160, 220), (220, 260), (285, 296), (375, 335), (450, 386), (520, 430), (590, 468), (618, 512), (624, 548), (620, 578)), col: soft, t: 2.2pt, dash: (2pt, 4pt))

  // ---- 相同斜率的等收益虚线 ----
  ln((255, 220), (400, 350), col: soft, t: 2.4pt, dash: (9pt, 6pt))
  ln((315, 278), (430, 388), col: soft, t: 2.4pt, dash: (9pt, 6pt))
  ln((560, 430), (632, 520), col: soft, t: 2.4pt, dash: (2pt, 4pt))
  // 经过观测点的黑色利润线
  ln((258, 218), (430, 360), col: ink, t: 2.8pt)
  ln((318, 288), (415, 362), col: ink, t: 2.6pt)

  // ---- 观测点 ----
  circle(290, 310, 10, fill: white, stroke: (paint: soft, thickness: 3pt))
  dot(375, 335, r: 11, fill: bluegray)
  circle(590, 468, 10, fill: white, stroke: (paint: ink, thickness: 2.8pt))

  // ---- 底部退化/创新箭头 ----
  arr((520, 520), (332, 520), col: soft, t: 2.2pt, scale: 0.45)
  arr((520, 520), (688, 520), col: soft, t: 2.2pt, scale: 0.45)
  txt(335, 536, [X 的资源退化], size: fs(22), fill: soft, anchor: "north-west")
  txt(555, 536, [X 生产的 \ 创新], size: fs(22), fill: soft, anchor: "north-west")

  // ---- 说明文字 ----
  txt(200, 105, [每级 PPF 提供不同收入水平， \ 图中斜率相同（价格比相同）], size: fs(21), fill: soft, anchor: "north-west")
  txt(135, 338, [生产 X 所需 \ 环境条件的变化 \ 可能使生产者 \ 生产更多其他物品], size: fs(22), fill: soft, anchor: "north-west")
  txt(575, 342, [生产 X 的新方式 \ 可能提高专业化 \ 并增加 X 产量], size: fs(22), fill: soft, anchor: "north-west")
})
