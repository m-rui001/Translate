// =====================================================================
// 图 9.3 —— 沙赫尔-伊索赫塔（Shahr-i Sokhta）周边地形与遗址分布
// 原图：figures/fig_9.3.jpg（459×448）
// 灰色地形晕渲（以浅灰块示意）：Helmand 河、Dasht-e Margo 荒漠、
// Koh-i-Khwajeh 高地；黑点为遗址；右上图例（EXPLANATION）、比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 459
#let H = 448
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 10.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.2pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")
#let h1 = rgb("#c8c8c8")
#let h2 = rgb("#a9a9a9")
#let h3 = rgb("#888888")
#let thin = (paint: ink, thickness: 0.45pt)

#let poly(pts, col: rgb("#eeeeee"), st: none) = draw.line(..pts.map(((x, y)) => P(x, y)), fill: col, stroke: st, close: true)
#let dot(x, y, s: 3) = draw.circle(P(x, y), radius: s * u, fill: ink, stroke: none)
#let site(x, y, name, dx: 4, dy: 0, sz: 5.2pt) = {
  dot(x, y)
  draw.content(P(x + dx, y + dy), text(size: sz)[#name], anchor: "west")
}
#let river(pts, w: 1.0) = draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: ink, thickness: w * 1pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 地形分区 =================
  // 左侧山地（灰色）
  poly(((0, 100), (26, 88), (50, 110), (60, 150), (44, 190), (40, 240), (60, 290), (50, 340), (70, 390), (90, 420), (80, 448), (0, 448)), col: h2)
  poly(((0, 300), (40, 320), (70, 360), (80, 400), (60, 440), (20, 448)), col: h3)
  // 中部低地（浅色）
  poly(((60, 40), (220, 10), (360, 24), (400, 80), (350, 160), (360, 220), (370, 280), (320, 330), (250, 360), (180, 420), (110, 420), (70, 380), (60, 300), (40, 240), (50, 150), (50, 100)), col: rgb("#f4f4f4"))
  // 右侧 Dasht-e Margo 荒漠
  poly(((300, 150), (458, 130), (458, 260), (400, 280), (370, 300), (330, 320), (300, 280), (290, 220)), col: rgb("#e8e8e8"))
  // 东南 Chagai Hills
  poly(((330, 350), (458, 300), (458, 410), (400, 420), (350, 400)), col: h1)
  poly(((360, 366), (440, 330), (458, 350), (430, 392), (380, 386)), col: h2)
  // 右上 Registan 沙地
  poly(((400, 180), (458, 140), (458, 230), (420, 240)), col: h1)

  // ================= 河流 =================
  // Helmand River（自右上向西南）
  river(((436, 150), (420, 190), (410, 230), (370, 250), (330, 270), (290, 260), (250, 270), (210, 280), (170, 290), (130, 300), (100, 290), (80, 270)), w: 1.8)
  river(((420, 190), (400, 160), (380, 130), (360, 110)), w: 1.0)
  // 西侧河流
  river(((56, 120), (66, 180), (80, 240), (100, 290), (120, 330), (110, 380)), w: 1.2)
  // 南部季节性河流
  river(((100, 360), (150, 380), (200, 390), (250, 400), (300, 390), (340, 370)), w: 1.0)
  // 虚线段（国界/考察路线）
  draw.line(P(40, 180), P(80, 180), P(120, 150), P(200, 110), stroke: (paint: ink, thickness: 0.6pt, dash: (4pt, 3pt)))
  draw.line(P(120, 330), P(190, 370), P(260, 390), P(330, 350), P(400, 300), stroke: (paint: ink, thickness: 0.6pt, dash: (4pt, 3pt)))

  // ================= 地形名称与高程点 =================
  draw.content(P(380, 280), text(size: 8.6pt)[Dasht-e Margo], anchor: "center")
  draw.content(P(390, 392), text(size: 7.4pt, weight: "bold")[Chagai Hills], anchor: "center")
  draw.content(P(430, 190), text(size: 6.4pt)[Registan], anchor: "center")
  draw.content(P(238, 186), text(size: 6.0pt)[Koh-i-Khwajeh], anchor: "center")
  // 高程数字
  for (x, y, s) in ((352, 160, "775"), (360, 190, "765"), (350, 220, "755"), (380, 240, "765"), (432, 130, "756"), (420, 250, "760"), (400, 300, "730"), (390, 330, "715"), (200, 400, "680"), (160, 380, "720"), (260, 420, "600"), (380, 360, "1000"), (420, 380, "1250"), (350, 380, "650"), (100, 420, "1500"), (60, 300, "1000"), (70, 220, "1250"), (120, 280, "900")) { draw.content(P(x, y), text(size: 5.0pt)[#s], anchor: "center") }

  // ================= 遗址点 =================
  site(196, 250, "沙赫里·索赫塔", dx: 3, dy: 8, sz: 6.2pt)
  site(330, 100, "Qaleh Khan", dx: 3, dy: -3)
  site(392, 60, "班普尔", dx: 3, dy: -3)
  site(424, 54, "Khurab", dx: 3, dy: -3)
  site(440, 44, "Gusheh", dx: 3, dy: -3)
  site(430, 80, "Damin", dx: 3, dy: 6)
  site(350, 110, "Chegerdak", dx: 3, dy: -3)
  site(250, 130, "Henduz", dx: 3, dy: -3)
  site(230, 70, "Khuzdan", dx: 3, dy: -3)
  site(210, 40, "Gheybi", dx: 3, dy: -3)
  site(160, 100, "Kuh-i Cheh", dx: 3, dy: -3)
  site(120, 140, "沙赫达德", dx: 3, dy: -3)
  site(150, 180, "Tappeh Hessar", dx: 3, dy: -3)
  site(100, 260, "Semnan", dx: 3, dy: -3)
  site(70, 320, "Yazd", dx: 3, dy: -3)
  site(120, 330, "Kerman", dx: 3, dy: -3)
  site(250, 220, "Tappeh Graziani", dx: 3, dy: -3)
  site(275, 300, "沙赫里·索赫塔", dx: 3, dy: 6)
  site(180, 340, "Shahr-i Mardan", dx: 3, dy: -3)
  site(110, 390, "泰佩·叶海亚", dx: 3, dy: -3)
  site(340, 400, "Koh-i-Sultan", dx: 3, dy: -6)
  // 河流名
  draw.content(P(160, 310), rotate(-8deg, reflow: true, text(size: 5.4pt, style: "italic")[Helmand 河]), anchor: "center")
  draw.content(P(60, 250), rotate(-78deg, reflow: true, text(size: 5.0pt, style: "italic")[Rigistan 河]), anchor: "center")

  // ================= 右上图例 =================
  draw.rect(P(286, 14), P(450, 86), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.content(P(368, 24), text(size: 7.2pt)[EXPLANATION], anchor: "center")
  // 高程条
  draw.content(P(300, 40), text(size: 5.4pt)[400], anchor: "center")
  draw.rect(P(286, 38), P(330, 44), fill: rgb("#bdbdbd"), stroke: thin)
  draw.rect(P(330, 38), P(360, 44), fill: rgb("#9a9a9a"), stroke: thin)
  draw.rect(P(360, 38), P(390, 44), fill: rgb("#777777"), stroke: thin)
  draw.content(P(395, 40), text(size: 5.4pt)[750], anchor: "center")
  draw.content(P(430, 40), text(size: 5.4pt)[1000], anchor: "center")
  draw.content(P(392, 33), text(size: 5.0pt)[立面图 内 英尺], anchor: "center")
  // 比例尺
  draw.line(P(296, 62), P(430, 62), stroke: (paint: ink, thickness: 0.8pt))
  for (i, s) in ((0, "0"), (1, "60"), (2, "100")) {
    draw.line(P(296 + i * 60, 58), P(296 + i * 60, 66), stroke: thin)
    draw.content(P(296 + i * 60, 54), text(size: 4.8pt)[#s], anchor: "center")
  }
  draw.content(P(338, 72), text(size: 5.0pt)[英里], anchor: "center")
  draw.content(P(392, 72), text(size: 5.0pt)[KILOMETERS], anchor: "center")
  draw.line(P(296, 80), P(356, 80), stroke: thin); draw.line(P(356, 80), P(440, 80), stroke: thin)
})