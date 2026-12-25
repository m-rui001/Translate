// 图 13.13 圆形管道（半径 a）与带扬声器激励的管段三维剖视（A、B 区域）
#set page(width: 14cm, height: 7.90cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 718
#let H = 405
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 椭圆折线
#let ell(cx, cy, rx, ry, n: 40) = range(n + 1).map(i => {
  let a = i * 360deg / n
  P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：圆截面 =====
  draw.circle(P(135, 200), radius: 120 * u, stroke: 1.6pt + ink)
  draw.line(P(135, 200), P(245, 150), stroke: 1.3pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  draw.content(P(205, 160), anchor: "center", text(size: 12pt, style: "italic")[a])
  draw.circle(P(135, 200), radius: 3 * u, fill: ink, stroke: none)
  // ===== 右：带扬声器的管段三维剖视 =====
  // 外管（水平圆柱）
  draw.line(..ell(330, 200, 40, 105), close: true, stroke: 1.4pt + ink)
  draw.line(P(330, 95), P(660, 95), stroke: 1.4pt + ink)
  draw.line(P(330, 305), P(660, 305), stroke: 1.4pt + ink)
  draw.line(..ell(660, 200, 40, 105), close: true, stroke: 1.4pt + ink)
  // 剖开的上半部分（显示内部灰色）
  draw.line(..(P(330, 200), P(370, 200), P(700, 200), P(660, 200)), stroke: 0.8pt + ink, dash: "dashed")
  // 左端扬声器盒
  draw.rect(P(235, 150), P(320, 250), fill: luma(230), stroke: 1.4pt + ink)
  draw.line(..(P(255, 168), P(285, 200), P(255, 232)), stroke: 1.2pt + ink)
  draw.line(..(P(285, 200), P(320, 185), P(320, 215), P(285, 200)), stroke: 1.2pt + ink)
  // A、B 标记
  draw.content(P(400, 130), anchor: "center", text(size: 11pt)[$A$])
  draw.content(P(620, 130), anchor: "center", text(size: 11pt)[$B$])
  draw.line(P(400, 145), P(400, 195), stroke: 1pt + ink)
  draw.line(P(620, 145), P(620, 195), stroke: 1pt + ink)
})
