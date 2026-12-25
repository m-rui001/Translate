// =====================================================================
// 图 13.1 —— 3' UTR 的 mRNA 微开关：核糖体移码机制（CeTZ 手工重绘）
// 原图：fig_13.1.png（1082×1170 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1082
#let H = 1170
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#8AC8F0")
#let lblue = rgb("#CFE8F8")
#let red = rgb("#F05A5A")
#let lpurple = rgb("#D0C8E8")
#let yellow = rgb("#F8F0A0")
// 右侧 sORF 小框
#let sorf(cx, cy, fillc, label) = {
  draw.rect(P(cx - 62, cy - 28), P(cx + 62, cy + 28), fill: fillc, stroke: 2pt)
  draw.content(P(cx, cy), text(size: 10.24pt, weight: "bold", fill: ink, label), anchor: "center")
}
// 红色倾斜的 GCN4 ORF 框
#let gcn4(cx, cy) = {
  draw.line(P(cx - 105, cy - 38), P(cx + 105, cy - 42), P(cx + 100, cy + 38), P(cx - 100, cy + 42), close: true, fill: red, stroke: 2pt)
  draw.content(P(cx, cy), text(size: 12.29pt, weight: "bold", fill: ink)[GCN4 ORF], anchor: "center")
}
// 核糖体（浅蓝圆角块 + 小亚基）
#let ribo(x, y) = {
  draw.rect(P(x - 70, y - 30), P(x + 70, y + 30), radius: 28 * u, fill: lblue, stroke: 1.6pt)
  draw.rect(P(x - 40, y + 24), P(x + 40, y + 58), radius: 16 * u, fill: lblue, stroke: 1.6pt)
  draw.content(P(x, y), text(size: 8.87pt, weight: "bold", fill: ink)[核糖体], anchor: "center")
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(541, 42), text(size: 12.29pt, weight: "bold", fill: ink)[3’-UTR mRNA微开关：], anchor: "center")
  draw.content(P(541, 108), text(size: 12.29pt, weight: "bold", fill: ink)[小开放阅读框对翻译的调控], anchor: "center")
  draw.content(P(541, 174), text(size: 12.29pt, weight: "bold", fill: ink)[阅读框 (sORF)], anchor: "center")
  // 顶部核糖体 + 虚线箭头
  ribo(430, 290)
  for k in range(7) {
    draw.circle(P(520 + k * 10, 300 + k * 2), radius: 2 * u, fill: ink, stroke: none)
  }
  for k in range(3) {
    draw.circle(P(470 - k * 10, 360 + k * 2), radius: 2 * u, fill: ink, stroke: none)
  }
  // 右侧 5 个 sORF 按圆周排布
  sorf(785, 360, blue, [sORF1])
  sorf(930, 510, blue, [sORF2])
  sorf(870, 700, blue, [sORF3])
  sorf(1000, 920, lblue, [sORF4])
  sorf(800, 920, lblue, [sORF5])
  // 右侧橙色弯箭头
  draw.bezier(P(760, 410), P(740, 480), P(720, 560), P(690, 620), stroke: stroke(paint: ink, thickness: 8pt))
  draw.line(P(668, 600), P(688, 626), P(712, 604), stroke: 8pt)
  draw.bezier(P(740, 780), P(700, 830), P(650, 830), P(590, 800), stroke: stroke(paint: ink, thickness: 8pt))
  draw.line(P(600, 778), P(582, 802), P(608, 812), stroke: 8pt)
  draw.content(P(700, 760), text(size: 10.24pt, weight: "bold", fill: ink)[sORF4/], anchor: "center")
  draw.content(P(705, 855), text(size: 10.24pt, weight: "bold", fill: ink)[sORF5], anchor: "center")
  // 右侧 sORF5 下的小字
  draw.content(P(860, 880), text(size: 8.87pt, weight: "bold", fill: ink)[续], anchor: "center")
  draw.content(P(950, 850), text(size: 8.87pt, weight: "bold", fill: ink)[小肽], anchor: "center")
  // 底部 tRNA 图标
  draw.content(P(415, 1040), text(size: 10.92pt, weight: "bold", fill: ink)[gly-tRNA], anchor: "center")
  draw.bezier(P(400, 1000), P(390, 1030), P(400, 1060), P(420, 1060), stroke: 3pt)
  draw.content(P(345, 1120), text(size: 12.29pt, weight: "bold", fill: ink)[a.a.], anchor: "center")
  draw.circle(P(430, 1125), radius: 34 * u, fill: yellow, stroke: 1.6pt)
  draw.content(P(430, 1125), text(size: 8.87pt, weight: "bold", fill: red)[Gly], anchor: "center")
  // 左侧 GCN4 ORF
  draw.content(P(310, 550), text(size: 10.92pt, weight: "bold", fill: ink)[GCN1], anchor: "center")
  draw.content(P(315, 595), text(size: 10.92pt, weight: "bold", fill: ink)[GTP], anchor: "center")
  gcn4(380, 680)
  // 红色弧形箭头（核糖体释放）
  draw.bezier(P(360, 760), P(340, 860), P(380, 950), P(430, 980), stroke: stroke(paint: ink, thickness: 8pt))
  draw.line(P(412, 972), P(434, 980), P(424, 960), stroke: 8pt)
  // 左侧说明
  draw.content(P(70, 800), text(size: 10.24pt, weight: "bold", fill: ink)[GCN4], anchor: "center")
  draw.content(P(85, 845), text(size: 10.24pt, weight: "bold", fill: ink)[形成], anchor: "center")
  draw.content(P(100, 910), text(size: 10.24pt, weight: "bold", fill: ink)[更大], anchor: "center")
  draw.content(P(100, 950), text(size: 10.24pt, weight: "bold", fill: ink)[蛋白质], anchor: "center")
  // 中央说明
  draw.content(P(500, 590), text(size: 10.24pt, weight: "bold", fill: ink)[翻译], anchor: "center")
  draw.content(P(500, 630), text(size: 10.24pt, weight: "bold", fill: ink)[GCN1的], anchor: "center")
  draw.content(P(505, 690), text(size: 10.24pt, weight: "bold", fill: ink)[最多 100-], anchor: "center")
  draw.content(P(505, 730), text(size: 10.24pt, weight: "bold", fill: ink)[氨基酸肽], anchor: "center")
  draw.content(P(510, 790), text(size: 10.24pt, weight: "bold", fill: ink)[通过无义突变], anchor: "center")
  draw.content(P(510, 830), text(size: 10.24pt, weight: "bold", fill: ink)[抑制], anchor: "center")
})
