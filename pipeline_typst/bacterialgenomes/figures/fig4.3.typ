// =====================================================================
// 图 4.3 —— Prochlorococcus 中的基因丢失
// 原图：pipeline_typst/bacterialgenomes/figures/fig4.3.png（1571×970）
// 系统发育树：分支上方红色=获得基因数（负值表示丢失），下方黑色=基因数；
// 粉红楔形标示“早期基因组缩减”，左侧方框为 2028 个祖先基因。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 17
#let u = W / 1571
#set page(width: W * 1cm, height: 970 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 树枝线段 (x1,y1,x2,y2)
#let segs = (
  // 根与 Pro/Syn 主干
  (120, 487, 120, 960), (120, 487, 240, 487),
  (120, 825, 200, 825), (200, 720, 200, 900),
  // Syn 上部
  (200, 720, 270, 720), (270, 700, 270, 778),
  (270, 700, 380, 700), (270, 735, 360, 735), (270, 778, 360, 778),
  // Syn 下部
  (200, 900, 270, 900), (270, 815, 270, 870),
  (270, 815, 400, 815), (270, 870, 400, 870),
  // Pro 节点
  (240, 487, 240, 361), (240, 487, 240, 585),
  (240, 361, 490, 361),
  (240, 585, 420, 585), (420, 545, 420, 585), (420, 602, 420, 642),
  (420, 545, 500, 545), (500, 545, 500, 602), (500, 602, 560, 602),
  (500, 545, 500, 642), (500, 642, 560, 642),
  // 490 节点
  (490, 361, 490, 506), (490, 506, 580, 506),
  (580, 482, 580, 530), (580, 482, 620, 482), (580, 530, 620, 530),
  (490, 361, 610, 361), (610, 215, 610, 430), (490, 361, 490, 215),
  (610, 215, 1070, 215), (490, 215, 610, 215),
  // HL 子树
  (1070, 96, 1070, 250),
  (1070, 96, 1100, 96), (1100, 85, 1100, 108), (1100, 85, 1170, 85), (1100, 108, 1170, 108),
  (1070, 250, 1120, 250), (1120, 162, 1120, 278),
  (1120, 162, 1170, 162), (1120, 198, 1170, 198), (1120, 235, 1170, 235), (1120, 278, 1170, 278),
  // NATL
  (610, 430, 740, 430), (740, 408, 740, 452), (740, 408, 820, 408), (740, 452, 820, 452),
)

// 叶标签：(x, y, 名称)
#let leaves = (
  (1180, 85, "ProMED4"), (1180, 108, "ProMIT9515"), (1180, 162, "ProMIT9301"),
  (1180, 198, "ProAS9601"), (1180, 235, "ProMIT9215"), (1180, 278, "ProMIT9312"),
  (830, 408, "ProNATL1A"), (830, 452, "ProNATL2A"),
  (630, 482, "ProSS120"), (630, 530, "ProMIT9211"),
  (570, 602, "ProMIT9303"), (570, 642, "ProMIT9313"),
  (390, 700, "SynCC9605"), (370, 735, "SynCC9902"), (370, 778, "SynWH8102"),
  (410, 815, "SynCC9311"), (410, 870, "SynWH7803"),
)

// 数值标注：(x, y, 文本, 颜色)
#let nums = (
  (168, 468, "-195", rgb("#e02020")), (168, 512, "+22", black),
  (330, 350, "-277", rgb("#e02020")), (330, 385, "+29", black),
  (585, 130, "-76", rgb("#e02020")), (580, 200, "+140", black),
  (512, 285, "-48", rgb("#e02020")), (512, 320, "+51", black),
  (618, 350, "-37", rgb("#e02020")), (620, 398, "+291", black),
  (512, 452, "-68", rgb("#e02020")), (545, 518, "+77", black),
  (318, 568, "-80", rgb("#e02020")), (318, 615, "+382", black),
  (225, 732, "-1", rgb("#e02020")), (240, 770, "+182", black),
  (128, 868, "-14", rgb("#e02020")), (165, 905, "+92", black),
)

#context canvas({
  draw.rect(P(0, 0), P(1571, 970), fill: white, stroke: none)

  // 祖先基因组方框（2028 ancestral genes）与指向根的连线
  draw.rect(P(8, 600), P(100, 690), fill: rgb("#f2f2f2"), stroke: 1pt + rgb("#999999"))
  draw.content(P(54, 615), text(size: 9.5pt, weight: "bold")[2028], anchor: "center")
  draw.content(P(54, 635), text(size: 9.5pt, weight: "bold")[祖先], anchor: "center")
  draw.content(P(54, 655), text(size: 9.5pt, weight: "bold")[基因], anchor: "center")
  draw.line(P(100, 640), P(115, 640), stroke: 1pt)
  draw.line(P(115, 640), P(120, 645), P(115, 650), stroke: 1pt)

  // 早期基因组缩减粉红楔形
  draw.line(P(110, 190), P(490, 292), P(490, 375), P(110, 545), close: true,
    fill: rgb(255, 192, 203, 55%), stroke: none)
  draw.content(P(300, 108), text(size: 13pt, fill: rgb("#d62728"))[早期基因组缩减], anchor: "center")
  draw.line(P(300, 130), P(300, 215), stroke: 2pt + rgb("#d62728"))
  draw.line(P(285, 200), P(300, 218), P(315, 200), stroke: 2pt + rgb("#d62728"))

  // 树枝
  for s in segs {
    draw.line(P(s.at(0), s.at(1)), P(s.at(2), s.at(3)), stroke: 1.7pt + rgb("#222222"))
  }
  // 叶标签
  for l in leaves {
    draw.content(P(l.at(0), l.at(1)), text(size: 8.5pt)[#(l.at(2))], anchor: "west")
  }
  // 分支数值
  for n in nums {
    draw.content(P(n.at(0), n.at(1)), text(size: 9pt, fill: n.at(3))[#(n.at(2))], anchor: "center")
  }

  // 右侧分组标注
  draw.line(P(1350, 45), P(1350, 290), stroke: 1.2pt)
  draw.content(P(1430, 135), text(size: 10pt, weight: "bold")[HL], anchor: "center")
  draw.content(P(1430, 168), text(size: 10pt, style: "italic")[Prochlorococcus], anchor: "center")
  draw.line(P(1350, 350), P(1350, 650), stroke: 1.2pt)
  draw.content(P(1430, 470), text(size: 10pt, weight: "bold")[LL], anchor: "center")
  draw.content(P(1430, 502), text(size: 10pt, style: "italic")[Prochlorococcus], anchor: "center")
  draw.line(P(1060, 690), P(1060, 875), stroke: 1.2pt)
  draw.content(P(1075, 755), text(size: 10pt, weight: "bold")[Marine #emph[Synechococcus]], anchor: "west")

  // 比例尺
  draw.line(P(950, 955), P(1080, 955), stroke: 1.4pt)
  draw.content(P(1015, 968), text(size: 8pt)[0.05], anchor: "center")
})
