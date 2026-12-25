// 图 4.16 美国糖业政策（进口配额）与消费负外部性的福利核算
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1168
#let H = 585
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")
#let sh = rgb("#c8c8c8")
#let hatch(x0, x1, y0, y1, step: 12) = {
  for k in range(-25, 45) {
    let xs = x0 + k * step
    let xa = calc.max(x0, xs)
    let xb = calc.min(x1, xs + (y1 - y0))
    if xa < xb { ln((xa, y1 - (xa - xs)), (xb, y0), col: ink, t: 1.3pt) }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(20, 10, [产品可贸易时，外部性只影响市场一侧：消费影响需求， \ 生产影响供给。实际政策可能产生出人意料的结果，如美国原糖。], size: fs(21), anchor: "north-west")
  txt(65, 66, [This diagram shows U.S. sugar policy, which is a quota that restricts each year’s quantity imported. The import quota raises U.S. \ domestic prices (P_d) above the trade price (P_t) for raw sugar. That policy predates any concern about the health effects of \ excess sugar consumption, which complicates the policy’s net effect on U.S economic welfare.], size: fs(20), anchor: "north-west")
  txt(28, 166, [The economic surplus accounting shown uses letters to show gains and losses from the import quota, as compared to a free \ trade policy. Optimal policy in this case would be a national tax on sugar consumption equal to its MEC so consumption would \ fall to Q\*c, combined with free trade so production remains at Q_p, but there insufficient political support for that to be observed.], size: fs(20), anchor: "north-west")
  txt(80, 264, [考虑消费负外部性后 \ 美国糖政策的影响], size: fs(19), weight: "bold", anchor: "north-west")

  // ============ 左图 ============
  ln((135, 300), (135, 540), col: ink, t: 3pt)
  ln((135, 540), (460, 540), col: ink, t: 3pt)
  // 阴影：CS 与外部收益区域
  rect(135, 415, 330, 432, fill: sh)
  hatch(135, 330, 415, 432, step: 11)
  // 曲线
  ln((138, 310), (315, 530), col: ink, t: 3.2pt)                        // D=WTP
  ln((135, 528), (305, 380), col: ink, t: 3.2pt)                        // S=MC
  ln((210, 470), (365, 330), col: gray, t: 3.0pt, dash: (2pt, 5pt))      // S'=S+quota
  ln((138, 332), (275, 490), col: ink, t: 3.0pt, dash: (9pt, 7pt))       // MSB
  // 价格线
  ln((120, 420), (340, 420), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((120, 438), (360, 438), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  // 垂直投影
  for x in (178, 202, 238, 263, 292) { ln((x, 425), (x, 540), col: ink, t: 2.0pt, dash: (2pt, 4pt)) }
  // 标记与区域字母
  txt(92, 412, [P#sub[d]], size: fs(20))
  txt(98, 430, [P#sub[t]], size: fs(20))
  txt(170, 546, [Q#sub[p]], size: fs(19))
  txt(192, 546, [Q#sub[p]'], size: fs(19))
  txt(226, 546, [$Q_c^*$], size: fs(19))
  txt(252, 546, [Q#sub[c]'], size: fs(19))
  txt(286, 546, [Q#sub[c]#super[∗]], size: fs(19))
  txt(160, 414, [A], size: fs(18), weight: "bold")
  txt(178, 414, [B], size: fs(18), weight: "bold")
  txt(225, 412, [C], size: fs(18), weight: "bold")
  txt(282, 420, [D'], size: fs(18), weight: "bold")
  txt(282, 445, [D], size: fs(18), weight: "bold")
  txt(250, 380, [S = MC], size: fs(19), anchor: "north-west")
  txt(345, 340, [S' = S + 进口配额], size: fs(19), fill: gray, anchor: "north-west")
  txt(235, 352, [配额是分配给糖加工商的 \ 固定进口量], size: fs(18), fill: gray, style: "italic", anchor: "north-west")
  arr((238, 360), (280, 360), col: gray, t: 2.2pt, scale: 0.4)
  txt(305, 470, [D = WTP], size: fs(19), anchor: "north-west")
  txt(250, 488, [MSB], size: fs(19), weight: "bold", anchor: "north-west")
  txt(295, 495, [MEC 是糖消费危害 \ 导致的疾病与医疗成本], size: fs(18), fill: gray, style: "italic", anchor: "north-west")
  arr((305, 488), (275, 472), col: gray, t: 2.0pt, scale: 0.35)

  // ============ 右侧核算 ============
  txt(682, 322, [此情形下 \ 进口配额的影响：], size: fs(19), anchor: "north-west")
  txt(682, 376, [CS 减少：−ABCD], size: fs(19), anchor: "north-west")
  txt(730, 360, [原糖使用者因支付 Pd 而非 Pt 的成本], size: fs(18), fill: soft, style: "italic", anchor: "north-west")
  txt(682, 412, [PS 增加：+A], size: fs(19), anchor: "north-west")
  txt(730, 394, [原糖种植者因收到 Pd 而非 Pt 的收益], size: fs(18), fill: soft, style: "italic", anchor: "north-west")
  txt(682, 452, [配额持有者：+C], size: fs(19), anchor: "north-west")
  txt(730, 434, [持证进口商进口配额量 (Q’c−Q’p) 的收益], size: fs(18), fill: soft, style: "italic", anchor: "north-west")
  txt(682, 496, [外部收益：+DD’], size: fs(19), anchor: "north-west")
  txt(730, 480, [因糖消费下降而少付医疗费用者 \ 的收益（Qc’ 而非 Qc）], size: fs(18), fill: soft, style: "italic", anchor: "north-west")
  ln((682, 522), (1000, 522), col: ink, t: 3.2pt)
  txt(682, 532, [净效应：D’−B], size: fs(19), anchor: "north-west")
  txt(730, 532, [限制糖进口 \ 对美国经济福利的净影响], size: fs(18), fill: soft, style: "italic", anchor: "north-west")
})
