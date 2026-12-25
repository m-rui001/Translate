// 抑制类型：a) 反馈抑制 (Feedback)；b) 前馈抑制 (Feed-Forward)
#set page(width: 14cm, height: 5.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 780
#let H = 282
#let K = kit(W, H, wcm: 14.0)
#let (P, txt, rect, ln, arr, pl) = (K.P, K.txt, K.rect, K.ln, K.arr, K.pl)
#let grn = rgb("#3ddb4a")
#let red = rgb("#f08080")
#let unit(ox, label) = {
  txt(ox + 80, 28, label, size: 9pt)
  rect(ox + 20, 60, ox + 150, 112, fill: grn, stroke: st(rgb("#1a7a24"), 1.2pt))
  txt(ox + 85, 86, [兴奋性], size: 9pt)
  rect(ox + 180, 60, ox + 265, 112, fill: red, stroke: st(rgb("#a03030"), 1.2pt))
  txt(ox + 222, 86, [抑制性], size: 9pt)
  rect(ox + 70, 180, ox + 220, 240, fill: grn, stroke: st(rgb("#1a7a24"), 1.2pt))
  txt(ox + 145, 210, [输入], size: 10pt)
  // 前向兴奋箭头
  arr((ox + 150, 86), (ox + 180, 86), t: 1.0pt, scale: 0.4)
  // 输入到兴奋
  arr((ox + 145, 180), (ox + 100, 112), t: 1.0pt, scale: 0.4)
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  unit(20, [a)])
  // 反馈：Inhib 回到 Excitatory 上方再向下
  arr((220, 60), (220, 40), t: 1.0pt, scale: 0.35)
  pl(((220, 40), (85, 40), (85, 60)), stroke: st(ink, 1.0pt))
  arr((85, 40), (85, 60), t: 1.0pt, scale: 0.35)
  txt(265, 42, [反馈], size: 8pt)
  // b) 前馈抑制
  let ox = 420
  unit(ox, [b)])
  // 输入另开一支到 Inhib
  arr((ox + 220, 180), (ox + 222, 112), t: 1.0pt, scale: 0.4)
  txt(ox + 320, 150, [前馈], size: 8pt)
  txt(ox + 320, 164, [], size: 8pt)
  arr((ox + 285, 158), (ox + 245, 120), t: 0.7pt, scale: 0.3)
})
