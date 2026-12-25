// 第 26 章插图：非洲语言语系分布图（中文标注）。
// CeTZ 手绘重绘：非洲大陆轮廓 + 语系区域灰阶分层 + 语言标注 + 图例；海岸线与区域边界为近似。
// 坐标沿用原图像素（1246 × 1409，左上原点、y 向下）。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.0
#let H = W * 1409 / 1246
#let u = W / 1246
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

// 灰阶（自原图取样）：由浅到深对应语系
#let g0 = rgb("#ededed")   // 亚非语系
#let g1 = rgb("#d5d5d5")   // 尼罗-撒哈拉语系
#let g2 = rgb("#a9a9a9")   // 尼日尔-刚果语系 A
#let g3 = rgb("#6f6f6f")   // 尼日尔-刚果语系 B（班图）
#let g4 = rgb("#474747")   // 科伊桑语系
#let g5 = rgb("#141414")   // 南岛语系
#let ink = rgb("#1b1b1b")

// 非洲大陆（简化，按原图比例取点）
#let africa = (
  (62,80),(100,52),(180,34),(260,38),(330,66),(390,96),(430,132),(470,170),(520,200),(580,214),(620,232),(660,262),(672,300),(650,326),(612,352),(586,386),(560,412),(540,446),(510,468),(492,516),(478,556),(460,590),(458,626),(444,662),(424,700),(402,736),(368,756),(330,766),(292,760),(262,734),(232,700),(208,666),(190,620),(172,578),(150,540),(122,498),(98,456),(72,412),(50,370),(28,318),(20,278),(30,240),(20,198),(26,150),(32,112)
)
// 尼罗-撒哈拉语系带（萨赫勒—中苏丹）
#let nilosahara = (
  (32,268),(110,238),(190,220),(270,196),(350,170),(430,170),(480,200),(492,280),(462,330),(420,340),(372,318),(330,286),(282,290),(220,280),(150,276),(70,290)
)
// 尼日尔-刚果语系 A（西非带 + 东非斯瓦希里沿岸）
#let nigerA = (
  (28,320),(96,300),(170,306),(250,322),(330,330),(410,338),(470,348),(360,372),(300,398),(240,408),(180,404),(120,398),(70,382),(32,350)
)
#let swahili = (
  (492,420),(540,424),(582,448),(566,492),(536,500),(504,470)
)
// 尼日尔-刚果语系 B（班图：中南非）
#let bantu = (
  (255,408),(330,420),(410,430),(480,438),(536,448),(540,502),(528,560),(508,612),(492,652),(456,650),(430,606),(392,584),(350,566),(310,532),(278,480)
)
// 科伊桑语系（西南非）
#let khoisan = (
  (286,606),(330,590),(380,596),(414,620),(418,676),(398,724),(364,744),(326,742),(292,704),(280,656)
)
// 马达加斯加（南岛语系）
#let madagascar = (
  (600,604),(618,556),(650,536),(684,552),(680,606),(664,660),(640,704),(614,698),(604,652)
)

// 语言标注（x, y 为中心）
#let labels = (
  ([柏柏尔语], 285, 98),
  ([阿拉伯语], 757, 174),
  ([桑海语], 341, 362),
  ([豪萨语], 455, 438),
  ([富拉尼语], 158, 482),
  ([约鲁巴语], 385, 532),
  ([伊博语], 445, 560),
  ([阿姆哈拉语], 1033, 513),
  ([奥罗莫语], 1069, 568),
  ([林加拉语], 659, 837),
  ([刚果语], 659, 926),
  ([斯瓦希里语], 1024, 899),
  ([切瓦语], 880, 1035),
  ([绍纳语], 900, 1090),
  ([索托语], 819, 1184),
  ([科萨语], 837, 1273),
  ([南非荷兰语], 676, 1300),
  ([(印欧语系)], 819, 1340),
)

// 图例条目（灰阶、名称）
#let legend = (
  (g0, [亚非语系]), (g1, [尼罗-撒哈拉语系]), (g2, [尼日尔-刚果语系 A]),
  (g3, [尼日尔-刚果语系 B（班图）]), (g4, [科伊桑语系]), (g5, [南岛语系]),
)

// 多边形坐标换算：原手绘小坐标 → 原图像素（非洲位于原图右下 x 467–1058, y 644–1336）
#let M(x, y) = (467 + (x - 20) * 0.906, 644 + (y - 34) * 0.945)
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), fill: ink, lang: "zh", region: "cn")
#context canvas({
  draw.rect(P(0, 0), P(1246, 1409), fill: rgb("#fbfbfb"), stroke: none)

  // 大陆底色（亚非语系）与阴影
  draw.catmull(..africa.map((p) => { let m = M(p.at(0), p.at(1)); P(m.at(0) + 7, m.at(1) + 9) }), close: true, fill: rgb("#cfcfcf"), stroke: none)
  draw.catmull(..africa.map((p) => { let m = M(p.at(0), p.at(1)); P(m.at(0), m.at(1)) }), close: true, fill: g0, stroke: (paint: rgb("#8c8c8c"), thickness: 1.0pt))

  // 各语系区域（按灰阶由浅到深叠放）
  draw.catmull(..nilosahara.map((p) => { let m = M(p.at(0), p.at(1)); P(m.at(0), m.at(1)) }), close: true, fill: g1, stroke: (paint: rgb("#bdbdbd"), thickness: 0.4pt))
  draw.catmull(..nigerA.map((p) => { let m = M(p.at(0), p.at(1)); P(m.at(0), m.at(1)) }), close: true, fill: g2, stroke: (paint: rgb("#8f8f8f"), thickness: 0.4pt))
  draw.catmull(..swahili.map((p) => { let m = M(p.at(0), p.at(1)); P(m.at(0), m.at(1)) }), close: true, fill: g2, stroke: (paint: rgb("#8f8f8f"), thickness: 0.4pt))
  draw.catmull(..bantu.map((p) => { let m = M(p.at(0), p.at(1)); P(m.at(0), m.at(1)) }), close: true, fill: g3, stroke: (paint: rgb("#555555"), thickness: 0.4pt))
  draw.catmull(..khoisan.map((p) => { let m = M(p.at(0), p.at(1)); P(m.at(0), m.at(1)) }), close: true, fill: g4, stroke: (paint: rgb("#333333"), thickness: 0.4pt))
  draw.catmull(..madagascar.map((p) => { let m = M(p.at(0), p.at(1)); P(m.at(0) - 20, m.at(1) - 40) }), close: true, fill: g5, stroke: (paint: rgb("#111111"), thickness: 0.5pt))

  // 语言标注
  for (t, x, y) in labels {
    draw.content(P(x, y), text(size: 6.8pt)[#t], anchor: "center")
  }
  // 马达加斯加岛上的白字标注
  draw.content(P(1100, 1070), text(size: 6.2pt, fill: white)[马达加斯加语], anchor: "center")

  // 图例
  for (i, (col, name)) in legend.enumerate() {
    let cy = 997 + i * 74
    draw.circle(P(55, cy), radius: 26 * u * 1cm, fill: col, stroke: none)
    draw.content(P(100, cy), text(size: 8.2pt)[#name], anchor: "west")
  }
})
