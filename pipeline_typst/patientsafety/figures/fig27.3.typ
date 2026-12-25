// =====================================================================
// 图 27.3 —— 医疗照护中相互作用的不确定性示例（三维生活世界）
// 原图：fig27.3.png（609×586 px）
// 三个灰色圆：Personal（上）、Scientific（左下）、Practical（右下）；
// 重叠区加深，白色圆弧分隔；圆内为各维度不确定性的条目。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 609
#let PH = 586
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 10.4pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let C-top = (300, 169)
#let C-left = (191, 392)
#let C-right = (423, 392)
#let R-top = 168
#let R-left = 182
#let R-right = 182

#let disc(c, r, col) = draw.circle(P(c.at(0), c.at(1)), radius: r * u, fill: col, stroke: none)
#let ring(c, r) = draw.circle(P(c.at(0), c.at(1)), radius: r * u, fill: none, stroke: (paint: white, thickness: 2.4pt))

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 三圆底色 ----------
  disc(C-top, R-top, rgb("#d9d9d9"))
  disc(C-left, R-left, rgb("#d9d9d9"))
  disc(C-right, R-right, rgb("#d9d9d9"))

  // ---------- 两两交集与三者交集（加深灰） ----------
  draw.clip({ disc(C-top, R-top, white) }, { disc(C-left, R-left, rgb("#bdbdbd")) }, mode: "inside")
  draw.clip({ disc(C-top, R-top, white) }, { disc(C-right, R-right, rgb("#bdbdbd")) }, mode: "inside")
  draw.clip({ disc(C-left, R-left, white) }, { disc(C-right, R-right, rgb("#bdbdbd")) }, mode: "inside")
  draw.clip({ disc(C-top, R-top, white) }, { draw.clip({ disc(C-left, R-left, white) }, { disc(C-right, R-right, rgb("#a8a8a8")) }, mode: "inside") }, mode: "inside")

  // ---------- 白色圆弧轮廓 ----------
  ring(C-top, R-top)
  ring(C-left, R-left)
  ring(C-right, R-right)

  // ---------- Personal ----------
  draw.content(P(300, 92), text(size: 11.6pt, weight: "bold")[Personal], anchor: "center")
  for (i, ln) in ("•Psycho-social", "•Existential", "•Ethical").enumerate() {
    draw.content(P(236, 138 + i * 33), text(size: 10.4pt)[#ln], anchor: "west")
  }

  // ---------- Scientific ----------
  draw.content(P(106, 333), text(size: 11.6pt, weight: "bold")[Scientific], anchor: "center")
  for (i, ln) in ("•Diagnosis", "•Prognosis", "•Causal explanations").enumerate() {
    draw.content(P(43, 378 + i * 32), text(size: 10.4pt)[#ln], anchor: "west")
  }
  draw.content(P(43, 474), text(size: 10.4pt)[•Treatment], anchor: "west")
  draw.content(P(72, 506), text(size: 10.4pt)[recommendations], anchor: "west")

  // ---------- Practical ----------
  draw.content(P(453, 358), text(size: 11.6pt, weight: "bold")[Practical], anchor: "center")
  for (i, ln) in ("•Structure of care", "•Processes of care", "•Systems").enumerate() {
    draw.content(P(386, 406 + i * 33), text(size: 10.4pt)[#ln], anchor: "west")
  }
})
