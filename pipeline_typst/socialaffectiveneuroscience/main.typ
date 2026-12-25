#show "…": it => text(font: "Noto Serif SC", it)
#import "../coverkit.typ": cover-page-kit
// ============================================================
//  《日常人际互动的社会与情感神经科学：从理论到方法》
//  中文 Typst 源工程 · 编译：typst compile main.typ "../../out/日常人际互动的社会与情感神经科学：从理论到方法（坟头草译）.pdf"
// ============================================================
#import "template.typ": *

#show: book

#set document(
  title: "日常人际互动的社会与情感神经科学：从理论到方法",
  author: ("Paulo Sérgio Boggio", "Tanja S. H. Wingenbach", "Marília Lira da Silveira Coêlho", "William Edgar Comfort", "Lucas Murrins Marques", "Marcus Vinicius C. Alves", "坟头草"),
)

// ---------------- 封面与扉页 ----------------
#cover-page-kit((
  layout: "light", motif: "network", seed: 5,
  bg: rgb("#f4f2ec"), deep: rgb("#16324f"), panel: rgb("#1c3a58"), ink: rgb("#16283a"), subink: rgb("#6a6a63"), accent: rgb("#a8702a"), accent2: rgb("#e8c98e"), m1: rgb("#8fb6d8"), m2: rgb("#e2aa52"), m3: rgb("#1c3a58"),
  size: 38pt,
  series: "SPRINGER · NEUROSCIENCE",
  title: ("日常人际互动的", "社会与情感神经科学"),
  orig: "Social and Affective Neuroscience of Everyday Human Interaction: From Theory to Methodology",
  tags: "社会神经科学 · 情感 · 人际互动 · 方法论",
  authors: "Paulo Sérgio Boggio 等　著",
  authors_orig: "Boggio · Wingenbach · Coêlho et al. · Springer 2023",
  pub: "Springer　·　2023",
  foot: "开放获取 · CC BY 4.0",
))
#imprint-page()

// ---------------- 前置部分（罗马页码） ----------------
#set page(numbering: "i", header: none)
#counter(page).update(1)

#include "chapters/00_front.typ"
#include "chapters/00_backmatter.typ"

// ---------------- 目录 ----------------
#pagebreak()
#toc-page()

// ---------------- 插图目录 / 表格目录 ----------------
#pagebreak()
#block(above: 1.2cm, below: 1.0em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[#text(size: 18pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[插图目录]]
]
#block(inset: (left: 0.3em, right: 0.3em))[
  #set par(first-line-indent: 0pt, justify: false)
  #show outline.entry: set text(size: 9.4pt)
  #outline(title: none, target: figure.where(kind: image))
]

#pagebreak()
#block(above: 0.8em, below: 0.9em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false)
  #align(center)[#text(size: 18pt, weight: "bold", fill: c-main-d, font: ("Noto Sans SC", "Times New Roman"))[表格目录]]
]
#block(inset: (left: 0.3em, right: 0.3em))[
  #set par(first-line-indent: 0pt, justify: false)
  #show outline.entry: set text(size: 9.6pt)
  #outline(title: none, target: figure.where(kind: table))
]

// ---------------- 正文（阿拉伯页码，从 1 开始） ----------------
#set page(numbering: "1", header: context {
  let p = counter(page).get().first()
  if p > 0 {
    set text(size: 7.4pt, fill: luma(135), font: ("Times New Roman", "Noto Sans SC"))
    align(center)[日常人际互动的社会与情感神经科学　·　坟头草 译]
  }
})
#counter(page).update(1)

// ==================== 第一篇 情感神经科学 ====================
#pagebreak()
#heading(level: 1)[第一篇　情感神经科学]
#align(center)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #v(0.6em)
  #text(size: 13pt, fill: c-accent, font: ("Times New Roman", "Noto Serif SC"))[Part I　Affective Neuroscience]
  #v(1.2em)
  #block(width: 78%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
    #set text(size: 10.2pt, fill: luma(50))
    本部分呈现情感神经科学研究的当前面貌，考察心境与情绪及其加工的心理、神经与分子机制。各章依次讨论人类情绪环路的分子成像、无意识情绪反应的神经认知机制、具身性的社会与情感神经科学，以及美感的神经科学。
  ]
]
#v(1.0em)
#glistx((
  [第 1 章　人类情绪环路的分子成像],
  [第 2 章　无意识情绪反应的神经认知机制],
  [第 3 章　具身性的社会与情感神经科学],
  [第 4 章　美感的神经科学],
))

#pagebreak()
#include "chapters/ch01.typ"
#pagebreak()
#include "chapters/ch02.typ"
#pagebreak()
#include "chapters/ch03.typ"
#pagebreak()
#include "chapters/ch04.typ"

