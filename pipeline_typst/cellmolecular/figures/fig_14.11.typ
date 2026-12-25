// =====================================================================
// 图 14.11 —— McClintock 对“杂交”的解释：Ds 位点断裂使 C' 失活（CeTZ 手工重绘）
// 原图：fig_14.11.png（1150×407 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1150
#let H = 407
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let lpurple = rgb("#D0B8E8")
#let fpurple = rgb("#E8D8F4")
#let yellow = rgb("#F0C020")
#let fyell = rgb("#F0E0A0")
#let cyan = rgb("#A8E0F0")
#let fcyan = rgb("#D8F0F8")
#let blue = rgb("#5A8AC0")
#let chrom(y) = draw.rect(P(370, y), P(1140, y + 48), fill: white, stroke: 2pt)
#let gene(x, y, w, h, fillc, lab, c: ink) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: fillc, stroke: 1.2pt)
  draw.content(P(x + w / 2, y + h / 2), text(size: 6.44pt, weight: "bold", fill: c, lab), anchor: "center")
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(690, 42), text(size: 9.19pt, weight: "bold", fill: ink)[麦克林托克对……的解释], anchor: "center")
  draw.content(P(690, 100), text(size: 9.19pt, weight: "bold", fill: ink)[杂交组合], anchor: "center")
  // 左侧说明
  draw.content(P(16, 190), text(size: 8.73pt, weight: "bold", fill: ink)[Ds处的“断裂”], anchor: "west")
  draw.content(P(16, 250), text(size: 7.81pt, weight: "bold", fill: ink)[糊粉层中的基因座], anchor: "west")
  draw.content(P(16, 310), text(size: 7.81pt, weight: "bold", fill: ink)[cell #text(weight: "bold")[失活] C’], anchor: "west")
  draw.content(P(16, 370), text(size: 7.81pt, weight: "bold", fill: ink)[等位基因], anchor: "west")
  // 三条染色体
  chrom(122)
  gene(550, 122, 60, 48, lpurple, [C])
  gene(700, 122, 60, 48, yellow, [bz])
  chrom(198)
  gene(550, 198, 60, 48, lpurple, [C])
  gene(700, 198, 60, 48, yellow, [bz])
  // 第三条（淡色失活 + 蓝色框）
  draw.rect(P(370, 274), P(800, 322), fill: white, stroke: stroke(paint: blue, thickness: 3pt))
  gene(550, 274, 60, 48, fpurple, [C’], c: rgb("#8A7A9A"))
  gene(700, 274, 60, 48, fyell, [Bz], c: rgb("#9A8A50"))
  draw.content(P(690, 350), text(size: 8.27pt, weight: "bold", fill: ink)[#("//")], anchor: "center")
  // Ds 淡色框
  draw.rect(P(870, 274), P(930, 322), fill: fcyan, stroke: stroke(paint: blue, thickness: 2pt))
  draw.content(P(900, 298), text(size: 6.44pt, weight: "bold", fill: rgb("#5A7A8A"))[Ds], anchor: "center")
  draw.rect(P(930, 274), P(1050, 322), fill: white, stroke: stroke(paint: fcyan, thickness: 2pt))
})
