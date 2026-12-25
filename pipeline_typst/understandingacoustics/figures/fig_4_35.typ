// =====================================================================
// 图 4.35 —— 双端音叉式（Double-ended tuning fork）谐振器结构示意
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_35.png（544×261 px）
// 两端质量块、中间支撑立柱与底座；标注 D（总长）、OD（质量块直径）、
// ID（质量块内侧间距）、L（梁下表面至底座高度）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 544
#let Hp = 261
#let Wc = 11.5
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "en")

#let ink = luma(20)
#let st = 1.8pt + ink
#let thin = 1.1pt + ink

// 尺寸箭头（双端）
#let dim(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: thin, mark: (end: "stealth", scale: 0.55))
  draw.line(P(x1, y1), P(x0, y0), stroke: thin, mark: (end: "stealth", scale: 0.55))
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 阴影底座
  draw.rect(P(200, 243), P(362, 259), stroke: thin, fill: white)
  let x = 204
  while x < 358 {
    let bx = calc.min(360, x + 15)
    draw.line(P(x, 259), P(bx, 259 - (bx - x)), stroke: 0.8pt + ink)
    x += 15
  }

  // 中央支撑立柱与横梁
  draw.rect(P(263, 128), P(283, 243), stroke: 1.4pt + ink, fill: white)
  draw.rect(P(95, 118), P(478, 130), stroke: 1.4pt + ink, fill: white)

  // 两端质量圆盘（外圆 + 中心小圆孔）
  for cx in (68, 496) {
    draw.circle(P(cx, 124), radius: 29 * u * 1cm, stroke: st, fill: white)
    draw.circle(P(cx, 124), radius: 8 * u * 1cm, stroke: thin, fill: white)
  }

  // ---------- 总长 D ----------
  draw.line(P(39, 29), P(525, 29), stroke: thin)
  draw.line(P(39, 16), P(39, 43), stroke: thin)
  draw.line(P(525, 16), P(525, 43), stroke: thin)
  dim(48, 29, 517, 29)
  draw.content(P(282, 22), anchor: "south", text(size: 10.5pt)[D])

  // ---------- 质量块外径 OD（沿右质量块上方） ----------
  draw.line(P(250, 71), P(333, 71), stroke: thin)
  draw.line(P(250, 59), P(250, 83), stroke: thin)
  draw.line(P(333, 59), P(333, 83), stroke: thin)
  dim(258, 71, 326, 71)
  draw.content(P(291, 62), anchor: "south", text(size: 10.5pt)[OD])

  // ---------- 内间距 ID ----------
  draw.line(P(276, 172), P(323, 172), stroke: thin)
  draw.line(P(276, 160), P(276, 184), stroke: thin)
  draw.line(P(323, 160), P(323, 184), stroke: thin)
  dim(283, 172, 316, 172)
  draw.content(P(366, 172), anchor: "west", text(size: 10.5pt)[ID])
  draw.line(P(297, 172), P(356, 172), stroke: thin)

  // ---------- 高度 L ----------
  draw.line(P(211, 130), P(211, 243), stroke: thin)
  draw.line(P(200, 130), P(224, 130), stroke: thin)
  draw.line(P(200, 243), P(224, 243), stroke: thin)
  dim(211, 139, 211, 235)
  draw.content(P(202, 186), anchor: "east", text(size: 10.5pt)[L])
})
