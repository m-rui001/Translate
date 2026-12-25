#show "…": it => text(font: "Noto Serif SC", it)
#import "_b1_cover.typ": b1-cover
// ============================================================
//  《纠缠的大脑：知觉、认知与情绪如何交织》中文译本 —— 主文件
//  Luiz Pessoa, The Entangled Brain: How Perception, Cognition,
//  and Emotion Are Woven Together (MIT Press, 2022, CC BY-NC-ND 4.0)
//  Typst 0.15.1
// ============================================================
#import "template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

#show: book

// ---------- 封面 ----------
#set page(header: none, numbering: none, margin: 0pt)
#b1-cover(
  layout: "dark",
  motif: "network",
  bg: rgb("#2e1a3e"),
  bg2: rgb("#4a2b5e"),
  accent: rgb("#f0a35e"),
  paper: rgb("#f6f1ec"),
  ink: rgb("#1e1628"),
  light-ink: rgb("#cfd9e6"),
  serif: false,
  tag: "AFFECTIVE NEUROSCIENCE · 神经科学",
  title: "纠缠的大脑",
  subtitle: "知觉、认知与情绪如何交织",
  orig: "The Entangled Brain: How Perception, Cognition, and Emotion Are Woven Together",
  authors: "Luiz Pessoa　著",
  translator: "坟头草　译",
  source: "原著：MIT Press，2022 · CC BY-NC-ND 4.0",
  foot-right: "中文全译本 · 坟头草译",
  title-size: 44pt,
  sub-size: 24pt,
  auth-size: 12.5pt,
  en-size: 9pt,
  motif-x: 104mm,
  motif-y: 114mm,
  motif-scale: 0.98,
)
#set page(header: none, numbering: none, margin: (x: 24mm, y: 26mm))
#align(center)[
  #v(28mm)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 32pt, weight: "bold", fill: accent)[纠缠的大脑]
  #v(5mm)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 14pt, fill: luma(50))[知觉、认知与情绪如何交织]
  #v(7mm)
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 12.5pt, fill: luma(55))[The Entangled Brain: How Perception, Cognition, and Emotion Are Woven Together]
  #v(28mm)
  #text(size: 12.5pt)[Luiz Pessoa　著]
  #v(6mm)
  #text(size: 12pt)[坟头草　译]
  #v(34mm)
  #text(size: 10pt, fill: luma(60))[MIT Press　Cambridge, Massachusetts　2022]
]

// ---------- 版权页 ----------
#pagebreak()
#set page(header: none, numbering: none, margin: (x: 23mm, y: 24mm))
#set par(first-line-indent: 0pt, leading: 0.8em)
#block(width: 100%, inset: (top: 12mm))[
  #text(size: 9.6pt, fill: luma(50))[
    原书：Luiz Pessoa, *The Entangled Brain: How Perception, Cognition, and Emotion Are Woven Together*. Cambridge, MA: The MIT Press, 2022.\
    © 2022 Massachusetts Institute of Technology.\
    本作品依知识共享署名—非商业性使用—禁止演绎 4.0 国际许可协议（CC BY-NC-ND 4.0）授权。\
    原书 ISBN：9780262544603（平装）／9780262372107（PDF）／9780262372114（EPUB）。\
    原书美国国会图书馆控制号：2021061878。\
    \
    中文翻译由坟头草完成，仅供学习交流；译文中的一切疏漏由译者负责。
  ]
]

// ---------- 献词 ----------
#pagebreak()
#align(center + horizon)[
  #text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, fill: luma(45))[献给阿梅莉与梅格]
]

// ---------- 目录 ----------
#pagebreak()
#set page(header: none, numbering: "i", margin: (inside: 2.15cm, outside: 1.85cm, top: 2.25cm, bottom: 2.0cm))
#counter(page).update(1)
#block(above: 0.3em, below: 1.3em)[
  #set par(first-line-indent: 0pt)
  #text(font: ("Noto Sans SC", "Microsoft YaHei"), size: 20pt, weight: "bold", fill: accent)[目录]
  #v(0.3em)
  #line(length: 100%, stroke: 1.1pt + accent)
]
#show outline.entry.where(level: 1): it => block(above: 1.0em, below: 0.42em, it)
#show outline.entry.where(level: 2): it => block(above: 0.18em, below: 0.18em, text(size: 9.8pt, it))
#outline(title: none, depth: 2, indent: 0em)

// ---------- 正文 ----------
#pagebreak(weak: true)
#set page(header: running-header, numbering: "1", margin: (inside: 2.15cm, outside: 1.85cm, top: 2.25cm, bottom: 2.0cm))
#counter(page).update(1)

#include "chapters/preface.typ"
#include "chapters/ch01.typ"
#include "chapters/ch02.typ"
#include "chapters/ch03.typ"
#include "chapters/ch04.typ"
#include "chapters/ch05.typ"
#include "chapters/ch06.typ"
#include "chapters/ch07.typ"
#include "chapters/ch08.typ"
#include "chapters/ch09.typ"
#include "chapters/ch10.typ"
#include "chapters/ch11.typ"
#include "chapters/ch12.typ"
#include "chapters/glossary.typ"
#include "chapters/notes.typ"
#include "chapters/refs.typ"
#include "chapters/index.typ"
