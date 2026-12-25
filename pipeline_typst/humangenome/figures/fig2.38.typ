// 图 2.38 —— 无重组时的成对 LD：4 种可能单倍型中观察到 2 或 3 种
// 原图 1398×710，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1398
#let H = 710
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e04a3a")
  let bl = rgb("#3050d8")
  let o = rgb("#333333")
  // 四个树面板
  let panel(ox, title, bpos, leaves) = {
    txt(ox + 80, 50, title, size: 14pt)
    // 树
    ln((ox, 100), (ox, 230), stroke: st(rd, 2.4pt)); ln((ox + 160, 100), (ox + 160, 230), stroke: st(rd, 2.4pt)); ln((ox, 100), (ox + 160, 100), stroke: st(rd, 2.4pt))
    ln((ox + 80, 100), (ox + 80, 150), stroke: st(rd, 2.4pt))
    // 内部分支
    ln((ox + 80, 150), (ox + 80, 230), stroke: st(rd, 2.4pt))
    ln((ox + 80, 190), (ox + 130, 190), stroke: st(rd, 2.4pt)); ln((ox + 130, 190), (ox + 130, 230), stroke: st(rd, 2.4pt))
    ln((ox + 130, 210), (ox + 165, 210), stroke: st(rd, 2.4pt)); ln((ox + 165, 210), (ox + 165, 230), stroke: st(rd, 2.4pt))
    // 叶
    for (i, lab) in leaves.enumerate() {
      let x = ox + (if i == 0 or i == 1 { 0 } else if i == 2 { 80 } else if i == 3 { 130 } else { 165 })
      circle(x, 236, 5, stroke: st(rd, 2pt))
      txt(x, 270, lab, size: 12pt, fill: bl)
    }
    // 突变标注
    for (x, y, lab) in bpos {
      circle(x, y, 5, fill: bl)
      txt(x + 30, y, lab, size: 10.5pt, fill: bl, anchor: "west")
    }
  }
  panel(20, "A", ((170, 110, "A→a"), (170, 170, "B→b")), ("AB", "ab", "ab", "ab"))
  panel(370, "B", ((90, 150, "A→a"), (240, 190, "B→b")), ("aB", "Ab", "Ab", "Ab"))
  panel(720, "C", ((240, 110, "A→a"), (240, 210, "B→b")), ("AB", "aB", "ab", "ab"))
  panel(1070, "D", ((50, 110, "A→a"), (330, 210, "B→b")), ("aB", "AB", "AB", "Ab"))
  txt(200, 340, "2 HAPLOTYPES", size: 12pt)
  txt(900, 340, "3 HAPLOTYPES", size: 12pt)
  // 括号
  curve(((20, 300), (60, 325), (160, 315), (260, 325), (300, 300)), stroke: st(o, 2pt))
  curve(((720, 300), (780, 325), (960, 320), (1140, 325), (1220, 300)), stroke: st(o, 2pt))
  // 正文
  let body = "strains: the alleles must be nested in a way that is consistent with exist-"
  txt(5, 420, body, size: 13pt, anchor: "west")
})
