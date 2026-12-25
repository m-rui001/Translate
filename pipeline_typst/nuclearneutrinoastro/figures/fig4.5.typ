// 图 4.5　Kunitomo Sakurai 1989 年 9 月 30 日自神奈川大学致 Haubold 的信
// 手写 Typst/CeTZ 矢量重绘：神奈川大学信头、打字机正文与手写签名。
#set page(width: 15cm, height: 20.6cm, margin: 0pt, fill: white)
#set text(font: ("Courier New", "Noto Serif SC"), size: 7.8pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#111111")

#place(top + left, context canvas({
  draw.rect((0cm, 0cm), (15cm, 20.6cm), fill: none, stroke: none)
  // 手写签名下方小饰线
  draw.line((0.35cm, 2.30cm), (3.45cm, 2.85cm), stroke: 0.9pt + ink)
  draw.line((0.35cm, 2.30cm), (1.05cm, 2.65cm), stroke: 0.7pt + ink)
}))

// 信头（居中）
#place(dx: 0cm, dy: 0.10cm, block(width: 15cm)[
#set par(first-line-indent: 0pt, justify: false)
#align(center)[
  #text(font: ("Times New Roman",), size: 19pt, tracking: 0.12em, fill: rgb("#444444"))[KANAGAWA UNIVERSITY] \
  #v(-0.05cm)
  #text(font: ("Arial", "Noto Sans SC"), size: 10.5pt, tracking: 0.08em)[INSTITUTE OF PHYSICS] \
  #v(-0.08cm)
  #text(font: ("Courier New",), size: 7.6pt, tracking: 0.10em)[ROKKAKUBASHI, YOKOHAMA, 221, JAPAN]
]
])

// 日期
#place(dx: 0cm, dy: 3.15cm, text(size: 10pt)[September 30, 1989])

// 地址
#place(dx: 0cm, dy: 5.20cm, block(width: 10cm)[
#set par(leading: 0.32em, first-line-indent: 0pt, justify: false)
Prof. H.J. Haubold \
Room S-3260B \
Outer Space Division \
United Nations \
New York, N.Y. 10017 \
U.S.A.
])

#place(dx: 0cm, dy: 9.30cm, text(size: 8.4pt)[Dear Professor Haubold:])

// 正文
#place(dx: 0cm, dy: 10.10cm, block(width: 14.9cm)[
#set par(leading: 0.30em, first-line-indent: 0pt, justify: false)
It is nice to receive a letter from you I have known \
for many years since our first meeting in India.

In the letter not dated, you request a copy of my paper \
entitled "Solar Neutrino Problem as Viewed from the \
Active Phenomena on the Sun."  This is printed in the \
Proceedings of XVI-th INS Internatl. Symp., held in \
March 1988.  No reprint was made of it, so herewith \
enclosed is the Xeroxed copy taken from the proceedings. \
Also enclosed herewith is a sheet of the notice for our \
new books on cosmic ray astrophysics and neutrino astro- \
physics.  I guess you are interested to see them.

I am now planning to attend the 21st ICRC to be held in \
Australia in this coming January and to present a paper \
on the solar neutrinos, in which it is shown that a \
chaotic process is taking place inside the sun.

I am looking forward hearing from you about your current \
status some day.

With best wishes.
])

// 签名与署名
#place(dx: 0.35cm, dy: 17.25cm, text(font: ("Segoe Script", "Lucida Handwriting"), size: 17pt)[K. Sakurai])
#place(dx: 0cm, dy: 18.60cm, text(size: 10pt)[Kunitomo Sakurai])
#place(dx: 0cm, dy: 19.15cm, text(size: 10pt)[Professor of Physics])
