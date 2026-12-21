#import "style.typ": *
#import "figures.typ": *
#set page(width: 180mm, height: 250mm, margin: 15mm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh")
#for id in ("1.1","2.1","2.2","4.1","4.2","8.1","8.3","8.4","8.5","10.1","10.2","10.4","11.1") [
  #heading(level: 2)[#id]
  #align(center, figph(id))
  #pagebreak()
]
