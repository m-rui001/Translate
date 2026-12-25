// =====================================================================
// 图 15.13 —— 放射自显影检测阳性菌落（CeTZ 手工重绘）
// 原图：fig_15.13.jpeg（747×536 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 747
#let H = 536
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#E01A1A")
#let lyellow = rgb("#F0E070")
#let purple = rgb("#B050B0")
#let gray = rgb("#B8B8B8")
// 倾斜的平行四边形（滤膜/胶片）
#let sheet(x0, y0, w, h, dx, dy, fillc, sc: 1pt) = draw.line(P(x0, y0), P(x0 + w, y0), P(x0 + w + dx, y0 + dy), P(x0 + dx, y0 + dy), close: true, fill: fillc, stroke: sc)
// 滤膜上的菌落（随剪切倾斜）
#let dcol(x, y, c, dx: 0, dy: 0) = draw.rect(P(x - 8 + dx, y - 4 + dy), P(x + 8 + dx, y + 4 + dy), radius: 4 * u, fill: c, stroke: none)
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(30, 38), text(size: 10.79pt, weight: "bold", fill: ink)[制作放射自显影图：], anchor: "west")
  // 左侧说明
  draw.content(P(20, 150), text(size: 8.73pt, weight: "bold", fill: ink)[……的冲洗复制品], anchor: "west")
  draw.content(P(20, 195), text(size: 8.73pt, weight: "bold", fill: ink)[excess #text(fill: red)[#("*")probe],], anchor: "west")
  draw.content(P(20, 240), text(size: 8.73pt, weight: "bold", fill: ink)[用薄膜覆盖], anchor: "west")
  // 中间：白色滤膜（含黄色菌落）
  sheet(235, 145, 330, 160, 80, -30, rgb("#F8F8F8"), sc: 1.6pt)
  // 滤膜上的菌落
  for p in ((300,175),(350,165),(400,170),(450,160),(490,180),(320,205),(370,195),(420,200),(470,190),(510,205),(340,235),(390,225),(440,230),(490,220),(520,240)) {
    dcol(p.at(0), p.at(1), lyellow, dx: 0.05 * (p.at(1) - 145), dy: 0)
  }
  // 覆盖的胶片（灰色半透明）+ 翻起的膜
  sheet(195, 200, 330, 150, 80, -30, rgb("#C8C8C8"), sc: 1.4pt)
  // 翻起的灰色片（左上斜）
  draw.line(P(210, 95), P(465, 95), P(375, 250), P(120, 250), close: true, fill: rgb("#B8B8B8"), stroke: 1.4pt)
  draw.line(P(220, 100), P(455, 100), stroke: 1.6pt)
  // 向下箭头
  draw.line(P(365, 315), P(365, 400), stroke: 4pt)
  draw.line(P(355, 385), P(365, 405), P(375, 385), stroke: 4pt)
  draw.content(P(290, 360), text(size: 9.25pt, weight: "bold", fill: ink)[暴露，], anchor: "center")
  draw.content(P(440, 360), text(size: 9.25pt, weight: "bold", fill: ink)[显影], anchor: "center")
  // 底部：显影后的胶片（灰色，紫红色菌落，一个黑星）
  sheet(280, 415, 340, 95, 95, -28, rgb("#B0B0B0"), sc: 1.4pt)
  for p in ((340,425),(390,420),(440,425),(490,415),(530,430),(360,450),(410,445),(460,450),(510,440),(555,450),(380,470),(430,465),(530,470),(575,460)) {
    dcol(p.at(0), p.at(1), purple, dx: 0.08 * (p.at(1) - 405), dy: -0.05 * (p.at(0) - 280) * 0)
  }
  // 黑色星号（阳性信号）
  draw.line(P(438, 452), P(448, 462), stroke: 2.4pt)
  draw.line(P(448, 452), P(438, 462), stroke: 2.4pt)
  draw.line(P(443, 446), P(443, 468), stroke: 2.4pt)
  draw.line(P(430, 457), P(456, 457), stroke: 2.4pt)
  draw.line(P(434, 448), P(452, 466), stroke: 2.4pt)
  draw.line(P(452, 448), P(434, 466), stroke: 2.4pt)
  // 底部说明
  draw.content(P(373, 488), text(size: 8.48pt, weight: "bold", fill: ink)[阳性信号；含有……的细胞集落], anchor: "center")
  draw.content(P(373, 525), text(size: 8.48pt, weight: "bold", fill: ink)[含有珠蛋白cDNA的质粒], anchor: "center")
})
