// 图 4.15 扩大餐车许可证从 Q’ 到 Q”：城市经济剩余的核算
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1170
#let H = 612
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")
#let sh = rgb("#c8c8c8")
#let hatch(x0, x1, y0, y1, step: 14) = {
  for k in range(-25, 40) {
    let xs = x0 + k * step
    let xa = calc.max(x0, xs)
    let xb = calc.min(x1, xs + (y1 - y0))
    if xa < xb { ln((xa, y1 - (xa - xs)), (xb, y0), col: ink, t: 1.3pt) }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(20, 10, [外部性计量存在争议且困难。实际政策补救由政治过程决定， \ 经济学可为其变化方向提供有用的定性洞见。], size: fs(21), anchor: "north-west")
  txt(130, 70, [This diagram shows the case of food truck licenses, which may be initially restricted at Q’ and then expanded to Q”. \ For visual clarity that is shown as half-way to the social optimum Q\*, and less than with unlicensed food trucks (Q). \ The economic surplus accounting shown uses shapes to show gains and losses from this policy change. With food truck \ services, each city is always in autarky, with the number supplied by producers equal to number available for consumers.], size: fs(20), anchor: "north-west")
  txt(80, 214, [餐车许可证从 Q’ 扩大到 Q” 的影响], size: fs(19), weight: "bold", anchor: "north-west")

  // ============ 左图 ============
  ln((115, 270), (115, 550), col: ink, t: 3pt)
  ln((115, 550), (535, 550), col: ink, t: 3pt)
  // 阴影区域（自下而上叠放）
  rect(115, 340, 155, 405, fill: sh)
  rect(155, 340, 190, 430, fill: rgb("#b5b5b5"))
  hatch(155, 190, 340, 430, step: 12)
  rect(115, 405, 190, 455, fill: rgb("#9f9f9f"))
  rect(190, 360, 220, 460, fill: sh)
  // 曲线
  ln((115, 282), (520, 445), col: gray, t: 3.2pt)                       // D
  ln((115, 520), (430, 300), col: gray, t: 3.2pt)                       // S=MC
  ln((115, 420), (350, 290), col: ink, t: 3.0pt, dash: (10pt, 7pt))      // MSC
  // 价格线与垂直投影
  ln((90, 338), (155, 338), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((90, 365), (190, 365), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((90, 392), (205, 392), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((115, 432), (215, 432), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((115, 452), (215, 452), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((115, 470), (215, 470), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((155, 395), (155, 550), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((185, 395), (185, 550), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((205, 392), (205, 550), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((232, 410), (232, 550), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  txt(35, 312, [P’], size: fs(19))
  txt(30, 338, [P”], size: fs(19))
  txt(35, 362, [P\*], size: fs(19))
  txt(28, 425, [MC\*], size: fs(19))
  txt(24, 444, [MC”], size: fs(19))
  txt(28, 462, [MC], size: fs(19))
  txt(126, 344, [A], size: fs(19), weight: "bold")
  txt(160, 338, [B], size: fs(19), weight: "bold")
  txt(190, 400, [C], size: fs(19), weight: "bold")
  txt(185, 445, [D], size: fs(19), weight: "bold")
  txt(148, 558, [Q’], size: fs(19))
  txt(180, 558, [Q”], size: fs(19))
  txt(198, 558, [Q\*], size: fs(19))
  txt(222, 558, [Q], size: fs(19))
  arr((140, 568), (202, 568), col: soft, t: 2.4pt, scale: 0.4)
  // 曲线标注
  txt(275, 270, [城市供应餐车餐食的 MSC], size: fs(19), anchor: "north-west")
  txt(275, 325, [MEC 是堵塞人行道和停车位 \ 给他人（非餐车工人或顾客） \ 带来的成本], size: fs(18), fill: soft, style: "italic", anchor: "north-west")
  arr((275, 365), (250, 352), col: soft, t: 2.0pt, scale: 0.35)
  txt(340, 382, [供应餐车餐食的 S=MC], size: fs(19), anchor: "north-west")
  txt(270, 452, [D = 餐车用户的 WTP], size: fs(19), anchor: "north-west")

  // ============ 右侧核算 ============
  txt(740, 234, [从 Q’ 变到 Q”、趋向 Q∗ \ 对本市经济剩余的净影响], size: fs(19), anchor: "north-west")
  txt(750, 282, [餐车顾客的 CS 增加：], size: fs(19), anchor: "north-west")
  rect(925, 282, 980, 312, fill: sh)
  hatch(925, 980, 282, 312, step: 13)
  txt(932, 288, [A], size: fs(19), weight: "bold")
  txt(958, 288, [B], size: fs(19), weight: "bold")
  txt(750, 322, [原有摊贩的 \ PS 损失：], size: fs(19), anchor: "north-west")
  rect(925, 320, 980, 348, fill: rgb("#bdbdbd"))
  txt(938, 325, [A], size: fs(19), weight: "bold")
  txt(750, 372, [新进入摊贩的 \ PS 增加：], size: fs(19), anchor: "north-west")
  rect(925, 372, 980, 428, fill: sh)
  hatch(925, 980, 372, 428, step: 13)
  txt(932, 382, [C], size: fs(19), weight: "bold")
  txt(938, 405, [D], size: fs(19), weight: "bold")
  txt(750, 442, [给他人带来的 \ 外部成本：], size: fs(19), anchor: "north-west")
  rect(925, 438, 980, 472, fill: rgb("#9f9f9f"))
  txt(940, 448, [D], size: fs(19), weight: "bold")
  ln((740, 495), (1010, 495), col: ink, t: 3.2pt)
  txt(750, 502, [特区社会 \ 向 Q\* 移动的净收益：], size: fs(19), anchor: "north-west")
  rect(925, 500, 980, 528, fill: sh)
  hatch(925, 980, 500, 528, step: 13)
  txt(932, 506, [B], size: fs(19), weight: "bold")
  txt(938, 520, [C], size: fs(19), weight: "bold")
})
