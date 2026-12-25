// 图 2.13 利润线：每单位投入所对应的产出价值
// 原图 924×616；按像素坐标绘制 IRC、利润线与标注。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 924
#let H = 616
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
  txt(20, 22, [利润线表示各生产水平下 \ 产出相对于投入的价值], size: fs(26), weight: "bold", anchor: "north-west")

  // ---- 坐标轴 ----
  ln((160, 145), (160, 530), col: ink, t: 2.6pt)
  ln((160, 530), (830, 530), col: ink, t: 2.6pt)
  txt(25, 145, [产出数量 \ （例如水果 kg）], size: fs(22), anchor: "north-west")
  txt(245, 540, [投入数量（例如劳动工时）], size: fs(22))

  // ---- 投入—产出曲线（IRC） ----
  curve(((165, 528), (220, 526), (280, 520), (325, 490), (360, 430), (388, 360), (400, 330), (430, 280), (455, 247), (500, 232), (540, 228), (580, 225), (625, 222), (660, 220)), col: ink, t: 2.8pt)

  // ---- 等利润线（灰）与经过观测点的利润线（黑） ----
  ln((315, 338), (500, 238), col: soft, t: 3.4pt)
  ln((352, 330), (545, 226), col: soft, t: 3.4pt)
  ln((330, 300), (530, 194), col: ink, t: 2.8pt)

  // ---- 观测点与等利润点 ----
  dot(455, 247, r: 12, fill: bluegray)
  for p in ((400, 330), (535, 232), (575, 228)) {
    circle(p.at(0), p.at(1), 11, fill: white, stroke: (paint: soft, thickness: 3pt))
  }

  // ---- 说明文字 ----
  txt(180, 105, [观测点位于生产者在给定 \ IRC 和可用价格下 \ 可能获得的最高利润水平], size: fs(22), fill: soft, anchor: "north-west")
  txt(465, 295, [利润线斜率是用 1 单位投入 X \ 与他人交换可获得的产出量（rise/run）], size: fs(21), fill: soft, anchor: "north-west")
  txt(510, 350, [以数量计，该斜率为 ΔQo / ΔQi \ 以价格计，该斜率为 Pi / Po], size: fs(21), fill: bluegray, anchor: "north-west")
  txt(320, 480, [每个生产者只有一条 IRC， \ 由其可用资源和技术决定], size: fs(21), fill: soft, anchor: "north-west")
})
