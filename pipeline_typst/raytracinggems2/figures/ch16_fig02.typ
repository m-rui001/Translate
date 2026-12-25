// ============================================================
// 图 16-2：Vulkan 光线追踪管线（TraceRay → AS Traversal →
// Any-Hit/Intersection → Hit? → Closest Hit / Miss）
// 坐标沿用原图 849×665 像素。
// ============================================================
#set page(width: 849pt, height: 665pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 14pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let olive = rgb(196, 214, 126)
#let grayy = rgb(225, 225, 225)

#let rbox(x0, y0, x1, y1, fill, label, fs: 14pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: 1.4pt + black, radius: 6pt)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: fs)[#label])
}
#let diamond(cx, cy, hw, hh, label) = {
  draw.line(..(P(cx, cy - hh), P(cx + hw, cy), P(cx, cy + hh), P(cx - hw, cy)), close: true, fill: white, stroke: 1.5pt + black)
  draw.content(P(cx, cy), anchor: "center", text(size: 13.5pt)[#label])
}
#let arr(pts, scale: 0.65) = {
  let pp = ()
  for q in pts { pp += (P(q.at(0), q.at(1)),) }
  draw.line(..pp, stroke: 1.6pt + black, mark: (end: "stealth", scale: scale, fill: black))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 665), fill: white, stroke: none)

  // Ray Generation
  rbox(240, 18, 468, 74, olive, [光线生成])
  draw.content(P(268, 104), anchor: "center", text(size: 14pt)[TraceRay()])
  arr(((320, 74), (320, 164)))

  // Acceleration Structure Traversal
  rbox(230, 166, 402, 268, grayy, [加速结构], fs: 14pt)
  draw.content(P(316, 244), anchor: "center", text(size: 14pt)[遍历])

  // Any Hit / Intersection
  rbox(506, 104, 700, 166, olive, [任意命中])
  rbox(506, 218, 700, 284, olive, [求交])

  // Intersected? 菱形
  diamond(438, 150, 52, 30, [相交？])
  // 连接
  arr(((490, 140), (506, 134)))
  arr(((620, 166), (620, 218)))
  arr(((506, 250), (402, 222)))
  // AS → Hit?
  arr(((316, 268), (316, 300)))
  diamond(316, 340, 58, 32, [命中？])

  // No → Miss, Yes → Closest Hit
  arr(((270, 360), (238, 420), (238, 476)))
  draw.content(P(222, 400), anchor: "east", text(size: 14pt)[否])
  arr(((360, 358), (410, 420), (444, 476)))
  draw.content(P(430, 400), anchor: "west", text(size: 14pt)[是])
  rbox(152, 478, 336, 552, olive, [未命中])
  rbox(392, 478, 580, 552, olive, [最近命中])

  draw.line(P(14, 640), P(836, 640), stroke: 4pt + rgb(0, 71, 49))
})
