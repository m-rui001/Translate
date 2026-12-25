// 图 2.18 投入价格变化促使生产者改变方法，并激励创新
// 原图 1022×706；按像素坐标绘制 IRC、发明与替代方向箭头。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 706
#let wcm = 15.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(20, 20, [投入价格变化时，生产者会想改变方法， \ 从而激励创新，少用更昂贵的投入、多用日益丰富的投入], size: fs(27), weight: "bold", anchor: "north-west")

  // ---- 坐标轴 ----
  ln((236, 205), (236, 620), col: ink, t: 2.6pt)
  ln((236, 620), (755, 620), col: ink, t: 2.6pt)
  txt(105, 185, [另一种投入的数量 \ （例如机械）], size: fs(25), anchor: "north-west")
  txt(345, 628, [投入数量 \ （例如体力劳动）], size: fs(25), anchor: "north-west")

  // ---- 旧技术的曲线族（灰色虚线） ----
  curve(((318, 278), (302, 330), (315, 405), (345, 470), (385, 525), (445, 568), (530, 583), (640, 580)), col: soft, t: 2.4pt, dash: (10pt, 7pt))
  curve(((318, 278), (322, 345), (342, 420), (382, 478), (440, 528), (530, 560), (640, 575)), col: soft, t: 2.4pt, dash: (10pt, 7pt))
  // 发明带来的新技术（点线）
  curve(((350, 392), (336, 368), (325, 348), (320, 330), (330, 315), (342, 305)), col: ink, t: 2.0pt, dash: (2pt, 4pt))

  // ---- 现有技术下的调整（黑色曲线与直线） ----
  curve(((393, 295), (394, 340), (402, 388), (416, 432), (443, 482), (480, 522), (530, 550), (580, 568), (640, 578)), col: ink, t: 2.8pt)
  ln((388, 435), (522, 590), col: ink, t: 2.6pt)
  ln((440, 476), (520, 592), col: ink, t: 2.2pt)

  // ---- 标记与箭头 ----
  dot(420, 292, r: 11, fill: ink)
  circle(395, 388, 11, fill: white, stroke: (paint: soft, thickness: 3pt))
  dot(398, 390, r: 6, fill: soft)
  dot(443, 482, r: 12, fill: ink)
  arr((372, 305), (303, 305), col: soft, t: 3.0pt, scale: 0.6)
  arr((430, 442), (435, 385), col: soft, t: 3.0pt, scale: 0.6)

  // ---- 说明文字 ----
  txt(330, 216, [价格变化创造 \ 发明新需求技术 \ 的机会], size: fs(25), fill: soft, anchor: "north-west")
  txt(485, 355, [劳动价格上升或 \ 机械价格下降时， \ 生产者会在现有选项中调整], size: fs(24), anchor: "north-west")
  txt(248, 512, [对变化的反应取决于 \ 采用与创新的 \ 速度], size: fs(25), fill: soft, anchor: "north-west")
})