// ==================== 第二篇 社会神经科学与道德情绪 ====================
#pagebreak()
#heading(level: 1)[第二篇　社会神经科学与道德情绪]
#align(center)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #v(0.6em)
  #text(size: 13pt, fill: c-accent, font: ("Times New Roman", "Noto Serif SC"))[Part II　Social Neuroscience and Moral Emotions]
  #v(1.2em)
  #block(width: 78%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
    #set text(size: 10.2pt, fill: luma(50))
    本部分涵盖存在于社会之中的各种现象。社会情绪与道德情绪引导着我们对他人的行为，而不同个体的体验强度千差万别。各章呈现与社会互动有关的神经生物学与行为过程，涉及镜像神经元、社会认知中的性别差异、道德与情绪加工的发展，以及社会互动中的信任。
  ]
]
#v(1.0em)
#glistx((
  [第 5 章　行动中的镜像神经元：ERP 与神经影像证据],
  [第 6 章　社会认知中的性别差异],
  [第 7 章　道德与情绪加工的发展],
  [第 8 章　社会互动中的信任：从二元互动到文明],
))

#pagebreak()
#include "chapters/ch05.typ"
#pagebreak()
#include "chapters/ch06.typ"
#pagebreak()
#include "chapters/ch07.typ"
#pagebreak()
#include "chapters/ch08.typ"

// ==================== 第三篇 临床神经科学 ====================
#pagebreak()
#heading(level: 1)[第三篇　临床神经科学]
#align(center)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #v(0.6em)
  #text(size: 13pt, fill: c-accent, font: ("Times New Roman", "Noto Serif SC"))[Part III　Clinical Neuroscience]
  #v(1.2em)
  #block(width: 78%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
    #set text(size: 10.2pt, fill: luma(50))
    本部分聚焦于影响社会认知的障碍与病症，从儿童期、青少年期一直延伸到成年期。对健康个体与临床诊断个体的大脑进行比较研究，为理解这些障碍及其伴随症状提供了极为宝贵的信息；各章分别讨论心智游移与直觉心理模式、儿童青少年社会认知发展与社会情感功能障碍，以及第二人称神经精神病学。
  ]
]
#v(1.0em)
#glistx((
  [第 9 章　是时候“心神漫游”了：心智游移与直觉心理模式],
  [第 10 章　儿童与青少年社会认知发展及社会情感功能障碍],
  [第 11 章　临床神经科学与第二人称神经精神病学的相遇],
))

#pagebreak()
#include "chapters/ch09.typ"
#pagebreak()
#include "chapters/ch10.typ"
#pagebreak()
#include "chapters/ch11.typ"

// ==================== 第四篇 社会与情感神经科学中的研究方法 ====================
#pagebreak()
#heading(level: 1)[第四篇　社会与情感神经科学中的研究方法]
#align(center)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.6em)
  #v(0.6em)
  #text(size: 13pt, fill: c-accent, font: ("Times New Roman", "Noto Serif SC"))[Part IV　Methods Used in Social and Affective Neuroscience]
  #v(1.2em)
  #block(width: 78%)[
    #set par(first-line-indent: 0pt, justify: true, leading: 0.85em)
    #set text(size: 10.2pt, fill: luma(50))
    本部分介绍社会与情感神经科学中广泛应用的典型方法：脑成像（MRI、fMRI、fNIRS）、电生理（EEG、ERP、面部 EMG）、脑刺激（TMS、tDCS）与眼动追踪。各章既提供必要的基础知识，也面向有经验的研究者深化对这些方法的理解与运用。
  ]
]
#v(1.0em)
#glistx((
  [第 12 章　EEG 与 ERP 在语言和社会知识研究中的应用],
  [第 13 章　社会与情感神经科学中的脑成像方法：机器学习视角],
  [第 14 章　用于社会脑研究的 fMRI 与 fNIRS 方法：超扫描的可能性],
  [第 15 章　用经颅刺激技术调控社会与情感脑],
  [第 16 章　眼睛能告诉我们关于社会与情感脑的什么？],
  [第 17 章　面部 EMG：探究面部肌肉与情绪的相互作用],
))

#pagebreak()
#include "chapters/ch12.typ"
#pagebreak()
#include "chapters/ch13.typ"
#pagebreak()
#include "chapters/ch14.typ"
#pagebreak()
#include "chapters/ch15.typ"
#pagebreak()
#include "chapters/ch16.typ"
#pagebreak()
#include "chapters/ch17.typ"

// ==================== 索引 ====================
#include "chapters/18_index.typ"
