// 图 7.12 风险厌恶：期望效用与期望收入（确定性等价）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 584
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#6e6e6e")
#let dk = rgb("#1f4a78")
#let lb = rgb("#6a9ac0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(120, 18, [Diminishing returns in the usefulness of income implies risk aversion, as shown in this example of \ a 50-50 gamble. The gamble’s expected value (EV) in terms of income is half-way between \ winning and losing, but the certainty equivalent (CE) value of utility from the gamble is lower.], size: fs(24), fill: soft, anchor: "north-west")
  txt(260, 146, [风险的期望效用不同于其期望值], size: fs(25), weight: "bold", anchor: "north-west")
  // 坐标轴
  ln((325, 205), (325, 520), col: ink, t: 2.8pt)
  ln((325, 520), (820, 520), col: ink, t: 2.8pt)
  txt(150, 176, [收入带来的 \ 效用（U）], size: fs(22), fill: soft, anchor: "north-west")
  txt(795, 528, [收入（Y）], size: fs(20), anchor: "north-west")
  // 效用曲线（凹）
  curve(((325, 500), (355, 445), (400, 385), (450, 350), (520, 315), (600, 285), (690, 262), (760, 250)), col: dk, t: 3.0pt)
  // 赢/输两点
  dot(365, 415, r: 12, fill: ink)
  dot(725, 232, r: 12, fill: ink)
  txt(300, 404, [Utility#sub[损失]], size: fs(23), style: "italic", anchor: "east")
  txt(322, 224, [Utility#sub[收益]], size: fs(23), style: "italic", anchor: "east")
  // 虚线
  ln((330, 415), (365, 415), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((330, 232), (725, 232), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((365, 415), (365, 520), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((725, 232), (725, 520), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  // 期望值虚线（连接两点的直线）
  ln((365, 415), (725, 232), col: ink, t: 3.0pt, dash: (9pt, 7pt))
  // 期望收入方块（直线上）
  rect(600 - 9, 315 - 9, 600 + 9, 315 + 9, fill: white, stroke: (paint: ink, thickness: 2.4pt))
  ln((600, 315), (600, 520), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((330, 315), (600, 315), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  txt(290, 340, [EV(Utility) \n = .5U#sub[损失]+.5U#sub[收益]], size: fs(22), fill: soft, anchor: "east")
  // 确定性等价点（曲线上）
  circle(452, 350, 11, fill: white, stroke: (paint: soft, thickness: 2.6pt))
  ln((452, 350), (452, 520), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((330, 350), (452, 350), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  // x 轴标签
  txt(365, 545, [Income#sub[损失]], size: fs(23), style: "italic")
  txt(462, 535, [CE(U)], size: fs(23), fill: soft, style: "italic")
  txt(600, 538, [EV（收入）], size: fs(23), fill: soft, style: "italic")
  txt(600, 562, [=.5Y#sub[损失]+.5Y#sub[收益]], size: fs(23), fill: soft, style: "italic")
  txt(725, 545, [Income#sub[收益]], size: fs(23), style: "italic")
})
