// OPAL/HiLo 基底节模型：Low DA 与 High DA 两组条形活动与 Go/NoGo 选择
#set page(width: 15cm, height: 9.12cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 855
#let H = 565
#let K = kit(W, H, wcm: 15.0)
#let (P, txt, arr, rect, ln) = (K.P, K.txt, K.arr, K.rect, K.ln)
#let grn = rgb("#1a8a3c")
#let red = rgb("#c62828")
#let bar(x, y, w, h, col) = {
  rect(x, y - h, x + w, y, fill: white, stroke: st(col, 1.3pt))
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // ---------- 左半：Low DA ----------
  txt(90, 24, [低多巴胺], size: 10pt)
  // G 条形（绿）
  bar(30, 140, 18, 62, grn); txt(39, 126, [G(1)], size: 6pt)
  bar(70, 140, 18, 90, grn); txt(79, 126, [G(2)], size: 6pt)
  bar(110, 140, 18, 28, grn); txt(119, 126, [G(3)], size: 6pt)
  txt(210, 80, [权重], size: 7pt)
  bar(250, 100, 18, 70, red); txt(259, 86, [N(1)], size: 6pt)
  bar(290, 100, 18, 50, red); txt(299, 86, [N(2)], size: 6pt)
  bar(330, 100, 18, 24, red); txt(339, 86, [N(3)], size: 6pt)
  txt(100, 188, [β_G x G], size: 6pt)
  txt(300, 160, [活动], size: 7pt)
  txt(330, 174, [β_N x N], size: 6pt)
  // 下方活动条
  bar(30, 250, 24, 26, grn); bar(68, 250, 24, 18, grn); bar(106, 250, 24, 12, grn)
  bar(250, 300, 22, 42, red); bar(284, 300, 22, 32, red); bar(318, 300, 22, 14, red)
  // DA 框与连到活动的线
  rect(110, 318, 160, 354, fill: white, stroke: st(ink, 0.8pt)); txt(135, 336, [DA], size: 7pt)
  arr((112, 322), (64, 256), col: grn, t: 0.8pt, scale: 0.4)
  arr((160, 326), (234, 292), col: red, t: 0.8pt, scale: 0.4)
  // 动作选择
  bar(330, 430, 22, 26, rgb("#1e88e5")); txt(341, 446, [Act1], size: 5pt)
  bar(365, 430, 22, 18, rgb("#1e88e5")); txt(376, 446, [Act2], size: 5pt)
  bar(400, 430, 22, 12, rgb("#1e88e5")); txt(411, 446, [Act3], size: 5pt)
  txt(190, 480, [Choice: 3], size: 9pt)
  // ---------- 右半：High DA ----------
  let ox = 450.0
  txt(ox + 90, 24, [高多巴胺], size: 10pt)
  bar(ox + 20, 140, 18, 62, grn); txt(ox + 29, 126, [G(1)], size: 6pt)
  bar(ox + 60, 140, 18, 95, grn); txt(ox + 69, 126, [G(2)], size: 6pt)
  bar(ox + 100, 140, 18, 30, grn); txt(ox + 109, 126, [G(3)], size: 6pt)
  txt(ox + 215, 80, [权重], size: 7pt)
  bar(ox + 260, 100, 18, 70, red); txt(ox + 269, 86, [N(1)], size: 6pt)
  bar(ox + 300, 100, 18, 50, red); txt(ox + 309, 86, [N(2)], size: 6pt)
  bar(ox + 340, 100, 18, 24, red); txt(ox + 349, 86, [N(3)], size: 6pt)
  txt(ox + 90, 188, [β_G x G], size: 6pt)
  txt(ox + 310, 160, [活动], size: 7pt)
  txt(ox + 340, 174, [β_N x N], size: 6pt)
  bar(ox + 20, 250, 24, 40, grn); bar(ox + 58, 250, 24, 26, grn); bar(ox + 96, 250, 24, 14, grn)
  bar(ox + 250, 300, 22, 34, red); bar(ox + 284, 300, 22, 26, red); bar(ox + 318, 300, 22, 12, red)
  rect(ox + 50, 318, ox + 100, 354, fill: white, stroke: st(ink, 0.8pt)); txt(ox + 75, 336, [DA], size: 7pt)
  arr((ox + 52, 322), (ox + 86, 256), col: grn, t: 0.8pt, scale: 0.4)
  arr((ox + 100, 322), (ox + 238, 292), col: rgb("#e53935"), t: 0.8pt, scale: 0.4)
  bar(ox + 300, 430, 22, 26, rgb("#1e88e5")); txt(ox + 311, 446, [Act1], size: 5pt)
  bar(ox + 335, 430, 22, 18, rgb("#1e88e5")); txt(ox + 346, 446, [Act2], size: 5pt)
  bar(ox + 370, 430, 22, 12, rgb("#1e88e5")); txt(ox + 381, 446, [Act3], size: 5pt)
  txt(ox + 190, 480, [Choice: 1], size: 9pt)
})
