// ============================================================
//  《绵羊兽医实践》中文译本版式
//  Kym Abbott, The Practice of Sheep Veterinary Medicine
//  University of Adelaide Press, 2018 (CC BY-NC-ND 4.0)
// ============================================================

#let accent = rgb("#2f5d3a")
#let accent2 = rgb("#7a4a1c")
#let ink-soft = luma(85)

#let h1(t) = heading(level: 1, outlined: true, bookmarked: true, t)
#let h2(t) = heading(level: 2, outlined: true, bookmarked: true, t)
#let h3(t) = heading(level: 3, outlined: true, bookmarked: true, t)

#let figblock(num, caption, body) = block(
  width: 100%, breakable: false, above: 0.95em, below: 0.95em,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.72em)
  #align(center, body)
  #v(0.35em)
  #block(width: 90%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #set text(size: 9.3pt, fill: luma(45))
    #text(weight: "bold")[#num]　#caption
  ]
]

#let imgfig(num, caption, path, width: 68%) = figblock(num, caption, image(path, width: width))
#let cetzfig(num, caption, body) = figblock(num, caption, body)

#let tableblock(num, caption, body, breakable: true) = block(
  width: 100%, breakable: breakable, above: 0.9em, below: 0.9em,
)[
  #block(width: 90%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.72em)
    #set text(size: 9.3pt, fill: luma(45))
    #text(weight: "bold")[#num]　#caption
  ]
  #v(0.3em)
  #set text(size: 9.2pt)
  #set par(first-line-indent: 0pt, justify: true, leading: 0.75em)
  #body
]

#let quote-block(body) = block(
  width: 100%, inset: (left: 1.1em, right: 0.4em, top: 0.15em, bottom: 0.15em),
  stroke: (left: 1.6pt + luma(185)), above: 0.7em, below: 0.7em,
)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.65em)
  #set text(size: 9.8pt, fill: luma(40))
  #body
]

// ---------- 全书版式 ----------
#let book(body) = {
  set document(title: "绵羊兽医实践", author: "Kym Abbott 著；坟头草 译")
  set page(
    paper: "a4",
    margin: (inside: 2.1cm, outside: 1.8cm, top: 2.0cm, bottom: 1.9cm),
    numbering: "1", number-align: center,
  )
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.4pt, lang: "zh", region: "cn", hyphenate: false)
  set par(justify: true, leading: 0.85em, spacing: 0.8em, first-line-indent: (amount: 2em, all: true))
  set heading(numbering: none)
  show heading: set text(font: ("Noto Sans SC", "Times New Roman"), weight: "bold")
  show heading: set block(sticky: true)
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 0.85em)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(above: 0.15em, below: 1.15em, width: 100%)[
      #set par(first-line-indent: 0pt)
      #text(size: 17.5pt, fill: accent, it)
      #v(0.28em)
      #line(length: 100%, stroke: 1.1pt + accent)
    ]
  }
  show heading.where(level: 2): it => block(above: 1.3em, below: 0.55em)[
    #set par(first-line-indent: 0pt)
    #text(size: 12.6pt, fill: accent, it)
  ]
  show heading.where(level: 3): it => block(above: 1.2em, below: 0.5em)[
    #set par(first-line-indent: 0pt)
    #text(size: 11.2pt, fill: accent2, it)
  ]
  show table: set par(first-line-indent: 0pt, justify: false)
  show math.equation: set text(font: ("New Computer Modern Math", "Cambria Math"))
  show footnote.entry: set text(size: 8.8pt)
  show footnote.entry: set par(first-line-indent: 0pt, leading: 0.72em)
  show outline.entry: set text(size: 9.8pt)
  show outline.entry: set par(first-line-indent: 0pt, leading: 0.72em)
  body
}

// ---------- 封面 / 扉页 / 版权页 ----------
#let cover-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #set text(font: ("Noto Sans SC", "Times New Roman"))
  #v(1.9cm)
  #align(center)[
    #text(size: 11pt, fill: accent2, weight: "bold", tracking: 0.06em)[THE PRACTICE OF SHEEP VETERINARY MEDICINE]
    #v(0.8cm)
    #text(size: 36pt, weight: "bold", fill: accent)[绵羊兽医实践]
    #v(0.5cm)
    #text(size: 13.5pt, fill: luma(55))[绵羊群健康、生产与疾病防治的临床参考]
  ]
  #v(1.4cm)
  #align(center)[
    #line(length: 58%, stroke: 1.2pt + accent)
    #v(0.6cm)
    #text(size: 15pt)[Kym Abbott　著]
    #v(0.3cm)
    #text(size: 11pt, fill: luma(70))[The Practice of Sheep Veterinary Medicine]
    #v(0.35cm)
    #text(size: 10.5pt, fill: luma(80))[Philip Hynd · Simon de Graaf · Tamara Leahy · John Larsen　参编]
    #v(0.85cm)
    #text(size: 13pt)[坟头草　译]
  ]
  #v(1fr)
  #align(center)[
    #set text(size: 9pt, fill: luma(90))
    #set par(leading: 0.75em)
    © 2018 The Contributors。原书由阿德莱德大学出版社（University of Adelaide Press）出版。\
    依 CC BY-NC-ND 4.0（署名—非商业性使用—禁止演绎）许可发布。本中文译本为原著的非商业性翻译。\
    #link("https://creativecommons.org/licenses/by-nc-nd/4.0/")[creativecommons.org/licenses/by-nc-nd/4.0]
  ]
]

