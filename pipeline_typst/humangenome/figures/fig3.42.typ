// 图 3.42 —— 页面摘录：美洲人群与 Australasians 的共享祖源模型及解释正文
// 原图 850×955
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 850
#let H = 955
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let rd = rgb("#c02020")
  let bl = rgb("#2a5ab8")
  let gr = rgb("#444444")
  // 顶部混合图
  // 竖线
  for (x, lab) in ((160, "Africa"), (250, "Ancient north\nEurasians"), (390, "North/central\nAmericans"), (480, "South\nAmericans"), (600, "East\nAsians"), (740, "Australasians")) {
    ln((x, 10), (x, 380), stroke: st(o, 2pt))
    txt(x, 200, lab, size: 6.5pt)
  }
  // 蓝线（美洲支）
  ln((390, 60), (390, 440), stroke: st(bl, 3pt)); ln((390, 60), (480, 60), stroke: st(bl, 3pt)); ln((480, 60), (480, 380), stroke: st(bl, 3pt))
  // 红箭头 36% 与 64%
  ln((330, 20), (310, 20), stroke: st(rd, 2pt))
  arr((330, 20), (330, 20), col: rd, t: 2pt, scale: 0.6)
  arr((250, 20), (330, 20), col: rd, t: 2pt, scale: 0.6)
  arr((390, 20), (540, 20), col: rd, t: 2pt, scale: 0.6)
  txt(290, 14, "36%", size: 6.5pt, fill: rd); txt(460, 14, "64%", size: 6.5pt, fill: rd)
  // 2% 虚线
  arr((480, 100), (740, 100), col: rd, t: 2pt, scale: 0.6, dash: "dashed")
  txt(600, 90, "2%", size: 6.5pt, fill: rd)
  // 正文段落
  let para(y, lines) = {
    for (i, t) in lines.enumerate() { txt(4, y + i * 30, t, size: 10.9pt, anchor: "west") }
  }
  para(300, ("The affinity with Australasians remains highly enigmatic. The shared", "ancestry is unrelated to Polynesians, arguing against a migration event", "across the Pacific to south America. The signal is not found in other na-", "tive American populations. The signal shows a rapid decay of LD, indi-", "cating that it is an ancient event (though it has not been dated precisely)."))
  para(480, ("In thinking how to interpret this, it's helpful to remember the lesson of", "the European affinity to native Americans: it's not that Europeans them-", "selves are ancestors of native Americans, but that both Europeans and", "native Americans carry a tracer dye of Ancestral North Eurasian ancestry."))
  para(625, ("Together these points suggest the existence of an unknown source pop-", "ulation that contributed both to gene flow through Beringia, as well as", "dispersing southward to contribute to Australasian populations. The mi-", "gration of this unknown ancestry through Beringia may have been mixed", "with other first Americans, but it must have been a separate event from", "the main dispersal that gave rise to north and central American popula-", "tions, given that this signal is only found in the Amazon."))
  para(840, ("As you can see, the “tracer dye” of DNA has presented us with both in-", "sight and puzzles about the deep relationships among human groups.", "Hopefully these puzzles will be resolved in future with additional an-"))
})
