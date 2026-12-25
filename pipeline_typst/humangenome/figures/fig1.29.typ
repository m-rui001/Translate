// 图 1.29 —— 与图 1.28 同一区域的 4 个个体基因型（未定相）
// 原图 2281×1015，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2281
#let H = 1015
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#2b34c9")
  let rows = (
    ("AA", "AT-AC", "CC", "GG", "AC"),
    ("AG", "AT-AA", "CC", "GT", "CC"),
    ("AG", "TT-AA", "AA", "GT", "CC"),
    ("AG", "TT-AA", "AC", "GG", "AA"),
  )
  let xs = (460, 800, 1250, 1580, 1990)
  for (i, row) in rows.enumerate() {
    let y = 110 + i * 160
    for j in range(5) {
      txt(xs.at(j), y, row.at(j), size: 11pt, fill: rgb("#151515"))
    }
    // 连接蓝线
    ln((560, y + 8), (750, y + 8), stroke: st(blue, 2pt))
    ln((900, y + 8), (1210, y + 8), stroke: st(blue, 2pt))
    ln((1310, y + 8), (1540, y + 8), stroke: st(blue, 2pt))
    ln((1650, y + 8), (1950, y + 8), stroke: st(blue, 2pt))
    txt(2080, y, str(i + 1), size: 11pt)
  }
  txt(5, 360, "基因型", size: 11pt, anchor: "west")
  pl(((360, 70), (410, 90), (400, 560), (350, 590)), stroke: st(ink, 2.4pt))
  txt(1990, 30, "个体", size: 11pt, anchor: "west")
})
