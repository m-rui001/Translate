// 前置部分：封面、版权页、献词
#set page(numbering: none)

#v(5.2cm)
#align(center)[
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 30pt, weight: "bold", fill: rgb("#1a3c6e"))[理想化的心智]
  #v(0.9em)
  #text(font: ("Times New Roman", "Noto Sans SC"), size: 16pt, fill: rgb("#233d5c"))[从基于模型的科学到认知科学]
  #v(2.6em)
  #line(length: 32%, stroke: 0.8pt + rgb("#9aa8b8"))
  #v(2.2em)
  #text(size: 13.5pt)[Michael D. Kirchhoff　著]
  #v(0.7em)
  #text(size: 11.5pt)[坟头草　译]
  #v(5.2cm)
  #text(size: 10pt, fill: rgb("#555555"))[The MIT Press　·　2025]
]

#pagebreak()
#set page(numbering: "i")
#counter(page).update(1)

// 版权页
#v(9cm)
#block(width: 100%)[
  #set par(first-line-indent: 0pt, justify: true, leading: 0.78em, spacing: 0.65em)
  #set text(size: 9pt, fill: rgb("#333333"))
  #text(weight: "bold", size: 10pt)[The Idealized Mind: From Model-Based Science to Cognitive Science]
  #v(0.35em)
  Michael D. Kirchhoff 著．理想化的心智：从基于模型的科学到认知科学．坟头草 译．
  #v(0.7em)
  原书由 The MIT Press 于 2025 年出版（Massachusetts Institute of Technology，Cambridge, MA 02139）。原书采用知识共享“署名—非商业性使用—禁止演绎 4.0 国际许可协议”（CC BY-NC-ND 4.0）授权；该许可仅适用于全书整体，不适用于经许可纳入的个别组成部分。依据该许可，保留所有权利。
  #v(0.7em)
  本中文译本为非商业性翻译作品，仅供学习与研究使用。译文中的章节、图表与公式编号均与原书保持一致；原书中的引文、人名与术语在必要处保留英文以便核对。
  #v(0.5em)
  原书 DOI：10.7551/mitpress/15860.001.0001
]

#pagebreak()

// 献词
#v(10cm)
#align(center)[
  #text(size: 12pt, style: "italic")[献给我的家人]
]

#pagebreak()
// 目录
#outline(title: [目录], depth: 2)

#pagebreak()
#counter(page).update(1)
