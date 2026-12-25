// =====================================================================
// 图 4.2 —— 圆筒壁上的第三类边界条件与热流方向
// 原图：figures/fig04-02.png（1297×699 px）
// 条件：T = T1，T = T2，q̇ 指向壁面，r ≅ constant
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 699
#let u = W / 1297
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1297, 699), fill: white, stroke: none)

  // 两个同心圆（圆筒壁）
  let cx = 630
  let cy = 350
  draw.circle(P(cx, cy), radius: 250 * u * 1cm, fill: white, stroke: 2.6pt)
  draw.circle(P(cx, cy), radius: 205 * u * 1cm, fill: white, stroke: 2.6pt)
  // 中心十字
  draw.line(P(cx - 22, cy), P(cx + 22, cy), stroke: 3pt)
  draw.line(P(cx, cy - 22), P(cx, cy + 22), stroke: 3pt)

  // 左上 T = T1 标注与箭头
  draw.content(P(160, 220), text(size: fs(34))[$T = T_1$], anchor: "center")
  draw.line(P(320, 240), P(cx - 160, cy - 160), stroke: 2.4pt)
  draw.line(P(cx - 160, cy - 160), P(cx - 125, cy - 155), stroke: 2.4pt)
  draw.line(P(cx - 160, cy - 160), P(cx - 143, cy - 192), stroke: 2.4pt)

  // 右下 T = T2 标注与箭头
  draw.content(P(1140, 545), text(size: fs(34))[$T = T_2$], anchor: "center")
  draw.line(P(1000, 520), P(cx + 160, cy + 140), stroke: 2.4pt)
  draw.line(P(cx + 160, cy + 140), P(cx + 126, cy + 132), stroke: 2.4pt)
  draw.line(P(cx + 160, cy + 140), P(cx + 140, cy + 172), stroke: 2.4pt)

  // 右上 q̇ 箭头（指向外表面）
  draw.content(P(1130, 185), text(size: fs(34))[$dot(q)$], anchor: "center")
  draw.line(P(1080, 205), P(cx + 155, cy - 190), stroke: 2.4pt)
  draw.line(P(cx + 155, cy - 190), P(cx + 128, cy - 168), stroke: 2.4pt)
  draw.line(P(cx + 155, cy - 190), P(cx + 125, cy - 192), stroke: 2.4pt)

  // 左下 r ≅ constant 标注与小箭头
  draw.content(P(250, 505), text(size: fs(34))[$r tilde.eq "常数"$], anchor: "center")
  draw.line(P(380, 490), P(cx - 205, cy + 130), stroke: 2.4pt)
  draw.line(P(cx - 205, cy + 130), P(cx - 172, cy + 140), stroke: 2.4pt)
  draw.line(P(cx - 205, cy + 130), P(cx - 190, cy + 98), stroke: 2.4pt)
})
