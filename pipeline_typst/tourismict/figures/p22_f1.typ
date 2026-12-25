// =====================================================================
// p22_f1 —— 旅游者个人信息披露意愿的边界评价框架（CeTZ 手工重绘）
// 原图：pipeline_typst/tourismict/figures/p22_f1.png（1089×609 px）
// 灰色大框（上下两句标题）+ 左侧竖排 Boundary evaluation +
// 四列灰色标题框（Blurred, but clear view / Positive incentives /
// Subjective well-being / Restraining aspects）及各自要点列表。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1089×609，宽 15.8 cm
#let u = 15.8 / 1089
#set page(width: 15.8cm, height: 609 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#151515")
#let gray-fill = rgb("#d0d0d0")
#let outer-fill = rgb("#efefef")
#let line-st = 1.0pt + ink

// 折行文本（按原图行宽手动分行）
#let para(x, y, lines) = draw.content(P(x, y), anchor: "north-west",
  text(size: 8.2pt, fill: ink, lines.join([#linebreak()])))

#context canvas({
  draw.rect(P(0, 0), P(1089, 609), fill: white, stroke: none)

  // 外层灰底大框
  draw.rect(P(87, 63), P(1020, 567), fill: outer-fill, stroke: line-st)
  let title = "Individual willingness to disclose personal information"
  draw.content(P(513, 83), anchor: "center", text(size: 10.6pt, weight: "bold", fill: ink, title))
  draw.content(P(513, 548), anchor: "center", text(size: 10.6pt, weight: "bold", fill: ink, title))

  // 左侧竖排标签框
  draw.rect(P(23, 110), P(83, 517), fill: outer-fill, stroke: line-st)
  draw.content(P(53, 314), anchor: "center",
    text(size: 9.2pt, weight: "bold", fill: ink, rotate(-90deg, reflow: true)[Boundary evaluation]))

  // 四列标题框
  let heads = (
    (100, 315, ("Blurred, but", "clear view")),
    (330, 543, ("Positive incentives",)),
    (561, 773, ("Subjective", "well-being")),
    (790, 1003, ("Restraining aspects",)),
  )
  for (x1, x2, lines) in heads {
    draw.rect(P(x1, 112), P(x2, 170), fill: gray-fill, stroke: line-st)
    let body = if type(lines) == array { lines.join([#linebreak()]) } else { lines }
    draw.content(P((x1 + x2) / 2, 141), anchor: "center",
      text(size: 9.6pt, weight: "bold", fill: ink, body))
  }

  // 四列正文框
  for (x1, x2) in ((100, 315), (330, 543), (561, 773), (790, 1003)) {
    draw.rect(P(x1, 175), P(x2, 513), fill: white, stroke: line-st)
  }

  // 第 1 列
  para(110, 183, ("Uncertainty of data", "usage"))
  para(110, 239, ("Privacy paradox in", "sharing behavior"))
  para(110, 296, ("Anxiety of privacy", "invasion"))

  // 第 2 列
  para(340, 183, ("Local insider", "information"))
  para(340, 239, ("Incentives and", "discounts on", "touristic services"))
  para(340, 312, ("Personalization of", "information and", "service offers"))

  // 第 3 列
  para(571, 183, ("Past experiences", "establish credibility"))
  para(571, 239, ("Brand and reputation", "link to trust"))
  para(571, 296, ("Personal contact", "with destination or", "service provider", "(e.g., hotel)"))

  // 第 4 列
  para(800, 183, ("Clear and charming", "privacy notices"))
  para(800, 239, ("Retaining anonymity", "while searching for", "destination", "information"))
  para(800, 325, ("Strong sensitivity", "towards location-", "based data"))
  para(800, 397, ("Accountability of", "service providers"))
})
