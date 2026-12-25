// 图 18.7：恒温器系统的简化因果图（原图中的 \n 按字面显示）
#set page(width: 12cm, height: (12 * 150 / 912) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 912
#let H = 150
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let boxl(x1, x2, y1, y2, body, size: 10pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 0.8pt + ink)
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: size, fill: ink, body), anchor: "center")
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  boxl(8, 250, 100, 140, [恒温器设定点], size: 9pt)
  boxl(335, 405, 100, 140, [炉子], size: 9.5pt)
  boxl(462, 696, 100, 140, [室外温度], size: 9pt)
  boxl(728, 908, 100, 140, [室内温度], size: 9pt)
  // 水平箭头与 + 号
  draw.line(P(252, 120), P(331, 120), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.content(P(288, 94), text(size: 10pt)[+], anchor: "center")
  draw.line(P(698, 120), P(724, 120), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.content(P(710, 94), text(size: 10pt)[+], anchor: "center")
  // 从 Interior 顶部弯向 炉子 的弧线
  let pts2 = ()
  for i in range(0, 41) {
    let t = i / 40
    let x = 820 + (370 - 820) * t
    let y = 100 - 105 * calc.sin(calc.pi * t)
    pts2.push(P(x, y))
  }
  draw.line(..pts2, stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.content(P(655, 26), text(size: 10pt)[+], anchor: "center")
})
