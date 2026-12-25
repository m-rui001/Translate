// =====================================================================
// 图 17.2 —— 财政赤字融资下的债券存量与赤字路径（T 时刻）
// 原图：pipeline_typst/macro/figures/fig17_2.png（1334×780 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1334
#set page(width: W * 1cm, height: 780 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let red = rgb(210, 20, 20)

#let bond = ((490,161),(520,162),(560,173),(600,192),(630,218),(655,248),(675,275),(687,283))
#let deficit = ((490,512),(520,514),(560,525),(600,543),(630,568),(655,600),(675,635),(687,655))

#context canvas({
  draw.rect(P(0, 0), P(1334, 780), fill: white, stroke: none)

  // ---------- 上：Bonds ----------
  draw.line(P(482, 333), P(482, 30), stroke: 0.7pt)
  draw.line(P(476, 42), P(482, 28), P(488, 42), close: true, fill: black, stroke: none)
  draw.line(P(482, 333), P(796, 333), stroke: 0.7pt)
  draw.line(P(784, 328), P(797, 333), P(784, 338), close: true, fill: black, stroke: none)
  draw.content(P(438, 33), text(size: 12pt, style: "italic")[债券], anchor: "center")
  draw.content(P(466, 160), text(size: 12pt)[#text(style: "italic")[b]#sub[0]], anchor: "center")
  draw.content(P(805, 337), text(size: 12pt, style: "italic")[t], anchor: "center")
  draw.content(P(686, 350), text(size: 12pt, style: "italic")[T], anchor: "center")
  draw.content(P(686, 385), text(size: 12pt, style: "italic")[T], anchor: "center")

  draw.hobby(..bond.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.line(P(687, 283), P(778, 283), stroke: 1pt + red)
  draw.line(P(687, 283), P(687, 333), stroke: 0.7pt, dash: (1pt, 3pt))

  // ---------- 下：Deficit ----------
  draw.line(P(485, 398), P(796, 398), stroke: 0.7pt)
  draw.line(P(784, 393), P(797, 398), P(784, 403), close: true, fill: black, stroke: none)
  draw.line(P(485, 398), P(485, 715), stroke: 0.7pt)
  draw.line(P(479, 703), P(485, 716), P(491, 703), close: true, fill: black, stroke: none)
  draw.content(P(440, 705), text(size: 12pt, style: "italic")[赤字], anchor: "center")
  draw.content(P(805, 402), text(size: 12pt, style: "italic")[t], anchor: "center")

  draw.hobby(..deficit.map(p => P(p.at(0), p.at(1))), stroke: 1pt + red)
  draw.line(P(687, 398), P(687, 655), stroke: 1pt + red)
  draw.line(P(687, 398), P(778, 398), stroke: 1pt + red)
})
