// 图 4.12 外部性常加剧不平等：损害弱者/惠及优势者
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1150
#let H = 610
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let shade = rgb("#d4d4d4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(25, 12, [Externalities are unintended side effects of production or consumption that often worsen disparities \ because external costs are borne by those who cannot escape (e.g. pollution) while external benefits \ are enjoyed by people with access to them (e.g. environmental amenities).], size: fs(21), anchor: "north-west")
  txt(35, 100, [In these diagrams, the marginal external cost or benefit is drawn proportionally to supply or demand, implying that small \ quantities cause little externality, but at larger total quantities each additional unit has more external effects.], size: fs(20), anchor: "north-west")
  txt(95, 178, [外部成本往往伤害最脆弱群体], size: fs(21), weight: "bold", anchor: "north-west")
  txt(600, 178, [外部收益可能加剧不平等], size: fs(21), weight: "bold", anchor: "north-west")

  // ============ 例 1：CAFO 污染 ============
  txt(55, 214, [示例：集中式畜禽养殖场 \ 的污染], size: fs(19), anchor: "north-west")
  ln((40, 245), (40, 470), col: ink, t: 2.8pt)
  ln((40, 470), (205, 470), col: ink, t: 2.8pt)
  ln((48, 250), (185, 470), col: ink, t: 3pt)                          // D
  ln((45, 400), (205, 262), col: gray, t: 3pt)                         // S
  ln((45, 350), (205, 228), col: ink, t: 3pt, dash: (9pt, 6pt))         // MSC
  pl(((55, 370), (155, 315), (155, 430), (55, 430)), fill: shade, stroke: none, close: true)
  ln((120, 310), (120, 470), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((155, 315), (155, 470), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  txt(100, 395, [A], size: fs(19))
  txt(142, 365, [B], size: fs(19))
  txt(142, 330, [C], size: fs(19))
  txt(112, 478, [$Q^*$], size: fs(19))
  txt(148, 478, [Q], size: fs(19))
  txt(160, 252, [MSC], size: fs(18), weight: "bold", style: "italic")
  txt(180, 300, [S], size: fs(18))
  txt(180, 440, [D], size: fs(18))

  // ============ 例 2：SSB 医疗成本 ============
  txt(280, 214, [示例：含糖饮料 \ 的医疗成本], size: fs(19), anchor: "north-west")
  ln((258, 245), (258, 470), col: ink, t: 2.8pt)
  ln((258, 470), (420, 470), col: ink, t: 2.8pt)
  ln((262, 250), (390, 470), col: ink, t: 3pt)                         // D
  ln((262, 400), (420, 262), col: gray, t: 3pt)                        // S
  ln((262, 250), (405, 430), col: ink, t: 3pt, dash: (9pt, 6pt))        // MSB
  pl(((265, 265), (355, 315), (380, 380), (265, 330)), fill: shade, stroke: none, close: true)
  ln((348, 310), (348, 470), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((378, 380), (378, 470), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  txt(300, 305, [A], size: fs(19))
  txt(335, 345, [B], size: fs(19))
  txt(322, 382, [C], size: fs(19))
  txt(340, 478, [$Q^*$], size: fs(19))
  txt(372, 478, [Q], size: fs(19))
  txt(388, 280, [S], size: fs(18))
  txt(398, 430, [MSB], size: fs(18), weight: "bold", style: "italic")
  txt(392, 460, [D], size: fs(18))

  // ============ 例 3：农旅 ============
  txt(585, 214, [示例：葡萄酒与乳品 \ 周边的农业旅游], size: fs(19), anchor: "north-west")
  ln((585, 245), (585, 470), col: ink, t: 2.8pt)
  ln((585, 470), (745, 470), col: ink, t: 2.8pt)
  ln((588, 250), (720, 470), col: ink, t: 3pt)                         // D
  ln((588, 430), (745, 250), col: gray, t: 3pt)                        // S
  ln((588, 420), (745, 295), col: ink, t: 3pt, dash: (9pt, 6pt))        // MSC
  pl(((588, 420), (700, 340), (700, 470), (588, 470)), fill: shade, stroke: none, close: true)
  ln((690, 325), (690, 470), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((718, 340), (718, 470), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  txt(610, 402, [A], size: fs(19))
  txt(650, 365, [B], size: fs(19))
  txt(660, 330, [C], size: fs(19))
  txt(682, 478, [Q], size: fs(19))
  txt(710, 478, [$Q^*$], size: fs(19))
  txt(732, 286, [S], size: fs(18))
  txt(705, 355, [MSC], size: fs(18), weight: "bold", style: "italic")
  txt(705, 445, [D], size: fs(18))

  // ============ 例 4：教育社会收益 ============
  txt(845, 214, [示例：教育的 \n 社会收益], size: fs(19), anchor: "north-west")
  ln((835, 245), (835, 470), col: ink, t: 2.8pt)
  ln((835, 470), (1005, 470), col: ink, t: 2.8pt)
  ln((840, 250), (1000, 470), col: ink, t: 3pt)                        // D
  ln((840, 430), (1000, 255), col: gray, t: 3pt)                       // S
  ln((840, 235), (1005, 380), col: ink, t: 3pt, dash: (9pt, 6pt))       // MSB
  pl(((843, 240), (940, 300), (940, 470), (843, 470)), fill: shade, stroke: none, close: true)
  ln((922, 335), (922, 470), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((952, 355), (952, 470), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  txt(880, 292, [A], size: fs(19))
  txt(925, 340, [B], size: fs(19))
  txt(930, 378, [C], size: fs(19))
  txt(915, 478, [Q], size: fs(19))
  txt(945, 478, [$Q^*$], size: fs(19))
  txt(982, 288, [S], size: fs(18))
  txt(982, 380, [MSB], size: fs(18), weight: "bold", style: "italic")
  txt(978, 448, [D], size: fs(18))

  // ---- 底部结论 ----
  txt(55, 512, [在自由市场均衡下，强加给他人的 \ 总外部成本为区域 ABC], size: fs(20), anchor: "north-west")
  txt(580, 512, [在自由市场均衡下，他人获得的 \ 总外部收益为区域 A], size: fs(20), anchor: "north-west")
})
