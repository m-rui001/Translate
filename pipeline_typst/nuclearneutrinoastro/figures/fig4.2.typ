// 图 4.2　William A. Fowler 1979 年 1 月 3 日自加州理工学院致 Haubold 的信
// 手写 Typst/CeTZ 矢量重绘：加州理工信头、受信登记章（旋转）、打字机正文与手写签名。
#set page(width: 15cm, height: 11.49cm, margin: 0pt, fill: white)
#set text(font: ("Courier New", "Noto Serif SC"), size: 7.3pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#111111")

#place(top + left, context canvas({
  draw.rect((0cm, 0cm), (15cm, 11.49cm), fill: none, stroke: none)
  // 手写签名下方的花体底线与弧线
  draw.line((7.55cm, 2.31cm), (11.95cm, 2.31cm), stroke: 0.7pt + ink)
  draw.line((7.55cm, 2.31cm), (7.20cm, 2.21cm), stroke: 0.6pt + ink)
  draw.line((11.95cm, 2.31cm), (12.30cm, 2.41cm), stroke: 0.6pt + ink)
}))

// 信头
#place(dx: 1.75cm, dy: 0.02cm, text(font: ("Arial", "Noto Sans SC"), size: 13.5pt, tracking: 0.12em)[CALIFORNIA INSTITUTE OF TECHNOLOGY])
#place(dx: 5.15cm, dy: 0.62cm, text(font: ("Courier New",), size: 6.2pt)[PASADENA, CALIFORNIA 91125])
#place(dx: 0.05cm, dy: 1.20cm, text(font: ("Arial", "Noto Sans SC"), size: 5.6pt, weight: "bold")[W. K. KELLOGG RADIATION LABORATORY 106-38])
#place(dx: 9.55cm, dy: 1.20cm, text(font: ("Arial", "Noto Sans SC"), size: 5.6pt, weight: "bold")[TELEPHONE (213) 795-6811])

// 日期
#place(dx: 7.65cm, dy: 2.02cm, text(font: ("Courier New",), size: 9.2pt)[January 3, 1979])

// 登记章（略微旋转）
#place(dx: 11.35cm, dy: 1.82cm, rotate(-3.5deg, block(width: 3.65cm, {
  rect(width: 3.55cm, height: 1.62cm, stroke: 1.6pt + rgb("#2a2a2a"), radius: 0.03cm, inset: 0.08cm)[
    #set par(leading: 0.25em, first-line-indent: 0pt)
    #align(center, text(font: ("Courier New",), size: 6.4pt, weight: "bold")[ZENTRALINSTITUT])
    #align(center, text(font: ("Courier New",), size: 6.2pt)[für Astrophysik])
    #v(0.18cm)
    #grid(columns: (auto, 1fr), column-gutter: 0.12cm,
      text(font: ("Courier New",), size: 6.4pt, weight: "bold")[Eing.:], text(font: ("Courier New",), size: 9.2pt, weight: "bold", tracking: 0.05em)[21. JAN 1979])
    #v(0.08cm)
    #grid(columns: (auto, 1fr), column-gutter: 0.12cm,
      text(font: ("Courier New",), size: 6.4pt, weight: "bold")[Eing.-Nr.], text(font: ("Courier New",), size: 7pt)[..#underline[130].........])
  ]
})))

// 地址
#place(dx: 2.48cm, dy: 3.65cm, block(width: 9cm)[
#set par(leading: 0.26em, justify: false, first-line-indent: 0pt)
Dr. H. J. Haubold \
Zentralinstitut für Astrophysik der Akademie der \
#h(0.6em) Wissenschaften der DDR \
Potsdam, East Germany (DDR)
])

#place(dx: 2.48cm, dy: 5.38cm, text(font: ("Courier New",), size: 7.6pt)[Dear Dr. Haubold,])

// 正文
#place(dx: 2.48cm, dy: 5.90cm, block(width: 10.4cm)[
#set par(leading: 0.32em, justify: false, first-line-indent: 0pt)
#h(1.1em) Thank you for sending me the corrigendum to your paper \
with Dr. R. W. John. It has occurred to me that in any future \
work you may wish to refer to C. L. Critchfield's Chapter 11, \
pg. 186 in Cosmology, Fusion & Other Matters, Editor: F. Reines, \
Colorado Associated University Press 1972. Critchfield's Eq. \
(17), corrected for typographical errors is commonly used in \
many of our calculations when his $xi$ (our $tau$) drops as low as \
unity but this rarely occurs.
])

// 结尾
#place(dx: 7.80cm, dy: 9.28cm, text(font: ("Courier New",), size: 7.6pt)[Sincerely yours,])
#place(dx: 7.35cm, dy: 9.80cm, text(font: ("Segoe Script", "Lucida Handwriting"), size: 14pt)[William A Fowler])
#place(dx: 7.85cm, dy: 10.55cm, text(font: ("Courier New",), size: 7.6pt)[William A. Fowler])
#place(dx: 7.85cm, dy: 10.95cm, text(font: ("Courier New",), size: 7.6pt)[Institute Professor of Physics])
#place(dx: 2.50cm, dy: 11.15cm, text(font: ("Courier New",), size: 7.0pt)[WAF:mb])
