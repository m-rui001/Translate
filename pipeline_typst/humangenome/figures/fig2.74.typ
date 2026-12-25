// 图 2.74 —— 正文截图：人科物种树与三棵基因树（70% H-C，15% H-G，15% C-G）
// 原图 850×1397
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 850
#let H = 1397
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blue = rgb("#2020c8")
  let w = 2pt
  let run(x, y, s, size: 9.5pt) = txt(x, y, s, size: size, anchor: "west")
  run(2, 18, "human versus gorilla ²³².")
  run(2, 44, "This tree shows the evolutionary relationships among the great apes, in-")
  run(2, 68, "cluding that humans and chimpanzees are most-closely related:")
  txt(400, 105, "GREAT APE", size: 11pt, anchor: "west", font: ("Segoe Print", "Comic Sans MS"))
  txt(400, 125, "ANCESTOR", size: 11pt, anchor: "west", font: ("Segoe Print", "Comic Sans MS"))
  curve(((330, 130), (360, 170), (400, 210), (450, 260), (520, 330)), stroke: st(o, w))
  ln((360, 170), (300, 260), stroke: st(o, w))
  ln((400, 210), (390, 300), stroke: st(o, w))
  ln((450, 260), (470, 340), stroke: st(o, w))
  for (x, lab) in ((215, "HUMAN"), (330, "CHIMP"), (410, "GORILLA"), (500, "ORANGUTAN")) {
    txt(x, 365, lab, size: 10pt, font: ("Segoe Print", "Comic Sans MS"))
  }
  ln((250, 385), (350, 385), stroke: st(blue, 1.5pt)); txt(290, 405, "1.37%", size: 10pt, fill: blue)
  ln((250, 425), (390, 425), stroke: st(blue, 1.5pt)); txt(330, 445, "1.75%", size: 10pt, fill: blue)
  ln((250, 470), (460, 470), stroke: st(blue, 1.5pt)); txt(370, 490, "3.40%", size: 10pt, fill: blue)
  txt(455, 405, "基因组", size: 10pt, fill: blue, font: ("Segoe Print", "Comic Sans MS"))
  txt(455, 425, "DIVERGENCE", size: 10pt, fill: blue, font: ("Segoe Print", "Comic Sans MS"))
  // 正文段落
  let para = "The picture above shows the relationships among the ancestral popula-\n tions that gave rise to humans and the other great apes (this depiction\n is known as a species tree). But if you look at individual regions of the\n genome, a very interesting pattern emerges. The branching order for the\n human, chimpanzee and gorilla sequences vary from region to region\n across the genome ²³³:"
  txt(2, 560, para, size: 10.5pt, anchor: "north-west")
  // 三棵小树
  let gentree(cx, title, order) = {
    txt(cx, 850, title, size: 10pt)
    let y0 = 900
    ln((cx - 10, y0 + 10), (cx - 10, y0), stroke: st(o, w))
    ln((cx - 10, y0), (cx - 45, y0 + 75), stroke: st(o, w))
    ln((cx - 10, y0), (cx + 8, y0 + 78), stroke: st(o, w))
    ln((cx + 8, y0 + 78), (cx + 45, y0 + 80), stroke: st(o, w))
    ln((cx + 8, y0 + 78), (cx + 20, y0 + 95), stroke: st(o, w))
    ln((cx + 45, y0 + 80), (cx + 55, y0 + 95), stroke: st(o, w))
    for (i, lab) in order.enumerate() {
      txt(cx + (-45, 18, 55).at(i), 1010, lab, size: 10pt, fill: rgb("#e03a2a"), font: ("Segoe Print", "Comic Sans MS"))
    }
  }
  gentree(160, "70%\nHUMAN-CHIMP", ("H", "C", "G"))
  gentree(420, "15%\nHUMAN-GORILLA", ("H", "G", "C"))
  gentree(680, "15%\nCHIMP-GORILLA", ("C", "G", "H"))
  txt(2, 1060, "About 30% of the genome shows gorilla closer to either human, or chim-", size: 10.5pt, anchor: "west")
  txt(2, 1090, "panzee. How should we interpret this?", size: 10.5pt, anchor: "west")
})
