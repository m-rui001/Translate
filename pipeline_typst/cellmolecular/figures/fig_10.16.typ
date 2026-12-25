// =====================================================================
// 图 10.16 —— 剪接体形成与套索内含子（CeTZ 手工重绘）
// 原图：fig_10.16.png（1300×611 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1300
#let H = 611
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let purple = rgb("#7A2A9A")
#let lpurple = rgb("#9A46D8")
#let green = rgb("#127A1A")
#let red = rgb("#E01010")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(650, 42), text(size: 8.23pt, weight: "bold", fill: ink)[Forming a #text(fill: purple, style: "italic")[剪接体], sort of], anchor: "center")
  draw.content(P(650, 118), text(size: 8.23pt, weight: "bold", fill: ink)[“超级酶”来协调剪接。], anchor: "center")
  // 左侧说明
  draw.content(P(90, 215), text(size: 6.38pt, weight: "bold", style: "italic", fill: ink)[部分去除], anchor: "west")
  draw.content(P(90, 250), text(size: 6.38pt, weight: "bold", style: "italic", fill: ink)[intron, or #text(fill: green, style: "normal")[套索]], anchor: "west")
  // 剪接体紫色块团
  for (pts, fillc) in (
    (((470, 268), (520, 250), (560, 262), (600, 285), (592, 325), (545, 340), (520, 315), (480, 300)), lpurple),
    (((455, 330), (490, 315), (525, 340), (540, 375), (520, 390), (470, 385), (450, 355)), purple),
    (((540, 365), (580, 345), (620, 355), (625, 390), (590, 405), (548, 395)), lpurple),
    (((535, 400), (565, 392), (575, 420), (560, 440), (530, 435), (522, 415)), purple),
  ) {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fillc, stroke: 0.8pt)
  }
  // pre-mRNA 横线（5'—3'）
  draw.line(P(310, 368), P(505, 368), stroke: 3pt)
  draw.line(P(600, 368), P(755, 368), stroke: 3pt)
  draw.content(P(280, 355), text(size: 8.23pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.content(P(785, 355), text(size: 8.23pt, weight: "bold", fill: ink)[3’], anchor: "center")
  // 套索绿色线
  draw.bezier(P(480, 300), P(460, 235), P(478, 190), P(520, 178), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(520, 178), P(560, 172), P(580, 210), P(580, 250), stroke: stroke(paint: green, thickness: 4pt))
  draw.bezier(P(580, 250), P(580, 285), P(565, 310), P(580, 340), stroke: stroke(paint: green, thickness: 4pt))
  draw.line(P(580, 340), P(600, 368), stroke: stroke(paint: green, thickness: 4pt))
  // 5' 剪接位点与分支位点
  draw.content(P(550, 280), text(size: 5.35pt, weight: "bold", fill: ink)[5’], anchor: "center")
  draw.circle(P(580, 296), radius: 6 * u, fill: red, stroke: none)
  draw.content(P(600, 292), text(size: 6.17pt, weight: "bold", fill: red)[A], anchor: "west")
  // 右侧标签与指向分支位点的箭头
  draw.content(P(812, 272), text(size: 6.99pt, weight: "bold", fill: ink)[intron #text(fill: red, style: "italic")[分支位点]], anchor: "west")
  draw.line(P(800, 284), P(615, 300), stroke: 2pt)
  draw.line(P(628, 292), P(610, 300), P(627, 307), stroke: 2pt)
  // 剪接体标签与弧线
  draw.content(P(100, 422), text(size: 7.81pt, weight: "bold", fill: purple)[剪接体], anchor: "west")
  draw.bezier(P(467, 426), P(510, 406), P(548, 400), P(580, 400), stroke: stroke(paint: purple, thickness: 2pt))
  // 底部说明
  draw.content(P(650, 510), text(size: 7.81pt, weight: "bold", fill: ink)[snRNP binds to pre-mRNA forms #text(fill: purple, style: "italic")[剪接体];], anchor: "center")
  draw.content(P(650, 582), text(size: 7.4pt, weight: "bold", fill: ink)[水解以去除从5’剪接位点开始的内含子。], anchor: "center")
})
