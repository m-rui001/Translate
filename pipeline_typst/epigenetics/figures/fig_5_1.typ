// 图 5.1：玉米籽粒印记（R/r 基因、mdr1 修饰因子）的胚乳基因型与表型
// 说明：a/b 照片与 c 解剖剖面用矢量色块示意近似；d 为表格。
#set page(width: 13cm, height: (13 * 1134 / 1511) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1511
#let H = 1134
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let yel = rgb("#f2d050")
#let yel-d = rgb("#d8a020")

// 玉米粒外轮廓（上宽下窄的圆角形）
#let kernel-shape(cx, cy, rx, ry) = {
  draw.line(
    P(cx - rx, cy - ry), P(cx + rx, cy - ry), P(cx + rx * 0.85, cy + ry * 0.45),
    P(cx + rx * 0.42, cy + ry * 0.85), P(cx, cy + ry), P(cx - rx * 0.42, cy + ry * 0.85),
    P(cx - rx * 0.85, cy + ry * 0.45), close: true, fill: yel, stroke: 1.5pt + rgb("#b8860b"),
  )
}

// 表中小籽粒图标
#let kicon(x, y, dark: false, dots: false) = {
  let pts = ((x - 22, y - 28), (x + 22, y - 28), (x + 18, y + 12), (x + 6, y + 30), (x - 6, y + 30), (x - 18, y + 12))
  draw.line(..pts.map(p => P(..p)), close: true, fill: if dark { rgb("#3a3a3a") } else { white }, stroke: 2pt + ink)
  if dots {
    for (dx, dy) in ((-8, -14), (8, -14), (0, 4)) {
      draw.circle(P(x + dx, y + dy), radius: 4 * u, fill: ink, stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a：深色籽粒照片（矢量示意） =================
  draw.rect(P(100, 8), P(410, 425), fill: rgb("#b84a10"), stroke: none)
  kernel-shape(255, 205, 145, 200)
  draw.rect(P(100, 8), P(410, 425), fill: none, stroke: none)
  draw.circle(P(255, 210), radius: (142 * u, 195 * u), fill: rgb("#3a3050"), stroke: none)
  draw.rect(P(100, 8), P(410, 425), fill: none, stroke: none)
  // 重新叠加（确保外框不遮色块）：深色外层 + 白色内部
  draw.rect(P(100, 8), P(410, 425), fill: none, stroke: none)
  draw.circle(P(255, 235), radius: (95 * u, 148 * u), fill: white, stroke: none)
  draw.circle(P(255, 260), radius: (60 * u, 95 * u), fill: rgb("#f2eee8"), stroke: none)
  draw.rect(P(100, 8), P(410, 425), fill: none, stroke: 1.5pt + rgb("#8a3a08"))
  draw.circle(P(398, 48), radius: 28 * u, fill: rgb("#2a2a2a"), stroke: none)
  draw.content(P(398, 48), text(size: 12pt, weight: "bold", fill: white, "a"), anchor: "center")

  // ================= b：黄色籽粒照片（矢量示意） =================
  draw.rect(P(428, 3), P(722, 420), fill: rgb("#c8a878"), stroke: 1.5pt + rgb("#8a6a3a"))
  draw.circle(P(576, 205), radius: (135 * u, 200 * u), fill: rgb("#e8d27a"), stroke: 1.5pt + rgb("#b89a40"))
  draw.circle(P(576, 235), radius: (88 * u, 140 * u), fill: rgb("#f5f0dc"), stroke: none)
  draw.circle(P(576, 255), radius: (52 * u, 88 * u), fill: rgb("#ece4cc"), stroke: none)
  draw.content(P(450, 46), text(size: 12pt, weight: "bold", fill: rgb("#2a2a2a"), "b"), anchor: "center")

  // ================= c：整粒与剖面示意 =================
  draw.content(P(790, 46), text(size: 12pt, weight: "bold", "c"), anchor: "center")
  // 整粒
  kernel-shape(930, 215, 130, 205)
  draw.circle(P(930, 220), radius: (78 * u, 148 * u), fill: rgb("#f0dfa8"), stroke: none)
  draw.circle(P(930, 260), radius: (40 * u, 75 * u), fill: rgb("#e8d090"), stroke: none)
  // 剖面
  draw.line(P(1180, 220), P(1350, 220), stroke: none)
  draw.circle(P(1280, 220), radius: (105 * u, 202 * u), fill: yel, stroke: 2pt + yel-d)
  draw.circle(P(1280, 220), radius: (82 * u, 178 * u), fill: rgb("#f2ecd8"), stroke: 1pt + yel-d)
  // 胚（绿色）与盾片
  draw.circle(P(1272, 232), radius: (24 * u, 68 * u), fill: rgb("#b8d088"), stroke: 1.2pt + rgb("#7a9a4a"))
  draw.circle(P(1300, 300), radius: (16 * u, 42 * u), fill: rgb("#f0d880"), stroke: 1pt + yel-d)
  // 标注文字
  draw.content(P(1104, 36), text(size: 7.9pt, "种皮"), anchor: "center")
  draw.content(P(1104, 68), text(size: 7.4pt, "(2m)"), anchor: "center")
  draw.line(P(1070, 44), P(1010, 62), stroke: 1.2pt + ink)
  draw.line(P(1140, 44), P(1182, 58), stroke: 1.2pt + ink)
  draw.content(P(1096, 106), text(size: 7.9pt, "胚乳"), anchor: "center")
  draw.content(P(1094, 140), text(size: 7.9pt, "糊粉层"), anchor: "center")
  draw.content(P(1096, 174), text(size: 7.4pt, "(2m:1p)"), anchor: "center")
  draw.line(P(1060, 108), P(1015, 108), stroke: 1.2pt + ink)
  draw.line(P(1048, 142), P(1018, 142), stroke: 1.2pt + ink)
  draw.line(P(1138, 108), P(1202, 114), stroke: 1.2pt + ink)
  draw.line(P(1142, 140), P(1200, 136), stroke: 1.2pt + ink)
  draw.content(P(1082, 232), text(size: 7.9pt, "胚"), anchor: "center")
  draw.content(P(1082, 264), text(size: 7.4pt, "(1m:1p)"), anchor: "center")
  draw.line(P(1140, 254), P(1242, 252), stroke: 1.2pt + ink)
  draw.line(P(1030, 290), P(1012, 330), stroke: 1.2pt + ink)
  draw.content(P(1015, 446), text(size: 7.6pt, "整粒"), anchor: "center")
  draw.content(P(1348, 446), text(size: 7.6pt, "横切面"), anchor: "center")

  // ================= d：表格 =================
  draw.content(P(90, 492), text(size: 11pt, weight: "bold", "d"), anchor: "center")
  draw.content(P(190, 492), text(size: 11pt, "母本"), anchor: "center")
  draw.content(P(500, 492), text(size: 11pt, "父本"), anchor: "center")
  draw.content(P(950, 492), text(size: 11pt, "胚乳基因型（m:p）"), anchor: "center")
  draw.content(P(1350, 492), text(size: 11pt, "籽粒表型"), anchor: "center")
  draw.line(P(60, 521), P(1470, 521), stroke: 1.4pt + ink)

  let it(s) = text(size: 9.6pt, style: "italic", s)
  // 第 1 行
  draw.content(P(190, 558), it("R R"), anchor: "center")
  draw.content(P(500, 558), it("r r"), anchor: "center")
  draw.content(P(950, 558), it("R R:r"), anchor: "center")
  kicon(1345, 556, dark: true)
  // 第 2 行
  draw.content(P(190, 648), it("r r"), anchor: "center")
  draw.content(P(500, 648), it("R R"), anchor: "center")
  draw.content(P(950, 648), it("r r:R"), anchor: "center")
  kicon(1345, 648, dots: true)
  // 第 3/4 行
  draw.content(P(190, 733), it("r r"), anchor: "center")
  draw.content(P(500, 735), it("R TR"), anchor: "center")
  draw.line(P(730, 712), P(730, 818), stroke: 2.4pt + ink)
  draw.line(P(730, 712), P(748, 712), stroke: 2.4pt + ink)
  draw.line(P(730, 818), P(748, 818), stroke: 2.4pt + ink)
  draw.content(P(950, 723), it("r r:TR TR"), anchor: "center")
  draw.content(P(950, 778), it("r r:R"), anchor: "center")
  kicon(1345, 728, dots: true)
  kicon(1345, 788, dots: true)
  // 第 5/6 行
  draw.content(P(190, 850), it("R TR"), anchor: "center")
  draw.content(P(500, 862), it("r r"), anchor: "center")
  draw.line(P(730, 838), P(730, 940), stroke: 2.4pt + ink)
  draw.line(P(730, 838), P(748, 838), stroke: 2.4pt + ink)
  draw.line(P(730, 940), P(748, 940), stroke: 2.4pt + ink)
  draw.content(P(950, 850), it("TR TR:r"), anchor: "center")
  draw.content(P(950, 905), it("R R:r"), anchor: "center")
  kicon(1345, 850, dark: true)
  kicon(1345, 916, dark: true)
  // 第 7 行
  let it7(s) = text(size: 8.4pt, style: "italic", s)
  draw.content(P(175, 972), it7("R R, mdr1 mdr1"), anchor: "center")
  draw.content(P(510, 972), it7("r r, mdr1 mdr1"), anchor: "center")
  draw.content(P(960, 966), it7("R R, mdr1 mdr1:r, mdr1"), anchor: "center")
  kicon(1345, 982, dots: true)
  // 第 8 行
  draw.content(P(175, 1040), it7("R R, mdr1 mdr1"), anchor: "center")
  draw.content(P(510, 1040), it7("r r, MDR1 MDR1"), anchor: "center")
  draw.content(P(960, 1036), it7("R R, mdr1 mdr1:r, MDR1"), anchor: "center")
  kicon(1345, 1050, dots: true)

  draw.line(P(60, 1088), P(1470, 1088), stroke: 1.4pt + ink)
})
