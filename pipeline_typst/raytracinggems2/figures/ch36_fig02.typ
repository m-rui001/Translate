// ============================================================
// 图 36-2：界面折射与连续折射示意（884×343 像素）
// 顶部残留英文词 "respectively."；(a) 水平界面两侧 n1、n2 的
// 直线折射路径 A-P-B 与角 θ1、θ2；(b) 连续介质中弯曲路径。
// ============================================================
#set page(width: 884pt, height: 343pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 15pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray = rgb(215, 215, 215)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(884, 343), fill: white, stroke: none)
  draw.content(P(18, 22), anchor: "west", text(size: 17pt, style: "italic")[respectively.])

  // ---------- (a) 界面折射 ----------
  // 上下介质
  draw.rect(P(28, 78), P(398, 136), fill: rgb(235, 235, 235), stroke: none)
  draw.rect(P(28, 136), P(398, 216), fill: gray, stroke: none)
  draw.line(P(28, 136), P(398, 136), stroke: 1.4pt + black)
  // 入射/出射直线 A-P-B
  let pt = P(242, 136)
  draw.line(P(78, 86), P(242, 138), stroke: 1.5pt + black)
  draw.line(P(242, 138), P(310, 208), stroke: 1.5pt + black)
  draw.circle(P(78, 86), radius: 3, fill: black, stroke: none)
  draw.circle(P(310, 208), radius: 3, fill: black, stroke: none)
  draw.content(P(80, 74), anchor: "center", text(size: 13pt, style: "italic")[$A$])
  draw.content(P(240, 122), anchor: "center", text(size: 13pt, style: "italic")[$P$])
  draw.content(P(322, 214), anchor: "center", text(size: 13pt, style: "italic")[$B$])
  // 法线与角弧
  draw.line(P(242, 72), P(242, 204), stroke: (paint: rgb(120, 120, 120), thickness: 1pt, dash: "dashed"))
  draw.arc(P(242, 136), start: 245deg, stop: 285deg, radius: 34, stroke: 1pt + black)
  draw.arc(P(242, 136), start: 250deg, stop: 295deg, radius: 38, stroke: 1pt + black)
  draw.content(P(262, 100), anchor: "center", text(size: 12pt, style: "italic")[$θ_1$])
  draw.content(P(270, 178), anchor: "center", text(size: 12pt, style: "italic")[$θ_2$])
  draw.content(P(386, 106), anchor: "east", text(size: 13pt, style: "italic")[$n_1$])
  draw.content(P(386, 196), anchor: "east", text(size: 13pt, style: "italic")[$n_2$])
  draw.content(P(214, 250), anchor: "center", text(size: 14pt)[（a）界面折射])

  // ---------- (b) 连续折射 ----------
  draw.rect(P(442, 78), P(850, 136), fill: rgb(235, 235, 235), stroke: none)
  draw.rect(P(442, 136), P(850, 216), fill: gray, stroke: none)
  // 渐变背景（用多条横带渐深）
  for k in range(10) {
    let g = 235 - k * 8
    draw.rect(P(442, 78 + k * 14), P(850, 92 + k * 14), fill: rgb(g, g, g), stroke: none)
  }
  // 弯曲路径 A->B
  draw.bezier(P(476, 92), P(742, 198), P(680, 88), P(560, 190), stroke: 1.5pt + black)
  draw.circle(P(476, 92), radius: 3, fill: black, stroke: none)
  draw.circle(P(742, 198), radius: 3, fill: black, stroke: none)
  draw.content(P(464, 82), anchor: "center", text(size: 13pt, style: "italic")[$A$])
  draw.content(P(756, 208), anchor: "center", text(size: 13pt, style: "italic")[$B$])
  draw.content(P(836, 106), anchor: "east", text(size: 13pt, style: "italic")[$n_1$])
  draw.content(P(836, 196), anchor: "east", text(size: 13pt, style: "italic")[$n_2$])
  draw.content(P(628, 250), anchor: "center", text(size: 14pt)[（b）连续折射])

  draw.line(P(14, 322), P(870, 322), stroke: 4pt + rgb(0, 71, 49))
})
