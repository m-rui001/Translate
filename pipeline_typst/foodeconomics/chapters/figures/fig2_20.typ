// 图 2.20 农户出售或购买部分自产农产品的情形
// 原图 1175×706；按像素坐标绘制两幅 PPF 与无差异曲线图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1175
#let H = 706
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(20, 20, [几乎所有农户都觉得卖出或买回 \ 一部分自家农产品具有吸引力], size: fs(29), weight: "bold", anchor: "north-west")

  // =============== 左图：成为净卖家 ===============
  ln((118, 200), (118, 635), col: ink, t: 2.6pt)
  ln((118, 635), (570, 635), col: ink, t: 2.6pt)
  txt(25, 188, [所有其他物品 \ 的数量], size: fs(21), anchor: "north-west")
  txt(370, 652, [豆子数量], size: fs(25))
  // PPF
  curve(((118, 272), (160, 278), (200, 310), (250, 340), (300, 352), (340, 360), (375, 390), (398, 450), (403, 500), (408, 560), (412, 635)), col: ink, t: 2.8pt)
  // 无差异曲线与预算线
  curve(((405, 240), (420, 290), (440, 340), (465, 395), (500, 440), (540, 470)), col: ink, t: 2.6pt)
  curve(((330, 230), (335, 330), (347, 400), (375, 450), (440, 478), (490, 480)), col: ink, t: 2.6pt)
  curve(((302, 330), (318, 390), (340, 440), (370, 470)), col: soft, t: 2.4pt, dash: (9pt, 6pt))
  curve(((296, 350), (305, 410), (330, 460)), col: soft, t: 2.4pt, dash: (9pt, 6pt))
  ln((385, 242), (452, 520), col: ink, t: 2.8pt)
  ln((400, 250), (462, 520), col: ink, t: 2.8pt)
  // 观测点
  dot(485, 320, r: 11, fill: ink)
  circle(347, 400, 11, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  dot(395, 370, r: 10, fill: soft)
  dot(403, 500, r: 12, fill: ink)
  // 文字
  txt(190, 110, [豆价上涨带来更高福利： \ 生产更多豆子并成为 \ 豆子净卖方], size: fs(24), fill: soft, anchor: "north-west")
  txt(125, 405, [只有在没有机会 \ 与他人交换时， \ 只消费自己生产的 \ 物品才是最佳选择], size: fs(24), fill: soft, anchor: "north-west")

  // =============== 右图：成为净买家 ===============
  ln((695, 190), (695, 640), col: ink, t: 2.6pt)
  ln((695, 640), (1135, 640), col: ink, t: 2.6pt)
  txt(600, 183, [所有其他物品 \ 的数量], size: fs(21), anchor: "north-west")
  txt(945, 655, [豆子数量], size: fs(25))
  // PPF
  curve(((695, 270), (740, 280), (790, 310), (840, 335), (880, 350), (900, 380), (940, 440), (970, 500), (992, 570), (1000, 640)), col: ink, t: 2.8pt)
  // 无差异曲线与预算线
  curve(((735, 262), (790, 310), (850, 350), (900, 375), (950, 385), (1000, 420), (1030, 460)), col: ink, t: 2.6pt)
  curve(((860, 260), (900, 320), (930, 370), (960, 420), (1000, 445)), col: soft, t: 2.4pt, dash: (9pt, 6pt))
  curve(((880, 330), (930, 390), (990, 440)), col: soft, t: 2.4pt, dash: (9pt, 6pt))
  ln((720, 270), (1060, 470), col: ink, t: 2.8pt)
  ln((735, 262), (1060, 445), col: ink, t: 2.8pt)
  // 观测点
  dot(740, 280, r: 11, fill: ink)
  circle(895, 370, 11, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  dot(975, 435, r: 11, fill: ink)
  dot(990, 395, r: 10, fill: soft)
  // 文字
  txt(765, 110, [豆价下跌带来更高福利： \ 生产更多其他物品并成为 \ 豆子净买方], size: fs(24), fill: soft, anchor: "north-west")
  txt(705, 398, [调整生产以专门生产 \ 他人最需要的产品， \ 有助于生产者达到 \ 更高福利水平], size: fs(21), anchor: "north-west")
})
