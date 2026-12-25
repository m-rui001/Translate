// 图 5-4a　扎尔利诺所描述的调式 2（CeTZ 重绘）
// 原图：fig5_4a.png（1281×376 px）；高音谱表、调式终止音与可能终止式。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 376 / 1281 * 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Segoe UI Symbol", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let W = 1281
#let H = 376
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb(0, 0, 0)

#let hollow(x, y) = draw.circle(P(x, y), radius: (13.5 * u, 9.5 * u), stroke: 2.2pt + ink, fill: white)
#let filled(x, y) = draw.circle(P(x, y), radius: (13.5 * u, 9.8 * u), stroke: none, fill: ink)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 五线谱
  let lines = (182, 203, 224, 245, 266)
  for y in lines {
    draw.line(P(0, y), P(W, y), stroke: 1.1pt + ink)
  }
  draw.line(P(842, 182), P(842, 266), stroke: 1.1pt + ink)
  draw.line(P(852, 182), P(852, 266), stroke: 2.6pt + ink)
  draw.line(P(1262, 182), P(1262, 266), stroke: 1.1pt + ink)
  draw.line(P(1272, 182), P(1272, 266), stroke: 2.6pt + ink)
  // 高音谱号
  draw.content(P(46, 232), anchor: "center", text(font: ("Segoe UI Symbol",), size: 27pt, fill: ink)[𝄞])
  // 低音区加线
  draw.line(P(112, 287), P(158, 287), stroke: 1.0pt + ink)
  draw.line(P(112, 309), P(158, 309), stroke: 1.0pt + ink)
  draw.line(P(201, 287), P(247, 287), stroke: 1.0pt + ink)
  draw.line(P(290, 287), P(336, 287), stroke: 1.0pt + ink)
  // 主音：最低实心符头
  filled(135, 309)
  // 上行音列（第 4 音为空心）
  filled(224, 297)
  filled(312, 287)
  hollow(400, 276.5)
  filled(488, 266)
  filled(578, 255.5)
  filled(666, 245)
  filled(754, 234.5)
  // 可能终止式
  hollow(898, 276.5)
  hollow(1050, 255.5)
  hollow(1200, 234.5)
  // 标注
  let lab(x, y, body, size: 7.2pt, it: false) = draw.content(P(x, y), anchor: "center", if it { text(size: size, style: "italic", fill: ink, body) } else { text(size: size, fill: ink, body) })
  lab(258, 30, [第一类], it: true)
  lab(258, 76, [四度], it: true)
  lab(598, 82, [第一类五度], it: true)
  lab(950, 145, [可能的终止式])
  lab(420, 342, [结束音])
  // 分组括号
  draw.line(P(131, 160), P(131, 108), P(396, 108), P(396, 160), stroke: 1.2pt + ink)
  draw.line(P(402, 160), P(402, 108), P(757, 108), P(757, 160), stroke: 1.2pt + ink)
})
