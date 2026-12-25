// 图 3.6 —— 单倍型数据视角：个体间基因型距离（左）与不同群体间关系（右，相同/不同群体）
// 原图 1568×1202 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 1202
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let bl = rgb("#3a3ad0")
  let rd = rgb("#f0605a")
  let grn = rgb("#3a9a3a")
  let w = 7pt
  // 左侧小树
  ln((200, 480), (200, 600), stroke: st(o, w))
  for (dx, dy) in ((-160, -300), (-60, -290), (0, -300), (60, -250), (100, -100)) {
    ln((200, 480), (200 + dx, 480 + dy), stroke: st(bl, w))
  }
  for (dx, dy) in ((-160, 290), (-60, 200), (0, 290), (80, 180), (160, 120)) {
    ln((200, 600), (200 + dx, 600 + dy), stroke: st(rd, w))
  }
  // 标题
  txt(1040, 40, "同一群体", size: 10.9pt, fill: bl)
  txt(1040, 780, "不同群体", size: 10.9pt, fill: bl)
  // 右上树：A A | B B
  let c1x = 1300; let c1y = 310
  ln((c1x, c1y), (c1x - 220, c1y - 130), stroke: st(o, w))
  ln((c1x, c1y), (c1x - 220, c1y + 130), stroke: st(o, w))
  ln((c1x, c1y), (c1x + 220, c1y - 130), stroke: st(o, w))
  ln((c1x, c1y), (c1x + 220, c1y + 130), stroke: st(o, w))
  // 绿色加粗
  ln((c1x, c1y), (c1x - 220, c1y - 130), stroke: st(grn, 12pt))
  ln((c1x, c1y), (c1x - 220, c1y + 130), stroke: st(grn, 12pt))
  txt(c1x - 240, c1y - 170, "A", size: 10.9pt); txt(c1x - 240, c1y + 150, "A", size: 10.9pt)
  txt(c1x + 240, c1y - 170, "B", size: 10.9pt); txt(c1x + 240, c1y + 150, "B", size: 10.9pt)
  // 右下树：A A | B B（不同群体）
  let c2x = 1300; let c2y = 1020
  ln((c2x, c2y), (c2x - 220, c2y - 130), stroke: st(o, w))
  ln((c2x, c2y), (c2x - 220, c2y + 130), stroke: st(o, w))
  ln((c2x, c2y), (c2x + 220, c2y - 130), stroke: st(o, w))
  ln((c2x, c2y), (c2x + 220, c2y + 130), stroke: st(o, w))
  ln((c2x, c2y), (c2x - 220, c2y - 130), stroke: st(grn, 12pt))
  ln((c2x, c2y), (c2x + 220, c2y - 130), stroke: st(grn, 12pt))
  arr((c2x, c2y - 150), (c2x, c2y - 20), col: grn, t: 5pt, scale: 0.8)
  txt(c2x - 240, c2y - 170, "A", size: 10.9pt); txt(c2x - 240, c2y + 150, "A", size: 10.9pt)
  txt(c2x + 240, c2y - 170, "B", size: 10.9pt); txt(c2x + 240, c2y + 150, "B", size: 10.9pt)
})
