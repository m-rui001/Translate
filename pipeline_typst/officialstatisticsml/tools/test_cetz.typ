#import "../template.typ": *
#import "../cetz_ch2.typ": *

#set page(paper: "a4", margin: 1.2cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt)

#for (n, f) in (("2.1", fig_2_1()), ("2.2", fig_2_2()), ("2.3", fig_2_3()), ("2.4", fig_2_4())) {
  block(breakable: false)[
    #align(center, f)
    #v(0.2em)
    #text(size: 9pt)[图 #n（CeTZ 重绘对照）]
  ]
  v(0.8em)
}
