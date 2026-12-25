// 图 5-2　扎尔利诺所描述的调式 1（CeTZ 重绘）
// 原图：fig5_2.png（1281×369 px）；高音谱表、调式终止音标注与可能终止式。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 369 / 1281 * 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Segoe UI Symbol", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let W = 1281
#let H = 369
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb(0, 0, 0)

// 空心符头（二分音符），中心 (x,y)
#let hollow(x, y) = draw.circle(P(x, y), radius: (13.5 * u, 9.5 * u), stroke: 2.2pt + ink, fill: white)
// 实心符头（四分音符）
#let filled(x, y) = draw.circle(P(x, y), radius: (13.5 * u, 9.8 * u), stroke: none, fill: ink)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 五线谱（自原图逐行量取 y 坐标）
  let lines = (193, 214, 235, 257, 278)
  for y in lines {
    draw.line(P(0, y), P(W, y), stroke: 1.1pt + ink)
  }
  // 小节线：双纵线在 x≈842–852，终止双纵线在 x≈1262–1272
  draw.line(P(842, 193), P(842, 278), stroke: 1.1pt + ink)
  draw.line(P(852, 193), P(852, 278), stroke: 2.6pt + ink)
  draw.line(P(1262, 193), P(1262, 278), stroke: 1.1pt + ink)
  draw.line(P(1272, 193), P(1272, 278), stroke: 2.6pt + ink)
  // 高音谱号（音乐符号字体）
  draw.content(P(46, 244), anchor: "center", text(font: ("Segoe UI Symbol",), size: 27pt, fill: ink)[𝄞])
  // 主音（final，谱表下方空心符头）
  hollow(135, 289)
  // 上行音列：实心符头逐级上行（按原图像素位置）
  filled(224, 278)
  filled(312, 267.5)
  filled(400, 257)
  filled(488, 246)
  filled(578, 235)
  filled(666, 224.5)
  filled(754, 214)
  // 可能终止式：三个空心符头
  hollow(898, 288)
  hollow(1050, 267.5)
  hollow(1200, 246)
  // 标注文字
  let lab(x, y, body, size: 7.2pt, it: false) = draw.content(P(x, y), anchor: "center", if it { text(size: size, style: "italic", fill: ink, body) } else { text(size: size, fill: ink, body) })
  lab(320, 92, [第一类五度], it: true)
  lab(648, 32, [第一类], it: true)
  lab(648, 78, [四度], it: true)
  lab(940, 150, [可能的终止式])
  lab(136, 342, [结束音])
  // 上方分组括号（左）
  draw.line(P(130, 166), P(130, 112), P(492, 112), P(492, 166), stroke: 1.2pt + ink)
  // 上方分组括号（右，与左括号相邻）
  draw.line(P(495, 166), P(495, 112), P(757, 112), P(757, 166), stroke: 1.2pt + ink)
})
