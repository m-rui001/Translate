// 图 2.21 价格变化对农户福祉的影响取决于其净卖出还是净买入
// 原图 1175×703；按像素坐标绘制两幅图：净卖家与净买家。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1175
#let H = 703
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(20, 20, [对于消费部分自产农产品的农户， \ 价格变化的影响取决于其卖出或买入多少], size: fs(29), weight: "bold", anchor: "north-west")

  // =============== 左图：净卖家 ===============
  ln((118, 195), (118, 635), col: ink, t: 2.6pt)
  ln((118, 635), (570, 635), col: ink, t: 2.6pt)
  txt(25, 183, [所有其他物品 \ 的数量], size: fs(24), anchor: "north-west")
  txt(370, 652, [豆子数量], size: fs(25))
  // PPF
  curve(((118, 262), (170, 270), (220, 310), (270, 340), (310, 345), (350, 360), (380, 410), (398, 470), (402, 530), (405, 580), (407, 635)), col: ink, t: 2.8pt)
  // 陡峭的预算线
  ln((342, 232), (445, 555), col: ink, t: 2.8pt)
  ln((360, 235), (462, 555), col: ink, t: 2.8pt)
  // 灰色虚线（替代预算线/无差异曲线）
  ln((310, 255), (390, 430), col: soft, t: 2.2pt, dash: (9pt, 6pt))
  ln((320, 250), (400, 420), col: soft, t: 2.2pt, dash: (9pt, 6pt))
  ln((350, 385), (450, 420), col: soft, t: 2.2pt, dash: (9pt, 6pt))
  ln((370, 390), (460, 410), col: soft, t: 2.2pt, dash: (9pt, 6pt))
  // 无差异曲线
  curve(((335, 240), (350, 290), (370, 340), (400, 380), (440, 420), (490, 450)), col: ink, t: 2.6pt)
  curve(((350, 360), (370, 410), (400, 440), (450, 460), (500, 462)), col: ink, t: 2.6pt)
  // 观测点
  dot(355, 290, r: 10, fill: ink)
  dot(402, 530, r: 12, fill: ink)
  dot(358, 385, r: 9, fill: soft)
  circle(390, 400, 11, fill: white, stroke: (paint: ink, thickness: 2.8pt))
  dot(398, 440, r: 9, fill: soft)
  // 灰色弯箭头（净卖家福祉下降）
  arr((300, 230), (278, 282), col: soft, t: 3.0pt, scale: 0.6)
  // 文字
  txt(175, 112, [对净卖方而言，豆价下降 \ 降低福利], size: fs(22), fill: soft, anchor: "north-west")
  txt(128, 408, [PPF 由资源和技术固定， \ 因此家庭选择是沿 PPF \ 和预算线移动，以到达 \ 尽可能高的无差异曲线], size: fs(22), fill: soft, anchor: "north-west")

  // =============== 右图：净买家 ===============
  ln((680, 190), (680, 640), col: ink, t: 2.6pt)
  ln((680, 640), (1120, 640), col: ink, t: 2.6pt)
  txt(590, 183, [所有其他物品 \ 的数量], size: fs(24), anchor: "north-west")
  txt(930, 655, [豆子数量], size: fs(25))
  // PPF
  curve(((680, 260), (730, 272), (780, 300), (830, 320), (870, 335), (900, 380), (950, 440), (985, 500), (1000, 570), (1005, 640)), col: ink, t: 2.8pt)
  // 预算线
  ln((700, 262), (1045, 440), col: ink, t: 2.8pt)
  ln((714, 256), (1045, 422), col: ink, t: 2.8pt)
  // 灰色虚线
  curve(((850, 245), (890, 310), (920, 350), (950, 390), (1000, 405), (1050, 402)), col: soft, t: 2.4pt, dash: (9pt, 6pt))
  curve(((860, 320), (900, 370), (940, 400), (1000, 420)), col: soft, t: 2.4pt, dash: (9pt, 6pt))
  // 无差异曲线
  curve(((710, 255), (760, 290), (810, 330), (860, 350), (900, 370), (950, 385), (1000, 410), (1045, 450)), col: ink, t: 2.6pt)
  // 观测点
  dot(720, 268, r: 10, fill: ink)
  dot(735, 270, r: 10, fill: ink)
  circle(890, 365, 11, fill: white, stroke: (paint: ink, thickness: 2.8pt))
  dot(965, 355, r: 9, fill: soft)
  dot(960, 390, r: 11, fill: ink)
  // 灰色弯箭头（净买家福祉提升）
  arr((1035, 435), (1065, 392), col: soft, t: 3.0pt, scale: 0.6)
  // 文字
  txt(765, 112, [对净买方而言，豆价下降 \ 提高福利], size: fs(22), fill: soft, anchor: "north-west")
  txt(700, 398, [每户家庭都有自己的 \ PPF 和无差异曲线， \ 面临的价格来自 \ 周围社区的市场机会], size: fs(22), fill: soft, anchor: "north-west")
})
