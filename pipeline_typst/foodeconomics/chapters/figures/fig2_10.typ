// 图 2.10 X 价格变化时，生产者在 PPF 凹陷段两侧切换
// 原图 924×630；按像素坐标绘制 PPF、切线、观测点与文字。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 924
#let H = 630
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
  txt(20, 18, [当 X 价格变化时，生产者会在 PPF 的任何内凹部分 \ 从一侧切换到另一侧], size: fs(26), weight: "bold", anchor: "north-west")

  // ---- 坐标轴 ----
  ln((115, 190), (115, 568), col: ink, t: 2.6pt)
  ln((115, 568), (700, 568), col: ink, t: 2.6pt)
  txt(26, 112, [所有其他物品 \ 的数量], size: fs(24), anchor: "north-west")
  txt(565, 584, [X 的数量], size: fs(23))

  // ---- PPF：上段弓形（虚线）、凹陷段与下段弓形（实线） ----
  curve(((115, 205), (150, 198), (185, 213), (220, 232)), col: ink, t: 2.4pt, dash: (8pt, 6pt))
  curve(((115, 205), (155, 210), (210, 250), (260, 282), (300, 292), (340, 306), (375, 373), (425, 410), (450, 440), (465, 478), (470, 520), (470, 566)), col: ink, t: 2.8pt)
  // 高价格下高度专业化于 X 的虚线边界（更靠右下）
  curve(((430, 455), (452, 478), (466, 510), (468, 565)), col: ink, t: 2.0pt, dash: (2pt, 4pt))

  // ---- 灰色切线：不同价格下的等收益线 ----
  for seg in (((258, 262), (322, 302)), ((365, 328), (455, 448)), ((395, 378), (512, 476))) {
    ln(seg.at(0), seg.at(1), col: soft, t: 3.2pt)
  }
  // 经过观测点的黑色切线（利润最大）
  ln((283, 252), (432, 402), col: ink, t: 2.8pt)
  ln((270, 268), (360, 306), col: ink, t: 2.8pt)

  // ---- 各观测点 ----
  for p in ((290, 283), (320, 295), (415, 390), (455, 432)) {
    circle(p.at(0), p.at(1), 10, fill: white, stroke: (paint: soft, thickness: 3pt))
  }
  dot(375, 373, r: 11, fill: bluegray)

  // ---- 文字 ----
  txt(160, 110, [随着 Px 下降，人们会在 X 生产的规模报酬递增区域 \ 收缩，因此观测点位于 PPF 外凸部分], size: fs(22), fill: soft, anchor: "north-west")
  txt(420, 258, [观测点位于生产者在给定 \ PPF 和可用价格下 \ 可能获得的最高利润水平], size: fs(22), anchor: "north-west")
  txt(122, 420, [PPF 上的其他点可行，但 \ 不能使生产者获得像 \ 观测点 P 那样多的两种物品], size: fs(22), fill: soft, anchor: "north-west")
  txt(487, 460, [当 Px 相对 PPF 很高时， \ 生产者会高度专业化于 X], size: fs(22), fill: soft, anchor: "north-west")
})
