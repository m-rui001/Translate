#import "../template.typ": *

#pagebreak(weak: true)
#page(numbering: none)[
  #set par(first-line-indent: 0pt)
  #v(2.2cm)
  #align(center)[
    #text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, weight: "bold", fill: accent)[社会科学中的方法工具]
    #v(0.35em)
    #text(font: "Times New Roman", size: 11pt, fill: luma(80))[Methodological Tools in the Social Sciences]
    #v(1.4em)
    #text(size: 10.5pt)[丛书主编]
    #v(0.25em)
    #text(size: 10pt)[保罗·M. 凯尔斯泰特（Paul M. Kellstedt），得克萨斯农工大学政治学副教授]
    #v(0.25em)
    #text(size: 10pt)[盖伊·D. 惠滕（Guy D. Whitten），得克萨斯农工大学政治学教授、欧盟中心主任]
  ]
  #v(1.2cm)
  #block(width: 78%, inset: (x: 16pt, y: 10pt), stroke: (left: 1.2pt + accent2))[
    #set par(first-line-indent: 0pt, leading: 0.8em)
    #set text(size: 9.6pt, fill: luma(55))
    “社会科学中的方法工具”丛书由通俗易懂、可独立阅读的专著组成，讨论社会科学研究者遇到的方法论议题。丛书侧重应用方法的实用指导，注重把方法用对。作者均为顶尖研究者，能提供涵盖各书方法的丰富应用实例。丛书在方法的理论基础与具体实现之间保持平衡，行文通俗而富有讨论性，并提供技术代码与数据以支持复现和拓展，使学者也能将这些方法用于自己的实质问题。丛书还为如何呈现相关方法所得的结果提供实用建议。
  ]
  #v(0.9cm)
  #block(width: 78%, inset: (x: 16pt, y: 0pt))[
    #set par(first-line-indent: 0pt, leading: 0.8em)
    #set text(size: 9.6pt, fill: luma(55))
    #text(weight: "bold")[丛书其他著作]
    #v(0.25em)
    Eric Neumayer and Thomas Plümper, _Robustness Tests for Quantitative Research_
  ]

  #v(1fr)
  #align(center)[
    #text(size: 11pt, style: "italic")[献给我的家人。]
    #v(0.35em)
    #text(size: 11pt, style: "italic")[献给迈克尔·D. 沃德（Michael D. Ward，1948–2021）。]
  ]
  #v(1.6cm)
  #block(width: 86%)[
    #set par(first-line-indent: 0pt, leading: 0.76em)
    #set text(size: 8.6pt, fill: luma(75))
    #align(center)[
      #text(font: ("Times New Roman", "Noto Sans SC"), size: 9.4pt, weight: "bold")[图书出版信息]
    ]
    #v(0.35em)
    原书名：_Data Management for Social Scientists: From Files to Databases_；作者：Nils B. Weidmann（德国康斯坦茨大学）；出版：Cambridge University Press，2023 年。
    ISBN 978-1-108-84567-0、978-1-108-99518-4；DOI 10.1017/9781108990424（开放获取版 DOI 10.1017/9781108995184）。
    本书原文以 Creative Commons Attribution-NonCommercial 4.0（CC BY-NC 4.0）许可开放获取。中译本依同一许可用于非商业的学习与研究；原著版权 © Nils B. Weidmann 2023。
  ]
]
