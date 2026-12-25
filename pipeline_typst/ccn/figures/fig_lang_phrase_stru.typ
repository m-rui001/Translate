// 英语短语结构树：S -> NP VP，NP -> Art N，VP -> V NP
#set page(width: 13cm, height: 8.54cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(446, 293, wcm: 13.0)
#let (P, txt, ln) = (K.P, K.txt, K.ln)
#context canvas({
  draw.rect(P(0,0), P(446,293), fill: white, stroke: none)
  // 树节点文字
  txt(200, 16, [S], size: 13pt)
  txt(82, 54, [NP], size: 12pt); txt(82, 72, [（主语）], size: 10pt)
  txt(330, 54, [VP], size: 12pt)
  txt(20, 112, [Art], size: 10pt); txt(88, 112, [N], size: 10pt)
  txt(240, 112, [V], size: 10pt); txt(330, 112, [NP], size: 12pt); txt(330, 130, [（宾语）], size: 10pt)
  txt(20, 200, [那], size: 11pt); txt(88, 200, [男孩], size: 11pt); txt(240, 200, [追逐], size: 11pt); txt(330, 170, [Art], size: 10pt); txt(400, 170, [N], size: 10pt)
  txt(330, 200, [那只], size: 11pt); txt(400, 200, [猫], size: 11pt)
  // 树支
  ln((200, 32), (82, 40), stroke: st(ink, 1.4pt)); ln((200, 32), (330, 40), stroke: st(ink, 1.4pt))
  ln((82, 84), (20, 100), stroke: st(ink, 1.4pt)); ln((82, 84), (88, 100), stroke: st(ink, 1.4pt))
  ln((330, 64), (240, 100), stroke: st(ink, 1.4pt)); ln((330, 64), (330, 100), stroke: st(ink, 1.4pt))
  ln((20, 120), (20, 178), stroke: st(ink, 1.4pt)); ln((88, 120), (88, 178), stroke: st(ink, 1.4pt))
  ln((240, 120), (240, 178), stroke: st(ink, 1.4pt))
  ln((330, 140), (330, 158), stroke: st(ink, 1.4pt)); ln((330, 140), (400, 158), stroke: st(ink, 1.4pt))
  ln((330, 180), (330, 184), stroke: st(ink, 1.4pt)); ln((400, 180), (400, 184), stroke: st(ink, 1.4pt))
})
