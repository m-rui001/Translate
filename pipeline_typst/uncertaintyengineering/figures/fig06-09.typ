// =====================================================================
// 图 6.9 —— 扰动→影响→行为的传递链与“暴露/脆弱性/敏感性”及应对策略
// 原图：figures/fig06-09.png（901×273）
// 说明：灰色输出箭头带斜切杠；下方平行四边形为设计策略，黑箭头指向传递链。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 901
#let H = 273
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 灰色块箭头（含斜切白杠）
#let garrow(x0, x1, y, h: 26) = {
  draw.rect(P(x0, y - h / 2), P(x1 - 22, y + h / 2), fill: rgb("#c8c8c8"), stroke: none)
  draw.line(P(x1 - 22, y - h / 2 - 2), P(x1, y), P(x1 - 22, y + h / 2 + 2), close: true, fill: rgb("#c8c8c8"), stroke: none)
  // 斜切白杠（打断箭头）
  let bx = (x0 + x1) / 2 - 6
  draw.line(P(bx - 6, y - h / 2 - 6), P(bx + 8, y + h / 2 + 6), stroke: st(5.5pt, white))
  draw.line(P(bx - 6, y - h / 2 - 6), P(bx + 8, y + h / 2 + 6), stroke: st(1.4pt, black))
}
// 框
#let box(x0, y0, x1, y1, l1, l2) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(1pt, black))
  txt((x0 + x1) / 2, (y0 + y1) / 2 - 13, l1, size: 13pt)
  if l2 != [] { txt((x0 + x1) / 2, (y0 + y1) / 2 + 15, l2, size: 13pt) }
}
// 平行四边形（策略）
#let para(x0, y0, x1, y1, l1, l2) = {
  draw.line(P(x0 + 34, y0), P(x1, y0), P(x1 - 34, y1), P(x0, y1), close: true, fill: white, stroke: st(1pt, black))
  txt((x0 + x1) / 2, (y0 + y1) / 2 - 13, l1, size: 13pt)
  txt((x0 + x1) / 2, (y0 + y1) / 2 + 15, l2, size: 13pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部三标签
  txt(150, 26, [暴露], size: 14pt)
  txt(380, 26, [脆弱性], size: 14pt)
  txt(600, 26, [敏感性], size: 14pt)

  // 方框行
  box(8, 78, 152, 152, [扰动], [参数])
  box(258, 78, 402, 152, [扰动], [影响])
  box(502, 78, 646, 152, [扰动], [影响])
  box(754, 78, 896, 152, [系统], [行为])

  // 灰色传递箭头
  garrow(160, 252, 116, h: 28)
  garrow(406, 496, 116, h: 28)
  garrow(652, 748, 116, h: 28)

  // 策略平行四边形
  para(102, 172, 264, 256, [消除], [参数])
  para(350, 172, 512, 256, [降低], [影响])
  para(594, 172, 756, 256, [避免], [影响])

  // 黑色向上箭头（带箭头翼）
  let up(cx, y0, y1) = {
    draw.line(P(cx, y0), P(cx, y1), stroke: st(2.6pt, black), mark: (end: "stealth", fill: black, scale: 0.55))
  }
  up(210, 172, 130)
  up(455, 172, 130)
  up(696, 172, 130)
})
