// 期望/结果误差模型：a 显式教师、b 隐式期望、c 隐式运动期望、d 隐式重构四子图
#set page(width: 15cm, height: 9.73cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 951
#let H = 617
#let K = kit(W, H, wcm: 15.0)
#let (P, txt, rect, ln, arr, circle) = (K.P, K.txt, K.rect, K.ln, K.arr, K.circle)
#let blue = rgb("#3b5bdb")
#let grn = rgb("#37b24d")
#let mag = rgb("#d6336c")
#let org = rgb("#e8590c")
#let box(x, y, w, h, fill, label, fs: 7pt) = {
  rect(x, y, x + w, y + h, fill: fill, stroke: st(rgb("#333333"), 0.8pt))
  txt(x + w / 2, y + h / 2, label, size: fs)
}
#let port(x, y, lbl) = {
  ln((x - 5, y), (x + 5, y), stroke: st(ink, 0.9pt))
  ln((x - 5, y - 5), (x - 5, y + 5), stroke: st(ink, 0.9pt))
  ln((x + 5, y - 5), (x + 5, y + 5), stroke: st(ink, 0.9pt))
  ln((x, y + 5), (x, y + 16), stroke: st(ink, 0.8pt))
  txt(x, y + 30, lbl, size: 7pt)
}
#let unit_cell(ox, oy, title, l1, l2, l3, c1, c2, c3, tp1, tp2, tp3, sub: none) = {
  txt(ox + 100, oy, title, size: 8pt)
  // 下层三个色块与上层 Hidden
  box(ox + 20, oy + 80, 66, 30, c1, l1)
  box(ox + 112, oy + 80, 66, 30, c2, l2)
  box(ox + 204, oy + 80, 66, 30, c3, l3)
  box(ox + 112, oy + 34, 66, 26, blue, [隐藏层])
  // 连接
  arr((ox + 53, oy + 80), (ox + 130, oy + 62), t: 0.7pt, scale: 0.35)
  arr((ox + 145, oy + 80), (ox + 145, oy + 62), t: 0.7pt, scale: 0.35)
  arr((ox + 237, oy + 80), (ox + 160, oy + 62), t: 0.7pt, scale: 0.35)
  // 端口
  port(ox + 53, oy + 110, tp1)
  port(ox + 145, oy + 110, tp2)
  port(ox + 237, oy + 110, tp3)
  if sub != none { txt(ox + 100, oy + 150, sub, size: 6pt) }
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // a) Explicit Teacher
  unit_cell(20, 20, [a) 显式教师], [输入], [输出], [输出], grn, mag, rgb("#e03131"), [t], [t+.5], [t+1])
  // b) Implicit Expectation（位置右上）
  txt(560, 12, [b) 隐式期望], size: 8pt)
  box(580, 100, 66, 30, rgb("#e03131"), [输出])
  box(680, 100, 66, 30, mag, [结果])
  box(780, 100, 66, 30, rgb("#e03131"), [输出])
  box(680, 54, 66, 26, blue, [隐藏层])
  box(580, 100, 66, 30, grn, [输入])
  arr((613, 100), (698, 80), t: 0.7pt, scale: 0.35)
  arr((713, 100), (713, 80), t: 0.7pt, scale: 0.35)
  arr((813, 100), (728, 80), t: 0.7pt, scale: 0.35)
  port(613, 130, [t]); port(713, 130, [t+.5]); port(813, 130, [t+1])
  // c) Implicit Motor Expectation
  txt(20, 330, [c) 隐式运动期望], size: 8pt)
  box(40, 430, 66, 30, grn, [运动])
  box(140, 430, 66, 30, mag, [结果])
  box(240, 430, 66, 30, rgb("#e03131"), [结果])
  box(140, 384, 66, 26, blue, [隐藏层])
  arr((73, 430), (150, 410), t: 0.7pt, scale: 0.35)
  arr((173, 430), (173, 410), t: 0.7pt, scale: 0.35)
  arr((273, 430), (188, 410), t: 0.7pt, scale: 0.35)
  port(73, 460, [t]); port(173, 460, [t+.5]); port(273, 460, [t+1])
  // d) Implicit Reconstruction
  txt(520, 330, [d) 隐式重建], size: 8pt)
  box(540, 430, 66, 30, grn, [输入])
  box(640, 430, 66, 30, grn, [输入'])
  box(740, 430, 66, 30, grn, [输入])
  box(640, 384, 66, 26, blue, [隐藏层])
  arr((573, 430), (650, 410), t: 0.7pt, scale: 0.35)
  arr((673, 430), (673, 410), t: 0.7pt, scale: 0.35)
  arr((773, 430), (688, 410), t: 0.7pt, scale: 0.35)
  port(573, 460, [t]); port(673, 460, [t+.5]); port(773, 460, [t+1])
})
