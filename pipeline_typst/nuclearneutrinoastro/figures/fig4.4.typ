// 图 4.4　Raymond Davis Jr. 1983 年 3 月 17 日自布鲁克海文国家实验室致 Haubold 的信
// 手写 Typst/CeTZ 矢量重绘：BNL 信头标志、登记章（旋转）、打字机正文与手写签名。
#set page(width: 15cm, height: 19.2cm, margin: 0pt, fill: white)
#set text(font: ("Courier New", "Noto Serif SC"), size: 7.4pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#111111")

#place(top + left, context canvas({
  draw.rect((0cm, 0cm), (15cm, 19.2cm), fill: white, stroke: none)
  // BNL 标志（左侧粗黑块组成的 B/N/L 造型，坐标已按 y 向上翻转）
  draw.rect((0.40cm, 18.18cm), (0.68cm, 19.04cm), fill: ink, stroke: none)
  draw.rect((0.78cm, 18.18cm), (1.06cm, 19.04cm), fill: ink, stroke: none)
  draw.rect((1.16cm, 18.18cm), (1.44cm, 19.04cm), fill: ink, stroke: none)
  draw.rect((1.54cm, 18.18cm), (1.82cm, 19.04cm), fill: ink, stroke: none)
  draw.rect((0.40cm, 17.84cm), (1.06cm, 18.10cm), fill: ink, stroke: none)
  draw.rect((0.40cm, 16.92cm), (0.68cm, 17.76cm), fill: ink, stroke: none)
  draw.rect((0.78cm, 16.92cm), (1.06cm, 17.76cm), fill: ink, stroke: none)
  draw.rect((1.16cm, 16.92cm), (1.44cm, 17.76cm), fill: ink, stroke: none)
  draw.rect((1.54cm, 16.92cm), (1.82cm, 17.76cm), fill: ink, stroke: none)
  // 信头横线
  draw.line((2.42cm, 17.92cm), (14.92cm, 17.92cm), stroke: 1.2pt + ink)
}))

// 信头文字
#place(dx: 8.35cm, dy: 0.55cm, text(font: ("Arial", "Noto Sans SC"), size: 9.2pt, tracking: 0.03em)[BROOKHAVEN NATIONAL LABORATORY])
#place(dx: 9.35cm, dy: 1.48cm, text(font: ("Arial", "Noto Sans SC"), size: 9.2pt)[ASSOCIATED UNIVERSITIES, INC.])
#place(dx: 9.95cm, dy: 2.12cm, text(font: ("Arial", "Noto Sans SC"), size: 9pt)[Upton, Long Island, New York 11973])
#place(dx: 10.10cm, dy: 2.92cm, block(width: 4cm)[
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt)
#set par(leading: 0.25em, first-line-indent: 0pt)
(516) 282 \
FTS 666
])
#place(dx: 11.75cm, dy: 2.98cm, text(font: ("Arial", "Noto Sans SC"), size: 8pt)[>])
#place(dx: 11.75cm, dy: 3.28cm, text(font: ("Arial", "Noto Sans SC"), size: 8pt)[>])
#place(dx: 12.05cm, dy: 3.08cm, text(font: ("Arial", "Noto Sans SC"), size: 9pt)[4322])
#place(dx: 0.15cm, dy: 3.58cm, text(font: ("Arial", "Noto Sans SC"), size: 9.4pt)[Department of Chemistry])

// 日期
#place(dx: 7.35cm, dy: 4.88cm, text(size: 9.2pt)[March 17, 1983])

// 受信登记章（旋转约 -10°）
#place(dx: 10.7cm, dy: 4.55cm, rotate(-10deg, block(width: 4.3cm)[
#set par(leading: 0.28em, first-line-indent: 0pt)
#set text(font: ("Courier New",), size: 6.4pt, weight: "bold")
Akademie der Wissenschaften der DDR \
#h(1.4em) Zentralinstitut für Astrophysik \
#h(1.4em) 1502 Potsdam-Babelsberg \
#h(1.4em) Rosa-Luxemburg-Straße 17 a
]))

// 地址
#place(dx: 0.15cm, dy: 6.80cm, block(width: 9cm)[
#set par(leading: 0.30em, justify: false, first-line-indent: 0pt)
Dr. H. J. Haubold \
Zentralinstitut für Astrophysik \
DDR-1500 \
Potsdam, East Germany
])

#place(dx: 0.15cm, dy: 9.18cm, text(size: 7.8pt)[Dear Professor Haubold:])

// 正文
#place(dx: 0.15cm, dy: 9.98cm, block(width: 14.55cm)[
#set par(leading: 0.32em, justify: false, first-line-indent: 0pt)
#h(1.2em) Sorry for the long delay in answering your request for data from our \
chlorine solar neutrino experiment. I have enclosed copies of our latest re- \
ports given at meetings. In addition I am including a copy of our latest data \
plot and table. The columns in the data Table have the following meanings.

#h(1.6em) 1.#h(0.7em) Date of the beginning of the exposure. \
#h(1.6em) 2.#h(0.7em) Date of the end of the exposure. \
#h(1.6em) 3.#h(0.7em) The date corresponding to the time at which one-half of the atoms that \
#h(3.0em) are collected would be produced assuming a uniform production rate. \
#h(1.6em) 4.#h(0.7em) The most likely value of the $""^37$Ar production rate in 615 metric tons \
#h(3.0em) of $C_2 "Cl"_4$ in atoms per day. \
#h(1.6em) 5.#h(0.7em) The lower limit for the $""^37$Ar production rate in the same units, \
#h(3.0em) corresponds to a 1$sigma$ error. \
#h(1.6em) 6.#h(0.7em) The upper limit for the $""^37$Ar production rate in the same units, \
#h(3.0em) corresponding to a 1$sigma$ error.

This table includes all of the data analyzed. The remainder of the experimental \
runs are still being counted, so I do not have the results for 1982. Above \
columns 4, 5, and 6 are the combined values, however this average does not in- \
clude runs nos. 71 and 72. However if these are included there will be very \
little difference.

#h(1.2em) If I can be of further help please let me know. Values for 1982 will come \
out slowly as the counting measurements are completed. If you are interested in \
the 1982 results please send me a note later on.
])

// 结尾与签名
#place(dx: 7.35cm, dy: 15.60cm, text(size: 7.8pt)[Sincerely yours,])
#place(top + left, context canvas({
  draw.rect((0cm, 0cm), (15cm, 19.2cm), fill: none, stroke: none)
  draw.line((7.95cm, 2.65cm), (10.9cm, 2.90cm), stroke: 0.9pt + ink)
  draw.line((8.45cm, 3.00cm), (9.0cm, 2.78cm), stroke: 0.8pt + ink)
  draw.line((10.55cm, 2.70cm), (10.9cm, 3.35cm), stroke: 0.8pt + ink)
}))
#place(dx: 7.95cm, dy: 16.02cm, text(font: ("Segoe Script", "Lucida Handwriting"), size: 13pt, fill: ink)[Raymond Davis Jr])
#place(dx: 7.35cm, dy: 17.20cm, text(size: 7.8pt)[Raymond Davis Jr.])
#place(dx: 0.10cm, dy: 18.35cm, block(width: 2cm)[
#set par(leading: 0.3em, first-line-indent: 0pt)
jd \
enc.
])
