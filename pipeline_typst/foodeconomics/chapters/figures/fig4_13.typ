// 图 4.13 四种治理外部成本的补救政策（监管、从价税、从量税、产权补偿）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1174
#let H = 602
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(30, 10, [外部成本是强加给他人的损害，他们有时可以组织起来 \ 并通过公共政策获得补救。], size: fs(21), anchor: "north-west")
  txt(55, 68, [In these diagrams, for visual clarity each type of remedy is shown to have the same effect, half way to the social optimum Q\*. \ In real life, policies and programs may go farther or less far depending on the magnitude and effectiveness of intervention. \ The example shown here could be harms from CAFOs such as air and water pollution or any other external cost that is \ proportional to quantity produced. The amount of harm (hence MSC and Q\*) is often contentious and difficult to measure.], size: fs(20), anchor: "north-west")

  // 四个小图的通用标题
  txt(135, 238, [将生产限制在 Q’ \ 的法规], size: fs(19), fill: soft, anchor: "north-west")
  txt(350, 238, [按价格比例 \ 征收的“从价”税（例如 5%）], size: fs(19), fill: soft, anchor: "north-west")
  txt(600, 238, [作为“从量”单位成本的税 \ （例如 \$5/吨）], size: fs(19), fill: soft, anchor: "north-west")
  txt(900, 238, [带损害补偿的 \ 产权], size: fs(19), fill: soft, anchor: "north-west")

  // ============ 图 1：监管 ============
  ln((105, 285), (105, 540), col: ink, t: 3pt)
  ln((105, 540), (260, 540), col: ink, t: 3pt)
  ln((108, 292), (252, 512), col: ink, t: 3pt)                        // D
  ln((108, 500), (252, 382), col: gray, t: 3pt)                       // S
  ln((108, 500), (232, 285), col: ink, t: 3pt, dash: (10pt, 7pt))      // MSC
  ln((205, 300), (205, 540), col: rgb("#c0c0c0"), t: 6pt)             // 监管限量
  ln((80, 435), (205, 435), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((80, 468), (205, 468), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((188, 350), (188, 540), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((230, 390), (230, 540), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  txt(26, 426, [Q’ 处的 WTP], size: fs(19))
  txt(32, 458, [MC at Q’], size: fs(19))
  txt(182, 548, [$Q^*$], size: fs(19))
  txt(196, 548, [$Q'$], size: fs(19))
  txt(224, 548, [Q], size: fs(19))
  txt(232, 290, [MSC], size: fs(19), weight: "bold")
  txt(240, 420, [S], size: fs(19))
  txt(240, 505, [D], size: fs(19))

  // ============ 图 2：从价税 ============
  ln((352, 285), (352, 540), col: ink, t: 3pt)
  ln((352, 540), (505, 540), col: ink, t: 3pt)
  ln((355, 292), (500, 512), col: ink, t: 3pt)
  ln((355, 500), (500, 382), col: gray, t: 3pt)
  ln((355, 500), (480, 285), col: ink, t: 3pt, dash: (10pt, 7pt))
  ln((355, 500), (525, 350), col: rgb("#b5b5b5"), t: 4pt)
  ln((340, 435), (450, 435), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((340, 468), (450, 468), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((436, 350), (436, 540), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((452, 350), (452, 540), col: rgb("#b5b5b5"), t: 2.4pt, dash: (2pt, 4pt))
  ln((478, 400), (478, 540), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  txt(430, 548, [$Q^*$], size: fs(19))
  txt(444, 548, [$Q'$], size: fs(19))
  txt(470, 548, [Q], size: fs(19))
  txt(478, 290, [MSC], size: fs(19), weight: "bold")
  txt(492, 342, [[S'=MC+税]], size: fs(19), fill: gray, anchor: "north-west")
  txt(488, 420, [S], size: fs(19))
  txt(488, 505, [D], size: fs(19))

  // ============ 图 3：从量税 ============
  ln((600, 285), (600, 540), col: ink, t: 3pt)
  ln((600, 540), (755, 540), col: ink, t: 3pt)
  ln((603, 292), (748, 512), col: ink, t: 3pt)
  ln((603, 500), (748, 382), col: gray, t: 3pt)
  ln((603, 500), (728, 285), col: ink, t: 3pt, dash: (10pt, 7pt))
  ln((603, 448), (775, 330), col: rgb("#b5b5b5"), t: 4pt)
  ln((590, 435), (698, 435), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((590, 468), (698, 468), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((685, 350), (685, 540), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((702, 350), (702, 540), col: rgb("#b5b5b5"), t: 2.4pt, dash: (2pt, 4pt))
  ln((728, 400), (728, 540), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  txt(678, 548, [$Q^*$], size: fs(19))
  txt(692, 548, [$Q'$], size: fs(19))
  txt(718, 548, [Q], size: fs(19))
  txt(726, 290, [MSC], size: fs(19), weight: "bold")
  txt(752, 305, [[S'=MC+税]], size: fs(19), fill: gray, anchor: "north-west")
  txt(736, 420, [S], size: fs(19))
  txt(736, 505, [D], size: fs(19))

  // ============ 图 4：产权与补偿 ============
  ln((858, 285), (858, 540), col: ink, t: 3pt)
  ln((858, 540), (1010, 540), col: ink, t: 3pt)
  ln((861, 292), (1005, 512), col: ink, t: 3pt)
  ln((861, 500), (1005, 382), col: gray, t: 3pt)
  ln((861, 500), (986, 285), col: ink, t: 3pt, dash: (10pt, 7pt))
  ln((861, 500), (990, 360), col: rgb("#b5b5b5"), t: 4pt)
  ln((845, 435), (950, 435), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((845, 468), (950, 468), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((940, 350), (940, 540), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((955, 350), (955, 540), col: rgb("#b5b5b5"), t: 2.4pt, dash: (2pt, 4pt))
  ln((982, 390), (982, 540), col: ink, t: 2.6pt)
  txt(932, 548, [$Q^*$], size: fs(19))
  txt(946, 548, [$Q'$], size: fs(19))
  txt(975, 548, [Q], size: fs(19))
  txt(984, 290, [MSC], size: fs(19), weight: "bold")
  txt(940, 382, [S'=MC+ \ 向受害者 \ 支付的款项], size: fs(19), fill: gray, anchor: "north-west")
  txt(994, 420, [S], size: fs(19))
  txt(994, 505, [D], size: fs(19))
})