#let title-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: false)
  #v(1.8cm)
  #align(left)[
    #text(size: 22pt, weight: "bold", fill: accent)[绵羊兽医实践]
    #v(0.3em)
    #text(size: 12pt, fill: luma(70))[The Practice of Sheep Veterinary Medicine]
  ]
  #v(1.1em)
  #line(length: 100%, stroke: 0.8pt + accent)
  #v(0.9em)
  #set text(size: 10.3pt)
  #set par(leading: 0.85em)
  #strong[作者]：Kym Abbott（阿德莱德大学绵羊医学兼职教授）\
  #strong[参编]：Philip Hynd（第 6 章）、Simon de Graaf 与 Tamara Leahy（第 8 章）、John Larsen（第 9 章）\
  #strong[译者]：坟头草\
  #strong[原著出版]：University of Adelaide Press（阿德莱德），2018 年\
  #strong[开放获取]：#link("https://doi.org/10.20851/sheep-medicine")[doi.org/10.20851/sheep-medicine]\
  #strong[DOI]：#link("https://doi.org/10.20851/sheep-medicine")[10.20851/sheep-medicine]
  #v(1.1em)
  #line(length: 100%, stroke: 0.6pt + accent)
  #v(0.9em)
  #set text(size: 9.9pt)
  #set par(leading: 0.85em)
  本书是面向为绵羊生产者提供临床服务的兽医的参考书，以澳大利亚的绵羊放牧生产体系为主要背景，系统阐述绵羊群健康管理、生产体系、营养、繁殖、遗传与各类疾病的诊断和防治。全书共 20 章，前六章介绍绵羊养殖的业务与科学基础，其后各章按系统与病种依次论述繁殖管理、寄生虫病、皮肤与被皮疾病、微量元素与维生素缺乏、断奶羔羊管理、跛行、猝死以及神经、消化、肝、泌尿、血液淋巴和呼吸系统疾病。
  #v(1em)
  #text(size: 9pt, fill: luma(90))[许可协议：#link("https://creativecommons.org/licenses/by-nc-nd/4.0/")[CC BY-NC-ND 4.0]]
  #v(1fr)
  #align(center)[
    #set text(size: 8.6pt, fill: luma(100))
    书中章、节、图、表编号均与英文原版对应；图版采用原书照片并紧边界提取，图注与表注均译为中文。
  ]
]

#let copyright-page() = page(margin: 2.4cm)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.8em, spacing: 0.7em)
  #set text(size: 9.4pt)
  #v(1.0cm)
  #text(size: 11.5pt, weight: "bold")[图书信息]
  #v(0.5em)
  #line(length: 100%, stroke: 0.5pt + luma(170))
  #v(0.5em)
  #strong[原书名]：The Practice of Sheep Veterinary Medicine\
  #strong[作者]：Kym Abbott\
  #strong[出版]：University of Adelaide Press（阿德莱德），2018 年\
  #strong[ISBN]：978-1-925261-77-6（平装）；978-1-925261-78-3（PDF 电子书）\
  #strong[DOI]：#link("https://doi.org/10.20851/sheep-medicine")[10.20851/sheep-medicine]\
  #strong[许可]：Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International（CC BY-NC-ND 4.0），#link("https://creativecommons.org/licenses/by-nc-nd/4.0/")[creativecommons.org/licenses/by-nc-nd/4.0]\
  #v(0.6em)
  © 2018 The Contributors。原书文字与图版版权归各章作者及贡献者所有；书中第三方材料的版权与使用许可详见各图出处说明，不涵盖在原书知识共享许可之内。本译本为非商业性中文翻译，引用时请注明原作者、原书名与出版者。\
  #v(0.5em)
  原书可自 #link("https://www.adelaide.edu.au/press")[www.adelaide.edu.au/press] 与 OAPEN 免费下载。\
  #v(1.6em)
  #text(size: 10.5pt, weight: "bold")[中文版信息]\
  #text(size: 9.2pt)[书名：绵羊兽医实践（坟头草译）\ 译者：坟头草\ 译本仅供学习与研究使用。]
]
