// 元音图表：VOWELS IPA 与 PMSP 两个并排的元音四边形示意
#set page(width: 15.5cm, height: 6.23cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(1317, 529, wcm: 15.5)
#let (P, txt, ln) = (K.P, K.txt, K.ln)
#let rows = ("闭","近闭","半闭","中","半开","近开","开")
#let vowel_chart(ox, title, syms) = {
  txt(ox + 150, 22, title, size: 9pt)
  for (i, c) in ("前","近前","央","近后","后").enumerate() {
    txt(ox + 40 + i * 62, 48, c, size: 5pt)
  }
  for (i, r) in rows.enumerate() {
    let y = 80 + i * 42
    txt(ox, y, r, size: 5.5pt, anchor: "end")
  }
  for s in syms { txt(ox + 40 + s.at(1) * 62, 80 + s.at(0) * 42, s.at(2), size: 7.5pt) }
  ln((ox + 60, 100), (ox + 220, 300), stroke: st(ink, 0.5pt))
  ln((ox + 120, 100), (ox + 250, 300), stroke: st(ink, 0.5pt))
  txt(ox + 150, 430, [Vowels at right & left of bullets are rounded & unrounded.], size: 5pt)
}
#context canvas({
  draw.rect(P(0,0), P(1317,529), fill: white, stroke: none)
  let symsIPA = (
    (0,0,[i]),(0,0.25,[i]),(0,0.5,[ɨ]),(0,0.75,[ʉ]),(0,1,[u]),
    (1,0.1,[ɪ]),(1,0.35,[ʏ]),(1,0.75,[ʊ]),
    (2,0,[e]),(2,0.25,[ø]),(2,0.55,[ɘ]),(2,0.85,[ɵ]),(2,1,[o]),
    (3,0.3,[ə]),(3,0.7,[ɤ]),
    (4,0,[ɛ]),(4,0.3,[œ]),(4,0.55,[ɜ]),(4,0.85,[ɞ]),(4,1,[ɔ]),
    (5,0.15,[æ]),(5,0.5,[ɐ]),
    (6,0.1,[a]),(6,0.4,[ä]),(6,0.8,[ɑ]),(6,1,[ɒ]),
  )
  vowel_chart(50, [元音 IPA], symsIPA)
  let symsPM = (
    (0,0,[i]),(0,0.15,[y]),(0,0.45,[ɨ]),(0,0.7,[ʉ]),(0,1,[u]),
    (1,0.1,[ɪ]),(1,0.75,[ʊ]),
    (2,0,[e]),(2,0.22,[ø]),(2,0.55,[ə]),(2,0.85,[o]),
    (3,0.1,[ɛ]),(3,0.75,[ɔ]),
    (4,0.35,[ɜ]),
    (5,0.2,[æ]),(5,0.65,[ɐ]),
    (6,0.12,[a]),(6,0.8,[ɑ]),(6,1,[ɒ]),
  )
  vowel_chart(600, [元音 PMSP], symsPM)
  txt(1050, 22, [元音], size: 9pt)
  for (i, c) in ("前","近前","央","近后","后").enumerate() {
    txt(1010 + i * 55, 48, c, size: 5pt)
  }
  for (i, r) in rows.enumerate() {
    let y = 80 + i * 42
    txt(960, y, r, size: 5.5pt, anchor: "end")
    txt(1010, y, if i == 0 { [i y] } else if i == 2 { [e ø] } else if i == 3 { [ə] } else if i == 4 { [ɛ œ ɔ] } else if i == 5 { [æ ɐ] } else if i == 6 { [a ɑ ɒ] } else { [] }, size: 7pt)
  }
  txt(1050, 430, [Vowels at right of bullets are rounded & unrounded.], size: 5pt)
})
