// ============================================================
// 图 15-1：DXR 光线追踪管线中的着色器与固定功能阶段
// (a) Ray Generation Shader → Acceleration Structure Traversal →
// Any-Hit/Intersection (c,b) → Found a Hit? → (d) Closest-Hit / (e) Miss
// 坐标沿用原图 849×509 像素。
// ============================================================
#set page(width: 849pt, height: 509pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let lav = rgb(197, 195, 222)
#let olive = rgb(196, 214, 126)
#let grayy = rgb(230, 230, 230)

#let rbox(x0, y0, x1, y1, fill, label, fs: 13pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: 1.2pt + black, radius: 5pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: fs)[#label])
}
#let arr(pts, scale: 0.6) = {
  let pp = ()
  for q in pts { pp += (P(q.at(0), q.at(1)),) }
  draw.line(..pp, stroke: 1.5pt + black, mark: (end: "stealth", scale: scale, fill: black))
}
#let diamond(cx, cy, hw, hh, label) = {
  draw.line(..(P(cx, cy - hh), P(cx + hw, cy), P(cx, cy + hh), P(cx - hw, cy)), close: true, fill: white, stroke: 1.5pt + black)
  draw.content(P(cx, cy), anchor: "center", text(size: 12pt)[#label])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 509), fill: white, stroke: none)

  // (a) Ray Generation Shader
  rbox(20, 185, 162, 266, lav, [光线生成着色器], fs: 12.5pt)
  draw.content(P(28, 174), anchor: "west", text(size: 12pt)[(a)])

  // AS Traversal（固定功能）
  rbox(218, 175, 382, 282, grayy, [加速结构遍历], fs: 13pt)
  // TraceRay()
  arr(((162, 225), (218, 225)))
  draw.content(P(190, 208), anchor: "center", text(size: 12pt)[TraceRay()])

  // (c) Any-Hit Shader
  rbox(172, 26, 302, 80, olive, [任意命中着色器], fs: 12.5pt)
  draw.content(P(180, 16), anchor: "west", text(size: 12pt)[(c)])
  // (b) Intersection Shader
  rbox(396, 26, 536, 80, olive, [求交着色器], fs: 12.5pt)
  draw.content(P(402, 16), anchor: "west", text(size: 12pt)[(b)])

  // Intersected? 菱形
  diamond(350, 80, 46, 23, [相交？])
  draw.content(P(318, 62), anchor: "east", text(size: 12pt)[是])
  draw.content(P(356, 108), anchor: "west", text(size: 12pt)[否])

  // 连接：AS → Any-Hit
  arr(((228, 175), (228, 53), (170, 53), (172, 53)))
  // Any-Hit → Intersected?
  arr(((302, 53), (318, 66)))
  // Intersected? Yes → Intersection Shader
  arr(((396, 80), (396, 80), (406, 80)))
  // No → AS
  arr(((350, 103), (350, 150), (350, 175)))
  // Intersection → AS（Enter Leaf Node）
  arr(((466, 80), (466, 130), (382, 130)))
  draw.content(P(424, 146), anchor: "center", text(size: 11.5pt)[进入叶节点])

  // AS → Found a Hit?
  arr(((300, 282), (300, 320), (322, 356)))
  draw.content(P(238, 322), anchor: "west", text(size: 12pt)[场景遍历])
  draw.content(P(238, 338), anchor: "west", text(size: 12pt)[完成])
  diamond(322, 385, 56, 28, [找到命中？])

  // (d) Closest-Hit Shader
  arr(((378, 385), (416, 385)))
  rbox(418, 356, 552, 414, lav, [最近命中着色器], fs: 12.5pt)
  draw.content(P(424, 346), anchor: "west", text(size: 12pt)[(d)])

  // (e) Miss Shader
  arr(((322, 413), (342, 452), (380, 478)))
  rbox(382, 452, 548, 505, lav, [未命中着色器], fs: 12.5pt)
  draw.content(P(388, 442), anchor: "west", text(size: 12pt)[(e)])

  // 图例
  let leg = (
    (lav, "Ray Generation"),
    (olive, "Hit Group"),
    (rgb(214, 212, 235), "MIsS"),
    (grayy, "Fixed Function"),
  )
  draw.rect(P(10, 350), P(142, 486), fill: white, stroke: 1pt + black)
  for k in range(4) {
    let y = 366 + k * 30
    draw.rect(P(18, y - 10), P(38, y + 10), fill: leg.at(k).at(0), stroke: 0.8pt + black)
    draw.content(P(46, y), anchor: "west", text(size: 10.5pt)[#leg.at(k).at(1)])
  }

  draw.line(P(14, 492), P(836, 492), stroke: 4pt + rgb(0, 71, 49))
})
