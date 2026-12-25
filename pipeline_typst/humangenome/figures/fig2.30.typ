// 图 2.30 —— 瞬时增长模型中的合并树：近 100 代（灰带）无合并，末端分支很长
// 原图 877×1055（含正文的页面截图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 877
#let H = 1055
#let wcm = 10.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.1pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#333333")
  let rd = rgb("#d9534f")
  let hand = ("Segoe Print", "Arial")
  let body0 = "To understand this, it would be most natural to model population growth as following an exponential increase over time ¹⁶⁸. But the math for coalescence with exponential growth is a bit clunky and obscures the main points, so we'll consider a simpler model:"
  txt(4, 14, body0, size: 8.7pt, anchor: "north-west")
  // 阶梯图
  ln((210, 420), (580, 420), stroke: st(o, 2pt))
  ln((580, 420), (580, 330), stroke: st(o, 2pt))
  ln((580, 200), (690, 200), stroke: st(o, 2pt))
  ln((690, 200), (690, 420), stroke: st(o, 2pt), dash: "dashed")
  ln((210, 420), (690, 420), stroke: st(o, 2pt))
  for y in (250, 285) { circle(580, y, 4, fill: o) }
  ln((625, 220), (625, 400), stroke: st(o, 1.8pt), mark: (start: "stealth", end: "stealth", scale: 0.4, fill: o))
  txt(310, 340, "群体", size: 6.3pt, font: hand)
  txt(350, 380, "SIZE", size: 6.3pt, font: hand)
  txt(300, 455, "N = 20,000", size: 6.3pt, font: hand)
  txt(650, 330, "N = ∞", size: 6.7pt, font: hand)
  curve(((710, 360), (680, 340), (670, 350)), stroke: st(o, 1.6pt), mark: (end: "stealth", scale: 0.4, fill: o))
  txt(710, 370, "现在", size: 6pt, font: hand, anchor: "west")
  txt(740, 395, "DAY", size: 6pt, font: hand, anchor: "west")
  txt(555, 500, "T = 100", size: 6.3pt, font: hand)
  txt(660, 500, "T = 0", size: 6.3pt, font: hand)
  // 正文
  let body1 = "In the model above, we consider a population that grew instantaneously to infinite size, 100 generations ago. How would this extreme model change the properties of trees, compared to a model of constant N = 20,000?"
  txt(4, 525, body1, size: 9.1pt, anchor: "north-west")
  let body2 = "Recall that in the vanilla (constant size) model, for large samples the first coalescent events occur very quickly. But in the infinite growth model, there is no coalescence in the most recent time period, thus greatly extending the terminal branches:"
  txt(4, 635, body2, size: 9.1pt, anchor: "north-west")
  // 标签
  txt(170, 760, "VANILLA", size: 6.3pt, font: hand)
  txt(160, 785, "COALESCENT", size: 6.3pt, font: hand)
  txt(140, 810, "WITH N = 20,000", size: 6pt, font: hand)
  curve(((300, 790), (330, 750), (350, 760)), stroke: st(o, 2pt), mark: (end: "stealth", scale: 0.5, fill: o))
  txt(430, 760, "RAPID", size: 6.3pt, font: hand)
  txt(430, 785, "溯祖", size: 6.3pt, font: hand)
  txt(430, 810, "(LARGE K)", size: 6pt, font: hand)
  arr((520, 795), (520, 830), col: ink, t: 1.4pt, scale: 0.4)
  txt(690, 760, "NO", size: 6.3pt, font: hand)
  txt(660, 785, "溯祖", size: 6.3pt, font: hand)
  txt(690, 810, "(N = ∞)", size: 6pt, font: hand)
  curve(((690, 825), (640, 815), (615, 835)), stroke: st(o, 1.6pt), mark: (end: "stealth", scale: 0.4, fill: o))
  // 灰色竖带
  rect(600, 840, 690, 1040, fill: rgb("#c8c8e0").transparentize(30%), stroke: none)
  // 树
  let tx = 40
  ln((tx, 920), (tx, 1000), stroke: st(rd, 2pt))
  ln((tx, 920), (tx + 300, 920), stroke: st(rd, 2pt))
  ln((tx, 1000), (tx + 200, 1000), stroke: st(rd, 2pt))
  ln((tx + 300, 920), (tx + 300, 880), stroke: st(rd, 2pt)); ln((tx + 300, 880), (tx + 420, 880), stroke: st(rd, 2pt))
  ln((tx + 420, 880), (tx + 420, 910), stroke: st(rd, 2pt)); ln((tx + 420, 910), (tx + 480, 910), stroke: st(rd, 2pt))
  ln((tx + 340, 985), (tx + 340, 960), stroke: st(rd, 2pt)); ln((tx + 340, 960), (tx + 420, 960), stroke: st(rd, 2pt))
  ln((tx + 420, 960), (tx + 420, 985), stroke: st(rd, 2pt)); ln((tx + 420, 985), (tx + 480, 985), stroke: st(rd, 2pt))
  ln((tx + 200, 1000), (tx + 200, 1030), stroke: st(rd, 2pt)); ln((tx + 200, 1030), (tx + 420, 1030), stroke: st(rd, 2pt))
  ln((tx + 420, 1030), (tx + 420, 1005), stroke: st(rd, 2pt)); ln((tx + 420, 1005), (tx + 480, 1005), stroke: st(rd, 2pt))
  // 灰带中的末端叶
  for (y, x0) in ((880, 480), (895, 480), (910, 480), (925, 480), (940, 480), (960, 480), (975, 480), (985, 480), (1000, 480), (1015, 480), (1030, 480)) {
    ln((x0, y), (600, y), stroke: st(rd, 2pt))
    circle(690, y, 4, stroke: st(rd, 2pt))
  }
  txt(4, 1040, "The longer terminal branches produce many more singleton mutations.", size: 9.1pt, anchor: "west")
})
