// =====================================================================
// 图 14.14 —— 噬菌体 Mu 是复合转座子（CeTZ 手工重绘）
// 原图：fig_14.14.png（1323×666 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1323
#let H = 666
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let purple = rgb("#6A2AA0")
#let lpurple = rgb("#B8A8E0")
#let yellow = rgb("#F0C800")
// 竖条（紫色）
#let bars(x0, x1, y0, y1, w: 9, gap: 6) = {
  let x = x0
  while x < x1 {
    draw.rect(P(x, y0), P(x + w, y1), fill: purple, stroke: 1pt)
    x += w + gap
  }
}
// 黄色箭头块
#let arrowbox(x0, x1, y0, y1, dir, tw: 8) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: lpurple, stroke: 1.4pt)
  draw.rect(P(x0 + (if dir > 0 { 0 } else { tw }), y0), P(x0 + tw + (if dir > 0 { 0 } else { tw }), y1), fill: yellow, stroke: 1pt)
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(660, 42), text(size: 8.73pt, weight: "bold", fill: ink)[一些噬菌体也是转座子], anchor: "center")
  // 复合转座子（Mu）括号与文字
  draw.content(P(650, 155), text(size: 8.73pt, weight: "bold", style: "italic", fill: ink)[复合转座子（Mu噬菌体），37 Kbp], anchor: "center")
  draw.line(P(55, 150), P(55, 390), stroke: 3pt)
  draw.line(P(120, 150), P(120, 160), stroke: 2pt)
  draw.line(P(120, 155), P(122, 170), P(128, 150), stroke: 2pt)
  draw.line(P(120, 165), P(1145, 165), stroke: 2pt)
  draw.line(P(1145, 160), P(1155, 165), stroke: 2pt)
  draw.line(P(1145, 160), P(1145, 150), P(1150, 168), stroke: 2pt)
  draw.line(P(1205, 150), P(1205, 390), stroke: 3pt)
  // 两端 phage Mu genes 标注
  draw.content(P(320, 262), text(size: 7.81pt, weight: "bold", fill: ink)[噬菌体Mu基因], anchor: "center")
  draw.line(P(175, 290), P(300, 385), stroke: 2.4pt)
  draw.content(P(1040, 262), text(size: 7.81pt, weight: "bold", fill: ink)[噬菌体Mu基因], anchor: "center")
  draw.line(P(860, 310), P(1000, 385), stroke: 2.4pt)
  draw.line(P(1040, 290), P(1150, 385), stroke: 2.4pt)
  // 主转座子长条
  bars(40, 190, 395, 435, w: 10, gap: 5)
  arrowbox(190, 288, 395, 435, -1, tw: 7)
  bars(288, 355, 395, 435, w: 10, gap: 5)
  bars(355, 1035, 395, 435, w: 20, gap: 8)
  arrowbox(1035, 1105, 395, 435, 1, tw: 7)
  bars(1105, 1170, 395, 435, w: 10, gap: 5)
  arrowbox(1170, 1268, 395, 435, -1, tw: 7)
  bars(1268, 1323, 395, 435, w: 10, gap: 5)
  // 底部大括号
  draw.line(P(85, 455), P(85, 500), P(295, 500), P(295, 455), stroke: 2.4pt)
  draw.line(P(190, 500), P(190, 545), stroke: 2.4pt)
  draw.content(P(120, 540), text(size: 7.81pt, weight: "bold", fill: ink)[IS，直接], anchor: "center")
  draw.content(P(150, 582), text(size: 7.81pt, weight: "bold", fill: ink)[插入位点], anchor: "center")
  draw.content(P(120, 624), text(size: 7.81pt, weight: "bold", fill: ink)[重复], anchor: "center")
  // 中央转座子基因括号
  draw.line(P(370, 490), P(370, 530), P(1000, 530), P(1000, 490), stroke: 2.4pt)
  draw.line(P(685, 530), P(685, 560), stroke: 2.4pt)
  draw.content(P(685, 610), text(size: 7.81pt, weight: "bold", fill: ink)[转座子基因], anchor: "center")
  // 右端 IS 括号
  draw.line(P(1050, 455), P(1050, 500), P(1225, 500), P(1225, 455), stroke: 2.4pt)
  draw.line(P(1120, 500), P(1120, 545), stroke: 2.4pt)
  draw.content(P(1100, 540), text(size: 7.81pt, weight: "bold", fill: ink)[IS，直接], anchor: "center")
  draw.content(P(1130, 582), text(size: 7.81pt, weight: "bold", fill: ink)[插入位点], anchor: "center")
  draw.content(P(1100, 624), text(size: 7.81pt, weight: "bold", fill: ink)[重复], anchor: "center")
})
