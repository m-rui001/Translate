// 图 11.21 水槽中空气/酒精/水界面的声线反射与折射（上：空气–水；下：空气–酒精–水）
#set page(width: 9.8cm, height: 11.0cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 403
#let H = 453
#let u = 9.8 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 灰色菱形声源
#let diamond(cx, cy, r: 14) = {
  draw.line(..(P(cx, cy - r), P(cx + r, cy), P(cx, cy + r), P(cx - r, cy)), close: true, fill: luma(110), stroke: 1.2pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 上：空气–水 =====
  draw.line(..(P(12, 8), P(12, 185), P(455, 185), P(455, 8)), stroke: 1.8pt + ink)
  draw.line(P(12, 185), P(455, 185), stroke: 1.8pt + ink)
  draw.content(P(32, 105), anchor: "west", text(size: 10pt)[空气])
  draw.content(P(32, 150), anchor: "west", text(size: 10pt)[水])
  diamond(55, 172)
  draw.content(P(52, 206), anchor: "east", text(size: 10pt)[0])
  // 声线：0 → 水面 → 16 cm
  draw.line(P(60, 168), P(255, 190), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.line(P(255, 190), P(370, 172), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(200, 225), anchor: "center", text(size: 10pt)[16 cm])
  // ===== 下：空气–酒精–水 =====
  draw.line(..(P(8, 12), P(8, 250), P(8, 470), P(445, 470), P(445, 12)), stroke: 1.8pt + ink)
  draw.line(P(8, 250), P(445, 250), stroke: 1.8pt + ink)
  draw.line(P(8, 315), P(445, 315), stroke: 1.8pt + ink)
  draw.content(P(28, 90), anchor: "west", text(size: 10pt)[空气])
  draw.content(P(28, 200), anchor: "west", text(size: 10pt)[酒精])
  draw.content(P(28, 268), anchor: "west", text(size: 10pt)[水])
  diamond(42, 452)
  draw.content(P(44, 500), anchor: "center", text(size: 10pt)[0])
  // 第一路：0 → 酒精–水界面 → 16 cm
  draw.line(P(46, 448), P(235, 315), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.line(P(235, 315), P(350, 448), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  // 第二路：另一点折射到 22 cm
  draw.line(P(330, 315), P(445, 448), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(170, 456), anchor: "center", text(size: 10pt)[16 cm])
  draw.content(P(372, 456), anchor: "center", text(size: 10pt)[22 cm])
  // 酒精层厚度 ??? 双向箭头
  draw.line(P(425, 265), P(425, 305), stroke: 1.1pt + ink, mark: (start: "stealth", end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(440, 286), anchor: "west", text(size: 10pt)[???])
})
