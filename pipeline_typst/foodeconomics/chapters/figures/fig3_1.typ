// 图 3.1 一个生产者的 PPF 与其供给曲线
// 原图 928×567；按像素坐标绘制左右两幅图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 928
#let H = 567
#let wcm = 15.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶部说明 ----
  txt(30, 16, [When the PPF has all other goods on the Y axis, its slope is the quantity \ of all other goods given up for one more unit of X. That is also the price \ or marginal cost of X in terms of all other goods, along a supply curve.], size: fs(23), anchor: "north-west")

  // ================= 左：PPF =================
  txt(155, 128, [单个生产者的 PPF], size: fs(29), fill: soft, anchor: "north-west")
  txt(15, 158, [所有其他物品 \ 的数量], size: fs(22), anchor: "north-west")
  ln((108, 235), (108, 490), col: ink, t: 2.8pt)
  ln((108, 490), (430, 490), col: ink, t: 2.8pt)
  txt(88, 235, [3], size: fs(22))
  txt(88, 340, [2], size: fs(22))
  txt(88, 440, [1], size: fs(22))
  for (x, t) in ((203, "1"), (272, "2"), (347, "3"), (415, "4")) { txt(x, 508, t, size: fs(22)) }
  txt(350, 535, [X 的数量（kg）], size: fs(22))
  // PPF 曲线
  curve(((108, 242), (150, 255), (195, 270), (235, 286), (280, 310), (320, 340), (348, 352), (385, 390), (410, 440), (420, 470), (425, 488)), col: ink, t: 3.0pt)
  // 观测点
  dot(205, 275, r: 12, fill: ink)
  dot(348, 352, r: 12, fill: soft)
  // 切线
  ln((175, 252), (285, 305), col: ink, t: 2.6pt)
  ln((300, 270), (395, 405), col: soft, t: 3.4pt)
  ln((405, 390), (440, 430), col: ink, t: 2.2pt, dash: (3pt, 4pt))
  ln((415, 410), (445, 445), col: ink, t: 2.2pt, dash: (3pt, 4pt))
  ln((418, 440), (438, 470), col: ink, t: 2.2pt, dash: (3pt, 4pt))
  txt(118, 296, [斜率 ≈ 1/3], size: fs(22), fill: soft, anchor: "north-west")
  txt(248, 352, [斜率 ≈ 1], size: fs(22), fill: soft, anchor: "north-west")
  txt(300, 430, [斜率 ≈ 3], size: fs(22), fill: soft, anchor: "north-west")

  // ================= 右：供给曲线 =================
  txt(545, 126, [该单个生产者的供给曲线], size: fs(29), fill: soft, anchor: "north-west")
  txt(425, 180, [X 的价格 \ （比索/kg）], size: fs(22), anchor: "north-west")
  ln((535, 200), (535, 505), col: ink, t: 2.8pt)
  ln((535, 505), (880, 505), col: ink, t: 2.8pt)
  txt(515, 200, [3], size: fs(22))
  txt(515, 395, [1], size: fs(22))
  txt(490, 465, [1/3], size: fs(22))
  for (x, t) in ((600, "1"), (690, "2"), (772, "3"), (845, "4")) { txt(x, 522, t, size: fs(22)) }
  txt(740, 530, [X 的数量（kg）], size: fs(24))
  // 供给曲线
  curve(((540, 472), (600, 468), (640, 460), (690, 455), (720, 445), (750, 425), (772, 400), (800, 360), (825, 310), (840, 260), (850, 220), (852, 200)), col: ink, t: 3.0pt)
  ln((535, 200), (848, 200), col: ink, t: 2.6pt, dash: (8pt, 6pt))
  ln((535, 395), (772, 395), col: soft, t: 3.0pt)
  dot(640, 460, r: 12, fill: ink)
  dot(772, 400, r: 12, fill: soft)
  circle(852, 200, 11, fill: white, stroke: (paint: ink, thickness: 2.4pt))
  ln((858, 196), (872, 196), col: ink, t: 1.8pt, dash: (2pt, 3pt))
  ln((860, 205), (874, 205), col: ink, t: 1.8pt, dash: (2pt, 3pt))
  txt(553, 256, [供给曲线描绘各价格下的产量， \ 也即生产者在每个产量上 \ 增加一单位的边际成本], size: fs(21), fill: soft, anchor: "north-west")
})
