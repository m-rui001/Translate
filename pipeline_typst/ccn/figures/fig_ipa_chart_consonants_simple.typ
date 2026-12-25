// 简化版 IPA 辅音表（肺部气流）：行列结构、音标符号与灰底
#set page(width: 15cm, height: 6.95cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.2pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(805, 373, wcm: 15.0)
#let (P, txt, rect, ln) = (K.P, K.txt, K.rect, K.ln)
#context canvas({
  draw.rect(P(0,0), P(805,373), fill: white, stroke: none)
  txt(20, 16, [CONSONANTS (PULMONIC)], size: 8pt, anchor: "start")
  let cols = ("双唇","唇齿","齿","齿龈","龈后","卷舌","硬腭","软腭","小舌","咽","会厌","声门")
  let rows = ("鼻音","塞音","擦音","近音","颤音","闪音","边擦音","边近音","边闪音")
  let x0 = 100.0; let y0 = 48.0; let cw = 55.0; let rh = 26.0
  rect(x0, y0 - 22, x0 + cw * 12, y0, fill: rgb("#eeeeee"), stroke: st(ink, 0.6pt))
  for i in range(12) { txt(x0 + i * cw + cw / 2, y0 - 11, cols.at(i), size: 4.5pt) }
  for r in range(9) {
    let y = y0 + r * rh
    rect(10, y, x0, y + rh, fill: rgb("#eeeeee"), stroke: st(ink, 0.6pt))
    txt(55, y + rh / 2, rows.at(r), size: 5pt)
    for c in range(12) { rect(x0 + c * cw, y, x0 + (c + 1) * cw, y + rh, fill: white, stroke: st(ink, 0.4pt)) }
  }
  let gray = rgb("#a8a8a8")
  rect(x0, y0 + 4 * rh, x0 + cw, y0 + 9 * rh, fill: gray, stroke: st(ink, 0.4pt))
  rect(x0 + 10 * cw, y0 + rh, x0 + 11 * cw, y0 + 5 * rh, fill: gray, stroke: st(ink, 0.4pt))
  let data = (
    ("鼻音",0,[m]),("鼻音",1,[ɱ]),("鼻音",3,[n]),("鼻音",5,[ɳ]),("鼻音",6,[ɲ]),("鼻音",7,[ŋ]),("鼻音",8,[ɴ]),
    ("塞音",0,[p b]),("塞音",3,[t d]),("塞音",5,[ʈ ɖ]),("塞音",6,[c ɟ]),("塞音",7,[k ɡ]),("塞音",8,[q ɢ]),("塞音",11,[ʔ]),
    ("擦音",0,[ɸ β]),("擦音",1,[f v]),("擦音",2,[θ ð]),("擦音",3,[s z]),("擦音",4,[ʃ ʒ]),("擦音",5,[ʂ ʐ]),("擦音",6,[ç ʝ]),("擦音",7,[x ɣ]),("擦音",8,[χ ʁ]),("擦音",9,[ħ ʕ]),("擦音",10,[ʜ ʢ]),("擦音",11,[h ɦ]),
    ("近音",0,[ʋ]),("近音",3,[ɹ]),("近音",5,[ɻ]),("近音",6,[j]),("近音",7,[ɰ]),
    ("颤音",0,[ʙ]),("颤音",3,[r]),("颤音",8,[ʀ]),
    ("闪音",3,[ɾ]),("闪音",5,[ɽ]),
    ("边擦音",3,[ɬ ɮ]),
    ("边近音",3,[l]),("边近音",5,[ɭ]),("边近音",6,[ʎ]),("边近音",7,[ʟ]),
    ("边闪音",3,[ɺ]),
  )
  for (row, col, sym) in data {
    let ri = rows.position(r => r == row)
    txt(x0 + col * cw + cw / 2, y0 + ri * rh + rh / 2, sym, size: 6pt)
  }
  txt(20, 310, [Where symbols appear in pairs, the one to the right represents a modally voiced consonant, except for murmured ɦ.], size: 4.8pt, anchor: "start")
  txt(20, 322, [Shaded areas denote articulations judged to be impossible.], size: 4.8pt, anchor: "start")
})
