// =====================================================================
// 图 ch11_rumen_capacity —— 反刍动物四室胃容量占比（瘤胃 25%、瓣胃 10%、网胃 5%、皱胃 60%）
// 原图：ch11_rumen_capacity.png（768 × 852 px）
// =====================================================================
#set page(width: 10cm, height: 852 / 768 * 10cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 10 / 768
#let P(x, y) = (x * u, -y * u)

#let purple = rgb("#5b2a9a")
#let ln = (paint: rgb("#1c1c1c"), thickness: 2.2pt)
#let ln-thin = (paint: rgb("#4a4a4a"), thickness: 1.4pt)

// 紫色标注（标题 + 百分比）
#let lab2(x, y, s, size: 8.8pt) = draw.content(P(x, y), anchor: "center", text(size: size, weight: "bold", fill: purple)[#s])
// 引线终点黑点
#let dot(x, y) = draw.circle(P(x, y), radius: 6.5 * u, fill: rgb("#111111"), stroke: none)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(768, 852), fill: white, stroke: none)

  // ============ 胃的轮廓（黑线） ============
  // 食管（右上竖线，末端开口）
  draw.line(P(634, 118), P(632, 228), stroke: (paint: rgb("#333333"), thickness: 3.0pt))
  draw.circle(P(632, 238), radius: 12 * u, fill: white, stroke: ln)
  draw.circle(P(632, 242), radius: 6 * u, fill: rgb("#111111"), stroke: none)

  // 大外轮廓（瘤胃 + 网胃 + 皱胃外缘）
  draw.catmull(
    P(626, 232), P(566, 232), P(470, 256), P(360, 296), P(260, 344),
    P(180, 400), P(120, 452), P(100, 482), P(96, 530), P(118, 606),
    P(166, 682), P(244, 756), P(330, 795), P(420, 795), P(500, 756),
    P(556, 700), P(590, 640), P(616, 604), P(636, 560), P(640, 520),
    P(664, 510), P(682, 480), P(688, 430), P(676, 380), P(696, 330),
    P(712, 284), P(696, 244), P(656, 224), P(636, 224),
    stroke: ln,
  )
  // 顶部与胃底分界弧（瘤胃/网胃）
  draw.catmull(P(510, 412), P(470, 380), P(420, 360), P(360, 366), P(310, 392), P(270, 432), stroke: ln)
  // 皱胃左上缘弧
  draw.catmull(P(104, 466), P(150, 440), P(210, 410), P(280, 392), stroke: ln)
  // 瓣胃内弧
  draw.catmull(P(310, 470), P(290, 520), P(320, 566), P(390, 594), P(470, 586), P(536, 556), stroke: ln)
  // 中央分隔弧（下方）
  draw.catmull(P(320, 590), P(390, 620), P(470, 612), P(530, 586), stroke: ln-thin)
  // 网胃右上切口弧
  draw.catmull(P(586, 470), P(614, 486), P(640, 510), stroke: ln)
  // 食管沟（虚线）
  for (a, b) in (((500, 262), (536, 292)), ((520, 282), (560, 314)), ((540, 306), (580, 338)), ((556, 330), (594, 360))) {
    draw.line(P(..a), P(..b), stroke: (paint: rgb("#222222"), thickness: 2.0pt))
  }
  // 幽门开口（左侧小椭圆 + 两个黑点）
  draw.circle(P(96, 432), radius: 12 * u, fill: white, stroke: ln)
  draw.circle(P(92, 428), radius: 4.5 * u, fill: rgb("#111111"), stroke: none)

  // ============ 标注与引线 ============
  // 食管
  lab2(610, 58, "食管")
  // 食管沟
  lab2(412, 180, "食管沟")
  draw.line(P(456, 196), P(500, 262), stroke: ln-thin)
  // 幽门
  lab2(78, 278, "幽门")
  draw.line(P(96, 298), P(96, 414), stroke: ln-thin)
  // 瘤胃 25%
  lab2(412, 330, "瘤胃")
  lab2(412, 360, "25%")
  // 瓣胃 10%
  lab2(410, 494, "瓣胃")
  lab2(410, 524, "10%")
  // 网胃 5%
  lab2(665, 655, "网胃")
  lab2(665, 688, "5%")
  dot(554, 486)
  draw.line(P(554, 492), P(600, 560), P(642, 620), stroke: ln-thin)
  // 皱胃 60%
  lab2(320, 818, "皱胃")
  lab2(320, 848, "60%")
  dot(290, 634)
  draw.line(P(290, 640), P(292, 720), P(300, 786), stroke: ln-thin)
  // 瓣胃指示点
  dot(526, 520)
  draw.line(P(526, 520), P(530, 548), stroke: ln-thin)
})
