// =====================================================================
// 图 11.15 —— 延伸：肽键形成（肽酰转移酶核酶活性）（CeTZ 手工重绘）
// 原图：fig_11.15.jpeg（1340×814 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1340
#let H = 814
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let brown = rgb("#9A6428")
#let gold = rgb("#D4A017")
#let green = rgb("#0E9A1A")
// tRNA 主干波浪
#let stem(x, y) = {
  for k in range(4) {
    draw.bezier(P(x - 14, y + k * 26), P(x + 10, y + 4 + k * 26), P(x - 10, y + 18 + k * 26), P(x + 14, y + k * 26 + 20), stroke: 2.4pt)
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(75, 55), text(size: 10.94pt, weight: "bold", fill: brown)[延伸：], anchor: "west")
  draw.content(P(480, 62), text(size: 11.98pt, weight: "bold", style: "italic", fill: ink)[肽键形成], anchor: "center")
  // E P A 标注
  for (x, s) in ((435, "E"), (540, "P"), (615, "A")) {
    draw.content(P(x, 195), text(size: 14.07pt, weight: "bold", fill: ink, s), anchor: "center")
  }
  // 金色核糖体块
  draw.rect(P(345, 300), P(680, 560), radius: 90 * u, fill: gold, stroke: none)
  draw.rect(P(390, 520), P(640, 650), radius: 60 * u, fill: gold, stroke: none)
  // 两条 tRNA
  stem(475, 320)
  stem(560, 315)
  // 底部反密码子短线
  for k in range(3) {
    draw.line(P(465 + k * 20, 435), P(475 + k * 20, 450), stroke: 2pt)
    draw.line(P(555 + k * 20, 435), P(565 + k * 20, 450), stroke: 2pt)
  }
  draw.content(P(505, 470), text(size: 8.86pt, weight: "bold", fill: ink)[AUG], anchor: "center")
  // aa2-fmet 标注（旋转）
  draw.content(P(680, 250), text(size: 9.9pt, weight: "bold", fill: ink, rotate(-42deg, reflow: true)[aa2-fmet]), anchor: "center")
  // mRNA 绿色线
  draw.bezier(P(335, 430), P(400, 445), P(480, 435), P(560, 455), stroke: stroke(paint: green, thickness: 5pt))
  draw.bezier(P(560, 455), P(660, 470), P(760, 440), P(850, 490), stroke: stroke(paint: green, thickness: 5pt))
  for k in range(6) {
    draw.circle(P(860 + k * 12, 494 + k * 4), radius: 2.8 * u, fill: green, stroke: none)
  }
  draw.content(P(330, 430), text(size: 15.63pt, weight: "bold", fill: ink)[5’], anchor: "east")
  // 底部说明（四行）
  draw.content(P(18, 610), text(size: 7.81pt, weight: "bold", style: "italic", fill: ink)[肽基转移酶：rRNA的核酶活性；跨越], anchor: "west")
  draw.content(P(18, 662), text(size: 7.81pt, weight: "bold", fill: ink)[A位和P位；催化肽键形成（a], anchor: "west")
  draw.content(P(18, 712), text(size: 7.81pt, weight: "bold", fill: ink)[condensation reaction) between #text(style: "italic")[fmet] and the second], anchor: "west")
  draw.content(P(18, 762), text(size: 7.81pt, weight: "bold", fill: ink)[A位点的氨基酸。], anchor: "west")
})
